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
// Filename:     lcd.c
// 
// Description:    
// Two Line by 16 Character LCD Display Driver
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

#include "xtime_l.h"
// global variables
// LCD parameters 
#define lcd_buf_size 80		// buffer size of the LCD display
#define DSP_SET 0x38		// b000111000 function set, 8 bit, 2 line, 5x7
#define DSP_ON  0x0c		// b000001100 display on, cursor off, blink off
#define DSP_MD  0x06		// b000000110 entry mode, increment, no shift
#define DSP_ADR 0x80		// b010000000 set address to zero
#define DSP_CLR 0x01		// b000000001 clear display

// low level LCD driver
void lcd_out (int code) 
{
	// delay 50 usec between writes
	// present data to the display
	GPIO_writeLCD (code); usleep (50);
	// raise the enable line
	GPIO_writeLCD ((code) | 0x200 ); usleep (50);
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


