/*
 * Copyright (c) 2001-2003 Swedish Institute of Computer Science.
 * All rights reserved. 
 *
 * Copyright (c) 2001, 2002, 2003 Xilinx, Inc.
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
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR IMPLIED 
 * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF 
 * MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO 
 * EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, 
 * SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
 * PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; 
 * OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, 
 * WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR 
 * OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF 
 * ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 * XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS".
 * BY PROVIDING THIS DESIGN, CODE, OR INFORMATION AS ONE POSSIBLE 
 * IMPLEMENTATION OF THIS FEATURE, APPLICATION OR STANDARD, XILINX 
 * IS MAKING NO REPRESENTATION THAT THIS IMPLEMENTATION IS FREE FROM 
 * ANY CLAIMS OF INFRINGEMENT, AND YOU ARE RESPONSIBLE FOR OBTAINING 
 * ANY RIGHTS YOU MAY REQUIRE FOR YOUR IMPLEMENTATION.  XILINX 
 * EXPRESSLY DISCLAIMS ANY WARRANTY WHATSOEVER WITH RESPECT TO THE 
 * ADEQUACY OF THE IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY 
 * WARRANTIES OR REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE 
 * FROM CLAIMS OF INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY 
 * AND FITNESS FOR A PARTICULAR PURPOSE.
 * 
 * This file is part of the lwIP TCP/IP stack.
 * 
 * Author: Sathya Thammanur <sathyanarayanan.thammanur@xilinx.com>
 * 
 * Based on example ethernetif.c, Adam Dunkels <adam@sics.se>
 *
 */

/*---------------------------------------------------------------------------*/
/* EDK Include Files                                                         */
/*---------------------------------------------------------------------------*/
#include "xemaclite.h"
#include "xparameters.h"
#include "xstatus.h"

/*---------------------------------------------------------------------------*/
/* LWIP Include Files                                                        */
/*---------------------------------------------------------------------------*/
#include "lwip/debug.h"
#include "lwip/opt.h"
#include "lwip/def.h"
#include "lwip/mem.h"
#include "lwip/pbuf.h"
#include "lwip/stats.h"
#include "lwip/sys.h"
#include "lwip/netif.h"
#include "lwip/tcpip.h"
#include "lwip/ip_addr.h"
#include "lwip/ip.h"
#include "netif/etharp.h"
#include "netif/xemacliteif.h"


/*---------------------------------------------------------------------------*/
/* Describe network interface                                                */
/*---------------------------------------------------------------------------*/
#define IFNAME0 'e'
#define IFNAME1 '0'

/*---------------------------------------------------------------------------*/
/* Constant Definitions                                                      */
/*---------------------------------------------------------------------------*/
#define XEL_MAX_FRAME_SIZE_IN_WORDS ((XEL_MAX_FRAME_SIZE/sizeof(Xuint32))+1)

static const struct eth_addr ethbroadcast = {{0xff,0xff,0xff,0xff,0xff,0xff}};
static volatile struct netif * pkt_netif_ptr = NULL;
extern XEmacLiteIf_Config XEmacLiteIf_ConfigTable[];

/* Semaphore to signal packet arrival. This would wake up the
 * xemacliteif_pkt_process_thread
 */
sem_t pkt_fifo;
sem_t tcpip_init_sem;
static volatile int lwip_init_proper_done = 0;
static volatile int pkt_fifo_full = 0;
static Xuint32 RecvBuffer[XEL_MAX_FRAME_SIZE_IN_WORDS];
static Xuint32 TrashBuffer[XEL_MAX_FRAME_SIZE_IN_WORDS];
static Xuint32 FrameLen = XEL_MAX_FRAME_SIZE;   

/*---------------------------------------------------------------------------*/
/* Forward declarations                                                      */
/*---------------------------------------------------------------------------*/
static err_t xemacliteif_output(struct netif *netif, struct pbuf *p,
                            struct ip_addr *ipaddr);
static void xemacliteif_send_handler(void *CallBackRef);
static void xmkglue_init(void);
static int lwip_init_proper (void);

extern void lwip_sys_init(void);

/*---------------------------------------------------------------------------*/
/* low_level_init function                                                   */
/*    - hooks up the data structures and sets the mac options and mac        */
/*---------------------------------------------------------------------------*/
static err_t 
low_level_init(struct netif *netif_ptr)
{
    XEmacLite *InstancePtr = mem_malloc(sizeof(XEmacLite));
    XEmacLiteIf_Config *xemacliteif_ptr = (XEmacLiteIf_Config *) netif_ptr->state;
    Xuint16 DeviceId = xemacliteif_ptr->DevId;
    XStatus Result;
    Xuint32 Options;
    XEmacLite_Config *ConfigPtr;
   
    xemacliteif_ptr->instance_ptr = InstancePtr;
   
    ConfigPtr = XEmacLite_LookupConfig(DeviceId);

    /* Call Initialize Function of EMAC driver */
    Result = XEmacLite_Initialize(InstancePtr, DeviceId);
    if (Result != XST_SUCCESS) return ERR_MEM;
   
    /* Set MAC Address of EMAC */
    XEmacLite_SetMacAddress(InstancePtr, (Xuint8*) netif_ptr->hwaddr);

    /*
     * Set the send, recv callbacks. These callbacks are invoked
     * by the driver during interrupt processing.
     */
    XEmacLite_SetSendHandler(InstancePtr, netif_ptr, (XEmacLite_Handler) xemacliteif_send_handler);
    XEmacLite_SetRecvHandler(InstancePtr, netif_ptr, (XEmacLite_Handler) xemacliteif_input);

   /*
    * Empty any existing receive frames.
    */
   
    XEmacLite_FlushReceive(InstancePtr);

    /*
     * Start the EMACLite controller
     */

    XEmacLite_EnableInterrupts(InstancePtr);
    
    /*
     * Check if there is a tx buffer available, if there isn't it is an error.
     */
    
    if (XEmacLite_TxBufferAvailable(InstancePtr) != XTRUE)
    {
       return ERR_MEM;
    }
    
   return ERR_OK;
}

/*---------------------------------------------------------------------------*/
/* low_level_output()                                                        */
/*                                                                           */
/* Should do the actual transmission of the packet. The packet is            */
/* contained in the pbuf that is passed to the function. This pbuf           */
/* might be chained.                                                         */
/*---------------------------------------------------------------------------*/
static err_t low_level_output(struct netif *netif, struct pbuf *p)
{
    struct pbuf *q;
    u32_t frame_buffer[XEL_MAX_FRAME_SIZE_IN_WORDS];  /* word aligned */
    Xuint8 *frame_ptr;
    int payload_size = 0, i;
    XStatus Result;
    //Xuint32 Options;
    XEmacLiteIf_Config *xemacliteif_ptr = netif->state;

    frame_ptr = (Xuint8 *) frame_buffer;

    for(q = p; q != NULL; q = q->next) {
        /*
         * Send the data from the pbuf to the interface, one pbuf at a
         * time. The size of the data in each pbuf is kept in the ->len
         * variable.
         */
        for(i = 0 ; i < q->len ; i++) {
            *(frame_ptr++) = (Xuint8) *(((u8_t *) q->payload) + i);
            payload_size++;
        }
    }

    Result = XEmacLite_Send(xemacliteif_ptr->instance_ptr,
                            (Xuint8 *) frame_buffer,
                            payload_size);
    
    return ERR_OK;
}

/*---------------------------------------------------------------------------*/
/* low_level_input()                                                         */
/*                                                                           */
/* Allocates a pbuf pool and transfers bytes of                              */
/* incoming packet from the interface into the pbuf.                         */
/*---------------------------------------------------------------------------*/
static struct pbuf * low_level_input(XEmacLiteIf_Config *xemacliteif_ptr)
{
    struct pbuf *p = NULL, *q = NULL;
    u8_t * frame_bytes = (u8_t *)RecvBuffer;
    int i;
   
    /* Allocate a pbuf chain of pbufs from the pool. */
    p = pbuf_alloc(PBUF_RAW, FrameLen, PBUF_POOL);

    if (p != NULL) {
        /* Iterate over the pbuf chain until we have
         * read the entire packet into the pbuf. */
        for(q = p; q != NULL; q = q->next) {
            /* Read enough bytes to fill this pbuf 
             * in the chain.  The available data in 
             * the pbuf is given by the q->len variable. */
            for (i = 0 ; i < q->len ; i++) {
                ((u8_t *)q->payload)[i] = *(frame_bytes++);
            }
        }
      
#ifdef LINK_STATS
        lwip_stats.link.recv++;
#endif /* LINK_STATS */      

    } else {

#ifdef LINK_STATS
        lwip_stats.link.memerr++;
        lwip_stats.link.drop++;
#endif /* LINK_STATS */ 
        ;
    }
    return p;  
}

/*---------------------------------------------------------------------------*/
/* xemacliteif_output():                                                         */
/*                                                                           */
/* This function is called by the TCP/IP stack when an IP packet             */
/* should be sent. It calls the function called low_level_output() to        */
/* do the actuall transmission of the packet.                                */
/*---------------------------------------------------------------------------*/
static err_t xemacliteif_output(struct netif *netif_ptr,
                            struct pbuf *p,
                            struct ip_addr *ipaddr)
{
    XEmacLiteIf_Config *xemacliteif_ptr = xemacliteif_ptr = netif_ptr->state;

    p = etharp_output(netif_ptr, ipaddr, p);

    if (p != NULL) {
        /* send the frame */
        low_level_output(netif_ptr, p);
    }
    return ERR_OK;
}


/*---------------------------------------------------------------------------*/
/* xemacliteif_input():                                                          */
/*                                                                           */
/* This function gets called from Emac Driver whenever a packet is ready.    */
/* The function sets the pkt_netif_ptr and signals the delivery semaphore    */
/*   of a packet arrival which wakes up xemacliteif_pkt_process thread           */
/*---------------------------------------------------------------------------*/
void xemacliteif_input(void *CallBackRef)   
{
    Xuint32 Options;
    XEmacLiteIf_Config *xemacliteif_ptr;
    XEmacLite *EmacLitePtr;
    XStatus Result;
    Xuint32 *recvbuf;
    Xuint32 *framelenp;
    Xuint32 flen = XEL_MAX_FRAME_SIZE;
    struct netif *cpkt_netif_ptr;

    cpkt_netif_ptr = (struct netif*) CallBackRef;
    xemacliteif_ptr = cpkt_netif_ptr->state;
    EmacLitePtr =  (XEmacLite*) xemacliteif_ptr->instance_ptr;
    
    if (pkt_fifo_full) {
      recvbuf = TrashBuffer;
    } else {
      pkt_netif_ptr = cpkt_netif_ptr;
      recvbuf = RecvBuffer;
    }
    
    flen = XEmacLite_Recv(EmacLitePtr, (Xuint8 *)recvbuf);
    if (flen <= 0)
      return;
    
    
    if (!pkt_fifo_full) {
      sem_post (&pkt_fifo);
      pkt_fifo_full = 1;
      FrameLen = flen;
    }
}

/*---------------------------------------------------------------------------*/
/* xemacliteif_setmac():                                                         */
/*                                                                           */
/* Sets the MAC address of the system.                                       */
/* Note:  Should only be called before xemacliteif_init is called.               */
/*          - the stack calls xemacliteif_init after the user calls netif_add    */
/*---------------------------------------------------------------------------*/
void xemacliteif_setmac(u32_t index, u8_t *addr)
{
    XEmacLiteIf_ConfigTable[index].ethaddr.addr[0] = addr[0];
    XEmacLiteIf_ConfigTable[index].ethaddr.addr[1] = addr[1];
    XEmacLiteIf_ConfigTable[index].ethaddr.addr[2] = addr[2];
    XEmacLiteIf_ConfigTable[index].ethaddr.addr[3] = addr[3];
    XEmacLiteIf_ConfigTable[index].ethaddr.addr[4] = addr[4];
    XEmacLiteIf_ConfigTable[index].ethaddr.addr[5] = addr[5];
}

/*---------------------------------------------------------------------------*/
/* xemacliteif_getmac():                                                         */
/*                                                                           */
/* Returns a pointer to the ethaddr variable in  the ConfigTable             */
/* (6 bytes in length)                                                       */
/*---------------------------------------------------------------------------*/
u8_t * xemacliteif_getmac(u32_t index) {
    return &(XEmacLiteIf_ConfigTable[index].ethaddr.addr[0]);
}

/*---------------------------------------------------------------------------*/
/* xemacliteif_init():                                                           */
/*                                                                           */
/* Should be called at the beginning of the program to set up the            */
/* network interface. It calls the function low_level_init() to do the       */
/* actual setup of the hardware.                                             */
/*---------------------------------------------------------------------------*/
err_t xemacliteif_init(struct netif *netif_ptr)
{
    XEmacLiteIf_Config *xemacliteif_ptr;

    xemacliteif_ptr = (XEmacLiteIf_Config *) netif_ptr->state;

    netif_ptr->mtu = 1500;
    netif_ptr->hwaddr_len = 6;
    netif_ptr->hwaddr[0] = xemacliteif_ptr->ethaddr.addr[0];
    netif_ptr->hwaddr[1] = xemacliteif_ptr->ethaddr.addr[1];
    netif_ptr->hwaddr[2] = xemacliteif_ptr->ethaddr.addr[2];
    netif_ptr->hwaddr[3] = xemacliteif_ptr->ethaddr.addr[3];
    netif_ptr->hwaddr[4] = xemacliteif_ptr->ethaddr.addr[4];
    netif_ptr->hwaddr[5] = xemacliteif_ptr->ethaddr.addr[5];
    netif_ptr->name[0] = IFNAME0;
    netif_ptr->name[1] = IFNAME1;
    netif_ptr->output = xemacliteif_output;
    netif_ptr->linkoutput = low_level_output;

    /*
     * Emac Driver Initialization ..
     */
    low_level_init(netif_ptr);

    /* commented the following init as this is taken care in the xmkglue_init function which in turn
     * is called from lwip_init
     */
    etharp_init();
   
    return ERR_OK;
}


/******************************************************************************
 *
 * FUNCTION:
 *
 * xemacliteif_send_handler 
 *
 * DESCRIPTION:
 *
 * Callback function (called from driver) to handle confirmation of transmit
 * events when in direct memory-mapped I/O mode.
 *
 * ARGUMENTS:
 *
 * CallBackRef is the callback reference passed from the driver, which in our
 * case is a pointer the netif instance
 *
 * RETURN VALUE:
 *
 * None.
 *
 ******************************************************************************/
static void xemacliteif_send_handler(void *CallBackRef)
{
    
#ifdef LINK_STATS
    lwip_stats.link.xmit++;
#endif /* LINK_STATS */
    
}

void tcpip_init_done(void * arg)
{
   
   sem_t *sem = arg;
   
   print("tcpip_init_done : Called \r\n");
   sem_post(sem);
}


int lwip_init  ()
{
   lwip_sys_init();	/* XMK specific initialization */
   
   /* Create a new thread for the initialization, out of lwip arch layer.
      This is because, this thread performs LWIP specific timeout calls
   */
    sys_thread_new (lwip_init_proper, 0, 0);
    
    while (!lwip_init_proper_done)
       ;
}

/*
 * Called by the XMK application at startup
 * wraps various init calls
 */
static int
lwip_init_proper (void)
{
    static int inited = 0;

  
    if (inited)
        return 1;
    inited++;
	

    mem_init();	/* heap based memory allocator */
    memp_init();	/* pool based memory allocator */
    pbuf_init();	/* packet buffer allocator */
    netif_init();	/* netif layer */
	
    /* Start the stack.It will spawn a new dedicated thread */
    if (sem_init(&tcpip_init_sem, 0, 0)) {
        print("tcpip_init_sem creation Failed \r\n");
        return 1;
    }
        
    print("Calling tcpip_init \r\n");
    tcpip_init(tcpip_init_done, &tcpip_init_sem);
    print("Waiting tcpip_init \r\n");
    sem_wait(&tcpip_init_sem);
    sem_destroy(&tcpip_init_sem);

    xmkglue_init();		
    lwip_init_proper_done = 1;
        
    while (1);
}


//XEmacLite packet processing thread signalled by xemacliteif_recv_handler 
static void
xemacliteif_pkt_process_thread(void *arg)
{
    XEmacLiteIf_Config * xemacliteif_ptr;
    struct eth_hdr * ethernet_header;
    struct pbuf *p, *q;
    struct netif *cpkt_netif_ptr;
    
    struct ethip_hdr* ethernet_ip_header;
    u32_t framelen = 0;

    print("xemacliteif_pkt_process_thread created \r\n");
   
    for (;;)
    {
        sem_wait (&pkt_fifo);
       
        // process the packet ...
        cpkt_netif_ptr = pkt_netif_ptr;
        pkt_netif_ptr = NULL;
        xemacliteif_ptr = cpkt_netif_ptr->state;
        p = low_level_input(xemacliteif_ptr);
        pkt_fifo_full = 0;                       /* Signal to the ISR that the FIFO is free now */

        if (p != NULL) {
	  ethernet_header = p->payload;
	  ethernet_ip_header = p->payload;
	  
	  q = NULL;
	  switch (htons(ethernet_header->type)) {
	  case ETHTYPE_IP:
	    /* Driver does not return the correct frame size. 
	     * Hence Resize the pbuf based on size of ip packet*/
	    framelen = XEL_HEADER_SIZE ;
	    framelen += IPH_HL(&(ethernet_ip_header->ip))+ IPH_LEN(&(ethernet_ip_header->ip)) ;
	    pbuf_realloc(p, framelen);
	    q = etharp_ip_input(cpkt_netif_ptr, p);
	    pbuf_header(p, -14);
	    cpkt_netif_ptr->input(p, cpkt_netif_ptr);
	    break;
	    case ETHTYPE_ARP:
	      /* Driver does not return the correct frame size. 
	       * Hence Resize the pbuf based on size of ip packet*/
	      pbuf_realloc(p, XEL_MIN_FRAME_SIZE);
	      q = etharp_arp_input(cpkt_netif_ptr, xemacliteif_ptr->ethaddr.addr, p);
	      break;
	  default:
	    pbuf_free(p);
	    break;
	  }
	  
	  if (q != NULL) {
	    low_level_output(cpkt_netif_ptr, q);
	    pbuf_free(q);
	  }
        }
	
    }
}

static void
arp_timer(void *arg)
{
    etharp_tmr();
    sys_timeout(ARP_TMR_INTERVAL, (sys_timeout_handler) arp_timer, NULL);
}


static void
xmkglue_init(void)
{
    if (sem_init(&pkt_fifo, 0, 0))
    {
       print("pkt_fifo sem creation Failed \r\n");
        return;
    }
    sys_thread_new(xemacliteif_pkt_process_thread, (void*)0, XMK_LWIP_ETH_THREAD_PRIORITY);
    sys_timeout(ARP_TMR_INTERVAL, (sys_timeout_handler) arp_timer, NULL);
}
