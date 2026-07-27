//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:33 $
//
//////////////////////////////////////////////////////////////////////////////
// LL_SRC_IF - LocalLink Source Attachment Interface Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: ll_src_if.v
//
// Description:
//  This module is a source attachment to the LocalLink Inteface.
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      NJ, CJB
// History:
//
//////////////////////////////////////////////////////////////////////////////
`timescale 1 ns / 1 ps

module LL_SRC_IF # (
  parameter C_DWIDTH              = 32,
  parameter C_REMWIDTH            = C_DWIDTH/8,
  parameter C_LOG2REMWIDTH        = 2
)
(
  // LocalLink Interface
  output reg  [C_DWIDTH-1:0]        DATA,
  output reg  [C_REMWIDTH-1:0]      REM,
  output reg                        SOF_N,
  output reg                        SOP_N,
  output reg                        EOF_N,
  output reg                        EOP_N,
  output reg                        SRC_RDY_N,
  input  wire                       DST_RDY_N,

  // User Interface
  output reg                        IDLE,
  output reg                        HEADER,
  output reg                        PAYLOAD,
  output reg                        FOOTER,
  output wire                       DATA_ACK,
  input  wire [C_DWIDTH-1:0]        H_DATA,
  input  wire [C_DWIDTH-1:0]        P_DATA,
  input  wire [C_DWIDTH-1:0]        F_DATA,
  input  wire [C_LOG2REMWIDTH-1:0]  REM_ENC,
  input  wire                       HEADER_VALID,
  input  wire                       DATA_VALID,
  input  wire                       FOOTER_VALID,
  input  wire                       SOF_PRE,
  input  wire                       EOH,
  input  wire                       EOP,
  input  wire                       EOF,

  // Clock and Reset
  input  wire                       CLK,
  input  wire                       RESET
);

//////////////////////////////////////////////////////////////////////////////
// SIGNAL DECLARATIONS
//////////////////////////////////////////////////////////////////////////////
reg [C_DWIDTH-1:0]  DATA_MUXED;
reg                 ns_sof_n;
reg                 ns_sop_n;
reg                 cleanup;
reg                 ns_cleanup;
reg                 ns_idle;
reg                 ns_header;
reg                 ns_payload;
reg                 ns_footer;
reg                 sof_pre_r;

//////////////////////////////////////////////////////////////////////////////
// LOCALLINK STATE MACHINE
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
    {IDLE,HEADER,PAYLOAD,FOOTER,cleanup} <= 5'b10000;
  else if (~DST_RDY_N | IDLE)
    {IDLE,HEADER,PAYLOAD,FOOTER,cleanup} <=
                  {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup};
end

always @*
begin
  case ({IDLE,HEADER,PAYLOAD,FOOTER,cleanup})
    5'b10000:
      {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup} =
        (SOF_PRE | ~ns_sof_n) ? 5'b01000 : 5'b10000;
    5'b01000:
      {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup} =
        (HEADER_VALID & EOH) ? 5'b00100 : 5'b01000;
    5'b00100:
      {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup} =
        (DATA_VALID & EOP) ? 5'b00010 : 5'b00100;
    5'b00010:
      {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup} =
        (FOOTER_VALID & EOF) ? 5'b00001 : 5'b00010;
    5'b00001:
      {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup} =
        (EOF) ? 5'b00001 : 5'b10000;
    default:
      {ns_idle,ns_header,ns_payload,ns_footer,ns_cleanup} = 5'b10000;
  endcase
end

//////////////////////////////////////////////////////////////////////////////
// DATA_ACK GENERATION
//////////////////////////////////////////////////////////////////////////////
assign DATA_ACK = ~DST_RDY_N;

//////////////////////////////////////////////////////////////////////////////
// REM DECODING
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if ( sof_pre_r | ((HEADER_VALID | DATA_VALID | FOOTER_VALID) & ~DST_RDY_N) )
  begin
    case (REM_ENC)
      2'b00:    REM <= 4'b0111;
      2'b01:    REM <= 4'b0011;
      2'b10:    REM <= 4'b0001;
      2'b11:    REM <= 4'b0000;
      default:  REM <= 4'b0000;
    endcase
  end
end

//////////////////////////////////////////////////////////////////////////////
// DATA MUX
//////////////////////////////////////////////////////////////////////////////
always @*
begin
  case({ IDLE, HEADER, PAYLOAD, FOOTER })
    4'b0100 : DATA_MUXED  = H_DATA;
    4'b0010 : DATA_MUXED  = P_DATA;
    4'b0001 : DATA_MUXED  = F_DATA;
    default : DATA_MUXED  = H_DATA;
  endcase
end

always @ (posedge CLK)
begin
  if (sof_pre_r | ((HEADER_VALID | DATA_VALID | FOOTER_VALID) & ~DST_RDY_N) )
    DATA <= DATA_MUXED;
end

always @ (posedge CLK) sof_pre_r <= SOF_PRE;

//////////////////////////////////////////////////////////////////////////////
//SRC_RDY_N GENERATION
//////////////////////////////////////////////////////////////////////////////
always @ (posedge CLK)
  if (~DST_RDY_N | IDLE)
    SRC_RDY_N <= ~(HEADER_VALID | DATA_VALID | FOOTER_VALID);

//////////////////////////////////////////////////////////////////////////////
//SOF_N GENERATION
//////////////////////////////////////////////////////////////////////////////
always @ (posedge CLK)
begin
  if (RESET | (~ns_sof_n & ~SRC_RDY_N & ~DST_RDY_N))
    ns_sof_n <= 1'b1;
  else if (SOF_PRE & IDLE)
    ns_sof_n <= 1'b0;
end

always @ (posedge CLK)
begin
  if (RESET | (~SOF_N & ~SRC_RDY_N & ~DST_RDY_N) )
    SOF_N <= 1'b1;
  else
    SOF_N <= ns_sof_n;
end

//////////////////////////////////////////////////////////////////////////////
//SOP_N GENERATION
//////////////////////////////////////////////////////////////////////////////
always @ (posedge CLK)
begin
  if (RESET | (~ns_sop_n & DATA_VALID & ~DST_RDY_N))
    ns_sop_n <= 1'b1;
  else if (EOH & HEADER & HEADER_VALID & ~DST_RDY_N)
    ns_sop_n <= 1'b0;
end

always @ (posedge CLK)
begin
  if (RESET | (~SOP_N & DATA_VALID & ~DST_RDY_N))
    SOP_N <= 1'b1;
  else if (~DST_RDY_N)
    SOP_N <= ns_sop_n;
end

//////////////////////////////////////////////////////////////////////////////
//EOP_N GENERATION
//////////////////////////////////////////////////////////////////////////////
always @ (posedge CLK)
begin
  if (RESET | (~EOP_N & ~SRC_RDY_N & ~DST_RDY_N))
    EOP_N <= 1'b1;
  else if (EOP & PAYLOAD & DATA_VALID & ~DST_RDY_N)
    EOP_N <= 1'b0;
end

//////////////////////////////////////////////////////////////////////////////
//EOF_N GENERATION
//////////////////////////////////////////////////////////////////////////////
always @ (posedge CLK)
begin
  if (RESET | (~EOF_N & ~SRC_RDY_N & ~DST_RDY_N))
    EOF_N <= 1'b1;
  else if (EOF & FOOTER)
    EOF_N <= 1'b0;
end

endmodule
