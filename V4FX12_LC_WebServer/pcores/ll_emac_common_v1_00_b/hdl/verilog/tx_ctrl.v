//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:35 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_CTRL - Transmit Control Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_ctrl.v
//
// Description:
//  This module controls the data streamed from both the TX Data FIFO and
//  TX CSUM FIFO that goes to the EMAC core.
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

module TX_CTRL #(
  parameter C_USE_SOFT_GEMAC      = 1'b1,
  parameter C_USE_HARD_TEMAC      = 1'b0,
  parameter C_USE_SOFT_TEMAC      = 1'b0,
  parameter C_TX_STAT_WIDTH       = 29
)
(
  // Transmit Data FIFO Read Interface
  output                      TX_FIFO_RDEN,   // Data Read Enable
  input                       TX_FIFO_RDACK,  // Data Read Ack

  // Transmit CSUM FIFO Read Interface
  output                      CSUM_RDEN,      // Checksum FIFO write enable
  input                       CSUM_RDACK,     // Checksum FIFO write ack
  input                       CSUM_EMPTY,     // Checksum FIFO empty
  input   [9:0]               CSUM_OFFSET,    // Checksum Insert Byte Offset
  input                       CSUM_EN,        // Checksum Enabled
  input                       EOF,            // End of Frame Signal
  input   [1:0]               REM_ENC,        // Remainder (binary encoded)

  // Mux Select Signals
  output                      DATA_BYTE_EN,   // Enable for Data Byte Mux FF
  output  [1:0]               DATA_BYTE_SEL,  // Data Byte Select
  output                      DATA_SEL,       // Data/CSUM Select

  // Transmit EMAC Interface
  output  reg                 TX_DATA_VALID,  // Transmit Data Valid
  output                      TX_UNDERRUN,    // Corrupt the frame
  input                       TX_ACK,         // Ack for acceptance of data

  input                       TX_RETRANSMIT,  // Ask for retransmission
  input                       TX_COLLISION,   // Collision occurred in medium

  output  [7:0]               TX_IFG_DELAY,   // Cntrl signal for IFG

  output                      PAUSE_REQ,      // Sends a pause frame
  output  [15:0]              PAUSE_VAL,      // Pause value
  input   [C_TX_STAT_WIDTH-1:0] TX_STATISTICS_VECTOR, // Stats for last frame
  input                       TX_STATISTICS_VALID,  // Stats is valid

  // Clock and Reset
  input                       TX_CLK,         // Transmit clock
  input                       RESET           // Sync Reset
);

// State Machine Parameters
parameter IDLE            = 6'b000001;
parameter READ_FIRST_WORD = 6'b000010;
parameter START_TRANSMIT  = 6'b000100;
parameter WAIT_FOR_TX_ACK = 6'b001000;
parameter STREAM          = 6'b010000;
parameter CLEANUP         = 6'b100000;

reg [5:0] state;
reg [5:0] nxt_state;
reg [1:0] data_byte_counter;
reg [9:0] offset_counter;
reg       offset_z_q;
reg       offset_z;
wire      tx_data_valid_i;
wire      dec_offset_counter;
wire      data_byte_counter_en;
wire      txf_read_strobe;

//////////////////////////////////////////////////////////////////////////////
// State Machine
//////////////////////////////////////////////////////////////////////////////
always @*
begin
  case (state)
    IDLE: begin
      nxt_state = (CSUM_EMPTY) ? IDLE : READ_FIRST_WORD;
    end

    READ_FIRST_WORD: begin
      nxt_state = (TX_FIFO_RDACK) ? START_TRANSMIT : READ_FIRST_WORD;
    end

    START_TRANSMIT: begin
      nxt_state = WAIT_FOR_TX_ACK;
    end

    WAIT_FOR_TX_ACK: begin
      nxt_state = (TX_ACK) ? STREAM : WAIT_FOR_TX_ACK;
    end

    STREAM: begin
      nxt_state = (EOF && REM_ENC==data_byte_counter) ? CLEANUP : STREAM;
    end

    CLEANUP: begin
      nxt_state = IDLE;
    end

    default: begin
      nxt_state = IDLE;
    end
  endcase
end

always @(posedge TX_CLK)
begin
  if (RESET)
    state <= IDLE;
  else
    state <= nxt_state;
end

//////////////////////////////////////////////////////////////////////////////
// DATA_BYTE_SEL Counter
//////////////////////////////////////////////////////////////////////////////
always @(posedge TX_CLK)
begin
  if (RESET | state==CLEANUP)
    data_byte_counter <= 2'b0;
  else if (data_byte_counter_en)
    data_byte_counter <= data_byte_counter + 1;
end

assign data_byte_counter_en =
        ( (state==START_TRANSMIT) || ((state==WAIT_FOR_TX_ACK) & TX_ACK) ||
          (state==STREAM) );

assign txf_read_strobe = data_byte_counter == 2'b11;

assign DATA_BYTE_EN =
        (state==READ_FIRST_WORD) | ((state==WAIT_FOR_TX_ACK) & TX_ACK) |
        (state==STREAM);

//////////////////////////////////////////////////////////////////////////////
// CSUM FIFO Read Enable
//////////////////////////////////////////////////////////////////////////////
assign CSUM_RDEN = (state == IDLE) & ~CSUM_EMPTY & ~CSUM_RDACK;

//////////////////////////////////////////////////////////////////////////////
// TX FIFO Read Enable
//////////////////////////////////////////////////////////////////////////////
assign TX_FIFO_RDEN = (state == READ_FIRST_WORD & ~TX_FIFO_RDACK) |
                      ((state == STREAM) & ~EOF & txf_read_strobe);

//////////////////////////////////////////////////////////////////////////////
// Data Byte Select [00->01->10->11...]
//////////////////////////////////////////////////////////////////////////////
assign DATA_BYTE_SEL = data_byte_counter;

//////////////////////////////////////////////////////////////////////////////
// Data Select - 1 selects data, 0 selects csum
// count down offset, and hold DATA_SEL low for 2 cycles
//////////////////////////////////////////////////////////////////////////////
always @(posedge TX_CLK)
begin
  if (RESET)
    offset_counter <= 10'b0;
  else if (CSUM_RDACK)
    offset_counter <= CSUM_OFFSET;
  else if (dec_offset_counter)
    offset_counter <= offset_counter - 1;
end

assign dec_offset_counter = (offset_counter != 0) &&
          ((state==START_TRANSMIT) || (state==WAIT_FOR_TX_ACK & TX_ACK) ||
          (state==STREAM) );

// Need to hold DATA_SEL for 2 cycles because the checksum
// is a 16-bit value
always @(posedge TX_CLK)
begin
  if (RESET) begin
    offset_z    <= 1'b0;
    offset_z_q  <= 1'b0;
  end
  else begin
    offset_z    <= (offset_counter == 1);
    offset_z_q  <= offset_z;
  end
end

assign DATA_SEL = ~(CSUM_EN & (offset_z | offset_z_q));

always @(posedge TX_CLK)
begin
  if (RESET)
    TX_DATA_VALID <= 1'b0;
  else
    TX_DATA_VALID <= tx_data_valid_i;
end

assign tx_data_valid_i =  (state == START_TRANSMIT) ||
                          (state == WAIT_FOR_TX_ACK) ||
                          (state == STREAM);

//////////////////////////////////////////////////////////////////////////////
// Never underrun a frame - we wait until entire frame is in FIFO
//////////////////////////////////////////////////////////////////////////////
assign TX_UNDERRUN = 1'b0;

//////////////////////////////////////////////////////////////////////////////
// Assign default 12 cycle IFG
//////////////////////////////////////////////////////////////////////////////
assign TX_IFG_DELAY = 8'h0c;

//////////////////////////////////////////////////////////////////////////////
// Flow Control - TODO: Add feedback from Rx Side, plus DCR register so this
//                      can be set/initiated in software (on DCR write, a
//                      pause frame would be requested (PAUSE_REQ)
//////////////////////////////////////////////////////////////////////////////
assign PAUSE_REQ = 1'b0;
assign PAUSE_VAL = 16'h0000;

endmodule
