/******************************************************************************
*
*       XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
*       AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
*       SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
*       OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
*       APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
*       THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
*       AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
*       FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
*       WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
*       IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
*       REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
*       INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
*       FOR A PARTICULAR PURPOSE.
*
*       (c) Copyright 2008 Xilinx Inc.
*       All rights reserved.
*
******************************************************************************/

/*****************************************************************************/
/**
* @file helloworld_demo.h
*
*
* This file contains a list of constant definitions & function prototyptes for
* various Virtex-4 Factory tests.
*
* @note     None.
*
* <pre>
*
* MODIFICATION HISTORY:
*
* Ver   Who  Date     Changes
* ----- ---- -------- --------------------------------------------------------
* 1.00  sun  10/03/07  First release.
* </pre>
*
******************************************************************************/


#ifndef INTG_H  /* Prevent circular inclusions */
#define INTG_H  /* by using protection macros. */

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/

/*
 * Includes that define system constants.
 */
#include "xparameters.h"

/*
 * Includes that define driver APIs for these we will be using.
 */
#include "xintc.h"
#include "xstatus.h"
#include "xbasic_types.h"

/*
 * Select the processor underlying.
 */
#ifdef __MICROBLAZE__
#include "mb_interface.h"
#endif

#ifdef __PPC__
#include "xexception_l.h"
#endif

/************************** Constant Definitions *****************************/

#define LOOP_NUM            2            /* Test loop number. */
#define TOTAL_BYTES         32
#define LOOP_TIME_OUT       0x000FFFFF

/*
 * Constants indicating INTC device ID and interrupt ID. They are defined in
 * xparameters.h.
 */

#define INTC_DEVICE_ID  XPAR_XPS_INTC_0_DEVICE_ID



/**************************** Type Definitions *******************************/

/***************** Macros (Inline Functions) Definitions *********************/

/************************** Variable Definitions *****************************/

/************************** Function Prototypes ******************************/
int MemoryTest(void);
int MemoryWrite(u32 *StartAddress, u32 NoOfBytes, u32 ByteToWrite);
int MemoryRead(u32 *StartAddress, u32 NoOfBytes);
int LedTest(void);
int PushButtonTest(void);
void menu(void);
void ClearScreen(void);

int check_button(unsigned long button);
void push_button_init ();
void push_button_app();


#ifdef __cplusplus
}
#endif

#endif            /* End of protection macro.*/
