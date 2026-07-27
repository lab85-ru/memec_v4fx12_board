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
//     (c) Copyright 2003 Xilinx, Inc.
//     All rights reserved.
// 
//----------------------------------------------------------------------------
//----------------------------------------------------------------------------

//----------------------------------------------------------------------------
// Filename:     gpio.c
// 
// Description:   BRAM - OCM - GPIO Interface Module 
// 
//
// Design Notes:
//   
//-----------------------------------------------------------------------------
//-----------------------------------------------------------------------------
// Xilinx APD
// History:
// 
//
//-----------------------------------------------------------------------------

// Defining USE_IO_MACROS before xio.h include statement to pick up
// inline code version of XIo_Out* and XIo_In*.
// Using these macros prevents a function call within an I/O function call
// and improves performance at the expense of additional memory usage.
// Comment out the #define below, if the function call version of the
// XIo_* routines are desired.
#define USE_IO_MACROS
#include "xio.h"
#include "xparameters.h"

/******************************************************************************
*  Static data section
******************************************************************************/

// definitions for the input and output ports
// ports are mapped into the defined io register area of block ram
/***** IMPORTANT!!! THESE MUST BE DECLARED A static variables!!!!**************/

//	Xuint32 OUT_PORT[1] __attribute__ ((section(".io_reg"))) = { 0 }; // Address 0
//	Xuint32 IN_PORT[1]  __attribute__ ((section(".io_reg"))) = { 0 }; // Address 4

// GPIO Pin Assignments
/*
	Description		Code Bit	Output Bit
	LCD D0			0			31
	LCD D1			1			30
	LCD D2			2			29
	LCD D3			3			28
	LCD D4			4			27
	LCD D5			5			26
	LCD D6			6			25
	LCD D7			7			24
	LCD RS			8			23
	LCD EN			9			22

	LED 1			0			31
	LED 2			1			30
	LED 3			2			29				
	LED 4			3			28

	Description		Code Bit	Input Bit
	SW 1			0			31
	SW 2			1			30
	SW 3			2			29
*/

#define SWITCH_MASK 7

// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
// Read-Modify-Write (RMW) Output Port
void GPIO_writeLED( Xuint32 data )
{
Xuint32 tmp32;

  tmp32 = XIo_In32( (XIo_Address)XPAR_LEDS_4BIT_BASEADDR); //OUT_PORT ); // Read Output Port
  XIo_Out32((XIo_Address)XPAR_LEDS_4BIT_BASEADDR, ~data  ); // MW LED bits
}



// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
// Read-Modify-Write (RMW) Output Port
void GPIO_writeLCD( Xuint32 data )
{
//Xuint32 tmp32;

//  tmp32 = XIo_In32( (XIo_Address)XPAR_OPB_GPIO_0_BASEADDR); //OUT_PORT ); // Read  Output Port
  XIo_Out32( (XIo_Address)XPAR_OPB_GPIO_0_BASEADDR, data ); // MW LCD bits
} 



// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
Xuint32 GPIO_readSwitch(void)
{
Xuint32 tmp32;

  tmp32 = XIo_In32( (XIo_Address)XPAR_PUSH_BUTTONS_3BIT_BASEADDR); //IN_PORT ); // Read Input Port
  return(~tmp32 & SWITCH_MASK); // Return switch bits
} 
