/********************************************************************
*    File Name:  main.c
*      Version:  1.0
*         Date:  10/19/2003
*
*      Company:  Xilinx
*
*   Disclaimer:  THESE DESIGNS ARE PROVIDED "AS IS" WITH NO WARRANTY
*                WHATSOEVER AND XILINX SPECIFICALLY DISCLAIMS ANY
*                IMPLIED WARRANTIES OF MERCHANTABILITY, FITNESS FOR
*                A PARTICULAR PURPOSE, OR AGAINST INFRINGEMENT.
*
*                Copyright (c) 2001 Xilinx, Inc.
*                All rights reserved
**********************************************************************/

/********************************************************************
* This program uses the timer and gpio to demonstrate interrupt handling.
* The timer is set to interrupt regularly. The frequency is set in the code.
* Every time there is an interrupt from the timer, 
* a rotating display of leds on the board is updated.
*
* The LEDs and switches are in these bit positions: 
* LSB 0: gpio_io<3> 
* LSB 1: gpio_io<2> 
* LSB 2: gpio_io<1> 
* LSB 3: gpio_io<0> 
**********************************************************************/

/* This is the list of files that must be included to access the peripherals:
 * xtmrctr.h - to access the timer
 * xintc_l.h - access interrupt controller.
 * xparameters.h  - General purpose definitions.  Must always be included
 *           when any drivers/print routines are accessed.  This defines
 *           addresses of all peripherals, declares the interrupt service
 *           routines, etc.
 */
#include "xtmrctr_l.h"
#include "xintc_l.h"
#include "xparameters.h"
#include "xexception_l.h"
#include "xgpio.h"
#include "sleep.h"
#include "xuartlite_l.h"
#include "xtime_l.h"
#include "xpseudo_asm.h"
#include "stop_watch.h"


#define FIFO_SIZE     200
#define DELAY		  100000 


/* Function Declaration */

Xint16 FIFO_getchar(void);


/* Global variables */

static Xuint8 FIFO[FIFO_SIZE], FIFO_head, FIFO_tail, FIFO_ByteCount;
Xuint32 timer_count = 1; /* default timer_count */
unsigned int count_2 = 0;

XGpio gpio;

char *lcd_message_line1[2] = {"      Memec     ", "     PowerPC    "};
char *lcd_message_line2[2] = {" Virtex-4 Board ", "Interrupt Design"};

/*
 * Interrupt service routine for the timer.  It has been declared as an ISR in
 * the mss file using the attribute INT_HANDLER.  libgen automatically
 * registers it as the routine to be called when an interrupt occurs.  The exception
 * handler ensures that all registers are correctly saved, and that the return from 
 * the interrupt occurs correctly.  The ISR can be written as a normal C routine.  
 * The peripheral can be accessed using XPAR_<peripheral name in the mhs file>_BASEADDR 
 * as the base address.
 */

void timer_int_handler(void * baseaddr_p) {
   Xint32 baseaddr = (int)baseaddr_p;
   Xuint32 csr0 = 0;
   Xuint32 csr1 = 0;

   Xuint32 count0 = 0;
   Xuint32 count1 = 0, speedup;
	char time_total_string[20];


	//start timer to keep track of completion time
	stop_watch(1, 0);


  //xil_printf("\r\n*** Entering ISR ***\r\n"); 

  /* Read timer 0 CSR to see if it raised the interrupt */
  csr0 = XTmrCtr_mGetControlStatusReg(baseaddr, 0);
  
  /* Read timer 1 CSR to see if it raised the interrupt */
  csr1 = XTmrCtr_mGetControlStatusReg(baseaddr, 1);


	//Calculate and display completion time
	speedup = stop_watch(5, 0) / 1000;
	sprintf(time_total_string, " %d ms", speedup);


  /* See if the timer0 went off */
  if (csr0 & XTC_CSR_INT_OCCURED_MASK) {

	xil_printf("\r\n*** Timer 0 ***\r\n");





	/* Shift the count */

    while (count0 < 8) {
      count0++;
	  XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x6);
      usleep(DELAY); 
	  XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x0);
      usleep(DELAY);
	}


	lcd_write(XPAR_MYLCD_BASEADDR, lcd_message_line1[count_2]);
	lcd_line(XPAR_MYLCD_BASEADDR, 2);
	lcd_write(XPAR_MYLCD_BASEADDR, lcd_message_line2[count_2]);
	lcd_line(XPAR_MYLCD_BASEADDR, 1);

   count_2 = count_2 + 1;

   if (count_2 == 2) {
	   count_2 = 0;
   }
	/* Clear the timer interrupt */
	XTmrCtr_mSetControlStatusReg(baseaddr, 0, csr0);
  }

  /* See if the timer1 went off */
  if (csr1 & XTC_CSR_INT_OCCURED_MASK) {

	xil_printf("\r\n*** Timer 1 ***\r\n");

	/* Shift the count */

    while (count1 < 8) {
      count1++;
	  XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0xf);
      usleep(DELAY); 
	  XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, 0x0);
      usleep(DELAY);
	}

    /* Clear the timer interrupt */
  	XTmrCtr_mSetControlStatusReg(baseaddr, 1, csr1);
  } 
  //xil_printf("\r\n*** Leaving ISR ***\r\n"); 


}


/*
 * Interrupt service routine for the timer. This is registered using 
 * XExc_RegisterHandler function. This is associated with Periodic Interval
 * Timer (PIT) Interrupt. 
 *
 * The baseaddr_p pointer points to 0x00000000, because PIT is an internal exception.
 */
void pit_timer_int_handler(void * baseaddr_p) {
   
    Xuint32 i = 0;
	Xuint32 count = 1;

	xil_printf("\r\n*** PIT Timer ***\r\n");
	
    /* Increment the count */
    while (count < 16) {
      count++;
	  XGpio_mSetDataReg(XPAR_LEDS_4BIT_BASEADDR, 1, count);
      usleep(DELAY); 
    }
    /* The interrupt handler must clear the TSR(PIS) field before exiting */
    /* PIT interrupts are persistent */  
	XTime_TSRClearStatusBits(XREG_TSR_PIT_INTERRUPT_STATUS); 
}


void uart_int_handler(void *baseaddr_p) {
  Xuint32 baseaddr = XPAR_RS232_BASEADDR;  // *(Xuint32*)baseaddr_p;
  
  while(!XUartLite_mIsReceiveEmpty(baseaddr)) {
    if(FIFO_ByteCount < FIFO_SIZE) {
      FIFO[FIFO_head] = XUartLite_RecvByte(baseaddr);
      ++FIFO_head;
	  ++FIFO_ByteCount;

      if(FIFO_head >= FIFO_SIZE) {
        FIFO_head = 0;
      }
    } 
	else {}
  }
}



int main() {

  Xuint32 i = 0, j = 0;
  Xuint32 interrupt_count = 0;
  Xint16 x = 0;


  /* Initialize the FIFO pointers */
  FIFO_head = 0;
  FIFO_tail = 0;
  FIFO_ByteCount = 0;

  /* Initialize and set the direction of the GPIO */
  XGpio_Initialize(&gpio, XPAR_LEDS_4BIT_DEVICE_ID);
  XGpio_SetDataDirection(&gpio, 1, 0);
  lcd_init(XPAR_MYLCD_BASEADDR);
	
  /* Print Banner */
  xil_printf("\r\n\r\n");
  xil_printf("****************************************************\r\n");
  xil_printf("*                                                  *\r\n");
  xil_printf("*          Memec V4FX12 LC Development Board       *\r\n");
  xil_printf("*          Interrupt Management Application        *\r\n");
  xil_printf("*                                                  *\r\n");
  xil_printf("****************************************************\r\n");
  xil_printf("\r\n\r\n");
  
  
  /* Initialize exception handling */
  XExc_Init();

  /* Register external interrupt handler */
  XExc_RegisterHandler(XEXC_ID_NON_CRITICAL_INT, (XExceptionHandler)XIntc_LowLevelInterruptHandler, (void *)0);

  /* Register PIT interrupt handler */
  XExc_RegisterHandler(XEXC_ID_PIT_INT, (XExceptionHandler)pit_timer_int_handler, (void *)0);
  
  /* Register UART interrupt handler */
  XIntc_RegisterHandler(XPAR_XPS_INTC_0_BASEADDR, XPAR_XPS_INTC_0_RS232_INTERRUPT_INTR, (XInterruptHandler)uart_int_handler, (void *)XPAR_RS232_BASEADDR);

  /* Register Timer interrupt handler */
  XIntc_RegisterHandler(XPAR_XPS_INTC_0_BASEADDR, XPAR_XPS_INTC_0_XPS_TIMER_1_INTERRUPT_INTR, (XInterruptHandler)timer_int_handler, (void *)XPAR_XPS_TIMER_1_BASEADDR);

  /* Initialise and enable the PIT timer */
  XTime_PITSetInterval( 0xffffff00 );
  XTime_PITEnableAutoReload();



  /* Start the interrupt controller */
  XIntc_mMasterEnable(XPAR_XPS_INTC_0_BASEADDR);

  /* Set the gpio as output on high 4 bits (LEDs)*/
  XGpio_mSetDataDirection(XPAR_LEDS_4BIT_BASEADDR, 1, 0x00);


  /* set the number of cycles the timer counts before interrupting */
  XTmrCtr_mSetLoadReg(XPAR_XPS_TIMER_1_BASEADDR, 0, (timer_count*timer_count+1) * 80000000);
  XTmrCtr_mSetLoadReg(XPAR_XPS_TIMER_1_BASEADDR, 1, (timer_count*timer_count+1) * 10000000);

  /* reset the timers, and clear interrupts */
  XTmrCtr_mSetControlStatusReg(XPAR_XPS_TIMER_1_BASEADDR, 0, XTC_CSR_ENABLE_TMR_MASK | XTC_CSR_ENABLE_INT_MASK | XTC_CSR_AUTO_RELOAD_MASK | XTC_CSR_DOWN_COUNT_MASK );
  XTmrCtr_mSetControlStatusReg(XPAR_XPS_TIMER_1_BASEADDR, 1, XTC_CSR_ENABLE_TMR_MASK | XTC_CSR_ENABLE_INT_MASK | XTC_CSR_AUTO_RELOAD_MASK | XTC_CSR_DOWN_COUNT_MASK );
	
  /* Enable timer and uart interrupts in the interrupt controller */
  XIntc_mEnableIntr(XPAR_XPS_INTC_0_BASEADDR, XPAR_XPS_TIMER_1_INTERRUPT_MASK | XPAR_RS232_INTERRUPT_MASK);
  
  /* Enable uart interrupts */
  XUartLite_mEnableIntr(XPAR_RS232_BASEADDR);
  
  /* Enable pit interrupt */
  XTime_PITEnableInterrupt() ; 

  /* Enable PPC non-critical interrupts */
  XExc_mEnableExceptions(XEXC_NON_CRITICAL);

  /* Wait for interrupts to occur */
  while (1) {
  	
	xil_printf("Running Main\r\n");
	usleep(DELAY);

	interrupt_count++;
	
	x=FIFO_getchar();
    
	if(x != -1) {
       XUartLite_SendByte(XPAR_RS232_BASEADDR, x);  
    }
  }
}
 



Xint16 FIFO_getchar(void) {
  Xuint8 c;
  if(FIFO_ByteCount > 0) {
    c = FIFO[FIFO_tail++];
    if(FIFO_tail >= FIFO_SIZE) {
      FIFO_tail = 0;
    }
    --FIFO_ByteCount;
    return(c);
  }
  return(-1);
}
