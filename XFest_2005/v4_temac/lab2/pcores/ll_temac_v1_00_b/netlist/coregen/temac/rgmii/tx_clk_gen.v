//------------------------------------------------------------------------
//-- Title      : Transmitter Clock Generator
//-- Project    : Tri-Mode Ethernet MAC
//------------------------------------------------------------------------
//-- File       : tx_clk_gen.vhd
//-- Author     : Xilinx Inc.
//------------------------------------------------------------------------
//-- Copyright (c) 2004 Xilinx Inc.
//------------------------------------------------------------------------
<: if (c_has_gmii) { :>

module tx_clk_gen #(
  PARAMETER   C_HAS_RGMII   = 0,
  PARAMETER   C_HAS_GMII    = 0,
  PARAMETER   C_HAS_ENABLES = 0
)
(
  input reset,
  input clk,
  input mii_tx_clk,
  input speed_is_10_100,
  input  speed_is_100;
  output tx_core_clk, // !c_has_enables
  output tx_gmii_mii_clk;
  output tx_gmii_mii_clk90;
);

  wire mii_tx_clk_div2; // c_has_gmii && ! c_has_enables

  // signals for rgmii
  wire clk_25mhz;
  wire clk_2_5mhz;
  wire clk_12_5mhz;
  wire clk_1_25mhz; // ! c_has_enables
  wire clk_25mhz_90;
  wire clk_2_5mhz_90;
  wire clk_12_5mhz_90;
  wire tx_clk0;
  wire tx_clk90;
  wire tx_clk270;
  reg  speed_sel_tx_mii_clk;
  reg  speed_sel_tx_core_clk; // ! c_has_enables
  reg  speed_sel_tx_mii_clk_90;


  ////////////////////////////////////////////////////////////////////////////
  // GMII Implementation
  ////////////////////////////////////////////////////////////////////////////
  generate
    if (C_HAS_GMII && !C_HAS_ENABLES)
    begin : clk_half_gmii_not_enables
      clk_half mii_div2_clk_gen (
        .reset    (1'b0),
        .clk      (mii_tx_clk),
        .clk_div2 (mii_tx_clk_div2)
      );
    end
  endgenerate

  // Generate TX_GMII_MII_CLK.
  // In 1000 we select GTX_CLK (CLK) to provide this. At 10/100 we use 
  // the MII interface clock (MII_TX_CLK). 
  generate
    if (C_HAS_GMII)
    begin : bufgmux_speed_clk_gmii
      BUFGMUX BUFGMUX_SPEED_CLK (
        .O  (tx_gmii_mii_clk),
        .I0 (clk),
        .I1 (mii_tx_clk),
        .S  (speed_is_10_100)
      );
    end
  endgenerate

  generate
    if (C_HAS_GMII && !C_HAS_ENABLES)
    begin : bufgmux_srgmii_clk_gmii_not_enables
      BUFGMUX BUFGMUX_SRGMII_CLK (
        .O(tx_core_clk),
        .I0(clk),
        .I1(mii_tx_clk_div2),
        .S(speed_is_10_100)
      );
    end
  endgenerate

  ////////////////////////////////////////////////////////////////////////////
  // RGMII Implementation
  ////////////////////////////////////////////////////////////////////////////
  
  // Use a DCM to generate the 2ns set-up and hold time
  // at the transmitter output at 1000Mb/s
  generate
    if (C_HAS_RGMII)
    begin : rgmii_tx_dcm_inst
      DCM RGMII_TX_DCM (
        .CLKIN    (clk),
        .CLKFB    (tx_clk0),
        .DSSEN    (1'b0),
        .PSINCDEC (1'b0),
        .PSEN     (1'b0),
        .PSCLK    (1'b0),
        .RST      (reset),
        .CLK0     (tx_clk0),
        .CLK90    (tx_clk90),
        .CLK270   (tx_clk270),
        .LOCKED   ()
      );
    end
  endgenerate

  // From 125Mhz, generated 25Mhz, 2.5Mhz, 12.5Mhz and 1.25Mhz
  generate
    if (C_HAS_RGMII)
    begin : ethernet_clk_10mhz_100mhz_gen_inst
      
      johnson_cntr ethernet_clk_100mhz_gen (
        .reset      (reset),
        .clk        (tx_clk0),
        .clk_div10  (clk_12_5mhz),
        .clk_div5   (clk_25mhz)
      );

      johnson_cntr ethernet_clk_10mhz_gen (
        .reset      (reset),
        .clk        (clk_12_5mhz),
        .clk_div10  (clk_1_25mhz), // ! c_has_enable
        .clk_div5   (clk_2_5mhz)
      );
    end
  endgenerate

  // Select between the johnson counter outputs depending on the 
  // state of the SPEED_IS_100 line.
  generate
    if (C_HAS_RGMII)
    begin : ethernet_clk_10mhz_100mhz_gen_inst
      assign speed_sel_tx_mii_clk = (speed_is_100) ? clk_25mhz:clk_2_5mhz;
    end
  endgenerate

  generate
    if (C_HAS_RGMII && !C_HAS_ENABLE)
    begin : speed_sel_tx_core_clk_generate
      assign speed_sel_tx_core_clk = (speed_is_100) ? clk_12_5mhz:clk_1_25mhz;
    end
  endgenerate

  // Now generate the clocks based on speed of 10/100 or 1000. 
  // If 10/100, take the Johnson counter generated clock
  // If 1000, take the clock from GTX_CLK
  generate
    if (C_HAS_RGMII)
    begin : bufgmux_rgmii_inst
      BUFGMUX BUFGMUX_SPEED_CLK (
        .O  (tx_gmii_mii_clk),
        .I0 (tx_clk0),
        .I1 (speed_sel_tx_mii_clk),
        .S  (speed_is_10_100)
      );
    end
  endgenerate

  generate
    if (C_HAS_RGMII && !C_HAS_ENABLE)
    begin : bufgmux_rgmii_no_enables_inst
      BUFGMUX BUFGMUX_SRGMII_CLK (
        .O(tx_core_clk),
        .I0(tx_clk0),
        .I1(speed_sel_tx_core_clk),
        .S(speed_is_10_100)
      );
    end
  endgenerate

  // To maintain the 2ns set-up and hold requirement we need to use the 90 
  // degrees out of phase clock output to generate the rgmii_txc output.
  // From 125Mhz, generated 25Mhz, 2.5Mhz, 12.5Mhz and 1.25Mhz
  generate
    if (C_HAS_RGMII)
    begin : ethernet_clk_10mhz_100mhz_gen_90_inst
      johnson_cntr ethernet_clk_100mhz_gen_90 (
        .reset(reset),
        .clk(tx_clk270),
        .clk_div10(clk_12_5mhz_90),
        .clk_div5(clk_25mhz_90)
      );

      johnson_cntr ethernet_clk_10mhz_gen_90 (
        .reset(reset),
        .clk(clk_12_5mhz_90),
        .clk_div10(),
        .clk_div5(clk_2_5mhz_90)
      );
    end
  endgenerate

  // Select between the johnson counter outputs depending on the 
  // state of the SPEED_IS_100 line.
  generate
    if (C_HAS_RGMII)
    begin : tx_gmii_mii_clk90_rgmii_generate
      assign speed_sel_tx_mii_clk_90 = (speed_is_100) ? 
                clk_25mhz_90:clk_2_5mhz_90;

      BUFGMUX BUFGMUXCLK90 (
        .I0(tx_clk90),
        .I1(speed_sel_tx_mii_clk_90),
        .S(speed_is_10_100),
        .O(tx_gmii_mii_clk90)
      );
    end
  endgenerate

endmodule



