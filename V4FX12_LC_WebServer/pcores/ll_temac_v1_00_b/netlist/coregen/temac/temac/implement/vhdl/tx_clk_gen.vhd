 
------------------------------------------------------------------------
-- Title      : Transmitter Clock Generator
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : tx_clk_gen.vhd
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2004 Xilinx Inc.
------------------------------------------------------------------------
-- Description:  This module takes CLK (GTX_CLK from top level) and generates
--               the clocks needed to run the TX portion of the EMAC.
--
--   GTX_CLK is the 125Mhz user clock, GMII_TX_CLK is
--   provided by the PHY at the rate of the interface
--
--                    1G            100 M           10 M
--   GTX_CLK          125   MHZ     25 MHZ          2.5  MHZ
--   GMII_MII_CLK     GTX_CLK       MII_TX_CLK      MII_TX_CLK
--   CORE_CLK         GTX_CLK       MII_TX_CLK/2    MII_TX_CLK/2 
------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

library unisim;
use unisim.vcomponents.all;

library work;
use work.CLK_PACK.all;

entity TX_CLK_GEN is

  port (
    RESET               : in  std_logic;       -- Global Asynchronous Reset
    CLK                 : in  std_logic;       -- Global clock, always at 125Mhz
    MII_TX_CLK          : in  std_logic;       -- 10/100 clock from PHY, at 25 Mhz or 2.5Mhz
    SPEED_IS_10_100     : in  std_logic;       -- decode from speed register bits
    SPEED_IS_100        : in  std_logic;       -- decode from speed register bits
    TX_GMII_MII_CLK     : out std_logic;       -- For running the GMII/MII blocks    
    TX_CORE_CLK         : out std_logic        -- For running the CORE blocks.
    );

end TX_CLK_GEN;

architecture rtl of TX_CLK_GEN is

  signal CLK_25MHZ          : std_logic;
  signal CLK_2_5MHZ         : std_logic;
  signal CLK_12_5MHZ        : std_logic;
  signal CLK_1_25MHZ        : std_logic;

  signal SPEED_SEL_TX_MII_CLK	 : std_logic;
  signal SPEED_SEL_TX_CORE_CLK	 : std_logic;  

  signal INT_MII_TX_CLK         : std_logic;
  signal MII_TX_CLK_DIV2        : std_logic;
  signal TX_CORE_CLK_SRGMII     : std_logic;
  signal INT_TX_CORE_CLK        : std_logic;
  signal INT_TX_CORE_CLK_DIV2   : std_logic;
  signal TX_GMII_MII_CLK_OUT    : std_logic;  

  signal GND                    : std_logic;

  
begin

  GND <= '0';

 


-- In 10/100 mode take clock from external TX_MII_CLK from the PHY.

  INT_MII_TX_CLK <= MII_TX_CLK;

  MII_DIV2_CLK_GEN : CLK_HALF
    port map (
      RESET                     => GND,
      CLK                       => MII_TX_CLK,
      CLK_DIV2                  => MII_TX_CLK_DIV2
      );

  TX_CORE_CLK_SRGMII <= MII_TX_CLK_DIV2;


------------------------------------------------------------------------
-- Now generate CORE_CLK and MII_CLK based on speed of 10/100 or 1000.
-- In 1000 we select GTX_CLK to provide CORE_CLK. At 10/100 we use 
-- the MII interface clock at half it's frequency.
-- At 1000 we generate the interface clock from the user supplied
-- GTX_CLK. At 10/100 we use the MII_CLK from the PHY. 
------------------------------------------------------------------------ 


  BUFGMUX_SPEED_CLK : BUFGMUX
    port map (
      O  => TX_GMII_MII_CLK_OUT,
      I0 => CLK,
      I1 => INT_MII_TX_CLK,
      S  => SPEED_IS_10_100
      );


  BUFGMUX_SRGMII_CLK : BUFGMUX
    port map (
      O  => INT_TX_CORE_CLK,
      I0 => CLK,
      I1 => TX_CORE_CLK_SRGMII,
      S  => SPEED_IS_10_100
      );


  TX_CORE_CLK <= INT_TX_CORE_CLK;
      
  TX_GMII_MII_CLK <= TX_GMII_MII_CLK_OUT;       

end rtl;
