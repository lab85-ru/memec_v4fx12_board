////////////////////////////////////////////////////////////////////////////////
//
//     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
//     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
//     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
//     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
//     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
//     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
//     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
//     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
//     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
//     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
//     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//     FOR A PARTICULAR PURPOSE.
//     
//     (c) Copyright 2005 Xilinx, Inc.
//     All rights reserved.
// 
//----------------------------------------------------------------------------

//----------------------------------------------------------------------------
// Filename:     emac.c
// 
// Description:   EMAC Interface Module for EMAC UltraController Module, adapted for uIP software
// 
//-----------------------------------------------------------------------------




#include "xexception_l.h"
#include "xbasic_types.h"
#include "xpseudo_asm.h"
#include "xgpemac_l.h"
#include "uip_arp.h"
#include "uip.h"
#include "httpd.h"

#define C_10MBPS 2
#define C_100MBPS 1
#define AUTO_NEGOTIATION 0
#define CONNECTION AUTO_NEGOTIATION

#define BUF ((struct uip_eth_hdr *)&uip_buf[0])


#define RX_DATA_FILTER  0x000000ff
#define RX_VALID_FILTER 0x00100000
#define RX_FULL_FILTER  0x00040000
#define RX_EMPTY_FILTER 0x00800000


#define XEMAC_0 0
#define FIFOPORT  0x01000000
#define EMACDCR_BASEADDR 0x3fc


static volatile int phy_access_done = 0, phy_link_down = 0, phy_link_up = 0;

static void configure_emac(void)
{
  unsigned int result;
  Xuint32 macAddr;
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 17);
  
  if ( (result&0xE000) == 0xA000) {
    XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_EMACCONFIG, 0x80000000);
    LCD_Write("1000 baseT      ", "full duplex link");
  }
  else if ((result&0xE000) == 0x6000) {
    XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR,0,XGP_E0_EMACCONFIG,0x40000000);
    LCD_Write("100 baseT       ", "full duplex link");
  }
  else if ((result&0xE000) == 0x2000) {
    XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR,0,XGP_E0_EMACCONFIG,0x00000000);
    LCD_Write("10 baseT        ", "full duplex link");
  }
  else {
    LCD_Write("Half duplex     ", "not supported   ");
    return ;
  } 
  //configure address filtering
  // set MAC address of TEMAC
  macAddr = (0x000000ff&((Xuint32)UIP_ETHADDR0)) | (0x0000ff00&(((Xuint32)UIP_ETHADDR1)<<8)) |(0x00ff0000&(((Xuint32)UIP_ETHADDR2)<<16)) |(0xff000000&(((Xuint32)UIP_ETHADDR3)<<24)); 
  XGPEmac_mWriteAFReg(EMACDCR_BASEADDR, 0, XGP_E0_UNICASTADDRW0, macAddr);
  macAddr = ((Xuint32)UIP_ETHADDR4) | (((Xuint32)UIP_ETHADDR5)<<8);
  XGPEmac_mWriteAFReg(EMACDCR_BASEADDR, 0, XGP_E0_UNICASTADDRW1, macAddr);
  XGPEmac_mWriteAFReg(EMACDCR_BASEADDR, 0, XGP_E0_GENCONFIG, 0x0);
}

static void Ext_Exception_Handler (void *CallBackRef)
{
  unsigned int result;
  // read from PHY status register 
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 19);
  if ((result & 0x00000c00) == (0x00000c00)){
    phy_link_up = 1;
    configure_emac();
  }
  else if (result & 0x00000400){
    LCD_Write("Link down or not", "auto-negotiation");
    phy_link_down = 0;
  }
  else{
    LCD_Write("check link by   ", "pinging         ");
  }
  phy_access_done = 1;
}





void tapdev_init(){
  unsigned int result;
  XExc_Init(); 
  XExc_RegisterHandler(XEXC_ID_NON_CRITICAL_INT, 
                       (XExceptionHandler)Ext_Exception_Handler, 
                       (void *) NULL);
  XExc_mEnableExceptions(XEXC_NON_CRITICAL);
  XGPEmac_mWriteConfigReg ( EMACDCR_BASEADDR,
                            0,
                            XGP_E0_MGMTCONFIG,
                            XGP_MDIO_ENABLE_MASK | XGP_MDIO_CLOCK_DIV_100MHz
                          ); 

  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // Reset PHY
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  reset_phy_ethernet();
  reset_rx_fifo();
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // Set A-N Advertisement Regs for Full Duplex modes ONLY
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 4);
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,0,4,((result&0x0000FF5F)|0x00000140));
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 9);
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,0,9,((result&0x0000FEFF)|0x00000200));
  #if CONNECTION != AUTO_NEGOTIATION
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 0);
    XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,0,0,(result & 0x00000100));
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 0);
  #endif
  #if CONNECTION == C_100MBPS
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,0,0,(result | 0x0000a200));
  #endif
  #if CONNECTION == C_10MBPS
    XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,0,0,(result | 0x00008200));
  #endif
  #if CONNECTION == AUTO_NEGOTIATION
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 0);
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,0,0,(result | 0x00009200));
  #endif

  LCD_Write("Waiting for link", "                ");
  phy_access_done = 0;

  // set up interrupt from the PHY 
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR, 0, 0, 18, 0x6c00);
  while (phy_access_done == 0); // spinloop until PHY is setup
}

void tapdev_send(){
  u16_t x, first_array, second_array;
  lock_tx_fifo();
  stw(FIFOPORT, ((Xuint32) (uip_buf[0])));
  // changed to below to adapt to where data is pointed in this software.
  first_array = UIP_LLH_LEN + 40;
  second_array = uip_len - UIP_LLH_LEN-40;
  if(uip_len > first_array) {
    for(x = 0; x < first_array; ++x) {
    stw(FIFOPORT, ((Xuint32) (uip_buf[x])));
    }
    for(x=0; x < second_array; ++x) {
    stw(FIFOPORT, ((Xuint32) (uip_appdata[x])));
    }
  } else {
    for(x = 0; x < uip_len; ++x) {
    stw(FIFOPORT, ((Xuint32) (uip_buf[x]) ));
    }
  }
  stw(FIFOPORT, 0x00000100);
  stw(FIFOPORT, 0x00000100);
  unlock_tx_fifo();
}



int tapdev_read(){
  Xuint32 input;
  u16_t x, time_out=0;
  do {
    if(time_out>65530)
    {
      return 0;
    }
    x=0;
    time_out++;
    do { 
      input      = lwz(FIFOPORT);
      uip_buf[x] = (u8_t)(input & RX_DATA_FILTER);
      if (!(input & RX_EMPTY_FILTER)) 
      {
        x++;
      }
    } while (((input & RX_VALID_FILTER) || (input & RX_EMPTY_FILTER && x!=0)) && (!(input & RX_FULL_FILTER)));
    if ((input & RX_FULL_FILTER)){
      reset_rx_fifo();
    }
  } while ((input & RX_FULL_FILTER) || (x==0));
  return (x-1);
}
