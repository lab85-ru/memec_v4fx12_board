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
// Filename:     fir_filters.h
// 
// Description:   fir_filter algorithms 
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

#define FTYPE  float     	 	// define the type used for data samples 

//-----------------------------------------------------------------------------
// clear: zero the FIR delay line                                          
//-----------------------------------------------------------------------------
void clear(int ntaps, FTYPE z[]);      

//-----------------------------------------------------------------------------
// fir_basic: Does the basic FIR algorithm: store input sample, calculate       
// output sample, move delay line                                           
//-----------------------------------------------------------------------------
FTYPE fir_basic(FTYPE *input, int ntaps, FTYPE h[], FTYPE z[]);       

//-----------------------------------------------------------------------------
// fir_nreg: Does the FIR algorithm using 4 parallel accumulators:            
//-----------------------------------------------------------------------------
FTYPE fir_nreg(FTYPE *input, int ntaps, FTYPE h[], FTYPE z[]);       

