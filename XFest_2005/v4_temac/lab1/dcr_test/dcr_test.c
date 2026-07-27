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

//*****************************************************************************
//
// PHY Printing Functions
//
//*****************************************************************************

/* This routine prints the pcs control register 0 */
print_pcs_control( void )
{
  Xuint32 config;
  config = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 0);
  xil_printf("PCS Control Reg 0\r\n");
  xil_printf("\r\n");
  xil_printf("0.14 Loopback:        %s\r\n", config & 0x4000 ? "TRUE":"FALSE");
  xil_printf("0.12 Auto-Neg Enable: %s\r\n", config & 0x1000 ? "TRUE":"FALSE");
  xil_printf("0.11 Power Down:      %s\r\n", config & 0x0800 ? "TRUE":"FALSE");
  xil_printf("0.10 Isolate:         %s\r\n", config & 0x0400 ? "TRUE":"FALSE");
  xil_printf("\r\n");
}

/* This routine prints the pcs status register 1 */
print_pcs_status( void )
{
  Xuint32 config;
  config = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, 0, 1);
  xil_printf("PCS Status Reg 1\r\n");
  xil_printf("\r\n");
  xil_printf("1.5  Auto-Neg. Complete:  %s\r\n", config & 0x20 ? "TRUE" : "FALSE");
  xil_printf("1.4  Remote Fault:        %s\r\n", config & 0x10 ? "TRUE" : "FALSE");
  xil_printf("1.2  Link Status:         %s\r\n", config & 0x04 ? "UP  " : "DOWN");
  xil_printf("\r\n");
}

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

  XUartNs550_SetBaud(UART_BASEADDR, UART_CLOCK, UART_BAUDRATE);
  XUartNs550_mSetLineControlReg(UART_BASEADDR, XUN_LCR_8_DATA_BITS);

  xil_printf("\r\n\n");

  xil_printf("Memec V4LC FX12 Ethernet Register Test\r\n\n");

  /* Set up MII management registers to write to PHY  */
  XGPEmac_mWriteConfigReg ( EMACDCR_BASEADDR,
                            0,
                            XGP_E0_MGMTCONFIG,
                            XGP_MDIO_ENABLE_MASK | XGP_MDIO_CLOCK_DIV_75MHz
                          );

  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_RXCONFIGW0);
  xil_printf("EMAC Rx 0 = 0x%0X\r\n", result);

  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_RXCONFIGW1);
  xil_printf("EMAC Rx 1 = 0x%0X\r\n", result);

  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_EMACCONFIG);
  xil_printf("EMAC Config Reg = 0x%0X\r\n", result);

  result = XGPEmac_mReadConfigReg(EMACDCR_BASEADDR, 0, XGP_E0_MGMTCONFIG);
  xil_printf("EMAC MgmtReg = 0x%0X\r\n", result);

  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 0);
  xil_printf("PHY Reg 0 = 0x%0X\r\n", result);

  result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, 1);
  xil_printf("PHY Reg 1 = 0x%0X\r\n", result);



  xil_printf("Reading PHY Regs through DCR\r\n\r\n");
  for (i=0 ; i<32 ; i+=4) {
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i);
    xil_printf("REG%02d: 0x%08X  ", i, result);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i+1);
    xil_printf("REG%02d: 0x%08X  ", i+1, result);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i+2);
    xil_printf("REG%02d: 0x%08X  ", i+2, result);
    result = XGPEmac_mGetPcsReg(EMACDCR_BASEADDR, 0, PHY_ADDR, i+3);
    xil_printf("REG%02d: 0x%08X\r\n", i+3, result);
  }

  
  while(1);
  
  return 0;
}

