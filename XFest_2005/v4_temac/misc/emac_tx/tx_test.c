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
#include "ll_temac_driver.h"
#include "sleep.h"
#include "xgpemac_l.h"

#define UART_BASEADDR XPAR_RS232_BASEADDR
#define UART_CLOCK    XPAR_XUARTNS550_CLOCK_HZ
#define UART_BAUDRATE 38400

#define EMACDCR_BASEADDR 0x10C /* 0x100 + 12 (see ug018.pdf) */

#define PHY_ADDR      (0x00000004)

unsigned char bDescriptor []  = {
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00
};

unsigned char arpFrame[] = {
/*00*/  0xFF, /* DST MAC ADDRESS */
/*01*/  0xFF,
/*02*/  0xFF,
/*03*/  0xFF,
/*04*/  0xFF,
/*05*/  0xFF,
/*06*/  0x00, /* SRC MAC ADDRESS */
/*07*/  0x01,
/*08*/  0x02,
/*09*/  0x03,
/*10*/  0x04,
/*11*/  0x05,
/*12*/  0x08, /* Ethernet Type Field: ARP 0x0806 */
/*13*/  0x06,
/*14*/  0x00, /* START ARP HEADER: Hardware Type: 0x0001 == Ethernet */
/*15*/  0x01,
/*16*/  0x08, /* Protocol Type: 0x0800 == IP */
/*17*/  0x00,
/*18*/  0x06, /* Hardware Address Length = 6 */
/*19*/  0x04, /* Protocol Address Length = 4 */
/*20*/  0x00, /* Opcode: 1 = Request, 2 = Reply */
/*21*/  0x01,
/*22*/  0x00, /* Sender Hardware Address */
/*23*/  0x01,
/*24*/  0x02,
/*25*/  0x03,
/*26*/  0x04,
/*27*/  0x05,
/*38*/  0xC0, /* Sender Protocol Address 192.168.0.175 */
/*39*/  0xA8,
/*40*/  0x00,
/*41*/  0xAF,
/*32*/  0x00, /* Target Hardware Address = 00-00-00-00-00-00 */
/*33*/  0x00,
/*34*/  0x00,
/*35*/  0x00,
/*36*/  0x00,
/*37*/  0x00,
/*38*/  0xC0, /* Target Protocol Address 192.168.0.1 */
/*39*/  0xA8,
/*40*/  0x00,
/*41*/  0x01
};


unsigned char inbuf[1600];

//*****************************************************************************
//
// Main Entry Point
//
//*****************************************************************************

int main ()
{
  unsigned int result;
  unsigned int tmp;
  int i;
  int counter;

  XUartNs550_SetBaud(UART_BASEADDR, UART_CLOCK, UART_BAUDRATE);
  XUartNs550_mSetLineControlReg(UART_BASEADDR, XUN_LCR_8_DATA_BITS);

  xil_printf("\r\n\n");

  xil_printf("Memec V4LC FX12 Ethernet Transmit Test\r\n\n");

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
  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 4);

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



  // Enable EMAC TX and RX
  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_TXCONFIG);
  XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_TXCONFIG,
      result|0x10000000);


  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_RXCONFIGW1);
  XGPEmac_mWriteConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_RXCONFIGW1,
      result|0x10000000);

  
  usleep(50000);


  while(1) {
    usleep(100000);
    sendFrame(arpFrame, 42, bDescriptor);
    recvFrame(inbuf, &tmp, &inbuf[1520]);
    if (tmp > 0) {
      xil_printf("Frame Received (%d bytes)\r\n", tmp);
      for (i=0 ; i < tmp ; i++) {
        xil_printf("%02x ", inbuf[i]);
        if (!( (i+1)%16) )
          xil_printf("\r\n");
      }
      if (!i) xil_printf("Nothing received\r\n");
      else xil_printf("\r\n");
      xil_printf("\r\n");
    }
  }

  xil_printf("\r\ndone\r\n");

  while(1);
  
  return 0;
}

