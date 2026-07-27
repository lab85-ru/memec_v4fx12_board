------------------------------------------------------------------------
-- Title      : Clock Divider
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : clk_half.vhd
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2004 Xilinx Inc.
------------------------------------------------------------------------
-- Description:  Take CLK input and generate CLK/2 
--               This is used to generate the core clock signals from 
--               the GMII/MII clock inputs at 10Mb/s and 100Mb/s.   


library IEEE;
use IEEE.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

library unisim;
use unisim.vcomponents.all;

entity CLK_HALF is

  port (
    RESET                 : in  std_logic;   -- Global Asynchronous Reset
    CLK                   : in  std_logic;   -- input CLK
    CLK_DIV2              : out std_logic    -- generated CLK/2 
    );

end CLK_HALF;

architecture rtl of CLK_HALF is

  signal REG1_OUT     : std_logic;          -- first FF
  signal REG1_OUT_INV : std_logic;          

  attribute ASYNC_REG : string;
  attribute ASYNC_REG of REG1_OUT : signal is "TRUE";
  
begin

  REG1_GEN: process (CLK, RESET)
  begin  -- process REG1_GEN
    if RESET = '1' then                   -- asynchronous reset 
      REG1_OUT    <= '0';
    elsif CLK'event and CLK = '1' then    
      REG1_OUT    <= REG1_OUT_INV;
    end if;
  end process REG1_GEN;

  REG1_OUT_INV                 <= not REG1_OUT;  
  CLK_DIV2                     <= REG1_OUT;
  
end rtl;




