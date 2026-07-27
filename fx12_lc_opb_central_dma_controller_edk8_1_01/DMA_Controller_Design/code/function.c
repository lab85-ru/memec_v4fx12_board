//-------------------------------------------------------------------------------
//--    _____
//--   /     \
//--  /____   \____
//-- / \===\   \==/
//--/___\===\___\/  AVNET
//--     \======/   DESIGN
//--      \====/    SERVICES
//-------------------------------------------------------------------------------
//--
//-- Title: 	
//-- Program: 	
//-- Filename:	function.c
//--
//-- FPGA: 		
//-- Author(s):	Nasser Poureh
//-- Date:		
//--
//-- Purpose:
//--
//-- Disclaimer:
//--	Avnet, Inc. makes no warranty for the use of this code or design.  
//--	This code is provided  "As Is". Avnet, Inc assumes no responsibility for 
//--	any errors, which may appear in this code, nor does it make a commitment 
//--	to update the information contained herein. Avnet, Inc specifically 
//--	disclaims any implied warranties of fitness for a particular purpose.
//--       			 Copyright (c) 2005 Avnet, Inc.
//--               			 All rights reserved.
//--
//-------------------------------------------------------------------------------
//-- Revision List
//-- Version		Date		Changes
//-- 1.0					
//--							
//-------------------------------------------------------------------------------

#include "xuartlite_l.h"
#include "xparameters.h"
#include "function.h"
#include "xgpio_l.h"

#define true 1




//	The following function initializes the GPIO ports. GPIO1 is configured to
//	be output, while GPIO2 is configured to be an input port.
void initialize_all()
{
	XGpio_mSetDataDirection(XPAR_LEDS_4BIT_BASEADDR, 1, 0x0);
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x0);
	return;
}





//	The following function provides a variable delay based on the value of
//	the loop_count. The delay is only used when flashing the User LEDs.
void _wait(loop_count)
int	loop_count;
{
	int	sum, data;
	sum	= 0;

	for (data = 0; data < loop_count; data++) {
		sum = (data << 8);
	}
  	return;
}



//	The following function provides a simple print routine to print
//	characters to the UART. If stdio.h is included in the main program and
//	the UART is set to be STDIN/STDOUT, then a simple printf() function could
//	also be used.
void printf_uart(char *s)
{
	while (*s)
	{
		XUartLite_SendByte(XPAR_RS232_BASEADDR,*s);
		while (XUartLite_mIsTransmitFull(XPAR_RS232_BASEADDR) == true) {
		};
		s++;
	}
	return;
}




//	The following function displays an integer in binary format.
void printf_data(int data, int start_shift, int end_shift)
{
	int i, val;

	for (i = start_shift; i < end_shift; i++) {
		val = (data << i) & 0x80000000;
		if (val == 0x80000000) {
			printf_uart("1");
		}
		else {
			printf_uart("0");
		}
	}
	printf_uart("\n\r");
}





//	The following function writes to the User LEDs.
void user_led_write(int data)
{
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, data);
	return;
}







