<: boolean c_has_rgmii = getBooleanValue("c_has_rgmii"); :>
<: boolean c_has_gmii = getBooleanValue("c_has_gmii"); :>
<: boolean c_has_enables = getBooleanValue("c_has_enables"); :>
//------------------------------------------------------------------------
//-- Title      : RX Clock generator 
//-- Project    : Tri-Mode Ethernet MAC
//------------------------------------------------------------------------
//-- File       : rx_clk_gen.v
//-- Author     : Xilinx Inc.
//------------------------------------------------------------------------
//-- Copyright (c) 2004 Xilinx Inc.
//------------------------------------------------------------------------
module rx_clk_gen (
  input  reset;
  input  speed_is_10_100;
  input  rx_clk;
  output rx_core_clk;
  output rx_gmii_mii_clk;
);

  wire rx_clk_bufg;
  wire rx_clk0;
  wire rx_gmii_mii_clk_int;
  wire dcm_reset;
  wire int_rx_gmii_mii_clk_div2;
  
   // A DCM must be used with Spartan3 and virtex4 devices to meet 
   // the GMII input setup and hold specifications.
   // Note: Phase shift is set in UCF file. 
   DCM gmii_rxc_dcm ( 
         .CLKIN(rx_clk),
         .CLKFB(rx_gmii_mii_clk_int),
         .DSSEN(1'b0),
         .PSINCDEC(1'b0),
         .PSEN(1'b0),
         .PSCLK(1'b0),
         .RST(dcm_reset),
         .CLK0(rx_clk0),
         .LOCKED());

   BUFGMUX bufg_gmii_rx_clk (
         .I0(rx_clk0),
         .I1(rx_clk),
         .S(speed_is_10_100),
         .O(rx_gmii_mii_clk_int));

   assign dcm_reset       = reset | speed_is_10_100;
   assign rx_gmii_mii_clk = rx_gmii_mii_clk_int;                     
   
<: } else { :>
   // Route gmii_rx_clk_ibufg through a BUFG and onto global clock routing
   BUFG bufg_gmii_rx_clk (.I(rx_clk), .O(rx_gmii_mii_clk));
<: } :>

<: if (!(c_has_enables)) { :>
//-- When speed is 10/100, core clock is RX_CLK divided by 2.

  clk_half int_clk_div2_gen
    (.reset(1'b0),
     .clk(rx_clk),
     .clk_div2(int_rx_gmii_mii_clk_div2)
      );
    
  BUFGMUX BUFGMUX_RX_SPEED_CLK
    (.O(rx_core_clk),
<: if (c_family.equals("spartan3") || c_family.equals("virtex4") || c_has_rgmii) { :>
     .I0(rx_clk0),
<: } else { :>
     .I0(rx_clk),
<: } :>
     .I1(int_rx_gmii_mii_clk_div2),
     .S(speed_is_10_100)
      );
<: } :>
  

endmodule

