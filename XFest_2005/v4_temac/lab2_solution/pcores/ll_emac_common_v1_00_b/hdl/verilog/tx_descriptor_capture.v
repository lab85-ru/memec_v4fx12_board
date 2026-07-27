//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:35 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_DESCRIPTOR_CAPTURE - Transmit Descriptor Capture Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_descriptor_capture.v
//
// Description:
//  This module implements a set of registers that capture the required
//  information from the transmit descriptor as it is transferred from the
//  DMAC to the TX_DMAC_IF.
//
//  The parameters are described below:
//
//  C_DWIDTH                 : Total Width of the input data interface
//  C_TX_CONTROL_WIDTH       : Width of Transmit Control Register
//  C_CSUM_INS_OFFSET_WIDTH  : Width of Checksum Insert Offset Register
//  C_CSUM_INIT_VALUE        : Width of Checksum Init Value Register
//  C_CSUM_START_OFFSET      : Width of Checksum Start Offset Register
//
//  Parameter Notes: The register that is captured last (temporally) should
//                   be both the largest in width and first in the chain of
//                   capture registers.  Keep this in mind when modifying the
//                   parameters described above.
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      CJB
// History:
//
//   CJB    10/10/2004  Fixed START_CALC generation.  It was sometimes being 
//                      asserted one Word too early.
// 
//////////////////////////////////////////////////////////////////////////////
`timescale 1 ns/1 ps

module TX_DESCRIPTOR_CAPTURE #(
  parameter C_DWIDTH                  = 32,
  parameter C_CSUM_START_MASK_WIDTH   = C_DWIDTH/8,
  parameter C_TX_CONTROL_WIDTH        = 8,
  parameter C_CSUM_INS_OFFSET_WIDTH   = 10,
  parameter C_CSUM_INIT_VALUE_WIDTH   = 16,
  parameter C_CSUM_START_OFFSET_WIDTH = 10
)

(
  output  reg   [C_TX_CONTROL_WIDTH-1:0]        TX_CONTROL,
  output  reg   [C_CSUM_INS_OFFSET_WIDTH-1:0]   CSUM_INSERT_OFFSET,
  output  reg   [C_CSUM_INIT_VALUE_WIDTH-1:0]   CSUM_INIT_VALUE,
  output  reg   [C_CSUM_START_MASK_WIDTH-1:0]   CSUM_START_MASK,
  output  reg                                   START_CALC,

  input   wire  [C_DWIDTH-1:0]                  DIN,
  input   wire                                  HEADER_VLD,
  input   wire                                  PAYLOAD_VLD,
  input   wire                                  CLK,
  input   wire                                  RESET
);

wire [1:0]  capture_en;
wire [7:0]  s;
wire        dec_start_counter;

reg  [C_CSUM_START_OFFSET_WIDTH-1:0] csum_start_offset;
reg         start_calc_r;

//////////////////////////////////////////////////////////////////////////////
// Lower 16-bit Descriptor Capture Registers
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
  begin
    CSUM_INIT_VALUE       <= 0;
    CSUM_INSERT_OFFSET    <= 0;
    TX_CONTROL            <= 0;
  end

  else if (capture_en[0])
  begin
    CSUM_INIT_VALUE       <= DIN[C_CSUM_INIT_VALUE_WIDTH-1:0];
    CSUM_INSERT_OFFSET    <= CSUM_INIT_VALUE[C_CSUM_INS_OFFSET_WIDTH-1:0];
    TX_CONTROL            <= CSUM_INSERT_OFFSET[C_TX_CONTROL_WIDTH-1:0];
  end
end

//////////////////////////////////////////////////////////////////////////////
// Upper 16-bit Descriptor Capture Registers
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
    csum_start_offset <= 0;
  else if (capture_en[1] | dec_start_counter)
  begin
    if (capture_en[1])
      csum_start_offset <= DIN[(C_CSUM_START_OFFSET_WIDTH-1+16):16];
    else if (dec_start_counter)
      csum_start_offset <= csum_start_offset - 4;
  end
end

assign dec_start_counter = TX_CONTROL[0] & PAYLOAD_VLD &
        (csum_start_offset[C_CSUM_START_OFFSET_WIDTH-1:2] != 0);

//////////////////////////////////////////////////////////////////////////////
// Shift Register used for Control
//////////////////////////////////////////////////////////////////////////////
SHIFTER #(
  .C_DWIDTH (8)
)
shifter_i (
  .S      (s),
  .EN     (HEADER_VLD),
  .CLK    (CLK),
  .RESET  (RESET)
);

assign capture_en[1] = s[4] & HEADER_VLD;
assign capture_en[0] = (s[3] | s[4] | s[5]) & HEADER_VLD;

//////////////////////////////////////////////////////////////////////////////
// Generate START_CALC
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET | START_CALC)
    start_calc_r <= 1'b0;
  else if ( (csum_start_offset[C_CSUM_START_OFFSET_WIDTH-1:2] == 2) & 
              dec_start_counter )
    start_calc_r <= 1'b1;
end

always @* START_CALC = start_calc_r & PAYLOAD_VLD;

//////////////////////////////////////////////////////////////////////////////
// Generate CSUM_START_MASK
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
    CSUM_START_MASK <= {C_CSUM_START_MASK_WIDTH{1'b0}};
  else
    case(csum_start_offset[1:0])
      2'b00:    CSUM_START_MASK <= 4'b1111;
      2'b01:    CSUM_START_MASK <= 4'b0001;
      2'b10:    CSUM_START_MASK <= 4'b0011;
      default:  CSUM_START_MASK <= 4'b0111;
    endcase
end

endmodule
