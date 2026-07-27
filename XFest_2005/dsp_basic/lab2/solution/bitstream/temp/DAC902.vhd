library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- synthesis_translate_off

--library UNISIM;
--use UNISIM.all;

-- synthesis_translate_on

--
-- 	Author : Luc Langlois
--	Xilinx dedicated FAE
--	InSight Components Canada
--	version 1.0 / June 2004

	
entity DAC902_P160 is
    Port (
	  clk_in			: in  std_logic;
	  ce_in				: in  std_logic;
	  DATA_IN_2s_complement		: in  std_logic_vector(11 downto 0);
	  
	  clk_in_2x                 	: in  std_logic;
	  ce_in_2x				    : in  std_logic;
	  DATA_IN_2s_complement_2x	: in  std_logic_vector(11 downto 0);

	  PD				: out std_logic;
	  REFSELECT			: out std_logic;
	  DB			 	: out std_logic_vector(11 downto 0);

	  DAC_CLK			: out std_logic;
	  DAC_CLK2			: out std_logic);

end DAC902_P160;

architecture Behavioral of DAC902_P160 is
begin 
	PD <= '0';
	REFSELECT <= '0';
	CLOCK_OUT_DATA_TO_P160 : process (clk_in)
	begin
		if rising_edge(clk_in) then
			if ce_in_2x = '1' then
	    			if ce_in = '1' then
	        			DB(10 downto 0) <= DATA_IN_2s_complement(10 downto 0);
	        			DB(11) <= NOT(DATA_IN_2s_complement(11));
	        			DAC_CLK <= '1';
	        			DAC_CLK2 <= '0';
	    			else
	        			DAC_CLK <= '0';
	        			DAC_CLK2 <= '1';
        			end if;
       			end if;
		end if;

	end process;

end Behavioral;
