/*
 *  * Copyright (c) 2004 Xilinx, Inc.  All rights reserved.
 *
 * Xilinx, Inc.
 * XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS" AS A 
 * COURTESY TO YOU.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION AS
 * ONE POSSIBLE   IMPLEMENTATION OF THIS FEATURE, APPLICATION OR 
 * STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS IMPLEMENTATION 
 * IS FREE FROM ANY CLAIMS OF INFRINGEMENT, AND YOU ARE RESPONSIBLE 
 * FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE FOR YOUR IMPLEMENTATION
 * XILINX EXPRESSLY DISCLAIMS ANY WARRANTY WHATSOEVER WITH RESPECT TO 
 * THE ADEQUACY OF THE IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO 
 * ANY WARRANTIES OR REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE 
 * FROM CLAIMS OF INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY 
 * AND FITNESS FOR A PARTICULAR PURPOSE.
 */

/*
 * Xilinx EDK 7.1.2 EDK_H.12.5.1
 *
 * This file is a sample test application
 *
 * This application is intended to test and/or illustrate some 
 * functionality of your system.  The contents of this file may
 * vary depending on the IP in your system and may use existing
 * IP driver functions.  These drivers will be generated in your
 * XPS project when you run the "Generate Libraries" menu item
 * in XPS.
 *
 * Your XPS project directory is at:
 *    D:\Devel\MEMEC_FX12LC\DDR_DCM_TEST
 */


#include "xutil.h"

// Located in: ppc405_0/include/xparameters.h
#include "xparameters.h"
#include "xtime_l.h"
#include "xgpio_l.h"
#include "xstatus.h"
#include "stdio.h"
#include "xutil.h"



#define MEM_TEST_LENGTH 0x4000 /* 16 KBytes */

/************************** Constant Definitions ****************************/

#define GPIO_0_BASEADDR XPAR_LEDS_4BIT_BASEADDR

static int MemoryTest(Xuint32 *Baseaddr, Xuint32 ByteLength);

/************************** Function Prototypes *****************************/

extern XStatus XPlbDdrSdram_Test(void);
extern char inbyte ();

XStatus XPlbDdrSdram_Test(void)
{
    Xuint32 *BaseAddr;
    Xuint32 ByteLength;

    /*
     * Initialize base address and length of the memory to test.
     */

    BaseAddr = (Xuint32*)(XPAR_DDR_SDRAM_32MX16_MEM0_BASEADDR);
    ByteLength = XPAR_DDR_SDRAM_32MX16_MEM0_HIGHADDR - (Xuint32)BaseAddr + 1;
    if (ByteLength > MEM_TEST_LENGTH)
    {
        ByteLength = MEM_TEST_LENGTH;
    }

    /*
     * Test the memory
     */

    if (MemoryTest(BaseAddr, ByteLength) == 0)
    {
        return XST_SUCCESS;
    }
    else
    {
        return XST_FAILURE;
    }
}

/****************************************************************************/
/**
 *
 * Test a memory block in destructive way. all 32/16/8-bit wide tests are
 * executed.
 *
 *
 * @param   BaseAddr is the starting address of the memory block to test.
 *
 * @param   ByteLength is the size, in bytes, of the memory block.
 *
 * @return  The number of memory test errors.
 *
 * @note    None.
 *
 ****************************************************************************/
static int MemoryTest(Xuint32 *BaseAddr, Xuint32 ByteLength)
{
    XStatus Value;

    /*
     * 32-bit wide memory test
     */

    Value = XUtil_MemoryTest32(BaseAddr, ByteLength/sizeof(Xuint32), 0,
                               XUT_ALLMEMTESTS);

    if (Value != XST_SUCCESS)
    {
      return 1;
    }

    /*
     * 16-bit wide memory test
     */

    Value = XUtil_MemoryTest16((Xuint16*)BaseAddr,
                               ByteLength/sizeof(Xuint16), 0, XUT_ALLMEMTESTS);

    if (Value != XST_SUCCESS)
    {
        return 1;
    }

    /*
     * 8-bit wide memory test
     */

    Value = XUtil_MemoryTest8((Xuint8*)BaseAddr, ByteLength/sizeof(Xuint8),
                              0, XUT_ALLMEMTESTS);

    if (Value != XST_SUCCESS)
    {
        return 1;
    }

    return 0;
}

//====================================================

int main (void) {

    Xuint32 i, j;
    Xuint32 passed_memtest = 0;
    Xuint32 passing_value = 0;
    
    /* set led bits to all output */
    XGpio_mSetDataDirection(GPIO_0_BASEADDR, 1, 0xFFFFFFF3); //E);

    /* print test title */
    xil_printf("\r\nDCM PHASE SHIFT TEST\r\n");
    xil_printf("____________________\r\n");


    xil_printf("\r\n\r\nMoving the initial phase to -255");

    /* moving the initial phase from 0 to -255 */
    for (i = 0; i <= 10; i++) //254; i++)
      {
	if ((i%80) == 0)
	  {
	    xil_printf("\r\n");
	  }
//	  	usleep(500000);
	/* decrease phase shift of the DCM by 1 */
	for (j = 0; j < 500000; j++);
	XGpio_mSetDataReg(GPIO_0_BASEADDR, 1, 4); //2);
//	  	usleep(500000);
	for (j = 0; j < 500000; j++);
	XGpio_mSetDataReg(GPIO_0_BASEADDR, 1, 0);
	xil_printf(".");
      }

    xil_printf("  Done\r\n");

    xil_printf("\r\nIncrementing through all the phases and reporting the passing ranges\r\n\r\n");

    /* this loop moves the phase from -255 to 255 and performs a memory test at each phase */
    for (i = 0; i <= 511; i++) {

		/* if the memory test on DDR passed */
		if (XPlbDdrSdram_Test() == XST_SUCCESS) {
    	xil_printf("  Passed Phase %d\r\n",i-10);

	   		/* if this is the first time the test passes after a failure, record the phase value */
	  	  if (passed_memtest == 0){
				passed_memtest = 1;
				passing_value = i;
	      }
		/* if the memory test on DDR did not pass */
		} else if (XPlbDdrSdram_Test() == XST_FAILURE) {
    	xil_printf("  Failed Phase %d\r\n",i-10);

	    	/* if this is the first time the test fails after a success, report the passing range */
	    	if (passed_memtest == 1){
				passed_memtest = 0;
				xil_printf ("Passing range is %d to %d, optimal phase shift for this range is %d\r\n", 
			    (passing_value - 255), (i - 255 - 1), ((i - 1 - passing_value)/2 + passing_value - 255));
		
				if (((i - 1 - passing_value)/2 + passing_value) > 255) {
		   		 xil_printf ("\r\nSet your DDR feedback clock phase shift to %d\r\n", 
				((i - 1 - passing_value)/2 + passing_value - 255));
				}
		    

	    	}
		} else {}

	  	usleep(100000);
		/* increase phase shift of the DCM by 1 */
		for (j = 0; j < 500000; j++);
		XGpio_mSetDataReg(GPIO_0_BASEADDR, 1, 0xC); //3);
	  	usleep(100000);
		for (j = 0; j < 500000; j++);
		XGpio_mSetDataReg(GPIO_0_BASEADDR, 1, 8); //1);
    }

    xil_printf("\r\nFinished testing\r\n");    

    return 0;
}

