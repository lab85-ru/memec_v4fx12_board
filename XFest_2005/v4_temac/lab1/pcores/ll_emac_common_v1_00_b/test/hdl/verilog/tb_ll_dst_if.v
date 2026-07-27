//////////////////////////////////////////////////////////////////////////////
//
// $Revision$
// $Date$
//
//////////////////////////////////////////////////////////////////////////////
// testbench
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tb_ll_dst.v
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

module testbench();

reg             sys_clk;
reg             reset;

wire            ll_stim_complete;
reg             ll_stim_en;

wire  [31:0]    ll_tx_data;
wire  [3:0]     ll_tx_rem;
wire            ll_tx_sof_n;
wire            ll_tx_sop_n;
wire            ll_tx_eop_n;
wire            ll_tx_eof_n;
wire            ll_tx_src_rdy_n;
reg             ll_tx_dst_rdy_n;

initial sys_clk = 1'b0;
always  #5 sys_clk = ~sys_clk;

initial begin
  $dumpfile("tb_ll_dst_if.dump");
  $dumpvars(5, testbench);

  ll_stim_en <= 1'b0;

  reset = 1'b1;
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  reset = 1'b0;

  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);
  @(posedge sys_clk); @(posedge sys_clk);

  @(posedge sys_clk)
    ll_stim_en <= 1'b1;

  while (~ll_stim_complete) @(posedge sys_clk);

  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);

  $dumpflush;
  $fflush;
  $stop;

end

// LFSR to randomly assert/de-assert ll_tx_dst_rdy_n
reg [9:0] q;
always @(posedge sys_clk)
begin
  if (reset) q <= 0;
  else     q <= { q[8:0], ~(q[9] ^ q[6]) };
end

reg [3:0] dst_counter;
always @(posedge sys_clk)
begin
  if (reset) dst_counter <= 4'h0;
  else dst_counter <= dst_counter + 1;
end

always @* ll_tx_dst_rdy_n <= #2 (~q[9]);
//always @* ll_tx_dst_rdy_n = (~q[9] & (dst_counter==4'b0000));

LL_STIM ll_stim_i (
  .DATA             (ll_tx_data),
  .REM              (ll_tx_rem),
  .SOF_N            (ll_tx_sof_n),
  .SOP_N            (ll_tx_sop_n),
  .EOP_N            (ll_tx_eop_n),
  .EOF_N            (ll_tx_eof_n),
  .SRC_RDY_N        (ll_tx_src_rdy_n),
  .DST_RDY_N        (dst_rdy_n),
  .TESTS_COMPLETE   (ll_stim_complete),
  .START_TESTS      (ll_stim_en),
  .CLK              (sys_clk),
  .RESET            (reset)
);

LL_RECORD # (
  .C_DWIDTH    (32),
  .C_REMWIDTH  (4),
  .C_LOGFILE   ("./ll_log")
)
ll_record_i (
  .DATA       (testbench.ll_dst_if_REG.data_r),
  .REM_N      (testbench.ll_dst_if_REG.rem_r),
  .SOF_N      (testbench.ll_dst_if_REG.sof_n_r),
  .SOP_N      (testbench.ll_dst_if_REG.sop_n_r),
  .EOP_N      (testbench.ll_dst_if_REG.eop_n_r),
  .EOF_N      (testbench.ll_dst_if_REG.eof_n_r),
  .SRC_RDY_N  (testbench.ll_dst_if_REG.src_rdy_n_r),
  .DST_RDY_N  (dst_rdy_n),
  .CLK        (sys_clk),
  .RESET      (reset)
 );

LL_DST_IF #(
  .C_DWIDTH         (32),
  .C_LOG2_BYTES     (2),
  .C_REGISTER_DATA  (1'b1)
)
ll_dst_if_REG (
  .HEADER_VLD     (),// LocalLink Header Valid
  .PAYLOAD_VLD    (),// LocalLink Payload Valid
  .FOOTER_VLD     (),// LocalLink Footer Valid

  .HEADER_STATE   (),// LocalLink Header State
  .PAYLOAD_STATE  (),// LocalLink Payload State
  .FOOTER_STATE   (),// LocalLink Footer State

  .DOUT           (),// Output Data
  .DATA_REM_ENC   (),// REM Encoded
  .DATA_REM       (),// REM Mask
  .DATA_SOF       (),// input SOP sync'd to DOUT
  .DATA_EOF       (),// input EOP sync'd to DOUT
  .DST_RDY_N      (dst_rdy_n),// Destination Ack

  .DIN            (ll_tx_data),       // Data Input
  .REM            (ll_tx_rem),        // Remainder Mask
  .SOF_N          (ll_tx_sof_n),      // Start of Frame
  .SOP_N          (ll_tx_sop_n),      // Start of Payload
  .EOP_N          (ll_tx_eop_n),      // End of Payload
  .EOF_N          (ll_tx_eof_n),      // End of Frame
  .SRC_RDY_N      (ll_tx_src_rdy_n),  // Source Ready
  .DATA_RDY       (~ll_tx_dst_rdy_n), // Data Sink Acks data

  .CLK            (sys_clk),// Clock
  .RESET          (reset)// Sync Reset
);

endmodule
