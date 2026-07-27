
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
* @file helloworld_demo.c
*
*
* This file contains a list of functions providing the menu driven test
* functionality for various Virtex-4 Factory tests.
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

/***************************** Include Files *********************************/

#include "helloworld_demo.h"
#include "xutil.h"
#include <stdlib.h>
#include <stdio.h>
#include "xgpio.h"

/************************** Constant Definitions *****************************/

/************************** Constant Definitions *****************************/

/*
 * One-of test sub-menu selections.
 */
#define BLINK_DELAY     					25000
#define BLINK_LOOP	     					100000

/**************************** Type Definitions *******************************/

/***************** Macros (Inline Functions) Definitions *********************/

/************************** Function Prototypes ******************************/
int GetUserInput(char* Prompt, char* Response, int MaxChars);

/************************** Variable Definitions *****************************/

/*
 * Instance of the XIntc driver.
 */
XIntc InterruptController;

char CmdLine[132];

/************************** Main Program *************************************/

int main()
{
    int Status;
    int Result;
    char* Token;
    char *Command;
    char* tmp;
    int   QuitToMain = 0;
    int   TestFailures;
    u32 RunTestMask;
    u32 ByteToWrite;
    u32 StartAddress;
    u32 NumOfBytes;

    static XIntc intc;
    static XGpio Push_Buttons_Gpio;

    /*
     * Print Test Section Title.
	 */
	xil_printf("\n\r********************************************************");
	xil_printf("\n\r********************************************************");
    	xil_printf("\n\r**         Xilinx Virtex-4 ML403 Development kit      **");
    	xil_printf("\n\r********************************************************");
    	xil_printf("\n\r********************************************************\r\n");

	LedTest();
	PushButtonTest();
	MemoryTest();

    	xil_printf("\r\n Press any key to continue....\n\r");
	inbyte();

	while(!QuitToMain) {

		xil_printf("\r\n Type <Menu> for options \r\n\n");

		xil_printf("->");

		/*
		 * Wait for input.
		 */
		while(!GetUserInput("",CmdLine, sizeof(CmdLine) - 1));

		Command = (char*)strtok_r(CmdLine, " ", &tmp);


		Result = strcmp(Command, "mwr");
		if(Result == 0) {
			Token = (char*)strtok_r(0, " ", &tmp);
			StartAddress = strtoul(Token, NULL, 16);
			if(((StartAddress) < XPAR_DDR_SDRAM_MPMC_BASEADDR) || ((StartAddress) > XPAR_DDR_SDRAM_MPMC_HIGHADDR)){
				xil_printf("\r\n Start Adress Should be in Range between 0x%X  and 0x%X \r",XPAR_DDR_SDRAM_MPMC_BASEADDR,XPAR_DDR_SDRAM_MPMC_HIGHADDR);
				xil_printf("\r\n However,Value of address given is 0x%x \r\n", StartAddress);
				return XST_FAILURE;
			}

			Token = (char*)strtok_r(0, " ", &tmp);
			NumOfBytes = strtoul(Token, NULL, 16);
			Token = (char*)strtok_r(0, " ", &tmp);
			ByteToWrite = strtoul(Token, NULL, 16);

			if((StartAddress + NumOfBytes) > XPAR_DDR_SDRAM_MPMC_HIGHADDR) {
				NumOfBytes = XPAR_DDR_SDRAM_MPMC_HIGHADDR - StartAddress;
			}

			MemoryWrite((u32*)StartAddress, NumOfBytes, ByteToWrite);
		}

		Result = strcmp(Command, "mrd");
		if(Result == 0) {
			Token = (char*)strtok_r(0, " ", &tmp);
			StartAddress = strtoul(Token, NULL, 16);
			if(((StartAddress) < XPAR_DDR_SDRAM_MPMC_BASEADDR) || ((StartAddress) > XPAR_DDR_SDRAM_MPMC_HIGHADDR)){
				xil_printf("\r\n Start Adress Should be in Range between 0x%X  and 0x%X \r",XPAR_DDR_SDRAM_MPMC_BASEADDR,XPAR_DDR_SDRAM_MPMC_HIGHADDR);
				xil_printf("\r\n However,Value of address given is 0x%x \r\n", StartAddress);
				return XST_FAILURE;
			}
			Token = (char*)strtok_r(0, " ", &tmp);
			NumOfBytes = strtoul(Token, NULL, 16);

			if((StartAddress + NumOfBytes) > XPAR_DDR_SDRAM_MPMC_HIGHADDR) {
				NumOfBytes = XPAR_DDR_SDRAM_MPMC_HIGHADDR - StartAddress;
			}

			MemoryRead((u32*)StartAddress, NumOfBytes);
		}

		Result = strcmp(Command, "Led");
		if(Result == 0) {
			LedTest();
		}

		Result = strcmp(Command, "PBT");
		if(Result == 0) {
			PushButtonTest();
		}

		Result = strcmp(Command, "Mem");
		if(Result == 0) {
			MemoryTest();
		}

		Result = strcmp(Command, "Menu");
		if(Result == 0) {
			menu();
		}

		Result = strcmp(Command, "cls");
		if(Result == 0) {
			ClearScreen();
		}

		Result = strcmp(Command, "Test");
		if(Result == 0) {
			LedTest();
			PushButtonTest();
			MemoryTest();
		}

		Result = strcmp(Command, "q");
				if(Result == 0) {
		    	QuitToMain = 1;
		}
	}
}

/*****************************************************************************/
/**************** Clear Hyperterminal Screen *********************************/
/*****************************************************************************/

void ClearScreen (void)
{
	u32 index;

	for (index = 0; index < 50; index++) {
	xil_printf("\r\n\r\n");
	}

}

/*****************************************************************************/
/**************** Memory test performed on DDR2 Memory************************/
/*****************************************************************************/

int MemoryTest(void)
{
  	XStatus Status;

    Status = XUtil_MemoryTest32((u32*)XPAR_DDR_SDRAM_MPMC_BASEADDR + 0x8000, 1024, 0xAAAA5555, XUT_ALLMEMTESTS);
    if (Status == XST_SUCCESS) {
       xil_printf("\r\n Memory Test PASSED!\r\n");
    }
    else {
       xil_printf("\r\n Memory Test FAILED!\r\n");
    }
}

/*****************************************************************************/
/**************** Memory Write performed on DDR2 Memory************************/
/*****************************************************************************/

int MemoryWrite(u32 *StartAddress, u32 NoOfBytes, u32 ByteToWrite)
{
	u32 Val = 0;
	u32 index;

	if (ByteToWrite == 0) {
	 Val = 0xDEADBEAF;
	}
	else {
	  Val = ByteToWrite;
	}

	xil_printf("\r\n Writing to Memory Adress...\r");

	for (index = 0L; index < NoOfBytes; index++) {
	    StartAddress[index] = Val;
 		xil_printf("\t\t\t 0x%X \r",StartAddress + index);
	}
}




/*****************************************************************************/
/**************** Memory Read performed on DDR2 Memory************************/
/*****************************************************************************/

int MemoryRead(u32 *StartAddress, u32 NoOfBytes)
{
	u32 Word;
	u32 index;

	xil_printf("\r\nReading...\r\n");

	for (index = 0; index < NoOfBytes; index++) {
		Word = StartAddress[index];
	xil_printf("\r\n Address is 0x%X Data is 0x%X \r\n", StartAddress + index, Word);
	}


}

/*****************************************************************************/
/****************LED Walking test performed on GPIO***************************/
/*****************************************************************************/

int LedTest(void)
{
	u32 Status;
	int Delay;
	int index;

      	xil_printf("\r\nWalking LED'S test..Observe the LED'S...\r\n");

      	Status = GpioOutputExample(XPAR_LEDS_4BIT_DEVICE_ID,4);


    	if (Status == XST_SUCCESS) {
    	xil_printf("\r\n LED's test PASSED \r\n");
    	}
    	else {
    	xil_printf("\r\n LED's test FAILED.\r\n");
      	}
	XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x0);
}


/*****************************************************************************/
/**************** PUSH BUTTON TEST performed on GPIO************************/
/*****************************************************************************/

/*****************************************************************************/

int PushButtonTest(void)
{
	push_button_app();
}


/*****************************************************************************/
/**************** Menu Listing all the test available*************************/
/*****************************************************************************/

void menu (void){
	xil_printf("\r\n\r\n Xilinx Virtex-4 ML403 Development kit Demo Menu!\r\n\r\n");
	xil_printf("Mem \t\t\t\t\t Test DDR2 SDRAM\r\n");
	xil_printf("Led \t\t\t\t\t Testthe LEDs\r\n");
	xil_printf("PBT \t\t\t\t\t Test Push Buttons\r\n");
	xil_printf("Test \t\t\t\t\t Perform All factory tests\r\n");
	xil_printf("mwr <addr><No bytes><data> \t\t Write DDR2 mem locations with given data\r\n");
	xil_printf("mrd <addr><No bytes>\t\t\t Read No of DDR2 mem locations and print data\r\n");
	xil_printf("Menu \t\t\t\t\t Display Menu Options \r\n");
	xil_printf("cls \t\t\t\t\t Clear Screen\r\n");
	xil_printf("q \t\t\t\t\t Quit\r\n");
	}

/*****************************************************************************/
/**
* Retrieve a line of input from the user. A line is defined as all characters
* up to a newline.
*
* @param    Prompt Printed before string is accepted to que the user to enter
*           something.
* @param    Response Null terminated string with newline stripped
* @param    MaxChars Maximum number of characters to read (excluding null)
*
* @return   Number of characters read (excluding newline)
*
* @note     None
*
******************************************************************************/
int GetUserInput(char* Prompt, char* Response, int MaxChars)
{
    u32 Index;
    u8 Finished;

    /*
     * Display prompt
     */
    if (Prompt) xil_printf(Prompt);

    /*
     * This basically implements a fgets function. The standalone EDK stdin
     * is apparantly buggy because it behaves differently when newline is
     * entered by itself vs. when it is entered after a number of regular chars
     * have been entered.Characters entered are echoed back.
     */
    Finished = 0;
    Index = 0;

    while(!Finished)
    {
        /*
         * Flush out any output pending in stdout
         */
        fflush(stdout);

        /*
         * Wait for a character to arrive
         */
        Response[Index] = inbyte();

        /*
         * Normal chars, add them to the string and keep going
         */
        if ((Response[Index] >= 0x20) && (Response[Index] <=0x7E))
        {
            xil_printf("%c", Response[Index++]);
            continue;
        }

        /*
         * Control chars
         */
        switch(Response[Index])
        {
            /*
             * Carriage return
             */
            case 0x0D:
                Response[Index] = 0;
                Finished = 1;
                xil_printf("\n");
                break;

            /*
             * Backspace
             */
            case 0x08:
                if (Index != 0)
                {
                    /*
                     * Erase previous character and move cursor back one space
                     */
                    xil_printf("\b \b");
                    Response[--Index] = 0;
                }
                break;

            /*
             * Ignore all other control chars
             */
            default:
                continue;
        }
    }

    return(Index);
}


