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
//----------------------------------------------------------------------------

//----------------------------------------------------------------------------
// Filename:     io_fmt_utils.c
// 
// Description:   io formatting routines for integers and float 
// 
//
// Design Notes:
//
//
// lightweight interger and float to string functions
// I/O routines for display and uart 
// useful for printing and displaying local variables during code debug
//   
//-----------------------------------------------------------------------------
//-----------------------------------------------------------------------------
// Xilinx APD
// History:
// 
//
//-----------------------------------------------------------------------------

#include <math.h>

// Defines

// int_str -- convert binary number to BCD string equivalent
// Width is the number of digits to convert
// If trim is true then remove leading zeros
char *int_str (int value, int width, int trim)
{
	static char asc_string[21];	// string to be built
	int digit,save_value,i,j;
	char sign;

	if (width > 10) width = 10; // Set maximum number length
	
	save_value = value; // save a copy of the initial number
	value = abs(value); // take absolute value
	// loop extracting BCD digits
	for (i=1; i<=width; i++)
	{
		digit = value % 10; // extract low order digit
		asc_string[width - i] = digit+0x30;
		value = value / 10;
		}
	asc_string[width]=0; // add string terminator

	// trim leading zeros and insert sign if trim is true
	if (trim == 1)
	{
		// search for first significant digit
		for (i=0; i< (width-1); i++)
			if (asc_string[i] != (char) 0x30) break;
		// insert the sign if negative
		if (save_value < 0)
		{
			i --;
			asc_string[i] = (char) "-"; // insert the sign
			}
		// copy string left adjusted
		for (j = 0; j <= (width - i); j++)
			asc_string [j] = asc_string [j+i];
		}
	return asc_string;
	}

// Int_Str -- convert binary number to signed BCD string equivalent
// with no leading zeros
char *int_str_trim (int value)
{
	return int_str (value, 10, 1);
	}

// float_str -- convert a float to a fixed point number
// The float input, 'val', is formatted to a fixed number of
// decimal places, 'dp'

void *float_to_string(float val, int dp) 
{
	int dpVal=1;
	int dp1, intPart, fracPart;
	static char asc_string[41];	// string to be built

 	if(dp>8) dp=8;         // set a maximum number of decimal places
	dp1 = dp;
	intPart=(int)val;
	//Extract the fractional part
	//Generate the required scale factor
	while (dp1>0) { dpVal=dpVal*10; dp1--;}
	// Compute fraction
	fracPart=(int) fabsf((val - intPart) *dpVal + 0.5F);
	strcpy (asc_string, int_str_trim (intPart)); // place integer portion in string
	strcat(asc_string, "."); // add decimal
	strcat(asc_string, int_str (fracPart,dp,0)); // extract the decimal portion
	return asc_string;
 	}

// print_float -- print a floating point number 
//    with 11 digits to the right of the decimal
void print_float (float val)
{
	char *string1;

	string1 = float_to_string (val,5);
	xil_printf (string1);
	}

// Display String and Integer on LCD
// Call with a string for line 1 and integer for line 2
// Delay for awhile after displaying
// Routine is useful for diagnostics and displaying a variable during debug
void LCD_int_out (char *message, int value)
{
	char asc_string[17];
	// convert integer to a string and display
	strcpy (asc_string, (char*) int_str_trim(value));
//	LCD_Write (message, asc_string);
//	usleep(2000000);  // pause
	}	

// Output String and Integer to UART
// Call with a string and an integer for output
// Routine is useful for diagnostics and displaying a variable during debug
void UART_int_out (char *message, int value)
{
	char asc_string[17];
	// convert integer to a string and display
	strcpy (asc_string, (char*) int_str_trim(value));
	xil_printf (message);
	xil_printf (asc_string, "\r\n");
	}	

// Compute and display MFLOPS
// Input is time in microseconds and number of floating point calculations

void Calc_MFLOPS (int count, int tTotal)
{
	float flops;
	xil_printf (" MFLOPS: ");
	flops = (float) count / (float) tTotal;
	print_float ((float) flops); xil_printf(" ");
	}
