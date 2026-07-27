//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.2 $
// $Date: 2004/04/20 02:19:21 $
//
//////////////////////////////////////////////////////////////////////////////
// testbench - LocalLink Tri-mode EMAC Peripheral Standalone Test Bench
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tb_ll_temac.v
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
reg             gtx_clk;
wire            gmii_tx_clk;
reg             refclk;
reg             reset;

wire            gmii_stim_complete;
reg             gmii_stim_en;
wire            ll_stim_complete;
reg             ll_stim_en;

wire            all_done;

wire  [31:0]    ll_tx_data;
wire  [3:0]     ll_tx_rem;
wire            ll_tx_sof_n;
wire            ll_tx_sop_n;
wire            ll_tx_eop_n;
wire            ll_tx_eof_n;
wire            ll_tx_src_rdy_n;
wire            ll_tx_dst_rdy_n;

wire  [31:0]    ll_rx_data;
wire  [3:0]     ll_rx_rem;
wire            ll_rx_sof_n;
wire            ll_rx_sop_n;
wire            ll_rx_eop_n;
wire            ll_rx_eof_n;
wire            ll_rx_src_rdy_n;
reg             ll_rx_dst_rdy_n;

wire  [7:0]     gmii_txd;
wire  [7:0]     gmii_rxd;
wire            gmii_tx_en;
wire            gmii_tx_er;
wire            gmii_rx_clk;
wire            gmii_rx_dv;
wire            gmii_rx_er;
wire            gmii_col;

wire            txp;
wire            txn;
wire            rxp;
wire            rxn;

reg             dcr_read;
reg             dcr_write;
wire            dcr_ack;
wire  [0:31]    dcr_rd_dbus;
reg   [0:31]    dcr_wr_dbus;
reg   [0:9]     dcr_abus;

reg   [0:31]    OPB_ABus;
reg   [0:3]     OPB_BE;
wire            OPB_Clk;
reg   [0:31]    OPB_DBus;
reg             OPB_RNW;
reg             OPB_Rst;
reg             OPB_select;
reg             OPB_seqAddr;

wire  [0:31]    Sl_DBus;
wire            Sl_errAck;
wire            Sl_retry;
wire            Sl_toutSup;
wire            Sl_xferAck;

reg             pcs_done;
reg             rx_ll_done;

reg   [16:0]    rx_ll_counter;

initial sys_clk = 1'b0;
always  #5 sys_clk = ~sys_clk;

assign OPB_Clk = sys_clk;

initial gtx_clk = 1'b0;
always  #4 gtx_clk = ~gtx_clk;

initial refclk = 1'b0;
always #8 refclk = ~refclk;

assign all_done = gmii_stim_complete &
                  ll_stim_complete &
                  ~gmii_rx_dv &
                  rx_ll_done;

initial begin
  //$dumpfile("gmac_periph_tb.dump");
  //$dumpvars(1, testbench);

  gmii_stim_en <= 1'b0;
  ll_stim_en <= 1'b0;

  pcs_done <= 1'b0;

  dcr_read    <= 1'b0;
  dcr_write   <= 1'b0;
  dcr_wr_dbus <= 32'h00000000;
  dcr_abus    <= 10'b11_1111_1111;

  OPB_ABus    <= 32'h00000000;
  OPB_BE      <= 4'b0000;
  OPB_DBus    <= 32'h00000000;
  OPB_RNW     <= 1'b0;
  OPB_Rst     <= 1'b1;
  OPB_select  <= 1'b0;
  OPB_seqAddr <= 1'b0;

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
  OPB_Rst <= 1'b0;

  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);

  // XEmac_Periph_mSetControlReg()
  OPB_ABus    <= 32'h00000D00;  // 340 x 4 (shifted left by 2)
  OPB_BE      <= 4'b1111;
  OPB_DBus    <= 32'h00000034;
  OPB_RNW     <= 1'b0; // 0 = WRITE
  OPB_select  <= 1'b1;
  while (~Sl_xferAck) @(posedge sys_clk);
  OPB_select  <= 1'b0;


/*
  // XEmac_Periph_mSetControlReg()
  dcr_abus <= 10'h031;
  dcr_wr_dbus <= 32'h00000034;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  dcr_abus <= 10'h032;
  dcr_wr_dbus <= 32'h00008340;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  // Turn on Rx Jumbo support
  dcr_abus <= 10'h031;
  dcr_wr_dbus <= 32'h50000000;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  dcr_abus <= 10'h032;
  dcr_wr_dbus <= 32'h00008240;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  // XEmac_Periph_mSet--Pcs--ControlReg
  dcr_abus <= 10'h031;
  dcr_wr_dbus <= 32'h00000140;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  dcr_abus <= 10'h032;
  dcr_wr_dbus <= 32'h000083B0;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  dcr_abus <= 10'h031;
  dcr_wr_dbus <= 32'h00000020;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  dcr_abus <= 10'h032;
  dcr_wr_dbus <= 32'h000083B4;
  dcr_write <= 1'b1;
  while (~dcr_ack) @(posedge sys_clk);
  @(posedge sys_clk);
  dcr_write <= 1'b0;
  @(posedge sys_clk);
  @(posedge sys_clk);

  // NOW READ THE INTR BIT TO SEE WHEN ITS DONE
  while (~pcs_done) begin
    dcr_abus <= 10'h033;
    dcr_wr_dbus <= 32'h00000000;
    dcr_read <= 1'b1;
    while (~dcr_ack) @(posedge sys_clk);
    pcs_done <= (dcr_rd_dbus & 32'h00000004) == 32'h00000004;
    @(posedge sys_clk);
    dcr_read <= 1'b0;
    @(posedge sys_clk);
    @(posedge sys_clk);
  end
*/

  @(posedge gtx_clk)
    gmii_stim_en <= 1'b1;

  @(posedge sys_clk)
    ll_stim_en <= 1'b1;

  while (~all_done) @(posedge sys_clk);

  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);
  @(posedge sys_clk);

  //$dumpflush;
  $fflush;
  $stop;

end

// LFSR to randomly assert/de-assert ll_rx_dst_rdy_n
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

always @(posedge sys_clk)
begin
  if (reset) begin
    rx_ll_done <= 1;
    rx_ll_counter <= 0;
  end

  else if (~ll_rx_src_rdy_n & ~ll_rx_dst_rdy_n & (~ll_rx_sof_n | ~ll_rx_eof_n))
    rx_ll_counter <= (~ll_rx_sof_n) ? 'd1 : 'd2;
  else if (rx_ll_counter == 16'd200)
    rx_ll_counter <= 0;
  else if (rx_ll_counter > 1)
    rx_ll_counter <= rx_ll_counter + 1;

  rx_ll_done <= (rx_ll_counter == 0);

end

always @* ll_rx_dst_rdy_n = ~(~q[9] & (dst_counter==4'b0000));

//GMII_STIM gmii_stim_i (
//  .GMII_RXD       (gmii_txd),
//  .GMII_RX_DV     (gmii_tx_en),
//  .GMII_RX_ER     (gmii_tx_er),
//  .GMII_RX_CLK    (gmii_tx_clk),
//  .TESTS_COMPLETE (gmii_stim_complete),
//  .START_TESTS    (gmii_stim_en),
//  .RESET          (reset)
//);
//
//GMII_RECORD gmii_record_i (
//  .GMII_COL     (),
// .GMII_CRS     (),
//  .GMII_TXD     (gmii_rxd),
//  .GMII_TX_EN   (gmii_rx_dv),
//  .GMII_TX_ER   (gmii_rx_er),
//  .GMII_TX_CLK  (gmii_rx_clk),
//  .RESET        (reset)
//);
//
//pcspma pcs_pma_stim (
//  .txp                  (txp),
//  .txn                  (txn),
//  .rxp                  (rxp),
//  .rxn                  (rxn),
//  .gmii_tx_clk          (gmii_tx_clk),
//  .gmii_txd             (gmii_txd),
//  .gmii_tx_en           (gmii_tx_en),
//  .gmii_tx_er           (gmii_tx_er),
//  .gmii_rx_clk          (gmii_rx_clk),
//  .gmii_rxd             (gmii_rxd),
//  .gmii_rx_dv           (gmii_rx_dv),
//  .gmii_rx_er           (gmii_rx_er),
//  .gmii_col             (),
//  .gmii_crs             (),
//  .gmii_isolate         (),
//  .configuration_vector (4'b0000),
//  .sync_acquired_status (),
//  .refclk               (refclk),
//  .refclk2              (refclk),
//  .brefclk              (refclk),
//  .brefclk2             (refclk),
//  .refclksel            (1'b0),
//  .userclk              (refclk),
//  .userclk2             (gtx_clk),
//  .dcm_locked           (1'b1),
//  .reset                (reset),
//  .signal_detect        (1'b1),
//  .rxpolarity           (1'b0),
//  .txinhibit            (1'b0),
//  .txpolarity           (1'b0)
//);

LL_RECORD # (
  .C_DWIDTH    (32),
  .C_REMWIDTH  (4)
)
ll_record_i (
  .DATA       (ll_rx_data),
  .REM_N      (ll_rx_rem),
  .SOF_N      (ll_rx_sof_n),
  .SOP_N      (ll_rx_sop_n),
  .EOP_N      (ll_rx_eop_n),
  .EOF_N      (ll_rx_eof_n),
  .SRC_RDY_N  (ll_rx_src_rdy_n),
  .DST_RDY_N  (ll_rx_dst_rdy_n),
  .CLK        (sys_clk),
  .RESET      (reset)
 );

LL_STIM ll_stim_i (
  .DATA             (ll_tx_data),
  .REM              (ll_tx_rem),
  .SOF_N            (ll_tx_sof_n),
  .SOP_N            (ll_tx_sop_n),
  .EOP_N            (ll_tx_eop_n),
  .EOF_N            (ll_tx_eof_n),
  .SRC_RDY_N        (ll_tx_src_rdy_n),
  .DST_RDY_N        (ll_tx_dst_rdy_n),
  .TESTS_COMPLETE   (ll_stim_complete),
  .START_TESTS      (ll_stim_en),
  .CLK              (sys_clk),
  .RESET            (reset)
);

GMII_STIM gmii_stim_i (
  .GMII_RXD       (gmii_rxd),
  .GMII_RX_DV     (gmii_rx_dv),
  .GMII_RX_ER     (gmii_rx_er),
  .GMII_RX_CLK    (gmii_rx_clk),
  .TESTS_COMPLETE (gmii_stim_complete),
  .START_TESTS    (gmii_stim_en),
  .RESET          (reset)
);

GMII_RECORD gmii_record_i (
  .GMII_COL     (),
  .GMII_CRS     (),
  .GMII_TXD     (gmii_txd),
  .GMII_TX_EN   (gmii_tx_en),
  .GMII_TX_ER   (gmii_tx_er),
  .GMII_TX_CLK  (gmii_tx_clk),
  .RESET        (reset)
);

ll_temac #( .C_DCR_BASE_ADDR (10'h030) )
ll_temac_i (
  // Transmit DMAC Local Link Interface
  .TX_DATA                (ll_tx_data),   // 31:0
  .TX_REM                 (ll_tx_rem),    //  3:0
  .TX_SRC_RDY_N           (ll_tx_src_rdy_n),
  .TX_DST_RDY_N           (ll_tx_dst_rdy_n),
  .TX_SOF_N               (ll_tx_sof_n),
  .TX_SOP_N               (ll_tx_sop_n),
  .TX_EOP_N               (ll_tx_eop_n),
  .TX_EOF_N               (ll_tx_eof_n),

  // Receive DMAC Local Link Interface
  .RX_DATA                (ll_rx_data), // 31:0
  .RX_REM                 (ll_rx_rem),  //  3:0
  .RX_SRC_RDY_N           (ll_rx_src_rdy_n),
  .RX_DST_RDY_N           (ll_rx_dst_rdy_n),
  .RX_SOF_N               (ll_rx_sof_n),
  .RX_SOP_N               (ll_rx_sop_n),
  .RX_EOP_N               (ll_rx_eop_n),
  .RX_EOF_N               (ll_rx_eof_n),

  // GMAC PCS/PMA Interface
  .REFCLK                 (refclk),
  .REFCLK2                (refclk),
  .BREFCLK                (refclk),
  .BREFCLK2               (refclk),
  .REFCLKSEL              (1'b0),
  .USERCLK                (refclk),
  .USERCLK2               (gtx_clk),
  .DCM_LOCKED             (1'b1),
  .TXP                    (rxp),
  .TXN                    (rxn),
  .RXP                    (txp),
  .RXN                    (txn),

  // GMII Interface
  .GTX_CLK                (gtx_clk),
  .GMII_COL               (1'b0),
  .GMII_CRS               (1'b1),
  .GMII_TXD               (gmii_txd),
  .GMII_TX_EN             (gmii_tx_en),
  .GMII_TX_ER             (gmii_tx_er),
  .GMII_TX_CLK            (gmii_tx_clk),
  .MII_TX_CLK             (1'b0),
  .GMII_RXD               (gmii_rxd),
  .GMII_RX_DV             (gmii_rx_dv),
  .GMII_RX_ER             (gmii_rx_er),
  .GMII_RX_CLK            (gmii_rx_clk),

  // DCR Interface
  .DCR_READ               (dcr_read),
  .DCR_WRITE              (dcr_write),
  .DCR_ACK                (dcr_ack),
  .DCR_RD_DBUS            (dcr_rd_dbus),    // [0:31]
  .DCR_WR_DBUS            (dcr_wr_dbus),    // [0:31]
  .DCR_ABUS               (dcr_abus),       // [0:9]

  // OPB signals
  .OPB_ABus               (OPB_ABus),
  .OPB_BE                 (OPB_BE),
  .OPB_Clk                (OPB_Clk),
  .OPB_DBus               (OPB_DBus),
  .OPB_RNW                (OPB_RNW),
  .OPB_Rst                (OPB_Rst),
  .OPB_select             (OPB_select),
  .OPB_seqAddr            (OPB_seqAddr),

  .Sl_DBus                (Sl_DBus),
  .Sl_errAck              (Sl_errAck),
  .Sl_retry               (Sl_retry),
  .Sl_toutSup             (Sl_toutSup),
  .Sl_xferAck             (Sl_xferAck),

  // Clock and Reset
  .SYS_CLK                (sys_clk),
  .RESET                  (reset)
);

endmodule
