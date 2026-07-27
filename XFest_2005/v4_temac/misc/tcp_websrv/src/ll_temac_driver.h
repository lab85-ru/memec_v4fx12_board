/******************************************************************************
*                           ****************************
*                           ** Copyright Xilinx, Inc. **
*                           ** All rights reserved.   **
*                           ****************************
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
******************************************************************************/

#define LL_SOF_MASK         (0x00000100)
#define LL_EOF_MASK         (0x00000080)
#define LL_SOP_MASK         (0x00000040)
#define LL_EOP_MASK         (0x00000020)
#define LL_RX_SRC_RDY_MASK  (0x00000010)
#define LL_REM_MASK         (0x0000000F)

#define TIMEOUT_ERROR                 -1
#define SRC_RDY_TIMEOUT_ERROR         -2
#define SOF_TIMEOUT_ERROR             -3
#define UNKNOWN_ERROR                 -4


int sendFrame(unsigned char *b, int length, unsigned char *bd);
int recvFrame(unsigned char *b, int *length, unsigned char *bd);
