//-----------------------------------------------------------------------------
// ll_temac_0_wrapper.v
//-----------------------------------------------------------------------------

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

  defparam ll_temac_0.C_BASEADDR = 'b00_0011_0000;
  defparam ll_temac_0.C_HIGHADDR = 'b00_0011_0011;
  defparam ll_temac_0.C_USE_GMII = 1;
  defparam ll_temac_0.C_USE_PCS_PMA = 0;
  defparam ll_temac_0.C_USE_HARD_TEMAC = 1;
  defparam ll_temac_0.C_USE_SOFT_TEMAC = 0;
  ll_temac
    ll_temac_0 (
      .SYS_CLK ( SYS_CLK ),
      .RESET ( RESET ),
      .DCR_READ ( DCR_READ ),
      .DCR_WRITE ( DCR_WRITE ),
      .DCR_ACK ( DCR_ACK ),
      .DCR_RD_DBUS ( DCR_RD_DBUS ),
      .DCR_WR_DBUS ( DCR_WR_DBUS ),
      .DCR_ABUS ( DCR_ABUS ),
      .DCREMACABUS ( DCREMACABUS ),
      .DCREMACCLK ( DCREMACCLK ),
      .DCREMACDBUS ( DCREMACDBUS ),
      .DCREMACREAD ( DCREMACREAD ),
      .DCREMACWRITE ( DCREMACWRITE ),
      .EMACDCRACK ( EMACDCRACK ),
      .EMACDCRDBUS ( EMACDCRDBUS ),
      .TX_DATA ( TX_DATA ),
      .TX_REM ( TX_REM ),
      .TX_SOF_N ( TX_SOF_N ),
      .TX_EOF_N ( TX_EOF_N ),
      .TX_SOP_N ( TX_SOP_N ),
      .TX_EOP_N ( TX_EOP_N ),
      .TX_SRC_RDY_N ( TX_SRC_RDY_N ),
      .TX_DST_RDY_N ( TX_DST_RDY_N ),
      .RX_DATA ( RX_DATA ),
      .RX_REM ( RX_REM ),
      .RX_SOF_N ( RX_SOF_N ),
      .RX_EOF_N ( RX_EOF_N ),
      .RX_SOP_N ( RX_SOP_N ),
      .RX_EOP_N ( RX_EOP_N ),
      .RX_SRC_RDY_N ( RX_SRC_RDY_N ),
      .RX_DST_RDY_N ( RX_DST_RDY_N ),
      .REFCLK ( REFCLK ),
      .REFCLK2 ( REFCLK2 ),
      .BREFCLK ( BREFCLK ),
      .BREFCLK2 ( BREFCLK2 ),
      .REFCLKSEL ( REFCLKSEL ),
      .USERCLK ( USERCLK ),
      .USERCLK2 ( USERCLK2 ),
      .DCM_LOCKED ( DCM_LOCKED ),
      .TXP ( TXP ),
      .TXN ( TXN ),
      .RXP ( RXP ),
      .RXN ( RXN ),
      .GTX_CLK ( GTX_CLK ),
      .GMII_COL ( GMII_COL ),
      .GMII_CRS ( GMII_CRS ),
      .GMII_TXD ( GMII_TXD ),
      .GMII_TX_EN ( GMII_TX_EN ),
      .GMII_TX_ER ( GMII_TX_ER ),
      .GMII_TX_CLK ( GMII_TX_CLK ),
      .MII_TX_CLK ( MII_TX_CLK ),
      .GMII_RXD ( GMII_RXD ),
      .GMII_RX_DV ( GMII_RX_DV ),
      .GMII_RX_ER ( GMII_RX_ER ),
      .GMII_RX_CLK ( GMII_RX_CLK ),
      .PHY_RESET_N ( PHY_RESET_N ),
      .RGMII_TXD ( RGMII_TXD ),
      .RGMII_TX_CTL ( RGMII_TX_CTL ),
      .RGMII_TXC ( RGMII_TXC ),
      .RGMII_RXD ( RGMII_RXD ),
      .RGMII_RX_CTL ( RGMII_RX_CTL ),
      .RGMII_RXC ( RGMII_RXC ),
      .MDC ( MDC ),
      .DCRHOSTDONEIR ( DCRHOSTDONEIR ),
      .MDIO_I ( MDIO_I ),
      .MDIO_O ( MDIO_O ),
      .MDIO_T ( MDIO_T )
    );

endmodule

// synthesis attribute x_core_info of ll_temac_0_wrapper is ll_temac_v1_00_b;

