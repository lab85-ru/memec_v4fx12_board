 
//------------------------------------------------------------------------
//-- Title      : Transmitter Clock Generator
//-- Project    : Tri-Mode Ethernet MAC
//------------------------------------------------------------------------
//-- File       : tx_clk_gen.vhd
//-- Author     : Xilinx Inc.
//------------------------------------------------------------------------
//-- Copyright (c) 2004 Xilinx Inc.
//------------------------------------------------------------------------
//-- Description:  This module takes CLK (GTX_CLK from top level) and generates
//--               the clocks needed to run the TX portion of the EMAC.
//--
//--   GTX_CLK is the 125Mhz user clock, GMII_TX_CLK is
//--   provided by the PHY at the rate of the interface
//--
//--                    1G            100 M           10 M
//--   GTX_CLK          125   MHZ     25 MHZ          2.5  MHZ
//--   GMII_MII_CLK     GTX_CLK       MII_TX_CLK      MII_TX_CLK
//--   CORE_CLK         GTX_CLK       MII_TX_CLK/2    MII_TX_CLK/2 
//------------------------------------------------------------------------

module tx_clk_gen
  (reset,
   clk,
   mii_tx_clk,
   speed_is_10_100,
   speed_is_100,
   tx_gmii_mii_clk,
   tx_core_clk
  );

  input  reset;
  input  clk;
  input  mii_tx_clk;
  input  speed_is_10_100;
  input  speed_is_100;
  output tx_gmii_mii_clk;
  output tx_core_clk;

  wire clk_25mhz;
  wire clk_2_5mhz;
  wire clk_12_5mhz;
  wire clk_1_25mhz;

  wire speed_sel_tx_mii_clk;
  wire speed_sel_tx_core_clk;

  wire int_mii_tx_clk;
  wire mii_tx_clk_div2;
  wire tx_core_clk_srgmii;
  wire int_tx_core_clk;
  wire int_tx_core_clk_div2;
  wire tx_gmii_mii_clk_out;




//-- For 10/100 mode, select for 25 and 12.5 for 100Mbps, 12 and 1.25 for 10Mbps
  
  MUXF5 BUFGMUX_MIICLK_SPEED
    (.O(speed_sel_tx_mii_clk),
     .I0(clk_2_5mhz),
     .I1(clk_25mhz),
     .S(speed_is_100)
      );

  MUXF5 BUFGMUX_CORECLK_SPEED
    (.O(speed_sel_tx_core_clk),
     .I0(clk_1_25mhz),
     .I1(clk_12_5mhz),
     .S(speed_is_100)
      );  


//-- In 10/100 mode take clock from external TX_MII_CLK from the PHY.

  assign int_mii_tx_clk = mii_tx_clk;

  clk_half mii_div2_clk_gen
    (.reset(1'b0),
     .clk(mii_tx_clk),
     .clk_div2(mii_tx_clk_div2));

  assign tx_core_clk_srgmii = mii_tx_clk_div2;


//-- Now generate CORE_CLK and MII_CLK based on speed of 10/100 or 1000. 


  BUFGMUX BUFGMUX_SPEED_CLK
    (.O(tx_gmii_mii_clk_out),
     .I0(clk),
     .I1(int_mii_tx_clk),
     .S(speed_is_10_100)
      );


  BUFGMUX BUFGMUX_SRGMII_CLK
    (.O(int_tx_core_clk),
     .I0(clk),
     .I1(tx_core_clk_srgmii),
     .S(speed_is_10_100)
      );

  assign tx_core_clk = int_tx_core_clk;
      
  assign tx_gmii_mii_clk = tx_gmii_mii_clk_out;       

endmodule
