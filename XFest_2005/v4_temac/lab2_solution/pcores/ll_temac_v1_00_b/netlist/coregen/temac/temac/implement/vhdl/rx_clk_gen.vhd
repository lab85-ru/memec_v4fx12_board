------------------------------------------------------------------------
-- Title      : RX Clock generator 
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : rx_clk_gen.vhd
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2004 Xilinx Inc.
------------------------------------------------------------------------
-- Description:  This module takes the GMII_MII_RX_CLK 
--               (named RX_CLK in this module)
--               from the phy interface and generates the necessary clocks
--               for running the receiver part of the EMAC core.
--               Using GMII/MII/RGMII interafce, RX_CLK = 125, 25 or 2.5Mhz 
--               depending on the speed.  RX_CORE_CLK = 125, 12.5 or 1.25.

library IEEE;

use IEEE.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

library unisim;
use unisim.vcomponents.all;

library work;
use work.CLK_PACK.all;

entity RX_CLK_GEN is
  
  port (

    RESET               : in  std_logic;       -- Global Asynchronous Reset
    SPEED_IS_10_100     : in  std_logic;       -- Medium is 10Mpbs or 100Mbps
    RX_CLK              : in  std_logic;       -- Clock input from PHY at 125Mhz, 25Mhz or 2.5Mhz
    
    TX_CORE_CLK         : in  std_logic;       -- Core Clk from transmitter side.
                                               -- RX_CORE_CLK = TX_CORE_CLK in SGMII/PCS_PMA mode
    CLK                 : in  std_logic;       -- 125Mhz clock.  In SGMII mode RX_GMII_MII_CLK = CLK    
    RX_CORE_CLK         : out std_logic;       -- internal to ASIC for running the CORE blocks.
    RX_GMII_MII_CLK     : out std_logic        -- internal to ASIC for running the GMII/MII blocks
    );
  
end RX_CLK_GEN;


architecture rtl of RX_CLK_GEN is
  
  signal INT_RX_GMII_MII_CLK            : std_logic;
  signal INT_RX_GMII_MII_CLK_DIV2       : std_logic;
  signal MODE_SEL_RX_CORE_CLK           : std_logic;
  signal MODE_SEL_RX_CORE_CLK_DIV2      : std_logic;  
  signal SPEED_SEL_RX_CORE_CLK          : std_logic;  
  signal SPEED_SEL_RX_CORE_CLK_DIV2     : std_logic;
  signal OVERCLOCKING_OR_PCS_PMA        : std_logic;
  signal INT_RX_GMII_MII_CLK_1          : std_logic;

  signal GND                            : std_logic;
  
begin

  GND <= '0';
  

  RX_GMII_MII_CLK       <= RX_CLK;

-- When speed is 10/100, core clock is RX_CLK divided by 2.

  INT_CLK_DIV2_GEN : CLK_HALF
    port map (
      RESET     => GND,
      CLK       => RX_CLK,
      CLK_DIV2  => INT_RX_GMII_MII_CLK_DIV2
      );
    
  BUFGMUX_RX_SPEED_CLK : BUFGMUX
    port map (
      O  => RX_CORE_CLK, --SPEED_SEL_RX_CORE_CLK,
      I0 => RX_CLK,
      I1 => INT_RX_GMII_MII_CLK_DIV2,
      S  => SPEED_IS_10_100
      );

end rtl;
