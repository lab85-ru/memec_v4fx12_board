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
//--              Ethernet MAC clock module. 4 clocks are generated. 
//--              RX_CORE_CLK and TX_CORE_CLK operate at 125MHz at 1Gb/s, 
//--              12.5MHz at 100Mb/s and 1.25MHz at 10Mb/s. These are used 
//--              to clock the receiver and transmitter engines 
//--              in the core. If present, the address filter is also 
//--              clocked on RX_CORE_CLK. They are also intended to clock 
//--              the users client logic.  
//--              RX_GMII_MII_CLK and TX_GMII_MII_CLK operate at 125MHz at 
//--              1Gb/s, 25MHz at 100Mb/s and 2.5MHz at 10Mb/s. These are 
//--              used to clock the receiver and transmitter GMII and MII
//--              interfaces.

module clk_gen (
    reset,
    speed_is_10_100,
    speed_is_100,
    rx_clk,
    clk,
    mii_tx_clk,
    rx_core_clk,
    rx_gmii_mii_clk,
    tx_gmii_mii_clk,
    tx_core_clk
    );
  
  input  reset;
  input  speed_is_10_100;
  input  speed_is_100;
  input  rx_clk;
  input  clk;
  input  mii_tx_clk;
  output rx_core_clk;
  output rx_gmii_mii_clk;
  output tx_gmii_mii_clk;
  output tx_core_clk;

  wire tx_core_clk_int;

  assign tx_core_clk = tx_core_clk_int;

  rx_clk_gen receive_clock(
      .reset(reset),
      .speed_is_10_100(speed_is_10_100),
      .rx_clk(rx_clk),
      .tx_core_clk(tx_core_clk_int),
      .clk(clk),    
      .rx_core_clk(rx_core_clk),
      .rx_gmii_mii_clk(rx_gmii_mii_clk));

  tx_clk_gen transmit_clock(
      .reset(reset),
      .clk(clk),
      .mii_tx_clk(mii_tx_clk),
      .speed_is_10_100(speed_is_10_100),
      .speed_is_100(speed_is_100),
      .tx_gmii_mii_clk(tx_gmii_mii_clk),    
      .tx_core_clk(tx_core_clk_int));

endmodule
