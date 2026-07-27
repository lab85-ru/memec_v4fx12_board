//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:34 $
//
//////////////////////////////////////////////////////////////////////////////
// RX_DMAC_IF - Receive DMA Controller Interface
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: rx_dmac_if.v
//
// Description:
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

module RX_DMAC_IF #(
  parameter C_DWIDTH            = 32,
  parameter C_REMWIDTH          = C_DWIDTH/8,
  parameter C_LOG2REMWIDTH      = 2
)
(
  // DMA Controller LocalLink Interface
  output  [C_DWIDTH-1:0]          DMA_DATA,
  output  [C_REMWIDTH-1:0]        REM,
  output                          SOF_N,
  output                          SOP_N,
  output                          EOP_N,
  output                          EOF_N,
  output                          SRC_RDY_N,
  input                           DST_RDY_N,

  // Receive Data FIFO Interface
  output                          RXF_RDEN,
  input   [C_DWIDTH-1:0]          RXF_DATA,
  input                           RXF_SOF,
  input                           RXF_EOF,
  input   [C_LOG2REMWIDTH-1:0]    RXF_REM_ENC,
  input                           RXF_EMPTY,
  input                           RXF_ACK,

  // Receive Status FIFO Interface
  output                          STAT_RDEN,
  input                           STAT_FIFO_EMPTY,
  input   [15:0]                  CSUM,
  input                           GOOD_FRAME,
  input                           BAD_FRAME,
  input                           FLOW_CONTROL_FRAME,
  input                           VLAN_FRAME,
  input                           FCS_ERROR,
  input                           TRUNCATED,

  // Statistic Register Interface
  output  [31:0]                  STAT_RD_DATA,
  input   [31:0]                  STAT_WR_DATA,
  input                           STAT_WE,

  // Clock and Reset
  input       	                  CLK,
  input                           RESET
);

parameter C_IDLE          = 6'b000001;
parameter C_READ_STAT     = 6'b000010;
parameter C_EVAL_STAT     = 6'b000100;
parameter C_DROP_FRAME    = 6'b001000;
parameter C_RECORD_EVNT   = 6'b010000;
parameter C_DMA_FRAME     = 6'b100000;

reg   [5:0]           state;
reg   [5:0]           next_state;

wire  [7:0]           shift_reg;
wire                  data_ack_i;
wire                  ll_idle;
wire                  ll_header;
wire                  ll_payload;
wire                  ll_footer;
reg                   sof_pre_i;
reg   [1:0]           rem_enc_i;
reg                   eoh_i;
reg                   eop_i;
reg                   eof_i;

reg                   rxf_rden_r0;
reg                   rxf_rden_r1;

reg   [C_DWIDTH-1:0]  payload_data;
reg   [15:0]          frame_length;
reg   [1:0]           rem_enc_r;
reg                   rxf_ack_r;

reg   [C_DWIDTH-1:0]  footer_data;

reg   [15:0]          bad_frame_count;
reg   [15:0]          truncated_count;
reg                   inc_bad_frame_count;
reg                   inc_truncated_count;
reg                   bad_frame_saturated;
reg                   truncated_saturated;

//////////////////////////////////////////////////////////////////////////////
// RX_DMAC_IF Control FSM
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
      next_state = (~STAT_FIFO_EMPTY & ll_idle) ? C_READ_STAT : C_IDLE;

    C_READ_STAT:
      next_state = C_EVAL_STAT;

    C_EVAL_STAT:
      next_state = (GOOD_FRAME & ~BAD_FRAME) ? C_DMA_FRAME : C_DROP_FRAME;

    C_DROP_FRAME:
      next_state = (RXF_EOF) ? C_RECORD_EVNT : C_DROP_FRAME;

    C_RECORD_EVNT:
      next_state = C_IDLE;

    C_DMA_FRAME:
      next_state = (eof_i) ? C_IDLE : C_DMA_FRAME;

    default:
      next_state = C_IDLE;
  endcase
end

assign RXF_RDEN   = (state==C_READ_STAT) |
                    (state==C_EVAL_STAT & ~RXF_EOF) |
                    (state==C_DROP_FRAME & ~RXF_EOF) |
                    (ll_payload & ~RXF_EOF & data_ack_i);

assign STAT_RDEN  = state == C_READ_STAT;

//////////////////////////////////////////////////////////////////////////////
// LL_SRC_IF Block and Control Logic
//////////////////////////////////////////////////////////////////////////////

// Instantiate LL_SRC_IF Module
LL_SRC_IF # (
  .C_DWIDTH        (C_DWIDTH),
  .C_LOG2REMWIDTH  (2)
)
m_ll_if_i (
  // Local Link Interface
  .DATA           (DMA_DATA),
  .REM            (REM),
  .SRC_RDY_N      (SRC_RDY_N),
  .SOF_N          (SOF_N),
  .SOP_N          (SOP_N),
  .EOF_N          (EOF_N),
  .EOP_N          (EOP_N),
  .DST_RDY_N      (DST_RDY_N),
  // User Interface
  .IDLE           (ll_idle),
  .HEADER         (ll_header),
  .PAYLOAD        (ll_payload),
  .FOOTER         (ll_footer),
  .DATA_ACK       (data_ack_i),
  .H_DATA         ({C_DWIDTH{1'b0}}),
  .P_DATA         (payload_data),
  .F_DATA         (footer_data),
  .REM_ENC        (rem_enc_i),
  .HEADER_VALID   (ll_header),
  .DATA_VALID     (rxf_rden_r1),
  .FOOTER_VALID   (ll_footer),
  .SOF_PRE        (sof_pre_i),
  .EOH            (eoh_i),
  .EOP            (eop_i),
  .EOF            (eof_i),
  // Clock and Reset
  .CLK            (CLK),
  .RESET          (RESET)
);

// sof_pre_i
always @(posedge CLK)
  if (RESET)
    sof_pre_i <= 1'b0;
  else
    sof_pre_i <= (state==C_EVAL_STAT) & GOOD_FRAME;

// eoh_i
always @(posedge CLK)
  if (RESET)
    eoh_i <= 1'b0;
  else if ((eoh_i & ll_payload) | ~eoh_i)
    eoh_i <= sof_pre_i;

// eop_i
always @(posedge CLK)
  if (RESET)
    eop_i <= 1'b0;
  else if (rxf_rden_r0 & data_ack_i)
    eop_i <= RXF_EOF & ll_payload;

// eof_i
always @* //(posedge CLK)
  eof_i = shift_reg[7] & data_ack_i;

// shift_reg_i used for footer sequencing
SHIFTER #( .C_DWIDTH  (8) ) shift_reg_i (
  .S      (shift_reg),
  .EN     (shift_en),
  .CLK    (CLK),
  .RESET  (RESET)
);
assign shift_en = ll_footer & data_ack_i;

//////////////////////////////////////////////////////////////////////////////
// Payload Data Path
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
  if ( ll_payload & data_ack_i | (state==C_EVAL_STAT))
    payload_data <= RXF_DATA;

always @(posedge CLK)
  if (ll_idle | (eop_i & data_ack_i))
    rem_enc_i <= 2'b11;
  else if (ll_payload & data_ack_i | (state==C_EVAL_STAT))
    rem_enc_i <= RXF_REM_ENC;

always @(posedge CLK)
begin
  if (RESET)
  begin
    rxf_rden_r0 <= 1'b0;
    rxf_rden_r1 <= 1'b0;
  end

  else if ( (state==C_IDLE) |
            (ll_payload & data_ack_i) |
            (state==C_EVAL_STAT) |
            (state==C_READ_STAT)
          )
  begin
    rxf_rden_r0 <= RXF_RDEN;
    rxf_rden_r1 <= rxf_rden_r0;
  end
end

always @(posedge CLK)
begin
  if (state==C_IDLE)
    frame_length <= {16{1'b0}};
  else if (rxf_ack_r)
    case (rem_enc_r)
      2'b00:    frame_length <= frame_length + 1;
      2'b01:    frame_length <= frame_length + 2;
      2'b10:    frame_length <= frame_length + 3;
      default:  frame_length <= frame_length + 4;
    endcase
end

always @ (posedge CLK) rem_enc_r <= RXF_REM_ENC;
always @ (posedge CLK) rxf_ack_r <= RXF_ACK;

//////////////////////////////////////////////////////////////////////////////
// Footer Data Path
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (data_ack_i)
    case ({shift_reg[5], shift_reg[6]})
      2'b01:    footer_data[15:0] <= frame_length;
      2'b10:    footer_data[15:0] <= CSUM;
      default:  footer_data[15:0] <= 16'b0;
    endcase
end

always @(posedge CLK)
begin
if (data_ack_i)
    if (shift_reg[5])
      footer_data[31:16] <= { GOOD_FRAME,
                              BAD_FRAME,
                              FLOW_CONTROL_FRAME,
                              VLAN_FRAME,
                              FCS_ERROR,
                              TRUNCATED,
                              10'b0 };
    else
      footer_data[31:16] <= 16'b0;
end

//////////////////////////////////////////////////////////////////////////////
// Minimal Receive Stats {bad_frame_count, truncated_count}
//    Note: truncated_count counts the number of FIFO overflows that occur
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
  begin
    truncated_count <= 16'b0;
    bad_frame_count <= 16'b0;
  end

  else if (STAT_WE)
  begin
    bad_frame_count <= STAT_WR_DATA[31:16];
    truncated_count <= STAT_WR_DATA[15:0];
  end

  else if (state == C_RECORD_EVNT)
  begin
    bad_frame_count <= bad_frame_count + inc_bad_frame_count;
    truncated_count <= truncated_count + inc_truncated_count;
  end
end

always @(posedge CLK)
begin
  inc_bad_frame_count <= (BAD_FRAME & ~bad_frame_saturated);
  inc_truncated_count <= (TRUNCATED & ~truncated_saturated);

  bad_frame_saturated <= bad_frame_count == 16'hffff;
  truncated_saturated <= truncated_count == 16'hffff;
end

assign STAT_RD_DATA = {bad_frame_count, truncated_count};

endmodule
