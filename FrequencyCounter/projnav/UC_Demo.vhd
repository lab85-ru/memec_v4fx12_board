--------------------------------------------------------------------------------
--
--//////////////////////////////////////////////////////////////////////////////
-- Module: UltraController 4-I-Side Block RAM, 4-D-Side Block RAM
--//////////////////////////////////////////////////////////////////////////////
--
--     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
--     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
--     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
--     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
--     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
--     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
--     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
--     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
--     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
--     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
--     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
--     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
--     FOR A PARTICULAR PURPOSE.
--     
--     (c) Copyright 2002 Xilinx, Inc.
--     All rights reserved.
-- 
------------------------------------------------------------------------------
------------------------------------------------------------------------------
-- Filename:     UC_Demo.vhdl
-- 
-- Description:    
-- Module instantiates an UltraController for Demonstration
--
-- Design Notes:
--   
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- Author:	DKS		
-- History: 
-- 
--
-------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

-- synthesis translate_off
LIBRARY UNISIM;
USE UNISIM.VCOMPONENTS.ALL;
-- synthesis translate_on


ENTITY UltraController_Demo IS
   PORT (
      sys_clk_pin                 				:in  std_logic;   
      sys_rst_pin                				:in  std_logic;   
		fpga_0_Push_Buttons_3Bit_GPIO_in_pin	:in std_logic_vector(0 to 2);
		fpga_0_LEDs_4Bit_GPIO_d_out_pin			:out std_logic_vector(0 to 4);
		fpga_0_RS232_RX_pin							:in std_logic;
		fpga_0_RS232_TX_pin							:out std_logic;
		fpga_0_RS232_req_to_send_pin				:out std_logic;
		lcd_array_pin									:out std_logic_vector(0 to 9);
		sig_in											:in std_logic
      );   
END ENTITY UltraController_Demo;

ARCHITECTURE RTL OF UltraController_Demo IS
-------------------------------------------------------------------
-- UltraController 
-------------------------------------------------------------------
component system
PORT (
    	fpga_0_RS232_RX_pin							: in std_logic;
    	fpga_0_RS232_TX_pin							: out std_logic;
    	fpga_0_RS232_req_to_send_pin				: out std_logic;
    	fpga_0_LEDs_4Bit_GPIO_d_out_pin			: out std_logic_vector(0 to 4);
    	fpga_0_Push_Buttons_3Bit_GPIO_in_pin	: in std_logic_vector(0 to 2);
    	sys_clk_pin										: in std_logic;
    	sys_rst_pin										: in std_logic;
		lcd_array_pin									: out std_logic_vector(0 to 9);
    	gpio_in											: in std_logic_vector(0 to 31);
    	gpio_out											: out std_logic_vector(0 to 31)
        );
END component;

-------------------------------------------------------------------
-- Frequency Counter 
-------------------------------------------------------------------
component freq_if
PORT (
		clk_100MHz			: IN  STD_LOGIC;
		sig_in				: IN  STD_LOGIC;
		ppc_ctl				: IN STD_LOGIC_VECTOR(0 TO 31);  
		freq_data			: OUT  STD_LOGIC_VECTOR(0 TO 31)  
        );
END component;

-------------------------------------------------------------------
--  BUFGP  
-------------------------------------------------------------------
component BUFGP
  port (I: in std_logic; O: out std_logic);
end component;   

-------------------------------------------------------------------
--  ChipScope Pro 
-------------------------------------------------------------------
--component icon
--    port
--    (
--      control0    :   out std_logic_vector(35 downto 0)
--    );
--end component;

--component ila
--    port
--    (
--      control     : in    std_logic_vector(35 downto 0);
--      clk         : in    std_logic;
--      trig0       : in    std_logic_vector(13 downto 0)
--    );
--end component;

   SIGNAL sys_rst                  :  std_logic;   
   SIGNAL JTGC405TCK               :  std_logic;   
   SIGNAL JTGC405TMS               :  std_logic;
   SIGNAL gpio_out_s               :  std_logic_vector(0 TO 31);
   SIGNAL gpio_in_s                :  std_logic_vector(0 TO 31);

   signal control                  : std_logic_vector(35 downto 0);
   signal uc_sys_clk               : std_logic;
   signal trig0                    : std_logic_vector(13 downto 0);

BEGIN

   -- reset logic
   sys_rst <= (NOT sys_rst_pin);

-------------------------------------------------------------------
-- Instantiate the a BUFG to drive uc_sys_clk
-------------------------------------------------------------------
   U1:  BUFGP port map (I => sys_clk_pin, O => uc_sys_clk);


-------------------------------------------------------------------
-- Instantiate the UltraController Core
-------------------------------------------------------------------
   uc_4i_4d : system 
      PORT MAP (
    		fpga_0_RS232_RX_pin => fpga_0_RS232_RX_pin,
    		fpga_0_RS232_TX_pin => fpga_0_RS232_TX_pin,
    		fpga_0_RS232_req_to_send_pin => fpga_0_RS232_req_to_send_pin,
    		fpga_0_LEDs_4Bit_GPIO_d_out_pin => fpga_0_LEDs_4Bit_GPIO_d_out_pin,
    		fpga_0_Push_Buttons_3Bit_GPIO_in_pin => fpga_0_Push_Buttons_3Bit_GPIO_in_pin,
         sys_rst_pin => sys_rst_pin,
         sys_clk_pin => uc_sys_clk,
			lcd_array_pin => lcd_array_pin,
         gpio_out => gpio_out_s,
         gpio_in =>  gpio_in_s
         );   
   
-------------------------------------------------------------------
-- Instantiate the Frequency Counter
-------------------------------------------------------------------
   freq_unit : freq_if 
      PORT MAP (
			clk_100Mhz => uc_sys_clk,
         sig_in => sig_in,
         ppc_ctl => gpio_out_s,
         freq_data =>  gpio_in_s
         );   
   
-------------------------------------------------------------------
--  ChipScope Pro Instantiation
-------------------------------------------------------------------
--  icon0 : icon
--    port map
--    (
--      control0  => control
--    );
   
--   trig0 <= gpio_out_s(22 to 31) & gpio_out_s(17 to 20);

--   ila0 : ila
--    port map
--    (
--      control   => control,
--      clk       => uc_sys_clk,
--      trig0     => trig0
--    );

END ARCHITECTURE RTL;
