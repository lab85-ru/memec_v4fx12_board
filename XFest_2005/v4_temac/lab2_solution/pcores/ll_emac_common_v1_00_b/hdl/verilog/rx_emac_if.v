//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:34 $
//
//////////////////////////////////////////////////////////////////////////////
// RX_EMAC_IF - Ethernet MAC Interface
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: rx_emac_if.v
//
// Description:
//  Interfaces between the FIFOs and the Receive Interface of the EMAC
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
`timescale  1 ns / 1 ps

module RX_EMAC_IF #(
  parameter C_DWIDTH            = 32,
  parameter C_REMWIDTH          = C_DWIDTH/8,
  parameter C_LOG2REMWIDTH      = 2,
  parameter C_USE_SOFT_GEMAC    = 1'b1,
  parameter C_USE_HARD_TEMAC    = 1'b0,
  parameter C_USE_SOFT_TEMAC    = 1'b0,
  parameter C_RX_STAT_WIDTH     = 23
)
(
  // Receive EMAC Interface
  input   [7:0]                   RX_DATA,
  input                           RX_DATA_VALID,
  input                           RX_GOOD_FRAME,
  input                           RX_BAD_FRAME,
  input   [C_RX_STAT_WIDTH-1:0]   RX_STATISTICS_VECTOR,
  input                           RX_STATISTICS_VALID,

  // Receive Data FIFO Interface
  output  [C_DWIDTH-1:0]          RXF_DATA,
  output                          RXF_SOF,
  output  [C_LOG2REMWIDTH-1:0]    RXF_REM_ENC,
  output                          RXF_EOF,
  output                          RXF_WREN,
  input                           RXF_ALMOST_FULL,
  input                           RXF_FULL,

  // Receive Status FIFO Interface
  output  [15:0]                  CSUM,
  output                          GOOD_FRAME,
  output                          BAD_FRAME,
  output                          FLOW_CONTROL_FRAME,
  output                          VLAN_FRAME,
  output                          FCS_ERROR,
  output reg                      TRUNCATED,
  output                          STAT_WREN,
  input                           STAT_FULL,

  // Clock and Reset
  input       	                  RX_CLK,
  input                           RESET
);

parameter C_IDLE          = 5'b00001;
parameter C_RX_FRAME      = 5'b00010;
parameter C_TRUNCATED     = 5'b00100;
parameter C_WAIT_CSUM_VLD = 5'b01000;
parameter C_WRITE_STATUS  = 5'b10000;

wire          data_eof;
wire  [15:0]  csum_data;
wire  [1:0]   csum_en;

reg   [C_RX_STAT_WIDTH-1:0]  stat_vector_r;
reg           stat_vld;
reg           rxf_almost_full_r;
reg           rxf_full_r;
reg           stat_full_r;

reg   [4:0]   state;
reg   [4:0]   next_state;
reg           rx_data_valid_r;
wire          rx_data_valid_negedge;
wire          rx_data_valid_posedge;
wire          ns_truncated;

// Instantiate RX_DATA_CAPTURE Module
RX_DATA_CAPTURE rx_data_capture_i (
  // Receive EMAC Interface
  .RX_DATA              (RX_DATA),
  .RX_DATA_VALID        (RX_DATA_VALID),

  // Receive Data Interface
  .RXF_DATA             (RXF_DATA),
  .RXF_DATA_VALID       (rxf_data_valid),
  .RXF_SOF              (RXF_SOF),
  .RXF_REM_ENC          (RXF_REM_ENC),
  .DATA_EOF             (data_eof),

  // Receive CSUM Data Interface
  .CSUM_DATA            (csum_data),
  .CSUM_EN              (csum_en),

  // Clock and Reset
  .RX_CLK               (RX_CLK),
  .RESET                (RESET)
);

// Instantiate CSUM16 Module
CSUM16 rx_csum16_i (
  .CSUM     (CSUM),
  .CSUM_VLD (csum_vld),
  .DIN      (csum_data),
  .EN       (csum_en),
  .CLK      (RX_CLK),
  .RESET    (rx_csum16_reset)
);

assign rx_csum16_reset = (state == C_IDLE);

//////////////////////////////////////////////////////////////////////////////
// FIFO Interface Logic
//////////////////////////////////////////////////////////////////////////////
always @(posedge RX_CLK)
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
      next_state =  (
                      rx_data_valid_posedge &
                      ~rxf_almost_full_r &
                      ~rxf_full_r & ~stat_full_r
                    )
                    ? C_RX_FRAME : C_IDLE;

    C_RX_FRAME:
      next_state = data_eof ? C_WAIT_CSUM_VLD :
                  (TRUNCATED ? C_TRUNCATED : C_RX_FRAME);

    C_WAIT_CSUM_VLD:
      next_state = (csum_vld & stat_vld) ? C_WRITE_STATUS : C_WAIT_CSUM_VLD;

    C_TRUNCATED:
      next_state = stat_vld ? C_WRITE_STATUS : C_TRUNCATED;

    C_WRITE_STATUS:
      next_state = C_IDLE;

    default:
      next_state = C_IDLE;
  endcase
end

always @(posedge RX_CLK)
begin
  if (RESET)
    rx_data_valid_r <= 1'b0;
  else
    rx_data_valid_r <= RX_DATA_VALID;
end

assign rx_data_valid_negedge = ~RX_DATA_VALID & rx_data_valid_r;
assign rx_data_valid_posedge = RX_DATA_VALID & ~rx_data_valid_r;

//////////////////////////////////////////////////////////////////////////////

// Capture RX_STATISTICS_VALID - keep it high until C_WRITE_STATUS state
always @(posedge RX_CLK)
begin
  if (RESET)
    stat_vld <= 1'b0;
  else if (!stat_vld || (state == C_WRITE_STATUS))
    stat_vld <= RX_STATISTICS_VALID;
end

//////////////////////////////////////////////////////////////////////////////

// Store RX_STATISTICS_VECTOR in stat_vector_r when RX_STATISTICS_VALID
//    - if truncated, then force GOOD_FRAME=0 and BAD_FRAME=1
always @(posedge RX_CLK)
begin
  if (RX_STATISTICS_VALID | TRUNCATED)
  begin
    case ( {RX_STATISTICS_VALID, TRUNCATED} )
      2'b10:
        stat_vector_r <= RX_STATISTICS_VECTOR;
      2'b01:
        stat_vector_r <= {RX_STATISTICS_VECTOR[C_RX_STAT_WIDTH-1:2],1'b1,1'b0};
    endcase
  end
end

//////////////////////////////////////////////////////////////////////////////

// Register FULL signals to help timing (cut the routing delay)
always @(posedge RX_CLK)
begin
  if (RESET) begin
    rxf_almost_full_r <= 1'b0;
    rxf_full_r        <= 1'b0;
    stat_full_r       <= 1'b0;
  end

  else begin
    rxf_almost_full_r <= RXF_ALMOST_FULL;
    rxf_full_r        <= RXF_FULL;
    stat_full_r       <= STAT_FULL;
  end
end

//////////////////////////////////////////////////////////////////////////////

always @(posedge RX_CLK)
begin
  if (RESET)
    TRUNCATED <= 1'b0;
  else if (!TRUNCATED || (state == C_IDLE))
    TRUNCATED <= ns_truncated;
end

assign ns_truncated = rxf_data_valid & rxf_almost_full_r & ~data_eof;

//////////////////////////////////////////////////////////////////////////////

assign GOOD_FRAME           = stat_vector_r[0];
assign BAD_FRAME            = stat_vector_r[1];

generate
  if (C_USE_SOFT_GEMAC)
    begin : stat_gemac_i
      assign FLOW_CONTROL_FRAME   = stat_vector_r[20];
      assign VLAN_FRAME           = stat_vector_r[18];
    end
  else
    begin : stat_soft_temac_i
      assign FLOW_CONTROL_FRAME   = stat_vector_r[23];
      assign VLAN_FRAME           = stat_vector_r[21];
    end
endgenerate

assign FCS_ERROR            = stat_vector_r[2];
assign STAT_WREN            = state == C_WRITE_STATUS;

assign RXF_EOF  = rxf_almost_full_r | data_eof;
assign RXF_WREN = (rxf_data_valid & (state == C_RX_FRAME));

endmodule
