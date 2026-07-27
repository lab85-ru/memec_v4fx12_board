//-----------------------------------------------------------------------------
// system.v
//-----------------------------------------------------------------------------

module system
  (
    sys_clk_in,
    sys_rst_in,
    uart_RX,
    uart_TX,
    gtx_clk,
    phy_rst_n,
    gmii_col,
    gmii_crs,
    gmii_rx_clk,
    gmii_rx_dv,
    gmii_rx_er,
    gmii_rxd,
    mii_tx_clk,
    gmii_tx_clk,
    gmii_tx_en,
    gmii_tx_er,
    gmii_txd,
    mdc,
    mdio,
    fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin,
    fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin,
    fpga_0_DDR_CLK_FB
  );
  input sys_clk_in;
  input sys_rst_in;
  input uart_RX;
  output uart_TX;
  input gtx_clk;
  output phy_rst_n;
  input gmii_col;
  input gmii_crs;
  input gmii_rx_clk;
  input gmii_rx_dv;
  input gmii_rx_er;
  input [7:0] gmii_rxd;
  input mii_tx_clk;
  output gmii_tx_clk;
  output gmii_tx_en;
  output gmii_tx_er;
  output [7:0] gmii_txd;
  output mdc;
  inout mdio;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin;
  output [0:12] fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin;
  output [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin;
  output fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin;
  output [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin;
  inout [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin;
  inout [0:15] fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin;
  input fpga_0_DDR_CLK_FB;

  // Internal signals

  wire C405RSTCHIPRESETREQ;
  wire C405RSTCORERESETREQ;
  wire C405RSTSYSRESETREQ;
  wire RSTC405RESETCHIP;
  wire RSTC405RESETCORE;
  wire RSTC405RESETSYS;
  wire clk_90_n_s;
  wire clk_90_s;
  wire dcm_0_FB;
  wire dcm_0_lock;
  wire dcm_1_FB;
  wire dcm_1_lock;
  wire dcm_2_FB;
  wire dcm_2_lock;
  wire [0:9] dcr_0_DCR_ABus;
  wire dcr_0_DCR_Ack;
  wire [0:31] dcr_0_DCR_M_DBus;
  wire [0:0] dcr_0_DCR_Read;
  wire [0:31] dcr_0_DCR_Sl_DBus;
  wire [0:0] dcr_0_DCR_Write;
  wire [0:9] dcr_0_M_dcrABus;
  wire [0:31] dcr_0_M_dcrDBus;
  wire dcr_0_M_dcrRead;
  wire dcr_0_M_dcrWrite;
  wire [0:0] dcr_0_Sl_dcrAck;
  wire [0:31] dcr_0_Sl_dcrDBus;
  wire ddr_clk_90_n_s;
  wire ddr_clk_90_s;
  wire ddr_feedback_s;
  wire [8:9] emacdcr_DCREMACABUS;
  wire emacdcr_DCREMACCLK;
  wire [0:31] emacdcr_DCREMACDBUS;
  wire emacdcr_DCREMACREAD;
  wire emacdcr_DCREMACWRITE;
  wire emacdcr_EMACDCRACK;
  wire [0:31] emacdcr_EMACDCRDBUS;
  wire [0:12] fpga_0_DDR_SDRAM_32Mx16_DDR_Addr;
  wire [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr;
  wire fpga_0_DDR_SDRAM_32Mx16_DDR_CASn;
  wire [0:0] fpga_0_DDR_SDRAM_32Mx16_DDR_CKE;
  wire [0:0] fpga_0_DDR_SDRAM_32Mx16_DDR_CSn;
  wire [0:0] fpga_0_DDR_SDRAM_32Mx16_DDR_Clk;
  wire [0:0] fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn;
  wire [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_DM;
  wire [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_I;
  wire [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_O;
  wire [0:1] fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_T;
  wire [0:15] fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I;
  wire [0:15] fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O;
  wire [0:15] fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T;
  wire fpga_0_DDR_SDRAM_32Mx16_DDR_RASn;
  wire fpga_0_DDR_SDRAM_32Mx16_DDR_WEn;
  wire [31:0] gmac_to_plb_LL_D;
  wire gmac_to_plb_LL_Dst_Rdy;
  wire gmac_to_plb_LL_EOF;
  wire gmac_to_plb_LL_EOP;
  wire [3:0] gmac_to_plb_LL_Rem;
  wire gmac_to_plb_LL_SOF;
  wire gmac_to_plb_LL_SOP;
  wire gmac_to_plb_LL_Src_Rdy;
  wire gmii_col_IBUF;
  wire gmii_crs_IBUF;
  wire gmii_rx_clk_IBUF;
  wire gmii_rx_dv_IBUF;
  wire gmii_rx_er_IBUF;
  wire [7:0] gmii_rxd_IBUF;
  wire gmii_tx_clk_OBUF;
  wire gmii_tx_en_OBUF;
  wire gmii_tx_er_OBUF;
  wire [7:0] gmii_txd_OBUF;
  wire gtx_clk_BUFGP;
  wire jtagppc_0_0_C405JTGTDO;
  wire jtagppc_0_0_JTGC405TCK;
  wire jtagppc_0_0_JTGC405TDI;
  wire jtagppc_0_0_JTGC405TMS;
  wire jtagppc_0_0_JTGC405TRSTNEG;
  wire mdc_OBUF;
  wire mdio_I;
  wire mdio_O;
  wire mdio_T;
  wire mii_tx_clk_BUFGP;
  wire net_gnd0;
  wire [0:0] net_gnd1;
  wire [0:9] net_gnd10;
  wire [0:2] net_gnd3;
  wire [0:31] net_gnd32;
  wire [0:3] net_gnd4;
  wire [0:63] net_gnd64;
  wire [0:7] net_gnd8;
  wire net_vcc0;
  wire [0:0] net_vcc1;
  wire [0:31] opb_v20_0_M_ABus;
  wire [0:3] opb_v20_0_M_BE;
  wire [0:31] opb_v20_0_M_DBus;
  wire [0:0] opb_v20_0_M_RNW;
  wire [0:0] opb_v20_0_M_busLock;
  wire [0:0] opb_v20_0_M_request;
  wire [0:0] opb_v20_0_M_select;
  wire [0:0] opb_v20_0_M_seqAddr;
  wire [0:31] opb_v20_0_OPB_ABus;
  wire [0:3] opb_v20_0_OPB_BE;
  wire [0:31] opb_v20_0_OPB_DBus;
  wire [0:0] opb_v20_0_OPB_MGrant;
  wire opb_v20_0_OPB_RNW;
  wire opb_v20_0_OPB_Rst;
  wire opb_v20_0_OPB_errAck;
  wire opb_v20_0_OPB_retry;
  wire opb_v20_0_OPB_select;
  wire opb_v20_0_OPB_seqAddr;
  wire opb_v20_0_OPB_timeout;
  wire opb_v20_0_OPB_xferAck;
  wire [0:31] opb_v20_0_Sl_DBus;
  wire [0:0] opb_v20_0_Sl_errAck;
  wire [0:0] opb_v20_0_Sl_retry;
  wire [0:0] opb_v20_0_Sl_toutSup;
  wire [0:0] opb_v20_0_Sl_xferAck;
  wire phy_rst_n_OBUF;
  wire [0:63] plb_M_ABus;
  wire [0:15] plb_M_BE;
  wire [0:3] plb_M_MSize;
  wire [0:1] plb_M_RNW;
  wire [0:1] plb_M_abort;
  wire [0:1] plb_M_busLock;
  wire [0:1] plb_M_compress;
  wire [0:1] plb_M_guarded;
  wire [0:1] plb_M_lockErr;
  wire [0:1] plb_M_ordered;
  wire [0:3] plb_M_priority;
  wire [0:1] plb_M_rdBurst;
  wire [0:1] plb_M_request;
  wire [0:7] plb_M_size;
  wire [0:5] plb_M_type;
  wire [0:1] plb_M_wrBurst;
  wire [0:127] plb_M_wrDBus;
  wire [0:3] plb_PLB2OPB_rearb;
  wire [0:31] plb_PLB_ABus;
  wire [0:7] plb_PLB_BE;
  wire [0:1] plb_PLB_MAddrAck;
  wire [0:1] plb_PLB_MBusy;
  wire [0:1] plb_PLB_MErr;
  wire [0:1] plb_PLB_MRdBTerm;
  wire [0:1] plb_PLB_MRdDAck;
  wire [0:127] plb_PLB_MRdDBus;
  wire [0:7] plb_PLB_MRdWdAddr;
  wire [0:1] plb_PLB_MRearbitrate;
  wire [0:3] plb_PLB_MSSize;
  wire [0:1] plb_PLB_MSize;
  wire [0:1] plb_PLB_MWrBTerm;
  wire [0:1] plb_PLB_MWrDAck;
  wire plb_PLB_PAValid;
  wire plb_PLB_RNW;
  wire plb_PLB_Rst;
  wire plb_PLB_SAValid;
  wire [0:1] plb_PLB_SMBusy;
  wire [0:1] plb_PLB_SMErr;
  wire plb_PLB_abort;
  wire plb_PLB_busLock;
  wire plb_PLB_compress;
  wire plb_PLB_guarded;
  wire plb_PLB_lockErr;
  wire [0:0] plb_PLB_masterID;
  wire plb_PLB_ordered;
  wire [0:1] plb_PLB_pendPri;
  wire plb_PLB_pendReq;
  wire plb_PLB_rdBurst;
  wire plb_PLB_rdPrim;
  wire [0:1] plb_PLB_reqPri;
  wire [0:3] plb_PLB_size;
  wire [0:2] plb_PLB_type;
  wire plb_PLB_wrBurst;
  wire [0:63] plb_PLB_wrDBus;
  wire plb_PLB_wrPrim;
  wire [0:7] plb_Sl_MBusy;
  wire [0:7] plb_Sl_MErr;
  wire [0:7] plb_Sl_SSize;
  wire [0:3] plb_Sl_addrAck;
  wire [0:3] plb_Sl_rdBTerm;
  wire [0:3] plb_Sl_rdComp;
  wire [0:3] plb_Sl_rdDAck;
  wire [0:255] plb_Sl_rdDBus;
  wire [0:15] plb_Sl_rdWdAddr;
  wire [0:3] plb_Sl_rearbitrate;
  wire [0:3] plb_Sl_wait;
  wire [0:3] plb_Sl_wrBTerm;
  wire [0:3] plb_Sl_wrComp;
  wire [0:3] plb_Sl_wrDAck;
  wire [0:31] plb_bram_if_cntlr_1_port_BRAM_Addr;
  wire plb_bram_if_cntlr_1_port_BRAM_Clk;
  wire [0:63] plb_bram_if_cntlr_1_port_BRAM_Din;
  wire [0:63] plb_bram_if_cntlr_1_port_BRAM_Dout;
  wire plb_bram_if_cntlr_1_port_BRAM_EN;
  wire plb_bram_if_cntlr_1_port_BRAM_Rst;
  wire [0:7] plb_bram_if_cntlr_1_port_BRAM_WEN;
  wire [31:0] plb_to_gmac_LL_D;
  wire plb_to_gmac_LL_Dst_Rdy;
  wire plb_to_gmac_LL_EOF;
  wire plb_to_gmac_LL_EOP;
  wire [3:0] plb_to_gmac_LL_Rem;
  wire plb_to_gmac_LL_SOF;
  wire plb_to_gmac_LL_SOP;
  wire plb_to_gmac_LL_Src_Rdy;
  wire sys_clk_in_IBUF;
  wire sys_clk_n_s;
  wire sys_clk_s;
  wire [0:0] sys_reset;
  wire sys_rst_in_IBUF;
  wire uart_RX_IBUF;
  wire uart_TX_OBUF;

  // Internal assignments

  assign plb_PLB2OPB_rearb[0:0] = 1'b0;
  assign plb_PLB2OPB_rearb[1:1] = 1'b0;
  assign plb_PLB2OPB_rearb[2:2] = 1'b0;
  assign net_gnd0 = 1'b0;
  assign net_gnd1[0:0] = 1'b0;
  assign net_gnd10[0:9] = 10'b0000000000;
  assign net_gnd3[0:2] = 3'b000;
  assign net_gnd32[0:31] = 32'b00000000000000000000000000000000;
  assign net_gnd4[0:3] = 4'b0000;
  assign net_gnd64[0:63] = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  assign net_gnd8[0:7] = 8'b00000000;
  assign net_vcc0 = 1'b1;
  assign net_vcc1[0:0] = 1'b1;

  ll_temac_0_wrapper
    ll_temac_0 (
      .SYS_CLK ( sys_clk_s ),
      .RESET ( sys_reset[0] ),
      .DCR_READ ( dcr_0_DCR_Read[0] ),
      .DCR_WRITE ( dcr_0_DCR_Write[0] ),
      .DCR_ACK ( dcr_0_Sl_dcrAck[0] ),
      .DCR_RD_DBUS ( dcr_0_Sl_dcrDBus ),
      .DCR_WR_DBUS ( dcr_0_DCR_Sl_DBus ),
      .DCR_ABUS ( dcr_0_DCR_ABus ),
      .DCREMACABUS ( emacdcr_DCREMACABUS ),
      .DCREMACCLK ( emacdcr_DCREMACCLK ),
      .DCREMACDBUS ( emacdcr_DCREMACDBUS ),
      .DCREMACREAD ( emacdcr_DCREMACREAD ),
      .DCREMACWRITE ( emacdcr_DCREMACWRITE ),
      .EMACDCRACK ( emacdcr_EMACDCRACK ),
      .EMACDCRDBUS ( emacdcr_EMACDCRDBUS ),
      .TX_DATA ( plb_to_gmac_LL_D ),
      .TX_REM ( plb_to_gmac_LL_Rem ),
      .TX_SOF_N ( plb_to_gmac_LL_SOF ),
      .TX_EOF_N ( plb_to_gmac_LL_EOF ),
      .TX_SOP_N ( plb_to_gmac_LL_SOP ),
      .TX_EOP_N ( plb_to_gmac_LL_EOP ),
      .TX_SRC_RDY_N ( plb_to_gmac_LL_Src_Rdy ),
      .TX_DST_RDY_N ( plb_to_gmac_LL_Dst_Rdy ),
      .RX_DATA ( gmac_to_plb_LL_D ),
      .RX_REM ( gmac_to_plb_LL_Rem ),
      .RX_SOF_N ( gmac_to_plb_LL_SOF ),
      .RX_EOF_N ( gmac_to_plb_LL_EOF ),
      .RX_SOP_N ( gmac_to_plb_LL_SOP ),
      .RX_EOP_N ( gmac_to_plb_LL_EOP ),
      .RX_SRC_RDY_N ( gmac_to_plb_LL_Src_Rdy ),
      .RX_DST_RDY_N ( gmac_to_plb_LL_Dst_Rdy ),
      .REFCLK ( net_gnd0 ),
      .REFCLK2 ( net_gnd0 ),
      .BREFCLK ( net_gnd0 ),
      .BREFCLK2 ( net_gnd0 ),
      .REFCLKSEL ( net_gnd0 ),
      .USERCLK ( net_gnd0 ),
      .USERCLK2 ( net_gnd0 ),
      .DCM_LOCKED ( net_gnd0 ),
      .TXP (  ),
      .TXN (  ),
      .RXP ( net_gnd0 ),
      .RXN ( net_gnd0 ),
      .GTX_CLK ( gtx_clk_BUFGP ),
      .GMII_COL ( gmii_col_IBUF ),
      .GMII_CRS ( gmii_crs_IBUF ),
      .GMII_TXD ( gmii_txd_OBUF ),
      .GMII_TX_EN ( gmii_tx_en_OBUF ),
      .GMII_TX_ER ( gmii_tx_er_OBUF ),
      .GMII_TX_CLK ( gmii_tx_clk_OBUF ),
      .MII_TX_CLK ( mii_tx_clk_BUFGP ),
      .GMII_RXD ( gmii_rxd_IBUF ),
      .GMII_RX_DV ( gmii_rx_dv_IBUF ),
      .GMII_RX_ER ( gmii_rx_er_IBUF ),
      .GMII_RX_CLK ( gmii_rx_clk_IBUF ),
      .PHY_RESET_N ( phy_rst_n_OBUF ),
      .RGMII_TXD (  ),
      .RGMII_TX_CTL (  ),
      .RGMII_TXC (  ),
      .RGMII_RXD ( net_gnd0 ),
      .RGMII_RX_CTL ( net_gnd0 ),
      .RGMII_RXC ( net_gnd0 ),
      .MDC ( mdc_OBUF ),
      .DCRHOSTDONEIR (  ),
      .MDIO_I ( mdio_I ),
      .MDIO_O ( mdio_O ),
      .MDIO_T ( mdio_T )
    );

  plb_ll_if_0_wrapper
    plb_ll_if_0 (
      .PLB_Clk ( sys_clk_s ),
      .PLB_Rst ( plb_PLB_Rst ),
      .Sl_addrAck ( plb_Sl_addrAck[0] ),
      .Sl_MErr ( plb_Sl_MErr[0:1] ),
      .Sl_MBusy ( plb_Sl_MBusy[0:1] ),
      .Sl_rdBTerm ( plb_Sl_rdBTerm[0] ),
      .Sl_rdComp ( plb_Sl_rdComp[0] ),
      .Sl_rdDAck ( plb_Sl_rdDAck[0] ),
      .Sl_rdDBus ( plb_Sl_rdDBus[0:63] ),
      .Sl_rdWdAddr ( plb_Sl_rdWdAddr[0:3] ),
      .Sl_rearbitrate ( plb_Sl_rearbitrate[0] ),
      .Sl_SSize ( plb_Sl_SSize[0:1] ),
      .Sl_wait ( plb_Sl_wait[0] ),
      .Sl_wrBTerm ( plb_Sl_wrBTerm[0] ),
      .Sl_wrComp ( plb_Sl_wrComp[0] ),
      .Sl_wrDAck ( plb_Sl_wrDAck[0] ),
      .PLB_ABus ( plb_PLB_ABus ),
      .PLB_BE ( plb_PLB_BE ),
      .PLB_PAValid ( plb_PLB_PAValid ),
      .PLB_RNW ( plb_PLB_RNW ),
      .PLB_abort ( plb_PLB_abort ),
      .PLB_busLock ( plb_PLB_busLock ),
      .PLB_compress ( plb_PLB_compress ),
      .PLB_guarded ( plb_PLB_guarded ),
      .PLB_lockErr ( plb_PLB_lockErr ),
      .PLB_masterID ( plb_PLB_masterID[0:0] ),
      .PLB_MSize ( plb_PLB_MSize ),
      .PLB_ordered ( plb_PLB_ordered ),
      .PLB_pendPri ( plb_PLB_pendPri ),
      .PLB_pendReq ( plb_PLB_pendReq ),
      .PLB_reqPri ( plb_PLB_reqPri ),
      .PLB_size ( plb_PLB_size ),
      .PLB_type ( plb_PLB_type ),
      .PLB_rdPrim ( plb_PLB_rdPrim ),
      .PLB_SAValid ( plb_PLB_SAValid ),
      .PLB_wrPrim ( plb_PLB_wrPrim ),
      .PLB_wrBurst ( plb_PLB_wrBurst ),
      .PLB_wrDBus ( plb_PLB_wrDBus ),
      .PLB_rdBurst ( plb_PLB_rdBurst ),
      .ll_tx_data ( plb_to_gmac_LL_D ),
      .ll_tx_rem ( plb_to_gmac_LL_Rem ),
      .ll_tx_sof_n ( plb_to_gmac_LL_SOF ),
      .ll_tx_eof_n ( plb_to_gmac_LL_EOF ),
      .ll_tx_sop_n ( plb_to_gmac_LL_SOP ),
      .ll_tx_eop_n ( plb_to_gmac_LL_EOP ),
      .ll_tx_src_rdy_n ( plb_to_gmac_LL_Src_Rdy ),
      .ll_tx_dst_rdy_n ( plb_to_gmac_LL_Dst_Rdy ),
      .ll_rx_data ( gmac_to_plb_LL_D ),
      .ll_rx_rem ( gmac_to_plb_LL_Rem ),
      .ll_rx_sof_n ( gmac_to_plb_LL_SOF ),
      .ll_rx_eof_n ( gmac_to_plb_LL_EOF ),
      .ll_rx_sop_n ( gmac_to_plb_LL_SOP ),
      .ll_rx_eop_n ( gmac_to_plb_LL_EOP ),
      .ll_rx_src_rdy_n ( gmac_to_plb_LL_Src_Rdy ),
      .ll_rx_dst_rdy_n ( gmac_to_plb_LL_Dst_Rdy )
    );

  dcr_0_wrapper
    dcr_0 (
      .M_dcrABus ( dcr_0_M_dcrABus ),
      .M_dcrDBus ( dcr_0_M_dcrDBus ),
      .M_dcrRead ( dcr_0_M_dcrRead ),
      .M_dcrWrite ( dcr_0_M_dcrWrite ),
      .DCR_M_DBus ( dcr_0_DCR_M_DBus ),
      .DCR_Ack ( dcr_0_DCR_Ack ),
      .DCR_ABus ( dcr_0_DCR_ABus ),
      .DCR_Sl_DBus ( dcr_0_DCR_Sl_DBus ),
      .DCR_Read ( dcr_0_DCR_Read[0:0] ),
      .DCR_Write ( dcr_0_DCR_Write[0:0] ),
      .Sl_dcrDBus ( dcr_0_Sl_dcrDBus ),
      .Sl_dcrAck ( dcr_0_Sl_dcrAck[0:0] )
    );

  dcm_0_wrapper
    dcm_0 (
      .RST ( net_gnd0 ),
      .CLKIN ( sys_clk_in_IBUF ),
      .CLKFB ( dcm_0_FB ),
      .PSEN ( net_gnd0 ),
      .PSINCDEC ( net_gnd0 ),
      .PSCLK ( net_gnd0 ),
      .DSSEN ( net_gnd0 ),
      .CLK0 ( dcm_0_FB ),
      .CLK90 (  ),
      .CLK180 (  ),
      .CLK270 (  ),
      .CLKDV (  ),
      .CLK2X (  ),
      .CLK2X180 (  ),
      .CLKFX ( sys_clk_s ),
      .CLKFX180 (  ),
      .STATUS (  ),
      .LOCKED ( dcm_0_lock ),
      .PSDONE (  )
    );

  dcm_1_wrapper
    dcm_1 (
      .RST ( dcm_0_lock ),
      .CLKIN ( sys_clk_s ),
      .CLKFB ( dcm_1_FB ),
      .PSEN ( net_gnd0 ),
      .PSINCDEC ( net_gnd0 ),
      .PSCLK ( net_gnd0 ),
      .DSSEN ( net_gnd0 ),
      .CLK0 ( dcm_1_FB ),
      .CLK90 ( clk_90_s ),
      .CLK180 ( sys_clk_n_s ),
      .CLK270 ( clk_90_n_s ),
      .CLKDV (  ),
      .CLK2X (  ),
      .CLK2X180 (  ),
      .CLKFX (  ),
      .CLKFX180 (  ),
      .STATUS (  ),
      .LOCKED ( dcm_1_lock ),
      .PSDONE (  )
    );

  dcm_2_wrapper
    dcm_2 (
      .RST ( dcm_1_lock ),
      .CLKIN ( ddr_feedback_s ),
      .CLKFB ( dcm_2_FB ),
      .PSEN ( net_gnd0 ),
      .PSINCDEC ( net_gnd0 ),
      .PSCLK ( net_gnd0 ),
      .DSSEN ( net_gnd0 ),
      .CLK0 ( dcm_2_FB ),
      .CLK90 ( ddr_clk_90_s ),
      .CLK180 (  ),
      .CLK270 ( ddr_clk_90_n_s ),
      .CLKDV (  ),
      .CLK2X (  ),
      .CLK2X180 (  ),
      .CLKFX (  ),
      .CLKFX180 (  ),
      .STATUS (  ),
      .LOCKED ( dcm_2_lock ),
      .PSDONE (  )
    );

  ppc405_0_wrapper
    ppc405_0 (
      .C405CPMCORESLEEPREQ (  ),
      .C405CPMMSRCE (  ),
      .C405CPMMSREE (  ),
      .C405CPMTIMERIRQ (  ),
      .C405CPMTIMERRESETREQ (  ),
      .C405XXXMACHINECHECK (  ),
      .CPMC405CLOCK ( sys_clk_s ),
      .CPMC405CORECLKINACTIVE ( net_gnd0 ),
      .CPMC405CPUCLKEN ( net_vcc0 ),
      .CPMC405JTAGCLKEN ( net_vcc0 ),
      .CPMC405TIMERCLKEN ( net_vcc0 ),
      .CPMC405TIMERTICK ( net_vcc0 ),
      .MCBCPUCLKEN ( net_vcc0 ),
      .MCBTIMEREN ( net_vcc0 ),
      .MCPPCRST ( net_vcc0 ),
      .PLBCLK ( sys_clk_s ),
      .CPMDCRCLK ( sys_clk_s ),
      .CPMFCMCLK ( net_vcc0 ),
      .C405RSTCHIPRESETREQ ( C405RSTCHIPRESETREQ ),
      .C405RSTCORERESETREQ ( C405RSTCORERESETREQ ),
      .C405RSTSYSRESETREQ ( C405RSTSYSRESETREQ ),
      .RSTC405RESETCHIP ( RSTC405RESETCHIP ),
      .RSTC405RESETCORE ( RSTC405RESETCORE ),
      .RSTC405RESETSYS ( RSTC405RESETSYS ),
      .APUFCMDECODED (  ),
      .APUFCMDECUDI (  ),
      .APUFCMDECUDIVALID (  ),
      .APUFCMENDIAN (  ),
      .APUFCMFLUSH (  ),
      .APUFCMINSTRUCTION (  ),
      .APUFCMINSTRVALID (  ),
      .APUFCMLOADBYTEEN (  ),
      .APUFCMLOADDATA (  ),
      .APUFCMLOADDVALID (  ),
      .APUFCMOPERANDVALID (  ),
      .APUFCMRADATA (  ),
      .APUFCMRBDATA (  ),
      .APUFCMWRITEBACKOK (  ),
      .APUFCMXERCA (  ),
      .FCMAPUCR ( net_gnd4 ),
      .FCMAPUDCDCREN ( net_gnd0 ),
      .FCMAPUDCDFORCEALIGN ( net_gnd0 ),
      .FCMAPUDCDFORCEBESTEERING ( net_gnd0 ),
      .FCMAPUDCDFPUOP ( net_gnd0 ),
      .FCMAPUDCDGPRWRITE ( net_gnd0 ),
      .FCMAPUDCDLDSTBYTE ( net_gnd0 ),
      .FCMAPUDCDLDSTDW ( net_gnd0 ),
      .FCMAPUDCDLDSTHW ( net_gnd0 ),
      .FCMAPUDCDLDSTQW ( net_gnd0 ),
      .FCMAPUDCDLDSTWD ( net_gnd0 ),
      .FCMAPUDCDLOAD ( net_gnd0 ),
      .FCMAPUDCDPRIVOP ( net_gnd0 ),
      .FCMAPUDCDRAEN ( net_gnd0 ),
      .FCMAPUDCDRBEN ( net_gnd0 ),
      .FCMAPUDCDSTORE ( net_gnd0 ),
      .FCMAPUDCDTRAPBE ( net_gnd0 ),
      .FCMAPUDCDTRAPLE ( net_gnd0 ),
      .FCMAPUDCDUPDATE ( net_gnd0 ),
      .FCMAPUDCDXERCAEN ( net_gnd0 ),
      .FCMAPUDCDXEROVEN ( net_gnd0 ),
      .FCMAPUDECODEBUSY ( net_gnd0 ),
      .FCMAPUDONE ( net_gnd0 ),
      .FCMAPUEXCEPTION ( net_gnd0 ),
      .FCMAPUEXEBLOCKINGMCO ( net_gnd0 ),
      .FCMAPUEXECRFIELD ( net_gnd3 ),
      .FCMAPUEXENONBLOCKINGMCO ( net_gnd0 ),
      .FCMAPUINSTRACK ( net_gnd0 ),
      .FCMAPULOADWAIT ( net_gnd0 ),
      .FCMAPURESULT ( net_gnd32 ),
      .FCMAPURESULTVALID ( net_gnd0 ),
      .FCMAPUSLEEPNOTREADY ( net_gnd0 ),
      .FCMAPUXERCA ( net_gnd0 ),
      .FCMAPUXEROV ( net_gnd0 ),
      .C405PLBICUABUS ( plb_M_ABus[32:63] ),
      .C405PLBICUBE ( plb_M_BE[8:15] ),
      .C405PLBICURNW ( plb_M_RNW[1] ),
      .C405PLBICUABORT ( plb_M_abort[1] ),
      .C405PLBICUBUSLOCK ( plb_M_busLock[1] ),
      .C405PLBICUU0ATTR ( plb_M_compress[1] ),
      .C405PLBICUGUARDED ( plb_M_guarded[1] ),
      .C405PLBICULOCKERR ( plb_M_lockErr[1] ),
      .C405PLBICUMSIZE ( plb_M_MSize[2:3] ),
      .C405PLBICUORDERED ( plb_M_ordered[1] ),
      .C405PLBICUPRIORITY ( plb_M_priority[2:3] ),
      .C405PLBICURDBURST ( plb_M_rdBurst[1] ),
      .C405PLBICUREQUEST ( plb_M_request[1] ),
      .C405PLBICUSIZE ( plb_M_size[4:7] ),
      .C405PLBICUTYPE ( plb_M_type[3:5] ),
      .C405PLBICUWRBURST ( plb_M_wrBurst[1] ),
      .C405PLBICUWRDBUS ( plb_M_wrDBus[64:127] ),
      .C405PLBICUCACHEABLE (  ),
      .PLBC405ICUADDRACK ( plb_PLB_MAddrAck[1] ),
      .PLBC405ICUBUSY ( plb_PLB_MBusy[1] ),
      .PLBC405ICUERR ( plb_PLB_MErr[1] ),
      .PLBC405ICURDBTERM ( plb_PLB_MRdBTerm[1] ),
      .PLBC405ICURDDACK ( plb_PLB_MRdDAck[1] ),
      .PLBC405ICURDDBUS ( plb_PLB_MRdDBus[64:127] ),
      .PLBC405ICURDWDADDR ( plb_PLB_MRdWdAddr[4:7] ),
      .PLBC405ICUREARBITRATE ( plb_PLB_MRearbitrate[1] ),
      .PLBC405ICUWRBTERM ( plb_PLB_MWrBTerm[1] ),
      .PLBC405ICUWRDACK ( plb_PLB_MWrDAck[1] ),
      .PLBC405ICUSSIZE ( plb_PLB_MSSize[2:3] ),
      .PLBC405ICUSERR ( plb_PLB_SMErr[1] ),
      .PLBC405ICUSBUSYS ( plb_PLB_SMBusy[1] ),
      .C405PLBDCUABUS ( plb_M_ABus[0:31] ),
      .C405PLBDCUBE ( plb_M_BE[0:7] ),
      .C405PLBDCURNW ( plb_M_RNW[0] ),
      .C405PLBDCUABORT ( plb_M_abort[0] ),
      .C405PLBDCUBUSLOCK ( plb_M_busLock[0] ),
      .C405PLBDCUU0ATTR ( plb_M_compress[0] ),
      .C405PLBDCUGUARDED ( plb_M_guarded[0] ),
      .C405PLBDCULOCKERR ( plb_M_lockErr[0] ),
      .C405PLBDCUMSIZE ( plb_M_MSize[0:1] ),
      .C405PLBDCUORDERED ( plb_M_ordered[0] ),
      .C405PLBDCUPRIORITY ( plb_M_priority[0:1] ),
      .C405PLBDCURDBURST ( plb_M_rdBurst[0] ),
      .C405PLBDCUREQUEST ( plb_M_request[0] ),
      .C405PLBDCUSIZE ( plb_M_size[0:3] ),
      .C405PLBDCUTYPE ( plb_M_type[0:2] ),
      .C405PLBDCUWRBURST ( plb_M_wrBurst[0] ),
      .C405PLBDCUWRDBUS ( plb_M_wrDBus[0:63] ),
      .C405PLBDCUCACHEABLE (  ),
      .C405PLBDCUWRITETHRU (  ),
      .PLBC405DCUADDRACK ( plb_PLB_MAddrAck[0] ),
      .PLBC405DCUBUSY ( plb_PLB_MBusy[0] ),
      .PLBC405DCUERR ( plb_PLB_MErr[0] ),
      .PLBC405DCURDBTERM ( plb_PLB_MRdBTerm[0] ),
      .PLBC405DCURDDACK ( plb_PLB_MRdDAck[0] ),
      .PLBC405DCURDDBUS ( plb_PLB_MRdDBus[0:63] ),
      .PLBC405DCURDWDADDR ( plb_PLB_MRdWdAddr[0:3] ),
      .PLBC405DCUREARBITRATE ( plb_PLB_MRearbitrate[0] ),
      .PLBC405DCUWRBTERM ( plb_PLB_MWrBTerm[0] ),
      .PLBC405DCUWRDACK ( plb_PLB_MWrDAck[0] ),
      .PLBC405DCUSSIZE ( plb_PLB_MSSize[0:1] ),
      .PLBC405DCUSERR ( plb_PLB_SMErr[0] ),
      .PLBC405DCUSBUSYS ( plb_PLB_SMBusy[0] ),
      .BRAMDSOCMCLK ( net_vcc0 ),
      .BRAMDSOCMRDDBUS ( net_gnd32 ),
      .DSARCVALUE ( net_gnd8 ),
      .DSCNTLVALUE ( net_gnd8 ),
      .DSOCMBRAMABUS (  ),
      .DSOCMBRAMBYTEWRITE (  ),
      .DSOCMBRAMEN (  ),
      .DSOCMBRAMWRDBUS (  ),
      .DSOCMBUSY (  ),
      .DSOCMRDADDRVALID (  ),
      .DSOCMWRADDRVALID (  ),
      .DSOCMRWCOMPLETE ( net_gnd0 ),
      .BRAMISOCMCLK ( net_vcc0 ),
      .BRAMISOCMRDDBUS ( net_gnd64 ),
      .BRAMISOCMDCRRDDBUS ( net_gnd32 ),
      .ISARCVALUE ( net_gnd8 ),
      .ISCNTLVALUE ( net_gnd8 ),
      .ISOCMBRAMEN (  ),
      .ISOCMBRAMEVENWRITEEN (  ),
      .ISOCMBRAMODDWRITEEN (  ),
      .ISOCMBRAMRDABUS (  ),
      .ISOCMBRAMWRABUS (  ),
      .ISOCMBRAMWRDBUS (  ),
      .ISOCMDCRBRAMEVENEN (  ),
      .ISOCMDCRBRAMODDEN (  ),
      .ISOCMDCRBRAMRDSELECT (  ),
      .DCREMACABUS ( emacdcr_DCREMACABUS ),
      .DCREMACCLK ( emacdcr_DCREMACCLK ),
      .DCREMACDBUS ( emacdcr_DCREMACDBUS ),
      .DCREMACENABLER (  ),
      .DCREMACREAD ( emacdcr_DCREMACREAD ),
      .DCREMACWRITE ( emacdcr_DCREMACWRITE ),
      .EMACDCRACK ( emacdcr_EMACDCRACK ),
      .EMACDCRDBUS ( emacdcr_EMACDCRDBUS ),
      .EXTDCRABUS ( dcr_0_M_dcrABus ),
      .EXTDCRDBUSOUT ( dcr_0_M_dcrDBus ),
      .EXTDCRREAD ( dcr_0_M_dcrRead ),
      .EXTDCRWRITE ( dcr_0_M_dcrWrite ),
      .EXTDCRACK ( dcr_0_DCR_Ack ),
      .EXTDCRDBUSIN ( dcr_0_DCR_M_DBus ),
      .EICC405CRITINPUTIRQ ( net_gnd0 ),
      .EICC405EXTINPUTIRQ ( net_gnd0 ),
      .C405JTGCAPTUREDR (  ),
      .C405JTGEXTEST (  ),
      .C405JTGPGMOUT (  ),
      .C405JTGSHIFTDR (  ),
      .C405JTGTDO ( jtagppc_0_0_C405JTGTDO ),
      .C405JTGTDOEN (  ),
      .C405JTGUPDATEDR (  ),
      .MCBJTAGEN ( net_vcc0 ),
      .JTGC405BNDSCANTDO ( net_gnd0 ),
      .JTGC405TCK ( jtagppc_0_0_JTGC405TCK ),
      .JTGC405TDI ( jtagppc_0_0_JTGC405TDI ),
      .JTGC405TMS ( jtagppc_0_0_JTGC405TMS ),
      .JTGC405TRSTNEG ( jtagppc_0_0_JTGC405TRSTNEG ),
      .C405DBGMSRWE (  ),
      .C405DBGSTOPACK (  ),
      .C405DBGWBCOMPLETE (  ),
      .C405DBGWBFULL (  ),
      .C405DBGWBIAR (  ),
      .DBGC405DEBUGHALT ( net_gnd0 ),
      .DBGC405EXTBUSHOLDACK ( net_gnd0 ),
      .DBGC405UNCONDDEBUGEVENT ( net_gnd0 ),
      .C405DBGLOADDATAONAPUDBUS (  ),
      .C405TRCCYCLE (  ),
      .C405TRCEVENEXECUTIONSTATUS (  ),
      .C405TRCODDEXECUTIONSTATUS (  ),
      .C405TRCTRACESTATUS (  ),
      .C405TRCTRIGGEREVENTOUT (  ),
      .C405TRCTRIGGEREVENTTYPE (  ),
      .TRCC405TRACEDISABLE ( net_gnd0 ),
      .TRCC405TRIGGEREVENTIN ( net_gnd0 )
    );

  jtagppc_0_wrapper
    jtagppc_0 (
      .TRSTNEG ( net_vcc0 ),
      .HALTNEG0 ( net_vcc0 ),
      .DBGC405DEBUGHALT0 (  ),
      .HALTNEG1 ( net_vcc0 ),
      .DBGC405DEBUGHALT1 (  ),
      .C405JTGTDO0 ( jtagppc_0_0_C405JTGTDO ),
      .C405JTGTDOEN0 ( net_gnd0 ),
      .JTGC405TCK0 ( jtagppc_0_0_JTGC405TCK ),
      .JTGC405TDI0 ( jtagppc_0_0_JTGC405TDI ),
      .JTGC405TMS0 ( jtagppc_0_0_JTGC405TMS ),
      .JTGC405TRSTNEG0 ( jtagppc_0_0_JTGC405TRSTNEG ),
      .C405JTGTDO1 ( net_gnd0 ),
      .C405JTGTDOEN1 ( net_gnd0 ),
      .JTGC405TCK1 (  ),
      .JTGC405TDI1 (  ),
      .JTGC405TMS1 (  ),
      .JTGC405TRSTNEG1 (  )
    );

  proc_sys_reset_0_wrapper
    proc_sys_reset_0 (
      .Slowest_sync_clk ( sys_clk_s ),
      .Ext_Reset_In ( sys_rst_in_IBUF ),
      .Aux_Reset_In ( net_gnd0 ),
      .Core_Reset_Req ( C405RSTCORERESETREQ ),
      .Chip_Reset_Req ( C405RSTCHIPRESETREQ ),
      .System_Reset_Req ( C405RSTSYSRESETREQ ),
      .Dcm_locked ( dcm_2_lock ),
      .Rstc405resetcore ( RSTC405RESETCORE ),
      .Rstc405resetchip ( RSTC405RESETCHIP ),
      .Rstc405resetsys ( RSTC405RESETSYS ),
      .Bus_Struct_Reset ( sys_reset[0:0] ),
      .Peripheral_Reset (  )
    );

  plb_wrapper
    plb (
      .PLB_Clk ( sys_clk_s ),
      .SYS_Rst ( sys_reset[0] ),
      .PLB_Rst ( plb_PLB_Rst ),
      .PLB_dcrAck (  ),
      .PLB_dcrDBus (  ),
      .DCR_ABus ( net_gnd10 ),
      .DCR_DBus ( net_gnd32 ),
      .DCR_Read ( net_gnd0 ),
      .DCR_Write ( net_gnd0 ),
      .M_ABus ( plb_M_ABus ),
      .M_BE ( plb_M_BE ),
      .M_RNW ( plb_M_RNW ),
      .M_abort ( plb_M_abort ),
      .M_busLock ( plb_M_busLock ),
      .M_compress ( plb_M_compress ),
      .M_guarded ( plb_M_guarded ),
      .M_lockErr ( plb_M_lockErr ),
      .M_MSize ( plb_M_MSize ),
      .M_ordered ( plb_M_ordered ),
      .M_priority ( plb_M_priority ),
      .M_rdBurst ( plb_M_rdBurst ),
      .M_request ( plb_M_request ),
      .M_size ( plb_M_size ),
      .M_type ( plb_M_type ),
      .M_wrBurst ( plb_M_wrBurst ),
      .M_wrDBus ( plb_M_wrDBus ),
      .Sl_addrAck ( plb_Sl_addrAck ),
      .Sl_MErr ( plb_Sl_MErr ),
      .Sl_MBusy ( plb_Sl_MBusy ),
      .Sl_rdBTerm ( plb_Sl_rdBTerm ),
      .Sl_rdComp ( plb_Sl_rdComp ),
      .Sl_rdDAck ( plb_Sl_rdDAck ),
      .Sl_rdDBus ( plb_Sl_rdDBus ),
      .Sl_rdWdAddr ( plb_Sl_rdWdAddr ),
      .Sl_rearbitrate ( plb_Sl_rearbitrate ),
      .Sl_SSize ( plb_Sl_SSize ),
      .Sl_wait ( plb_Sl_wait ),
      .Sl_wrBTerm ( plb_Sl_wrBTerm ),
      .Sl_wrComp ( plb_Sl_wrComp ),
      .Sl_wrDAck ( plb_Sl_wrDAck ),
      .PLB_ABus ( plb_PLB_ABus ),
      .PLB_BE ( plb_PLB_BE ),
      .PLB_MAddrAck ( plb_PLB_MAddrAck ),
      .PLB_MBusy ( plb_PLB_MBusy ),
      .PLB_MErr ( plb_PLB_MErr ),
      .PLB_MRdBTerm ( plb_PLB_MRdBTerm ),
      .PLB_MRdDAck ( plb_PLB_MRdDAck ),
      .PLB_MRdDBus ( plb_PLB_MRdDBus ),
      .PLB_MRdWdAddr ( plb_PLB_MRdWdAddr ),
      .PLB_MRearbitrate ( plb_PLB_MRearbitrate ),
      .PLB_MWrBTerm ( plb_PLB_MWrBTerm ),
      .PLB_MWrDAck ( plb_PLB_MWrDAck ),
      .PLB_MSSize ( plb_PLB_MSSize ),
      .PLB_PAValid ( plb_PLB_PAValid ),
      .PLB_RNW ( plb_PLB_RNW ),
      .PLB_SAValid ( plb_PLB_SAValid ),
      .PLB_abort ( plb_PLB_abort ),
      .PLB_busLock ( plb_PLB_busLock ),
      .PLB_compress ( plb_PLB_compress ),
      .PLB_guarded ( plb_PLB_guarded ),
      .PLB_lockErr ( plb_PLB_lockErr ),
      .PLB_masterID ( plb_PLB_masterID[0:0] ),
      .PLB_MSize ( plb_PLB_MSize ),
      .PLB_ordered ( plb_PLB_ordered ),
      .PLB_pendPri ( plb_PLB_pendPri ),
      .PLB_pendReq ( plb_PLB_pendReq ),
      .PLB_rdBurst ( plb_PLB_rdBurst ),
      .PLB_rdPrim ( plb_PLB_rdPrim ),
      .PLB_reqPri ( plb_PLB_reqPri ),
      .PLB_size ( plb_PLB_size ),
      .PLB_type ( plb_PLB_type ),
      .PLB_wrBurst ( plb_PLB_wrBurst ),
      .PLB_wrDBus ( plb_PLB_wrDBus ),
      .PLB_wrPrim ( plb_PLB_wrPrim ),
      .PLB_SaddrAck (  ),
      .PLB_SMErr ( plb_PLB_SMErr ),
      .PLB_SMBusy ( plb_PLB_SMBusy ),
      .PLB_SrdBTerm (  ),
      .PLB_SrdComp (  ),
      .PLB_SrdDAck (  ),
      .PLB_SrdDBus (  ),
      .PLB_SrdWdAddr (  ),
      .PLB_Srearbitrate (  ),
      .PLB_Sssize (  ),
      .PLB_Swait (  ),
      .PLB_SwrBTerm (  ),
      .PLB_SwrComp (  ),
      .PLB_SwrDAck (  ),
      .PLB2OPB_rearb ( plb_PLB2OPB_rearb ),
      .ArbAddrVldReg (  ),
      .Bus_Error_Det (  )
    );

  rs232_wrapper
    rs232 (
      .PLB_Clk ( sys_clk_s ),
      .PLB_ABus ( plb_PLB_ABus ),
      .PLB_PAValid ( plb_PLB_PAValid ),
      .PLB_SAValid ( plb_PLB_SAValid ),
      .PLB_rdPrim ( plb_PLB_rdPrim ),
      .PLB_wrPrim ( plb_PLB_wrPrim ),
      .PLB_masterID ( plb_PLB_masterID[0:0] ),
      .PLB_abort ( plb_PLB_abort ),
      .PLB_busLock ( plb_PLB_busLock ),
      .PLB_RNW ( plb_PLB_RNW ),
      .PLB_BE ( plb_PLB_BE ),
      .PLB_MSize ( plb_PLB_MSize ),
      .PLB_size ( plb_PLB_size ),
      .PLB_TYPE ( plb_PLB_type ),
      .PLB_compress ( plb_PLB_compress ),
      .PLB_guarded ( plb_PLB_guarded ),
      .PLB_ordered ( plb_PLB_ordered ),
      .PLB_lockErr ( plb_PLB_lockErr ),
      .PLB_wrDBus ( plb_PLB_wrDBus ),
      .PLB_wrBurst ( plb_PLB_wrBurst ),
      .PLB_rdBurst ( plb_PLB_rdBurst ),
      .PLB_pendReq ( plb_PLB_pendReq ),
      .PLB_pendPri ( plb_PLB_pendPri ),
      .PLB_reqPri ( plb_PLB_reqPri ),
      .Sl_addrAck ( plb_Sl_addrAck[1] ),
      .Sl_SSize ( plb_Sl_SSize[2:3] ),
      .Sl_wait ( plb_Sl_wait[1] ),
      .Sl_rearbitrate ( plb_Sl_rearbitrate[1] ),
      .Sl_wrDAck ( plb_Sl_wrDAck[1] ),
      .Sl_wrComp ( plb_Sl_wrComp[1] ),
      .Sl_wrBTerm ( plb_Sl_wrBTerm[1] ),
      .Sl_rdDBus ( plb_Sl_rdDBus[64:127] ),
      .Sl_rdWdAddr ( plb_Sl_rdWdAddr[4:7] ),
      .Sl_rdDAck ( plb_Sl_rdDAck[1] ),
      .Sl_rdComp ( plb_Sl_rdComp[1] ),
      .Sl_rdBTerm ( plb_Sl_rdBTerm[1] ),
      .Sl_MBusy ( plb_Sl_MBusy[2:3] ),
      .Sl_MErr ( plb_Sl_MErr[2:3] ),
      .PLB_Rst ( plb_PLB_Rst ),
      .Freeze ( net_gnd0 ),
      .baudoutN (  ),
      .ctsN ( net_gnd0 ),
      .dcdN ( net_vcc0 ),
      .ddis (  ),
      .dsrN ( net_vcc0 ),
      .dtrN (  ),
      .out1N (  ),
      .out2N (  ),
      .rclk ( net_gnd0 ),
      .riN ( net_vcc0 ),
      .rtsN (  ),
      .rxrdyN (  ),
      .sin ( uart_RX_IBUF ),
      .sout ( uart_TX_OBUF ),
      .txrdyN (  ),
      .xin ( net_gnd0 ),
      .xout (  ),
      .IP2INTC_Irpt (  )
    );

  plb_bram_if_cntlr_1_wrapper
    plb_bram_if_cntlr_1 (
      .plb_clk ( sys_clk_s ),
      .plb_rst ( plb_PLB_Rst ),
      .plb_abort ( plb_PLB_abort ),
      .plb_abus ( plb_PLB_ABus ),
      .plb_be ( plb_PLB_BE ),
      .plb_buslock ( plb_PLB_busLock ),
      .plb_compress ( plb_PLB_compress ),
      .plb_guarded ( plb_PLB_guarded ),
      .plb_lockerr ( plb_PLB_lockErr ),
      .plb_masterid ( plb_PLB_masterID[0:0] ),
      .plb_msize ( plb_PLB_MSize ),
      .plb_ordered ( plb_PLB_ordered ),
      .plb_pavalid ( plb_PLB_PAValid ),
      .plb_rnw ( plb_PLB_RNW ),
      .plb_size ( plb_PLB_size ),
      .plb_type ( plb_PLB_type ),
      .sl_addrack ( plb_Sl_addrAck[2] ),
      .sl_mbusy ( plb_Sl_MBusy[4:5] ),
      .sl_merr ( plb_Sl_MErr[4:5] ),
      .sl_rearbitrate ( plb_Sl_rearbitrate[2] ),
      .sl_ssize ( plb_Sl_SSize[4:5] ),
      .sl_wait ( plb_Sl_wait[2] ),
      .plb_rdprim ( plb_PLB_rdPrim ),
      .plb_savalid ( plb_PLB_SAValid ),
      .plb_wrprim ( plb_PLB_wrPrim ),
      .plb_wrburst ( plb_PLB_wrBurst ),
      .plb_wrdbus ( plb_PLB_wrDBus ),
      .sl_wrbterm ( plb_Sl_wrBTerm[2] ),
      .sl_wrcomp ( plb_Sl_wrComp[2] ),
      .sl_wrdack ( plb_Sl_wrDAck[2] ),
      .plb_rdburst ( plb_PLB_rdBurst ),
      .sl_rdbterm ( plb_Sl_rdBTerm[2] ),
      .sl_rdcomp ( plb_Sl_rdComp[2] ),
      .sl_rddack ( plb_Sl_rdDAck[2] ),
      .sl_rddbus ( plb_Sl_rdDBus[128:191] ),
      .sl_rdwdaddr ( plb_Sl_rdWdAddr[8:11] ),
      .plb_pendreq ( plb_PLB_pendReq ),
      .plb_pendpri ( plb_PLB_pendPri ),
      .plb_reqpri ( plb_PLB_reqPri ),
      .bram_rst ( plb_bram_if_cntlr_1_port_BRAM_Rst ),
      .bram_clk ( plb_bram_if_cntlr_1_port_BRAM_Clk ),
      .bram_en ( plb_bram_if_cntlr_1_port_BRAM_EN ),
      .bram_wen ( plb_bram_if_cntlr_1_port_BRAM_WEN ),
      .bram_addr ( plb_bram_if_cntlr_1_port_BRAM_Addr ),
      .bram_din ( plb_bram_if_cntlr_1_port_BRAM_Din ),
      .bram_dout ( plb_bram_if_cntlr_1_port_BRAM_Dout )
    );

  plb_bram_if_cntlr_1_bram_wrapper
    plb_bram_if_cntlr_1_bram (
      .BRAM_Rst_A ( plb_bram_if_cntlr_1_port_BRAM_Rst ),
      .BRAM_Clk_A ( plb_bram_if_cntlr_1_port_BRAM_Clk ),
      .BRAM_EN_A ( plb_bram_if_cntlr_1_port_BRAM_EN ),
      .BRAM_WEN_A ( plb_bram_if_cntlr_1_port_BRAM_WEN ),
      .BRAM_Addr_A ( plb_bram_if_cntlr_1_port_BRAM_Addr ),
      .BRAM_Din_A ( plb_bram_if_cntlr_1_port_BRAM_Din ),
      .BRAM_Dout_A ( plb_bram_if_cntlr_1_port_BRAM_Dout ),
      .BRAM_Rst_B ( net_gnd0 ),
      .BRAM_Clk_B ( net_gnd0 ),
      .BRAM_EN_B ( net_gnd0 ),
      .BRAM_WEN_B ( net_gnd8 ),
      .BRAM_Addr_B ( net_gnd32 ),
      .BRAM_Din_B (  ),
      .BRAM_Dout_B ( net_gnd64 )
    );

  ddr_sdram_32mx16_wrapper
    ddr_sdram_32mx16 (
      .OPB_ABus ( opb_v20_0_OPB_ABus ),
      .OPB_DBus ( opb_v20_0_OPB_DBus ),
      .Sln_DBus ( opb_v20_0_Sl_DBus ),
      .OPB_select ( opb_v20_0_OPB_select ),
      .OPB_RNW ( opb_v20_0_OPB_RNW ),
      .OPB_seqAddr ( opb_v20_0_OPB_seqAddr ),
      .OPB_BE ( opb_v20_0_OPB_BE ),
      .Sln_xferAck ( opb_v20_0_Sl_xferAck[0] ),
      .Sln_errAck ( opb_v20_0_Sl_errAck[0] ),
      .Sln_toutSup ( opb_v20_0_Sl_toutSup[0] ),
      .Sln_retry ( opb_v20_0_Sl_retry[0] ),
      .DDR_Clk ( fpga_0_DDR_SDRAM_32Mx16_DDR_Clk[0:0] ),
      .DDR_Clkn ( fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn[0:0] ),
      .DDR_CKE ( fpga_0_DDR_SDRAM_32Mx16_DDR_CKE[0:0] ),
      .DDR_CSn ( fpga_0_DDR_SDRAM_32Mx16_DDR_CSn[0:0] ),
      .DDR_RASn ( fpga_0_DDR_SDRAM_32Mx16_DDR_RASn ),
      .DDR_CASn ( fpga_0_DDR_SDRAM_32Mx16_DDR_CASn ),
      .DDR_WEn ( fpga_0_DDR_SDRAM_32Mx16_DDR_WEn ),
      .DDR_DM ( fpga_0_DDR_SDRAM_32Mx16_DDR_DM ),
      .DDR_BankAddr ( fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr ),
      .DDR_Addr ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr ),
      .DDR_Init_done (  ),
      .OPB_Clk ( sys_clk_s ),
      .OPB_Clk_n ( sys_clk_n_s ),
      .Clk90_in ( clk_90_s ),
      .Clk90_in_n ( clk_90_n_s ),
      .DDR_Clk90_in ( ddr_clk_90_s ),
      .DDR_Clk90_in_n ( ddr_clk_90_n_s ),
      .OPB_Rst ( opb_v20_0_OPB_Rst ),
      .DDR_DQ_I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I ),
      .DDR_DQ_O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O ),
      .DDR_DQ_T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T ),
      .DDR_DQS_I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_I ),
      .DDR_DQS_O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_O ),
      .DDR_DQS_T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_T )
    );

  plb2opb_bridge_0_wrapper
    plb2opb_bridge_0 (
      .PLB_Clk ( sys_clk_s ),
      .OPB_Clk ( sys_clk_s ),
      .PLB_Rst ( plb_PLB_Rst ),
      .OPB_Rst ( opb_v20_0_OPB_Rst ),
      .Bus_Error_Det (  ),
      .BGI_Trans_Abort (  ),
      .BGO_dcrAck (  ),
      .BGO_dcrDBus (  ),
      .DCR_ABus ( net_gnd10 ),
      .DCR_DBus ( net_gnd32 ),
      .DCR_Read ( net_gnd0 ),
      .DCR_Write ( net_gnd0 ),
      .BGO_addrAck ( plb_Sl_addrAck[3] ),
      .BGO_MErr ( plb_Sl_MErr[6:7] ),
      .BGO_MBusy ( plb_Sl_MBusy[6:7] ),
      .BGO_rdBTerm ( plb_Sl_rdBTerm[3] ),
      .BGO_rdComp ( plb_Sl_rdComp[3] ),
      .BGO_rdDAck ( plb_Sl_rdDAck[3] ),
      .BGO_rdDBus ( plb_Sl_rdDBus[192:255] ),
      .BGO_rdWdAddr ( plb_Sl_rdWdAddr[12:15] ),
      .BGO_rearbitrate ( plb_Sl_rearbitrate[3] ),
      .BGO_SSize ( plb_Sl_SSize[6:7] ),
      .BGO_wait ( plb_Sl_wait[3] ),
      .BGO_wrBTerm ( plb_Sl_wrBTerm[3] ),
      .BGO_wrComp ( plb_Sl_wrComp[3] ),
      .BGO_wrDAck ( plb_Sl_wrDAck[3] ),
      .PLB_abort ( plb_PLB_abort ),
      .PLB_ABus ( plb_PLB_ABus ),
      .PLB_BE ( plb_PLB_BE ),
      .PLB_busLock ( plb_PLB_busLock ),
      .PLB_compress ( plb_PLB_compress ),
      .PLB_guarded ( plb_PLB_guarded ),
      .PLB_lockErr ( plb_PLB_lockErr ),
      .PLB_masterID ( plb_PLB_masterID[0:0] ),
      .PLB_MSize ( plb_PLB_MSize ),
      .PLB_ordered ( plb_PLB_ordered ),
      .PLB_PAValid ( plb_PLB_PAValid ),
      .PLB_rdBurst ( plb_PLB_rdBurst ),
      .PLB_rdPrim ( plb_PLB_rdPrim ),
      .PLB_RNW ( plb_PLB_RNW ),
      .PLB_SAValid ( plb_PLB_SAValid ),
      .PLB_size ( plb_PLB_size ),
      .PLB_type ( plb_PLB_type ),
      .PLB_wrBurst ( plb_PLB_wrBurst ),
      .PLB_wrDBus ( plb_PLB_wrDBus ),
      .PLB_wrPrim ( plb_PLB_wrPrim ),
      .PLB2OPB_rearb ( plb_PLB2OPB_rearb[3] ),
      .BGO_ABus ( opb_v20_0_M_ABus ),
      .BGO_BE ( opb_v20_0_M_BE ),
      .BGO_busLock ( opb_v20_0_M_busLock[0] ),
      .BGO_DBus ( opb_v20_0_M_DBus ),
      .BGO_request ( opb_v20_0_M_request[0] ),
      .BGO_RNW ( opb_v20_0_M_RNW[0] ),
      .BGO_select ( opb_v20_0_M_select[0] ),
      .BGO_seqAddr ( opb_v20_0_M_seqAddr[0] ),
      .OPB_DBus ( opb_v20_0_OPB_DBus ),
      .OPB_errAck ( opb_v20_0_OPB_errAck ),
      .OPB_MnGrant ( opb_v20_0_OPB_MGrant[0] ),
      .OPB_retry ( opb_v20_0_OPB_retry ),
      .OPB_timeout ( opb_v20_0_OPB_timeout ),
      .OPB_xferAck ( opb_v20_0_OPB_xferAck )
    );

  opb_v20_0_wrapper
    opb_v20_0 (
      .OPB_Clk ( sys_clk_s ),
      .OPB_Rst ( opb_v20_0_OPB_Rst ),
      .SYS_Rst ( sys_reset[0] ),
      .Debug_SYS_Rst ( net_gnd0 ),
      .WDT_Rst ( net_gnd0 ),
      .M_ABus ( opb_v20_0_M_ABus ),
      .M_BE ( opb_v20_0_M_BE ),
      .M_beXfer ( net_gnd1[0:0] ),
      .M_busLock ( opb_v20_0_M_busLock[0:0] ),
      .M_DBus ( opb_v20_0_M_DBus ),
      .M_DBusEn ( net_gnd1[0:0] ),
      .M_DBusEn32_63 ( net_vcc1[0:0] ),
      .M_dwXfer ( net_gnd1[0:0] ),
      .M_fwXfer ( net_gnd1[0:0] ),
      .M_hwXfer ( net_gnd1[0:0] ),
      .M_request ( opb_v20_0_M_request[0:0] ),
      .M_RNW ( opb_v20_0_M_RNW[0:0] ),
      .M_select ( opb_v20_0_M_select[0:0] ),
      .M_seqAddr ( opb_v20_0_M_seqAddr[0:0] ),
      .Sl_beAck ( net_gnd1[0:0] ),
      .Sl_DBus ( opb_v20_0_Sl_DBus ),
      .Sl_DBusEn ( net_vcc1[0:0] ),
      .Sl_DBusEn32_63 ( net_vcc1[0:0] ),
      .Sl_errAck ( opb_v20_0_Sl_errAck[0:0] ),
      .Sl_dwAck ( net_gnd1[0:0] ),
      .Sl_fwAck ( net_gnd1[0:0] ),
      .Sl_hwAck ( net_gnd1[0:0] ),
      .Sl_retry ( opb_v20_0_Sl_retry[0:0] ),
      .Sl_toutSup ( opb_v20_0_Sl_toutSup[0:0] ),
      .Sl_xferAck ( opb_v20_0_Sl_xferAck[0:0] ),
      .OPB_MRequest (  ),
      .OPB_ABus ( opb_v20_0_OPB_ABus ),
      .OPB_BE ( opb_v20_0_OPB_BE ),
      .OPB_beXfer (  ),
      .OPB_beAck (  ),
      .OPB_busLock (  ),
      .OPB_rdDBus (  ),
      .OPB_wrDBus (  ),
      .OPB_DBus ( opb_v20_0_OPB_DBus ),
      .OPB_errAck ( opb_v20_0_OPB_errAck ),
      .OPB_dwAck (  ),
      .OPB_dwXfer (  ),
      .OPB_fwAck (  ),
      .OPB_fwXfer (  ),
      .OPB_hwAck (  ),
      .OPB_hwXfer (  ),
      .OPB_MGrant ( opb_v20_0_OPB_MGrant[0:0] ),
      .OPB_pendReq (  ),
      .OPB_retry ( opb_v20_0_OPB_retry ),
      .OPB_RNW ( opb_v20_0_OPB_RNW ),
      .OPB_select ( opb_v20_0_OPB_select ),
      .OPB_seqAddr ( opb_v20_0_OPB_seqAddr ),
      .OPB_timeout ( opb_v20_0_OPB_timeout ),
      .OPB_toutSup (  ),
      .OPB_xferAck ( opb_v20_0_OPB_xferAck )
    );

  IBUF
    ibuf_0 (
      .I ( sys_clk_in ),
      .O ( sys_clk_in_IBUF )
    );

  IBUF
    ibuf_1 (
      .I ( sys_rst_in ),
      .O ( sys_rst_in_IBUF )
    );

  IBUF
    ibuf_2 (
      .I ( uart_RX ),
      .O ( uart_RX_IBUF )
    );

  OBUF
    obuf_3 (
      .I ( uart_TX_OBUF ),
      .O ( uart_TX )
    );

  BUFGP
    bufgp_4 (
      .I ( gtx_clk ),
      .O ( gtx_clk_BUFGP )
    );

  OBUF
    obuf_5 (
      .I ( phy_rst_n_OBUF ),
      .O ( phy_rst_n )
    );

  IBUF
    ibuf_6 (
      .I ( gmii_col ),
      .O ( gmii_col_IBUF )
    );

  IBUF
    ibuf_7 (
      .I ( gmii_crs ),
      .O ( gmii_crs_IBUF )
    );

  IBUF
    ibuf_8 (
      .I ( gmii_rx_clk ),
      .O ( gmii_rx_clk_IBUF )
    );

  IBUF
    ibuf_9 (
      .I ( gmii_rx_dv ),
      .O ( gmii_rx_dv_IBUF )
    );

  IBUF
    ibuf_10 (
      .I ( gmii_rx_er ),
      .O ( gmii_rx_er_IBUF )
    );

  IBUF
    ibuf_11 (
      .I ( gmii_rxd[7] ),
      .O ( gmii_rxd_IBUF[7] )
    );

  IBUF
    ibuf_12 (
      .I ( gmii_rxd[6] ),
      .O ( gmii_rxd_IBUF[6] )
    );

  IBUF
    ibuf_13 (
      .I ( gmii_rxd[5] ),
      .O ( gmii_rxd_IBUF[5] )
    );

  IBUF
    ibuf_14 (
      .I ( gmii_rxd[4] ),
      .O ( gmii_rxd_IBUF[4] )
    );

  IBUF
    ibuf_15 (
      .I ( gmii_rxd[3] ),
      .O ( gmii_rxd_IBUF[3] )
    );

  IBUF
    ibuf_16 (
      .I ( gmii_rxd[2] ),
      .O ( gmii_rxd_IBUF[2] )
    );

  IBUF
    ibuf_17 (
      .I ( gmii_rxd[1] ),
      .O ( gmii_rxd_IBUF[1] )
    );

  IBUF
    ibuf_18 (
      .I ( gmii_rxd[0] ),
      .O ( gmii_rxd_IBUF[0] )
    );

  BUFGP
    bufgp_19 (
      .I ( mii_tx_clk ),
      .O ( mii_tx_clk_BUFGP )
    );

  OBUF
    obuf_20 (
      .I ( gmii_tx_clk_OBUF ),
      .O ( gmii_tx_clk )
    );

  OBUF
    obuf_21 (
      .I ( gmii_tx_en_OBUF ),
      .O ( gmii_tx_en )
    );

  OBUF
    obuf_22 (
      .I ( gmii_tx_er_OBUF ),
      .O ( gmii_tx_er )
    );

  OBUF
    obuf_23 (
      .I ( gmii_txd_OBUF[7] ),
      .O ( gmii_txd[7] )
    );

  OBUF
    obuf_24 (
      .I ( gmii_txd_OBUF[6] ),
      .O ( gmii_txd[6] )
    );

  OBUF
    obuf_25 (
      .I ( gmii_txd_OBUF[5] ),
      .O ( gmii_txd[5] )
    );

  OBUF
    obuf_26 (
      .I ( gmii_txd_OBUF[4] ),
      .O ( gmii_txd[4] )
    );

  OBUF
    obuf_27 (
      .I ( gmii_txd_OBUF[3] ),
      .O ( gmii_txd[3] )
    );

  OBUF
    obuf_28 (
      .I ( gmii_txd_OBUF[2] ),
      .O ( gmii_txd[2] )
    );

  OBUF
    obuf_29 (
      .I ( gmii_txd_OBUF[1] ),
      .O ( gmii_txd[1] )
    );

  OBUF
    obuf_30 (
      .I ( gmii_txd_OBUF[0] ),
      .O ( gmii_txd[0] )
    );

  OBUF
    obuf_31 (
      .I ( mdc_OBUF ),
      .O ( mdc )
    );

  IOBUF
    iobuf_32 (
      .I ( mdio_O ),
      .IO ( mdio ),
      .O ( mdio_I ),
      .T ( mdio_T )
    );

  OBUF
    obuf_33 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Clk[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin )
    );

  OBUF
    obuf_34 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin )
    );

  OBUF
    obuf_35 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[0] )
    );

  OBUF
    obuf_36 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[1] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[1] )
    );

  OBUF
    obuf_37 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[2] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[2] )
    );

  OBUF
    obuf_38 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[3] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[3] )
    );

  OBUF
    obuf_39 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[4] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[4] )
    );

  OBUF
    obuf_40 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[5] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[5] )
    );

  OBUF
    obuf_41 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[6] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[6] )
    );

  OBUF
    obuf_42 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[7] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[7] )
    );

  OBUF
    obuf_43 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[8] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[8] )
    );

  OBUF
    obuf_44 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[9] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[9] )
    );

  OBUF
    obuf_45 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[10] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[10] )
    );

  OBUF
    obuf_46 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[11] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[11] )
    );

  OBUF
    obuf_47 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr[12] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin[12] )
    );

  OBUF
    obuf_48 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin[0] )
    );

  OBUF
    obuf_49 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr[1] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin[1] )
    );

  OBUF
    obuf_50 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_CASn ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin )
    );

  OBUF
    obuf_51 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_CKE[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin )
    );

  OBUF
    obuf_52 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_CSn[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin )
    );

  OBUF
    obuf_53 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_RASn ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin )
    );

  OBUF
    obuf_54 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_WEn ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin )
    );

  OBUF
    obuf_55 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DM[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin[0] )
    );

  OBUF
    obuf_56 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DM[1] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin[1] )
    );

  IOBUF
    iobuf_57 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_O[0] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_I[0] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_T[0] )
    );

  IOBUF
    iobuf_58 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_O[1] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin[1] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_I[1] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_T[1] )
    );

  IOBUF
    iobuf_59 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[0] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[0] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[0] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[0] )
    );

  IOBUF
    iobuf_60 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[1] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[1] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[1] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[1] )
    );

  IOBUF
    iobuf_61 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[2] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[2] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[2] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[2] )
    );

  IOBUF
    iobuf_62 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[3] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[3] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[3] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[3] )
    );

  IOBUF
    iobuf_63 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[4] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[4] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[4] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[4] )
    );

  IOBUF
    iobuf_64 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[5] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[5] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[5] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[5] )
    );

  IOBUF
    iobuf_65 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[6] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[6] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[6] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[6] )
    );

  IOBUF
    iobuf_66 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[7] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[7] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[7] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[7] )
    );

  IOBUF
    iobuf_67 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[8] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[8] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[8] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[8] )
    );

  IOBUF
    iobuf_68 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[9] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[9] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[9] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[9] )
    );

  IOBUF
    iobuf_69 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[10] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[10] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[10] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[10] )
    );

  IOBUF
    iobuf_70 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[11] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[11] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[11] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[11] )
    );

  IOBUF
    iobuf_71 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[12] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[12] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[12] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[12] )
    );

  IOBUF
    iobuf_72 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[13] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[13] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[13] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[13] )
    );

  IOBUF
    iobuf_73 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[14] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[14] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[14] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[14] )
    );

  IOBUF
    iobuf_74 (
      .I ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_O[15] ),
      .IO ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin[15] ),
      .O ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_I[15] ),
      .T ( fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_T[15] )
    );

  IBUF
    ibuf_75 (
      .I ( fpga_0_DDR_CLK_FB ),
      .O ( ddr_feedback_s )
    );

endmodule

module ll_temac_0_wrapper
  (
    SYS_CLK,
    RESET,
    DCR_READ,
    DCR_WRITE,
    DCR_ACK,
    DCR_RD_DBUS,
    DCR_WR_DBUS,
    DCR_ABUS,
    DCREMACABUS,
    DCREMACCLK,
    DCREMACDBUS,
    DCREMACREAD,
    DCREMACWRITE,
    EMACDCRACK,
    EMACDCRDBUS,
    TX_DATA,
    TX_REM,
    TX_SOF_N,
    TX_EOF_N,
    TX_SOP_N,
    TX_EOP_N,
    TX_SRC_RDY_N,
    TX_DST_RDY_N,
    RX_DATA,
    RX_REM,
    RX_SOF_N,
    RX_EOF_N,
    RX_SOP_N,
    RX_EOP_N,
    RX_SRC_RDY_N,
    RX_DST_RDY_N,
    REFCLK,
    REFCLK2,
    BREFCLK,
    BREFCLK2,
    REFCLKSEL,
    USERCLK,
    USERCLK2,
    DCM_LOCKED,
    TXP,
    TXN,
    RXP,
    RXN,
    GTX_CLK,
    GMII_COL,
    GMII_CRS,
    GMII_TXD,
    GMII_TX_EN,
    GMII_TX_ER,
    GMII_TX_CLK,
    MII_TX_CLK,
    GMII_RXD,
    GMII_RX_DV,
    GMII_RX_ER,
    GMII_RX_CLK,
    PHY_RESET_N,
    RGMII_TXD,
    RGMII_TX_CTL,
    RGMII_TXC,
    RGMII_RXD,
    RGMII_RX_CTL,
    RGMII_RXC,
    MDC,
    DCRHOSTDONEIR,
    MDIO_I,
    MDIO_O,
    MDIO_T
  );
  input SYS_CLK;
  input RESET;
  input DCR_READ;
  input DCR_WRITE;
  output DCR_ACK;
  output [0:31] DCR_RD_DBUS;
  input [0:31] DCR_WR_DBUS;
  input [0:9] DCR_ABUS;
  input [8:9] DCREMACABUS;
  input DCREMACCLK;
  input [0:31] DCREMACDBUS;
  input DCREMACREAD;
  input DCREMACWRITE;
  output EMACDCRACK;
  output [0:31] EMACDCRDBUS;
  input [31:0] TX_DATA;
  input [3:0] TX_REM;
  input TX_SOF_N;
  input TX_EOF_N;
  input TX_SOP_N;
  input TX_EOP_N;
  input TX_SRC_RDY_N;
  output TX_DST_RDY_N;
  output [31:0] RX_DATA;
  output [3:0] RX_REM;
  output RX_SOF_N;
  output RX_EOF_N;
  output RX_SOP_N;
  output RX_EOP_N;
  output RX_SRC_RDY_N;
  input RX_DST_RDY_N;
  input REFCLK;
  input REFCLK2;
  input BREFCLK;
  input BREFCLK2;
  input REFCLKSEL;
  input USERCLK;
  input USERCLK2;
  input DCM_LOCKED;
  output TXP;
  output TXN;
  input RXP;
  input RXN;
  input GTX_CLK;
  input GMII_COL;
  input GMII_CRS;
  output [7:0] GMII_TXD;
  output GMII_TX_EN;
  output GMII_TX_ER;
  output GMII_TX_CLK;
  input MII_TX_CLK;
  input [7:0] GMII_RXD;
  input GMII_RX_DV;
  input GMII_RX_ER;
  input GMII_RX_CLK;
  output PHY_RESET_N;
  output [3:0] RGMII_TXD;
  output RGMII_TX_CTL;
  output RGMII_TXC;
  input RGMII_RXD;
  input RGMII_RX_CTL;
  input RGMII_RXC;
  output MDC;
  output DCRHOSTDONEIR;
  input MDIO_I;
  output MDIO_O;
  output MDIO_T;
endmodule

// synthesis attribute box_type of ll_temac_0_wrapper is "black_box";

module plb_ll_if_0_wrapper
  (
    PLB_Clk,
    PLB_Rst,
    Sl_addrAck,
    Sl_MErr,
    Sl_MBusy,
    Sl_rdBTerm,
    Sl_rdComp,
    Sl_rdDAck,
    Sl_rdDBus,
    Sl_rdWdAddr,
    Sl_rearbitrate,
    Sl_SSize,
    Sl_wait,
    Sl_wrBTerm,
    Sl_wrComp,
    Sl_wrDAck,
    PLB_ABus,
    PLB_BE,
    PLB_PAValid,
    PLB_RNW,
    PLB_abort,
    PLB_busLock,
    PLB_compress,
    PLB_guarded,
    PLB_lockErr,
    PLB_masterID,
    PLB_MSize,
    PLB_ordered,
    PLB_pendPri,
    PLB_pendReq,
    PLB_reqPri,
    PLB_size,
    PLB_type,
    PLB_rdPrim,
    PLB_SAValid,
    PLB_wrPrim,
    PLB_wrBurst,
    PLB_wrDBus,
    PLB_rdBurst,
    ll_tx_data,
    ll_tx_rem,
    ll_tx_sof_n,
    ll_tx_eof_n,
    ll_tx_sop_n,
    ll_tx_eop_n,
    ll_tx_src_rdy_n,
    ll_tx_dst_rdy_n,
    ll_rx_data,
    ll_rx_rem,
    ll_rx_sof_n,
    ll_rx_eof_n,
    ll_rx_sop_n,
    ll_rx_eop_n,
    ll_rx_src_rdy_n,
    ll_rx_dst_rdy_n
  );
  input PLB_Clk;
  input PLB_Rst;
  output Sl_addrAck;
  output [0:1] Sl_MErr;
  output [0:1] Sl_MBusy;
  output Sl_rdBTerm;
  output Sl_rdComp;
  output Sl_rdDAck;
  output [0:63] Sl_rdDBus;
  output [0:3] Sl_rdWdAddr;
  output Sl_rearbitrate;
  output [0:1] Sl_SSize;
  output Sl_wait;
  output Sl_wrBTerm;
  output Sl_wrComp;
  output Sl_wrDAck;
  input [0:31] PLB_ABus;
  input [0:7] PLB_BE;
  input PLB_PAValid;
  input PLB_RNW;
  input PLB_abort;
  input PLB_busLock;
  input PLB_compress;
  input PLB_guarded;
  input PLB_lockErr;
  input [0:0] PLB_masterID;
  input [0:1] PLB_MSize;
  input PLB_ordered;
  input [0:1] PLB_pendPri;
  input PLB_pendReq;
  input [0:1] PLB_reqPri;
  input [0:3] PLB_size;
  input [0:2] PLB_type;
  input PLB_rdPrim;
  input PLB_SAValid;
  input PLB_wrPrim;
  input PLB_wrBurst;
  input [0:63] PLB_wrDBus;
  input PLB_rdBurst;
  output [31:0] ll_tx_data;
  output [3:0] ll_tx_rem;
  output ll_tx_sof_n;
  output ll_tx_eof_n;
  output ll_tx_sop_n;
  output ll_tx_eop_n;
  output ll_tx_src_rdy_n;
  input ll_tx_dst_rdy_n;
  input [31:0] ll_rx_data;
  input [3:0] ll_rx_rem;
  input ll_rx_sof_n;
  input ll_rx_eof_n;
  input ll_rx_sop_n;
  input ll_rx_eop_n;
  input ll_rx_src_rdy_n;
  output ll_rx_dst_rdy_n;
endmodule

// synthesis attribute box_type of plb_ll_if_0_wrapper is "black_box";

module dcr_0_wrapper
  (
    M_dcrABus,
    M_dcrDBus,
    M_dcrRead,
    M_dcrWrite,
    DCR_M_DBus,
    DCR_Ack,
    DCR_ABus,
    DCR_Sl_DBus,
    DCR_Read,
    DCR_Write,
    Sl_dcrDBus,
    Sl_dcrAck
  );
  input [0:9] M_dcrABus;
  input [0:31] M_dcrDBus;
  input M_dcrRead;
  input M_dcrWrite;
  output [0:31] DCR_M_DBus;
  output DCR_Ack;
  output [0:9] DCR_ABus;
  output [0:31] DCR_Sl_DBus;
  output [0:0] DCR_Read;
  output [0:0] DCR_Write;
  input [0:31] Sl_dcrDBus;
  input [0:0] Sl_dcrAck;
endmodule

// synthesis attribute box_type of dcr_0_wrapper is "black_box";

module dcm_0_wrapper
  (
    RST,
    CLKIN,
    CLKFB,
    PSEN,
    PSINCDEC,
    PSCLK,
    DSSEN,
    CLK0,
    CLK90,
    CLK180,
    CLK270,
    CLKDV,
    CLK2X,
    CLK2X180,
    CLKFX,
    CLKFX180,
    STATUS,
    LOCKED,
    PSDONE
  );
  input RST;
  input CLKIN;
  input CLKFB;
  input PSEN;
  input PSINCDEC;
  input PSCLK;
  input DSSEN;
  output CLK0;
  output CLK90;
  output CLK180;
  output CLK270;
  output CLKDV;
  output CLK2X;
  output CLK2X180;
  output CLKFX;
  output CLKFX180;
  output [7:0] STATUS;
  output LOCKED;
  output PSDONE;
endmodule

// synthesis attribute box_type of dcm_0_wrapper is "black_box";

module dcm_1_wrapper
  (
    RST,
    CLKIN,
    CLKFB,
    PSEN,
    PSINCDEC,
    PSCLK,
    DSSEN,
    CLK0,
    CLK90,
    CLK180,
    CLK270,
    CLKDV,
    CLK2X,
    CLK2X180,
    CLKFX,
    CLKFX180,
    STATUS,
    LOCKED,
    PSDONE
  );
  input RST;
  input CLKIN;
  input CLKFB;
  input PSEN;
  input PSINCDEC;
  input PSCLK;
  input DSSEN;
  output CLK0;
  output CLK90;
  output CLK180;
  output CLK270;
  output CLKDV;
  output CLK2X;
  output CLK2X180;
  output CLKFX;
  output CLKFX180;
  output [7:0] STATUS;
  output LOCKED;
  output PSDONE;
endmodule

// synthesis attribute box_type of dcm_1_wrapper is "black_box";

module dcm_2_wrapper
  (
    RST,
    CLKIN,
    CLKFB,
    PSEN,
    PSINCDEC,
    PSCLK,
    DSSEN,
    CLK0,
    CLK90,
    CLK180,
    CLK270,
    CLKDV,
    CLK2X,
    CLK2X180,
    CLKFX,
    CLKFX180,
    STATUS,
    LOCKED,
    PSDONE
  );
  input RST;
  input CLKIN;
  input CLKFB;
  input PSEN;
  input PSINCDEC;
  input PSCLK;
  input DSSEN;
  output CLK0;
  output CLK90;
  output CLK180;
  output CLK270;
  output CLKDV;
  output CLK2X;
  output CLK2X180;
  output CLKFX;
  output CLKFX180;
  output [7:0] STATUS;
  output LOCKED;
  output PSDONE;
endmodule

// synthesis attribute box_type of dcm_2_wrapper is "black_box";

module ppc405_0_wrapper
  (
    C405CPMCORESLEEPREQ,
    C405CPMMSRCE,
    C405CPMMSREE,
    C405CPMTIMERIRQ,
    C405CPMTIMERRESETREQ,
    C405XXXMACHINECHECK,
    CPMC405CLOCK,
    CPMC405CORECLKINACTIVE,
    CPMC405CPUCLKEN,
    CPMC405JTAGCLKEN,
    CPMC405TIMERCLKEN,
    CPMC405TIMERTICK,
    MCBCPUCLKEN,
    MCBTIMEREN,
    MCPPCRST,
    PLBCLK,
    CPMDCRCLK,
    CPMFCMCLK,
    C405RSTCHIPRESETREQ,
    C405RSTCORERESETREQ,
    C405RSTSYSRESETREQ,
    RSTC405RESETCHIP,
    RSTC405RESETCORE,
    RSTC405RESETSYS,
    APUFCMDECODED,
    APUFCMDECUDI,
    APUFCMDECUDIVALID,
    APUFCMENDIAN,
    APUFCMFLUSH,
    APUFCMINSTRUCTION,
    APUFCMINSTRVALID,
    APUFCMLOADBYTEEN,
    APUFCMLOADDATA,
    APUFCMLOADDVALID,
    APUFCMOPERANDVALID,
    APUFCMRADATA,
    APUFCMRBDATA,
    APUFCMWRITEBACKOK,
    APUFCMXERCA,
    FCMAPUCR,
    FCMAPUDCDCREN,
    FCMAPUDCDFORCEALIGN,
    FCMAPUDCDFORCEBESTEERING,
    FCMAPUDCDFPUOP,
    FCMAPUDCDGPRWRITE,
    FCMAPUDCDLDSTBYTE,
    FCMAPUDCDLDSTDW,
    FCMAPUDCDLDSTHW,
    FCMAPUDCDLDSTQW,
    FCMAPUDCDLDSTWD,
    FCMAPUDCDLOAD,
    FCMAPUDCDPRIVOP,
    FCMAPUDCDRAEN,
    FCMAPUDCDRBEN,
    FCMAPUDCDSTORE,
    FCMAPUDCDTRAPBE,
    FCMAPUDCDTRAPLE,
    FCMAPUDCDUPDATE,
    FCMAPUDCDXERCAEN,
    FCMAPUDCDXEROVEN,
    FCMAPUDECODEBUSY,
    FCMAPUDONE,
    FCMAPUEXCEPTION,
    FCMAPUEXEBLOCKINGMCO,
    FCMAPUEXECRFIELD,
    FCMAPUEXENONBLOCKINGMCO,
    FCMAPUINSTRACK,
    FCMAPULOADWAIT,
    FCMAPURESULT,
    FCMAPURESULTVALID,
    FCMAPUSLEEPNOTREADY,
    FCMAPUXERCA,
    FCMAPUXEROV,
    C405PLBICUABUS,
    C405PLBICUBE,
    C405PLBICURNW,
    C405PLBICUABORT,
    C405PLBICUBUSLOCK,
    C405PLBICUU0ATTR,
    C405PLBICUGUARDED,
    C405PLBICULOCKERR,
    C405PLBICUMSIZE,
    C405PLBICUORDERED,
    C405PLBICUPRIORITY,
    C405PLBICURDBURST,
    C405PLBICUREQUEST,
    C405PLBICUSIZE,
    C405PLBICUTYPE,
    C405PLBICUWRBURST,
    C405PLBICUWRDBUS,
    C405PLBICUCACHEABLE,
    PLBC405ICUADDRACK,
    PLBC405ICUBUSY,
    PLBC405ICUERR,
    PLBC405ICURDBTERM,
    PLBC405ICURDDACK,
    PLBC405ICURDDBUS,
    PLBC405ICURDWDADDR,
    PLBC405ICUREARBITRATE,
    PLBC405ICUWRBTERM,
    PLBC405ICUWRDACK,
    PLBC405ICUSSIZE,
    PLBC405ICUSERR,
    PLBC405ICUSBUSYS,
    C405PLBDCUABUS,
    C405PLBDCUBE,
    C405PLBDCURNW,
    C405PLBDCUABORT,
    C405PLBDCUBUSLOCK,
    C405PLBDCUU0ATTR,
    C405PLBDCUGUARDED,
    C405PLBDCULOCKERR,
    C405PLBDCUMSIZE,
    C405PLBDCUORDERED,
    C405PLBDCUPRIORITY,
    C405PLBDCURDBURST,
    C405PLBDCUREQUEST,
    C405PLBDCUSIZE,
    C405PLBDCUTYPE,
    C405PLBDCUWRBURST,
    C405PLBDCUWRDBUS,
    C405PLBDCUCACHEABLE,
    C405PLBDCUWRITETHRU,
    PLBC405DCUADDRACK,
    PLBC405DCUBUSY,
    PLBC405DCUERR,
    PLBC405DCURDBTERM,
    PLBC405DCURDDACK,
    PLBC405DCURDDBUS,
    PLBC405DCURDWDADDR,
    PLBC405DCUREARBITRATE,
    PLBC405DCUWRBTERM,
    PLBC405DCUWRDACK,
    PLBC405DCUSSIZE,
    PLBC405DCUSERR,
    PLBC405DCUSBUSYS,
    BRAMDSOCMCLK,
    BRAMDSOCMRDDBUS,
    DSARCVALUE,
    DSCNTLVALUE,
    DSOCMBRAMABUS,
    DSOCMBRAMBYTEWRITE,
    DSOCMBRAMEN,
    DSOCMBRAMWRDBUS,
    DSOCMBUSY,
    DSOCMRDADDRVALID,
    DSOCMWRADDRVALID,
    DSOCMRWCOMPLETE,
    BRAMISOCMCLK,
    BRAMISOCMRDDBUS,
    BRAMISOCMDCRRDDBUS,
    ISARCVALUE,
    ISCNTLVALUE,
    ISOCMBRAMEN,
    ISOCMBRAMEVENWRITEEN,
    ISOCMBRAMODDWRITEEN,
    ISOCMBRAMRDABUS,
    ISOCMBRAMWRABUS,
    ISOCMBRAMWRDBUS,
    ISOCMDCRBRAMEVENEN,
    ISOCMDCRBRAMODDEN,
    ISOCMDCRBRAMRDSELECT,
    DCREMACABUS,
    DCREMACCLK,
    DCREMACDBUS,
    DCREMACENABLER,
    DCREMACREAD,
    DCREMACWRITE,
    EMACDCRACK,
    EMACDCRDBUS,
    EXTDCRABUS,
    EXTDCRDBUSOUT,
    EXTDCRREAD,
    EXTDCRWRITE,
    EXTDCRACK,
    EXTDCRDBUSIN,
    EICC405CRITINPUTIRQ,
    EICC405EXTINPUTIRQ,
    C405JTGCAPTUREDR,
    C405JTGEXTEST,
    C405JTGPGMOUT,
    C405JTGSHIFTDR,
    C405JTGTDO,
    C405JTGTDOEN,
    C405JTGUPDATEDR,
    MCBJTAGEN,
    JTGC405BNDSCANTDO,
    JTGC405TCK,
    JTGC405TDI,
    JTGC405TMS,
    JTGC405TRSTNEG,
    C405DBGMSRWE,
    C405DBGSTOPACK,
    C405DBGWBCOMPLETE,
    C405DBGWBFULL,
    C405DBGWBIAR,
    DBGC405DEBUGHALT,
    DBGC405EXTBUSHOLDACK,
    DBGC405UNCONDDEBUGEVENT,
    C405DBGLOADDATAONAPUDBUS,
    C405TRCCYCLE,
    C405TRCEVENEXECUTIONSTATUS,
    C405TRCODDEXECUTIONSTATUS,
    C405TRCTRACESTATUS,
    C405TRCTRIGGEREVENTOUT,
    C405TRCTRIGGEREVENTTYPE,
    TRCC405TRACEDISABLE,
    TRCC405TRIGGEREVENTIN
  );
  output C405CPMCORESLEEPREQ;
  output C405CPMMSRCE;
  output C405CPMMSREE;
  output C405CPMTIMERIRQ;
  output C405CPMTIMERRESETREQ;
  output C405XXXMACHINECHECK;
  input CPMC405CLOCK;
  input CPMC405CORECLKINACTIVE;
  input CPMC405CPUCLKEN;
  input CPMC405JTAGCLKEN;
  input CPMC405TIMERCLKEN;
  input CPMC405TIMERTICK;
  input MCBCPUCLKEN;
  input MCBTIMEREN;
  input MCPPCRST;
  input PLBCLK;
  input CPMDCRCLK;
  input CPMFCMCLK;
  output C405RSTCHIPRESETREQ;
  output C405RSTCORERESETREQ;
  output C405RSTSYSRESETREQ;
  input RSTC405RESETCHIP;
  input RSTC405RESETCORE;
  input RSTC405RESETSYS;
  output APUFCMDECODED;
  output [0:2] APUFCMDECUDI;
  output APUFCMDECUDIVALID;
  output APUFCMENDIAN;
  output APUFCMFLUSH;
  output [0:31] APUFCMINSTRUCTION;
  output APUFCMINSTRVALID;
  output [0:3] APUFCMLOADBYTEEN;
  output [0:31] APUFCMLOADDATA;
  output APUFCMLOADDVALID;
  output APUFCMOPERANDVALID;
  output [0:31] APUFCMRADATA;
  output [0:31] APUFCMRBDATA;
  output APUFCMWRITEBACKOK;
  output APUFCMXERCA;
  input [0:3] FCMAPUCR;
  input FCMAPUDCDCREN;
  input FCMAPUDCDFORCEALIGN;
  input FCMAPUDCDFORCEBESTEERING;
  input FCMAPUDCDFPUOP;
  input FCMAPUDCDGPRWRITE;
  input FCMAPUDCDLDSTBYTE;
  input FCMAPUDCDLDSTDW;
  input FCMAPUDCDLDSTHW;
  input FCMAPUDCDLDSTQW;
  input FCMAPUDCDLDSTWD;
  input FCMAPUDCDLOAD;
  input FCMAPUDCDPRIVOP;
  input FCMAPUDCDRAEN;
  input FCMAPUDCDRBEN;
  input FCMAPUDCDSTORE;
  input FCMAPUDCDTRAPBE;
  input FCMAPUDCDTRAPLE;
  input FCMAPUDCDUPDATE;
  input FCMAPUDCDXERCAEN;
  input FCMAPUDCDXEROVEN;
  input FCMAPUDECODEBUSY;
  input FCMAPUDONE;
  input FCMAPUEXCEPTION;
  input FCMAPUEXEBLOCKINGMCO;
  input [0:2] FCMAPUEXECRFIELD;
  input FCMAPUEXENONBLOCKINGMCO;
  input FCMAPUINSTRACK;
  input FCMAPULOADWAIT;
  input [0:31] FCMAPURESULT;
  input FCMAPURESULTVALID;
  input FCMAPUSLEEPNOTREADY;
  input FCMAPUXERCA;
  input FCMAPUXEROV;
  output [0:31] C405PLBICUABUS;
  output [0:7] C405PLBICUBE;
  output C405PLBICURNW;
  output C405PLBICUABORT;
  output C405PLBICUBUSLOCK;
  output C405PLBICUU0ATTR;
  output C405PLBICUGUARDED;
  output C405PLBICULOCKERR;
  output [0:1] C405PLBICUMSIZE;
  output C405PLBICUORDERED;
  output [0:1] C405PLBICUPRIORITY;
  output C405PLBICURDBURST;
  output C405PLBICUREQUEST;
  output [0:3] C405PLBICUSIZE;
  output [0:2] C405PLBICUTYPE;
  output C405PLBICUWRBURST;
  output [0:63] C405PLBICUWRDBUS;
  output C405PLBICUCACHEABLE;
  input PLBC405ICUADDRACK;
  input PLBC405ICUBUSY;
  input PLBC405ICUERR;
  input PLBC405ICURDBTERM;
  input PLBC405ICURDDACK;
  input [0:63] PLBC405ICURDDBUS;
  input [0:3] PLBC405ICURDWDADDR;
  input PLBC405ICUREARBITRATE;
  input PLBC405ICUWRBTERM;
  input PLBC405ICUWRDACK;
  input [0:1] PLBC405ICUSSIZE;
  input PLBC405ICUSERR;
  input PLBC405ICUSBUSYS;
  output [0:31] C405PLBDCUABUS;
  output [0:7] C405PLBDCUBE;
  output C405PLBDCURNW;
  output C405PLBDCUABORT;
  output C405PLBDCUBUSLOCK;
  output C405PLBDCUU0ATTR;
  output C405PLBDCUGUARDED;
  output C405PLBDCULOCKERR;
  output [0:1] C405PLBDCUMSIZE;
  output C405PLBDCUORDERED;
  output [0:1] C405PLBDCUPRIORITY;
  output C405PLBDCURDBURST;
  output C405PLBDCUREQUEST;
  output [0:3] C405PLBDCUSIZE;
  output [0:2] C405PLBDCUTYPE;
  output C405PLBDCUWRBURST;
  output [0:63] C405PLBDCUWRDBUS;
  output C405PLBDCUCACHEABLE;
  output C405PLBDCUWRITETHRU;
  input PLBC405DCUADDRACK;
  input PLBC405DCUBUSY;
  input PLBC405DCUERR;
  input PLBC405DCURDBTERM;
  input PLBC405DCURDDACK;
  input [0:63] PLBC405DCURDDBUS;
  input [0:3] PLBC405DCURDWDADDR;
  input PLBC405DCUREARBITRATE;
  input PLBC405DCUWRBTERM;
  input PLBC405DCUWRDACK;
  input [0:1] PLBC405DCUSSIZE;
  input PLBC405DCUSERR;
  input PLBC405DCUSBUSYS;
  input BRAMDSOCMCLK;
  input [0:31] BRAMDSOCMRDDBUS;
  input [0:7] DSARCVALUE;
  input [0:7] DSCNTLVALUE;
  output [8:29] DSOCMBRAMABUS;
  output [0:3] DSOCMBRAMBYTEWRITE;
  output DSOCMBRAMEN;
  output [0:31] DSOCMBRAMWRDBUS;
  output DSOCMBUSY;
  output DSOCMRDADDRVALID;
  output DSOCMWRADDRVALID;
  input DSOCMRWCOMPLETE;
  input BRAMISOCMCLK;
  input [0:63] BRAMISOCMRDDBUS;
  input [0:31] BRAMISOCMDCRRDDBUS;
  input [0:7] ISARCVALUE;
  input [0:7] ISCNTLVALUE;
  output ISOCMBRAMEN;
  output ISOCMBRAMEVENWRITEEN;
  output ISOCMBRAMODDWRITEEN;
  output [8:28] ISOCMBRAMRDABUS;
  output [8:28] ISOCMBRAMWRABUS;
  output [0:31] ISOCMBRAMWRDBUS;
  output ISOCMDCRBRAMEVENEN;
  output ISOCMDCRBRAMODDEN;
  output ISOCMDCRBRAMRDSELECT;
  output [8:9] DCREMACABUS;
  output DCREMACCLK;
  output [0:31] DCREMACDBUS;
  output DCREMACENABLER;
  output DCREMACREAD;
  output DCREMACWRITE;
  input EMACDCRACK;
  input [0:31] EMACDCRDBUS;
  output [0:9] EXTDCRABUS;
  output [0:31] EXTDCRDBUSOUT;
  output EXTDCRREAD;
  output EXTDCRWRITE;
  input EXTDCRACK;
  input [0:31] EXTDCRDBUSIN;
  input EICC405CRITINPUTIRQ;
  input EICC405EXTINPUTIRQ;
  output C405JTGCAPTUREDR;
  output C405JTGEXTEST;
  output C405JTGPGMOUT;
  output C405JTGSHIFTDR;
  output C405JTGTDO;
  output C405JTGTDOEN;
  output C405JTGUPDATEDR;
  input MCBJTAGEN;
  input JTGC405BNDSCANTDO;
  input JTGC405TCK;
  input JTGC405TDI;
  input JTGC405TMS;
  input JTGC405TRSTNEG;
  output C405DBGMSRWE;
  output C405DBGSTOPACK;
  output C405DBGWBCOMPLETE;
  output C405DBGWBFULL;
  output [0:29] C405DBGWBIAR;
  input DBGC405DEBUGHALT;
  input DBGC405EXTBUSHOLDACK;
  input DBGC405UNCONDDEBUGEVENT;
  output C405DBGLOADDATAONAPUDBUS;
  output C405TRCCYCLE;
  output [0:1] C405TRCEVENEXECUTIONSTATUS;
  output [0:1] C405TRCODDEXECUTIONSTATUS;
  output [0:3] C405TRCTRACESTATUS;
  output C405TRCTRIGGEREVENTOUT;
  output [0:10] C405TRCTRIGGEREVENTTYPE;
  input TRCC405TRACEDISABLE;
  input TRCC405TRIGGEREVENTIN;
endmodule

// synthesis attribute box_type of ppc405_0_wrapper is "black_box";

module jtagppc_0_wrapper
  (
    TRSTNEG,
    HALTNEG0,
    DBGC405DEBUGHALT0,
    HALTNEG1,
    DBGC405DEBUGHALT1,
    C405JTGTDO0,
    C405JTGTDOEN0,
    JTGC405TCK0,
    JTGC405TDI0,
    JTGC405TMS0,
    JTGC405TRSTNEG0,
    C405JTGTDO1,
    C405JTGTDOEN1,
    JTGC405TCK1,
    JTGC405TDI1,
    JTGC405TMS1,
    JTGC405TRSTNEG1
  );
  input TRSTNEG;
  input HALTNEG0;
  output DBGC405DEBUGHALT0;
  input HALTNEG1;
  output DBGC405DEBUGHALT1;
  input C405JTGTDO0;
  input C405JTGTDOEN0;
  output JTGC405TCK0;
  output JTGC405TDI0;
  output JTGC405TMS0;
  output JTGC405TRSTNEG0;
  input C405JTGTDO1;
  input C405JTGTDOEN1;
  output JTGC405TCK1;
  output JTGC405TDI1;
  output JTGC405TMS1;
  output JTGC405TRSTNEG1;
endmodule

// synthesis attribute box_type of jtagppc_0_wrapper is "black_box";

module proc_sys_reset_0_wrapper
  (
    Slowest_sync_clk,
    Ext_Reset_In,
    Aux_Reset_In,
    Core_Reset_Req,
    Chip_Reset_Req,
    System_Reset_Req,
    Dcm_locked,
    Rstc405resetcore,
    Rstc405resetchip,
    Rstc405resetsys,
    Bus_Struct_Reset,
    Peripheral_Reset
  );
  input Slowest_sync_clk;
  input Ext_Reset_In;
  input Aux_Reset_In;
  input Core_Reset_Req;
  input Chip_Reset_Req;
  input System_Reset_Req;
  input Dcm_locked;
  output Rstc405resetcore;
  output Rstc405resetchip;
  output Rstc405resetsys;
  output [0:0] Bus_Struct_Reset;
  output [0:0] Peripheral_Reset;
endmodule

// synthesis attribute box_type of proc_sys_reset_0_wrapper is "black_box";

module plb_wrapper
  (
    PLB_Clk,
    SYS_Rst,
    PLB_Rst,
    PLB_dcrAck,
    PLB_dcrDBus,
    DCR_ABus,
    DCR_DBus,
    DCR_Read,
    DCR_Write,
    M_ABus,
    M_BE,
    M_RNW,
    M_abort,
    M_busLock,
    M_compress,
    M_guarded,
    M_lockErr,
    M_MSize,
    M_ordered,
    M_priority,
    M_rdBurst,
    M_request,
    M_size,
    M_type,
    M_wrBurst,
    M_wrDBus,
    Sl_addrAck,
    Sl_MErr,
    Sl_MBusy,
    Sl_rdBTerm,
    Sl_rdComp,
    Sl_rdDAck,
    Sl_rdDBus,
    Sl_rdWdAddr,
    Sl_rearbitrate,
    Sl_SSize,
    Sl_wait,
    Sl_wrBTerm,
    Sl_wrComp,
    Sl_wrDAck,
    PLB_ABus,
    PLB_BE,
    PLB_MAddrAck,
    PLB_MBusy,
    PLB_MErr,
    PLB_MRdBTerm,
    PLB_MRdDAck,
    PLB_MRdDBus,
    PLB_MRdWdAddr,
    PLB_MRearbitrate,
    PLB_MWrBTerm,
    PLB_MWrDAck,
    PLB_MSSize,
    PLB_PAValid,
    PLB_RNW,
    PLB_SAValid,
    PLB_abort,
    PLB_busLock,
    PLB_compress,
    PLB_guarded,
    PLB_lockErr,
    PLB_masterID,
    PLB_MSize,
    PLB_ordered,
    PLB_pendPri,
    PLB_pendReq,
    PLB_rdBurst,
    PLB_rdPrim,
    PLB_reqPri,
    PLB_size,
    PLB_type,
    PLB_wrBurst,
    PLB_wrDBus,
    PLB_wrPrim,
    PLB_SaddrAck,
    PLB_SMErr,
    PLB_SMBusy,
    PLB_SrdBTerm,
    PLB_SrdComp,
    PLB_SrdDAck,
    PLB_SrdDBus,
    PLB_SrdWdAddr,
    PLB_Srearbitrate,
    PLB_Sssize,
    PLB_Swait,
    PLB_SwrBTerm,
    PLB_SwrComp,
    PLB_SwrDAck,
    PLB2OPB_rearb,
    ArbAddrVldReg,
    Bus_Error_Det
  );
  input PLB_Clk;
  input SYS_Rst;
  output PLB_Rst;
  output PLB_dcrAck;
  output [0:31] PLB_dcrDBus;
  input [0:9] DCR_ABus;
  input [0:31] DCR_DBus;
  input DCR_Read;
  input DCR_Write;
  input [0:63] M_ABus;
  input [0:15] M_BE;
  input [0:1] M_RNW;
  input [0:1] M_abort;
  input [0:1] M_busLock;
  input [0:1] M_compress;
  input [0:1] M_guarded;
  input [0:1] M_lockErr;
  input [0:3] M_MSize;
  input [0:1] M_ordered;
  input [0:3] M_priority;
  input [0:1] M_rdBurst;
  input [0:1] M_request;
  input [0:7] M_size;
  input [0:5] M_type;
  input [0:1] M_wrBurst;
  input [0:127] M_wrDBus;
  input [0:3] Sl_addrAck;
  input [0:7] Sl_MErr;
  input [0:7] Sl_MBusy;
  input [0:3] Sl_rdBTerm;
  input [0:3] Sl_rdComp;
  input [0:3] Sl_rdDAck;
  input [0:255] Sl_rdDBus;
  input [0:15] Sl_rdWdAddr;
  input [0:3] Sl_rearbitrate;
  input [0:7] Sl_SSize;
  input [0:3] Sl_wait;
  input [0:3] Sl_wrBTerm;
  input [0:3] Sl_wrComp;
  input [0:3] Sl_wrDAck;
  output [0:31] PLB_ABus;
  output [0:7] PLB_BE;
  output [0:1] PLB_MAddrAck;
  output [0:1] PLB_MBusy;
  output [0:1] PLB_MErr;
  output [0:1] PLB_MRdBTerm;
  output [0:1] PLB_MRdDAck;
  output [0:127] PLB_MRdDBus;
  output [0:7] PLB_MRdWdAddr;
  output [0:1] PLB_MRearbitrate;
  output [0:1] PLB_MWrBTerm;
  output [0:1] PLB_MWrDAck;
  output [0:3] PLB_MSSize;
  output PLB_PAValid;
  output PLB_RNW;
  output PLB_SAValid;
  output PLB_abort;
  output PLB_busLock;
  output PLB_compress;
  output PLB_guarded;
  output PLB_lockErr;
  output [0:0] PLB_masterID;
  output [0:1] PLB_MSize;
  output PLB_ordered;
  output [0:1] PLB_pendPri;
  output PLB_pendReq;
  output PLB_rdBurst;
  output PLB_rdPrim;
  output [0:1] PLB_reqPri;
  output [0:3] PLB_size;
  output [0:2] PLB_type;
  output PLB_wrBurst;
  output [0:63] PLB_wrDBus;
  output PLB_wrPrim;
  output PLB_SaddrAck;
  output [0:1] PLB_SMErr;
  output [0:1] PLB_SMBusy;
  output PLB_SrdBTerm;
  output PLB_SrdComp;
  output PLB_SrdDAck;
  output [0:63] PLB_SrdDBus;
  output [0:3] PLB_SrdWdAddr;
  output PLB_Srearbitrate;
  output [0:1] PLB_Sssize;
  output PLB_Swait;
  output PLB_SwrBTerm;
  output PLB_SwrComp;
  output PLB_SwrDAck;
  input [0:3] PLB2OPB_rearb;
  output ArbAddrVldReg;
  output Bus_Error_Det;
endmodule

// synthesis attribute box_type of plb_wrapper is "black_box";

module rs232_wrapper
  (
    PLB_Clk,
    PLB_ABus,
    PLB_PAValid,
    PLB_SAValid,
    PLB_rdPrim,
    PLB_wrPrim,
    PLB_masterID,
    PLB_abort,
    PLB_busLock,
    PLB_RNW,
    PLB_BE,
    PLB_MSize,
    PLB_size,
    PLB_TYPE,
    PLB_compress,
    PLB_guarded,
    PLB_ordered,
    PLB_lockErr,
    PLB_wrDBus,
    PLB_wrBurst,
    PLB_rdBurst,
    PLB_pendReq,
    PLB_pendPri,
    PLB_reqPri,
    Sl_addrAck,
    Sl_SSize,
    Sl_wait,
    Sl_rearbitrate,
    Sl_wrDAck,
    Sl_wrComp,
    Sl_wrBTerm,
    Sl_rdDBus,
    Sl_rdWdAddr,
    Sl_rdDAck,
    Sl_rdComp,
    Sl_rdBTerm,
    Sl_MBusy,
    Sl_MErr,
    PLB_Rst,
    Freeze,
    baudoutN,
    ctsN,
    dcdN,
    ddis,
    dsrN,
    dtrN,
    out1N,
    out2N,
    rclk,
    riN,
    rtsN,
    rxrdyN,
    sin,
    sout,
    txrdyN,
    xin,
    xout,
    IP2INTC_Irpt
  );
  input PLB_Clk;
  input [0:31] PLB_ABus;
  input PLB_PAValid;
  input PLB_SAValid;
  input PLB_rdPrim;
  input PLB_wrPrim;
  input [0:0] PLB_masterID;
  input PLB_abort;
  input PLB_busLock;
  input PLB_RNW;
  input [0:7] PLB_BE;
  input [0:1] PLB_MSize;
  input [0:3] PLB_size;
  input [0:2] PLB_TYPE;
  input PLB_compress;
  input PLB_guarded;
  input PLB_ordered;
  input PLB_lockErr;
  input [0:63] PLB_wrDBus;
  input PLB_wrBurst;
  input PLB_rdBurst;
  input PLB_pendReq;
  input [0:1] PLB_pendPri;
  input [0:1] PLB_reqPri;
  output Sl_addrAck;
  output [0:1] Sl_SSize;
  output Sl_wait;
  output Sl_rearbitrate;
  output Sl_wrDAck;
  output Sl_wrComp;
  output Sl_wrBTerm;
  output [0:63] Sl_rdDBus;
  output [0:3] Sl_rdWdAddr;
  output Sl_rdDAck;
  output Sl_rdComp;
  output Sl_rdBTerm;
  output [0:1] Sl_MBusy;
  output [0:1] Sl_MErr;
  input PLB_Rst;
  input Freeze;
  output baudoutN;
  input ctsN;
  input dcdN;
  output ddis;
  input dsrN;
  output dtrN;
  output out1N;
  output out2N;
  input rclk;
  input riN;
  output rtsN;
  output rxrdyN;
  input sin;
  output sout;
  output txrdyN;
  input xin;
  output xout;
  output IP2INTC_Irpt;
endmodule

// synthesis attribute box_type of rs232_wrapper is "black_box";

module plb_bram_if_cntlr_1_wrapper
  (
    plb_clk,
    plb_rst,
    plb_abort,
    plb_abus,
    plb_be,
    plb_buslock,
    plb_compress,
    plb_guarded,
    plb_lockerr,
    plb_masterid,
    plb_msize,
    plb_ordered,
    plb_pavalid,
    plb_rnw,
    plb_size,
    plb_type,
    sl_addrack,
    sl_mbusy,
    sl_merr,
    sl_rearbitrate,
    sl_ssize,
    sl_wait,
    plb_rdprim,
    plb_savalid,
    plb_wrprim,
    plb_wrburst,
    plb_wrdbus,
    sl_wrbterm,
    sl_wrcomp,
    sl_wrdack,
    plb_rdburst,
    sl_rdbterm,
    sl_rdcomp,
    sl_rddack,
    sl_rddbus,
    sl_rdwdaddr,
    plb_pendreq,
    plb_pendpri,
    plb_reqpri,
    bram_rst,
    bram_clk,
    bram_en,
    bram_wen,
    bram_addr,
    bram_din,
    bram_dout
  );
  input plb_clk;
  input plb_rst;
  input plb_abort;
  input [0:31] plb_abus;
  input [0:7] plb_be;
  input plb_buslock;
  input plb_compress;
  input plb_guarded;
  input plb_lockerr;
  input [0:0] plb_masterid;
  input [0:1] plb_msize;
  input plb_ordered;
  input plb_pavalid;
  input plb_rnw;
  input [0:3] plb_size;
  input [0:2] plb_type;
  output sl_addrack;
  output [0:1] sl_mbusy;
  output [0:1] sl_merr;
  output sl_rearbitrate;
  output [0:1] sl_ssize;
  output sl_wait;
  input plb_rdprim;
  input plb_savalid;
  input plb_wrprim;
  input plb_wrburst;
  input [0:63] plb_wrdbus;
  output sl_wrbterm;
  output sl_wrcomp;
  output sl_wrdack;
  input plb_rdburst;
  output sl_rdbterm;
  output sl_rdcomp;
  output sl_rddack;
  output [0:63] sl_rddbus;
  output [0:3] sl_rdwdaddr;
  input plb_pendreq;
  input [0:1] plb_pendpri;
  input [0:1] plb_reqpri;
  output bram_rst;
  output bram_clk;
  output bram_en;
  output [0:7] bram_wen;
  output [0:31] bram_addr;
  input [0:63] bram_din;
  output [0:63] bram_dout;
endmodule

// synthesis attribute box_type of plb_bram_if_cntlr_1_wrapper is "black_box";

module plb_bram_if_cntlr_1_bram_wrapper
  (
    BRAM_Rst_A,
    BRAM_Clk_A,
    BRAM_EN_A,
    BRAM_WEN_A,
    BRAM_Addr_A,
    BRAM_Din_A,
    BRAM_Dout_A,
    BRAM_Rst_B,
    BRAM_Clk_B,
    BRAM_EN_B,
    BRAM_WEN_B,
    BRAM_Addr_B,
    BRAM_Din_B,
    BRAM_Dout_B
  );
  input BRAM_Rst_A;
  input BRAM_Clk_A;
  input BRAM_EN_A;
  input [0:7] BRAM_WEN_A;
  input [0:31] BRAM_Addr_A;
  output [0:63] BRAM_Din_A;
  input [0:63] BRAM_Dout_A;
  input BRAM_Rst_B;
  input BRAM_Clk_B;
  input BRAM_EN_B;
  input [0:7] BRAM_WEN_B;
  input [0:31] BRAM_Addr_B;
  output [0:63] BRAM_Din_B;
  input [0:63] BRAM_Dout_B;
endmodule

// synthesis attribute box_type of plb_bram_if_cntlr_1_bram_wrapper is "black_box";

module ddr_sdram_32mx16_wrapper
  (
    OPB_ABus,
    OPB_DBus,
    Sln_DBus,
    OPB_select,
    OPB_RNW,
    OPB_seqAddr,
    OPB_BE,
    Sln_xferAck,
    Sln_errAck,
    Sln_toutSup,
    Sln_retry,
    DDR_Clk,
    DDR_Clkn,
    DDR_CKE,
    DDR_CSn,
    DDR_RASn,
    DDR_CASn,
    DDR_WEn,
    DDR_DM,
    DDR_BankAddr,
    DDR_Addr,
    DDR_Init_done,
    OPB_Clk,
    OPB_Clk_n,
    Clk90_in,
    Clk90_in_n,
    DDR_Clk90_in,
    DDR_Clk90_in_n,
    OPB_Rst,
    DDR_DQ_I,
    DDR_DQ_O,
    DDR_DQ_T,
    DDR_DQS_I,
    DDR_DQS_O,
    DDR_DQS_T
  );
  input [0:31] OPB_ABus;
  input [0:31] OPB_DBus;
  output [0:31] Sln_DBus;
  input OPB_select;
  input OPB_RNW;
  input OPB_seqAddr;
  input [0:3] OPB_BE;
  output Sln_xferAck;
  output Sln_errAck;
  output Sln_toutSup;
  output Sln_retry;
  output [0:0] DDR_Clk;
  output [0:0] DDR_Clkn;
  output [0:0] DDR_CKE;
  output [0:0] DDR_CSn;
  output DDR_RASn;
  output DDR_CASn;
  output DDR_WEn;
  output [0:1] DDR_DM;
  output [0:1] DDR_BankAddr;
  output [0:12] DDR_Addr;
  output DDR_Init_done;
  input OPB_Clk;
  input OPB_Clk_n;
  input Clk90_in;
  input Clk90_in_n;
  input DDR_Clk90_in;
  input DDR_Clk90_in_n;
  input OPB_Rst;
  input [0:15] DDR_DQ_I;
  output [0:15] DDR_DQ_O;
  output [0:15] DDR_DQ_T;
  input [0:1] DDR_DQS_I;
  output [0:1] DDR_DQS_O;
  output [0:1] DDR_DQS_T;
endmodule

// synthesis attribute box_type of ddr_sdram_32mx16_wrapper is "black_box";

module plb2opb_bridge_0_wrapper
  (
    PLB_Clk,
    OPB_Clk,
    PLB_Rst,
    OPB_Rst,
    Bus_Error_Det,
    BGI_Trans_Abort,
    BGO_dcrAck,
    BGO_dcrDBus,
    DCR_ABus,
    DCR_DBus,
    DCR_Read,
    DCR_Write,
    BGO_addrAck,
    BGO_MErr,
    BGO_MBusy,
    BGO_rdBTerm,
    BGO_rdComp,
    BGO_rdDAck,
    BGO_rdDBus,
    BGO_rdWdAddr,
    BGO_rearbitrate,
    BGO_SSize,
    BGO_wait,
    BGO_wrBTerm,
    BGO_wrComp,
    BGO_wrDAck,
    PLB_abort,
    PLB_ABus,
    PLB_BE,
    PLB_busLock,
    PLB_compress,
    PLB_guarded,
    PLB_lockErr,
    PLB_masterID,
    PLB_MSize,
    PLB_ordered,
    PLB_PAValid,
    PLB_rdBurst,
    PLB_rdPrim,
    PLB_RNW,
    PLB_SAValid,
    PLB_size,
    PLB_type,
    PLB_wrBurst,
    PLB_wrDBus,
    PLB_wrPrim,
    PLB2OPB_rearb,
    BGO_ABus,
    BGO_BE,
    BGO_busLock,
    BGO_DBus,
    BGO_request,
    BGO_RNW,
    BGO_select,
    BGO_seqAddr,
    OPB_DBus,
    OPB_errAck,
    OPB_MnGrant,
    OPB_retry,
    OPB_timeout,
    OPB_xferAck
  );
  input PLB_Clk;
  input OPB_Clk;
  input PLB_Rst;
  input OPB_Rst;
  output Bus_Error_Det;
  output BGI_Trans_Abort;
  output BGO_dcrAck;
  output [0:31] BGO_dcrDBus;
  input [0:9] DCR_ABus;
  input [0:31] DCR_DBus;
  input DCR_Read;
  input DCR_Write;
  output BGO_addrAck;
  output [0:1] BGO_MErr;
  output [0:1] BGO_MBusy;
  output BGO_rdBTerm;
  output BGO_rdComp;
  output BGO_rdDAck;
  output [0:63] BGO_rdDBus;
  output [0:3] BGO_rdWdAddr;
  output BGO_rearbitrate;
  output [0:1] BGO_SSize;
  output BGO_wait;
  output BGO_wrBTerm;
  output BGO_wrComp;
  output BGO_wrDAck;
  input PLB_abort;
  input [0:31] PLB_ABus;
  input [0:7] PLB_BE;
  input PLB_busLock;
  input PLB_compress;
  input PLB_guarded;
  input PLB_lockErr;
  input [0:0] PLB_masterID;
  input [0:1] PLB_MSize;
  input PLB_ordered;
  input PLB_PAValid;
  input PLB_rdBurst;
  input PLB_rdPrim;
  input PLB_RNW;
  input PLB_SAValid;
  input [0:3] PLB_size;
  input [0:2] PLB_type;
  input PLB_wrBurst;
  input [0:63] PLB_wrDBus;
  input PLB_wrPrim;
  output PLB2OPB_rearb;
  output [0:31] BGO_ABus;
  output [0:3] BGO_BE;
  output BGO_busLock;
  output [0:31] BGO_DBus;
  output BGO_request;
  output BGO_RNW;
  output BGO_select;
  output BGO_seqAddr;
  input [0:31] OPB_DBus;
  input OPB_errAck;
  input OPB_MnGrant;
  input OPB_retry;
  input OPB_timeout;
  input OPB_xferAck;
endmodule

// synthesis attribute box_type of plb2opb_bridge_0_wrapper is "black_box";

module opb_v20_0_wrapper
  (
    OPB_Clk,
    OPB_Rst,
    SYS_Rst,
    Debug_SYS_Rst,
    WDT_Rst,
    M_ABus,
    M_BE,
    M_beXfer,
    M_busLock,
    M_DBus,
    M_DBusEn,
    M_DBusEn32_63,
    M_dwXfer,
    M_fwXfer,
    M_hwXfer,
    M_request,
    M_RNW,
    M_select,
    M_seqAddr,
    Sl_beAck,
    Sl_DBus,
    Sl_DBusEn,
    Sl_DBusEn32_63,
    Sl_errAck,
    Sl_dwAck,
    Sl_fwAck,
    Sl_hwAck,
    Sl_retry,
    Sl_toutSup,
    Sl_xferAck,
    OPB_MRequest,
    OPB_ABus,
    OPB_BE,
    OPB_beXfer,
    OPB_beAck,
    OPB_busLock,
    OPB_rdDBus,
    OPB_wrDBus,
    OPB_DBus,
    OPB_errAck,
    OPB_dwAck,
    OPB_dwXfer,
    OPB_fwAck,
    OPB_fwXfer,
    OPB_hwAck,
    OPB_hwXfer,
    OPB_MGrant,
    OPB_pendReq,
    OPB_retry,
    OPB_RNW,
    OPB_select,
    OPB_seqAddr,
    OPB_timeout,
    OPB_toutSup,
    OPB_xferAck
  );
  input OPB_Clk;
  output OPB_Rst;
  input SYS_Rst;
  input Debug_SYS_Rst;
  input WDT_Rst;
  input [0:31] M_ABus;
  input [0:3] M_BE;
  input [0:0] M_beXfer;
  input [0:0] M_busLock;
  input [0:31] M_DBus;
  input [0:0] M_DBusEn;
  input [0:0] M_DBusEn32_63;
  input [0:0] M_dwXfer;
  input [0:0] M_fwXfer;
  input [0:0] M_hwXfer;
  input [0:0] M_request;
  input [0:0] M_RNW;
  input [0:0] M_select;
  input [0:0] M_seqAddr;
  input [0:0] Sl_beAck;
  input [0:31] Sl_DBus;
  input [0:0] Sl_DBusEn;
  input [0:0] Sl_DBusEn32_63;
  input [0:0] Sl_errAck;
  input [0:0] Sl_dwAck;
  input [0:0] Sl_fwAck;
  input [0:0] Sl_hwAck;
  input [0:0] Sl_retry;
  input [0:0] Sl_toutSup;
  input [0:0] Sl_xferAck;
  output [0:0] OPB_MRequest;
  output [0:31] OPB_ABus;
  output [0:3] OPB_BE;
  output OPB_beXfer;
  output OPB_beAck;
  output OPB_busLock;
  output [0:31] OPB_rdDBus;
  output [0:31] OPB_wrDBus;
  output [0:31] OPB_DBus;
  output OPB_errAck;
  output OPB_dwAck;
  output OPB_dwXfer;
  output OPB_fwAck;
  output OPB_fwXfer;
  output OPB_hwAck;
  output OPB_hwXfer;
  output [0:0] OPB_MGrant;
  output [0:0] OPB_pendReq;
  output OPB_retry;
  output OPB_RNW;
  output OPB_select;
  output OPB_seqAddr;
  output OPB_timeout;
  output OPB_toutSup;
  output OPB_xferAck;
endmodule

// synthesis attribute box_type of opb_v20_0_wrapper is "black_box";

