-------------------------------------------------------------------------------
-- Title         : ASIC1
-- Project       : ADSC ASIC TEST PROGRAM
-------------------------------------------------------------------------------
-- File          : tx_port.vhd
-- Author        : D. Stevenson
-- Created       : 11.Sept.2004
-- Last modified : 11.Sept.2004
-------------------------------------------------------------------------------
-- Description :
--
--    Implement the parallel-to-serial shifter
--
-------------------------------------------------------------------------------
-- Modification history :
--
-- VERSION     :  1.0    11.Sept.2004    D. Stevenson
-- DESCRIPTION :  First Draft
--
-------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity tx_port is
    Port ( CLK : in std_logic;
           RESET : in std_logic;
			  SCLK : in std_logic;
           SCLK_HI : in std_logic;
           SHIFT_CMD : in std_logic;
			  FRAME_COUNT : in UNSIGNED(15 downto 0);
           DATA_IN : in std_logic_vector(23 downto 0);
			  ADDR_OUT : out UNSIGNED(15 downto 0);
			  RD_OUT : out std_logic;
           SDATA_TX : out std_logic;
           FRAME_TX : out std_logic;
			  TX_CLK : out std_logic;
			  TX_BUSY : out std_logic);
end tx_port;

architecture RTL of tx_port is

   type TXStateType is (
      IDLE,                -- State Machine is IDLE
      WAIT_SHIFT,          -- Wait for Rising SCLK
      LOAD_SHIFT,          -- Load the Shift Counter
		EN_COUNT,
      COUNT_SHIFT,         -- Count Shift SCLKS
      SHIFT_DATA_READY,    -- Shift Channel Data Ready
		SHIFT_DONE
   );

   signal nextState			: TXStateType;
   signal currState			: TXStateType;

   signal TxShiftReg			: std_logic_vector(23 downto 0);
   signal MyDataReg			: std_logic_vector(23 downto 0);
   signal TxFrameCount		: UNSIGNED(15 downto 0);
   signal TxCount				: UNSIGNED(15 downto 0);
   signal TxShiftCount		: UNSIGNED(4 downto 0);
	signal TxClkEnable		: std_logic;
   signal TxShiftCountEn	: std_logic;
   signal TxShiftCountLd	: std_logic;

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
   process(currState, TxShiftCount, TxFrameCount, SCLK_HI, SHIFT_CMD) begin

      nextState <= IDLE;

      case currState is
         when IDLE =>
				if (SHIFT_CMD = '1') then
               nextState <= WAIT_SHIFT;
            else
               nextState <= IDLE;
            end if;

         when WAIT_SHIFT =>
            if (SCLK_HI = '1') then
               nextState <= LOAD_SHIFT;
            else
               nextState <= WAIT_SHIFT;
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
				if (SCLK_HI = '1') then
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
         TX_BUSY			<= '0';
      elsif (rising_edge(CLK)) then
         case nextState is
            when IDLE =>
   				TxFrameCount <= FRAME_COUNT;
					TxCount <= x"0000";
               TxShiftCountEn   <= '0';
               TxShiftCountLd   <= '0';
               TX_BUSY			<= '0';
					ADDR_OUT <= x"0000";
					RD_OUT <= '1';

            when WAIT_SHIFT =>
					MyDataReg <= DATA_IN;
					RD_OUT <= '0';
					TX_BUSY <= '1';

            when LOAD_SHIFT =>
               TxShiftCountLd   <= '1';

            when EN_COUNT =>
               TxShiftCountLd   <= '0';
               TxShiftCountEn   <= '1';					-- Must be enabled state before counting!
           		TxFrameCount <= TxFrameCount - "1";
					TxCount <= TxCount + "1";

            when COUNT_SHIFT =>
           		TxFrameCount <= TxFrameCount;
					ADDR_OUT <= TxCount;
					RD_OUT <= '1';

            when SHIFT_DATA_READY =>
               TxShiftCountEn   <= '0';
					MyDataReg <= DATA_IN;
					RD_OUT <= '0';
 
				when SHIFT_DONE =>
					null;
				
            when others =>
               null;

         end case;

      end if;
   end process;


   --
   --   SHIFT COUNTER & PARALLEL-TO-SERIAL CONVERTER
   --
   process (CLK, RESET, TxShiftCountEn, TxShiftCountLd) begin
     if (RESET = '1') then
			TxShiftCount <= "00000";
			TxShiftReg <= X"000000";
			TxClkEnable <= '0';
			SDATA_TX <= '0';
			FRAME_TX <= '0';
     elsif (rising_edge(CLK)) then
        if (TxShiftCountLd = '1') then
           TxShiftCount <= "11000";
			  TxShiftReg <= MyDataReg; --DATA_IN;
        elsif (TxShiftCountEn = '1' and SCLK_HI = '1' and TxShiftCount /= 0) then
		  		TxClkEnable <= '1';
				if (TxShiftCount = 24) then
					FRAME_TX <= '1';
				else
					FRAME_TX <= '0';
				end if;
				TxShiftCount <= TxShiftCount - "1";
				SDATA_TX <= TxShiftReg(23);
				TxShiftReg <= TxShiftReg(22 downto 0) & '0';
        elsif (SCLK_HI = '1' and currState = SHIFT_DONE) then
		  		TxClkEnable <= '0';
				TxShiftCount <= TxShiftCount;
				TxShiftReg <= TxShiftReg;
				SDATA_TX <= '0';
        else
				TxShiftCount <= TxShiftCount;
				TxShiftReg <= TxShiftReg;
        end if;
     end if;
	end process;
 
   process (CLK, RESET, TxClkEnable) begin
		if (RESET = '1') then
			TX_CLK <= '1';			-- Invert this
		elsif (rising_edge(CLK)) then
			if (TxClkEnable = '1') then
				TX_CLK <= SCLK;  -- Invert this "not SCLK"
			else
				TX_CLK <= '1';		-- Invert this
			end if;
		end if;
	end process;

end RTL;
