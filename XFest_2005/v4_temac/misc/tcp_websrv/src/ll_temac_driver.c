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

#include "xparameters.h"
#include "ll_temac_driver.h"

#define C_IDLE    (1)
#define C_HEADER  (2)
#define C_PAYLOAD (3)
#define C_FOOTER  (4)

unsigned int rem_table[] = {
  0x0000000F,
  0x00000008,
  0x0000000C,
  0x0000000E,
};

volatile unsigned int *ll_tx_data_ptr = 
  (unsigned int *) XPAR_PLB_LL_IF_0_BASEADDR;

volatile unsigned int *ll_tx_ctrl_ptr = 
  (unsigned int *) (XPAR_PLB_LL_IF_0_BASEADDR | 0x00000008);

volatile unsigned int *ll_tx_src_rdy_ptr = 
  (unsigned int *) (XPAR_PLB_LL_IF_0_BASEADDR | 0x00000010);

volatile unsigned int *ll_rx_data_ptr = 
  (unsigned int *) (XPAR_PLB_LL_IF_0_BASEADDR | 0x00000020);

volatile unsigned int *ll_rx_ctrl_ptr = 
  (unsigned int *) (XPAR_PLB_LL_IF_0_BASEADDR | 0x00000028);

volatile unsigned int *ll_rx_dst_rdy_ptr = 
  (unsigned int *) (XPAR_PLB_LL_IF_0_BASEADDR | 0x00000030);

int sendFrame(unsigned char *b, int length, unsigned char *bd)
{
  int i;
  unsigned int controlWord;
  unsigned int *buffer_32bit = (unsigned int *) b;
  unsigned int *bdesc_32bit = (unsigned int *) bd;

  //**************************************************************************
  // Send Buffer Descriptor as LocalLink Header
  //**************************************************************************
  *ll_tx_data_ptr = bdesc_32bit[0];
  *ll_tx_ctrl_ptr = ~(0xffffffff & (LL_SOF_MASK | LL_REM_MASK) );
  *ll_tx_data_ptr = bdesc_32bit[1];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  *ll_tx_data_ptr = bdesc_32bit[2];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  *ll_tx_data_ptr = bdesc_32bit[3];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  *ll_tx_data_ptr = bdesc_32bit[4];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  *ll_tx_data_ptr = bdesc_32bit[5];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  *ll_tx_data_ptr = bdesc_32bit[6];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  *ll_tx_data_ptr = bdesc_32bit[7];
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_REM_MASK);
  
  //**************************************************************************
  // Send Ethernet Frame in LocalLink payload
  //**************************************************************************
  for (i = 0 ; i < length/4 ; i++) {
    // Assume caches are off
    *ll_tx_data_ptr = buffer_32bit[i];

    controlWord = 0;

    // Detect End of Packet
    if (i == (length/4 - 1) )
      if(length%4) controlWord |= LL_REM_MASK;
      else controlWord |= LL_EOP_MASK | LL_REM_MASK;

    // Detect Start of Packet
    if (i == 0) controlWord |= LL_SOP_MASK | LL_REM_MASK;

    if (i>0 && i<(length/4 - 1)) controlWord |= LL_REM_MASK;
    
    *ll_tx_ctrl_ptr = ~(0xffffffff & controlWord);
  }

  // If length is not a multiple of 4, then send last 1, 2, or 3 bytes...
  if (length%4) {
    *ll_tx_data_ptr = buffer_32bit[i];
    controlWord = LL_EOP_MASK | rem_table[length%4];
    *ll_tx_ctrl_ptr = ~(0xffffffff & controlWord);
  }

  //**************************************************************************
  // Send Dummy LocalLink Footer
  //**************************************************************************
  *ll_tx_data_ptr = 0x00000000;
  *ll_tx_ctrl_ptr = ~(0xffffffff & LL_EOF_MASK);
}

int recvFrame(unsigned char *b, int *length, unsigned char *bd)
{
  unsigned cw;
  unsigned dw;
  unsigned src_rdy_counter = 0;
  unsigned sof_counter = 0;
  unsigned state = C_IDLE;
  const unsigned src_rdy_counter_max = 10;
  const unsigned sof_counter_max = 10;

  *length = 0;
  
  while (1)
  {
    // read the control word to see if the source ready bit is active (low)
    while (((cw = *ll_rx_ctrl_ptr) & LL_RX_SRC_RDY_MASK) == LL_RX_SRC_RDY_MASK)
    {
      // only hang around for some amount of time 
      // waiting for data to be present
      //xil_printf("( %08X )", cw);
      if (++src_rdy_counter == src_rdy_counter_max)
      {
        *length = 0;
        return SRC_RDY_TIMEOUT_ERROR;
      }
    }
    
    // reset watchdog counter
    src_rdy_counter = 0;

    // -----------------------------------------------------------------------
    // IDLE STATE
    // -----------------------------------------------------------------------
    if (state == C_IDLE)
    {
      // haven't reached the SOF yet
      // only hang around for so long awaiting an SOF before returning
      if ((cw & LL_SOF_MASK))
      {
        if (++sof_counter == sof_counter_max)
        {
          *length = 0;
          return SOF_TIMEOUT_ERROR;
        }
      }
      else {
        // reset watchdog counter
        sof_counter = 0;
        // ensure we record the start of a frame
        state = C_HEADER;
      }
      
      // ignore the LocalLink Header Words
      dw = *ll_rx_data_ptr;
    }

    // -----------------------------------------------------------------------
    // HEADER STATE
    // -----------------------------------------------------------------------
    else if (state == C_HEADER)
    {
      dw = *ll_rx_data_ptr;
      if ( !(cw & LL_SOP_MASK) )
      {
        state = C_PAYLOAD;
        *((unsigned int *) b) = dw;
        b += 4;
        *length = *length + 4;
      }
    }

    // -----------------------------------------------------------------------
    // PAYLOAD STATE
    // -----------------------------------------------------------------------
    else if (state == C_PAYLOAD)
    {
      *((unsigned int *) b) = *ll_rx_data_ptr;
      b += 4;
      *length = *length + 4;

      if ( !(cw & LL_EOP_MASK) )
        state = C_FOOTER;
    }

    // -----------------------------------------------------------------------
    // FOOTER STATE
    // -----------------------------------------------------------------------
    else if (state == C_FOOTER)
    {
      *((unsigned int *) bd) = *ll_rx_data_ptr;
      bd += 4;

      if ( !(cw & LL_EOF_MASK))
      {
        // we've got the last data word
        cw = ~cw & LL_REM_MASK;

        // update the payload count according to the (masked) rem value
        while (cw)
        {
          if (cw & 0x00000001)
            *length = *length + 1 ;
          cw >>= 1;
        }
      
        // return success
        return 0;
      }
    }
  }
}

