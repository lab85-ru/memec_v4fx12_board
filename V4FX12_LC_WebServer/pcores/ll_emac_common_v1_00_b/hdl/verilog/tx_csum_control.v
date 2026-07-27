//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:35 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_CSUM_CONTROL - Transmit CSUM Control FSM
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_csum_control.v
//
// Description:
//  This module implements the FSM to control checksum generation.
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

module TX_CSUM_CONTROL #(
  parameter C_DWIDTH          = 32,
  parameter C_REMWIDTH        = C_DWIDTH/8
)

(
  input                         START_CALC,       // start checksum calculation
  input                         PAYLOAD_VLD,      // Payload valid
  input   [C_REMWIDTH-1:0]      REM,              // Remainder (Byte Mask)
  input                         DATA_EOF,         // End of DMA Frame
  input   [C_REMWIDTH-1:0]      START_CSUM_MASK,  // First transaction data mask
  input                         CSUM0_VLD,        // Upper 16 bit checksum valid
  input                         CSUM_FINAL_VLD,   // Final checksum valid
  input                         CSUM_WRACK,       // FIFO write acknowledge
  input                         RESET,            // Sync Reset
  input                         CLK,              // Clock

  output reg [1:0]              CSUM0_EN,         // Enable for upper checksum
  output reg [1:0]              CSUM1_EN,         // Enable for lower checksum
  output reg                    CSUM_SEL,         // Sel lower checksum input
  output reg                    CSUM_WREN,        // Write Enable for csum FIFO
  output                        CSUM_CLEAR        // Clear CSUM Accum Regs
);

//////////////////////////////////////////////////////////////////////////////
// Wire and Reg Declarations
//////////////////////////////////////////////////////////////////////////////

reg  [5:0]  state;
reg  [5:0]  next_state;
wire        sel_start_mask;
wire        start_en;

//////////////////////////////////////////////////////////////////////////////
// Parameters for State Machine
//////////////////////////////////////////////////////////////////////////////

parameter C_IDLE            = 6'b000001;
parameter C_CALC            = 6'b000010;
parameter C_WAIT_CSUM0_VLD  = 6'b000100;
parameter C_FINAL_ACC       = 6'b001000;
parameter C_WAIT_FINAL_VLD  = 6'b010000;
parameter C_WRITE_CSUM      = 6'b100000;

//////////////////////////////////////////////////////////////////////////////
// Generate sel_start_mask at start of every Ethernet frame
//////////////////////////////////////////////////////////////////////////////

// TODO: test this block instead of the FDRSE at some point in the future...
//always @(posedge CLK)
//begin
//  if (RESET | sel_start_mask)
//    start_en <= 1'b0;
//  else if (START_CALC)
//    start_en <= 1'b1;
//end

FDRSE start_en_ff(
  .Q(start_en),
  .C(CLK),
	.CE(START_CALC),
	.D(1'b1),
	.R(sel_start_mask | RESET),
  .S(1'b0)
);

assign sel_start_mask = start_en & PAYLOAD_VLD;
assign CSUM_CLEAR = (state == C_IDLE) && !START_CALC;

//////////////////////////////////////////////////////////////////////////////
// CSUM_CONTROL State Machine
//////////////////////////////////////////////////////////////////////////////

always @(posedge CLK)
begin
  if (RESET)
    state <= C_IDLE;
  else
    state <= next_state;
end

always @*
begin
  case (state)
    C_IDLE:
      next_state <= START_CALC ? C_CALC :
                          ( (DATA_EOF & PAYLOAD_VLD) ? C_WRITE_CSUM : C_IDLE);

    C_CALC:
      next_state <= (DATA_EOF & PAYLOAD_VLD) ? C_WAIT_CSUM0_VLD : C_CALC;

    C_WAIT_CSUM0_VLD:
      next_state <= CSUM0_VLD ? C_FINAL_ACC : C_WAIT_CSUM0_VLD;

    C_FINAL_ACC:
      next_state <= C_WAIT_FINAL_VLD;

    C_WAIT_FINAL_VLD:
      next_state <= CSUM_FINAL_VLD ? C_WRITE_CSUM : C_WAIT_FINAL_VLD;

    C_WRITE_CSUM:
      next_state <= C_IDLE;
    default:
      next_state <= C_IDLE;
  endcase
end

always @*
begin
  case (state)
    C_IDLE: begin
      CSUM_SEL    <= 1'b0;
      CSUM0_EN    <= 2'b00;
      CSUM1_EN    <= 2'b00;
      CSUM_WREN   <= 1'b0;
    end

    C_CALC: begin
      CSUM_SEL    <= 1'b0;
      CSUM0_EN[1] <= sel_start_mask ? (START_CSUM_MASK[3] & PAYLOAD_VLD) : (REM[3] & PAYLOAD_VLD);
      CSUM0_EN[0] <= sel_start_mask ? (START_CSUM_MASK[2] & PAYLOAD_VLD) : (REM[2] & PAYLOAD_VLD);
      CSUM1_EN[1] <= sel_start_mask ? (START_CSUM_MASK[1] & PAYLOAD_VLD) : (REM[1] & PAYLOAD_VLD);
      CSUM1_EN[0] <= sel_start_mask ? (START_CSUM_MASK[0] & PAYLOAD_VLD) : (REM[0] & PAYLOAD_VLD);
      CSUM_WREN   <= 1'b0;
    end

    C_WAIT_CSUM0_VLD: begin
      CSUM_SEL    <= 1'b1;
      CSUM0_EN    <= 2'b00;
      CSUM1_EN    <= 2'b00;
      CSUM_WREN   <= 1'b0;
    end

    C_FINAL_ACC: begin
      CSUM_SEL    <= 1'b1;
      CSUM0_EN    <= 2'b00;
      CSUM1_EN    <= 2'b11;
      CSUM_WREN   <= 1'b0;
    end

    C_WAIT_FINAL_VLD: begin
      CSUM_SEL    <= 1'b0;
      CSUM0_EN    <= 2'b00;
      CSUM1_EN    <= 2'b00;
      CSUM_WREN   <= 1'b0;
    end

    C_WRITE_CSUM: begin
      CSUM_SEL    <= 1'b0;
      CSUM0_EN    <= 2'b00;
      CSUM1_EN    <= 2'b00;
      CSUM_WREN   <= 1'b1;
    end

    default: begin
      CSUM_SEL    <= 1'b0;
      CSUM0_EN    <= 2'b00;
      CSUM1_EN    <= 2'b00;
      CSUM_WREN   <= 1'b0;
    end
  endcase
end

endmodule
