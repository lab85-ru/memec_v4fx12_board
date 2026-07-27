-------------------------------------------------------------------------------
-- Copyright (c) 1999-2002 Xilinx Inc.  All rights reserved.
-------------------------------------------------------------------------------
-- Title      : ICON Pro Core Xilinx XST Usage Example
-- Project    : ChipScope
-------------------------------------------------------------------------------
-- File       : icon_xst_example.vhd
-- Company    : Xilinx Inc.
-- Created    : 2002/03/27
-------------------------------------------------------------------------------
-- Description: Example of how to instantiate the ICON Pro core in a VHDL 
--              design for use with the Xilinx XST synthesis tool.
-------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity icon is
    port
    (
      control0   :   out std_logic_vector(35 downto 0)
    );
end entity icon;
