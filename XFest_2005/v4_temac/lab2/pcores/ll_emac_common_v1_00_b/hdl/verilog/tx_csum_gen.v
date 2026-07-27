//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:35 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_CSUM_GEN - Transmit Checksum Generation
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_csum_gen.v
//
// Description:
//  This module implements a TCP/UDP Checksum generator. Data is passed into
//  this module for checksum generation. The module also has a FIFO
//  interface to store the 16-bit checksum value and the byte offset where
//  the checksum should be inserted.
//
//  The top-level parameters are described below:
//
//  C_DWIDTH                    : Total Width of the data interface
//  C_REMWIDTH                  : Local Link REM width
//  C_LOG2REMWIDTH              : Log2 of REM width
//  C_TX_CONTROL_WIDTH          : Width of Descriptor section
//  C_CSUM_INS_OFFSET_WIDTH     : Width of resulting checksum offset
//  C_CSUM_INIT_VALUE_WIDTH     : Width of initial checksum value
//  C_CSUM_START_OFFSET_WIDTH   : Width of initial checksum offset
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      BF, CJB
// History:
//
//////////////////////////////////////////////////////////////////////////////
`timescale 1 ns/1 ps

module TX_CSUM_GEN #(
  parameter C_DWIDTH                    = 32,
  parameter C_REMWIDTH                  = C_DWIDTH/8,
  parameter C_LOG2REMWIDTH              = 2,
  parameter C_TX_CONTROL_WIDTH          = 8,
  parameter C_CSUM_INS_OFFSET_WIDTH     = 10,
  parameter C_CSUM_INIT_VALUE_WIDTH     = 16,
  parameter C_CSUM_START_OFFSET_WIDTH   = 10
)

(
  // DMA Local Link Interface
  input   [C_DWIDTH-1:0]        DIN,              // Data Input
  input   [C_REMWIDTH-1:0]      REM,              // Remainder (Byte Mask)
  input                         DATA_EOF,         // End of DMA Frame
  input                         PAYLOAD_VLD,
  input   [3:0]                 START_CSUM_MASK,
  input                         START_CALC,
  input                         TCP_UDP_N,

  // Transmit CSUM FIFO Write Interface
  input  [15:0]                 CSUM_INIT_VALUE,// Initial Checksum Value
  output reg [15:0]             CSUM,           // Checksum Value
  output                        CSUM_WREN,      // Checksum FIFO write enable
  input                         CSUM_WRACK,     // Checksum FIFO write ack

  // Clock and Reset
  input                         CLK,            // Clock
  input                         RESET           // Sync Reset
);

//////////////////////////////////////////////////////////////////////////////
// Wire and Reg Declarations
//////////////////////////////////////////////////////////////////////////////
wire [1:0]    CSUM1_EN;
wire [1:0]    CSUM0_EN;
wire          CSUM_SEL;
wire [15:0]   csum_upper;
wire [15:0]   csum_lower;

wire [15:0]   csum_lower_din;
wire          udp_zero;
wire [15:0]   csum_lower_n;
reg           CSUM_FINAL_VLD;

//////////////////////////////////////////////////////////////////////////////
// CSUM16 Modules
//////////////////////////////////////////////////////////////////////////////
CSUM16 csum16_upper_i
(
  .CSUM     (csum_upper),
  .CSUM_VLD (CSUM0_VLD),
  .DIN      (START_CALC ? CSUM_INIT_VALUE : DIN[31:16]),
  .EN       ({(CSUM0_EN[1] | START_CALC),(CSUM0_EN[0] | START_CALC)}),
  .CLK      (CLK),
  .RESET    (csum_clear)
);

CSUM16 csum16_lower_i
(
  .CSUM     (csum_lower),
  .CSUM_VLD (csum_lower_vld),
  .DIN      (csum_lower_din),
  .EN       (CSUM1_EN),
  .CLK      (CLK),
  .RESET    (csum_clear)
);

assign csum_lower_din = (CSUM_SEL) ? csum_upper : DIN[15:0];

assign csum_lower_n = ~csum_lower;

//////////////////////////////////////////////////////////////////////////////
// Define CSUM output
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
     CSUM <= 16'b0;
  else if (udp_zero)    //  if we are using a UDP frame, set all 0 output to 1
     CSUM <= 16'hffff;
  else
     CSUM <= csum_lower_n;
end

assign udp_zero = (csum_lower_n == 16'b0) ?  csum_lower_vld && ~TCP_UDP_N : 1'b0;

//////////////////////////////////////////////////////////////////////////////
// Define CSUM VALID final output
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
     CSUM_FINAL_VLD <= 1'b0;
  else
     CSUM_FINAL_VLD <= csum_lower_vld;
end

//////////////////////////////////////////////////////////////////////////////
// CSUM CONTROL State Machine Instance
//////////////////////////////////////////////////////////////////////////////
TX_CSUM_CONTROL tx_csum_control_i(
  .START_CALC       (START_CALC),       // start checksum calculation
  .PAYLOAD_VLD      (PAYLOAD_VLD),      // Payload valid
  .REM              (REM),              // Remainder (Byte Mask)
  .DATA_EOF         (DATA_EOF),         // End of DMA Frame
  .START_CSUM_MASK  (START_CSUM_MASK),  // First transaction data mask
  .CSUM0_VLD        (CSUM0_VLD),        // Upper 16 bit checksum valid
  .CSUM_FINAL_VLD   (CSUM_FINAL_VLD),   // Final checksum valid
  .CSUM_WRACK       (CSUM_WRACK),       // FIFO write acknowledge
  .RESET            (RESET),            // Sync Reset
  .CLK              (CLK),              // Clock

  .CSUM0_EN         (CSUM0_EN),         // Enable for upper checksum
  .CSUM1_EN         (CSUM1_EN),         // Enable for lower checksum
  .CSUM_SEL         (CSUM_SEL),         // Select input to lower checksum
  .CSUM_WREN        (CSUM_WREN),        // Write Enable for FIFO
  .CSUM_CLEAR       (csum_clear)        // Clears CSUM regs
);

endmodule
