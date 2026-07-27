//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:34 $
//
//////////////////////////////////////////////////////////////////////////////
// RX_EMAC_PERIPH - Receive EMAC Peripheral
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: rx_emac_periph.v
//
// Description:
//  Receive Ethernet MAC Peripheral.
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

module RX_EMAC_PERIPH #(
  parameter C_DWIDTH          = 32,
  parameter C_REMWIDTH        = (C_DWIDTH/8),
  parameter C_LOG2REMWIDTH    = 2,
  parameter C_USE_SOFT_GEMAC  = 1'b1,
  parameter C_USE_HARD_TEMAC  = 1'b0,
  parameter C_USE_SOFT_TEMAC  = 1'b0,
  parameter C_RX_STAT_WIDTH   = 23
)
(
  // Receive DMA Local Link Interface
  output  [C_DWIDTH-1:0]      DOUT,           // Data Input
  output  [C_REMWIDTH-1:0]    REM,            // Remainder Indicator (byte en)
  output                      SOF_N,          // Start of Frame
  output                      SOP_N,          // Start of Payload
  output                      EOP_N,          // End of Payload
  output                      EOF_N,          // End of Frame
  output                      SRC_RDY_N,      // Source Ready
  input                       DST_RDY_N,      // Destination Ready

  // Receive EMAC Interface
  input   [7:0]               RX_DATA,
  input                       RX_DATA_VALID,
  input                       RX_GOOD_FRAME,
  input                       RX_BAD_FRAME,
  input   [C_RX_STAT_WIDTH-1:0] RX_STATISTICS_VECTOR,
  input                       RX_STATISTICS_VALID,

  // Peripheral DCR Register Interface
  output  [31:0]              STAT_RD_DATA,
  input   [31:0]              STAT_WR_DATA,
  input                       STAT_WE,

  // Clock and Reset
  input                       RX_CLK,
  input                       SYS_CLK,
  input                       RX_RESET,
  input                       SYS_RESET

);

wire  [C_DWIDTH-1:0]            rxf_data;
wire  [C_DWIDTH-1:0]            rxf_data_out;
wire  [C_LOG2REMWIDTH-1:0]      rxf_rem_enc;
wire  [C_LOG2REMWIDTH-1:0]      rxf_rem_enc_out;
wire  [15:0]                    csum;
wire  [35:0]                    rx_status_fifo_dout;

RX_EMAC_IF #(
  .C_DWIDTH         (C_DWIDTH),
  .C_LOG2REMWIDTH   (C_LOG2REMWIDTH),
  .C_USE_SOFT_GEMAC (C_USE_SOFT_GEMAC),
  .C_USE_HARD_TEMAC (C_USE_HARD_TEMAC),
  .C_USE_SOFT_TEMAC (C_USE_SOFT_TEMAC),
  .C_RX_STAT_WIDTH  (C_RX_STAT_WIDTH)
)
rx_emac_if_i (
  // Receive EMAC Interface
  .RX_DATA                (RX_DATA),
  .RX_DATA_VALID          (RX_DATA_VALID),
  .RX_GOOD_FRAME          (RX_GOOD_FRAME),
  .RX_BAD_FRAME           (RX_BAD_FRAME),
  .RX_STATISTICS_VECTOR   (RX_STATISTICS_VECTOR),
  .RX_STATISTICS_VALID    (RX_STATISTICS_VALID),

  // Receive Data FIFO Write Interface
  .RXF_DATA               (rxf_data),
  .RXF_SOF                (rxf_sof),
  .RXF_REM_ENC            (rxf_rem_enc),
  .RXF_EOF                (rxf_eof),
  .RXF_WREN               (rxf_wren),
  .RXF_ALMOST_FULL        (rxf_almost_full),
  .RXF_FULL               (rxf_full),

  // Receive Status FIFO Write Interface
  .CSUM                   (csum),
  .GOOD_FRAME             (good_frame),
  .BAD_FRAME              (bad_frame),
  .FLOW_CONTROL_FRAME     (flow_control_frame),
  .VLAN_FRAME             (vlan_frame),
  .FCS_ERROR              (fcs_error),
  .TRUNCATED              (truncated),
  .STAT_WREN              (stat_wren),
  .STAT_FULL              (status_full),

  // Clock and Reset
  .RX_CLK                 (RX_CLK),
  .RESET                  (RX_RESET)
);

rx_fifo rx_fifo_i (
  .din          ( {rxf_sof, rxf_eof, rxf_rem_enc[1:0], rxf_data[31:0]} ),
  .wr_en        (rxf_wren),
  .wr_clk       (RX_CLK),
  .rd_en        (rxf_rden),
  .rd_ack       (rxf_rdack),
  .rd_clk       (SYS_CLK),
  .ainit        (SYS_RESET),
  .dout         ({rxf_sof_out,rxf_eof_out,rxf_rem_enc_out[1:0],rxf_data_out}),
  .full         (rxf_full),
  .empty        (rxf_empty),
  .almost_full  (rxf_almost_full)
);

rx_status_fifo rx_status_fifo_i (
  .din    ( { 14'b0, truncated, fcs_error, vlan_frame, flow_control_frame,
              bad_frame, good_frame, csum[15:0]} ),
  .wr_en  (stat_wren),
  .wr_clk (RX_CLK),
  .rd_en  (rx_stat_rden),
  .rd_clk (SYS_CLK),
  .ainit  (SYS_RESET),
  .dout   (rx_status_fifo_dout),
  .full   (status_full),
  .empty  (status_empty)
);

RX_DMAC_IF #(
  .C_DWIDTH           (C_DWIDTH),
  .C_LOG2REMWIDTH     (C_LOG2REMWIDTH)
)
rx_dmac_if_i (
  // DMA Controller LocalLink Interface
  .DMA_DATA           (DOUT),             // output
  .REM                (REM),              // output
  .SOF_N              (SOF_N),            // output
  .SOP_N              (SOP_N),            // output
  .EOP_N              (EOP_N),            // output
  .EOF_N              (EOF_N),            // output
  .SRC_RDY_N          (SRC_RDY_N),        // output
  .DST_RDY_N          (DST_RDY_N),        // input

  // Receive Data FIFO Interface
  .RXF_RDEN           (rxf_rden),         // output
  .RXF_DATA           (rxf_data_out),     // input
  .RXF_SOF            (rxf_sof_out),      // input
  .RXF_EOF            (rxf_eof_out),      // input
  .RXF_REM_ENC        (rxf_rem_enc_out),  // input
  .RXF_EMPTY          (rxf_empty),        // input
  .RXF_ACK            (rxf_rdack),        // input

  // Receive Status FIFO Interface
  .STAT_RDEN          (rx_stat_rden),             // output
  .STAT_FIFO_EMPTY    (status_empty),             // input
  .CSUM               (rx_status_fifo_dout[15:0]), // input
  .GOOD_FRAME         (rx_status_fifo_dout[16]),  // input
  .BAD_FRAME          (rx_status_fifo_dout[17]),  // input
  .FLOW_CONTROL_FRAME (rx_status_fifo_dout[18]),  // input
  .VLAN_FRAME         (rx_status_fifo_dout[19]),  // input
  .FCS_ERROR          (rx_status_fifo_dout[20]),  // input
  .TRUNCATED          (rx_status_fifo_dout[21]),  // input

  // Statistics Register Interface
  .STAT_RD_DATA       (STAT_RD_DATA),
  .STAT_WR_DATA       (STAT_WR_DATA),
  .STAT_WE            (STAT_WE),

  // Clock and Reset
  .CLK                (SYS_CLK),
  .RESET              (SYS_RESET)
);

endmodule
