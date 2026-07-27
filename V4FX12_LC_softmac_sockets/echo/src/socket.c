/*
 * XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
 * SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
 * XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
 * AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
 * OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
 * IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
 * AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
 * FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
 * WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
 * IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
 * REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
 * INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
 * FOR A PARTICULAR PURPOSE.
 *     
 * (c) Copyright 2002, 2003 Xilinx, Inc.
 * All rights reserved.
 *
 */

/*
 * Copyright (c) 2001, 2002, 2003 Swedish Institute of Computer Science.
 * All rights reserved. 
 * 
 * Redistribution and use in source and binary forms, with or without 
 * modification, are permitted provided that the following conditions 
 * are met:
 *
 * 1. Redistributions of source code must retain the above copyright notice,
 *    this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright notice,
 *    this list of conditions and the following disclaimer in the documentation
 *    and/or other materials provided with the distribution.
 * 3. The name of the author may not be used to endorse or promote products
 *    derived from this software without specific prior written permission. 
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR 
 * IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES 
 * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN 
 * NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, 
 * SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED 
 * TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR 
 * PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF 
 * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING 
 * NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
 * SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 */

/* Simple test-case for the BSD socket API  : echo on TCP port 7 */

/* Xilinx Includes */
#include "xuartns550_l.h"
#include "xtime_l.h"
#include "xparameters.h"
#include "xcache_l.h"
#include "xgpio_l.h"
#include "xintc.h"
#include "xbasic_types.h"
#include "xstatus.h"
#include "xexception_l.h"

/* lwIP Includes */
#include "netif/xemacif.h"
#include "lwip/tcpip.h"
#include "lwip/memp.h"
#include "netif/etharp.h"
#include "lwip/sys.h"
#include "lwip/sockets.h"

#define UART_BASEADDR   XPAR_RS232_UART_BASEADDR 
#define UART_CLOCK      (XPAR_XUARTNS550_CLOCK_HZ)
#define UART_BAUDRATE   (9600)

#define GPIO_BASEADDR   XPAR_LEDS_4BIT_BASEADDR

// Upper 6 bytes of MAC - Xilinx Ethernet OUI = 00-0A-35
#define XILINX_MAC_OUI0 0x00
#define XILINX_MAC_OUI1 0x00
#define XILINX_MAC_OUI2 0x00


char buf[400];
static void show_dotted_decimal( char * address_array);
static void show_dashed_hex( int bytes, char *address_array);

// Static Global Variables
static u8_t my_timer = 0;

// External Global Variables

/* defined in lwip/src/core/tcp.c */
extern u32_t tcp_ticks; 
/* defined in EDK generated xemacif_g.c file */
extern XEmacIf_Config XEmacIf_ConfigTable[]; 

/*---------------------------------------------------------------------------*/
// show dotted decimal prints a dotted decimal address to the UART           */
/*---------------------------------------------------------------------------*/
static void show_dotted_decimal( char *address_array)
{
    int bb;
    char temp;

    for(bb=0;bb<4;bb++)
    {
        temp = address_array[bb];
        if(bb!=0) xil_printf(".");
        xil_printf("%d", (int) temp);      
    }
}

/*---------------------------------------------------------------------------*/
/* show dashed hex prints a dashed hex address to the UART                   */
/*---------------------------------------------------------------------------*/
static void show_dashed_hex( int bytes, char *address_array)
{
    //Assumes the caller passes the correct number of bytes
    int bb;

    for(bb=0;bb<bytes;bb++)
    {
        if(bb !=0) xil_printf("-");
        xil_printf("%02X", (int) address_array[bb]);
    }
}

/*---------------------------------------------------------------------------*/
/* print_app_header - prints the legal header                                */
/*---------------------------------------------------------------------------*/
void print_app_header()
{
    xil_printf("\n\n\n\n\n\n\n\n\r\n");
    xil_printf("####################################################################\r\n");
    xil_printf("# Xilinx TCP/IP Demo Application (ECHO  Server)                    #\r\n");
    xil_printf("#                                                                  #\r\n");
    xil_printf("# XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION \"AS IS\"  #\r\n");
    xil_printf("# SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR          #\r\n");
    xil_printf("# XILINX DEVICES.                                                  #\r\n");
    xil_printf("#                                                                  #\r\n");
    xil_printf("# (c) Copyright 2003, 2003 Xilinx, Inc.                            #\r\n");
    xil_printf("# All rights reserved.                                             #\r\n");
    xil_printf("#                                                                  #\r\n");
    xil_printf("####################################################################\r\n");
}


void* socket_process_thread(void* arg)   
{
   int len;
   int s = *((int*) arg);
   
   print ("SOCKET: Processing data for connection...");
   while((len = read(s,buf,400)) > 0) {
      write(s,buf,len);
   }
   
   print ("SOCKET: Closing socket...");
   close(s);
   print ("done.\r\n");
}

void* socket_app_thread(void *arg)
{
    struct ip_addr ipaddr, netmask, gw;
    struct netif *default_netif;
    char menu_select = 0;
    char low_mac[3] = {0x00,0x22,0x38};
    char fullmac[6] = {XILINX_MAC_OUI0, XILINX_MAC_OUI1, XILINX_MAC_OUI2,
                       low_mac[0], low_mac[2], low_mac[3]};
    char ip[4] =      {192,168,1,102};
    char subnet[4] =  {255,255,255,0};
    char gateway[4] = {192,168,1,254};

    int sock,s;
    int len;
    struct sockaddr_in addr,rem;

    XEmacIf_Config *xemacif_ptr = &XEmacIf_ConfigTable[0];
    /*
      while (1)
      {
      print("Sock Thread \n\r");
      }
    */
   

    /*-----------------------------------------------------------------------*/
    /* Initial Header and Menus.  Do this before the netif_init() so we can  */
    /* change the MAC Address and IP addresses if needed                     */
    /*-----------------------------------------------------------------------*/
    print_app_header();

    fullmac[0] = XILINX_MAC_OUI0;
    fullmac[1] = XILINX_MAC_OUI1;
    fullmac[2] = XILINX_MAC_OUI2;
    fullmac[3] = low_mac[0];
    fullmac[4] = low_mac[1];
    fullmac[5] = low_mac[2];
        
    /*-----------------------------------------------------------------------*/
    /* Set host addresses                                                    */
    /*-----------------------------------------------------------------------*/
    xemacif_setmac(0, (u8_t *) fullmac);                        //Set MAC
    IP4_ADDR(&gw, gateway[0],gateway[1],gateway[2],gateway[3]); //Set gateway
    IP4_ADDR(&ipaddr, ip[0],ip[1],ip[2],ip[3]);                 //Set ip
    IP4_ADDR(&netmask,subnet[0],subnet[1],subnet[2],subnet[3]); //Set subnet msk
   
    /*-----------------------------------------------------------------------*/
    /* Show some host boot stuff and parameters                              */
    /*-----------------------------------------------------------------------*/
    xil_printf("\r\nStarting Network Interface...\r\n");
    xil_printf("  MAC Address: "); show_dashed_hex(6, fullmac);  xil_printf("\r\n");
    xil_printf("  IP Address: ");  show_dotted_decimal(ip);      xil_printf("\r\n");
    xil_printf("  Subnet Mask: "); show_dotted_decimal(subnet);  xil_printf("\r\n");
    xil_printf("  Gateway IP: ");  show_dotted_decimal(gateway); xil_printf("\r\n");
    xil_printf("  Echo Port: 7 \r\n");
   
    /*-----------------------------------------------------------------------*/
    /* Set up the lwIP network interface...                                  */
    /*-----------------------------------------------------------------------*/
    /* allocate netif structure */  
    default_netif = mem_malloc(sizeof(struct netif));

    if (default_netif == NULL) {
        print(NETIF_DEBUG, ("netif_add(): out of memory for default_netif\n"));
        return NULL;
    }
    default_netif = netif_add(default_netif,
                              &ipaddr, 
                              &netmask,
                              &gw,
                              &XEmacIf_ConfigTable[0],
                              xemacif_init,
                              tcpip_input
);
   
    netif_set_default(default_netif);

    /* Register XEmacHandler with interrupt controller and enable interrupts
     * with XMK
     */
    register_int_handler(XPAR_OPB_INTC_0_ETHERNET_MAC_IP2INTC_IRPT_INTR,
                         (XInterruptHandler)XEmac_IntrHandlerFifo,
                         xemacif_ptr->instance_ptr);
   
    /* Enable EMAC interrupts in XMK */
    enable_interrupt(XPAR_OPB_INTC_0_ETHERNET_MAC_IP2INTC_IRPT_INTR);
   
    /*-----------------------------------------------------------------------*/
    /* create socket and start application                                   */
    /*-----------------------------------------------------------------------*/
    print ("SOCKET: Creating socket..");
    sock = socket(AF_INET,SOCK_STREAM,0);	
    print ("done.\r\n");

    print ("SOCKET: Doing bind..");
    addr.sin_family = AF_INET;
    addr.sin_port = htons(7);
    addr.sin_addr.s_addr = INADDR_ANY;
   
    bind(sock,(struct sockaddr *)&addr,sizeof(addr));
    print ("done.\r\n");

    print ("SOCKET: Listening...");
    listen(sock,5);
    print ("done.\r\n");

    while(1) {	
        len = sizeof(rem);
        print ("SOCKET: Accepting a new connection...");
        s = accept(sock,(struct sockaddr*)&rem,&len);
        print ("done.\r\n");
        
        // Start a new thread that handles the data for the new conn
        sys_thread_new(socket_process_thread, &s, 0);
    }
    //return 1; 
}

void* socket_thread(void* arg)
{
    /*-----------------------------------------------------------------------*/
    /* Do LWIP System Inits                                                  */
    /*-----------------------------------------------------------------------*/
    xil_printf("Initializing lwIP .");
    lwip_init();
    xil_printf(".");
    xil_printf(" done.\r\n");
   
    sys_thread_new(socket_app_thread, 0, 0);
   
}



void* dummy_thread(void* arg)
{
    int i;
   
    while (1)
    {
        print("DUMMY THREAD \n\r");
        for (i=0; i < 0x3ffffff; i++);
    }
}

/*
  void* dummy2_thread(void* arg)
  {
  while (1)
  print("DUMMY2 THREAD \n\r");   
  }
*/
int main()
{
    /*-------------------------------------------------------------------------
     * Uart Init
     *
     * The XIo stuff below is to make the new ABQ drivers act like the original
     * SEG drivers from V2PDK 1.0.  Otherwise, the UART won't work on some 
     * revisions of the Insight Boards.
     * 
     *------------------------------------------------------------------------*/

    /* Disable Interrupts */
    XIo_Out8(UART_BASEADDR + XUN_LCR_OFFSET, 0UL);
    XIo_Out8(UART_BASEADDR + XUN_IER_OFFSET, 0UL);

    /* Clear Latches */
    XIo_In8(UART_BASEADDR + XUN_LSR_OFFSET);
    XIo_In8(UART_BASEADDR + XUN_IIR_OFFSET);
    XIo_In8(UART_BASEADDR + XUN_MSR_OFFSET);

    /* Disable FIFOs (16450) */
    XIo_Out8(UART_BASEADDR + XUN_FCR_OFFSET, 0UL);

    /* Normal ABQ level 0 driver inits */
    XUartNs550_SetBaud(UART_BASEADDR, UART_CLOCK, UART_BAUDRATE);
    XUartNs550_mSetLineControlReg(UART_BASEADDR, XUN_LCR_8_DATA_BITS);

    /* Sets DTR, RTS, and OUT2 in the MCR */
    XIo_Out8(UART_BASEADDR + XUN_MCR_OFFSET, 
             XUN_MCR_OUT_2 | XUN_MCR_RTS | XUN_MCR_DTR);
   
    xil_printf("\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\r\n");
    xil_printf("Starting Up...\r\n");
    xil_printf("Console: 16550 initialized.\r\n");

    // clear UART Receive Buffer
    while (XUartNs550_mIsReceiveData(UART_BASEADDR)) 
    { XUartNs550_RecvByte(UART_BASEADDR); }
   
    // set GPIO I/O Mask
    XGpio_mSetDataDirection(GPIO_BASEADDR, 1, 0x00000FFF);
   
    // Turn on 4 LEDs (Active Low)
    XGpio_mSetDataReg(GPIO_BASEADDR, 1, 0x00000000);

   
    xilkernel_main();
   
    // App thread gets specified in MSS and hence started after this ...
}

