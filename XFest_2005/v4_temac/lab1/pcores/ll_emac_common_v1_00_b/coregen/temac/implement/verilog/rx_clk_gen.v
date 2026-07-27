//------------------------------------------------------------------------
//-- Title      : RX Clock generator 
//-- Project    : Tri-Mode Ethernet MAC
//------------------------------------------------------------------------
//-- File       : rx_clk_gen.v
//-- Author     : Xilinx Inc.
//------------------------------------------------------------------------
//-- Copyright (c) 2004 Xilinx Inc.
//------------------------------------------------------------------------
//-- Description:  This module takes the GMII_MII_RX_CLK 
//--               (named RX_CLK in this module)
//--               from the phy interface and generates the necessary clocks
//--               for running the receiver part of the EMAC core.
//--               Using GMII/MII/RGMII interafce, RX_CLK = 125, 25 or 2.5Mhz 
//--               depending on the speed.  RX_CORE_CLK = 125, 12.5 or 1.25.

module rx_clk_gen
  (reset,
   speed_is_10_100,
   rx_clk,
   tx_core_clk,
   clk,
   rx_core_clk,
   rx_gmii_mii_clk
  );

  input  reset;
  input  speed_is_10_100;
  input  rx_clk;
  input  tx_core_clk;
  input  clk;
  output rx_core_clk;
  output rx_gmii_mii_clk;
  
  wire int_rx_gmii_mii_clk;
  wire int_rx_gmii_mii_clk_div2;
  wire mode_sel_rx_core_clk;
  wire mode_sel_rx_core_clk_div2;
  wire speed_sel_rx_core_clk;
  wire speed_sel_rx_core_clk_div2;
  wire overclocking_or_pcs_pma;
  wire int_rx_gmii_mii_clk_1;

  assign rx_gmii_mii_clk = rx_clk;

//-- When speed is 10/100, core clock is RX_CLK divided by 2.

  clk_half int_clk_div2_gen
    (.reset(1'b0),
     .clk(rx_clk),
     .clk_div2(int_rx_gmii_mii_clk_div2)
      );
    
  BUFGMUX BUFGMUX_RX_SPEED_CLK
    (.O(rx_core_clk),
     .I0(rx_clk),
     .I1(int_rx_gmii_mii_clk_div2),
     .S(speed_is_10_100)
      );
  

endmodule
