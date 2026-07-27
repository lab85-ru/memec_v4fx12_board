//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:33 $
//
//////////////////////////////////////////////////////////////////////////////
// LL_DST_IF - LocalLink Destination Interface Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: ll_dst_if.v
//
// Description:
//  This module is a destination attachment to the LocalLink Inteface.
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      CJB
// History:
//
//////////////////////////////////////////////////////////////////////////////
`timescale 1 ns/1 ps

module LL_DST_IF #(
  parameter C_DWIDTH              = 32,
  parameter C_LOG2_BYTES          = 2,
  parameter C_REGISTER_DATA       = 1'b0
)

(
  output  reg                       HEADER_VLD,     // LocalLink Header Valid
  output  reg                       PAYLOAD_VLD,    // LocalLink Payload Valid
  output  reg                       FOOTER_VLD,     // LocalLink Footer Valid

  output  reg                       HEADER_STATE,   // LocalLink Header State
  output  reg                       PAYLOAD_STATE,  // LocalLink Payload State
  output  reg                       FOOTER_STATE,   // LocalLink Footer State

  output  reg   [C_DWIDTH-1:0]      DOUT,           // Output Data
  output  reg   [C_LOG2_BYTES-1:0]  DATA_REM_ENC,   // REM Encoded
  output  reg   [C_DWIDTH/8-1:0]    DATA_REM,       // REM Mask
  output  reg                       DATA_SOF,       // input SOP sync'd to DOUT
  output  reg                       DATA_EOF,       // input EOP sync'd to DOUT
  output  wire                      DST_RDY_N,      // Destination Ack

  input   wire  [C_DWIDTH-1:0]      DIN,            // Data Input
  input   wire  [C_DWIDTH/8-1:0]    REM,            // Remainder Mask
  input   wire                      SOF_N,          // Start of Frame
  input   wire                      SOP_N,          // Start of Payload
  input   wire                      EOP_N,          // End of Payload
  input   wire                      EOF_N,          // End of Frame
  input   wire                      SRC_RDY_N,      // Source Ready
  input   wire                      DATA_RDY,       // Data Sink Acks data

  input   wire                      CLK,            // Clock
  input   wire                      RESET           // Sync Reset
);

parameter TDLY = 0;

reg header_envelope;
reg payload_envelope;
reg footer_envelope;

//////////////////////////////////////////////////////////////////////////////
// Header, Payload, Footer Envelope Registers
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET | (~SOP_N & ~SRC_RDY_N & DATA_RDY))
    header_envelope <= #TDLY 1'b0;
  else if (~SOF_N & ~SRC_RDY_N & DATA_RDY)
    header_envelope <= #TDLY 1'b1;
end

always @(posedge CLK)
begin
  if (RESET | (~EOP_N & ~SRC_RDY_N & DATA_RDY))
    payload_envelope <= #TDLY 1'b0;
  else if (~SOP_N & ~SRC_RDY_N & DATA_RDY)
    payload_envelope <= #TDLY 1'b1;
end

always @(posedge CLK)
begin
  if (RESET | (~EOF_N & ~SRC_RDY_N & DATA_RDY))
    footer_envelope <= #TDLY 1'b0;
  else if (~EOP_N & ~SRC_RDY_N & DATA_RDY)
    footer_envelope <= #TDLY 1'b1;
end

//////////////////////////////////////////////////////////////////////////////
// Generate Outputs
//////////////////////////////////////////////////////////////////////////////
generate
  // Not registering the data - use combinational logic and envelope signals
  if (!C_REGISTER_DATA)
  begin : no_regs_i
    always @*
    begin
      HEADER_VLD    = ((header_envelope | ~SOF_N) & SOP_N) & ~SRC_RDY_N;
      PAYLOAD_VLD   = (payload_envelope | ~SOP_N) & DATA_RDY & ~SRC_RDY_N;
      FOOTER_VLD    = footer_envelope   & ~SRC_RDY_N;

      HEADER_STATE  = (header_envelope  | ~SOF_N) & SOP_N;
      PAYLOAD_STATE = payload_envelope  | ~SOP_N;
      FOOTER_STATE  = footer_envelope;
    end

    always @*
    begin
      DOUT = DIN;
      DATA_REM = ~REM;
      DATA_SOF = ~SOP_N & ~SRC_RDY_N;
     DATA_EOF = ~EOP_N & ~SRC_RDY_N;
    end

    always @*
    begin
      // TODO: This is NOT parameterized - fixed to rem width of 4
      case(REM)
        4'b0111:  DATA_REM_ENC = 2'b00;
        4'b0011:  DATA_REM_ENC = 2'b01;
        4'b0001:  DATA_REM_ENC = 2'b10;
        default:  DATA_REM_ENC = 2'b11;
      endcase
    end

  end

  // Register the data - use envelope signals gated with the SRC_RDY_N
  // TODO: This code is untested!!  Only the the non-reg version above has
  //   has been tested.
  else
  begin : use_regs_i
    always @*
    begin
      HEADER_VLD    = header_envelope   & ~SRC_RDY_N;
      PAYLOAD_VLD   = payload_envelope  & ~SRC_RDY_N;
      FOOTER_VLD    = footer_envelope   & ~SRC_RDY_N;

      HEADER_STATE  = header_envelope;
      PAYLOAD_STATE = payload_envelope;
      FOOTER_STATE  = footer_envelope;
    end

    always @(posedge CLK)
    begin
      if (RESET)
        DOUT <= #TDLY {C_DWIDTH{1'b0}};
      else if (~SRC_RDY_N & ~DATA_RDY)
        DOUT <= #TDLY DIN;
    end
  end
endgenerate

assign DST_RDY_N = ~DATA_RDY;

endmodule
