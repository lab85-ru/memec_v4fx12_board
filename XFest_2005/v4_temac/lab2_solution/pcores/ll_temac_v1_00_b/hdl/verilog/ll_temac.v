//////////////////////////////////////////////////////////////////////////////
//
// $Revision$
// $Date$
//
//////////////////////////////////////////////////////////////////////////////
// ll_temac - LocalLink Tri-Mode Ethernet MAC Peripheral
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: ll_temac.v
//
// Description:
//  This module is the top-level LocalLink TEMAC Peripheral.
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

module ll_temac #(
  parameter C_DWIDTH                        = 32,
  parameter C_REMWIDTH                      = C_DWIDTH/8,
  parameter C_LOG2REMWIDTH                  = 2,
  parameter C_TX_CONTROL_WIDTH              = 8,
  parameter C_TX_CSUM_INS_OFFSET_WIDTH      = 10,
  parameter C_TX_CSUM_INIT_VALUE_WIDTH      = 16,
  parameter C_TX_CSUM_START_OFFSET_WIDTH    = 10,
  parameter C_BASEADDR                      = 10'b00_0011_0000,
  parameter C_HIGHADDR                      = 10'b00_0011_0011,
  parameter C_USE_GMII                      = 0,
  parameter C_USE_PCS_PMA                   = 1,
  parameter C_USE_HARD_TEMAC                = 0,
  parameter C_USE_SOFT_TEMAC                = 1
)

(
  // Transmit DMAC Local Link Interface
  input   [C_DWIDTH-1:0]      TX_DATA,
  input   [C_REMWIDTH-1:0]    TX_REM,
  input                       TX_SRC_RDY_N,
  output                      TX_DST_RDY_N,
  input                       TX_SOF_N,
  input                       TX_SOP_N,
  input                       TX_EOP_N,
  input                       TX_EOF_N,

  // Receive DMAC Local Link Interface
  output  [C_DWIDTH-1:0]      RX_DATA,
  output  [C_REMWIDTH-1:0]    RX_REM,
  output                      RX_SRC_RDY_N,
  input                       RX_DST_RDY_N,
  output                      RX_SOF_N,
  output                      RX_SOP_N,
  output                      RX_EOP_N,
  output                      RX_EOF_N,

  // EMAC 1000BASE-X PCS Interface
  input                       REFCLK,
  input                       REFCLK2,
  input                       BREFCLK,
  input                       BREFCLK2,
  input                       REFCLKSEL,
  input                       USERCLK,
  input                       USERCLK2,
  input                       DCM_LOCKED,
  output                      TXP,
  output                      TXN,
  input                       RXP,
  input                       RXN,

  // GMII Interface
  input                       GTX_CLK,
  input                       GMII_COL,
  input                       GMII_CRS,
  output  [7:0]               GMII_TXD,
  output                      GMII_TX_EN,
  output                      GMII_TX_ER,
  output                      GMII_TX_CLK,
  input                       MII_TX_CLK,
  input   [7:0]               GMII_RXD,
  input                       GMII_RX_DV,
  input                       GMII_RX_ER,
  input                       GMII_RX_CLK,
  output                      PHY_RESET_N,

  // RGMII Specific Interface
  output  [3:0]               RGMII_TXD,
  output                      RGMII_TX_CTL,
  output                      RGMII_TXC,
  input   [3:0]               RGMII_RXD,
  input                       RGMII_RX_CTL,
  input                       RGMII_RXC,

  // PHY Management Interface (MDIO)
  output                      MDC,
  output                      MDIO_T,
  output                      MDIO_O,
  input                       MDIO_I,

  // DCR Interface
  input                       DCR_READ,       // DCR Read Signal
  input                       DCR_WRITE,      // DCR Write Signal
  output                      DCR_ACK,        // DCR Ack Signal
  output  [0:31]              DCR_RD_DBUS,    // DCR Read Data Bus
  input   [0:31]              DCR_WR_DBUS,    // DCR Write Data Bus
  input   [0:9]               DCR_ABUS,       // DCR Address Bus

  // Embedded TEMAC DCR Interface (for simulation and map only)
//  input                       DCREMACENABLER,
  input                       DCREMACCLK,
  input   [8:9]               DCREMACABUS,
  input                       DCREMACREAD,
  input                       DCREMACWRITE,
  input   [0:31]              DCREMACDBUS,
  output                      EMACDCRACK,
  output  [0:31]              EMACDCRDBUS,
  output                      DCRHOSTDONEIR,

//  // OPB Interface
//  input   [0:C_OPB_AWIDTH-1]  OPB_ABus,
//  input   [0:3]               OPB_BE,
//  input                       OPB_Clk,
//  input   [0:C_OPB_DWIDTH-1]  OPB_DBus,
//  input                       OPB_RNW,
//  input                       OPB_Rst,
//  input                       OPB_select,
//  input                       OPB_seqAddr,
//
//  output  [0:C_OPB_DWIDTH-1]  Sl_DBus,
//  output                      Sl_errAck,
//  output                      Sl_retry,
//  output                      Sl_toutSup,
//  output                      Sl_xferAck,

  // Clock and Reset
  input                       SYS_CLK,        // System Clock
  input                       RESET           // Sync Reset
)/* synthesis syn_noclockbuf = 1 */;


wire              sys_reset;
wire              psys_reset;
wire              ptx_reset;
wire              prx_reset;
wire              mac_reset;

wire  [7:0]       tx_data_i;
wire  [7:0]       tx_ifg_delay_i;
wire  [15:0]      pause_val_i;
wire  [31:0]      tx_statistics_vector_i;

wire  [7:0]       rx_data_i;
reg   [27:0]      rx_statistics_vector_v4emac;
wire  [26:0]      rx_statistics_vector_i;
reg               rx_statistics_valid_v4emac;
wire              rx_statistics_valid_i;

wire  [0:31]      dcr_wr_data;
wire  [0:31]      dcr_rd_dbus_0;
wire  [0:31]      dcr_rd_dbus_1;
wire              dcr_ack_0;
wire              dcr_ack_1;

wire              host_clk;
wire  [1:0]       host_opcode;
wire              host_req;
wire  [9:0]       host_addr;
wire  [31:0]      host_wr_data;
wire  [31:0]      host_rd_data;
wire              host_miim_sel;
wire              host_miim_rdy;

wire  [0:31]      xgp_control;
wire  [31:0]      xgp_rx_stats;
wire              xgp_rx_stats_we;

reg               xgp_control_bit15_r;
wire              dcr_pause_req;

wire  [9:0]       dcr_base_addr;

wire              speedis10100_i;
wire              speedis100_i;

wire              rx_clk_i;
wire              tx_clk_i;
wire              rx_gmii_mii_clk_i;
wire              tx_gmii_mii_clk_i;

wire              gmii_rx_clk_bufg_i;

wire  [7:0]       gmii_rxd_i;
wire              gmii_rx_dv_i;
wire              gmii_rx_er_i;
wire  [7:0]       gmii_txd_i;
wire              gmii_tx_en_i;
wire              gmii_tx_er_i;

reg   [7:0]       gmii_rxd_r;
reg               gmii_rx_dv_r;
reg               gmii_rx_er_r;
reg   [7:0]       gmii_txd_r;
reg               gmii_tx_en_r;
reg               gmii_tx_er_r;


wire  [6:0]       emac0clientrxstats;
wire              emac0clientrxstatsvld;
reg               emac0clientrxstatsvld_r;

assign dcr_base_addr = C_BASEADDR + 10'h4;

//////////////////////////////////////////////////////////////////////////////
// Instantiate TX_EMAC_PERIPH Module
//////////////////////////////////////////////////////////////////////////////
TX_EMAC_PERIPH #(
  .C_DWIDTH                   (C_DWIDTH),
  .C_LOG2REMWIDTH             (C_LOG2REMWIDTH),
  .C_TX_CONTROL_WIDTH         (C_TX_CONTROL_WIDTH),
  .C_CSUM_INS_OFFSET_WIDTH    (C_TX_CSUM_INS_OFFSET_WIDTH),
  .C_CSUM_INIT_VALUE_WIDTH    (C_TX_CSUM_INIT_VALUE_WIDTH),
  .C_CSUM_START_OFFSET_WIDTH  (C_TX_CSUM_START_OFFSET_WIDTH),
  .C_USE_SOFT_GEMAC           (0),
  .C_USE_HARD_TEMAC           (0),
  .C_USE_SOFT_TEMAC           (1),
  .C_TX_STAT_WIDTH            (32)
)
tx_emac_periph_i (
  // Transmit DMA Local Link Interface
  .DIN                  (TX_DATA),
  .REM                  (TX_REM),
  .SRC_RDY_N            (TX_SRC_RDY_N),
  .DST_RDY_N            (TX_DST_RDY_N),
  .SOF_N                (TX_SOF_N),
  .SOP_N                (TX_SOP_N),
  .EOP_N                (TX_EOP_N),
  .EOF_N                (TX_EOF_N),

  // Transmit GEMAC Interface
  .TX_DATA              (tx_data_i),
  .TX_DATA_VALID        (tx_data_valid_i),
  .TX_ACK               (tx_ack_i),
  .TX_IFG_DELAY         (tx_ifg_delay_i),
  .TX_UNDERRUN          (tx_underrun_i),
  .TX_COLLISION         (tx_collision_i),
  .TX_RETRANSMIT        (tx_retransmit_i),
  .PAUSE_REQ            (pause_req_i),
  .PAUSE_VAL            (pause_val_i),
  .TX_STATISTICS_VECTOR (tx_statistics_vector_i),
  .TX_STATISTICS_VALID  (tx_statistics_valid_i),

  // Clock and Reset
  .TX_CLK               (tx_clk_i),
  .SYS_CLK              (SYS_CLK),
  .TX_RESET             (ptx_reset),
  .SYS_RESET            (psys_reset)
);

//////////////////////////////////////////////////////////////////////////////
// Instantiate RX_EMAC_PERIPH Module
//////////////////////////////////////////////////////////////////////////////
RX_EMAC_PERIPH #(
  .C_DWIDTH         (C_DWIDTH),
  .C_LOG2REMWIDTH   (C_LOG2REMWIDTH),
  .C_USE_SOFT_GEMAC (0),
  .C_USE_HARD_TEMAC (C_USE_HARD_TEMAC),
  .C_USE_SOFT_TEMAC (C_USE_SOFT_TEMAC),
  .C_RX_STAT_WIDTH  (27)
)
rx_emac_periph_i (
  // Receive DMA Local Link Interface
  .DOUT                   (RX_DATA),
  .REM                    (RX_REM),
  .SOF_N                  (RX_SOF_N),
  .SOP_N                  (RX_SOP_N),
  .EOP_N                  (RX_EOP_N),
  .EOF_N                  (RX_EOF_N),
  .SRC_RDY_N              (RX_SRC_RDY_N),
  .DST_RDY_N              (RX_DST_RDY_N),

  // Receive EMAC Interface
  .RX_DATA                (rx_data_i),
  .RX_DATA_VALID          (rx_data_valid_i),
  .RX_GOOD_FRAME          (rx_good_frame_i),
  .RX_BAD_FRAME           (rx_bad_frame_i),
  .RX_STATISTICS_VECTOR   (rx_statistics_vector_i),
  .RX_STATISTICS_VALID    (rx_statistics_valid_i),

  // Peripheral DCR Register Interface
  .STAT_RD_DATA           (xgp_rx_stats),
  .STAT_WR_DATA           (dcr_wr_data),
  .STAT_WE                (xgp_rx_stats_we),

  // Clock and Reset
  .RX_CLK                 (rx_clk_i),
  .SYS_CLK                (SYS_CLK),
  .RX_RESET               (prx_reset),
  .SYS_RESET              (psys_reset)
);

//////////////////////////////////////////////////////////////////////////////
// Soft DCR-to-GMAC_Host Bridge
//////////////////////////////////////////////////////////////////////////////
generate
  if (C_USE_SOFT_TEMAC)
  begin : use_soft_dcr_logic
    hostInterface dcr_host_if_i (
      .dcrClk           (SYS_CLK),
      .dcrABus          (DCR_ABUS),
      .dcrWrite         (DCR_WRITE),
      .dcrRead          (DCR_READ),
      .dcrWrDBus        (DCR_WR_DBUS),
      .TIE_dcrAddr      (dcr_base_addr[9:2]),
      .dcrAck           (dcr_ack_0),
      .dcrRdDBus        (dcr_rd_dbus_0),

      .bus_reset        (sys_reset),

      .HOST_CLK         (SYS_CLK),
      .HOST_RESET       (sys_reset),
      .HOST_OPCODE      (2'b00),
      .HOST_REQ         (1'b0),
      .HOST_MIIM_SEL    (1'b0),
      .HOST_ADDR        (10'b0000000000),
      .HOST_WR_DATA     (32'b0),
      .HOST_MIIM_RDY    (),
      .HOST_RD_DATA     (),

      .DCRemacEnable    (1'b1),
      .HOST_emac1Sel    (1'b0),
      .dcr_hostDoneIR   (),

      .HOST_WR_DATAe0   (host_wr_data),
      .HOST_ADDRe0      (host_addr),
      .HOST_MIIM_SELe0  (host_miim_sel),
      .HOST_REQe0       (host_req),
      .HOST_OPCODEe0    (host_opcode),
      .HOST_AddrFilRdE0 (),
      .HOST_AddrFilWrE0 (),
      .RdDe0            (host_rd_data),
      .HOST_MIIM_RDYe0  (host_miim_rdy),
      .AddrFilRdDe0     (48'd0),
      .host_AFcamRdE0   (),

      .HOST_WR_DATAe1   (),
      .HOST_ADDRe1      (),
      .HOST_MIIM_SELe1  (),
      .HOST_REQe1       (),
      .HOST_OPCODEe1    (),
      .HOST_AddrFilRdE1 (),
      .HOST_AddrFilWrE1 (),
      .RdDe1            (32'b0),
      .HOST_MIIM_RDYe1  (1'b0),
      .AddrFilRdDe1     (48'd0),
      .host_AFcamRdE1   ()
    );
  end
endgenerate

generate
  if (C_USE_HARD_TEMAC)
  begin : use_hard_dcr_logic
    assign dcr_ack_0 = 1'b0;
    assign dcr_rd_dbus_0 = DCR_WR_DBUS;
  end
endgenerate

//////////////////////////////////////////////////////////////////////////////
// Instantiate Peripheral DCR Regs
//////////////////////////////////////////////////////////////////////////////
PERIPH_DCR_IF #(
  .C_DCR_BASE_ADDR (C_BASEADDR)
)
emac_periph_dcr_i (
  // DCR Interface
  .DCR_READ                 (DCR_READ),         // I
  .DCR_WRITE                (DCR_WRITE),        // I
  .DCR_ACK                  (dcr_ack_1),        // O
  .DCR_RD_DBUS              (dcr_rd_dbus_1),    // O [0:31]
  .DCR_WR_DBUS              (dcr_rd_dbus_0),    // I [0:31]
  .DCR_ABUS                 (DCR_ABUS),         // I [0:9]

  // Peripheral Register Interface
  .XGP_CONTROL              (xgp_control),      // O [0:31]
  .XGP_STATUS               (32'h55555555),     // I [0:31]
  .XGP_STATUS_WE            (),                 // O
  .XGP_RX_TRUNCATED_CNT     (xgp_rx_stats),     // I [0:31]
  .XGP_RX_TRUNCATED_CNT_WE  (xgp_rx_stats_we),  // O
  .DCR_WR_DATA              (dcr_wr_data),      // O [0:31]

  .CLK                      (SYS_CLK),          // I
  .RESET                    (psys_reset)        // I
);

assign DCR_RD_DBUS = dcr_rd_dbus_1;
assign DCR_ACK = dcr_ack_0 | dcr_ack_1;

always @(posedge tx_clk_i)
//always @(posedge SYS_CLK)
  if (mac_reset)
    xgp_control_bit15_r <= 1'b0;
  else
    xgp_control_bit15_r <= xgp_control[15];

assign dcr_pause_req = ~xgp_control_bit15_r & xgp_control[15];

//////////////////////////////////////////////////////////////////////////////
// Instantiate Reset Controller
//////////////////////////////////////////////////////////////////////////////
reset_control #(
  .C_RWIDTH (2)
)
reset_control_i (
  // Input Resets
  .HARD_RESET         (RESET),
  .SOFT_PERIPH_RESET  (xgp_control[0]),
  .SOFT_MAC_RESET     (xgp_control[1]),
  .SOFT_PHY_RESET     (xgp_control[2]),

  // Output Resets
  .RESET              (sys_reset),
  .PERIPH_SYS_RESET   (psys_reset),
  .PERIPH_TX_RESET    (ptx_reset),
  .PERIPH_RX_RESET    (prx_reset),
  .MAC_RESET          (mac_reset),
  .PHY_RESET_N        (PHY_RESET_N),

  // Clocks
  .SYS_CLK            (SYS_CLK),
  .TX_CLK             (tx_clk_i),
  .RX_CLK             (rx_clk_i)
);

//assign xgp_rx_stats_we = 1'b0;
//assign dcr_wr_data = 32'b0;
//
//opb_host #(
//  .C_OPB_AWIDTH (32),
//  .C_OPB_DWIDTH (32),
//  .C_BASEADDR   (C_BASEADDR),
//  .C_HIGHADDR   (C_HIGHADDR)
//)
//opb_host_i (
//  // OPB signals
//  .OPB_ABus       (OPB_ABus),
//  .OPB_BE         (OPB_BE),
//  .OPB_Clk        (OPB_Clk),
//  .OPB_DBus       (OPB_DBus),
//  .OPB_RNW        (OPB_RNW),
//  .OPB_Rst        (OPB_Rst),
//  .OPB_select     (OPB_select),
//  .OPB_seqAddr    (OPB_seqAddr),
//
//  .Sl_DBus        (Sl_DBus),
//  .Sl_errAck      (Sl_errAck),
//  .Sl_retry       (Sl_retry),
//  .Sl_toutSup     (Sl_toutSup),
//  .Sl_xferAck     (Sl_xferAck),
//
//  // Host Interface signals
//  .HOST_CLK       (host_clk),
//  .HOST_ADDR      (host_addr),
//  .HOST_OPCODE    (host_opcode),
//  .HOST_WR_DATA   (host_wr_data),
//  .HOST_RD_DATA   (host_rd_data),
//  .HOST_MIIM_SEL  (host_miim_sel),
//  .HOST_REQ       (host_req),
//  .HOST_MIIM_RDY  (host_miim_rdy),
//  .HOST_EMAC1_SEL (),
//  .PERIPH_RESET   (sw_reset),
//  .PHY_RESET      (async_phy_reset)
//);

wire emac0_mdc_i;
wire emac0_mdio_o_i;
wire emac0_mdio_t_i;
reg  mdc_r;
reg  mdio_i_r;
reg  mdio_o_r;
reg  mdio_t_r;

//////////////////////////////////////////////////////////////////////////////
// Instantiate the TEMAC LogiCORE
//////////////////////////////////////////////////////////////////////////////
generate
  if (C_USE_HARD_TEMAC)
  begin : use_hard_temac_i


    temac_embedded temac_0 (
      // Client Receiver Interface - EMAC0
      .EMAC0CLIENTRXCLIENTCLKOUT      (rx_client_clk_out_0_i),
      .CLIENTEMAC0RXCLIENTCLKIN       (rx_clk_i),
      .EMAC0CLIENTRXD                 (rx_data_i),
      .EMAC0CLIENTRXDVLD              (rx_data_valid_i),
      .EMAC0CLIENTRXDVLDMSW           (),
      .EMAC0CLIENTRXGOODFRAME         (rx_good_frame_i),
      .EMAC0CLIENTRXBADFRAME          (rx_bad_frame_i),
      .EMAC0CLIENTRXFRAMEDROP         (),
      .EMAC0CLIENTRXDVREG6            (),
      .EMAC0CLIENTRXSTATS             (emac0clientrxstats),
      .EMAC0CLIENTRXSTATSVLD          (emac0clientrxstatsvld),
      .EMAC0CLIENTRXSTATSBYTEVLD      (),

      // Client Transmitter Interface - EMAC0
      .EMAC0CLIENTTXCLIENTCLKOUT      (tx_client_clk_out_0_i),
      .CLIENTEMAC0TXCLIENTCLKIN       (tx_clk_i),
      .CLIENTEMAC0TXD                 (tx_data_i),
      .CLIENTEMAC0TXDVLD              (tx_data_valid_i),
      .CLIENTEMAC0TXDVLDMSW           (1'b0),
      .EMAC0CLIENTTXACK               (tx_ack_i),
      .CLIENTEMAC0TXFIRSTBYTE         (1'b0),
      .CLIENTEMAC0TXUNDERRUN          (tx_underrun_i),
      .EMAC0CLIENTTXCOLLISION         (tx_collision_i),
      .EMAC0CLIENTTXRETRANSMIT        (tx_retransmit_i),
      .CLIENTEMAC0TXIFGDELAY          (tx_ifg_delay_i),
      .EMAC0CLIENTTXSTATS             (),
      .EMAC0CLIENTTXSTATSVLD          (),
      .EMAC0CLIENTTXSTATSBYTEVLD      (),

      // MAC Control Interface - EMAC0
      //CHRISB//.CLIENTEMAC0PAUSEREQ            (pause_req_i),
      //CHRISB//.CLIENTEMAC0PAUSEVAL            (pause_val_i),
      .CLIENTEMAC0PAUSEREQ            (dcr_pause_req),
      .CLIENTEMAC0PAUSEVAL            (xgp_control[16:31]),

      // Clock Signal - EMAC0
      .GTX_CLK_0                      (GTX_CLK),
      .EMAC0CLIENTTXGMIIMIICLKOUT     (tx_gmii_mii_clk_out_0_i),
      .CLIENTEMAC0TXGMIIMIICLKIN      (tx_gmii_mii_clk_i),

      // GMII Interface - EMAC0
      .GMII_TXD_0                     (gmii_txd_i),
      .GMII_TX_EN_0                   (gmii_tx_en_i),
      .GMII_TX_ER_0                   (gmii_tx_er_i),
      .GMII_TX_CLK_0                  (),
      .GMII_RXD_0                     (gmii_rxd_r),
      .GMII_RX_DV_0                   (gmii_rx_dv_r),
      .GMII_RX_ER_0                   (gmii_rx_er_r),
      .GMII_RX_CLK_0                  (rx_gmii_mii_clk_i),
      .MII_TX_CLK_0                   (MII_TX_CLK),
      .GMII_COL_0                     (GMII_COL),
      .GMII_CRS_0                     (GMII_CRS),

      // MDIO Interface - EMAC0
      .MDC_0                          (emac0_mdc_i),
      .MDIO_IN_0                      (mdio_i_r),
      .MDIO_OUT_0                     (emac0_mdio_o_i),
      .MDIO_TRI_0                     (emac0_mdio_t_i),

      // DCR Interface
      .DCREMACCLK                     (DCREMACCLK),
      .DCREMACABUS                    (DCREMACABUS),
      .DCREMACREAD                    (DCREMACREAD),
      .DCREMACWRITE                   (DCREMACWRITE),
      .DCREMACDBUS                    (DCREMACDBUS),
      .EMACDCRACK                     (EMACDCRACK),
      .EMACDCRDBUS                    (EMACDCRDBUS),
      .DCREMACENABLE                  (1'b1),
      .DCRHOSTDONEIR                  (DCRHOSTDONEIR),
      .HOSTCLK                        (SYS_CLK),

      // Asynchronous Reset
      .RESET                          (mac_reset)
    );

    always @(posedge SYS_CLK)
    begin
      mdc_r <= emac0_mdc_i;
      mdio_o_r <= emac0_mdio_o_i;
      mdio_t_r <= emac0_mdio_t_i;
    end

    always @(negedge mdc_r)
    begin
      mdio_i_r <= MDIO_I;
    end

    assign MDC = mdc_r;
    assign MDIO_O = mdio_o_r;
    assign MDIO_T = mdio_t_r;

    BUFG bufg_gmii_rx_clk (.I(GMII_RX_CLK), .O(rx_gmii_mii_clk_i));
    BUFG tx_gmii_mii_clk_0_bufg (.I(tx_gmii_mii_clk_out_0_i),
            .O(tx_gmii_mii_clk_i));

    BUFG rx_client_clk_0_bufg (.I(rx_client_clk_out_0_i),.O(rx_clk_i));
    BUFG tx_client_clk_0_bufg (.I(tx_client_clk_out_0_i),.O(tx_clk_i));

    assign tx_statistics_vector_i = 0;
    assign tx_statistics_valid_i = 0;

    always @(posedge rx_clk_i)
    begin
      if (mac_reset)
        emac0clientrxstatsvld_r <= 1'b0;
      else
        emac0clientrxstatsvld_r <= emac0clientrxstatsvld;
    end

    always @(posedge rx_clk_i)
    begin
      if (mac_reset)
        rx_statistics_valid_v4emac <= 1'b0;
      else 
        rx_statistics_valid_v4emac <= 
          (emac0clientrxstatsvld_r & ~emac0clientrxstatsvld);
    end

    assign rx_statistics_valid_i = rx_statistics_valid_v4emac;

    always @(posedge rx_clk_i)
    begin
        if (mac_reset)
        rx_statistics_vector_v4emac <= 28'b0;
      else if (emac0clientrxstatsvld)
        rx_statistics_vector_v4emac <= 
                {emac0clientrxstats, rx_statistics_vector_v4emac[27:7]};
    end

    assign rx_statistics_vector_i = rx_statistics_vector_v4emac[26:0];
    
    ODDR gmii_tx_clk_ddr (
      .Q(GMII_TX_CLK),
      .D1(1'b0),
      .D2(1'b1),
      .C(tx_gmii_mii_clk_i),
      .CE(1'b1),
      .R(1'b0),
      .S(1'b0)
    );

  end
endgenerate

//////////////////////////////////////////////////////////////////////////////
// Instantiate the TEMAC LogiCORE
//////////////////////////////////////////////////////////////////////////////
generate
  if (C_USE_SOFT_TEMAC)
  begin : use_soft_temac_i
    temac temac_core(
      .reset(mac_reset),

      .emacphytxd             (gmii_txd_i),
      .emacphytxen            (gmii_tx_en_i),
      .emacphytxer            (gmii_tx_er_i),
      .phyemaccrs             (GMII_CRS),
      .phyemaccol             (GMII_COL),
      .phyemacrxd             (gmii_rxd_r),
      .phyemacrxdv            (gmii_rx_dv_r),
      .phyemacrxer            (gmii_rx_er_r),
      .emacphymclkout         (MDC),
      .emacphymdtri           (MDIO_T),
      .emacphymdout           (MDIO_O),
      .phyemacmdin            (MDIO_I),

      .clientemactxd          (tx_data_i),
      .clientemactxdvld       (tx_data_valid_i),
      .emacclienttxack        (tx_ack_i),
      .clientemactxunderrun   (tx_underrun_i),
      .emacclienttxcollision  (tx_collision_i),
      .emacclienttxretransmit (tx_retransmit_i),
      .clientemactxifgdelay   (tx_ifg_delay_i),
      .clientemacpausereq     (pause_req_i),
      .clientemacpauseval     (pause_val_i),

      .emacclientrxd          (rx_data_i),
      .emacclientrxdvld       (rx_data_valid_i),
      .emacclientrxgoodframe  (rx_good_frame_i),
      .emacclientrxbadframe   (rx_bad_frame_i),

      .emacclienttxstats      (tx_statistics_vector_i),
      .emacclienttxstatsvld   (tx_statistics_valid_i),

      .emacclientrxstats      (rx_statistics_vector_i),
      .emacclientrxstatsvld   (rx_statistics_valid_i),
      .tieemacunicastaddr     (48'h050403020100), // TODO: do we need this??

      .txcoreclk              (tx_clk_i),
      .rxcoreclk              (rx_clk_i),
      .txgmiimiiclk           (tx_gmii_mii_clk_i),
      .rxgmiimiiclk           (rx_gmii_mii_clk_i),
      .speedis100             (speedis100_i),
      .speedis10100           (speedis10100_i),

      .hostclk                (host_clk),
      .hostopcode             (host_opcode),
      .hostreq                (host_req),
      .hostmiimsel            (host_miim_sel),
      .hostaddr               (host_addr),
      .hostwrdata             (host_wr_data),
      .hostmiimrdy            (host_miim_rdy),
      .hostrddata             (host_rd_data),

      .corehassgmii           (1'b0)
    );
  end
endgenerate

//////////////////////////////////////////////////////////////////////////////
// TEMAC LogiCORE GMII Interface Logic
//////////////////////////////////////////////////////////////////////////////
generate
  if (C_USE_SOFT_TEMAC && C_USE_GMII)
  begin : use_soft_temac_gmii_i

    clk_gen clock_i (
      .reset(RESET), // TODO: which reset should I use here???
      .speed_is_10_100(speedis10100_i),
      .speed_is_100(speedis100_i),
      .rx_clk(gmii_rx_clk_bufg_i),
      .clk(GTX_CLK),
      .mii_tx_clk(MII_TX_CLK),
      .rx_core_clk(rx_clk_i),
      .rx_gmii_mii_clk(rx_gmii_mii_clk_i),
      .tx_gmii_mii_clk(tx_gmii_mii_clk_i),
      .tx_core_clk(tx_clk_i)
    );

    FDDRRSE gmii_tx_clk_ddr (
      .Q(GMII_TX_CLK),
      .D0(1'b0),
      .D1(1'b1),
      .C0(tx_gmii_mii_clk_i),
      .C1(~tx_gmii_mii_clk_i),
      .CE(1'b1),
      .R(1'b0),
      .S(1'b0)
    );

    BUFG bufg_gmii_rx_clk (.I(GMII_RX_CLK), .O(gmii_rx_clk_bufg_i));

  end
endgenerate

// Instantiate GMII Logic
generate
  if (C_USE_GMII)
  begin : use_gmii_regs_i
    always @(posedge tx_gmii_mii_clk_i or posedge mac_reset)
    begin
      if (mac_reset == 1'b1) begin
        gmii_tx_en_r <= 1'b0;
        gmii_tx_er_r <= 1'b0;
        gmii_txd_r   <= 8'h00;
      end
      else begin
        gmii_tx_en_r <= gmii_tx_en_i;
        gmii_tx_er_r <= gmii_tx_er_i;
        gmii_txd_r   <= gmii_txd_i;
      end
    end

    assign GMII_TX_EN = gmii_tx_en_r;
    assign GMII_TX_ER = gmii_tx_er_r;
    assign GMII_TXD   = gmii_txd_r;

    always @(posedge rx_gmii_mii_clk_i or posedge mac_reset)
      if (mac_reset == 1'b1) begin
        gmii_rx_dv_r <= 1'b0;
        gmii_rx_er_r <= 1'b0;
        gmii_rxd_r   <= 8'h00;
  	  end
      else begin
        gmii_rx_dv_r <= gmii_rx_dv_i;
        gmii_rx_er_r <= gmii_rx_er_i;
        gmii_rxd_r   <= gmii_rxd_i;
  	  end

    assign gmii_rx_dv_i = GMII_RX_DV;
    assign gmii_rx_er_i = GMII_RX_ER;
    assign gmii_rxd_i   = GMII_RXD;
  end
endgenerate

//generate
//  if (1) begin : chipcope_insert_0
//    wire [35:0] icon_control0;
//    wire [35:0] trig0;

//    icon icon_0 (
//      .control0 (icon_control0)
//    );
//
//    ila ila_0 (
//      .control(icon_control0),
//      .clk(rx_clk_i),
//      .trig0(trig0)
//    );
//
//    assign trig0 = {
//      mdio_i_r, emac0_mdio_o_i,
//      emac0_mdio_t_i, emac0_mdio_t_i,
//      rx_statistics_valid_i, rx_statistics_valid_i,
//      tx_data_valid_i, tx_ack_i,
//      rx_statistics_vector_i
//    };
//


//    assign trig0 = {
//      gmii_rx_er_r, gmii_rx_er_r, gmii_rx_er_r, gmii_rx_er_r,
//      gmii_rx_dv_r, gmii_rx_dv_r, gmii_rx_dv_r, gmii_rx_dv_r,
//      gmii_rxd_r[7], gmii_rxd_r[6], gmii_rxd_r[5], gmii_rxd_r[4],
//      gmii_rxd_r[3], gmii_rxd_r[2], gmii_rxd_r[1], gmii_rxd_r[0]
//    };

//  end
//endgenerate

endmodule

//module ila
//  (
//    control,
//    clk,
//    trig0
//  );
//  input [35:0] control;
//  input clk;
//  input [35:0] trig0;
//endmodule

//module icon
//  (
//      control0
//  );
//  output [35:0] control0;
//endmodule
