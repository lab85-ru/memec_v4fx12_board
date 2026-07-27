//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:36 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_EMAC_PERIPH - Transmit EMAC Peripheral Top-Level
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_emac_periph.v
//
// Description:
//  This module is the top-level Transmit Ethernet MAC Peripheral.
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      CJB, BF
// History:
//
//////////////////////////////////////////////////////////////////////////////
`timescale 1 ns/1 ps

module TX_EMAC_PERIPH #(
  parameter C_DWIDTH                  = 32,
  parameter C_REMWIDTH                = C_DWIDTH/8,
  parameter C_LOG2REMWIDTH            =  2,
  parameter C_TX_CONTROL_WIDTH        =  8,
  parameter C_CSUM_INS_OFFSET_WIDTH   = 10,
  parameter C_CSUM_INIT_VALUE_WIDTH   = 16,
  parameter C_CSUM_START_OFFSET_WIDTH = 10,
  parameter C_USE_SOFT_GEMAC          = 1'b1,
  parameter C_USE_HARD_TEMAC          = 1'b0,
  parameter C_USE_SOFT_TEMAC          = 1'b0,
  parameter C_TX_STAT_WIDTH           = 29
)

(
  // Transmit DMA Local Link Interface
  input   [C_DWIDTH-1:0]      DIN,
  input   [C_REMWIDTH-1:0]    REM,
  input                       SRC_RDY_N,
  output                      DST_RDY_N,
  input                       SOF_N,
  input                       SOP_N,
  input                       EOP_N,
  input                       EOF_N,

  // Transmit EMAC Interface
  output  [7:0]               TX_DATA,
  output                      TX_DATA_VALID,
  input                       TX_ACK,

  output  [7:0]               TX_IFG_DELAY,
  output                      TX_UNDERRUN,

  input                       TX_COLLISION,
  input                       TX_RETRANSMIT,

  output                      PAUSE_REQ,
  output  [15:0]              PAUSE_VAL,

  input   [C_TX_STAT_WIDTH-1:0] TX_STATISTICS_VECTOR,
  input                       TX_STATISTICS_VALID,

  // Clock and Reset
  input                       TX_CLK,
  input                       SYS_CLK,
  input                       TX_RESET,
  input                       SYS_RESET
);

//////////////////////////////////////////////////////////////////////////////
// Declare wires and regs
//////////////////////////////////////////////////////////////////////////////
wire [15:0]   csum;
wire [35:0]   tx_csum_fifo_dout;
wire [9:0]    csum_offset;
wire          csum_en;
wire          csum_wren;
wire          csum_wrack;

wire [31:0]   dmac_dout;
wire [35:0]   tx_fifo_dout;
wire          data_sof;
wire          data_eof;
wire [1:0]    rem_enc;
wire          data_wren;
wire          data_rdy;
wire          data_rdy_n;

wire          csum_empty;
wire          data_rdack;
wire          data_rden;
wire          csum_rdack;
wire          csum_rden;

//////////////////////////////////////////////////////////////////////////////
// Instantiate TX_DMAC_IF Module
//////////////////////////////////////////////////////////////////////////////
TX_DMAC_IF #(
  .C_DWIDTH                   (C_DWIDTH),
  .C_REMWIDTH                 (C_REMWIDTH),
  .C_LOG2REMWIDTH             (C_LOG2REMWIDTH),
  .C_TX_CONTROL_WIDTH         (C_TX_CONTROL_WIDTH),
  .C_CSUM_INS_OFFSET_WIDTH    (C_CSUM_INS_OFFSET_WIDTH),
  .C_CSUM_INIT_VALUE_WIDTH    (C_CSUM_INIT_VALUE_WIDTH),
  .C_CSUM_START_OFFSET_WIDTH  (C_CSUM_START_OFFSET_WIDTH)
)
tx_dmac_if_i
(
  // DMA Local Link Interface
  .DIN          (DIN),
  .REM          (REM),
  .SRC_RDY_N    (SRC_RDY_N),
  .DST_RDY_N    (DST_RDY_N),
  .SOF_N        (SOF_N),
  .SOP_N        (SOP_N),
  .EOP_N        (EOP_N),
  .EOF_N        (EOF_N),

  // Transmit Data FIFO Write Interface
  .DOUT         (dmac_dout),
  .REM_ENC      (rem_enc),
  .DATA_SOF     (data_sof),
  .DATA_EOF     (data_eof),
  .DATA_WREN    (data_wren),
  .DATA_RDY     (data_rdy),

  // Transmit CSUM FIFO Write Interface
  .CSUM         (csum),
  .CSUM_OFFSET  (csum_offset),
  .CSUM_EN      (csum_en),
  .CSUM_WREN    (csum_wren),
  .CSUM_WRACK   (csum_wrack),

  // Clock and Reset
  .CLK          (SYS_CLK),
  .RESET        (SYS_RESET)
);

assign data_rdy = ~data_rdy_n;

//////////////////////////////////////////////////////////////////////////////
// Instantiate Checksum FIFO
//////////////////////////////////////////////////////////////////////////////
tx_csum_fifo tx_csum_fifo_i (
	.din      ({9'b000000000, csum_en, csum_offset, csum}),
	.wr_en    (csum_wren),
	.wr_clk   (SYS_CLK),
	.rd_en    (csum_rden),
	.rd_clk   (TX_CLK),
	.ainit    (SYS_RESET),
	.dout     (tx_csum_fifo_dout),
	.full     (),
	.empty    (csum_empty),
	.rd_ack   (csum_rdack),
	.wr_ack   (csum_wrack)
	);

//////////////////////////////////////////////////////////////////////////////
// Instantiate Transmit FIFO
//////////////////////////////////////////////////////////////////////////////
tx_fifo tx_fifo_i (
	.din      ({data_sof, data_eof, rem_enc, dmac_dout}),
	.wr_en    (data_wren),
	.wr_clk   (SYS_CLK),
	.rd_en    (data_rden),
	.rd_clk   (TX_CLK),
	.ainit    (SYS_RESET),
	.dout     (tx_fifo_dout),
	.full     (data_rdy_n),
	.empty    (),
	.rd_ack   (data_rdack),
	.wr_ack   ()
);

//////////////////////////////////////////////////////////////////////////////
// Instantiate Transmit EMAC Interface
//////////////////////////////////////////////////////////////////////////////
TX_EMAC_IF #(
  .C_DWIDTH               (C_DWIDTH),
  .C_REMWIDTH             (C_REMWIDTH),
  .C_USE_SOFT_GEMAC       (C_USE_SOFT_GEMAC),
  .C_USE_HARD_TEMAC       (C_USE_HARD_TEMAC),
  .C_USE_SOFT_TEMAC       (C_USE_SOFT_TEMAC),
  .C_TX_STAT_WIDTH        (C_TX_STAT_WIDTH)
)
tx_emac_if (
  // Transmit Data FIFO Write Interface
  .FIFO_DATA              (tx_fifo_dout),
  .DATA_RDEN              (data_rden),
  .DATA_RDACK             (data_rdack),

  // Transmit CSUM FIFO Write Interface
  .FIFO_CSUM              (tx_csum_fifo_dout),
  .CSUM_RDEN              (csum_rden),
  .CSUM_RDACK             (csum_rdack),
  .CSUM_EMPTY             (csum_empty),

  // Transmit EMAC Interface
  .TX_CLK                 (TX_CLK),
  .TX_DATA                (TX_DATA),
  .TX_DATA_VALID          (TX_DATA_VALID),
  .TX_IFG_DELAY           (TX_IFG_DELAY),
  .TX_ACK                 (TX_ACK),
  .TX_UNDERRUN            (TX_UNDERRUN),
  .TX_COLLISION           (TX_COLLISION),
  .TX_RETRANSMIT          (TX_RETRANSMIT),
  .PAUSE_REQ              (PAUSE_REQ),
  .PAUSE_VAL              (PAUSE_VAL),
  .TX_STATISTICS_VECTOR   (TX_STATISTICS_VECTOR),
  .TX_STATISTICS_VALID    (TX_STATISTICS_VALID),

  // Clock and Reset
  .RESET                  (TX_RESET)
);

endmodule
