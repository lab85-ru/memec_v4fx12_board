//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:33 $
//
//////////////////////////////////////////////////////////////////////////////
// RX_DATA_CAPTURE - Ethernet MAC LogiCORE Receive Data Capture
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: rx_data_capture.v
//
// Description:
//  This module captures the data from the receive interface of the EMAC
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      ML, CJB
// History:
//
//////////////////////////////////////////////////////////////////////////////
`timescale  1 ns / 1 ps

module RX_DATA_CAPTURE (
  // Receive EMAC Interface
  input       [7:0]     RX_DATA,        // Receive data
  input                 RX_DATA_VALID,  // Receive data valid

  // Receive Data FIFO Interface
  output reg  [31:0]    RXF_DATA,       // FIFO Data
  output reg            RXF_DATA_VALID, // FIFO Data Valid
  output reg            RXF_SOF,        // Start of Ethernet Frame
  output      [1:0]     RXF_REM_ENC,    // Binary Encoded Remainder
  output                DATA_EOF,       // End of Ethernet Frame

  // Receive CSUM FIFO Interface
  output      [15:0]    CSUM_DATA,      // Checksum value
  output reg  [1:0]     CSUM_EN,        // Checksum enable

  // Clock and Reset
  input       	        RX_CLK,         // Receive clock
  input                 RESET           // Sync Reset
);

//////////////////////////////////////////////////////////////////////////////
// Signal Declarations
//////////////////////////////////////////////////////////////////////////////
reg                     capture_en_r;
wire                    capture_en;

reg                     rx_data_valid_r;
wire                    rxf_data_valid_ns;

reg    [1:0]            data_byte_counter;
reg    [1:0]            data_byte_counter_r;

reg                     csum_valid_r;
wire                    csum_data_valid;

wire                    done_at_full_word;

//////////////////////////////////////////////////////////////////////////////
// DATA 8:32 Block
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
begin
  RXF_DATA[7:0]   <= RX_DATA[7:0];
  RXF_DATA[15:8]  <= RXF_DATA[7:0];
  RXF_DATA[23:16] <= RXF_DATA[15:8];
  RXF_DATA[31:24] <= RXF_DATA[23:16];
end

//////////////////////////////////////////////////////////////////////////////
// CSUM Data Output
//////////////////////////////////////////////////////////////////////////////
assign CSUM_DATA[7:0]  = RXF_DATA[7:0];
assign CSUM_DATA[15:8] = RXF_DATA[15:8];

//////////////////////////////////////////////////////////////////////////////
// Data byte counter - 2-bit binary counter that increments as each byte
// of the data is stored into a 32-bit register
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
begin
  if (RESET)
    data_byte_counter <= 2'b00;
  else if (capture_en | RX_DATA_VALID)
    data_byte_counter <= data_byte_counter + 1;
end

//////////////////////////////////////////////////////////////////////////////
// Generate RX FIFO signals
// - The RXF_DATA_VALID signal goes high every fourth byte of the frame
//   received.
// - The csum_valid signal used to generate the CSUM_EN signal goes high
//   every second byte of the frame received.
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
begin
  if (RESET)
    begin
      RXF_DATA_VALID  <= 1'b0;
      rx_data_valid_r <= 1'b0;
      csum_valid_r    <= 1'b0;
    end
  else
    begin
      RXF_DATA_VALID  <= rxf_data_valid_ns;
      rx_data_valid_r <= RX_DATA_VALID;
      csum_valid_r    <= data_byte_counter[0];
    end
end

assign rxf_data_valid_ns = data_byte_counter[0] & data_byte_counter[1];

//////////////////////////////////////////////////////////////////////////////
// Generate data capture enable and EOF signals.
// - capture_en enables the data byte counter
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
begin
  if (RESET)
    capture_en_r <= 1'b0;
  else if (~capture_en | (capture_en & rxf_data_valid_ns))
    capture_en_r <= RX_DATA_VALID;
end

assign capture_en = capture_en_r & ~done_at_full_word;
assign done_at_full_word = ~RX_DATA_VALID & rx_data_valid_r & RXF_DATA_VALID;

// DATA end of frame signal
assign DATA_EOF = RXF_DATA_VALID & ~RX_DATA_VALID;

//////////////////////////////////////////////////////////////////////////////
// Generate RXF Start of Frame signal
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
begin
  if (RESET)
    RXF_SOF <= 1'b0;
  else if (~RXF_SOF | RXF_DATA_VALID)
    RXF_SOF <= RX_DATA_VALID & ~rx_data_valid_r;
end

//////////////////////////////////////////////////////////////////////////////
// Generate receive FIFO remainder encoded signal.  This remainder signal
// shows how many bytes are valid in the last word registered from the
// receive data of the EMAC.
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
begin
  if (RESET)
    data_byte_counter_r <= 2'b00;
  else if (RX_DATA_VALID)
    data_byte_counter_r <= data_byte_counter;
end

assign RXF_REM_ENC[1:0] = DATA_EOF ? data_byte_counter_r : 2'b11;

//////////////////////////////////////////////////////////////////////////////
// Generate CSUM enable signal
//////////////////////////////////////////////////////////////////////////////
always @*
begin
  case({csum_data_valid,data_byte_counter_r[0]})
    2'b01:   CSUM_EN = 2'b00;
    2'b10:   CSUM_EN = 2'b10;
    2'b11:   CSUM_EN = 2'b11;
    default: CSUM_EN = 2'b00;
  endcase
end

assign csum_data_valid = csum_valid_r & RXF_REM_ENC[1];

endmodule
