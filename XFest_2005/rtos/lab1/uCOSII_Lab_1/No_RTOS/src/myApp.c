/*-----------------------------------------------------------------------------
//
//     MEMEC IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
//     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
//     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
//     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
//     OR STANDARD, MEMEC IS MAKING NO REPRESENTATION THAT THIS
//     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
//     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
//     FOR YOUR IMPLEMENTATION.  MEMEC EXPRESSLY DISCLAIMS ANY
//     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
//     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
//     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//     FOR A PARTICULAR PURPOSE.
//     
//     (c) Copyright 2002 Memec, Inc.
//     All rights reserved.
//
//---------------------------------------------------------------------------*/
#include <xutil.h>						// Provides Xilinx-specific typedefs
#include "xparameters.h"
#include "bsp.h"

// Global Variables
extern	Xuint8	TimerTripped;
static	Xuint8 	icon_num[] = {0,1,6,4,3,2,6,5};

//====================================================

int 
main (void) 
{
	Xuint32	errCnt = 0;
	Xuint8	icon = 0;
	Xuint8	idx = 0;
	Xuint8  level;

	print("\f-- Entering main() - Lab 1 - No RTOS --\n\r");
	xil_printf("Built: %s %s\n\r", __DATE__, __TIME__);

	BSP_InitIO();

	// Main Loop
	while (1)
	{
		// Set difficulty level based on DIP block setting on each iteration.
		level = SetDifficulty();
		SimulateCpuLoading();
		SetLEDBank(level);

		// When our timer expires, update the 7-segment display.
		if (TimerTripped)
		{
			if (TimerTripped > 1)
				xil_printf("FAILURE %d: %d Real-Time Deadline(s) missed!\n\r", 
				  ++errCnt, --TimerTripped);

			TimerTripped = 0;
			Disp_7SegVal (2, idx++ % 0x10);
			Disp_Icon(icon_num[icon]);
			icon = (icon + 1) % 0x8;
		}
	}
  
	// This code is unreachable.
	print("-- Exiting main() --\n\r");
	return 0;
}


