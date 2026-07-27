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
#include "xemac.h"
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

#include "netif/etharp.h"
#include "netif/xemacif.h"


/*---------------------------------------------------------------------------*/
/* Emac Options                                                              */
/*---------------------------------------------------------------------------*/
#define DEFAULT_OPTIONS      (XEM_UNICAST_OPTION | XEM_INSERT_PAD_OPTION | \
                              XEM_INSERT_FCS_OPTION | XEM_BROADCAST_OPTION | \
                              XEM_STRIP_PAD_FCS_OPTION)

/*---------------------------------------------------------------------------*/
/* Describe network interface                                                */
/*---------------------------------------------------------------------------*/
#define IFNAME0 'e'
#define IFNAME1 '0'

/*---------------------------------------------------------------------------*/
/* Constant Definitions                                                      */
/*---------------------------------------------------------------------------*/
#define XEM_MAX_FRAME_SIZE_IN_WORDS ((XEM_MAX_FRAME_SIZE/sizeof(Xuint32))+1)

static const struct eth_addr ethbroadcast = {{0xff,0xff,0xff,0xff,0xff,0xff}};
static volatile struct netif * pkt_netif_ptr = NULL;
extern XEmacIf_Config XEmacIf_ConfigTable[];

/* Semaphore to signal packet arrival. This would wake up the
 * xemacif_pkt_process_thread
 */
sem_t pkt_fifo;
sem_t tcpip_init_sem;
static volatile int lwip_init_proper_done = 0;
static volatile int pkt_fifo_full = 0;
static Xuint32 RecvBuffer[XEM_MAX_FRAME_SIZE_IN_WORDS];
static Xuint32 TrashBuffer[XEM_MAX_FRAME_SIZE_IN_WORDS];
static Xuint32 FrameLen = XEM_MAX_FRAME_SIZE;   

/*---------------------------------------------------------------------------*/
/* Forward declarations                                                      */
/*---------------------------------------------------------------------------*/
static err_t xemacif_output(struct netif *netif, struct pbuf *p,
                            struct ip_addr *ipaddr);
static void xemacif_send_handler(void *CallBackRef);
static void xemacif_error_handler(void *CallBackRef, XStatus Code);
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
    XEmac *InstancePtr = mem_malloc(sizeof(XEmac));
    XEmacIf_Config *xemacif_ptr = (XEmacIf_Config *) netif_ptr->state;
    Xuint16 DeviceId = xemacif_ptr->DevId;
    XStatus Result;
    Xuint32 Options;
    XEmac_Config *ConfigPtr;
   
    xemacif_ptr->instance_ptr = InstancePtr;
   
    /*
     * We change the configuration of the device to indicate no DMA just in
     * case it was built with DMA. In order for this example to work, you
     * either need to do this or, better yet, build the hardware without DMA.
     */
    ConfigPtr = XEmac_LookupConfig(DeviceId);
    ConfigPtr->IpIfDmaConfig = XEM_CFG_NO_DMA;
    
    /* Call Initialize Function of EMAC driver */
    Result = XEmac_Initialize(InstancePtr, DeviceId);
    if (Result != XST_SUCCESS) return ERR_MEM;
   
    /*
     * We can check to be sure the device is confgured without DMA before
     * going on with the example.
     */
    if (XEmac_mIsDma(InstancePtr))
    {
        /* OOPS! it has DMA */
        return ERR_MEM;
    }
   
    /* Stop the EMAC hardware */
    XEmac_Stop(InstancePtr);

    /* Set MAC Address of EMAC */
    Result = XEmac_SetMacAddress(InstancePtr, (Xuint8*) netif_ptr->hwaddr);
    if (Result != XST_SUCCESS) return ERR_MEM;

    /* Set MAC Options */
   
    Options = ( XEM_INSERT_FCS_OPTION | 
                XEM_INSERT_PAD_OPTION | 
                XEM_UNICAST_OPTION | 
                XEM_BROADCAST_OPTION | 
                XEM_STRIP_PAD_FCS_OPTION);

    Result = XEmac_SetOptions(InstancePtr, Options);
    if (Result != XST_SUCCESS) return ERR_MEM;

    /*
     * Set the FIFO callbacks and error handler. These callbacks are invoked
     * by the driver during interrupt processing.
     */
    XEmac_SetFifoSendHandler(InstancePtr, netif_ptr, xemacif_send_handler);
    XEmac_SetFifoRecvHandler(InstancePtr, netif_ptr, (XEmac_FifoHandler) xemacif_input);
    XEmac_SetErrorHandler(InstancePtr, netif_ptr, xemacif_error_handler);

    /* Start the EMAC hardware */
    Result = XEmac_Start(InstancePtr);
    if (Result != XST_SUCCESS) return ERR_MEM;

    /* Clear driver stats */
    XEmac_ClearStats(InstancePtr);
   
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
    u32_t frame_buffer[XEM_MAX_FRAME_SIZE_IN_WORDS];  /* word aligned */
    Xuint8 *frame_ptr;
    int payload_size = 0, i;
    XStatus Result;
    //Xuint32 Options;
    XEmacIf_Config *xemacif_ptr = netif->state;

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

    Result = XEmac_FifoSend(xemacif_ptr->instance_ptr,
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
static struct pbuf * low_level_input(XEmacIf_Config *xemacif_ptr)
{
    struct pbuf *p = NULL, *q = NULL;
    u8_t * frame_bytes = (u8_t *)RecvBuffer;
    int i;
   
#if 0
    xil_printf("\r\n");
    for (i=0 ; i < FrameLen ; i++) {
        xil_printf("%2X", frame_bytes[i]);
        if (! (i%20) && i) xil_printf("\r\n");
        else xil_printf(" ");
    }
    xil_printf ("\r\n");
#endif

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
/* xemacif_output():                                                         */
/*                                                                           */
/* This function is called by the TCP/IP stack when an IP packet             */
/* should be sent. It calls the function called low_level_output() to        */
/* do the actuall transmission of the packet.                                */
/*---------------------------------------------------------------------------*/
static err_t xemacif_output(struct netif *netif_ptr,
                            struct pbuf *p,
                            struct ip_addr *ipaddr)
{
    XEmacIf_Config *xemacif_ptr = xemacif_ptr = netif_ptr->state;

    p = etharp_output(netif_ptr, ipaddr, p);

    if (p != NULL) {
        /* send the frame */
        low_level_output(netif_ptr, p);
    }
    return ERR_OK;
}


/*---------------------------------------------------------------------------*/
/* xemacif_input():                                                          */
/*                                                                           */
/* This function gets called from Emac Driver whenever a packet is ready.    */
/* The function sets the pkt_netif_ptr and signals the delivery semaphore    */
/*   of a packet arrival which wakes up xemacif_pkt_process thread           */
/*---------------------------------------------------------------------------*/
void xemacif_input(void *CallBackRef)   
{
    Xuint32 Options;
    XEmacIf_Config *xemacif_ptr;
    XEmac *EmacPtr;
    XStatus Result;
    Xuint32 *recvbuf;
    Xuint32 *framelenp;
    Xuint32 flen = XEM_MAX_FRAME_SIZE;
    struct netif *cpkt_netif_ptr;

    //    print ("xemacif_input: Recvd pkt.\r\n");

    cpkt_netif_ptr = (struct netif*) CallBackRef;
    xemacif_ptr = cpkt_netif_ptr->state;
    EmacPtr =  (XEmac*) xemacif_ptr->instance_ptr;

    if (pkt_fifo_full) {
        recvbuf = TrashBuffer;
        //print ("xemacif_input: Dropping packet.\r\n");
    } else {
        pkt_netif_ptr = cpkt_netif_ptr;
        recvbuf = RecvBuffer;
    }

    Result = XEmac_FifoRecv(EmacPtr, (Xuint8 *)recvbuf, &flen);
    if (Result != XST_SUCCESS)
    {
       xil_printf ("xemacif_input: FifoRecv failed: 0x%x.\r\n", Result);
        if (!(Result == XST_NO_DATA || Result == XST_BUFFER_TOO_SMALL))
        {
            XEmac_Reset(xemacif_ptr->instance_ptr);
            XEmac_SetMacAddress(xemacif_ptr->instance_ptr, 
                                (Xuint8*) xemacif_ptr->ethaddr.addr);
            Options = ( XEM_INSERT_FCS_OPTION | 
                        XEM_INSERT_PAD_OPTION | 
                        XEM_UNICAST_OPTION | 
                        XEM_BROADCAST_OPTION | 
                        XEM_POLLED_OPTION | 
                        XEM_STRIP_PAD_FCS_OPTION);
            XEmac_SetOptions(xemacif_ptr->instance_ptr, Options);
            XEmac_Start(xemacif_ptr->instance_ptr);
        }
        return;
    }

    if (!pkt_fifo_full) {
        sem_post (&pkt_fifo);
        pkt_fifo_full = 1;
        FrameLen = flen;
    }
}

/*---------------------------------------------------------------------------*/
/* xemacif_setmac():                                                         */
/*                                                                           */
/* Sets the MAC address of the system.                                       */
/* Note:  Should only be called before xemacif_init is called.               */
/*          - the stack calls xemacif_init after the user calls netif_add    */
/*---------------------------------------------------------------------------*/
void xemacif_setmac(u32_t index, u8_t *addr)
{
    XEmacIf_ConfigTable[index].ethaddr.addr[0] = addr[0];
    XEmacIf_ConfigTable[index].ethaddr.addr[1] = addr[1];
    XEmacIf_ConfigTable[index].ethaddr.addr[2] = addr[2];
    XEmacIf_ConfigTable[index].ethaddr.addr[3] = addr[3];
    XEmacIf_ConfigTable[index].ethaddr.addr[4] = addr[4];
    XEmacIf_ConfigTable[index].ethaddr.addr[5] = addr[5];
}

/*---------------------------------------------------------------------------*/
/* xemacif_getmac():                                                         */
/*                                                                           */
/* Returns a pointer to the ethaddr variable in  the ConfigTable             */
/* (6 bytes in length)                                                       */
/*---------------------------------------------------------------------------*/
u8_t * xemacif_getmac(u32_t index) {
    return &(XEmacIf_ConfigTable[index].ethaddr.addr[0]);
}

/*---------------------------------------------------------------------------*/
/* xemacif_init():                                                           */
/*                                                                           */
/* Should be called at the beginning of the program to set up the            */
/* network interface. It calls the function low_level_init() to do the       */
/* actual setup of the hardware.                                             */
/*---------------------------------------------------------------------------*/
err_t xemacif_init(struct netif *netif_ptr)
{
    XEmacIf_Config *xemacif_ptr;

    xemacif_ptr = (XEmacIf_Config *) netif_ptr->state;

    netif_ptr->mtu = 1500;
    netif_ptr->hwaddr_len = 6;
    netif_ptr->hwaddr[0] = xemacif_ptr->ethaddr.addr[0];
    netif_ptr->hwaddr[1] = xemacif_ptr->ethaddr.addr[1];
    netif_ptr->hwaddr[2] = xemacif_ptr->ethaddr.addr[2];
    netif_ptr->hwaddr[3] = xemacif_ptr->ethaddr.addr[3];
    netif_ptr->hwaddr[4] = xemacif_ptr->ethaddr.addr[4];
    netif_ptr->hwaddr[5] = xemacif_ptr->ethaddr.addr[5];
    netif_ptr->name[0] = IFNAME0;
    netif_ptr->name[1] = IFNAME1;
    netif_ptr->output = xemacif_output;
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
 * xemacif_send_handler 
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
static void xemacif_send_handler(void *CallBackRef)
{
    struct netif * netif_ptr = (struct netif *) CallBackRef;
    XEmacIf_Config * xemacif_ptr = (XEmacIf_Config *) netif_ptr->state;
    Xuint32 Options;
    XEmac *EmacPtr = xemacif_ptr->instance_ptr;
    XEmac_Stats Stats;

    /*
     * Check stats for transmission errors (overrun or underrun errors are
     * caught by the asynchronous error handler).
     */
    XEmac_GetStats(EmacPtr, &Stats);
    if (Stats.XmitLateCollisionErrors || Stats.XmitExcessDeferral)
    {   
        //xil_printf("XEmac_FifoSend: \r\n");
        XEmac_Reset(xemacif_ptr->instance_ptr);
        XEmac_SetMacAddress(xemacif_ptr->instance_ptr, 
                            (Xuint8*) xemacif_ptr->ethaddr.addr);
        Options = ( XEM_INSERT_FCS_OPTION | 
                    XEM_INSERT_PAD_OPTION | 
                    XEM_UNICAST_OPTION | 
                    XEM_BROADCAST_OPTION | 
                    XEM_POLLED_OPTION | 
                    XEM_STRIP_PAD_FCS_OPTION);
        XEmac_SetOptions(xemacif_ptr->instance_ptr, Options);
        XEmac_Start(xemacif_ptr->instance_ptr);
        //xil_printf("XEmac_FifoSend: returned Collision/ExcessDeferral Errors\r\n");
        //return ERR_MEM;
    }
    
#if 0
    xil_printf("\r\n\r\n TXFRAME:\r\n");
    for (i=0 ; i < payload_size ; i++) {
        xil_printf("%2X", ((Xuint8 *) frame_buffer)[i]);
        if (! (i%20) && i) xil_printf("\r\n");
        else xil_printf(" ");
    }
    xil_printf ("\r\n\r\n");
#endif
    
#ifdef LINK_STATS
    lwip_stats.link.xmit++;
#endif /* LINK_STATS */
    
}

/******************************************************************************
 *
 * FUNCTION:
 *
 * xemacif_error_handler
 *
 * DESCRIPTION:
 *
 * Callback function (called from driver) to handle asynchronous errors. These
 * errors are usually bad and require a reset of the device.  Here is an
 * example of how to recover (albeit data will be lost during the reset)
 *
 * ARGUMENTS:
 *
 * CallBackRef is the callback reference passed from the driver, which in our
 * case is a pointer the netif instance.
 *
 * RETURN VALUE:
 *
 * None.
 *
 * NOTES:
 *
 * None.
 *
 ******************************************************************************/
static void xemacif_error_handler(void *CallBackRef, XStatus Code)
{
    struct netif * netif_ptr = (struct netif *) CallBackRef;
    XEmacIf_Config * xemacif_ptr = (XEmacIf_Config *) netif_ptr->state;

    //XEmac *EmacPtr = xemacif_ptr->instance_ptr;
    
    /*
     * Most if not all asynchronous errors returned by the XEmac driver are
     * serious.  The usual remedy is to reset the device.  The user will need
     * to re-configure the driver/device after the reset, so if you don't know
     * how it is configured, be sure to retrieve its options and configuration
     * (e.g., using the XEmac_Get... functions) before the reset.
     */
    if (Code == XST_RESET_ERROR)
    {
        xil_printf("XEmac_FifoSend: failed\r\n");
        XEmac_Reset(xemacif_ptr->instance_ptr);
        XEmac_SetMacAddress(xemacif_ptr->instance_ptr, 
                            (Xuint8*) xemacif_ptr->ethaddr.addr);
        XEmac_SetOptions(xemacif_ptr->instance_ptr, DEFAULT_OPTIONS);
        XEmac_Start(xemacif_ptr->instance_ptr);
        xil_printf("XEmac_FifoSend: returned XST_RESET_ERROR\r\n");
    }
}

void tcpip_init_done(void * arg)
{

    sem_t *sem = arg;
   
    print("tcpip_init_done : Called \n\r");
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
        print("tcpip_init_sem creation Failed \n\r");
        return 1;
    }
        
    print("Calling tcpip_init \n\r");
    tcpip_init(tcpip_init_done, &tcpip_init_sem);
    print("Waiting tcpip_init \n\r");
    sem_wait(&tcpip_init_sem);
    sem_destroy(&tcpip_init_sem);

    xmkglue_init();		
    lwip_init_proper_done = 1;
        
    while (1);
}


//XEmac packet processing thread signalled by xemacif_recv_handler 
static void
xemacif_pkt_process_thread(void *arg)
{
    XEmacIf_Config * xemacif_ptr;
    struct eth_hdr * ethernet_header;
    struct pbuf *p, *q;
    struct netif *cpkt_netif_ptr;
    print("xemacif_pkt_process_thread created \n\r");
   
    for (;;)
    {
        sem_wait (&pkt_fifo);
        //print("xemacif_pkt_process .. \n\r");
       
        // process the packet ...
        cpkt_netif_ptr = pkt_netif_ptr;
        pkt_netif_ptr = NULL;
        xemacif_ptr = cpkt_netif_ptr->state;
        p = low_level_input(xemacif_ptr);
        pkt_fifo_full = 0;                       /* Signal to the ISR that the FIFO is free now */

        if (p != NULL) {
            ethernet_header = p->payload;
         
            q = NULL;
            switch (htons(ethernet_header->type)) {
                case ETHTYPE_IP:
                    q = etharp_ip_input(cpkt_netif_ptr, p);
                    pbuf_header(p, -14);
                    cpkt_netif_ptr->input(p, cpkt_netif_ptr);
                    break;
                case ETHTYPE_ARP:
                    q = etharp_arp_input(cpkt_netif_ptr, xemacif_ptr->ethaddr.addr, p);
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
   //print("lwIP : xmkglue_init \n\r");   
    if (sem_init(&pkt_fifo, 0, 0))
    {
       print("pkt_fifo sem creation Failed \n\r");
        return;
    }
    sys_thread_new(xemacif_pkt_process_thread, (void*)0, XMK_LWIP_ETH_THREAD_PRIORITY);
    sys_timeout(ARP_TMR_INTERVAL, (sys_timeout_handler) arp_timer, NULL);
    //print("xmkglue done ..\n\r");   
}
