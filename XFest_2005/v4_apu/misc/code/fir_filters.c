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
// Filename:     fir_filters.c
// 
// Description:   fir_filter algorithm 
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
void clear(int ntaps, FTYPE z[])      
{
    int ii;
    for (ii = 0; ii < ntaps; ii++) z[ii] = 0.000;
}

//-----------------------------------------------------------------------------
// fir_basic: Does the basic FIR algorithm: store input sample, calculate       
// output sample, shift delay line                                           
//-----------------------------------------------------------------------------
FTYPE fir_basic(FTYPE *input, int ntaps, FTYPE h[], FTYPE z[])       
{
    int ii;
    FTYPE accum;
    
    // store input at the beginning of the delay line 
    z[0] = *input;

    // calc FIR 
    accum = 0;
    for (ii = 0; ii < ntaps; ii++) accum += h[ii] * z[ii];

    // shift delay line 
    for (ii = ntaps - 2; ii >= 0; ii--)  z[ii + 1] = z[ii];

    return accum;
}


// fir_ben4
// Ntaps and Nsamples must be multiples of 4.
/*
void fir_ben4(const FTYPE *input, FTYPE *output, int ntaps, int nsamples, const FTYPE coeffs[])
{
  int ii, jj;
  const FTYPE *inp, *coe;
  FTYPE acc0, acc1, acc2, acc3, hA, hB, hC, hD, z;

  for (jj=0; jj < nsamples>>2; jj++) // Do 4 samples at once
  {
    // Initialize
    inp = input += 4;
    coe = coeffs;
    acc0 = 0.0;

    // Spin up
    hA = *coe;
    z = *--inp;
    acc3 = hA * z;

    z = *--inp;
    hB = *++coe;
    acc2 = hA * z;
    acc3 += hB * z;

    z = *--inp;
    hC = *++coe;
    acc1 = hA * z;
    acc2 += hB * z;
    acc3 += hC * z;

    z = *--inp;
    hD = *++coe;

    // Steady state

    for (ii = 1; ii < ntaps>>2; ii++)
    {
      acc0 += hA * z;
      acc1 += hB * z;
      acc2 += hC * z;
      acc3 += hD * z;

      z = *--inp;
      hA = *++coe;

      acc0 += hB * z;
      acc1 += hC * z;
      acc2 += hD * z;
      acc3 += hA * z;

      z = *--inp;
      hB = *++coe;

      acc0 += hC * z;
      acc1 += hD * z;
      acc2 += hA * z;
      acc3 += hB * z;

      z = *--inp;
      hC = *++coe;

      acc0 += hD * z;
      acc1 += hA * z;
      acc2 += hB * z;
      acc3 += hC * z;

      z = *--inp;
      hD = *++coe;
    }

    // Spin down

    acc0 += hA * z;
    acc1 += hB * z;
    acc2 += hC * z;
    acc3 += hD * z;

    z = *--inp;

    acc0 += hB * z;
    acc1 += hC * z;
    acc2 += hD * z;

    output[3] = acc3;
    z = *--inp;

    acc0 += hC * z;
    acc1 += hD * z;

    output[2] = acc2;
    z = *--inp;

    acc0 += hD * z;
    output[1] = acc1;
    output[0] = acc0;
    
    output += 4;
  }
}


*/
// fir_ben4
// Ntaps and Nsamples must be multiples of 4.

void fir_ben4(const FTYPE *input, FTYPE *output, int ntaps, int
nsamples, const FTYPE coeffs[])
{
  int ii, jj;
  const FTYPE *inp, *coe;
  register FTYPE acc0, acc1, acc2, acc3, hA, hB, hC, hD, z0, z1;

  for (jj=0; jj < nsamples>>2; jj++) // Do 4 samples at once
  {
    // Initialize
    inp = input += 4;
    coe = coeffs;
    acc0 = 0.0;

    // Spin up
    hA = *coe;
    z1 = *--inp;
    z0 = *--inp;       

    acc3  = hA * z1;

    z1 = *--inp;       
    hB = *++coe;

    acc2  = hA * z0;
    acc3 += hB * z0;

    z0 = *--inp;       
    hC = *++coe;

    acc1  = hA * z1;
    acc2 += hB * z1;
    acc3 += hC * z1;

    z1 = *--inp;
    hD = *++coe;

    // Steady state

    for (ii = 1; ii < ntaps>>2; ii++)
    {
      acc0 += hA * z0;
      acc1 += hB * z0;
      acc2 += hC * z0;
      acc3 += hD * z0;

      z0 = *--inp;
      hA = *++coe;

      acc0 += hB * z1;
      acc1 += hC * z1;
      acc2 += hD * z1;
      acc3 += hA * z1;

      z1 = *--inp;
      hB = *++coe;

      acc0 += hC * z0;
      acc1 += hD * z0;
      acc2 += hA * z0;
      acc3 += hB * z0;

      z0 = *--inp;
      hC = *++coe;

      acc0 += hD * z1;
      acc1 += hA * z1;
      acc2 += hB * z1;
      acc3 += hC * z1;

      z1 = *--inp;
      hD = *++coe;
    }

    // Spin dow
    acc0 += hA * z0;
    acc1 += hB * z0;
    acc2 += hC * z0;
    acc3 += hD * z0;

    z0 = *--inp;

    acc0 += hB * z1;
    acc1 += hC * z1;
    acc2 += hD * z1;

    output[3] = acc3;
    z1 = *--inp;

    acc0 += hC * z0;
    acc1 += hD * z0;

    output[2] = acc2;

    acc0 += hD * z1;
    output[1] = acc1;
    output[0] = acc0;
    
    output += 4;
  }
}

// fir_ben8
// Ntaps and Nsamples must be multiples of 8.
/*
void fir_ben8(const FTYPE *input, FTYPE *output, int ntaps, int
nsamples, const FTYPE coeffs[])
{
  int ii, jj;
  const FTYPE *inp, *coe;
  register FTYPE acc0, acc1, acc2, acc3, acc4, acc5, acc6, acc7,
                 hA, hB, hC, hD, hE, hF, hG, hH, z0, z1;

  for (jj=0; jj < nsamples>>3; jj++) // Do 8 samples at once
  {
    // Initialize
    inp = input += 8;
    coe = coeffs;
    acc0 = 0.0;

    // Spin up
    hA = *coe;
    z1 = *--inp;
    z0 = *--inp;
    acc7 = hA * z1;

    z1 = *--inp;
    hB = *++coe;
    acc6  = hA * z0;  acc7 += hB * z0;

    z0 = *--inp;
    hC = *++coe;
    acc5  = hA * z1;  acc6 += hB * z1;  acc7 += hC * z1;

    z1 = *--inp;
    hD = *++coe;
    acc4  = hA * z0;  acc5 += hB * z0;  acc6 += hC * z0;  acc7 += hD *
z0;

    z0 = *--inp;
    hE = *++coe;
    acc3  = hA * z1;  acc4 += hB * z1;  acc5 += hC * z1;  acc6 += hD *
z1;
    acc7 += hE * z1;

    z1 = *--inp;
    hF = *++coe;
    acc2  = hA * z0;  acc3 += hB * z0;  acc4 += hC * z0;  acc5 += hD *
z0;
    acc6 += hE * z0;  acc7 += hF * z0;

    z0 = *--inp;
    hG = *++coe;
    acc1  = hA * z1;  acc2 += hB * z1;  acc3 += hC * z1;  acc4 += hD *
z1;
    acc5 += hE * z1;  acc6 += hF * z1;  acc7 += hG * z1;

    z1 = *--inp;
    hH = *++coe;

    // Steady state

    for (ii = 1; ii < ntaps>>3; ii++)
    {
      acc0 += hA * z0;  acc1 += hB * z0;  acc2 += hC * z0;  acc3 += hD *
z0;
      acc4 += hE * z0;  acc5 += hF * z0;  acc6 += hG * z0;  acc7 += hG *
z0;

      z0 = *--inp; hA = *++coe;

      acc0 += hB * z1;  acc1 += hC * z1;  acc2 += hD * z1;  acc3 += hE *
z1;
      acc4 += hF * z1;  acc5 += hG * z1;  acc6 += hH * z1;  acc7 += hA *
z1;

      z1 = *--inp; hB = *++coe;

      acc0 += hC * z0;  acc1 += hD * z0;  acc2 += hE * z0;  acc3 += hF *
z0;
      acc4 += hG * z0;  acc5 += hH * z0;  acc6 += hA * z0;  acc7 += hB *
z0;

      z0 = *--inp; hC = *++coe;

      acc0 += hD * z1;  acc1 += hE * z1;  acc2 += hF * z1;  acc3 += hG *
z1;
      acc4 += hH * z1;  acc5 += hA * z1;  acc6 += hB * z1;  acc7 += hC *
z1;

      z1 = *--inp; hD = *++coe;

      acc0 += hE * z0;  acc1 += hF * z0;  acc2 += hG * z0;  acc3 += hH *
z0;
      acc4 += hA * z0;  acc5 += hB * z0;  acc6 += hC * z0;  acc7 += hD *
z0;

      z0 = *--inp; hE = *++coe;

      acc0 += hF * z1;  acc1 += hG * z1;  acc2 += hH * z1;  acc3 += hA *
z1;
      acc4 += hB * z1;  acc5 += hC * z1;  acc6 += hD * z1;  acc7 += hE *
z1;

      z1 = *--inp; hF = *++coe;

      acc0 += hG * z0;  acc1 += hH * z0;  acc2 += hA * z0;  acc3 += hB *
z0;
      acc4 += hC * z0;  acc5 += hD * z0;  acc6 += hE * z0;  acc7 += hF *
z0;

      z0 = *--inp; hG = *++coe;

      acc0 += hH * z1;  acc1 += hA * z1;  acc2 += hB * z1;  acc3 += hC *
z1;
      acc4 += hD * z1;  acc5 += hE * z1;  acc6 += hF * z1;  acc7 += hG *
z1;

      z1 = *--inp; hH = *++coe;
    }

    // Spin down

    acc0 += hA * z0;  acc1 += hB * z0;  acc2 += hC * z0;  acc3 += hD *
z0;
    acc4 += hE * z0;  acc5 += hF * z0;  acc6 += hG * z0;  acc7 += hH *
z0;
    z0 = *--inp;

    acc0 += hB * z1;  acc1 += hC * z1;  acc2 += hD * z1;  acc3 += hE *
z1;
    acc4 += hF * z1;  acc5 += hG * z1;  acc6 += hH * z1;
    output[7] = acc7; z1 = *--inp;

    acc0 += hC * z0;  acc1 += hD * z0;  acc2 += hE * z0;  acc3 += hF *
z0;
    acc4 += hG * z0;  acc5 += hH * z0;
    output[6] = acc6; z0 = *--inp;

    acc0 += hD * z1;  acc1 += hE * z1;  acc2 += hF * z1;  acc3 += hG *
z1;
    acc4 += hH * z1;
    output[5] = acc5; z1 = *--inp;

    acc0 += hE * z0;  acc1 += hF * z0;  acc2 += hG * z0;  acc3 += hH *
z0;
    output[4] = acc4; z0 = *--inp;

    acc0 += hF * z1;  acc1 += hG * z1;  acc2 += hH * z1;
    output[3] = acc3; z1 = *--inp;

    acc0 += hG * z0;  acc1 += hH * z0;
    output[2] = acc2;

    acc0 += hH * z1;
    output[1] = acc1;
    output[0] = acc0;

    output += 8;
  }
}
*/

// fir_ben8i
// Ntaps and Nsamples must be multiples of 8.

void fir_ben8(const FTYPE *input, FTYPE *output, int ntaps, int
nsamples, const FTYPE coeffs[])
{
  int ii, jj;
  const FTYPE *inp, *coe;
  register FTYPE acc0i, acc1i, acc2i, acc3i, acc4i, acc5i, acc6i, acc7i,
                 acc0j, acc1j, acc2j, acc3j, acc4j, acc5j, acc6j, acc7j,
                 hA, hB, hC, hD, hE, hF, hG, hH, z0, z1;

  for (jj=0; jj < nsamples>>3; jj++) // Do 8 samples at once
  {
    // Initialize
    inp = input += 8;
    coe = coeffs;
    acc0i = acc0j = acc1i = 0.0;

    // Spin up
    hA = *coe;
    z1 = *--inp;
    z0 = *--inp;
    acc7j = hA * z1;

    z1 = *--inp;
    hB = *++coe;
    acc6i  = hA * z0;  acc7i  = hB * z0;

    z0 = *--inp;
    hC = *++coe;
    acc5j  = hA * z1;  acc6j  = hB * z1;  acc7j += hC * z1;

    z1 = *--inp;
    hD = *++coe;
    acc4i  = hA * z0;  acc5i  = hB * z0;  acc6i += hC * z0;  acc7i += hD
* z0;

    z0 = *--inp;
    hE = *++coe;
    acc3j  = hA * z1;  acc4j  = hB * z1;  acc5j += hC * z1;  acc6j += hD
* z1;
    acc7j += hE * z1;

    z1 = *--inp;
    hF = *++coe;
    acc2i  = hA * z0;  acc3i  = hB * z0;  acc4i += hC * z0;  acc5i += hD
* z0;
    acc6i += hE * z0;  acc7i += hF * z0;

    z0 = *--inp;
    hG = *++coe;
    acc1j  = hA * z1;  acc2j  = hB * z1;  acc3j += hC * z1;  acc4j += hD
* z1;
    acc5j += hE * z1;  acc6j += hF * z1;  acc7j += hG * z1;

    z1 = *--inp;
    hH = *++coe;

    // Steady state

    for (ii = 1; ii < ntaps>>3; ii++)
    {
      acc0i += hA * z0;  acc1i += hB * z0;  acc2i += hC * z0;  acc3i +=
hD * z0;
      acc4i += hE * z0;  acc5i += hF * z0;  acc6i += hG * z0;  acc7i +=
hH * z0;

      z0 = *--inp; hA = *++coe;

      acc0j += hB * z1;  acc1j += hC * z1;  acc2j += hD * z1;  acc3j +=
hE * z1;
      acc4j += hF * z1;  acc5j += hG * z1;  acc6j += hH * z1;  acc7j +=
hA * z1;

      z1 = *--inp; hB = *++coe;

      acc0i += hC * z0;  acc1i += hD * z0;  acc2i += hE * z0;  acc3i +=
hF * z0;
      acc4i += hG * z0;  acc5i += hH * z0;  acc6i += hA * z0;  acc7i +=
hB * z0;

      z0 = *--inp; hC = *++coe;

      acc0j += hD * z1;  acc1j += hE * z1;  acc2j += hF * z1;  acc3j +=
hG * z1;
      acc4j += hH * z1;  acc5j += hA * z1;  acc6j += hB * z1;  acc7j +=
hC * z1;

      z1 = *--inp; hD = *++coe;

      acc0i += hE * z0;  acc1i += hF * z0;  acc2i += hG * z0;  acc3i +=
hH * z0;
      acc4i += hA * z0;  acc5i += hB * z0;  acc6i += hC * z0;  acc7i +=
hD * z0;

      z0 = *--inp; hE = *++coe;

      acc0j += hF * z1;  acc1j += hG * z1;  acc2j += hH * z1;  acc3j +=
hA * z1;
      acc4j += hB * z1;  acc5j += hC * z1;  acc6j += hD * z1;  acc7j +=
hE * z1;

      z1 = *--inp; hF = *++coe;

      acc0i += hG * z0;  acc1i += hH * z0;  acc2i += hA * z0;  acc3i +=
hB * z0;
      acc4i += hC * z0;  acc5i += hD * z0;  acc6i += hE * z0;  acc7i +=
hF * z0;

      z0 = *--inp; hG = *++coe;

      acc0j += hH * z1;  acc1j += hA * z1;  acc2j += hB * z1;  acc3j +=
hC * z1;
      acc4j += hD * z1;  acc5j += hE * z1;  acc6j += hF * z1;  acc7j +=
hG * z1;

      z1 = *--inp; hH = *++coe;
    }

    // Spin down

    acc0i += hA * z0;  acc1i += hB * z0;  acc2i += hC * z0;  acc3i += hD
* z0;
    acc4i += hE * z0;  acc5i += hF * z0;  acc6i += hG * z0;  acc7i += hH
* z0;
    z0 = *--inp;

    acc0j += hB * z1;  acc1j += hC * z1;  acc2j += hD * z1;  acc3j += hE
* z1;
    acc4j += hF * z1;  acc5j += hG * z1;  acc6j += hH * z1;
    output[7] = acc7i + acc7j; z1 = *--inp;

    acc0i += hC * z0;  acc1i += hD * z0;  acc2i += hE * z0;  acc3i += hF
* z0;
    acc4i += hG * z0;  acc5i += hH * z0;
    output[6] = acc6i + acc6j; z0 = *--inp;

    acc0j += hD * z1;  acc1j += hE * z1;  acc2j += hF * z1;  acc3j += hG
* z1;
    acc4j += hH * z1;
    output[5] = acc5i + acc5j; z1 = *--inp;

    acc0i += hE * z0;  acc1i += hF * z0;  acc2i += hG * z0;  acc3i += hH
* z0;
    output[4] = acc4i + acc4j; z0 = *--inp;

    acc0j += hF * z1;  acc1j += hG * z1;  acc2j += hH * z1;
    output[3] = acc3i + acc3j; z1 = *--inp;

    acc0i += hG * z0;  acc1i += hH * z0;
    output[2] = acc2i + acc2j;

    acc0j += hH * z1;
    output[1] = acc1i + acc1j;
    output[0] = acc0i + acc0j;

    output += 8;
  }
}


// (end)

