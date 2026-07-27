------------------------------------------------------------------------
-- Title      : Clock generator Top Level
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : clk_gen.vhd
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2004 Xilinx Inc.
------------------------------------------------------------------------
-- Description: This file contains the top level for the Tri-Mode 
--              Ethernet MAC clock module. 4 clocks are generated. 
--              RX_CORE_CLK and TX_CORE_CLK operate at 125MHz at 1Gb/s, 
--              12.5MHz at 100Mb/s and 1.25MHz at 10Mb/s. These are used 
--              to clock the receiver and transmitter engines 
--              in the core. If present, the address filter is also 
--              clocked on RX_CORE_CLK. They are also intended to clock 
--              the users client logic.  
--              RX_GMII_MII_CLK and TX_GMII_MII_CLK operate at 125MHz at 
--              1Gb/s, 25MHz at 100Mb/s and 2.5MHz at 10Mb/s. These are 
--              used to clock the receiver and transmitter GMII and MII
--              interfaces.              


library ieee;
use ieee.std_logic_1164.all;

library work;
use work.CLK_PACK.all;

entity clk_gen is
  
  port (

    RESET               : in  std_logic;
    SPEED_IS_10_100     : in  std_logic;
    SPEED_IS_100        : in  std_logic;
    RX_CLK              : in  std_logic;
    
    CLK                 : in  std_logic;
    MII_TX_CLK          : in  std_logic;
    RX_CORE_CLK         : out std_logic;
    RX_GMII_MII_CLK     : out std_logic;
    TX_GMII_MII_CLK     : out std_logic;
    TX_CORE_CLK         : out std_logic
    );
  
end clk_gen;

architecture rtl of clk_gen is

  signal TX_CORE_CLK_INT : std_logic;

begin

  RECEIVE_CLOCK : RX_CLK_GEN 
    port map (
      RESET               => RESET,
      SPEED_IS_10_100     => SPEED_IS_10_100,
      RX_CLK              => RX_CLK,
      TX_CORE_CLK         => TX_CORE_CLK_INT,
      CLK                 => CLK,    
      RX_CORE_CLK         => RX_CORE_CLK,
      RX_GMII_MII_CLK     => RX_GMII_MII_CLK
      );

  TRANSMIT_CLOCK : TX_CLK_GEN
    port map (
      RESET               => RESET,
      CLK                 => CLK,
      MII_TX_CLK          => MII_TX_CLK,
      SPEED_IS_10_100     => SPEED_IS_10_100,
      SPEED_IS_100        => SPEED_IS_100,
      TX_GMII_MII_CLK     => TX_GMII_MII_CLK,    
      TX_CORE_CLK         => TX_CORE_CLK_INT
    );

    TX_CORE_CLK <= TX_CORE_CLK_INT;
  
end rtl;
