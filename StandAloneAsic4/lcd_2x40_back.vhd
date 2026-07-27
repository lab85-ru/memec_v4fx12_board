--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:    20:22:34 05/30/05
-- Design Name:    
-- Module Name:    lcd_2x40 - Behavioral
-- Project Name:   
-- Target Device:  
-- Tool versions:  
-- Description:
--
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
--------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity lcd_2x40 is
	Port ( CLK : in std_logic;
			RST : in std_logic;
			SCLK_HI : in std_logic;
			RESET : in std_logic;
			CLEAR : in std_logic;
			DATA : in std_logic_vector(7 downto 0);
			WRITE : in std_logic;
			LCDOUT : out std_logic_vector(7 downto 0);
			LCD_EN : out std_logic;
			LCD_RS : out std_logic
			);
end lcd_2x40;

architecture Behavioral of lcd_2x40 is

	type LCDStateType is (
		INIT,				-- First state after power-up
		INIT_SET1,
		LOAD_SET2,
		INIT_SET2,
		LOAD_SET3,
		INIT_SET3,
		LOAD_SET4,
		INIT_SET4,
		LOAD_CLR,
		INIT_CLR,
		LOAD_ON,
		INIT_ON,
		LOAD_MD,
		INIT_MD,
		LOAD_ADR,
		INIT_ADR,
		IDLE,				-- State Machine is IDLE
		LOAD_DISP,
		CLEAR_DISP,		-- Clear Display
		LOAD_ADDR,
		RESET_ADDR,		-- Reset Address
		LOAD_CHAR,
		WRITE_CHAR		-- Write One Character
	);

	signal currState			: LCDStateType;
	signal nextState			: LCDStateType;

	signal downCountEnable	: std_logic;
	signal downCountLoad		: std_logic;
	signal downCount			: UNSIGNED(15 downto 0);
	signal lcdData				: std_logic_vector(7 downto 0);
	signal WriteStart			: std_logic;
	signal WriteLatch			: std_logic;
	signal ResetStart			: std_logic;
	signal ResetLatch			: std_logic;
	signal ClearStart			: std_logic;
	signal ClearLatch			: std_logic;

	constant DSP_SET	: std_logic_vector(7 downto 0) := x"38";
	constant DSP_ON	: std_logic_vector(7 downto 0) := x"0C";
	constant DSP_MD	: std_logic_vector(7 downto 0) := x"06";
	constant DSP_ADR	: std_logic_vector(7 downto 0) := x"80";
	constant DSP_CLR	: std_logic_vector(7 downto 0) := x"01";

begin

   --
   --   UPDATE THE CURRENT STATE-VECTOR REGISTER
   --
   process(CLK, RST, SCLK_HI) begin
      if (RST = '1') then
           currState <= IDLE;
      elsif (rising_edge (CLK)) then
         -- Only allow state changes on the
         -- rising edge of the StateClk
         if (SCLK_HI = '1') then
            currState <= nextState;
         else
            currState <= currState;
         end if;
      end if;
   end process;

   --
   --   NEXT STATE CONDITIONING LOGIC
   --
   process(currState, RESET, CLEAR, WRITE) begin
               
      nextState <= INIT;

      case currState is

-- LCD INITIALIZATION SEQUENCE
			when INIT =>
				nextState <= INIT_SET1;
			when INIT_SET1 =>
				if (downCount = 0) then
					nextState <= LOAD_SET2;
				else
					nextState <= INIT_SET1;
				end if;
			when LOAD_SET2 =>
				nextState <= INIT_SET2;
			when INIT_SET2 =>
				if (downCount = 0) then
					nextState <= LOAD_SET3;
				else
					nextState <= INIT_SET2;
				end if;
			when LOAD_SET3 =>
				nextState <= INIT_SET3;
			when INIT_SET3 =>
				if (downCount = 0) then
					nextState <= LOAD_SET4;
				else
					nextState <= INIT_SET3;
				end if;
			when LOAD_SET4 =>
				nextState <= INIT_SET4;
			when INIT_SET4 =>
				if (downCount = 0) then
					nextState <= LOAD_CLR;
				else
					nextState <= INIT_SET4;
				end if;
			when LOAD_CLR =>
				nextState <= INIT_CLR;
			when INIT_CLR =>
				if (downCount = 0) then
					nextState <= LOAD_ON;
				else
					nextState <= INIT_CLR;
				end if;
			when LOAD_ON =>
				nextState <= INIT_ON;
			when INIT_ON =>
				if (downCount = 0) then
					nextState <= LOAD_MD;
				else
					nextState <= INIT_ON;
				end if;
			when LOAD_MD =>
				nextState <= INIT_MD;
			when INIT_MD =>
				if (downCount = 0) then
					nextState <= LOAD_ADR;
				else
					nextState <= INIT_MD;
				end if;
			when LOAD_ADR =>
				nextState <= INIT_ADR;
			when INIT_ADR =>
				if (downCount = 0) then
					nextState <= IDLE;
				else
					nextState <= INIT_ADR;
				end if;

         when IDLE =>
				if (ResetLatch = '1') then
 					nextState <= LOAD_ADDR;
				elsif (ClearLatch = '1') then
					nextState <= LOAD_DISP;
				elsif (WriteLatch = '1') then
					nextState <= LOAD_CHAR;
				else
					nextState <= IDLE;					
				end if;

			when LOAD_ADDR =>
				nextState <= RESET_ADDR;
			when RESET_ADDR =>
				if (downCount = 0) then
					nextState <= IDLE;
				else
					nextState <= RESET_ADDR;
				end if;

			when LOAD_DISP =>
				nextState <= CLEAR_DISP;
			when CLEAR_DISP =>
				if (downCount = 0) then
					nextState <= IDLE;
				else
					nextState <= CLEAR_DISP;
				end if;

			when LOAD_CHAR =>
				nextState <= WRITE_CHAR;
			when WRITE_CHAR =>
				if (downCount = 0) then
					nextState <= IDLE;
  				else
					nextState <= WRITE_CHAR;
				end if;

          when others =>
            null;

      end case;
      
   end process;


   --
   --   OUTPUT CONDITIONING LOGIC
   --
   process(CLK, RST, nextState) begin
      if (RST = '1') then
         downCountEnable <= '0';
         downCountLoad   <= '0';
			lcdData <= x"00";
			LCD_RS <= '0';
			WriteStart <= '0';
			ResetStart <= '0';
			ClearStart <= '0';

      elsif (rising_edge (CLK)) then
         case currState is
				when INIT =>
	        		downCountEnable <= '0';
         		downCountLoad   <= '1';
					lcdData <= x"00";
					LCD_RS <= '0';
					WriteStart <= '0';
					ResetStart <= '0';
					ClearStart <= '0';

				when INIT_SET1 =>
					lcdData <= DSP_SET;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_SET2 =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_SET2 =>
					lcdData <= DSP_SET;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_SET3 =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_SET3 =>
					lcdData <= DSP_SET;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_SET4 =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_SET4 =>
					lcdData <= DSP_SET;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_CLR =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_CLR =>
					lcdData <= DSP_CLR;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_ON =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_ON =>
					lcdData <= DSP_ON;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_MD =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_MD =>
					lcdData <= DSP_MD;
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
				when LOAD_ADR =>
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when INIT_ADR =>
					lcdData <= DSP_ADR;

				when IDLE =>
					lcdData <= x"00";
	        		downCountEnable <= '0';
         		downCountLoad   <= '0';
					LCD_RS <= '0';
					WriteStart <= '0';
					ResetStart <= '0';
					ClearStart <= '0';

				when LOAD_DISP =>
					ClearStart <= '1';
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when CLEAR_DISP =>
					ClearStart <= '0';
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
					lcdData <= DSP_CLR;

				when LOAD_ADDR =>
					ResetStart <= '1';
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when RESET_ADDR =>
					ResetStart <= '0';
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
					lcdData <= DSP_ADR;

				when LOAD_CHAR =>
					WriteStart <= '1';
         		downCountLoad   <= '1';
	        		downCountEnable <= '0';
				when WRITE_CHAR =>
					WriteStart <= '0';
	        		downCountEnable <= '1';
         		downCountLoad   <= '0';
					lcdData <= DATA;
					LCD_RS <= '1';

            when others =>
               null;
 
         end case;
 
      end if;

	end process; -- State Machine Output

   --
   --   DOWN COUNTER
   --
   process (CLK, RST, downCountEnable, downCount) begin
      if (RST = '1') then
         downCount <= x"0000";
			LCD_EN <= '0';

      elsif (rising_edge (CLK)) then
         if (downCountLoad = '1') then
            downCount <= x"6000"; --15000; -- 3* 5000 * 10nS = 3 * 50uS
				LCD_EN <= '0';
         elsif (downCountEnable = '1' and downCount /= 0) then
				if ((downCount < 10000) and (downCount > 5000)) then
					LCD_EN <= '1';
				else
					LCD_EN <= '0';
				end if;
            downCount <= downCount - "1";
         else
            downCount <= downCount;
         end if;
      end if;

   end process;

   process (CLK, RST) begin
      if (RST = '1') then
         WriteLatch <= '0';
         ResetLatch <= '0';

      elsif (rising_edge (CLK)) then
			if (WRITE = '1') then
				WriteLatch <= '1';
			end if;
			if (WriteStart = '1') then
				WriteLatch <= '0';
			end if;
			if (RESET = '1') then
				ResetLatch <= '1';
			end if;
			if (ResetStart = '1') then
				ResetLatch <= '0';
			end if;
			if (CLEAR = '1') then
				ClearLatch <= '1';
			end if;
			if (ClearStart = '1') then
				ClearLatch <= '0';
			end if;
		end if;
	end process;



LCDOUT <= lcdData;

end Behavioral;
