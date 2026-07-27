//------------------------------------------------------------------------
//-- Title      : Clock generator Top Level
//-- Project    : Tri-Mode Ethernet MAC
//------------------------------------------------------------------------
//-- File       : clk_gen.v
//-- Author     : Xilinx Inc.
//------------------------------------------------------------------------
//-- Copyright (c) 2004 Xilinx Inc.
//------------------------------------------------------------------------
//-- Description: This file contains the top level for the Tri-Mode 
//--              Ethernet MAC clock module.
//------------------------------------------------------------------------
`timescale 1 ns/1 ps

module clk_gen #(
  PARAMETER   C_HAS_RGMII   = 0,
  PARAMETER   C_HAS_GMII    = 0,
  PARAMETER   C_HAS_ENABLES = 0
)
(
  input   reset,
  input   speed_is_100,       // c_has_rgmii
  input   speed_is_10_100,
  input   rx_clk,
  input   clk,
  input   mii_tx_clk,         // c_has_gmii
  output  rx_core_clk,        // ! c_has_enables
  output  rx_gmii_mii_clk,
  output  tx_core_clk,        // ! c_has_enables
  output  tx_gmii_mii_clk90,  // c_has_rgmii
  output  tx_gmii_mii_clk
);
  
  rx_clk_gen receive_clock (
    .reset            (reset),
    .speed_is_10_100  (speed_is_10_100),
    .rx_clk           (rx_clk),
    .rx_core_clk      (rx_core_clk), // ! c_has_enables
    .rx_gmii_mii_clk  (rx_gmii_mii_clk)
  );

  tx_clk_gen #(
    .C_HAS_RGMII    (C_HAS_RGMII),
    .C_HAS_GMII     (C_HAS_GMII),
    .C_HAS_ENABLES  (C_HAS_ENABLES)
  )
  transmit_clock (
    .reset              (reset),
    .clk                (clk),
    .mii_tx_clk         (mii_tx_clk),
    .speed_is_10_100    (speed_is_10_100),
    .speed_is_100       (speed_is_100),
    .tx_core_clk        (tx_core_clk), // ! c_has_enables
    .tx_gmii_mii_clk    (tx_gmii_mii_clk),
    .tx_gmii_mii_clk90  (tx_gmii_mii_clk90)
  );

endmodule

