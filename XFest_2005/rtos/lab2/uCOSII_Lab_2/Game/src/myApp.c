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
#include "includes.h"

#define  APP_TASK_ID               0 
#define  APP_TASK_PRIO             0
#define  APP_TASK_STK_SIZE       128

#define  POLL_TASK_ID              1
#define  POLL_TASK_PRIO            4
#define  POLL_TASK_STK_SIZE      128

#define  BANK_TASK_ID              2
#define  BANK_TASK_PRIO            3
#define  BANK_TASK_STK_SIZE      128

#define  LEDS_TASK_ID              3
#define  LEDS_TASK_PRIO            2
#define  LEDS_TASK_STK_SIZE      128

#define  LOAD_TASK_ID              5 
#define  LOAD_TASK_PRIO            5
#define  LOAD_TASK_STK_SIZE      128

/*
*********************************************************************************************************
*                                           CUSTOM TYPES
*********************************************************************************************************
*/
typedef enum my_btn_state { btn_down = 0, btn_up, btn_held_down } btn_state;

/*
*********************************************************************************************************
*                                           GLOBAL VARIABLES
*********************************************************************************************************
*/
static Xuint8 icon_num[] = {0,1,6,4,3,2,6,5};

// Define the task stacks.
static  OS_STK   AppTaskStk[APP_TASK_STK_SIZE];  	/* Define App task stack */
static  OS_STK   PollTaskStk[POLL_TASK_STK_SIZE];   /* Define Poll task stack  */
static  OS_STK   BankTaskStk[BANK_TASK_STK_SIZE];   /* Define Bank task stack  */
static  OS_STK   LEDsTaskStk[LEDS_TASK_STK_SIZE];   /* Define LEDs task stack  */
static  OS_STK   LoadTaskStk[LOAD_TASK_STK_SIZE];  	/* Define Load task stack */

/*
*********************************************************************************************************
*                                             EVENT FLAGS
*********************************************************************************************************
*/
// OS_FLAG_GRP		*PlayStatus;
// #define	 ROUND_PLAYED					0x1					/* Signals a push button press             */
// #define  WINNER							0x2					/* Signals a winning press                 */

/*
*********************************************************************************************************
*                                             MUTEX
*********************************************************************************************************
*/
// OS_EVENT 	*LEDMutex;										/* Controls task access to LEDs            */

/*
*********************************************************************************************************
*                                             PROTOTYPES
*********************************************************************************************************
*/
// Micro C/OS-II Task Prototypes
static  void		AppTask(void *p_arg);
static	void		PollTask(void *p_arg);	
static	void		BankTask(void *p_arg);	
static  void		LEDsTask(void *p_arg);
static  void		LoadTask(void *p_arg);

// Function Prototypes
static  btn_state	GetPushButtonStatus(btn_state currentState);
static	Xuint8		GetTarget();

/*
*********************************************************************************************************
*                                             main
* 
* Description: Application startup and initialization.
*              
* Arguments  : None
*
* Returns    : 0.
*********************************************************************************************************
*/
int 
main (void) 
{
	Xuint8		err;

	print("\f-- Entering main() - Lab 2 Micro C/OS-II Reaction Game --\n\r");
	xil_printf("Built: %s %s\n\r", __DATE__, __TIME__);
	xil_printf("Micro C/OS-II Version %d\n\r", OS_VERSION);

	// Disable all interrupts in the sytem and then
	BSP_IntDisAll();

    OSInit();								// Initialize uC/OS-II   
    OSTaskCreateExt(AppTask,
                   (void *)0,
                   &AppTaskStk[APP_TASK_STK_SIZE - 1],
                   APP_TASK_PRIO,
                   APP_TASK_ID,
                   &AppTaskStk[0],
                   APP_TASK_STK_SIZE,
                   (void *)0,
                   OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR);

//	PlayStatus = OSFlagCreate(0x0, &err);	// Create Event Flag Group
//	LEDMutex = OSMutexCreate(0x1, &err);	// Create Mutex for LED Resource

    OSStart();								// Start multitasking   

	// This code is unreachable.
	print("-- Exiting main() --\n\r");
	return 0;
}

/*
*********************************************************************************************************
*                                             AppTask()
* 
* Description: This is the first task executed by uC/OS-II following OSStart() because it has the highest 
*              priority of all tasks created.  This task initializes the board IO and creates all other
*              tasks in our system.  Once all setup has been performed, the task reads the level values
*              from the DIP bank and cycles the 7-segment display as appropriate.  This task gives up
*              the CPU on each pass through the loop to allow lower priority tasks to run.
*              
* Arguments  : p_arg        Argument passed to this task when task is created.  The argument is not used.
*
* Returns    : None
*********************************************************************************************************
*/

static  void  AppTask (void *p_arg)
{
	Xuint8  level;
	Xuint8	idx = 0;
	Xuint8	icon = 0;

    BSP_InitIO();                         /* Initialize the I/Os (MUST be done before other tasks      */

	// Create the Polling task.
    OSTaskCreateExt(PollTask,
                   (void *)0,
                   &PollTaskStk[POLL_TASK_STK_SIZE - 1],
                   POLL_TASK_PRIO,
                   POLL_TASK_ID,
                   &PollTaskStk[0],
                   POLL_TASK_STK_SIZE,
                   (void *)0,
                   OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR);

	// Create the Bank task.
    OSTaskCreateExt(BankTask,
                   (void *)0,
                   &BankTaskStk[BANK_TASK_STK_SIZE - 1],
                   BANK_TASK_PRIO,
                   BANK_TASK_ID,
                   &BankTaskStk[0],
                   BANK_TASK_STK_SIZE,
                   (void *)0,
                   OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR);

	// Create the LEDs task.
    OSTaskCreateExt(LEDsTask,
                   (void *)0,
                   &LEDsTaskStk[LEDS_TASK_STK_SIZE - 1],
                   LEDS_TASK_PRIO,
                   LEDS_TASK_ID,
                   &LEDsTaskStk[0],
                   LEDS_TASK_STK_SIZE,
                   (void *)0,
                   OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR);

	// Create the Load task.
    OSTaskCreateExt(LoadTask,
                   (void *)0,
                   &LoadTaskStk[LOAD_TASK_STK_SIZE - 1],
                   LOAD_TASK_PRIO,
                   LOAD_TASK_ID,
                   &LoadTaskStk[0],
                   LOAD_TASK_STK_SIZE,
                   (void *)0,
                   OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR);


	// Main Loop
	while (1)
	{
		level = ReadDIPBlock() & 0xF;
		Disp_7SegVal (2, idx++ % 0x10);
		Disp_Icon(icon_num[icon]);
		icon = (icon + 1) % 0x8;

        OSTimeDly(OS_TICKS_PER_SEC / (level + 1));
	}
}

/*
*********************************************************************************************************
*                                             LoadTask()
* 
* Description: This task simulates a CPU loading using a busy loop.
*              
* Arguments  : p_arg        Argument passed to this task when task is created.  The argument is not used.
*
* Returns    : None
*********************************************************************************************************
*/

static  void  LoadTask (void *p_arg)
{
	static Xuint32 cnt = 0;

	while(1)
	{
		SimulateCpuLoading();
		xil_printf("%d: CPU Load done\n\r", cnt++);
	}
}

/*
*********************************************************************************************************
*                                              PollTask()
* 
* Description: Continuously poll the push button looking for a press action.  Posts an event when
*              a button press is detected.  During each poll cycle a constant pattern is written to
*              the LEDs, depending on the availabilty of the resource (controlled by a mutex).
*              
* Arguments  : p_arg     Argument passed to task when task is created.  Unused.
*
* Returns    : None
*********************************************************************************************************
*/

void  PollTask (void *p_arg)
{
	btn_state 	pushBtn;
	Xuint8		err;

    p_arg = p_arg;

	pushBtn = (btn_state)ReadPushBtn(1);
	
	while(1)
	{
//	    OSMutexPend(LEDMutex, 1, &err);

		if (err == OS_NO_ERR)
		{
			SetLEDBank(ReadDIPBlock() & 0xF);
//			OSMutexPost(LEDMutex);
		}
		
		// Update the push button state - detects when the button is held down.
		pushBtn = GetPushButtonStatus(pushBtn);

		if (pushBtn == btn_down)
		{
//			err = OSFlagPost(PlayStatus, ROUND_PLAYED, OS_FLAG_SET, &err);
		}
		
		OSTimeDly(5);
	}
}

/*
*********************************************************************************************************
*                                             BankTask()
* 
* Description: This function keeps track of the player winnings (or losses). It runs only when an 
*			   event flag signals that a round has been played.
*              
* Arguments  : None
*
* Returns    : None
*********************************************************************************************************
*/

void  BankTask (void *p_arg)
{
	Xuint32		myBank = 5000;
	Xuint32		bet;
	Xuint8		err;
	Xuint8		target;
	OS_FLAGS	value;

	while (1)
	{
		bet	= 500;
    	xil_printf("Bet = $%d, Bank = $%d\n\r", bet, myBank);	

		target = GetTarget();
//		value = OSFlagPend(PlayStatus, 
//					   ROUND_PLAYED, 
//						   OS_FLAG_WAIT_SET_ALL + OS_FLAG_CONSUME,
//						   0,
//						   &err);

		if (Get_7SegVal(2) == target)
		{
//			err = OSFlagPost(PlayStatus, WINNER, OS_FLAG_SET, &err);
			xil_printf("\fYou win!!\n\r");
			myBank += bet;
		}

		else
		{
			xil_printf("\fTough luck, try again...\n\r");
			myBank -= bet;

			if (myBank <= 0)
			{
				xil_printf("GAME OVER, YOU ARE BROKE\n\r");
        		OSTimeDly(OS_TICKS_PER_SEC * 2);
				xil_printf("Starting new game...\n\r");
				OSTimeDly(OS_TICKS_PER_SEC);
				__asm__ volatile ("bri _start");
			}
		}
	}
}


/*
*********************************************************************************************************
*                                              LEDsTask()
* 
* Description: A task to output a pattern on the board LEDs.
*              
* Arguments  : p_arg     Argument passed to task when task is created.  Unused.
*
* Returns    : None
*********************************************************************************************************
*/

void  LEDsTask (void *p_arg)
{
    INT8U  		err;
	Xuint8		idx;
	OS_FLAGS	value;

	while (1)
	{
//		value = OSFlagPend(PlayStatus, 
//						   WINNER, 
//						   OS_FLAG_WAIT_SET_ALL + OS_FLAG_CONSUME,
//						   0,
//						   &err);

//		OSMutexPend(LEDMutex, 0, &err);

		for (idx = 0; idx < 5; idx++)
		{
	        XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0xE);
			OSTimeDly(OS_TICKS_PER_SEC / 5);
	        XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0xC);
			OSTimeDly(OS_TICKS_PER_SEC / 5);
	        XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x8);
			OSTimeDly(OS_TICKS_PER_SEC / 5);
	        XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x0);
			OSTimeDly(OS_TICKS_PER_SEC / 5);
	        XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0xF);
			OSTimeDly(OS_TICKS_PER_SEC / 2);
		}

//		OSMutexPost(LEDMutex);
	}
}

/*
*********************************************************************************************************
*                                 GetPushButtonStatus
* 
* Description: Retrieve the status of a push button.  There are three possible states:  Up, Down or
*              Held down.
*              
* Arguments  : Current state of the button (from the previous call or initial value)
*
* Returns    : New button state.
*********************************************************************************************************
*/
btn_state
GetPushButtonStatus(
	btn_state currentState)
{
	btn_state newState;

	newState = (btn_state)ReadPushBtn(1);

	switch (currentState)
	{
		case btn_held_down:
			currentState = (newState == btn_up) ? btn_up : btn_held_down;
			break;

		case btn_down:
			currentState = btn_held_down;
			break;

		default: // btn_up
			currentState = newState;
			break;
	}

	return currentState;
}

/*
*********************************************************************************************************
*                                             GetTarget
* 
* Description: Calculates a random value as the new target for the operator.  Operator will attempt
*              to press the push button when the 7-segment display shows the target value.
*              
* Arguments  : None.
*
* Returns    : New target (0x0 - 0xF)
*********************************************************************************************************
*/
Xuint8
GetTarget()
{
	Xuint8	value;

	value = rand() & 0xF;
	xil_printf("Try to press PUSH1 when the display reads 0x%x\n\r", value);

	return value;
}
