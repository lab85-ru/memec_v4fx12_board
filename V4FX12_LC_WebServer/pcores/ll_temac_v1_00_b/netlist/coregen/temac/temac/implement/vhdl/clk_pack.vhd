-- Title      : Clock generator package file
-- Project    : Tri-Mode Ethernet MAC
-------------------------------------------------------------------------------
-- File       : clk_pack.vhd
-- Author     : Xilinx
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;

package CLK_PACK is

  component TX_CLK_GEN
    port (
      RESET               : in  std_logic;       -- Global Asynchronous Reset
      CLK                 : in  std_logic;       -- Global clock, 
                                                 -- always at 125Mhz
      MII_TX_CLK          : in  std_logic;       -- 10/100 clock from PHY, 
                                                 -- at 25 Mhz or 2.5Mhz
      SPEED_IS_10_100     : in  std_logic;       -- decode from speed 
                                                 -- register bits
      SPEED_IS_100        : in  std_logic;       -- decode from speed 
                                                 -- register bits
      TX_GMII_MII_CLK     : out std_logic;       -- TX clock for running
                                                 -- the GMII/MII blocks    
      TX_CORE_CLK         : out std_logic        -- TX clock for running 
                                                 -- the CORE blocks.
      );
  end component;
  
  component JOHNSON_CNTR
    port (
      RESET       : in  std_logic;        -- Global Asynchronous Reset
      CLK         : in  std_logic;        -- input clock, always at 125Mhz
      CLK_DIV10   : out std_logic;        -- genreated clock = CLK/10
      CLK_DIV5    : out std_logic         -- genreated clock = CLK/5      
      );
  end component;

  component CLK_HALF
    port (
      RESET                     : in  std_logic; -- Global Asynchronous Reset
      CLK                       : in  std_logic; -- input clock
      CLK_DIV2                  : out std_logic  -- genreated clock = CLK/2 
      );
  end component;
  
  component RX_CLK_GEN  
  port (

    RESET               : in  std_logic;       -- Global Asynchronous Reset
    SPEED_IS_10_100     : in  std_logic;       -- Medium is 10Mpbs or 100Mbps
    RX_CLK              : in  std_logic;       -- Clock input from PHY 
                                               -- at 125Mhz, 25Mhz or 2.5Mhz
    TX_CORE_CLK         : in  std_logic;       -- Core Clk from transmitter side
    CLK                 : in  std_logic;       -- 125Mhz clock.
    RX_CORE_CLK         : out std_logic;       -- RX clock for running 
                                               -- the CORE blocks.
    RX_GMII_MII_CLK     : out std_logic        -- RX clock for running 
                                               -- the GMII/MII blocks
    ); 
  end component;

end CLK_PACK;
