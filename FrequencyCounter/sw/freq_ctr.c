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
// Filename:     freq_ctr.c
// 
// Description:    
// 1 Hz to 200 MHz Frequency Counter 
//
// Design Notes:
// Using 32 bit hardware registers:
// For 1 second reading, maximum event count is about 4x10^9 (4GHz)
// Period counter counts 100MHz pulses
//   
//-----------------------------------------------------------------------------
//-----------------------------------------------------------------------------
// Author:		g.steiner
// History:
// 
//
//-----------------------------------------------------------------------------

#include "xtime_l.h"

// Defines
#define uint32 unsigned int			// define an unsigned 32 bit integer
#define uint64 unsigned long long	// define an unsigned 64 bit integer
 
// tone generator -- frequency in Hz and duration in microseconds
void tone (int freq, int duration)
{
	int period, time, i;
	// compute period in microseconds
	period = 500000 / freq;
	// compute number of cycles to be played for duration
	time = duration /(period * 2);
	// play the tone
	for (i=0; i < time; i++)
		{GPIO_writeSound(0x1); usleep(period); GPIO_writeSound(0x0); usleep(period);}
	}

// tone_blink -- play one of three tones and flash matching lamp (0 to 2)
void tone_blink (int tone_select, int duration)
{
	GPIO_writeLED( 1 << tone_select);
	tone (400 * (tone_select+1), duration);
	GPIO_writeLED(0);
	}

// Int_Str -- convert binary number to BCD string equivalent
// Width is the number of digits to convert
// If trim is true then remove leading zeros
char *Int_Str (uint32 value, int width, int trim)
{
	static char asc_string[17];	// string to be built
	int digit,i;

	// loop extracting BCD digits
	for (i=1; i<=width; i++)
	{
		digit = value % 10; // extract low order digit
		asc_string[width - i] = digit+0x30;
		value = value / 10;
		}
	asc_string[width]=0; // add string terminator

	// trim leading zeros if trim is true
	if (trim == 1)
	{
		for (i=0; i< (width-1); i++)
			if (asc_string[i] == (char) 0x30)
				asc_string[i]= (char) 0x20;
			else break;
		}
		// LCD_Write ("ASCII String:", asc_string);
		// usleep(1000000);
	return asc_string;
	}

// Display Integer Diagnostic
// Call with a string for line 1 and integer for line 2
void display_int (char message[], int value)
{
	char asc_string[17];
	// convert integer to a string and display
	strcpy (asc_string, (char*) Int_Str(value,10,1));
	LCD_Write (message, asc_string);
	usleep(2000000);  // pause
	}	

//******************************************************************************
// Frequency Counter Main
//******************************************************************************

main() 
{

	// variables
	int 	i,j,lamp_on;
	uint32	 events, periods;		// Event and Period Coutners
	uint32	 decimal, fraction;		// Decimal and Fraction Portions of Results
	uint64	e,p;					// 64 bit scaled event and periods
	char 	line1[17], line2[17];	// LCD Output buffers
	char	units[4];				// Contains units for the measurement

	// fast loop through the LEDs to validate GPIO in simulation
	lamp_on = 0x1;
	for (i=0; i<8; i++)
	{
		GPIO_writeLED(lamp_on);
		lamp_on = ((lamp_on << 1) | (lamp_on >> 3)) & 0xf;
		}	

	// initialize the LCD
	LCD_Init();
	// write welcome message to display
	strcpy (line1, "Frequency Ctr");
	strcpy (line2, "Power PC");
	LCD_Write (line1, line2);
	// play a few tones
	tone_blink(2,500000);tone_blink(1,500000);tone_blink(4,500000);tone_blink(3,500000);
	for (i=0;i<4;i++) tone_blink(i,500000);

	//*********************************************
	// main routine - loop forever
	while (1) 
	{
		// turn on LED to flag sample start
		// USER uncomment this code to turn on LED indictaing start of sampling
		// GPIO_writeLED(1);
		// start the HW Frequency Counter
		GPIO_StartCounter();

//generate a frequency signal via the tone generator to be measured
// tone period is in microseconds
tone(1000,2000000);  // 10Hz for 2.0 seconds

		// loop up to 2.5 seconds waiting for completion
		for (i=1; i < 3; i++)
		{
			usleep (1000000);	// wait for .1 seconds
			periods = GPIO_readPeriod();	// read period counter
			if ((periods & 0x7fffffff) != 0) break; // exit if done flag is set
			}
		// turn off LED to flag completion
		// USER uncomment this code to turn on LED indictaing start of sampling
		// GPIO_writeLED(0);
		periods &= 0x7fffffff;	// strip done bit from period counter
		events = GPIO_readEvent();	// read event counter

// following is diagnostic code to display the Events and Periods on the LCD
// display_int("Events",events);
// display_int("Periods:",periods);

		// compute the frequency
		// if never completed then display error
		if ( i >= 3) 
			strcpy (line2, "No Signal Input");
		// else compute value of frequency
		else
		{
			// determine frequency range and compute frequency
			for (i=0; i < 3; i++)
			{
				switch (i)
				{
					case 0: {strcpy (units, " MHz"); break;}
					case 1: {strcpy (units, " KHz"); break;}
					default: {strcpy (units, " Hz"); break;}
					}  // end switch
				// compute decimal and fraction for answer
				// scale event counters for 64 bit arith & 100MHz
				e = (uint64) events * 100; p = periods;
				// compute decimal portion
				decimal = e / p;
				// compute fractional portion (6 digits)
				fraction = (((e - (uint64) decimal * p) * 1000000) / p);
				// if decimal portion is greater than 1 then exit
				if (decimal > 0) break;
				// if need to down-range then multipley event counter by 1000.
				events *= 1000;
				} // end for

			// convert decimal & fraction portions to a string
			strcpy (line2, (char*) Int_Str(decimal,4,1));
			strcat (line2, "."); 		// append the decimal point
			strcat (line2, Int_Str(fraction,6,0));
			strcat (line2, units);
			} // end else -- signal present
		// write message and frequency to display
		LCD_Write (line1, line2);
		usleep(200000);
		} //  end while
	return 0;
	}  // end main
