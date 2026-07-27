/* $Id: xdmacentral_l.h,v 1.2 2005/09/26 17:08:10 trujillo Exp $ */
/*****************************************************************************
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
*       (c) Copyright 2004 Xilinx Inc.
*       All rights reserved.
*
*****************************************************************************/
/****************************************************************************/
/**
*
* @file xdmacentral_l.h
*
* This header file contains identifiers and low-level driver functions (or
* macros) that can be used to access the Central DMA device.
*
* @note
*
* All provided functions which are register accessors do not provide a lot
* of error detection. This is to minimize the overhead in this low-level
* driver. The caller is expected to understand the impact of a function
* call based upon the current state of the Central DMA.
* <br><br>
* Refer to the device specification and xdmacentral.h for more information
* about this driver.
*
* <pre>
*
* MODIFICATION HISTORY:
*
* Ver   Who  Date     Changes
* ----- ---- -------- -------------------------------------------------------
* 1.00a xd   03/11/04 First release.
*
* </pre>
*
*****************************************************************************/

#ifndef XDMACENTRAL_L_H_ /* Prevent circular inclusions */
#define XDMACENTRAL_L_H_ /* by using protection macros */

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files ********************************/

#include "xbasic_types.h"
#include "xio.h"

/************************** Constant Definitions ****************************/

/**
 * The following constants provide access to each of the registers of the
 * Central DMA device.
 */
#define XDMC_RST_OFFSET     0x00  /**< Reset register */
#define XDMC_MIR_OFFSET     0x00  /**< Module Information register */
#define XDMC_DMACR_OFFSET   0x04  /**< DMA Control register */
#define XDMC_SA_OFFSET      0x08  /**< Source Address register */
#define XDMC_DA_OFFSET      0x0C  /**< Destination Address register */
#define XDMC_LENGTH_OFFSET  0x10  /**< Length register */
#define XDMC_DMASR_OFFSET   0x14  /**< DMA Status register */
#define XDMC_ISR_OFFSET     0x2C  /**< Interrupt Status register */
#define XDMC_IER_OFFSET     0x30  /**< Interrupt Enable register */

/**
 * Central DMA Reset register mask(s)
 */
#define XDMC_RST_MASK 0x0000000AUL   /**< Value used to reset the device */

/**
 * The following constants provide access to the bit fields of the DMA Control
 * register (DMACR). Multiple constants could be "OR"ed together and written
 * to the DMACR. The only exception is that different
 * XDMC_DMACR_DATASIZE_X_MASKs should NOT be used at the same time.
 */
#define XDMC_DMACR_SOURCE_INCR_MASK 0x80000000UL /**<increment source address*/
#define XDMC_DMACR_DEST_INCR_MASK   0x40000000UL /**<increment dest address  */
#define XDMC_DMACR_DATASIZE_4_MASK  0x00000004UL /**<transfer Dsize = 4 bytes*/
#define XDMC_DMACR_DATASIZE_2_MASK  0x00000002UL /**<transfer Dsize = 2 bytes*/
#define XDMC_DMACR_DATASIZE_1_MASK  0x00000001UL /**<transfer Dsize = 1 byte */
#define XDMC_DMACR_DATASIZE_MASK    0x00000007UL /**<transfer data size mask */


/**
 * The following constants provide access to the bit fields of the DMA Status
 * register (DMASR)
 */
#define XDMC_DMASR_BUSY_MASK         0x80000000UL /**< device is busy       */
#define XDMC_DMASR_BUS_ERROR_MASK    0x40000000UL /**< bus error occurred   */
#define XDMC_DMASR_BUS_TIMEOUT_MASK  0x20000000UL /**< bus timeout occurred */


/**
 * The following constants provide access to the bit fields of the Interrupt
 * Status register (ISR) and the Interrupt Enable register (IER), bit masks
 * match for both registers such that they are named IXR
 */
#define XDMC_IXR_DMA_DONE_MASK       0x00000001UL  /**< DMA operation done  */
#define XDMC_IXR_DMA_ERROR_MASK      0x00000002UL  /**< DMA operation error */


/**************************** Type Definitions ******************************/


/***************** Macros (Inline Functions) Definitions ********************/

/****************************************************************************/
/**
*
* Read a register of the Central DMA. This macro provides register access to
* all registers using the register offsets defined above.
*
* @param    BaseAddress contains the base address of the device.
* @param    RegOffset is the offset of the register to read.
*
* @return   The contents of the register.
*
* @note
*
* C-style Signature: Xuint32 XDmaCentral_mReadReg(Xuint32 BaseAddress,
*                                                 Xuint32 RegOffset)
*
******************************************************************************/
#define XDmaCentral_mReadReg(BaseAddress, RegOffset) \
                XIo_In32((BaseAddress) + (RegOffset))


/****************************************************************************/
/**
*
* Write a register of the Central DMA. This macro provides register access to
* all registers using the register offsets defined above.
*
* @param    BaseAddress contains the base address of the device.
* @param    RegOffset is the offset of the register to write.
* @param    Data is the value to write to the register.
*
* @return   None.
*
* @note
*
* C-style Signature: void XDmaCentral_mWriteReg(Xuint32 BaseAddress,
*                                               Xuint32 RegOffset,
*                                               Xuint32 Data)
*
******************************************************************************/
#define XDmaCentral_mWriteReg(BaseAddress, RegOffset, Data) \
                XIo_Out32((BaseAddress) + (RegOffset), (Data))


/************************** Function Prototypes *****************************/

#ifdef __cplusplus
}
#endif

#endif  /* End of protection macro. */
