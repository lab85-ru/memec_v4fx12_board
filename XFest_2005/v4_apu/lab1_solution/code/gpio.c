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
//     (c) Copyright 2003-2004 Xilinx, Inc.
//     All rights reserved.
// 
//----------------------------------------------------------------------------
// Filename:     gpio.c
// 
// Description:   BRAM - OCM - GPIO Interface Module 
// 
//
// Design Notes:
//   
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

const XIo_Address LED_PORT = XPAR_LEDS_4BIT_BASEADDR;			// LED Port
//const XIo_Address IN_PORT  = XPAR_PUSH_BUTTONS_3BIT_BASEADDR;	// Input Port
const XIo_Address LCD_PORT = XPAR_LCD_10BIT_GPIO_BASEADDR;		// LCD Port
//const XIo_Address SND_PORT = XPAR_PIEZO_BASEADDR;				// Sound Port

// global variables
// LCD parameters 
#define lcd_buf_size 80		// buffer size of the LCD display
#define DSP_SET (0x38)		// b000111000 function set, 8 bit, 2 line, 5x7
#define DSP_ON  (0x0c)		// b000001100 display on, cursor off, blink off
#define DSP_MD  (0x06)		// b000000110 entry mode, increment, no shift
#define DSP_ADR (0x80)		// b010000000 set address to zero
#define DSP_CLR (0x01)		// b000000001 clear display

// GPIO Pin Assignments
/*
	Description		Code Bit	Output Bit
	LCD D0			0			9
	LCD D1			1			8
	LCD D2			2			7
	LCD D3			3			6
	LCD D4			4			5
	LCD D5			5			4
	LCD D6			6			3
	LCD D7			7			2
	LCD RS			8			1
	LCD EN			9			0

	Sound			0			0

	LED 1			1			4
	LED 2			2			3
	LED 3			3			2				
	LED 4			4			1

	Description		Code Bit	Input Bit
	SW 1			0			2
	SW 2			1			1
	SW 3			2			0
*/

#define SWITCH_MASK   0x00000007

// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
void GPIO_writeLED( Xuint32 data )
{
	XIo_Out32((XIo_Address)LED_PORT, ~data ); // Write LED bits
	}

// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
//void GPIO_writeSound( Xuint32 data )
//{
//	XIo_Out32((XIo_Address)SND_PORT, data ); // Write Sound bit
//} 

// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
void GPIO_writeLCD( Xuint32 data )
{
	XIo_Out32((XIo_Address)LCD_PORT, data); // write LCD bits
	} 

// Using XIo_* functions or macros provided by Xilinx
// Set -DUSE_IO_MACROS compiler flag to pick the inline MACRO code
// versions of the XIo_* functions
//Xuint32 GPIO_readSwitch(void)
//{
//	Xuint32 tmp32;
//	tmp32 = XIo_In32( (XIo_Address)IN_PORT ); // Read Input Port
//	return(~tmp32 & SWITCH_MASK); // Return switch bits
//	} 

// tone generator -- frequency in Hz and duration in microseconds
void tone (int freq, int duration)
{
	int period, time, i;
	// compute period in microseconds
	period = 500000 / freq;
	// compute number of cycles to be played for duration
	time = duration /(period * 2);
	// play the tone
//	for (i=0; i < time; i++)
//		{GPIO_writeSound(0x1); usleep(period); GPIO_writeSound(0x0); usleep(period);}
	}

// tone_blink -- play one of three tones and flash matching lamp (0 to 2)
void tone_blink (int tone_select, int duration)
{
	GPIO_writeLED( 1 << tone_select);
	tone (400 * (tone_select+1), duration);
	GPIO_writeLED(0);
	}

// low level LCD driver
void lcd_out (int code) 
{
	// delay 50 usec between writes
	// present data to the display
	GPIO_writeLCD (code); usleep (50);
	// raise the enable line
	GPIO_writeLCD (code | 0x200 ); usleep (50);
	// lower enable line
	GPIO_writeLCD (code); usleep (50);
	}

// Initialize LCD
void LCD_Init(void) 
{
	int i;

	// delay 12.5ms after processor reset
	usleep (12500);
	// output Display Set 4 times with 50ms delay
	for (i=0; i < 4; i++)
		{ lcd_out (DSP_SET); usleep (50000); }
	// clear the display
	lcd_out (DSP_CLR); usleep (50000);
	// turn display on
	lcd_out (DSP_ON); usleep (50000);
	// set display mode
	lcd_out (DSP_MD); usleep (50000);
	// set display address
	lcd_out (DSP_ADR); usleep (50000);
	}

// write two strings to display
void LCD_Write(char line1[], char line2[])
{
 	int buf[lcd_buf_size]; // display buffer (integer for easier conversion to 10 bits later)
	int i;
	// clear the buffer
	for (i=0; i < lcd_buf_size; i++) buf[i] = ' ';
	// copy lines 1 and 2 to the buffer at locations zero and 40
	for (i=0; i < strlen(line1); i++) buf[i] = line1[i];
 	for (i=0; i < strlen(line2); i++) buf[i+40] = line2[i];
	// set display address to zero
	lcd_out (DSP_ADR); usleep (5000);
	// low level write 80 characters to display
	for (i=0; i < lcd_buf_size; i++) lcd_out(buf[i] | 0x100);
	}
