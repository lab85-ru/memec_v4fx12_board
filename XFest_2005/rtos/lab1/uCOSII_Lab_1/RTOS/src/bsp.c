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

#include <xgpio_l.h>
#include <xtmrctr_l.h>
#include <xintc_l.h>
#include "bsp.h"
#include "includes.h"

#define CLOCK_RATE	50000000
#define	FALSE		0
#define	TRUE		1

/*
*********************************************************************************************************
*                                           GLOBAL VARIABLES
*********************************************************************************************************
*/

static  Xuint8	Disp_Dig1Image;                            /* Image of both 7-segment LED displays    */
static  Xuint8	Disp_Dig2Image;
static	Xuint8	Disp_Dig1Value;
static  Xuint8	Disp_Dig2Value;

volatile Xuint8	TimerTripped = 0;

/*
*********************************************************************************************************
*                                    7 SEGMENT DISPLAY LOOKUP TABLE
*
*                A
*              -----
*             |     |
*           F |     | B           B7  B6  B5  B4  B3  B2  B1  B0
*             |  G  |
*              -----              A   B   C   D   E   F   G    
*             |     |
*           E |     | C
*             |     |
*              -----
*                D
*********************************************************************************************************
*/

static  char     Disp_7SegTbl[] = {
    0x81,                 /* '0' */
    0xCF,                 /* '1' */
    0x92,                 /* '2' */
    0x86,                 /* '3' */
    0xCC,                 /* '4' */
    0xA4,                 /* '5' */
    0xA0,                 /* '6' */
    0x8F,                 /* '7' */
    0x80,                 /* '8' */
    0x8C,                 /* '9' */
    0x88,                 /* 'A' */
    0xE0,                 /* 'b' */
    0xB1,                 /* 'C' */
    0xC2,                 /* 'd' */
    0xB0,                 /* 'E' */
    0xB8                  /* 'F' */
};
//    0xFF,                 /* off */

/*
*********************************************************************************************************
*                                       SEGMENT LOOKUP TABLE
*
*                A
*              -----
*             |     |
*           F |     | B           B7  B6  B5  B4  B3  B2  B1  B0
*             |  G  |
*              -----              A   B   C   D   E   F   G   Spare 
*             |     |
*           E |     | C
*             |     |
*              -----
*                D
*********************************************************************************************************
*/

static  char     Disp_IconTbl[] = {
    0x3F,                 /* Segment A */
    0x5F,                 /* Segment B */
    0x6F,                 /* Segment C */
    0x77,                 /* Segment D */
    0x7B,                 /* Segment E */
    0x7D,                 /* Segment F */
    0x7E,                 /* Segment G */
    0x7F                  /* Spare     */
};

/*
*********************************************************************************************************
*                                             PROTOTYPES
*********************************************************************************************************
*/

void				BSP_IntDisableALL(void);
static	void  		Disp_Init(void);
static	Xuint32		ReadPushBtn1(Xuint8 btn); 
Xuint32				ReadDIPBlock(void);

/*
*********************************************************************************************************
*                                             timer_int_handler
* 
* Interrupt service routine for the timer.  It has been declared as an ISR in
* the mss file using the attribute INT_HANDLER.  libgen automatically
* registers it as the routine to be called when an interrupt occurs.  The exception
* handler ensures that all registers are correctly saved, and that the return from 
* the interrupt occurs correctly.  The ISR can be written as a normal C routine.  
* The peripheral can be accessed using XPAR_<peripheral name in the mhs file>_BASEADDR 
* as the base address.
*********************************************************************************************************
*/
void 
timer_int_handler(
	void * baseaddr_p) 
{
	Xint32 baseaddr = (int)baseaddr_p;
	Xuint32 csr;

	csr = XTmrCtr_mGetControlStatusReg(baseaddr, 0);

	// See if the timer0 went off
	if (csr & XTC_CSR_INT_OCCURED_MASK) 
	{
		// Clear the timer interrupt
		XTmrCtr_mSetControlStatusReg(baseaddr, 0, csr);

		TimerTripped++;
//        OSTimeTick();											//	Notify uC/OS-II
	}
}
/*
*********************************************************************************************************
*                                             BSP_InitIO()
* 
* Description: Initialize all the I/O devices. .
*
* Arguments  : None
*
* Returns    : None
*********************************************************************************************************
*/

void  BSP_InitIO (void)    
{
#if OS_CRITICAL_METHOD == 3               /* Allocate storage for CPU status register                                  */
    OS_CPU_SR  cpu_sr;
#endif    

	// Replace the IRQ jump address with the following:
	//    0x00000010   IMM    High 16-bits of OS_CPU_ISR()
	//    0x00000014   BRAI   Low  16-bits of OS_CPU_ISR()

//    OS_ENTER_CRITICAL();
//    *(INT32U *)0x00000010 = 0xB0000000 | ((INT32U)OS_CPU_ISR >> 16);
//    *(INT32U *)0x00000014 = 0xB8080000 | ((INT32U)OS_CPU_ISR & 0x0000FFFF);
//    OS_EXIT_CRITICAL();

	// Set GPIO direction for board peripherals.
   	XGpio_mSetDataDirection(XPAR_PUSH_BUTTONS_2BIT_BASEADDR, 1, 0xFFFFFFFF);	// Set as inputs 
   	XGpio_mSetDataDirection(XPAR_DIP_SWITCHES_8BIT_BASEADDR, 1, 0xFFFFFFFF);	// Set as inputs 
   	XGpio_mSetDataDirection(XPAR_LEDS_4BIT_BASEADDR, 1, 0x00000000);   			// Set as outputs

	// Turn the interrupt controller on
	XIntc_mMasterEnable(XPAR_INTC_SINGLE_BASEADDR);

	// Enable Interrupts in the Interrupt Controller
	XIntc_mEnableIntr(XPAR_INTC_SINGLE_BASEADDR, 0xFFFFFFFF);

	// Enable MB interrupts
	microblaze_enable_interrupts();

	// Set the number of cycles the timer counts before interrupting
	XTmrCtr_mSetLoadReg(XPAR_OPB_TIMER_1_BASEADDR, 0, CLOCK_RATE);
//	XTmrCtr_mSetLoadReg(XPAR_OPB_TIMER_1_BASEADDR, 0, CLOCK_RATE / OS_TICKS_PER_SEC);

	// reset the timer, and clear interrupts
	XTmrCtr_mSetControlStatusReg(XPAR_OPB_TIMER_1_BASEADDR, 0, XTC_CSR_ENABLE_TMR_MASK | XTC_CSR_ENABLE_INT_MASK | XTC_CSR_AUTO_RELOAD_MASK | XTC_CSR_DOWN_COUNT_MASK );

	Disp_Init();
}

/*
*********************************************************************************************************
*                                             BSP_IntDisAll()
* 
* Description: Disable all interrupts at the interrupt controller.
*
* Arguments  : None
*
* Returns    : None
*********************************************************************************************************
*/
void  BSP_IntDisAll (void)
{
	// Disable Interrupts in the Interrupt Controller
	XIntc_mEnableIntr(XPAR_INTC_SINGLE_BASEADDR, 0x0);
	microblaze_disable_interrupts();
}

/*
*********************************************************************************************************
*                                             ReadDIPSwitch
* 
* Description: Reads data from a GPIO device (DIPSwitch Block).
*              
* Arguments  : The Base address of the device (see xparameters.h)
*
* Returns    : A 32 bit value representing the data in the GPIO register.
*********************************************************************************************************
*/
Xuint32 ReadDIPBlock() 
{
   Xuint32 	data;
   Xuint8	idx;
   Xuint32 	revData;

   data = ~XGpio_mGetDataReg(XPAR_DIP_SWITCHES_8BIT_BASEADDR, 1);
   revData = 0;

   for (idx = 0; idx <= 7; idx++)
   {
   		revData <<= 1;
		revData |= (data & (0x1 << idx)) ? 1 : 0;
   }

   return revData & 0xFF;
}

/*
*********************************************************************************************************
*                                             ReadPushBtn1
* 
* Description: Reads data from a GPIO device (PushButton).
*              
* Arguments  : The Base address of the device (see xparameters.h)
*
* Returns    : A 32 bit value representing the data in the GPIO register.
*********************************************************************************************************
*/
Xuint32 ReadPushBtn(Xuint8 btn) 
{
   Xuint32 data;

   data = XGpio_mGetDataReg(XPAR_PUSH_BUTTONS_2BIT_BASEADDR, 1) & (~btn & 0x3);
   return (data == 0) ? 1 : 0;
}

/*$PAGE*/
/*
*********************************************************************************************************
*                                 Initialize the Seven Segment digits
* 
* Description: This function places a '-' on the 7-segment display.
*
*                        ------    
*                       |      |  
*                       |      |  
*                        ------ 
*                       |      |   
*                       |      | 
*                        ------  
*
*
* 
* Arguments  : None
*
* Returns    : None
*********************************************************************************************************
*/

static  void  Disp_Init (void)
{
    XGpio_mSetDataDirection(XPAR_LED_7SEGMENT1_BASEADDR, 1, 0x00);     /* Set the direction of the GPIO ports to outputs to drive the 7-seg LEDs    */
    XGpio_mSetDataDirection(XPAR_LED_7SEGMENT2_BASEADDR, 1, 0x00);

    Disp_Dig1Image = 0xFF;									   	      /* Place '  ' on 7-segment display                                           */
    Disp_Dig1Value = 0;
	Disp_Dig2Image = 0xFF;
	Disp_Dig2Value = 0;

    XGpio_mSetDataReg(XPAR_LED_7SEGMENT1_BASEADDR, 1, Disp_Dig1Image);
    XGpio_mSetDataReg(XPAR_LED_7SEGMENT2_BASEADDR, 1, Disp_Dig2Image);
}

/*$PAGE*/
/*
*********************************************************************************************************
*                                 Display Value on 7-Segment Display
* 
* Description: This function displays a value on one of the two 7-Segs on the board.
*
*                        ------     ------
*                       |      |   |      |
*                       |      |   |      |
*                        ------     ------
*                       |      |   |      |
*                       |      |   |      |
*                        ------     ------
*
*              digit #     2          1
*
* 
* Arguments  : digit     Is the LED digit to write to.
*                        1  is for the digit on the right
*                        2  is for the digit on the left
*
*              val       Is a binary value from 0x00 to 0x0F.  val can thus be a hexadecimal value.
*
* Returns    : None
*********************************************************************************************************
*/

void  Disp_7SegVal (Xuint8 digit, Xuint8 val)
{
#if OS_CRITICAL_METHOD == 3                                /* Allocate storage for CPU status register     */
    OS_CPU_SR  cpu_sr;
#endif    


    switch (digit) {
        case 1: 
             OS_ENTER_CRITICAL();
             Disp_Dig1Image = Disp_7SegTbl[val];
			 Disp_Dig1Value = val;
             XGpio_mSetDataReg(XPAR_LED_7SEGMENT1_BASEADDR, 1, Disp_Dig1Image);
             OS_EXIT_CRITICAL();
             break;

        case 2: 
             OS_ENTER_CRITICAL();
             Disp_Dig2Image = Disp_7SegTbl[val];
			 Disp_Dig2Value = val;
             XGpio_mSetDataReg(XPAR_LED_7SEGMENT2_BASEADDR, 1, Disp_Dig2Image);
             OS_EXIT_CRITICAL();
             break;
    }
}

/*
*********************************************************************************************************
*                                 Retrieve Value on 7-Segment Display
* 
* Description: This function returns a value displayed on one of the two 7-Segs on the board.
*
* Returns    : 7-Seg value current displayed on selected 7-segment
*********************************************************************************************************
*/
Xuint8 		Get_7SegVal(Xuint8 digit)
{
#if OS_CRITICAL_METHOD == 3                                /* Allocate storage for CPU status register     */
    OS_CPU_SR  cpu_sr;
#endif    

	Xuint8  value;

    switch (digit) {
        case 1: 
             OS_ENTER_CRITICAL();
             value = Disp_Dig1Value;             
			 OS_EXIT_CRITICAL();
             break;

        case 2: 
             OS_ENTER_CRITICAL();
             value = Disp_Dig2Value;             
			 OS_EXIT_CRITICAL();
             break;
    }

	return value;
}

/*$PAGE*/
/*
*********************************************************************************************************
*                                 Displays an ICON (i.e. a single segment)
* 
* Description: This function turns ON one of the segments in the two seven segment digits.
*              
*
*                         7               0         
*                       ------         ------      
*                   12 |      | 8    5 |      | 1   
*                      |  13  |        |  6   |     
*                       ------         ------      
*                   11 |      | 9    4 |      | 2   
*                      |      |        |      |     
*                       ------         ------      
*                         10              3         
*
*              digit #     2              1
*
* 
* Arguments  : icon      Is the desired segment/icon to turn On (see drawing above)
*
* Returns    : None
*********************************************************************************************************
*/

void  Disp_Icon (Xuint8 icon)
{
#if OS_CRITICAL_METHOD == 3                                /* Allocate storage for CPU status register     */
    OS_CPU_SR  cpu_sr;
#endif    
    Xuint8      mask;


    switch (icon) {
        case  0:                                            /* Handle Digit #1's icons                 */
        case  1:
        case  2:
        case  3:
        case  4:
        case  5:
        case  6:
		case  7:
             mask = Disp_IconTbl[icon];
             OS_ENTER_CRITICAL();
             XGpio_mSetDataReg(XPAR_LED_7SEGMENT1_BASEADDR, 1, mask);
             OS_EXIT_CRITICAL();
             break;

        case  8:                                            /* Handle Digit #2's icons                 */
        case  9:
        case 10:
        case 11:
        case 12:
        case 13:
		case 14:
		case 15:
             mask  = Disp_IconTbl[icon - 8];
             OS_ENTER_CRITICAL();
             XGpio_mSetDataReg(XPAR_LED_7SEGMENT2_BASEADDR, 1, mask);
             OS_EXIT_CRITICAL();
             break;
    }
}

/*
*********************************************************************************************************
*                                             SetLEDBank
* 
* Description: Writes data to a GPIO device (LEDs).
*              
* Arguments  : The Base address of the device (see xparameters.h)
*
* Returns    : None.
*********************************************************************************************************
*/
Xuint32 SetLEDBank(Xuint8 value) 
{
   XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, ~value & 0xF);
}

/*
*********************************************************************************************************
*                                             SimulateCpuLoading
* 
* Description: Performs a busy loop to occupy the processor, simulating a computational intensive task.
*              The length of the loop is dependent on the settings of the upper 4 switches in the DIP 
*              block.  Setting each switch in turn from the right (starting with position 5) increases 
*              the length of the loop, simulating a more complex task to perform.
*              
* Arguments  : None.
*
* Returns    : None.
*********************************************************************************************************
*/
void SimulateCpuLoading()
{
	volatile Xuint32	idx;

	idx = (ReadDIPBlock() & 0xF0) * 50000;
	while (idx-- > 0);
}

