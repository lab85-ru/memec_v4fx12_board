#define TESTAPP_GEN

/* $Id: xemac_intr_sgdma_example.c,v 1.7 2006/06/26 22:38:24 somn Exp $ */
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
*       (c) Copyright 2004-2005 Xilinx Inc.
*       All rights reserved.
*
******************************************************************************/
/*****************************************************************************/
/**
*
* @file xemac_intr_sgdma_example.c
*
* This file can be used as a standalone example of how to use the XEmac driver
* directly or by the TestAppGen utility to include a test for interrupt mode
* with SGDMA.
*
* The example here shows using the driver/device in interrupt mode scatter-gather
* DMA.  Note that the driver interface is the same interface used when the
* device is configured for direct FIFO I/O (no DMA).  The driver uses DMA if
* it's available. The example assumes that an Interrupt Controller is present
* in the System.
*
* Standalone,this example works with a PPC405 processor. Refer the example of
* Interrupt Controller (XIntc) for using the interrupt controller with a
* Microblaze Processor.
*
* @note
*
* None
*
* <pre>
* MODIFICATION HISTORY:
*
* Ver   Who  Date     Changes
* ----- ---- -------- ---------------------------------------------------------
* 1.00a rbm  11/05/05 Initial release
* 1.00a sv   06/09/05 Minor changes to comply to Doxygen and coding guidelines
* 1.01a sn   05/09/06 Modified to be used by TestAppGen to include test for
*                     interrupts.
* </pre>
*
******************************************************************************/

/***************************** Include Files *********************************/

#include "xparameters.h"
#include "xemac.h"
#include "xintc.h"
#ifndef __MICROBLAZE__
#include "xexception_l.h"
#endif
/************************** Constant Definitions *****************************/

/*
 * The following constants map to the XPAR parameters created in the
 * xparameters.h file. They are defined here such that a user can easily
 * change all the needed parameters in one place.
 */

#ifndef TESTAPP_GEN
#define EMAC_DEVICE_ID          XPAR_ETHERNET_MAC_DEVICE_ID
#define INTC_DEVICE_ID          XPAR_OPB_INTC_0_DEVICE_ID
#define EMAC_IRPT_INTR          XPAR_OPB_INTC_0_ETHERNET_MAC_IP2INTC_IRPT_INTR
#endif

#define XEM_MAX_FRAME_SIZE_IN_WORDS ((XEM_MAX_FRAME_SIZE / sizeof(Xuint32)) + 1)

#define DEFAULT_OPTIONS      (XEM_UNICAST_OPTION | XEM_INSERT_PAD_OPTION | \
                              XEM_INSERT_FCS_OPTION | XEM_INSERT_ADDR_OPTION | \
                              XEM_OVWRT_ADDR_OPTION)

/*
 * The size of the Test Frame in Bytes
 */
#define EMAC_TEST_FRAME_SIZE       200
/*
 * Define the number of buffer descriptors available and the size of the
 * memory required for them.  Also define the size of the buffer memory
 * to be used for the network buffers.  This size will allow for twice the
 * number of buffers as there are buffer descriptors.
 */
#define NUM_DESCRIPTORS      16
#define DESCRIPTOR_MEM_SIZE  (sizeof(XBufDescriptor) * NUM_DESCRIPTORS)
#define BUFFER_MEM_SIZE      (XEM_MAX_FRAME_SIZE_IN_WORDS * NUM_DESCRIPTORS * 2)

/**************************** Type Definitions *******************************/


/***************** Macros (Inline Functions) Definitions *********************/


/************************** Function Prototypes ******************************/

static XStatus InitReceiveBuffers(XEmac *InstancePtr);

static XStatus LoopbackFrame(XEmac *InstancePtr, Xuint32 PayloadSize);

static XStatus SendFrame(XEmac *InstancePtr, Xuint32 PayloadSize,
                         Xuint8 *DestAddress);

static void SendHandler(void *CallBackRef, XBufDescriptor *BdPtr,
                        Xuint32 NumBds);

static void RecvHandler(void *CallBackRef, XBufDescriptor *BdPtr,
                        Xuint32 NumBds);

static void ErrorHandler(void *CallBackRef, XStatus Code);

static XStatus EmacSetupIntrSystem(XIntc *IntcInstancePtr,
                                   XEmac *EmacInstancePtr,
                                   Xuint16 EmacDeviceId,
                                   Xuint16 EmacIntrId);

void EmacDisableIntrSystem(XIntc *InstancePtr, Xuint16 IntrId);

XStatus EmacIntrExample(XIntc *InstancePtr,
                        XEmac *EmacInstancePtr,
                        Xuint16 DeviceId,
                        Xuint16 IntrId);

/************************** Variable Definitions *****************************/

/*
 * The loopback test will use the LocalAddress both as source and destination
 * MAC address.
 */
static Xuint8 LocalAddress[XEM_MAC_ADDR_SIZE] =
{
    0x06, 0x05, 0x04, 0x03, 0x02, 0x01
};


/*
 * Define buffer descriptor and buffer memory. We allocate twice as many
 * buffers as there are descriptors. The descriptor memory needs to be
 * 32-bit aligned. The buffer memory needs to be 64-bit aligned if using
 * the PLB 10/100 EMAC, or 32-bit aligned if using the OPB 10/100 EMAC. We
 * chose to use a gnu compiler attribute to get the alignment in this example,
 * but you may need to implement another mechanism based on your needs.
 */
static Xuint32 SendBdMem[DESCRIPTOR_MEM_SIZE / sizeof(Xuint32)];
static Xuint32 RecvBdMem[DESCRIPTOR_MEM_SIZE / sizeof(Xuint32)];

static Xuint32 SendBufferMem[BUFFER_MEM_SIZE] __attribute__ ((aligned (8)));
static Xuint32 RecvBufferMem[BUFFER_MEM_SIZE] __attribute__ ((aligned (8)));

/*
 * Keep track of the memory used for send buffers
 */
static Xuint32 *NextSendBuffer = SendBufferMem;

static XEmac Emac;                  /* Instance of the XEmac driver */
static XIntc InterruptController;   /* Instance of the XIntc driver */

/*
 * Shared variables used to test the callbacks with the send/receive
 */
static int SentPayloadSize;             /* Outstanding frame length */
static XStatus LoopbackError;           /* Asynchronous error occurred */
volatile static Xboolean RecvDone;      /* Received a frame */
volatile static Xboolean SendDone;      /* Sent a frame */

/*****************************************************************************/
/**
*
* Main function to call the example.
*
* @param    None
*
* @return   XST_SUCCESS if successful, XST_FAILURE if unsuccessful
*
* @note     None
*
******************************************************************************/
#ifndef TESTAPP_GEN
int main(void)
{
    XStatus Status;

    /*
     * Run the Emac interrupt(Scatter Gather DMA) example , specify the
     * Device ID that is generated in xparameters.h
     */
    Status = EmacIntrExample(&InterruptController,
                             &Emac,
                             EMAC_DEVICE_ID,
                             EMAC_IRPT_INTR);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    return XST_SUCCESS;

}
#endif

/*****************************************************************************/
/**
*
* The main entry point for showing the XEmac driver in interrupt mode with
* scatter-gather DMA. The example configures the device for internal loopback
* mode, then sends an Ethernet frame and receives the same Ethernet frame.
*
* @param    IntcInstancePtr is the pointer to the instance of the INTC
*           component.
* @param    EmacInstancePtr is the pointer to the instance of the EMAC
*           component.
* @param    EmacDeviceId is the XPAR_<emac_instance>_DEVICE_ID value from
*           xparameters.h for EMAC
* @param    EmacIntrId is XPAR_<INTC_instance>_<EMAC_instance>_IP2INTC_IRPT_INTR 
*           value from xparameters.h   
* @return   XST_SUCCESS if successful, otherwise XST_FAILURE
*
* @note     None.
*
******************************************************************************/
XStatus EmacIntrExample(XIntc *IntcInstancePtr, 
                        XEmac *EmacInstancePtr,
                        Xuint16 EmacDeviceId,
                        Xuint16 EmacIntrId)
{
    XStatus Status;
    Xuint32 Options;

    /*
     * Initialize the XEmac component. The device ID chosen should be
     * configured with scatter gather DMA (see the xemac_g.c file)
     */
    Status = XEmac_Initialize(EmacInstancePtr, EmacDeviceId);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * We check here to be sure the device is configured with DMA
     */
    if (!XEmac_mIsSgDma(EmacInstancePtr))
    {
        /*
         * OOPS! not configured for DMA
         */
        return XST_FAILURE;
    }

    /*
     * Run self-test on the device, which verifies basic sanity of the
     * device and the driver.
     */
    Status = XEmac_SelfTest(EmacInstancePtr);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * First configure the device into loopback mode.  We also configure it
     * for unicast and broadcast addressing.
     */
    Options = (DEFAULT_OPTIONS | XEM_BROADCAST_OPTION | XEM_LOOPBACK_OPTION);
    Status = XEmac_SetOptions(EmacInstancePtr, Options);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * Set the MAC address.
     */
    Status = XEmac_SetMacAddress(EmacInstancePtr, LocalAddress);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * Give the driver the memory it needs for buffer descriptors, then
     * initialize the receive buffer descriptors by attaching buffers to
     * them.
     */
    (void)XEmac_SetSgSendSpace(EmacInstancePtr, SendBdMem, DESCRIPTOR_MEM_SIZE);
    (void)XEmac_SetSgRecvSpace(EmacInstancePtr, RecvBdMem, DESCRIPTOR_MEM_SIZE);

    Status = InitReceiveBuffers(EmacInstancePtr);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * For the upcoming loopback test, set the receive packet threshold to
     * one packet to avoid any delays on receive.
     */
    (void)XEmac_SetPktThreshold(EmacInstancePtr, XEM_RECV, 1);

    /*
     * Connect to the interrupt controller and enable interrupts
     */
    Status = EmacSetupIntrSystem(IntcInstancePtr,
                                 EmacInstancePtr,
                                 EmacDeviceId,
                                 EmacIntrId);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * Set the DMA callbacks and error handler. These callbacks are invoked
     * by the driver during interrupt processing.
     */
    (void)XEmac_SetSgSendHandler(EmacInstancePtr, EmacInstancePtr, SendHandler);
    (void)XEmac_SetSgRecvHandler(EmacInstancePtr, EmacInstancePtr, RecvHandler);
    (void)XEmac_SetErrorHandler(EmacInstancePtr, EmacInstancePtr, ErrorHandler);

    /*
     * Start the device, which enables the transmitter and receiver
     */
    Status = XEmac_Start(EmacInstancePtr);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    /*
     * We clear the driver statistics so we can look at them later
     */
    XEmac_ClearStats(EmacInstancePtr);

    /*
     * Loopback a 200-byte frame (214 with the Ethernet header).
     */
    Status = LoopbackFrame(EmacInstancePtr, EMAC_TEST_FRAME_SIZE);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }

    return XST_SUCCESS;
}
/*****************************************************************************/
/**
* This function initializes the receive buffer memory.  For every buffer
* descriptor, we attach a buffer to it and give the descriptor to the XEmac
* driver. The driver will fill the buffer when an Ethernet frame is received.
*
* @param    InstancePtr contains a pointer to the instance of the EMAC device
*           for which the receive buffers are being initialized.
*
* @return   XST_SUCCESS if successful, otherwise XST_FAILURE
*
* @note     None.
*
******************************************************************************/
static XStatus InitReceiveBuffers(XEmac *InstancePtr)
{
    Xuint8 *FramePtr;
    XStatus Status;
    int Index;
    XBufDescriptor Bd;

    /*
     * Attach buffers to the receive descriptor list by calling the driver's
     * SgRecv function for each buffer/descriptor
     */
    FramePtr = (Xuint8 *)RecvBufferMem;
    for (Index=0; Index < NUM_DESCRIPTORS; Index++)
    {


        /*
         * Initialize the descriptor and set the buffer address to point to
         * the next frame. Buffer length gets max frame size.
         */
        XBufDescriptor_Initialize(&Bd);
        XBufDescriptor_Lock(&Bd);
        XBufDescriptor_SetDestAddress(&Bd, (Xuint32)FramePtr);
        XBufDescriptor_SetLength(&Bd, XEM_MAX_FRAME_SIZE);
        XBufDescriptor_SetId(&Bd, FramePtr);

        /*
         * Now give the descriptor with attached buffer to the driver and
         * let it make it ready for frame reception
         */
        Status = XEmac_SgRecv(InstancePtr, &Bd);
        if (Status != XST_SUCCESS)
        {
            return XST_FAILURE;
        }

        /*
         * Bump the pointer to the next word-aligned frame (1514 + 2)
         */
        FramePtr += XEM_MAX_FRAME_SIZE + 2;
    }

    return XST_SUCCESS;
}

/*****************************************************************************/
/**
*
* This function Loopbacks a frame of given size. This function assumes
* interrupt mode and sends the frame. The RecvHandler handles frame reception.
*
* @param    InstancePtr contains a pointer to the instance of the EMAC device on
*           which a frame will be looped.
* @param    PayloadSize is the size of the frame to create. The size only
*           reflects the payload size, it does not include the Ethernet header
*           size (14 bytes) nor the Ethernet CRC size (4 bytes).
*
* @return   XST_SUCCESS if successful, otherwise XST_FAILURE.
*
* @note     None.
*
******************************************************************************/
static XStatus LoopbackFrame(XEmac *InstancePtr, Xuint32 PayloadSize)
{
    XStatus Status;
    RecvDone = XFALSE;
    SendDone = XFALSE;
    LoopbackError = XST_SUCCESS;

    SentPayloadSize = PayloadSize;

    Status = SendFrame(InstancePtr, PayloadSize, LocalAddress);
    if (Status == XST_SUCCESS)
    {
        /*
         * Wait here until both send and receive have been completed
         */
        while (!SendDone || !RecvDone);

        /*
         * Check for errors found in the callbacks
         */
        if (LoopbackError != XST_SUCCESS)
        {
            return XST_FAILURE;
        }

        return XST_SUCCESS;
    }

    return XST_FAILURE;
}

/*****************************************************************************/
/**
*
* This function sends an Ethernet frame of given size
*
* @param    InstancePtr contains a pointer to the instance of the EMAC device
*           from which a frame will be sent.
* @param    PayloadSize is the size of the frame to create. The size only
*           reflects the payload size, it does not include the Ethernet header
*           size (14 bytes) nor the Ethernet CRC size (4 bytes).
* @param    DestAddress is the destination MAC address of the outgoing frame.
*
* @return   XST_SUCCESS if successful, a driver-specific return code if not
*
* @note     None.
*
******************************************************************************/
static XStatus SendFrame(XEmac *InstancePtr, Xuint32 PayloadSize,
                         Xuint8 *DestAddress)
{
    Xuint8 *FramePtr;
    Xuint8 *BufferPtr;
    Xuint8 *AddrPtr = DestAddress;
    XBufDescriptor Bd;
    int Index;

    /*
     * Get the next buffer available to transmit
     */
    BufferPtr = (Xuint8 *)NextSendBuffer;

    /*
     * Adjust the next send buffer pointer, wrap to the beginning of the
     * send memory if necessary. Be sure the next buffer is word-aligned.
     */
    NextSendBuffer += XEM_MAX_FRAME_SIZE_IN_WORDS;
    if (NextSendBuffer > (SendBufferMem + BUFFER_MEM_SIZE))
    {
        NextSendBuffer = SendBufferMem;
    }

    /*
     * Assemble the frame with a destination address and a bogus source address
     * (the MAC overwrites it by default)
     */
    FramePtr = BufferPtr;

    *FramePtr++ = *AddrPtr++;
    *FramePtr++ = *AddrPtr++;
    *FramePtr++ = *AddrPtr++;
    *FramePtr++ = *AddrPtr++;
    *FramePtr++ = *AddrPtr++;
    *FramePtr++ = *AddrPtr++;

    /*
     * Get past source address (bogus)
     */
    FramePtr += XEM_MAC_ADDR_SIZE;

    /*
     * Set up the type/length field - be sure its in network order
     */
    *((Xuint16 *)FramePtr) = PayloadSize;
    FramePtr++;
    FramePtr++;

    /*
     * Now fill in the data field with known values so we can verify them
     * on receive.
     */
    for (Index = 0; Index < PayloadSize; Index++)
    {
        *FramePtr++ = (Xuint8)Index;
    }

    /*
     * Now set up the buffer descriptor and send the frame. The length reflects
     * the fact that no source address is provided by the software - the EMAC
     * inserts it before transmission.
     */
    XBufDescriptor_Initialize(&Bd);
    XBufDescriptor_SetLength(&Bd, PayloadSize + XEM_HDR_SIZE);
    XBufDescriptor_SetSrcAddress(&Bd, (Xuint32)BufferPtr);
    XBufDescriptor_Lock(&Bd);
    XBufDescriptor_SetLast(&Bd);

    /*
     * Set the tracking id to the requested length. This will be used by the
     * Isr to validate the number of bytes sent. The tracking id can be set
     * to anything, but this is what we use it for in this example.
     */
    XBufDescriptor_SetId(&Bd, PayloadSize + XEM_HDR_SIZE);

    return XEmac_SgSend(InstancePtr, &Bd, XEM_SGDMA_NODELAY);
}

/*****************************************************************************/
/**
*
* This is the callback function (called from driver) to handle frames received
* in scatter-gather DMA mode.  This function is called once per frame received.
*
* Before leaving this function, a new buffer must be attached to each
* descriptor in the list.
*
* @param    CallBackRef is the callback reference passed from the driver, which
*           in our case is a pointer to a DriverInfo structure.
* @param    BdPtr is a pointer to the first buffer descriptor in a list
* @param    NumBds is the number of descriptors in the list.
*
* @return   None.
*
* @note     None.
*
******************************************************************************/
static void RecvHandler(void *CallBackRef, XBufDescriptor *BdPtr,
                        Xuint32 NumBds)
{
    XEmac *InstancePtr;
    XBufDescriptor *NextBd;
    Xuint8 *FramePtr;
    XStatus Status;
    int ActualLen;
    Xint32 indexBd;
    Xint32 indexFrame;

    /*
     * The callback reference is a pointer to the driver structure
     */
    InstancePtr = (XEmac *)CallBackRef;

    /*
     * Loop through each descriptor, retrieve the tracking id as the length
     * that should have been received.
     */
    NextBd = BdPtr;

    for (indexBd=0; indexBd < NumBds; indexBd++)
    {
        /*
         * Get the actual length from the descriptor.
         */
        ActualLen = XBufDescriptor_GetLength(NextBd);

        /*
         * Verify the frame contents
         */
        FramePtr = (Xuint8 *)XBufDescriptor_GetDestAddress(NextBd);
        FramePtr = FramePtr + XEM_HDR_SIZE;    /* get past the header */
        for (indexFrame = 0;
             indexFrame < (ActualLen - XEM_HDR_SIZE - XEM_TRL_SIZE);
             indexFrame++)
        {
            if (*FramePtr++ != (Xuint8)indexFrame)
            {
                LoopbackError = XST_LOOPBACK_ERROR;
                break;
            }
        }

        /*
         * Reset the length, id, then unlock the descriptor for re-use. Note
         * that in this example we have not replaced the buffer attached
         * to the descriptor. Usually, you would want to attach a new buffer
         * to the descriptor and pass the buffer just filled to the upper
         * layer.
         */
        XBufDescriptor_SetLength(NextBd, XEM_MAX_FRAME_SIZE);
        XBufDescriptor_SetId(NextBd, 0);
        XBufDescriptor_Unlock(NextBd);

        /*
         * Give the descriptor back to the driver.
         */
        Status = XEmac_SgRecv(InstancePtr, NextBd);
        if (Status != XST_SUCCESS)
        {
            LoopbackError = Status;
            RecvDone = XTRUE;
            return;
        }

        NextBd = (XBufDescriptor *)XBufDescriptor_GetNextPtr(NextBd);
    }

    RecvDone = XTRUE;
}


/*****************************************************************************/
/**
*
* This function is the Transmit Handler in interrupt context.
*
* @param    CallBackRef is the callback reference passed from the driver, which
*           in our case is a pointer to a DriverInfo structure.
* @param    BdPtr is a pointer to the first buffer descriptor in a list
* @param    NumBds is the number of descriptors in the list.
*
* @return   None
*
* @note     None
*
******************************************************************************/
static void SendHandler(void *CallBackRef, XBufDescriptor *BdPtr,
                        Xuint32 NumBds)
{
    XEmac *InstancePtr;
    XBufDescriptor *NextBd;
    XEmac_Stats Stats;
    int Index;
    int RqstdLen;
    int XmitLen;

    /*
     * The callback reference is a pointer to the driver instance
     */
    InstancePtr = (XEmac *)CallBackRef;

    /*
     * Check stats for transmission errors (overrun or underrun errors are
     * caught by the asynchronous error handler).
     */
    XEmac_GetStats(InstancePtr, &Stats);
    if (Stats.XmitLateCollisionErrors || Stats.XmitExcessDeferral)
    {
        LoopbackError = XST_LOOPBACK_ERROR;
    }

    /*
     * Loop through each descriptor and unlock it.
     */
    NextBd = BdPtr;

    for (Index=0; Index < NumBds; Index++)
    {
        /*
         * Verify the transmitted length was correct
         */
        XmitLen = XBufDescriptor_GetLength(NextBd);
        RqstdLen = XBufDescriptor_GetId(NextBd);
        if (XmitLen != RqstdLen)
        {
            LoopbackError = XST_LOOPBACK_ERROR;
        }

        /*
         * This example doesn't do anything with the buffer attached to
         * the descriptor. The user may need to free it at this point. Once
         * the descriptor is unlocked below, it can be re-used, which means
         * a new buffer will be attached to the descriptor, thereby losing
         * its reference to the old buffer.
         */

        /*
         * Unlock the descriptor for reuse in the transmit ring
         */
        XBufDescriptor_Unlock(NextBd);

        NextBd = (XBufDescriptor *)XBufDescriptor_GetNextPtr(NextBd);
    }

    SendDone = XTRUE;
}

/*****************************************************************************/
/**
* This function handles asynchronous errors in interrupt context.
*
* @param    CallBackRef is the callback reference passed from the driver, which
*           in our case is a pointer to a DriverInfo structure.
* @param    Code is the xstatus.h error code indicating the cause of the error.
*
* @return   None
*
* @note     None
*
******************************************************************************/
static void ErrorHandler(void *CallBackRef, XStatus Code)
{
    XEmac *EmacPtr = (XEmac *)CallBackRef;

    LoopbackError = Code;   /* Set the shared variable */

    /*
     * Most if not all asynchronous errors returned by the XEmac driver are
     * serious.  The usual remedy is to reset the device.  The user will need
     * to re-configure the driver/device after the reset, so if you don't know
     * how it is configured, be sure to retrieve its options and configuration
     * (e.g., using the XEmac_Get... functions) before the reset.
     */
    if ((Code == XST_RESET_ERROR) || (Code == XST_DMA_ERROR))
    {
        /*
         * May want to set a breakpoint here during debugging
         */
        XEmac_Reset(EmacPtr);

        (void)XEmac_SetMacAddress(EmacPtr, LocalAddress);
        (void)XEmac_SetOptions(EmacPtr, DEFAULT_OPTIONS);
        (void)XEmac_SetPktThreshold(EmacPtr, XEM_RECV, 1);

        (void)XEmac_Start(EmacPtr);
    }
}

/*****************************************************************************/
/**
*
* This function setups the interrupt system so interrupts can occur for the
* EMAC.  This function is application-specific since the actual system may or
* may not have an interrupt controller.  The EMAC could be directly connected
* to a processor without an interrupt controller.  The user should modify this
* function to fit the application.
*
* @param    InstancePtr contains a pointer to the instance of the EMAC component
*           which is going to be connected to the interrupt controller.
*
*
* @return   XST_SUCCESS if successful, otherwise XST_FAILURE.
*
* @note     None
*
******************************************************************************/
static XStatus EmacSetupIntrSystem(XIntc *IntcInstancePtr,
                                   XEmac *EmacInstancePtr,
                                   Xuint16 EmacDeviceId,
                                   Xuint16 EmacIntrId)
{

    XStatus Status;
#ifndef TESTAPP_GEN
    /*
     * Initialize the interrupt controller driver so that it's ready to use.
     * Xpecify the device ID that is generated in xparameters.h
     */
    Status = XIntc_Initialize(IntcInstancePtr, INTC_DEVICE_ID);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }
#endif
    /*
     * Connect the device driver handler that will be called when an interrupt
     * for the device occurs, the device driver handler performs the specific
     * interrupt processing for the device
     */
    Status = XIntc_Connect(IntcInstancePtr,
                           EmacIntrId,
                           (XInterruptHandler)XEmac_IntrHandlerDma,
                           EmacInstancePtr);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }
    
#ifndef TESTAPP_GEN
    /*
     * Start the interrupt controller so interrupts are enabled for all
     * devices that cause interrupts. Specify real mode so that the EMAC
     * can cause interrupts through the interrupt controller.
     */
    Status = XIntc_Start(IntcInstancePtr, XIN_REAL_MODE);
    if (Status != XST_SUCCESS)
    {
        return XST_FAILURE;
    }
#endif
    /*
     * Enable the interrupt for the EMAC
     */
    XIntc_Enable(IntcInstancePtr, EmacIntrId);

#ifndef TESTAPP_GEN
    /*
     * Initialize the PPC405 exception table
     */
    XExc_Init();

    /*
     * Register the interrupt controller handler with the exception table
     */
    XExc_RegisterHandler(XEXC_ID_NON_CRITICAL_INT,
                         (XExceptionHandler)XIntc_InterruptHandler,
                         IntcInstancePtr);

    /*
     * Enable non-critical exceptions
     */
    XExc_mEnableExceptions(XEXC_NON_CRITICAL);
#endif

    return XST_SUCCESS;
}

/******************************************************************************/
/**
*
* This function disables the interrupts for the EMAC
*
* @param    InstancePtr is a reference to the Interrupt Controller 
*           driver Instance
*          
* @param    IntrId is XPAR_<INTC_instance>_<EMAC_instance>_IP2INTC_IRPT_INTR 
*           value from xparameters.h      
*
* @return   None
*
* @note     None.
*
******************************************************************************/
void EmacDisableIntrSystem(XIntc *InstancePtr, Xuint16 IntrId)
{
    
XIntc_Disable(InstancePtr, IntrId);
return;
}


