-------------------------------------------------------------------------------
-- Title         : ASIC1
-- Project       : ADSC ASIC TEST PROGRAM
-------------------------------------------------------------------------------
-- File          : rx_port1824.vhd
-- Author        : D. Stevenson
-- Created       : 21.Feb.2005
-- Last modified : 21.Feb.2005
-------------------------------------------------------------------------------
-- Description :
--
--    Implement the serial-to-parallel shifter
--
-------------------------------------------------------------------------------
-- Modification history :
--
-- VERSION     :  1.1    4-Mar.2005    D. Stevenson
-- DESCRIPTION :  Change 24 bit output time to only shift 18 bits in
--					:  Add 18 additional frame pulses, and shift location of pulse
--
-- VERSION     :  1.0    21.Feb.2005    D. Stevenson
-- DESCRIPTION :  First Draft
--
-------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity rx_port_1824 is
    Port ( CLK : in std_logic;
           RESET : in std_logic;
			  SCLK : in std_logic;
--           SCLK_HI : in std_logic;
           SHIFT_CMD : in std_logic;
			  FRAME_COUNT : in UNSIGNED(15 downto 0);
			  FRAME_LIMIT : in UNSIGNED(15 downto 0);
           DATA_OUT : out std_logic_vector(23 downto 0);
			  ADDR_OUT : out UNSIGNED(15 downto 0);
			  WE_OUT : out std_logic;
           SDATA_RX : in std_logic;
           FRAME_RX : out std_logic;
			  ROW_SYNC : out std_logic;
			  RX_CLK : out std_logic;
			  RX_BUSY : out std_logic
			  );
end rx_port_1824;

architecture RTL of rx_port_1824 is

   type RXstateType is (
      IDLE,                -- State Machine is IDLE
		WAIT_PULSE,				-- Wait for extra pulse state
		PULSE_1,					-- First extra pulse
		PULSE_2,					-- Second extra pulse
       WAIT_HIGH,				-- Wait for Rising SCLK
      WAIT_LOW,				-- Wait for Falling SCLK
      LOAD_COUNT,          -- Load the Shift Counter
		EN_COUNT,
      COUNT_SHIFT,         -- Count Shift SCLKS
      SHIFT_DATA_READY,    -- Shift Channel Data Ready
		LAST_SHIFT,
		SHIFT_DONE
   );

   signal nextState			: RXstateType;
   signal currState			: RXstateType;

	signal SClk0				: std_logic;
	signal SClkLo				: std_logic;
	signal SClkLo1				: std_logic;
	signal SClkLo2				: std_logic;
	signal SClkHi				: std_logic;
   signal RxShiftReg			: std_logic_vector(23 downto 0);
	signal RxAddrReg			: UNSIGNED(15 downto 0);
   signal RxFrameCount		: UNSIGNED(15 downto 0);
   signal RxShiftCount		: UNSIGNED(4 downto 0);
	signal RxClkEnable		: std_logic;
   signal RxShiftCountEn	: std_logic;
   signal RxShiftCountLd	: std_logic;
	signal StateVal			: std_logic_vector(7 downto 0);
	signal ExtraClks			: std_logic;

begin

   --
   --   UPDATE THE CURRENT STATE-VECTOR REGISTER
   --
   process(CLK, RESET, nextState) begin
       if (RESET = '1') then
           currState <= IDLE;
       elsif (rising_edge(CLK)) then
           currState <= nextState;
       end if;
   end process;

   --
   --   NEXT STATE CONDITIONING LOGIC
   --
   process(currState, RxShiftCount, RxFrameCount, SClkHi, SHIFT_CMD) begin

      nextState <= IDLE;

      case currState is
         when IDLE =>
				if (SHIFT_CMD = '1') then
               nextState <= WAIT_PULSE;
            else
               nextState <= IDLE;
            end if;

 			when WAIT_PULSE =>
				if (SClkLo = '1') then
					nextState <= PULSE_1;
             else
               nextState <= WAIT_PULSE;
           end if;

         when PULSE_1 =>
            if (SClkLo = '1') then
            	nextState <= PULSE_2;
            else
               nextState <= PULSE_1;
            end if;

         when PULSE_2 =>
            if (SClkLo = '1') then
            	nextState <= WAIT_HIGH;
            else
               nextState <= PULSE_2;
            end if;

          when WAIT_HIGH =>
            if (SClkHi = '1') then
               nextState <= WAIT_LOW;
            else
               nextState <= WAIT_HIGH;
            end if;

         when WAIT_LOW =>
            if (SClkLo = '1') then
               nextState <= LOAD_COUNT;
            else
               nextState <= WAIT_LOW;
            end if;

         when LOAD_COUNT =>
            nextState <= EN_COUNT;

         when EN_COUNT =>
				nextState <= COUNT_SHIFT;

         when COUNT_SHIFT =>
            if (RxShiftCount = 0) then
               nextState <= SHIFT_DATA_READY;
            else
               nextState <= COUNT_SHIFT;
            end if;

         when SHIFT_DATA_READY =>
 				if (RxFrameCount = 0) then
					nextState <= LAST_SHIFT;
				else
					nextState <= LOAD_COUNT;
				end if;

			when LAST_SHIFT =>
				if (SClkHi = '1') then
					nextState <= SHIFT_DONE;
				else
					nextState <= LAST_SHIFT;
				end if;
				
			when SHIFT_DONE =>
            if (SClkLo = '1') then
               nextState <= IDLE;
            else
               nextState <= SHIFT_DONE;
            end if;

         when others =>
            null;

      end case;
   end process;

   --
   --   OUTPUT CONDITIONING LOGIC
   --
   process(CLK, RESET, nextState) begin
      if (RESET = '1') then
         RxShiftCountEn		<= '0';
         RxShiftCountLd		<= '0';
			RX_BUSY				<= '0';
			StateVal				<= x"00";
			WE_OUT				<= '0';
			ExtraClks			<= '0';
      elsif (rising_edge(CLK)) then
         case nextState is
            when IDLE =>
   				RxFrameCount	<= FRAME_COUNT;
					RxAddrReg		<= x"FFFF";
					WE_OUT			<= '0';
               RxShiftCountEn   <= '0';
               RxShiftCountLd   <= '0';
					RX_BUSY			<= '0';
					ExtraClks		<= '0';
					StateVal			<= x"00";

				when WAIT_PULSE =>
					RX_BUSY			<= '1';
					StateVal			<= x"00";

            when PULSE_1 =>
					ExtraClks		<= SCLK;
					StateVal			<= x"01";

            when PULSE_2 =>
					ExtraClks		<= SCLK;
					StateVal			<= x"02";

            when WAIT_HIGH =>
					ExtraClks		<= '0';
					StateVal			<= x"01";

            when WAIT_LOW =>
					StateVal			<= x"02";

            when LOAD_COUNT =>
					WE_OUT <= '0';
               RxShiftCountLd   <= '1';
					StateVal			<= x"03";

            when EN_COUNT =>
               RxShiftCountLd   <= '0';
               RxShiftCountEn   <= '1';					-- Must be enabled state before counting!
   				RxFrameCount <= RxFrameCount - "1";
   				RxAddrReg <= RxAddrReg + "1";
					StateVal			<= x"04";

            when COUNT_SHIFT =>
 					RxFrameCount <= RxFrameCount;
					RxAddrReg <= RxAddrReg;
					StateVal			<= x"05";

            when SHIFT_DATA_READY =>
					DATA_OUT <= RxShiftReg;
					ADDR_OUT <= RxAddrReg;
					WE_OUT <= '1';
					StateVal			<= x"06";
					null;

				when LAST_SHIFT =>
					WE_OUT <= '0';
					StateVal			<= x"07";
					null;
 				
				when SHIFT_DONE =>
					RxShiftCountEn   <= '0';
					StateVal			<= x"08";
				
            when others =>
               null;

         end case;

      end if;
   end process;

   --
   --   CREATE EDGE CLOCKS
   --
   process (CLK, RESET, SCLK) begin

      if (RESET = '1') then
         SClkLo	<= '0';
         SClkHi	<= '0';
		elsif (rising_edge(CLK)) then
			SClkLo1 <= SClkLo;
			SClkLo2 <= SClkLo1;
			SClk0 <= SCLK;
         if (SClk0 = '0' and SCLK = '1') then
				SClkHi <= '1';
			else
				SClkHi <= '0';
			end if;
			if (SClk0 = '1' and SCLK = '0') then
				SClkLo <= '1';
         else
            SClkLo <= '0';
         end if;
      end if;

   end process;

   --
   --   SHIFT COUNTER & SERIAL-TO-PARALLEL CONVERTER
   --
   process (CLK, RESET, RxShiftCountEn, RxShiftCountLd, SDATA_RX) begin
     if (RESET = '1') then
			RxShiftCount <= "00000";
			RxShiftReg <= X"000000";
			FRAME_RX <= '0';
			RX_CLK <= '0';
     elsif (rising_edge (CLK)) then
        if (RxShiftCountLd = '1') then
				if (RxFrameCount(3 downto 0) = 1) then
          		 RxShiftCount <= "11111";
				else
					RxShiftCount <= "11000";
				end if;
        elsif (RxShiftCountEn = '1' and SClkHi = '1' and RxShiftCount /= 0) then
			if (RxFrameCount(3 downto 0) = 0) then
				if (RxShiftCount > 13) then
					RX_CLK <= '1';
--				else
--					RX_CLK <= '0';
				end if;
				if (RxShiftCount = 8 and RxFrameCount /= 0 and (RxFrameCount > FRAME_LIMIT)) then
					FRAME_RX <= '1';
					ROW_SYNC <= '1';  -- Every 16 frames add a row sync
				elsif (RxShiftCount = 6 and RxFrameCount /= 0 and (RxFrameCount > FRAME_LIMIT)) then
					FRAME_RX <= '1';		-- Add an extra pulse every row 
					ROW_SYNC <= '0';
				else
					FRAME_RX <= '0';
					ROW_SYNC <= '0';
				end if;
			else
				if (RxShiftCount > 6) then
					RX_CLK <= '1';
--				else
--					RX_CLK <= '0';
				end if;
				if (RxShiftCount = 1 and (RxFrameCount > FRAME_LIMIT)) then
					FRAME_RX <= '1';
				else
					FRAME_RX <= '0';
				end if;
			end if;
				RxShiftCount <= RxShiftCount;
				RxShiftReg <= RxShiftReg;
        elsif (RxShiftCountEn = '1' and SClkLo = '1' and RxShiftCount /= 0) then
				RX_CLK <= '0';
				RxShiftCount <= RxShiftCount - "1";
				if (RxFrameCount(3 downto 0) = 0 and RxShiftCount < 8) then
					RxShiftReg <= RxShiftReg;
				else
					RxShiftReg <= RxShiftReg(22 downto 0) & SDATA_RX;
				end if;
        elsif (currState = SHIFT_DONE) then
				RX_CLK <= '0';
				FRAME_RX <= '0';
				ROW_SYNC <= '0';
				RxShiftCount <= RxShiftCount;
				RxShiftReg <= RxShiftReg;
        elsif ((currState = PULSE_1) or (currState = PULSE_2)) then
				RX_CLK <= ExtraClks;
				FRAME_RX <= ExtraClks;
				RxShiftCount <= RxShiftCount;
				RxShiftReg <= RxShiftReg;
			else
				RxShiftCount <= RxShiftCount;
				RxShiftReg <= RxShiftReg;
        end if;
     end if;
   end process;


end RTL;
