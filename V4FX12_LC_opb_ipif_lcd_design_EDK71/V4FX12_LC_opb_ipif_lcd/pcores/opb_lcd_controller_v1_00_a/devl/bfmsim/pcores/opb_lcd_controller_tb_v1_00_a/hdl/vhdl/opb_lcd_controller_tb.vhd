------------------------------------------------------------------------------
--
-- 	This vhdl module is a template for creating IP testbenches using the IBM
-- 	BFM toolkits. It provides a fixed interface to the subsystem testbench.
--
-- 	DO NOT CHANGE THE entity name, architecture name, generic parameter
-- 	declaration or port declaration of this file. You may add components,
-- 	instances, constants, signals, etc. as you wish.
--
-- 	See IBM Bus Functional Model Toolkit User's Manual for more information
-- 	on the BFMs.
--
------------------------------------------------------------------------------
-- opb_lcd_controller_tb.vhd - entity/architecture pair
------------------------------------------------------------------------------
--
-- ***************************************************************************
-- ** Copyright (c) 2004 Xilinx, Inc.  All rights reserved.                 **
-- **                                                                       **
-- ** Xilinx, Inc.                                                          **
-- ** XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"         **
-- ** AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND       **
-- ** SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,        **
-- ** OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,        **
-- ** APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION           **
-- ** THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,     **
-- ** AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE      **
-- ** FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY              **
-- ** WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE               **
-- ** IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR        **
-- ** REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF       **
-- ** INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS       **
-- ** FOR A PARTICULAR PURPOSE.                                             **
-- **                                                                       **
-- ** YOU MAY COPY AND MODIFY THESE FILES FOR YOUR OWN INTERNAL USE SOLELY  **
-- ** WITH XILINX PROGRAMMABLE LOGIC DEVICES AND XILINX EDK SYSTEM OR       **
-- ** CREATE IP MODULES SOLELY FOR XILINX PROGRAMMABLE LOGIC DEVICES AND    **
-- ** XILINX EDK SYSTEM. NO RIGHTS ARE GRANTED TO DISTRIBUTE ANY FILES      **
-- ** UNLESS THEY ARE DISTRIBUTED IN XILINX PROGRAMMABLE LOGIC DEVICES.     **
-- **                                                                       **
-- ***************************************************************************
--
------------------------------------------------------------------------------
-- Filename:          opb_lcd_controller_tb.vhd
-- Version:           1.00.a
-- Description:       IP testbench
-- Date:              Sat Aug 21 11:28:31 2004 (by Create and Import Peripheral Wizard)
-- VHDL-Standard:     VHDL'93
------------------------------------------------------------------------------
-- Naming Conventions:
-- 	active low signals:                    "*_n"
-- 	clock signals:                         "clk", "clk_div#", "clk_#x"
-- 	reset signals:                         "rst", "rst_n"
-- 	generics:                              "C_*"
-- 	user defined types:                    "*_TYPE"
-- 	state machine next state:              "*_ns"
-- 	state machine current state:           "*_cs"
-- 	combinatorial signals:                 "*_com"
-- 	pipelined or register delay signals:   "*_d#"
-- 	counter signals:                       "*cnt*"
-- 	clock enable signals:                  "*_ce"
-- 	internal version of output port:       "*_i"
-- 	device pins:                           "*_pin"
-- 	ports:                                 "- Names begin with Uppercase"
-- 	processes:                             "*_PROCESS"
-- 	component instantiations:              "<ENTITY_>I_<#|FUNC>"
------------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

library opb_lcd_controller_v1_00_a;

--USER libraries added here

--------------------------------------------------------------------------------
-- Entity section
--------------------------------------------------------------------------------

entity opb_lcd_controller_tb is

	----------------------------------------
	-- DO NOT CHANGE THIS GENERIC DECLARATION
	----------------------------------------
	generic
	(
	  -- Bus protocol parameters, do not add to or delete
	  C_BASEADDR	: std_logic_vector	:= X"00000000";
	  C_HIGHADDR	: std_logic_vector	:= X"0000FFFF";
	  C_OPB_AWIDTH	: integer	:= 32;
	  C_OPB_DWIDTH	: integer	:= 32;
	  C_FAMILY	: string	:= "virtex2p"
	);

	----------------------------------------
	-- DO NOT CHANGE THIS PORT DECLARATION
	----------------------------------------
	port
	(
	  -- OPB bus interface, do not add or delete
	  OPB_Clk	: in	std_logic;
	  OPB_Rst	: in	std_logic;
	  Sl_DBus	: out	std_logic_vector(0 to C_OPB_DWIDTH-1);
	  Sl_errAck	: out	std_logic;
	  Sl_retry	: out	std_logic;
	  Sl_toutSup	: out	std_logic;
	  Sl_xferAck	: out	std_logic;
	  OPB_ABus	: in	std_logic_vector(0 to C_OPB_AWIDTH-1);
	  OPB_BE	: in	std_logic_vector(0 to C_OPB_DWIDTH/8-1);
	  OPB_DBus	: in	std_logic_vector(0 to C_OPB_DWIDTH-1);
	  OPB_RNW	: in	std_logic;
	  OPB_select	: in	std_logic;
	  OPB_seqAddr	: in	std_logic;
	  -- BFM synchronization bus interface
	  SYNCH_IN	: in	std_logic_vector(0 to 31)	:= (others => '0');
	  SYNCH_OUT	: out	std_logic_vector(0 to 31)	:= (others => '0')
	);

end entity opb_lcd_controller_tb;

--------------------------------------------------------------------------------
-- Architecture section
--------------------------------------------------------------------------------

architecture testbench of opb_lcd_controller_tb is

	--USER testbench signal declarations added here as you wish

	----------------------------------------
	-- Standard constants for bfl/vhdl communication
	----------------------------------------
	constant NOP        : integer := 0;
	constant START      : integer := 1;
	constant STOP       : integer := 2;
	constant WAIT_IN    : integer := 3;
	constant WAIT_OUT   : integer := 4;
	constant ASSERT_IN  : integer := 5;
	constant ASSERT_OUT : integer := 6;
	constant ASSIGN_IN  : integer := 7;
	constant ASSIGN_OUT : integer := 8;
	constant RESET_WDT  : integer := 9;
	constant INTERRUPT  : integer := 31;

begin

	----------------------------------------
	-- Instance of IP under test.
	-- Communication with the BFL is by using SYNCH_IN/SYNCH_OUT signals.
	----------------------------------------
	UUT : entity opb_lcd_controller_v1_00_a.opb_lcd_controller
		generic map
		(
			-- MAP USER GENERICS BELOW THIS LINE ---------------
			--USER generics mapped here
			-- MAP USER GENERICS ABOVE THIS LINE ---------------

			C_BASEADDR => C_BASEADDR,
			C_HIGHADDR => C_HIGHADDR,
			C_OPB_AWIDTH => C_OPB_AWIDTH,
			C_OPB_DWIDTH => C_OPB_DWIDTH,
			C_FAMILY => C_FAMILY
		)
		port map
		(
			-- MAP USER PORTS BELOW THIS LINE ------------------
			--USER ports mapped here
			-- MAP USER PORTS ABOVE THIS LINE ------------------

			OPB_Clk => OPB_Clk,
			OPB_Rst => OPB_Rst,
			Sl_DBus => Sl_DBus,
			Sl_errAck => Sl_errAck,
			Sl_retry => Sl_retry,
			Sl_toutSup => Sl_toutSup,
			Sl_xferAck => Sl_xferAck,
			OPB_ABus => OPB_ABus,
			OPB_BE => OPB_BE,
			OPB_DBus => OPB_DBus,
			OPB_RNW => OPB_RNW,
			OPB_select => OPB_select,
			OPB_seqAddr => OPB_seqAddr
		);

	----------------------------------------
	-- Zero out the unused synch_out bits
	----------------------------------------
	SYNCH_OUT(10 to 31)  <= (others => '0');

	----------------------------------------
	-- Test bench code itself
	--
	-- The test bench itself can be arbitrarily complex and may include
	-- hierarchy as the designer sees fit
	----------------------------------------
	TEST_PROCESS : process
	begin

	  SYNCH_OUT(NOP)        <= '0';
	  SYNCH_OUT(START)      <= '0';
	  SYNCH_OUT(STOP)       <= '0';
	  SYNCH_OUT(WAIT_IN)    <= '0';
	  SYNCH_OUT(WAIT_OUT)   <= '0';
	  SYNCH_OUT(ASSERT_IN)  <= '0';
	  SYNCH_OUT(ASSERT_OUT) <= '0';
	  SYNCH_OUT(ASSIGN_IN)  <= '0';
	  SYNCH_OUT(ASSIGN_OUT) <= '0';
	  SYNCH_OUT(RESET_WDT)  <= '0';

	  -- initializations
	  -- wait for reset to stabalize after power-up
	  wait for 200 ns;
	  -- wait for end of reset
	  wait until (OPB_Rst'EVENT and OPB_Rst = '0');
	  assert FALSE report "*** Real simulation starts here ***" severity NOTE;
	  -- wait for reset to be completed
	  wait for 200 ns;

	  ----------------------------------------
	  -- Test User Logic Slave Register
	  ----------------------------------------
	  -- send out start signal to begin testing ...
	  wait until (OPB_Clk'EVENT and OPB_Clk = '1');
	  SYNCH_OUT(START) <= '1';
	  assert FALSE report "*** Start User Logic Slave Register Test ***" severity NOTE;
	  wait until (OPB_Clk'EVENT and OPB_Clk = '1');
	  SYNCH_OUT(START) <= '0';

	  -- wait stop signal for end of testing ...
	  wait until (SYNCH_IN(STOP)'EVENT and SYNCH_IN(STOP) = '1');
	  assert FALSE report "*** User Logic Slave Register Test Complete ***" severity NOTE;
	  wait for 1 us;

	  ----------------------------------------
	  -- Test User I/Os and other features
	  ----------------------------------------
	  --USER code added here to stimulate any user I/Os

	  wait;

	end process TEST_PROCESS;

end architecture testbench;
