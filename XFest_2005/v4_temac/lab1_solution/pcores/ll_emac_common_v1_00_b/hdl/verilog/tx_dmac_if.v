//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:35 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_DMAC_IF - Transmit DMA Controller Interface Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_dmac_if.v
//
// Description:
//  Transmit interface between the DMA Controller and the FIFOs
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

module TX_DMAC_IF #(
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
  input   [C_DWIDTH-1:0]        DIN,           // Data Input
  input   [C_REMWIDTH-1:0]      REM,           // Remainder (Byte Mask)
  input                         SRC_RDY_N,     // Source Ready
  output                        DST_RDY_N,     // Destination Ready
  input                         SOF_N,         // Start of DMA Frame
  input                         SOP_N,         // Start of DMA Payload
  input                         EOP_N,         // End of DMA Payload
  input                         EOF_N,         // End of DMA Frame

  // Transmit Data FIFO Write Interface
  output  [C_DWIDTH-1:0]        DOUT,          // Frame DIN_US
  output  [C_LOG2REMWIDTH-1:0]  REM_ENC,       // REM - binary encoded
  output                        DATA_SOF,      // Start of Ethernet Frame
  output                        DATA_EOF,      // End of Ethernet Frame
  output                        DATA_WREN,     // Write Enable
  input                         DATA_RDY,      // Data Ready (!FULL)

  // Transmit CSUM FIFO Write Interface
  output  [15:0]                CSUM,          // Checksum Value
  output  [C_CSUM_INS_OFFSET_WIDTH-1:0]
                                CSUM_OFFSET,   // Checksum insert byte offset
  output                        CSUM_EN,       // Indicates CSUM is used
  output                        CSUM_WREN,     // Checksum FIFO write enable
  input                         CSUM_WRACK,    // Checksum FIFO write ack

  // Clock and Reset
  input                         CLK,           // Clock
  input                         RESET          // Sync Reset
);

//////////////////////////////////////////////////////////////////////////////
// Wire and Reg Declarations
//////////////////////////////////////////////////////////////////////////////
wire                                  header_vld;
wire                                  payload_vld;
wire                                  footer_vld;
wire                                  header_state;
wire                                  payload_state;
wire                                  footer_state;
wire [C_DWIDTH-1:0]                   data;
wire [3:0]                            start_csum_mask;
wire                                  start_calc;
wire [3:0]                            data_rem;
wire                                  data_eof_i;
wire                                  csum_wren_i;

wire [C_TX_CONTROL_WIDTH-1:0]         tx_control;
wire [C_CSUM_INS_OFFSET_WIDTH-1:0]    csum_insert_offset;
wire [C_CSUM_INIT_VALUE_WIDTH-1:0]    csum_init_value;

//////////////////////////////////////////////////////////////////////////////
// LocalLink Destination Interface
//////////////////////////////////////////////////////////////////////////////
LL_DST_IF #(
  .C_DWIDTH         (32),
  .C_LOG2_BYTES     (2),
  .C_REGISTER_DATA  (1'b0)
)
ll_dst_if_i
(
  .HEADER_VLD    (header_vld),
  .PAYLOAD_VLD   (payload_vld),
  .FOOTER_VLD    (footer_vld),

  .HEADER_STATE  (header_state),
  .PAYLOAD_STATE (payload_state),
  .FOOTER_STATE  (footer_state),

  .DOUT          (data),
  .DATA_REM_ENC  (REM_ENC),
  .DATA_REM      (data_rem),
  .DATA_SOF      (DATA_SOF),
  .DATA_EOF      (data_eof_i),
  .DST_RDY_N     (DST_RDY_N),

  .DIN           (DIN),
  .REM           (REM),
  .SOF_N         (SOF_N),
  .SOP_N         (SOP_N),
  .EOP_N         (EOP_N),
  .EOF_N         (EOF_N),
  .SRC_RDY_N     (SRC_RDY_N),
  .DATA_RDY      (DATA_RDY | header_state | footer_state),

  .CLK           (CLK),
  .RESET         (RESET)
);

//////////////////////////////////////////////////////////////////////////////
// Descriptor Capture
//////////////////////////////////////////////////////////////////////////////
TX_DESCRIPTOR_CAPTURE #(
  .C_DWIDTH                  (C_DWIDTH),
  .C_TX_CONTROL_WIDTH        (C_TX_CONTROL_WIDTH),
  .C_CSUM_INS_OFFSET_WIDTH   (C_CSUM_INS_OFFSET_WIDTH),
  .C_CSUM_INIT_VALUE_WIDTH   (C_CSUM_INIT_VALUE_WIDTH),
  .C_CSUM_START_OFFSET_WIDTH (C_CSUM_START_OFFSET_WIDTH)
)
tx_descriptor_capture
(
  .TX_CONTROL         (tx_control),
  .CSUM_INSERT_OFFSET (csum_insert_offset),
  .CSUM_INIT_VALUE    (csum_init_value),
  .CSUM_START_MASK    (start_csum_mask),
  .START_CALC         (start_calc),

  .DIN                (data),
  .HEADER_VLD         (header_vld),
  .PAYLOAD_VLD        (payload_vld),
  .CLK                (CLK),
  .RESET              (RESET)
);

assign CSUM_OFFSET    = csum_insert_offset;

//////////////////////////////////////////////////////////////////////////////
// Checksum Generator
//////////////////////////////////////////////////////////////////////////////
TX_CSUM_GEN #(
  .C_DWIDTH                   (C_DWIDTH),
  .C_REMWIDTH                 (C_DWIDTH/8),
  .C_TX_CONTROL_WIDTH         (C_TX_CONTROL_WIDTH),
  .C_CSUM_INS_OFFSET_WIDTH    (C_CSUM_INS_OFFSET_WIDTH),
  .C_CSUM_INIT_VALUE_WIDTH    (C_CSUM_INIT_VALUE_WIDTH),
  .C_CSUM_START_OFFSET_WIDTH  (C_CSUM_START_OFFSET_WIDTH)
)
tx_csum_gen
(
  .DIN             (data),             // Data Input
  .REM             (data_rem),         // Remainder (Byte Mask)
  .DATA_EOF        (data_eof_i),       // End of DMA Frame
  .PAYLOAD_VLD     (payload_vld),      // Payload valid
  .START_CSUM_MASK (start_csum_mask),  // First transaction data mask
  .START_CALC      (start_calc),       // Start calculating checksum
  .TCP_UDP_N       (tx_control[1]),    // Select TCP or UDP
  .CSUM_INIT_VALUE (csum_init_value),  // Initial value of checksum
  .CSUM            (CSUM),             // Resulting checksum value
  .CSUM_WREN       (csum_wren_i),      // Checksum FIFO write enable
  .CSUM_WRACK      (CSUM_WRACK),       // Checksum FIFO write ack
  .CLK             (CLK),              // Clock
  .RESET           (RESET)             // Sync Reset
);


//////////////////////////////////////////////////////////////////////////////
// Generate Outputs
//////////////////////////////////////////////////////////////////////////////

assign DOUT      = data;                // Pass data to output
assign DATA_EOF  = data_eof_i;          // End of Ethernet Frame
assign DATA_WREN = payload_vld;         // Data Write Enable

// Transmit CSUM FIFO Write Interface
assign CSUM_EN   = tx_control[0];       // Indicates CSUM is used
assign CSUM_WREN = csum_wren_i;         // Checksum FIFO write enable

endmodule
