/******************************************************************************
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
*       (c) Copyright 2008 Xilinx Inc.
*       All rights reserved.
*
******************************************************************************/

/*****************************************************************************/
/**
* @file push_button_test.c
*
*
* This file contains the application for testing the Pushbutton & LED
* functionality for the Virtex-4 ML403 Development kit.
*
* @note     None.
*
* <pre>
*
* MODIFICATION HISTORY:
*
* Ver   Who  Date     Changes
* ----- ---- -------- --------------------------------------------------------
* 1.00  sun  02/29/08  First release.
* </pre>
*
******************************************************************************/

#include "xgpio_l.h"
#include "xutil.h"
#include <stdlib.h>
#include <stdio.h>
#include "xgpio.h"
#include "xparameters.h"
#include "helloworld_demo.h"


void push_button_app(){

	u32 Button = 0;

	/*
	 * Set gpio bits to input
	 */
	XGpio_mSetDataDirection(XPAR_PUSH_BUTTONS_POSITION_BASEADDR, 1, 0x00003E00);

	/*
	 * Set gpio bits to all output
	 */
	XGpio_mSetDataDirection(XPAR_LEDS_4BIT_BASEADDR, 1, 0xFFFFFFF0);

	xil_printf("Button and LED Test\r\n\r\n");

	xil_printf("Press West Button & see if LED 0 glows\r\n\r\n");
	Button =0;
	while (Button == 0){
		Button = XGpio_mGetDataReg(XPAR_PUSH_BUTTONS_POSITION_BASEADDR, 1) & 0x00000008;
	}
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, Button);

	xil_printf("Press South Button & see if LED 1 glows\r\n\r\n");
	Button =0;
	while (Button == 0){
		Button = XGpio_mGetDataReg(XPAR_PUSH_BUTTONS_POSITION_BASEADDR, 1) & 0x00000004;
	}
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, Button);

	xil_printf("Press East Button & see if LED 2 glows\r\n\r\n");
	Button = 0;
	while (Button == 0){
		Button = XGpio_mGetDataReg(XPAR_PUSH_BUTTONS_POSITION_BASEADDR, 1)  & 0x00000002;
	}
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, Button);

	xil_printf("Press North Button & see if LED 3 glows\r\n\r\n");
	Button =0;
	while (Button == 0){
		Button = XGpio_mGetDataReg(XPAR_PUSH_BUTTONS_POSITION_BASEADDR, 1) & 0x00000001;
	}
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, Button);

	xil_printf("Press Centre Button & see if all the 4 LED  glows\r\n\r\n");
	Button =0;
	while (Button == 0){
		Button = XGpio_mGetDataReg(XPAR_PUSH_BUTTONS_POSITION_BASEADDR, 1)  & 0x00000010;
	}
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0xF);
}

