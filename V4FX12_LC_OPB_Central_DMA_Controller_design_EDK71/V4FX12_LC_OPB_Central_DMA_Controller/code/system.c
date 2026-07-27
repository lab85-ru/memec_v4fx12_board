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
//     (c) Copyright 2004 Memec, Inc.
//     All rights reserved.
//
//---------------------------------------------------------------------------*/
/******************************************************************************
* Function name         :  system.c
* returns               :  
* Created by            :  Nasser Poureh 
* Date Created          :  6/16/04
* Company				:  Insight Electronics
* Description           :  Main Program
* Notes                 :  
******************************************************************************/


#include "xuartlite_l.h"
#include "xgpio_l.h"
#include "xparameters.h"
#include "function.h"
#include "xdmacentral.h"
#include "xstatus.h"

#define true 1
#define false 0
#define dma_byte_count 64


// This data packet will be written to the PLB SDRAM and then moved to the OPB block RAM
// using the DMA controller.

Xuint32 data_packet[16] =	{	
								0x0408010,0x14181c20,0x24282c30,
								0x34383c40,0x44484c50,0x54585c60,
								0x64686c70,0x74787c80,0x84888c90,
								0x94989ca0,0xa4a8acb0,0xb4b8bcc0,
								0xc4c8ccd0,0xd4d8dce0,0xe4e8ecf0,
								0xf4f8fc04
							};

main() {

	int temp_data, initial_value, i, j, sw_input;
	int wait_on_sw = 1, push_sw_on, LED_loopback_test, loop_count;
	Xuint32* sdram_location = (Xuint32 *) XPAR_DDR_SDRAM_32MX16_MEM0_BASEADDR;
	Xuint32* plb_bram = (Xuint32 *) XPAR_PLB_BRAM_IF_CNTLR_2_BASEADDR;
	int sdram_data_read, sdram_data_read_error, mem_size;
	Xuint32* temp;

	XDmaCentral Dma; 
	XStatus Result;

	Xuint32* dma_source = (Xuint32 *) (XPAR_PLB_BRAM_IF_CNTLR_2_BASEADDR + 0x100);
	Xuint32* dma_destination = (Xuint32 *) (XPAR_DDR_SDRAM_32MX16_MEM0_BASEADDR + 0x200);


	int dma_control_reg;
                   

//	Printing a banner on the Hyper Terminal.

printf_uart("		#########################################\n\r");
printf_uart("		#                                       #\n\r");
printf_uart("		#                 Memec                 #\n\r");
printf_uart("		#    Virtex-4 FX12 Development Board    #\n\r");
printf_uart("		#                                       #\n\r");
printf_uart("		#########################################\n\r");
printf_uart("\n\r");
printf_uart("\n\r");



//	Initializing the GPIO port

	printf_uart("1) Initializations In Progress\n\r");
	initialize_all();


//	SDRAM Test.

	printf_uart("\n\r");
	printf_uart("2) Testing SDRAM\n\r");

	mem_size = 4194304;
	sdram_data_read_error = 0;

		temp = sdram_location;
		for (loop_count = 0; loop_count < mem_size; loop_count++) {
			*sdram_location = loop_count;
				sdram_location++;
		}



		sdram_location = temp;
		for (loop_count = 0; loop_count < mem_size; loop_count++) {
			sdram_data_read = *sdram_location;

			if (sdram_data_read != loop_count) {
				printf_uart("   SDRAM Test Failed\n\r");
				printf_uart("   SDRAM Data Read =     ");
				printf_data(sdram_data_read, 0, 32);
				printf_uart("   SDRAM Expected Data = ");
				printf_data(loop_count, 0, 32);
				printf_uart("   SDRAM Address =       ");
				printf_data((int)sdram_location, 0, 32);
				sdram_data_read_error++;
				loop_count = mem_size + 1;
			}
			else {
				sdram_location++;
			}
		}



	if (sdram_data_read_error == 0) {
		printf_uart("   SDRAM Test Passed\n\r");
	}
	printf_uart("\n\r");



//	Initializing the OPB block RAM
	mem_size = 16384;

	for (loop_count = 0; loop_count < mem_size; loop_count++) {
		*sdram_location = 0;
			sdram_location++;
	}



//	Writing user data packet to the PLB BRAM
	temp = dma_source;

	for (loop_count = 0; loop_count < 16; loop_count++) {
		*temp = data_packet[loop_count];
			temp++;
	}


//	Initializing the DMA controller
  	printf_uart("3) Initializing the DMA controller\n\r");

	Result = XDmaCentral_Initialize(&Dma, XPAR_PPC_DMA_DEVICE_ID);
	if (Result == XST_SUCCESS) {
		printf_uart("   DMA Initialization Passed\n\r");
	}
	else {
		printf_uart("   DMA Initialization Failed\n\r");
	}

	printf_uart("\n\r");

	XDmaCentral_Reset(&Dma);

	XDmaCentral_SetControl(&Dma, 0xC0000004);


//	Starting the DMA transfer
  	printf_uart("4) Starting the DMA transfer\n\r");

	XDmaCentral_Transfer(&Dma,dma_source,dma_destination,dma_byte_count);

  	printf_uart("   DMA transfer completed\n\r");


//	The following routine flashes the User LEDs.
  	printf_uart("\n\r");
  	printf_uart("5) Flashing User LEDs\n\r");

	initial_value = 0x8;

	while (1) {
		for (loop_count = 0; loop_count < 4; loop_count++) {
			temp_data = ((initial_value >> loop_count) ^ 0xf);
			user_led_write(temp_data);
			_wait(10000000);
		}
		initial_value = 0x8;
	}


}
  
 
