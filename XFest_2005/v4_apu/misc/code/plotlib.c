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
//     (c) Copyright 2004 Xilinx, Inc.
//     All rights reserved.
// 
//----------------------------------------------------------------------------
//----------------------------------------------------------------------------

//----------------------------------------------------------------------------
// Filename:     plotlib.c
// 
// Description:   floating point fir filter examples 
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

#include <stdio.h>

// control codes for plot program
#define PLOT_CLEAR 	0xff	// clear all graphs
#define GRAPH0 		0xfb	// switch to graph 0
#define CLEAR_GRAPH	0xfa	// clear current graph
#define LABEL_Y		0xf9	// label y-axis of current graph
#define	LABEL_TITLE	0xf8	// label title for all graphs
#define PLOT_MAX 240	  	// largest vaue that may be plotted

// routine to set a plotter
// call with plot number (0-3)
void plotno_set(int plotno)
{
	xil_printf ("%c",GRAPH0+plotno);
	}

// routine to plot data to an already defined plotter
// call with data value, and scaling min and max values
void plotit (float data, float min, float max)
{
	int point;
	// scale the data and limit it to plotter area
	point = (int) ((data-min) / (max-min) * PLOT_MAX);
	if (point <0) point = 0;
	if (point > PLOT_MAX) point = PLOT_MAX;
	xil_printf ("%c",point);
	}

// plot routine to arbitrary plotter
// call with plot number (0-3), data value, and scaling min and max values
void plotno (int plotno, float data, float min, float max)
{
	int point;
	// scale the data and limit it to plotter area
	point = (int) ((data-min) / (max-min) * PLOT_MAX);
	if (point <0) point = 0;
	if (point > PLOT_MAX) point = PLOT_MAX;
	xil_printf ("%c%c",GRAPH0+plotno,point);
	}

// clear plotter area routine
void plot_clear(void)
{
	xil_printf ("%c", PLOT_CLEAR);
	}

// clear current graph
void plot_clear_graph(void)
{
	xil_printf ("%c", CLEAR_GRAPH);
	}

// label y-axis of current graph
void plot_label_y(char label[])
{
	xil_printf ("%c%c%s", LABEL_Y, (char) strlen(label), label);
	}

// label title of graphs
void plot_label_title(char label[])
{
	xil_printf ("%c%c%s", LABEL_TITLE, (char)strlen(label) , label);
	}

// plotter test routine
void plottest(void)
{
	int ii,jj,kk;
	char 	line[40];

	while(1)
	{
		plot_clear();

		plot_label_title("Virtex-II Pro PowerPC with 11.5X Floating Point Acceleration");
		for (ii = 0; ii < 4; ii++)
		{
			plotno_set(ii); // set a graph number
			strcpy (line, "Floating  Point");
			plot_label_y(line);
			for (jj = 0; jj < 1024; jj++)
				plotit((float) (jj % PLOT_MAX), 0.0, (float) PLOT_MAX);
				
			}
		}
	}

