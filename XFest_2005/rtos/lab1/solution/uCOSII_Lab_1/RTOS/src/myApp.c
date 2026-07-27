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

#define  LOAD_TASK_ID              5 
#define  LOAD_TASK_PRIO            5
#define  LOAD_TASK_STK_SIZE      128

// Global Variables
Xuint8 icon_num[] = {0,1,6,4,3,2,6,5};

// ===============================================================================
// Define the task stacks.
static  OS_STK   AppTaskStk[APP_TASK_STK_SIZE];  /* Define App task stack */
static  OS_STK   LoadTaskStk[LOAD_TASK_STK_SIZE];  /* Define Load task stack */

//====================================================

static  void	AppTask(void *p_arg);
static  void	LoadTask(void *p_arg);

int 
main (void) 
{
	print("\f-- Entering main() - Lab 1 Micro C/OS-II --\n\r");
	xil_printf("Built: %s %s\n\r", __DATE__, __TIME__);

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
		SetLEDBank(level);
		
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
