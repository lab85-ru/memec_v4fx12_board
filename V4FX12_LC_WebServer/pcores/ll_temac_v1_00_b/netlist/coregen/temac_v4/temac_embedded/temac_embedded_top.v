////////////////////////////////////////////////////////////////////////////////
//      Project:  Virtex-4 FX Ethernet MAC Wrappers
//
//         Date:  $Date: 2004/10/12 23:11:50 $
//          Tag:  $Name: i+IP+74722 $
//         File:  $RCSfile: v4_emac_top_v.ejava,v $
//          Rev:  $Revision: 1.1.2.16 $
//
//      Company:  Xilinx
// Contributors:  M. Low
//
//   Disclaimer:  XILINX IS PROVIDING THIS DESIGN, CODE, OR
//                INFORMATION "AS IS" SOLELY FOR USE IN DEVELOPING
//                PROGRAMS AND SOLUTIONS FOR XILINX DEVICES.  BY
//                PROVIDING THIS DESIGN, CODE, OR INFORMATION AS
//                ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
//                APPLICATION OR STANDARD, XILINX IS MAKING NO
//                REPRESENTATION THAT THIS IMPLEMENTATION IS FREE
//                FROM ANY CLAIMS OF INFRINGEMENT, AND YOU ARE
//                RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY
//                REQUIRE FOR YOUR IMPLEMENTATION.  XILINX
//                EXPRESSLY DISCLAIMS ANY WARRANTY WHATSOEVER WITH
//                RESPECT TO THE ADEQUACY OF THE IMPLEMENTATION,
//                INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//                REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE
//                FROM CLAIMS OF INFRINGEMENT, IMPLIED WARRANTIES
//                OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
//                PURPOSE.
//
//                (c) Copyright 2004 Xilinx, Inc.
//                All rights reserved.
//
////////////////////////////////////////////////////////////////////////////////
//
//  temac_embedded_top
//
//  Author: Mary Low
//          Xilinx - Embedded Networking System Engineering Group
//
// Description:  This is the top level Verilog design for the Virtex-4 FX 
//               Ethernet MAC.
//
//               This design also instantiates IOB flip-flops and input/
//               output buffers on the PHY side interface of the Ethernet MAC
//               (GMII/MII or RGMII depending on the chosen Core Generator
//               selection).  It also instantiates DCMs and MGTs if the
//               Ethernet MAC is configured in either SGMII or 1000BASE-X
//               PCS/PMA mode.
//
//               For this initial release of the wrappers, only MII, GMII,
//               and RGMII modes are supported (for the Virtex-4 FX12 devices).
//               SGMII and 1000 BASE-X PCS/PMA modes will be supported once the
//               other FX devices are released.

`timescale 1 ps / 1 ps

////////////////////////////////////////////////////////////////////////////////
// The entity declaration for the top level design.
////////////////////////////////////////////////////////////////////////////////
module temac_embedded_top
(
    // Client Receiver Interface - EMAC0
    EMAC0CLIENTRXD,
    EMAC0CLIENTRXDVLD,
    EMAC0CLIENTRXDVLDMSW,
    EMAC0CLIENTRXGOODFRAME,
    EMAC0CLIENTRXBADFRAME,
    EMAC0CLIENTRXFRAMEDROP,
    EMAC0CLIENTRXDVREG6,
    EMAC0CLIENTRXSTATS,
    EMAC0CLIENTRXSTATSVLD,
    EMAC0CLIENTRXSTATSBYTEVLD,

    // Client Transmitter Interface - EMAC0
    CLIENTEMAC0TXD,
    CLIENTEMAC0TXDVLD,
    CLIENTEMAC0TXDVLDMSW,
    EMAC0CLIENTTXACK,
    CLIENTEMAC0TXFIRSTBYTE,
    CLIENTEMAC0TXUNDERRUN,
    EMAC0CLIENTTXCOLLISION,
    EMAC0CLIENTTXRETRANSMIT,
    CLIENTEMAC0TXIFGDELAY,
    EMAC0CLIENTTXSTATS,
    EMAC0CLIENTTXSTATSVLD,
    EMAC0CLIENTTXSTATSBYTEVLD,

    // MAC Control Interface - EMAC0
    CLIENTEMAC0PAUSEREQ,
    CLIENTEMAC0PAUSEVAL,

    // Clock Signal - EMAC0
    GTX_CLK_0,
    RX_CLIENT_CLK_0,
    TX_CLIENT_CLK_0,

    // GMII Interface - EMAC0
    GMII_TXD_0,
    GMII_TX_EN_0,
    GMII_TX_ER_0,
    GMII_TX_CLK_0,
    GMII_RXD_0,
    GMII_RX_DV_0,
    GMII_RX_ER_0,
    GMII_RX_CLK_0 ,
    MII_TX_CLK_0,
    GMII_COL_0,
    GMII_CRS_0,

    // MDIO Interface - EMAC0
    MDC_0,
    MDIO_IN_0,
    MDIO_OUT_0,
    MDIO_TRI_0,



    // DCR Interface
    DCREMACCLK,
    DCREMACABUS,
    DCREMACREAD,
    DCREMACWRITE,
    DCREMACDBUS,
    EMACDCRACK,
    EMACDCRDBUS,
    DCREMACENABLE,
    DCRHOSTDONEIR,

    HOSTCLK,

    // Asynchronous Reset
    RESET
);

//***************************** Port Declarations ******************************
    // Client Receiver Interface - EMAC0
    output   [7:0]  EMAC0CLIENTRXD;
    output          EMAC0CLIENTRXDVLD;
    output          EMAC0CLIENTRXDVLDMSW;
    output          EMAC0CLIENTRXGOODFRAME;
    output          EMAC0CLIENTRXBADFRAME;
    output          EMAC0CLIENTRXFRAMEDROP;
    output          EMAC0CLIENTRXDVREG6;
    output   [6:0]  EMAC0CLIENTRXSTATS;
    output          EMAC0CLIENTRXSTATSVLD;
    output          EMAC0CLIENTRXSTATSBYTEVLD;

    // Client Transmitter Interface - EMAC0
    input    [7:0]  CLIENTEMAC0TXD;
    input           CLIENTEMAC0TXDVLD;
    input           CLIENTEMAC0TXDVLDMSW;
    output          EMAC0CLIENTTXACK;
    input           CLIENTEMAC0TXFIRSTBYTE;
    input           CLIENTEMAC0TXUNDERRUN;
    output          EMAC0CLIENTTXCOLLISION;
    output          EMAC0CLIENTTXRETRANSMIT;
    input    [7:0]  CLIENTEMAC0TXIFGDELAY;
    output          EMAC0CLIENTTXSTATS;
    output          EMAC0CLIENTTXSTATSVLD;
    output          EMAC0CLIENTTXSTATSBYTEVLD;

    // MAC Control Interface - EMAC0
    input           CLIENTEMAC0PAUSEREQ;
    input   [15:0]  CLIENTEMAC0PAUSEVAL;

    // Clock Signal - EMAC0
    input           GTX_CLK_0;
    output          RX_CLIENT_CLK_0;
    output          TX_CLIENT_CLK_0;

    // GMII Interface - EMAC0
    output   [7:0]  GMII_TXD_0;
    output          GMII_TX_EN_0;
    output          GMII_TX_ER_0;
    output          GMII_TX_CLK_0;
    input    [7:0]  GMII_RXD_0;
    input           GMII_RX_DV_0;
    input           GMII_RX_ER_0;
    input           GMII_RX_CLK_0 ;
    input           MII_TX_CLK_0;
    input           GMII_COL_0;
    input           GMII_CRS_0;

    // MDIO Interface - EMAC0
    output          MDC_0;
    input           MDIO_IN_0;
    output          MDIO_OUT_0;
    output          MDIO_TRI_0;



    // DCR Interface
    input           DCREMACCLK;
    input    [8:9]  DCREMACABUS;
    input           DCREMACREAD;
    input           DCREMACWRITE;
    input   [0:31]  DCREMACDBUS;
    output          EMACDCRACK;
    output  [0:31]  EMACDCRDBUS;
    input           DCREMACENABLE;
    output          DCRHOSTDONEIR;

    input           HOSTCLK;

    // Asynchronous Reset
    input           RESET;

//****************************** Wire Declarations *****************************

    wire            reset_i;

    wire            gtx_clk_ibufg_0_i;
    wire            gtx_clk_bufg_0_i;
    wire            tx_gmii_mii_clk_out_0_i;
    wire            tx_gmii_mii_clk_in_0_i;
    wire            gmii_tx_clk_0_i;
    wire            gmii_tx_en_0_i;
    wire            gmii_tx_er_0_i;
    wire     [7:0]  gmii_txd_0_i;
    wire            mii_tx_clk_ibufg_0_i;
    wire            mii_tx_clk_0_i;
    wire            gmii_col_0_i;
    wire            gmii_crs_0_i;
    wire            gmii_rx_clk_ibufg_0_i;
    wire            gmii_rx_clk_0_i;
    wire            gmii_rx_dv_0_i;
    wire            gmii_rx_dv_delay_0_i;
    wire            gmii_rx_er_0_i;
    wire            gmii_rx_er_delay_0_i;
    wire     [7:0]  gmii_rxd_0_i;
    wire     [7:0]  gmii_rxd_delay_0_i;


//**************************** Register Declarations ***************************

    reg             gmii_tx_en_0_r;
    reg             gmii_tx_er_0_r;
    reg      [7:0]  gmii_txd_0_r;
    reg             gmii_rx_dv_0_r;
    reg             gmii_rx_er_0_r;
    reg      [7:0]  gmii_rxd_0_r;


//***************************** Main Body of Code ******************************

    IBUF reset_ibuf (.I(RESET), .O(reset_i));


    //********** EMAC0 **********
    ////////////////////////////////////////////////////////////////////////////
    // GTX_CLK Clock Management - 125 MHz clock frequency supplied by the user
    ////////////////////////////////////////////////////////////////////////////
    IBUFG gtx_clk_0_ibufg (.I(GTX_CLK_0),         .O(gtx_clk_ibufg_0_i));
    BUFG  gtx_clk_0_bufg  (.I(gtx_clk_ibufg_0_i), .O(gtx_clk_bufg_0_i));

    BUFG tx_gmii_mii_clk_0_bufg
    (
        .I(tx_gmii_mii_clk_out_0_i),
        .O(tx_gmii_mii_clk_in_0_i)
    );



    ////////////////////////////////////////////////////////////////////////////
    // GMII Transmitter Clock Management
    ////////////////////////////////////////////////////////////////////////////
    OBUF gmii_tx_clk_0_obuf (.I(gmii_tx_clk_0_i), .O(GMII_TX_CLK_0));

    ////////////////////////////////////////////////////////////////////////////
    // GMII Transmitter Logic : Drive TX signals through IOBs onto GMII
    // interface
    ////////////////////////////////////////////////////////////////////////////
    // Infer IOB Output flip-flops.
    always @(posedge tx_gmii_mii_clk_in_0_i or posedge reset_i)
    begin
        if (reset_i)
        begin
            gmii_tx_en_0_r <= 1'b0;
            gmii_tx_er_0_r <= 1'b0;
            gmii_txd_0_r   <= 8'h00;
        end
        else
        begin
            gmii_tx_en_0_r <= gmii_tx_en_0_i;
            gmii_tx_er_0_r <= gmii_tx_er_0_i;
            gmii_txd_0_r   <= gmii_txd_0_i;
        end
    end

    // Drive GMII TX signals through Output Buffers and onto PADS
    OBUF gmii_tx_en_0_obuf (.I(gmii_tx_en_0_r), .O(GMII_TX_EN_0));
    OBUF gmii_tx_er_0_obuf (.I(gmii_tx_er_0_r), .O(GMII_TX_ER_0));

    OBUF gmii_txd_0_obuf0 (.I(gmii_txd_0_r[0]), .O(GMII_TXD_0[0]));
    OBUF gmii_txd_0_obuf1 (.I(gmii_txd_0_r[1]), .O(GMII_TXD_0[1]));
    OBUF gmii_txd_0_obuf2 (.I(gmii_txd_0_r[2]), .O(GMII_TXD_0[2]));
    OBUF gmii_txd_0_obuf3 (.I(gmii_txd_0_r[3]), .O(GMII_TXD_0[3]));
    OBUF gmii_txd_0_obuf4 (.I(gmii_txd_0_r[4]), .O(GMII_TXD_0[4]));
    OBUF gmii_txd_0_obuf5 (.I(gmii_txd_0_r[5]), .O(GMII_TXD_0[5]));
    OBUF gmii_txd_0_obuf6 (.I(gmii_txd_0_r[6]), .O(GMII_TXD_0[6]));
    OBUF gmii_txd_0_obuf7 (.I(gmii_txd_0_r[7]), .O(GMII_TXD_0[7]));

    ////////////////////////////////////////////////////////////////////////////
    // GMII Receiver Clock Management
    ////////////////////////////////////////////////////////////////////////////
    IBUFG gmii_rx_clk_0_ibufg (.I(GMII_RX_CLK_0), .O(gmii_rx_clk_ibufg_0_i));
    BUFG  gmii_rx_clk_0_bufg  (.I(gmii_rx_clk_ibufg_0_i), .O(gmii_rx_clk_0_i));

    ////////////////////////////////////////////////////////////////////////////
    // GMII Receiver Logic : Receive RX signals through IOBs from GMII
    // interface
    ////////////////////////////////////////////////////////////////////////////
    // Drive input GMII Rx signals from PADS through Input Buffers and then 
    // use IDELAYs to provide Zero-Hold Time Delay ?!?!?
    // Should the C, CE, INC, and RST ports be connected to GND or left OPEN ?!
    IBUF gmii_rx_dv_0_ibuf (.I(GMII_RX_DV_0), .O(gmii_rx_dv_0_i));

    IDELAY gmii_rx_dv_0_delay
    (
        .I(gmii_rx_dv_0_i),
        .O(gmii_rx_dv_delay_0_i),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IBUF gmii_rx_er_0_ibuf (.I(GMII_RX_ER_0), .O(gmii_rx_er_0_i));

    IDELAY gmii_rx_er_0_delay
    (
        .I(gmii_rx_er_0_i),
        .O(gmii_rx_er_delay_0_i),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IBUF gmii_rxd_0_ibuf0 (.I(GMII_RXD_0[0]), .O(gmii_rxd_0_i[0]));
    IBUF gmii_rxd_0_ibuf1 (.I(GMII_RXD_0[1]), .O(gmii_rxd_0_i[1]));
    IBUF gmii_rxd_0_ibuf2 (.I(GMII_RXD_0[2]), .O(gmii_rxd_0_i[2]));
    IBUF gmii_rxd_0_ibuf3 (.I(GMII_RXD_0[3]), .O(gmii_rxd_0_i[3]));
    IBUF gmii_rxd_0_ibuf4 (.I(GMII_RXD_0[4]), .O(gmii_rxd_0_i[4]));
    IBUF gmii_rxd_0_ibuf5 (.I(GMII_RXD_0[5]), .O(gmii_rxd_0_i[5]));
    IBUF gmii_rxd_0_ibuf6 (.I(GMII_RXD_0[6]), .O(gmii_rxd_0_i[6]));
    IBUF gmii_rxd_0_ibuf7 (.I(GMII_RXD_0[7]), .O(gmii_rxd_0_i[7]));

    IDELAY gmii_rxd_0_delay0
    (
        .I(gmii_rxd_0_i[0]),
        .O(gmii_rxd_delay_0_i[0]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay1
    (
        .I(gmii_rxd_0_i[1]),
        .O(gmii_rxd_delay_0_i[1]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay2
    (
        .I(gmii_rxd_0_i[2]),
        .O(gmii_rxd_delay_0_i[2]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay3
    (
        .I(gmii_rxd_0_i[3]),
        .O(gmii_rxd_delay_0_i[3]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay4
    (
        .I(gmii_rxd_0_i[4]),
        .O(gmii_rxd_delay_0_i[4]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay5
    (
        .I(gmii_rxd_0_i[5]),
        .O(gmii_rxd_delay_0_i[5]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay6
    (
        .I(gmii_rxd_0_i[6]),
        .O(gmii_rxd_delay_0_i[6]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    IDELAY gmii_rxd_0_delay7
    (
        .I(gmii_rxd_0_i[7]),
        .O(gmii_rxd_delay_0_i[7]),
        .C(),
        .CE(),
        .INC(),
        .RST()
    );

    // Infer IOB Input flip-flops
    always @(posedge gmii_rx_clk_0_i or posedge reset_i)
    begin
        if (reset_i)
        begin
            gmii_rx_dv_0_r <= 1'b0;
            gmii_rx_er_0_r <= 1'b0;
            gmii_rxd_0_r   <= 8'h00;
        end
        else
        begin
            gmii_rx_dv_0_r <= gmii_rx_dv_delay_0_i;
            gmii_rx_er_0_r <= gmii_rx_er_delay_0_i;
            gmii_rxd_0_r   <= gmii_rxd_delay_0_i;
        end
    end

    // MII_TX_CLK
    IBUFG mii_tx_clk_0_ibufg (.I(MII_TX_CLK_0), .O(mii_tx_clk_ibufg_0_i));
    BUFG  mii_tx_clk_0_bufg  (.I(mii_tx_clk_ibufg_0_i), .O(mii_tx_clk_0_i));

    // Half Duplex signals for tri-speed mode
    IBUF gmii_col_0_obuf (.I(GMII_COL_0), .O(gmii_col_0_i));
    IBUF gmii_crs_0_obuf (.I(GMII_CRS_0), .O(gmii_crs_0_i));



    ////////////////////////////////////////////////////////////////////////////
    // Receive & Transmit Client Clock Management when configured in 8-bit mode
    ////////////////////////////////////////////////////////////////////////////
    BUFG rx_client_clk_0_bufg
    (
        .I(rx_client_clk_out_0_i),
        .O(rx_client_clk_in_0_i)
    );

    BUFG tx_client_clk_0_bufg
    (
        .I(tx_client_clk_out_0_i),
        .O(tx_client_clk_in_0_i)
    );

    assign RX_CLIENT_CLK_0 = rx_client_clk_in_0_i;
    assign TX_CLIENT_CLK_0 = tx_client_clk_in_0_i;


    ////////////////////////////////////////////////////////////////////////////
    // Instantiate V4 EMAC
    ////////////////////////////////////////////////////////////////////////////
    temac_embedded v4_emac_top
    (
        // Client Receiver Interface - EMAC0
        .EMAC0CLIENTRXCLIENTCLKOUT      (rx_client_clk_out_0_i),
        .CLIENTEMAC0RXCLIENTCLKIN       (rx_client_clk_in_0_i),
        .EMAC0CLIENTRXD                 (EMAC0CLIENTRXD),
        .EMAC0CLIENTRXDVLD              (EMAC0CLIENTRXDVLD),
        .EMAC0CLIENTRXDVLDMSW           (EMAC0CLIENTRXDVLDMSW),
        .EMAC0CLIENTRXGOODFRAME         (EMAC0CLIENTRXGOODFRAME),
        .EMAC0CLIENTRXBADFRAME          (EMAC0CLIENTRXBADFRAME),
        .EMAC0CLIENTRXFRAMEDROP         (EMAC0CLIENTRXFRAMEDROP),
        .EMAC0CLIENTRXDVREG6            (EMAC0CLIENTRXDVREG6),
        .EMAC0CLIENTRXSTATS             (EMAC0CLIENTRXSTATS),
        .EMAC0CLIENTRXSTATSVLD          (EMAC0CLIENTRXSTATSVLD),
        .EMAC0CLIENTRXSTATSBYTEVLD      (EMAC0CLIENTRXSTATSBYTEVLD),

        // Client Transmitter Interface - EMAC0
        .EMAC0CLIENTTXCLIENTCLKOUT      (tx_client_clk_out_0_i),
        .CLIENTEMAC0TXCLIENTCLKIN       (tx_client_clk_in_0_i),
        .CLIENTEMAC0TXD                 (CLIENTEMAC0TXD),
        .CLIENTEMAC0TXDVLD              (CLIENTEMAC0TXDVLD),
        .CLIENTEMAC0TXDVLDMSW           (CLIENTEMAC0TXDVLDMSW),
        .EMAC0CLIENTTXACK               (EMAC0CLIENTTXACK),
        .CLIENTEMAC0TXFIRSTBYTE         (CLIENTEMAC0TXFIRSTBYTE),
        .CLIENTEMAC0TXUNDERRUN          (CLIENTEMAC0TXUNDERRUN),
        .EMAC0CLIENTTXCOLLISION         (EMAC0CLIENTTXCOLLISION),
        .EMAC0CLIENTTXRETRANSMIT        (EMAC0CLIENTTXRETRANSMIT),
        .CLIENTEMAC0TXIFGDELAY          (CLIENTEMAC0TXIFGDELAY),
        .EMAC0CLIENTTXSTATS             (EMAC0CLIENTTXSTATS),
        .EMAC0CLIENTTXSTATSVLD          (EMAC0CLIENTTXSTATSVLD),
        .EMAC0CLIENTTXSTATSBYTEVLD      (EMAC0CLIENTTXSTATSBYTEVLD),

        // MAC Control Interface - EMAC0
        .CLIENTEMAC0PAUSEREQ            (CLIENTEMAC0PAUSEREQ),
        .CLIENTEMAC0PAUSEVAL            (CLIENTEMAC0PAUSEVAL),

        // Clock Signal - EMAC0
        .GTX_CLK_0                      (gtx_clk_bufg_0_i),
        .EMAC0CLIENTTXGMIIMIICLKOUT     (tx_gmii_mii_clk_out_0_i),
        .CLIENTEMAC0TXGMIIMIICLKIN      (tx_gmii_mii_clk_in_0_i),

        // GMII Interface - EMAC0
        .GMII_TXD_0                     (gmii_txd_0_i),
        .GMII_TX_EN_0                   (gmii_tx_en_0_i),
        .GMII_TX_ER_0                   (gmii_tx_er_0_i),
        .GMII_TX_CLK_0                  (gmii_tx_clk_0_i),
        .GMII_RXD_0                     (gmii_rxd_0_r),
        .GMII_RX_DV_0                   (gmii_rx_dv_0_r),
        .GMII_RX_ER_0                   (gmii_rx_er_0_r),
        .GMII_RX_CLK_0                  (gmii_rx_clk_0_i),
        .MII_TX_CLK_0                   (mii_tx_clk_0_i),
        .GMII_COL_0                     (gmii_col_0_i),
        .GMII_CRS_0                     (gmii_crs_0_i),

        // MDIO Interface - EMAC0
        .MDC_0                          (MDC_0),
        .MDIO_IN_0                      (MDIO_IN_0),
        .MDIO_OUT_0                     (MDIO_OUT_0),
        .MDIO_TRI_0                     (MDIO_TRI_0),



        // DCR Interface
        .DCREMACCLK                     (DCREMACCLK),
        .DCREMACABUS                    (DCREMACABUS),
        .DCREMACREAD                    (DCREMACREAD),
        .DCREMACWRITE                   (DCREMACWRITE),
        .DCREMACDBUS                    (DCREMACDBUS),
        .EMACDCRACK                     (EMACDCRACK),
        .EMACDCRDBUS                    (EMACDCRDBUS),
        .DCREMACENABLE                  (DCREMACENABLE),
        .DCRHOSTDONEIR                  (DCRHOSTDONEIR),
        .HOSTCLK                        (HOSTCLK),

        // Asynchronous Reset
        .RESET                          (reset_i)
        );

endmodule
