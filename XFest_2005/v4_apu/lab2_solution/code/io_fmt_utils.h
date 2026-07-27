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
// Filename:     io_fmt_utils.h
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

// int_str -- convert binary number to BCD string equivalent
// Width is the number of digits to convert
// If trim is true then remove leading zeros
char *int_str (int value, int width, int trim);

// Int_Str -- convert binary number to signed BCD string equivalent
// with no leading zeros
char *int_str_trim (int value);

// float_str -- convert a float to a fixed point number
// The float input, 'val', is formatted to a fixed number of
// decimal places, 'dp'
void *float_to_string(float val, int dp); 

// print_float -- print a floating point number 
//    with 11 digits to the right of the decimal
void print_float (float val);

// Display String and Integer on LCD
// Call with a string for line 1 and integer for line 2
// Delay for awhile after displaying
// Routine is useful for diagnostics and displaying a variable during debug
void LCD_int_out (char *message, int value);

// Output String and Integer to UART
// Call with a string and an integer for output
// Routine is useful for diagnostics and displaying a variable during debug
void UART_int_out (char *message, int value);
