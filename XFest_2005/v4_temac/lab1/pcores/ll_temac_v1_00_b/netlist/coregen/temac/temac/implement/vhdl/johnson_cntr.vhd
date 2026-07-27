-- Title      : Clock generator 
-- Project    : 
-------------------------------------------------------------------------------
-- File       : Johnson_cntr.vhd
-- Author     : Xilinx
-------------------------------------------------------------------------------
-- Description:
-- If trimode or SGMII, input GTX_CLK is always 125MHz.
-- The clocks for running the core and GMII/MII interface are generated
-- from the 125Mhz and selected by register bits.
-- Johnson coutner generates CLK/5 and CLK/10 from CLK and are used
-- when the EMAC core is running at either 10Mbps or 100Mbps.
-- CLK/5 is used by GMII/MII interface
-- CLK/10 is used by EMAC core. 
-- 


library IEEE;
use IEEE.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

library unisim;
use unisim.vcomponents.all;

entity JOHNSON_CNTR is

  port (
    RESET       : in  std_logic;        -- Global Asynchronous Reset
    CLK         : in  std_logic;        -- input clock, always at 125Mhz
    CLK_DIV10   : out std_logic;        -- genreated clock = CLK/10
    CLK_DIV5    : out std_logic         -- genreated clock = CLK/5
    );

end JOHNSON_CNTR;

architecture rtl  of JOHNSON_CNTR is

  signal REG1_OUT : std_logic;          -- first FF
  signal REG2_OUT : std_logic;          -- second FF
  signal REG3_OUT : std_logic;          -- third_FF
  signal REG3_FALLING_OUT : std_Logic;  -- third_FF, latched on falling edge of clk
  signal REG4_OUT : std_logic;          -- fourth FF
  signal REG5_OUT : std_logic;          -- 5th FF
  signal REG5_OUT_INV : std_logic;
  
begin

  REG1_GEN: process (CLK, RESET)
  begin  -- process REG1_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG1_OUT    <= '0';
    elsif CLK'event and CLK = '1' then    -- rising clock edge
      REG1_OUT    <= REG5_OUT_INV;
    end if;
  end process REG1_GEN;

  REG2_GEN: process (CLK, RESET)
  begin  -- process REG2_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG2_OUT    <= '0';
    elsif CLK'event and CLK = '1' then    -- rising clock edge
      REG2_OUT    <= REG1_OUT;
    end if;
  end process REG2_GEN;

  REG3_RISING_GEN: process (CLK, RESET)
  begin  -- process REG3_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG3_OUT    <= '0';
    elsif CLK'event and CLK = '1' then    -- rising clock edge
      REG3_OUT    <= REG2_OUT;
    end if;
  end process REG3_RISING_GEN;

  REG3_FALLING_GEN: process (CLK, RESET)
  begin  -- process REG3_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG3_FALLING_OUT    <= '0';
    elsif CLK'event and CLK = '0' then    -- falling clock edge
      REG3_FALLING_OUT    <= REG3_OUT;
    end if;
  end process REG3_FALLING_GEN;

  REG4_GEN: process (CLK, RESET)
  begin  -- process REG4_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG4_OUT    <= '0';
    elsif CLK'event and CLK = '1' then    -- rising clock edge
      REG4_OUT    <= REG3_OUT;
    end if;
  end process REG4_GEN;

  REG5_GEN: process (CLK, RESET)
  begin  -- process REG5_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG5_OUT    <= '0';
    elsif CLK'event and CLK = '1' then    -- rising clock edge
      REG5_OUT    <= REG4_OUT;
    end if;
  end process REG5_GEN;
  
  REG5_OUT_INV          <= not REG5_OUT;

  CLK_DIV5             <= REG1_OUT xor REG3_FALLING_OUT;        
  CLK_DIV10            <= REG3_OUT;

end rtl;




