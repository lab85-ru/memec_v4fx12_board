//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:36 $
//
//////////////////////////////////////////////////////////////////////////////
// TX_EMAC_IF - Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_emac_if.v
//
// Description:
//  This module interfaces between the FIFOs and the Ethernet MAC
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

module TX_EMAC_IF #(
  parameter C_DWIDTH              = 32,
  parameter C_REMWIDTH            = C_DWIDTH/8,
  parameter C_USE_SOFT_GEMAC      = 1'b1,
  parameter C_USE_HARD_TEMAC      = 1'b0,
  parameter C_USE_SOFT_TEMAC      = 1'b0,
  parameter C_TX_STAT_WIDTH       = 29,
  parameter C_REG_TX_DATA         = 1'b0
)
(
  // Transmit Data FIFO Write Interface
  output  wire                      DATA_RDEN, // Write Enable
  input   wire  [35:0]              FIFO_DATA, // {sof,eof,rem_enc,data}
  input   wire                      DATA_RDACK,

  // Transmit CSUM FIFO Write Interface
  output  wire                      CSUM_RDEN,    // CSUM_FIFO write enable
  input   wire  [35:0]              FIFO_CSUM,    // {csum_en,offset,csum}
  input   wire                      CSUM_RDACK,   // Checksum FIFO write ack
  input   wire                      CSUM_EMPTY,   // FIFO Empty signal


  // Transmit EMAC Interface
  input   wire                      TX_CLK,       // Transmit clock
  output  reg   [7:0]               TX_DATA,      // Transmit data
  output  wire                      TX_DATA_VALID,// Data is valid
  output  wire  [7:0]               TX_IFG_DELAY, // Cntrl signal for IFG
  input   wire                      TX_ACK,       // EMAC Ack: accepts 1st data
  output  wire                      TX_UNDERRUN,  // Corrupt the frame
  input   wire                      TX_COLLISION, // Collision occurred
  input   wire                      TX_RETRANSMIT,// request retransmission
  output  wire                      PAUSE_REQ,    // Sends a pause frame
  output  wire  [15:0]              PAUSE_VAL,    // Pause value
  input   wire  [C_TX_STAT_WIDTH-1:0] TX_STATISTICS_VECTOR, // Per frame Stats
  input   wire                      TX_STATISTICS_VALID,

  // Clock and Reset
  input   wire                      RESET         // Sync Reset
);

reg  [7:0]        csum_data_byte;
reg  [7:0]        fifo_data_byte;

wire [7:0]        tx_data_mux;
wire [1:0]        data_byte_sel;
wire              data_sel;
reg               data_sel_q;


//////////////////////////////////////////////////////////////////////////////
// Transmit Control Module
//////////////////////////////////////////////////////////////////////////////


TX_CTRL #(
  .C_USE_SOFT_GEMAC (C_USE_SOFT_GEMAC),
  .C_USE_HARD_TEMAC (C_USE_HARD_TEMAC),
  .C_USE_SOFT_TEMAC (C_USE_SOFT_TEMAC),
  .C_TX_STAT_WIDTH  (C_TX_STAT_WIDTH)
) tx_ctrl_i (
  .TX_FIFO_RDEN   (DATA_RDEN),
  .TX_FIFO_RDACK  (DATA_RDACK),
  .EOF            (FIFO_DATA[34]),
  .REM_ENC        (FIFO_DATA[33:32]),

  .CSUM_RDEN      (CSUM_RDEN),
  .CSUM_RDACK     (CSUM_RDACK),
  .CSUM_EMPTY     (CSUM_EMPTY),
  .CSUM_OFFSET    (FIFO_CSUM[25:16]),
  .CSUM_EN        (FIFO_CSUM[26]),

  .DATA_BYTE_EN   (data_byte_en),
  .DATA_BYTE_SEL  (data_byte_sel),
  .DATA_SEL       (data_sel),

  .TX_DATA_VALID  (TX_DATA_VALID),
  .TX_UNDERRUN    (TX_UNDERRUN),
  .TX_ACK         (TX_ACK),

  .TX_RETRANSMIT  (TX_RETRANSMIT),
  .TX_COLLISION   (TX_COLLISION),

  .TX_IFG_DELAY   (TX_IFG_DELAY),

  .PAUSE_REQ      (PAUSE_REQ),
  .PAUSE_VAL      (PAUSE_VAL),
  .TX_STATISTICS_VECTOR (TX_STATISTICS_VECTOR),
  .TX_STATISTICS_VALID  (TX_STATISTICS_VALID),

  .TX_CLK         (TX_CLK),
  .RESET          (RESET)
);

//////////////////////////////////////////////////////////////////////////////
// CSUM 16:8 Block
//////////////////////////////////////////////////////////////////////////////
always @(posedge TX_CLK)
begin
  csum_data_byte <= (data_byte_sel[0]) ? FIFO_CSUM[7:0] : FIFO_CSUM[15:8];
end

//////////////////////////////////////////////////////////////////////////////
// DATA 32:8 Block
//////////////////////////////////////////////////////////////////////////////
always @(posedge TX_CLK)
begin
  if (data_byte_en)
  begin
    case (data_byte_sel)
      2'b00:    fifo_data_byte <= FIFO_DATA[31:24];
      2'b01:    fifo_data_byte <= FIFO_DATA[23:16];
      2'b10:    fifo_data_byte <= FIFO_DATA[15:8];
      default:  fifo_data_byte <= FIFO_DATA[7:0];
    endcase
  end
end

//////////////////////////////////////////////////////////////////////////////
// TX_DATA Output Mux
//////////////////////////////////////////////////////////////////////////////
always @(posedge TX_CLK)
begin
  if (RESET)
    data_sel_q <= 1'b1;
  else
    data_sel_q <= data_sel;
end

  // Must use registered version of data_sel (data_sel_q) because
  // of 16:8 and 32:8 muxes are also registered - 1 pipeline delay
assign tx_data_mux = (data_sel_q) ? fifo_data_byte : csum_data_byte;

//////////////////////////////////////////////////////////////////////////////
// TX_DATA Output Stage (registered or straight through)
//////////////////////////////////////////////////////////////////////////////
generate
  // Register the TX_DATA Bus
  if(C_REG_TX_DATA)
  begin : reg_tx_data_i
    always @(posedge TX_CLK)
    begin
      if (RESET)
        TX_DATA <= 8'b00000000;
      else
        TX_DATA <= tx_data_mux;
    end
  end

  // DO NOT Register the TX_DATA Bus
  else
  begin : no_tx_data_reg_i
    always @* TX_DATA = tx_data_mux;
  end
endgenerate

endmodule
