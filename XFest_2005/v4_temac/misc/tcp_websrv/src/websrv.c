/******************************************************************************
*                           ****************************
*                           ** Copyright Xilinx, Inc. **
*                           ** All rights reserved.   **
*                           ****************************
*
*       XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
*       AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
*       SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
*       OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
*       APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
*       THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
*       AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
*       FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
*       WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
*       IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
*       REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
*       INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
*       FOR A PARTICULAR PURPOSE.
*
*       (c) Copyright 2004 Xilinx Inc.
*       All rights reserved.
*
******************************************************************************/
#include <stdio.h>
#include "xparameters.h"
#include "xbasic_types.h"
#include "xstatus.h"
#include "xpseudo_asm.h"
#include "xio.h"
#include "xuartns550_l.h"
#include "sleep.h"
#include "xgpemac_l.h"
#include "xtime_l.h"

// LWIP Includes
#include "netif/xemacif.h"
#include "lwip/tcp.h"
#include "lwip/memp.h"
#include "netif/etharp.h"


#include "echo.h"

#define UART_BASEADDR XPAR_RS232_BASEADDR
#define UART_CLOCK    XPAR_XUARTNS550_CLOCK_HZ
#define UART_BAUDRATE 38400

#define EMACDCR_BASEADDR 0x10C /* 0x100 + 12 (see ug018.pdf) */

#define PHY_ADDR      (0x00000004)
#define LWIP_TIMER_CYCLES ( (75000000 * 3) / 1000 * TCP_TMR_INTERVAL )



// Static Global Variables
static u8_t my_timer;
static u8_t my_arptimer;

// External Global Variables
extern u32_t tcp_ticks;       /* defined in lwip/src/core/tcp.c */

//*****************************************************************************
//
// my_tmr - Called Periodically to dispatch TCP and ARP timers
//
//*****************************************************************************
//
void my_tmr(void)
{
  ++my_timer;
  if (my_timer == 10) {
    my_timer = 0;
  }

  if (my_timer & 1) {
    tcp_fasttmr();
  }

  if (my_timer == 0 || my_timer == 5) {
    tcp_slowtmr();
    ++my_arptimer;
    if (my_arptimer == 20) {
      my_arptimer = 0;
      etharp_tmr();
    }
  }

  if (my_timer == 0) {
    xil_printf(" %d ", my_timer);
  }

#if 0
  if(my_timer%2 == 0) {
    /* Call tcp_fasttmr() every 200 ms, i.e.,
     * every other timer my_tmr() is called. */
    tcp_fasttmr();
  }

  if(my_timer%5 == 0) {
    /* Call tcp_slowtmr() every 500 ms, i.e.,
     * every fifth timer my_tmr() is called. */
    tcp_slowtmr();
  }

  if (tcp_ticks%20 == 0) {
      /* Call etharp_tmr() every 20th call to tcp_slowtmr().
       * tcp_ticks is a global var defined in core/tcp.c */
      etharp_tmr();
  }

  if (my_timer%10) {
    xil_printf(" %d ", my_timer);
  }
#endif
}

//*****************************************************************************
//
// Main Entry Point
//
//*****************************************************************************

int main ()
{
  struct ip_addr ipaddr, netmask, gw;
  struct netif *default_netif;
  XTime ml_base, ml_new, ml_offset;
  //int waiting_for_timer = 1;
  char fullmac[6] = {0x00, 0x01, 0x02,
                     0x03, 0x04, 0x05};
  char ip[4] =      {192,168,0,175};
  char subnet[4] =  {255,255,255,0};
  char gateway[4] = {192,168,0,1};

  unsigned int result;
  unsigned int tmp;
  int i;
  int counter;

  XUartNs550_SetBaud(UART_BASEADDR, UART_CLOCK, UART_BAUDRATE);
  XUartNs550_mSetLineControlReg(UART_BASEADDR, XUN_LCR_8_DATA_BITS);

  xil_printf("\r\n\n");
  xil_printf("Memec V4LC FX12 TCP/IP Server\r\n\n");

  /* Set up MII management registers to write to PHY  */
  XGPEmac_mWriteConfigReg ( EMACDCR_BASEADDR,
                            0,
                            XGP_E0_MGMTCONFIG,
                            XGP_MDIO_ENABLE_MASK | XGP_MDIO_CLOCK_DIV_75MHz
                          );

  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // Reset PHY
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  xil_printf("PHY Hard Reset.");
  XGPEmac_mWriteReg(0x00000030, 0, 0x20000000);
  usleep(500000);
  xil_printf(".");
  XGPEmac_mWriteReg(0x00000030, 0, 0x00000000);
  usleep(500000);
  xil_printf(".\r\n\r\n");
  
  xil_printf("Reading PHY Regs through DCR\r\n\r\n");
  for (i=0 ; i<32 ; i+=4) {
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i);
    xil_printf("R%02d: 0x%08X  ", i, result);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i+1);
    xil_printf("R%02d: 0x%08X  ", i+1, result);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i+2);
    xil_printf("R%02d: 0x%08X  ", i+2, result);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i+3);
    xil_printf("R%02d: 0x%08X\r\n", i+3, result);
  }

  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // Set A-N Advertisement Regs for Full Duplex modes ONLY
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 4);
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,PHY_ADDR,4,((result&0x0000FF5F)|0x00000140));

  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 9);
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,PHY_ADDR,9,((result&0x0000FEFF)|0x00000200));

  // Soft reset the PHY
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 0);
  XGPEmac_mSetPcsReg(EMACDCR_BASEADDR,0,PHY_ADDR,0,(result | 0x00009200));
  
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // Wait for a PHY Link...
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  xil_printf("Waiting for Link");

  counter=0;
  do {
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 1);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 1);
    tmp = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 15);
    xil_printf(".");
    usleep(100000);
    counter ++;
  } while ( !((result&0x00000004) && (result&0x00000020)) && !(counter==60) );
  
  if (counter == 60) {
    xil_printf("\r\n\nLink Failed.\r\n");
    xil_printf(" [PHY reg 1 : 0x%08X] ", result);
    xil_printf(" [PHY reg 15: 0x%08X]\r\n\r\n", tmp);
    return -1;
  }

  xil_printf("\r\nLink Up!\r\n");
  
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // At which speed are we operating?
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -


  usleep(500000);
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 25);
  xil_printf("REG 1: 0x%08X\r\n", result);


  if ( (result&0x0600) == 0x0600) {
    XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_EMACCONFIG, 0x80000000);

    xil_printf("1000BASE-T, FD\r\n");
  }
  else if ((result&0x0400) == 0x0400 | (result&0x0700) == 0x0300) {
    XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR,0,XGP_E0_EMACCONFIG,0x40000000);
    xil_printf("100BASE-X, FD\r\n");
  }
  else if ((result&0x0700) == 0x0200 | (result&0x0700) == 0x0100) {
    XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR,0,XGP_E0_EMACCONFIG,0x00000000);
    xil_printf("10BASE-T, FD\r\n");
  }
  else {
    xil_printf("Can not support half duplex connections.\r\n");
    xil_printf("Try another Ethernet port and hit \"CPU Reset\"\r\n");
    return -1;
  }

  sleep(2);

  /*-----------------------------------------------------------------------*/
  /* Timer Inits                                                           */
  /*-----------------------------------------------------------------------*/
  ml_offset = LWIP_TIMER_CYCLES;
  printf("\r\n");
  printf("LWIP_TIMER_CYCLES=%d\r\n", LWIP_TIMER_CYCLES);
  printf("TCP_TMR_INTERVAL=%d\r\n", TCP_TMR_INTERVAL);
  printf("TCP_FAST_INTERVAL=%d\r\n", TCP_FAST_INTERVAL);
  printf("TCP_SLOW_INTERVAL=%d\r\n", TCP_SLOW_INTERVAL);

  /*-----------------------------------------------------------------------*/
  /* Do LWIP System Inits                                                  */
  /*-----------------------------------------------------------------------*/
#ifdef STATS
  stats_init();
#endif /* STATS */
  xil_printf("\r\nInitializing Memory Structures.");
  sys_init();
  mem_init();
  xil_printf(".");
  memp_init();
  xil_printf(".");
  pbuf_init();
  xil_printf(" done.\r\n");

  /*-----------------------------------------------------------------------*/
  /* Set host addresses                                                    */
  /*-----------------------------------------------------------------------*/
  //xemacif_setmac( (u8_t *) fullmac);                        //Set MAC
  IP4_ADDR(&gw, gateway[0],gateway[1],gateway[2],gateway[3]);//Set gateway
  IP4_ADDR(&ipaddr, ip[0],ip[1],ip[2],ip[3]);                //Set ip
  IP4_ADDR(&netmask,subnet[0],subnet[1],subnet[2],subnet[3]);//Set subnet msk

  /*-----------------------------------------------------------------------*/
  /* Initialize netif                                                      */
  /*-----------------------------------------------------------------------*/
  netif_init();

  /*-----------------------------------------------------------------------*/
  /* Initialize TCP Stack                                                  */
  /*-----------------------------------------------------------------------*/
  tcp_init();

  /*-----------------------------------------------------------------------*/
  /* Set the network interface... we set the default for our settings      */
  /*-----------------------------------------------------------------------*/
  default_netif = 
      netif_add(&ipaddr, &netmask, &gw, NULL, xemacif_init, ip_input);
  netif_set_default(default_netif);

  /*-----------------------------------------------------------------------*/
  /* create new tcp pcb and start applications                             */
  /*-----------------------------------------------------------------------*/
  echo_init();
  httpd_init();

  // Get the current Time-Base Register Value offset it by ml_offset
  //XTime_SetTime(0);
  XTime_GetTime(&ml_base);
  ml_base;

  /*-----------------------------------------------------------------------*/
  // Enable EMAC TX and RX
  /*-----------------------------------------------------------------------*/
  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_TXCONFIG);
  XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_TXCONFIG,
      result|0x10000000);

  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_RXCONFIGW1);
  XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_RXCONFIGW1,
      result|0x10000000);


  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // Main Schedule Loop
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  my_timer = 0;
  my_arptimer = 0;

  while (1) {
    while (1) {
      xemacif_input(default_netif);
      XTime_GetTime(&ml_new);

      if ( ml_new >= (ml_base+LWIP_TIMER_CYCLES) ) {
        XTime_GetTime(&ml_base);
        my_tmr(); 
      }
    }
  }

  return 0;
}

