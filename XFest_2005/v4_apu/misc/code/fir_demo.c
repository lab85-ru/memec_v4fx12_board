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
// Filename:     fir_demo.c
// 
// Description:   floating point fir filter demo 
// 
//
// Design Notes:
//
//
//-----------------------------------------------------------------------------
//-----------------------------------------------------------------------------
// Xilinx APD
// History:
// 
//
//-----------------------------------------------------------------------------

//#define FPU_PRESENT         // uncomment when hardware FPU is present

// system libraries
#include <stdio.h>
#include <stdlib.h>
#include <xcache_l.h>			// cache library
// libraries created for this program
#include <io_fmt_utils.h>		// io formatting library
#include <plotlib.h>			// plot library
#include <small_math.h>			// small math library ( sin function)
#include <fir_filters.h>		// fir filter libarary

#define FTYPE  float     	 	// define the type used for data samples 
#define PRINTF xil_printf    

#define LOOP_IT	40				// number of time to run a fir to display results at human speeds
#define NTAPS 64				// number of taps (must be a power of 4)
#define IMP_SIZE 984			// input data set size

#define SAMPLE_RATE	16			// number of input samples per carrier cycle
#define MOD_RATE 328			// number of input samples per modulating cycle
#define PI2 6.283185307

static FTYPE ibuf[IMP_SIZE+2*NTAPS];	// Input Buffer
static FTYPE *z=ibuf;			// lead-in to input data. Initialised to zeros
static FTYPE *input=ibuf+(2*NTAPS);	// Input data Buffer

static FTYPE output[IMP_SIZE];			// Output Buffer

// Filter Coefficient Array - 64 taps for 16x sample rate
static FTYPE h[NTAPS] = {
0.003316944360, 0.002065260448, 0.001921748859, 0.001059925114,-0.000574259698,
-0.002838278741,-0.005379599913,-0.007671919927,-0.009090375704,-0.009044278776,
-0.007150544881,-0.003330603853, 0.002066079041, 0.008285698002, 0.014249072480, 
0.018733989187, 0.020610669164, 0.019098577593, 0.013976660726, 0.005698927352,
-0.004608212939,-0.015307820869,-0.024517817084,-0.030461560800,-0.031820181597,
-0.028021939633,-0.019399200090,-0.007177760892, 0.006709684776, 0.019961431771, 
0.030319957323, 0.035993873426, 0.035993873426, 0.030319957323, 0.019961431771, 
0.006709684776,-0.007177760892,-0.019399200090,-0.028021939633,-0.031820181597,
-0.030461560800,-0.024517817084,-0.015307820869,-0.004608212939, 0.005698927352, 
0.013976660726, 0.019098577593, 0.020610669164, 0.018733989187, 0.014249072480, 
0.008285698002, 0.002066079041,-0.003330603853,-0.007150544881,-0.009044278776,
-0.009090375704,-0.007671919927,-0.005379599913,-0.002838278741,-0.000574259698, 
0.001059925114, 0.001921748859, 0.002065260448, 0.003316944360
};

//**************************************************************************
// print_times: common routine to print benchmark results 
//**************************************************************************
void print_results (int ntaps)
{
	int tTime;
	tTime = stop_watch(5); // display stopwatch result
	Calc_MFLOPS(2*ntaps*IMP_SIZE, tTime); // display mflops
	PRINTF("   For 400MHz PPC -");
	Calc_MFLOPS(2*2*ntaps*IMP_SIZE, tTime); // display mflops equivalent for 400 MHz PPC
	PRINTF("\r\n\r\n");
	}

//**************************************************************************
// benchmark_fir:  run sw and hw FIRs, compute and display MFOPS on TTY and LCD
//**************************************************************************

void benchmark_fir (void)
{
    int 	ii;
	double	tTime;  // timer result
	char 	line1[17], line2[17];	// LCD Output buffers

	PRINTF("\x0c"); 		// Clear terminal (form feed) 
    PRINTF("\r\n\r\n     Finite Impulse Response Filter Demonstration Benchmarks \r\n\r\n");
	PRINTF("Filter TAPS: %d  Data Points: %d \r\n\r\n", NTAPS, IMP_SIZE);

	// create sine wave input -- with SAMPLE_RATE points per cycle
	for (ii = 0;  ii < IMP_SIZE; ii++)
		input[ii] = get_carrier(ii);
	// modulate the signal with a sine wave
	for (ii = 0;  ii < IMP_SIZE; ii++)
		input[ii] = input[ii] * get_modulation(ii);
	// divide signal and add noise
	for (ii = 0;  ii < IMP_SIZE; ii++) 
		input[ii] = input[ii] *.5 + ((((float) rand()) / ((float) RAND_MAX)*2)-1.0F) * 0.5F; 

	// benchmark the non-optimized FIR code
	PRINTF("Testing fir_basic: \r\n");
    clear(NTAPS, z);
	stop_watch(1); // start stopwatch timer
    for (ii = 0; ii < IMP_SIZE; ii++)  {
		output[ii] = fir_basic(&(input[ii]), NTAPS, h, z); // compute FIR
	}
	tTime = stop_watch(3); // stop timer and print results
	print_results(NTAPS); 
	
	// compute mflops and save result in string to be displayed
	//Format the LCD dis play when not using optimized fir code
	#ifndef FPU_PRESENT
		strcpy(line1, " Floating Point");
		strcpy(line2, "MFLOPS:");
		strcat(line2, float_to_string(((2.0*NTAPS*IMP_SIZE) / tTime), 2));	
	#endif

	//Format the LCD display when using both optimized and non-optimized fir code
	#ifdef FPU_PRESENT
		strcpy(line1, "Non-Opt MF:");
		strcat(line1, float_to_string(((2.0*NTAPS*IMP_SIZE) / tTime), 2));
		// benchmark the optimized FIR code 
		PRINTF("Testing fir_nreg: \r\n");
    	clear(NTAPS, z);
		stop_watch(1); // start stopwatch timer
    //	for (ii = 0; ii < IMP_SIZE; ii++) 
		
			fir_ben8(input,output, NTAPS, IMP_SIZE, h); // compute FIR
   			fir_ben8(input,output, NTAPS, IMP_SIZE, h); // compute FIR
    		fir_ben8(input,output, NTAPS, IMP_SIZE, h); // compute FIR
    		fir_ben8(input,output, NTAPS, IMP_SIZE, h); // compute FIR

		tTime = stop_watch(3); // stop timer and print results
		print_results(NTAPS); 	

		// compute mflops and save result in string to be displayed
		strcpy(line2, "Optimized :");
		strcat(line2, float_to_string(((4.0*2.0*NTAPS*IMP_SIZE) / tTime), 2));
	#endif 


LCD_Write (line1, line2);  // display results
	
}


//**************************************************************************
// fir_filter_demo: FIR Filter Demonstration Routine
//**************************************************************************

void fir_filter_demo(void)
{
    int 	ii, jj, kk;
 
		// create sine wave input with offset -- with SAMPLE_RATE points per cycle
		for (ii = 0;  ii < IMP_SIZE; ii++)
			input[ii] = get_carrier(ii);

		// modulate the signal with a sine wave
		for (ii = 0;  ii < IMP_SIZE; ii++)
			input[ii] = input[ii] * get_modulation(ii);

		plot_clear(); // clear plotter window

		plot_label_title("Virtex-4 PowerPC FIR Filter -75x SW Acceleration");

		// plot the input data
		plotno_set(0); // set plotter graph to be used
		plot_label_y("Signal Input");
		// plot input data
		for (ii = 0; ii < IMP_SIZE; ii++)
					plotit ((float) input[ii], (float) -1.1, (float) 1.1);  // plot data
		
		// divide signal and add noise
		for (ii = 0;  ii < IMP_SIZE; ii++) 
			input[ii] = input[ii] *.5 + ((((float) rand()) / ((float) RAND_MAX)*2)-1.0F) * 0.5F; 

		// plot the input data with noise
		plotno_set(1); // set plotter graph to be used
		plot_label_y("Signal+Noise");
		for (ii = 0; ii < IMP_SIZE; ii++)
					plotit ((float) input[ii], (float) -1.0, (float) 1.0);  // plot data
	
		// compute the FIR without optimized code
		// to demonstrate performance at human speeds compute the same FIR LOOP_IT times
		plotno_set(2); // set plotter graph to be used
		plot_label_y("FIR Non-Optimized");
	    clear(NTAPS, z); // clear filter tap buffer
		for (jj = 0; jj < LOOP_IT; jj++)  // run LOOP_IT times to slow down to human speeds
		{
			for (ii = 0; ii < IMP_SIZE; ii++) // run full fir filter
			{
				output[ii] = fir_basic(&(input[ii]), NTAPS, h, z); // compute FIR
				// plot data for the nth (LOOP_IT) itteration
				if ((ii*LOOP_IT)/IMP_SIZE == jj)
					plotit ((float) output[ii], (float) -0.4, (float) 0.4); // plot output data
				}
			}

	#ifdef FPU_PRESENT
		// compute the FIR with the FPU and optimized code
		plotno_set(3); // set plotter graph to be used
		plot_label_y("FPU & Optimized");
		for (kk = 0; kk <10; kk++)  // repeat the plot n times
		{
		    plot_clear_graph();  // clear graph for redraw

			fir_ben8(input,output, NTAPS, IMP_SIZE, h); 
			for (ii = 0; ii < IMP_SIZE; ii++) // run full fir filter
					plotit ((float) output[ii], (float) -0.4, (float) 0.4);

/*			// compute the FIR with the FPU and optimized code
			// to demonstrate performance at human speeds compute the same FIR LOOP_IT times
			clear(NTAPS, z); // clear filter tap buffer
			for (jj = 0; jj < LOOP_IT; jj++)  // run LOOP_IT times to slow down to human speeds
			{
				for (ii = 0; ii < IMP_SIZE; ii++) // run full fir filter
				{
					output[ii] = fir_ben8(&(input[ii]), NTAPS, h, z); // compute FIR
					// plot data for the nth (LOOP_IT) itteration
					if ((ii*LOOP_IT)/IMP_SIZE == jj)
						plotit ((float) output[ii], (float) -0.4, (float) 0.4); // plot output data
					}
				}
*/
			}
	#endif
                                                                                                                 
}


//**************************************************************************
// main:
//**************************************************************************

int main(void)
{
    int 	ii;
	char 	line1[17], line2[17];	// LCD Output buffers
 
	init_apu();   //initialize the APU

	init_cache();  // CPU errata 213 patch

	// enable the caches
//	XCache_EnableDCache(0x00000001);
//	XCache_EnableICache(0x00000001);

	// initialize the LCD
	LCD_Init();
	// write welcome message to display
	strcpy (line1, "Floating  Point");
	strcpy (line2, "Demo - Power PC");
	LCD_Write (line1, line2);

	// play a few tones
	for (ii=0; ii<4; ii++) tone_blink(ii,500000);
	for (ii=2; ii>=0; ii--) tone_blink(ii,500000);

	benchmark_fir(); // benchmark sw and hw routines and display performance

	while (1)		// loop forever
	{
	 fir_filter_demo(); // run the fir filter
	} // end while

return 0;
}

