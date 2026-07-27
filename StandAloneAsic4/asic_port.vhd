library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity asic_port is
    Port ( CLK : in std_logic;
           RESET : in std_logic;
           TxCMD : in std_logic;
           TxCount : in UNSIGNED(15 downto 0);
           TxD : out std_logic;
           TxC : in std_logic);
end asic_port;

architecture RTL of asic_port is

   type TXStateType is (
      IDLE,                -- State Machine is IDLE
      WAIT_SHIFT_0H,       -- Wait for Rising TxC
      WAIT_SHIFT_0L,       -- Wait for Falling TxC
      WAIT_SHIFT_1H,       -- Wait for Rising TxC
      WAIT_SHIFT_1L,       -- Wait for Falling TxC
      LOAD_SHIFT,          -- Load the Shift Counter
		EN_COUNT,
      COUNT_SHIFT,         -- Count Shift TxCS
      SHIFT_DATA_READY,    -- Shift Channel Data Ready
		SHIFT_DONE
   );

   signal nextState			: TXStateType;
   signal currState			: TXStateType;

	signal SClkHi				: std_logic;
	signal SClkLo				: std_logic;
	signal SClk0				: std_logic;
   signal TxShiftReg			: std_logic_vector(17 downto 0);
   signal TxFrameCount		: UNSIGNED(15 downto 0);
   signal TxShiftCount		: UNSIGNED(4 downto 0);
   signal TxShiftCountEn	: std_logic;
   signal TxShiftCountLd	: std_logic;
	signal TXDone				: std_logic;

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
   process(currState, TxShiftCount, SClkHi, TxCMD) begin

      nextState <= IDLE;

      case currState is
         when IDLE =>
				if (TxCMD = '1') then
               nextState <= WAIT_SHIFT_0H;
            else
               nextState <= IDLE;
            end if;

         when WAIT_SHIFT_0H =>
            if (SClkHi = '1') then
               nextState <= WAIT_SHIFT_0L;
            else
               nextState <= WAIT_SHIFT_0H;
            end if;

         when WAIT_SHIFT_0L =>
            if (SClkLo = '1') then
               nextState <= WAIT_SHIFT_1H;
            else
               nextState <= WAIT_SHIFT_0L;
            end if;

         when WAIT_SHIFT_1H =>
            if (SClkHi = '1') then
               nextState <= WAIT_SHIFT_1L;
            else
               nextState <= WAIT_SHIFT_1H;
            end if;

         when WAIT_SHIFT_1L =>
            if (SClkLo = '1') then
               nextState <= LOAD_SHIFT;
            else
               nextState <= WAIT_SHIFT_1L;
            end if;

         when LOAD_SHIFT =>
            nextState <= EN_COUNT;

         when EN_COUNT =>
            nextState <= COUNT_SHIFT;

         when COUNT_SHIFT =>
            if (TxShiftCount = 0) then
               nextState <= SHIFT_DATA_READY;
            else
               nextState <= COUNT_SHIFT;
            end if;

         when SHIFT_DATA_READY =>
				if (TxFrameCount = 0) then
					nextState <= SHIFT_DONE;
				else
					nextState <= LOAD_SHIFT;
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
         TxShiftCountEn   <= '0';
         TxShiftCountLd   <= '0';
         TXDone			<= '0';
      elsif (rising_edge(CLK)) then
         case nextState is
            when IDLE =>
   				TxFrameCount <= TxCount;
               TxShiftCountEn   <= '0';
               TxShiftCountLd   <= '0';
               TXDone			<= '0';

--            when WAIT_SHIFT =>
--					null;

            when LOAD_SHIFT =>
               TxShiftCountLd   <= '1';

            when EN_COUNT =>
               TxShiftCountLd   <= '0';
               TxShiftCountEn   <= '1';					-- Must be enabled state before counting!
           		TxFrameCount <= TxFrameCount - "1";

            when COUNT_SHIFT =>
           		TxFrameCount <= TxFrameCount;

            when SHIFT_DATA_READY =>
               TxShiftCountEn   <= '0';
 
				when SHIFT_DONE =>
					TXDone			<= '1';
				
            when others =>
               null;

         end case;

      end if;
   end process;

   --
   --   CREATE EDGE CLOCKS
   --
   process (CLK, RESET, TxC) begin

      if (RESET = '1') then
         SClkLo	<= '0';
         SClkHi	<= '0';
		elsif (rising_edge(CLK)) then
			SClk0 <= TxC;
         if (SClk0 = '0' and TxC = '1') then
				SClkHi <= '1';
			else
				SClkHi <= '0';
			end if;
			if (SClk0 = '1' and TxC = '0') then
				SClkLo <= '1';
         else
            SClkLo <= '0';
         end if;
      end if;

   end process;


   --
   --   SHIFT COUNTER & PARALLEL-TO-SERIAL CONVERTER
   --
   process (CLK, RESET, TxShiftCountEn, TxShiftCountLd) begin
     if (RESET = '1') then
			TxShiftCount <= "00000";
			TxShiftReg <= "000000000000000000";
			TxD <= '0';
     elsif (rising_edge(CLK)) then
        if (TxShiftCountLd = '1') then
           TxShiftCount <= "10010";	 -- <= 18;
-- TEMPORARY VALUE
			  TxShiftReg <= x"00" & std_logic_vector(TxFrameCount(7 downto 0)) & "00"; -- & std_logic_vector(TxFrameCount(7 downto 0));
        elsif (TxShiftCountEn = '1' and SClkHi = '1' and TxShiftCount /= 0) then
				TxShiftCount <= TxShiftCount - "1";
				TxD <= TxShiftReg(17);
				TxShiftReg <= TxShiftReg(16 downto 0) & '0';
        elsif (SClkLo = '1' and currState = SHIFT_DONE) then
				TxShiftCount <= TxShiftCount;
				TxShiftReg <= TxShiftReg;
				TxD <= '0';
        else
				TxShiftCount <= TxShiftCount;
				TxShiftReg <= TxShiftReg;
        end if;
     end if;
	end process;
 
end RTL;