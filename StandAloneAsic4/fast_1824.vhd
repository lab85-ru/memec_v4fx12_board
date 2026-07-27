-------------------------------------------------------------------------------
-- Title         : ASIC1
-- Project       : ADSC ASIC TEST PROGRAM
-------------------------------------------------------------------------------
-- File          : fast_1824.vhd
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
-- VERSION     :  1.2    18-Mar.2005    D. Stevenson
-- DESCRIPTION :  Change design for high-speed
--
-- VERSION     :  1.1    4-Mar.2005    D. Stevenson
-- DESCRIPTION :  Change 24 bit output time to only shift 18 bits in
--					:  Add 18 additional frame pulses, and shift location of pulse
--
-- VERSION     :  1.0    21.Feb.2005    D. Stevenson
-- DESCRIPTION :  First Draft
--
-------------------------------------------------------------------------------
--          100 MHz                |<---- 10 nS ---->|
--                                  ________          ________          ____
-- SCLK (Raw Serial Clock)        _|        |________|        |________|    
--                                   ________          ________          ___
-- RX_CLK (Gated Clock w/pulses)  __|        |________|        |________|     
--                                         ________          ________          __
-- RxC (Clock Output from FPGA)   ________|        |________|        |________|     
--                                           ________          ________          _
-- FastClk (Clock Input to ASIC)  __________|        |________|        |________|     
--                                                   ______________    ___________
-- DestData (Data From ASIC)      _______________////______________////___________     
--                                                     ______________    _________
-- RxD (Data From ASIC in FPGA)   _________________////______________////_________  
--                                           ________          ________          _
-- FastClk (Clock Input to ASIC) 1__________|        ^________|        ^________|   
--                                                      ________          ______
-- RX_CLK (Gated Clock w/pulses) 2_____________________^        |________^     
--
-- Two choices to sample data: 
--  1) Falling edge of delayed clock.
--   Set all clockings to falling edge including fast_dest_ram module, and clock
--    fast_dest_ram with "RX_CLK_1".
--
--  2) Rising edge of not-so-delayed clock but moved forward one cycle. 
--   Set all clockings to rising edge including fast_dest_ram, and clock fast_dest_ram
--    with "DecClock" which is decoded one cycle of SCLK later.
--
--  BOTH METHODS MISS THE DATA WINDOW, A THIRD METHOD delayed clock rising edge gets
--    consistent results up to 100mhz, but with the data off by one bit.
--  Probably need the returning clock delayed some more and use the falling edge.


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity fast_1824 is
    Port ( CLK : in std_logic;
           RESET : in std_logic;
			  SCLK : in std_logic;
           RX_CLK_1 : in std_logic;
           SHIFT_CMD : in std_logic;
			  FRAME_COUNT : in UNSIGNED(15 downto 0);
           DATA_OUT : out std_logic_vector(23 downto 0);
			  ADDR_IN : in std_logic_vector(15 downto 0);
			  RD_IN : in std_logic;
           SDATA_RX : in std_logic;
           FRAME_RX : out std_logic;
			  ROW_SYNC : out std_logic;
			  RX_CLK : out std_logic;
			  RX_BUSY : out std_logic;
			  FAST_PORT : out std_logic_vector(7 downto 0)
			  );
end fast_1824;

architecture RTL of fast_1824 is

   type RXstateType is (
      IDLE,                -- State Machine is IDLE
		WAIT_PULSE,				-- Wait for extra pulse state
		PULSE_1,					-- First extra pulse
      NOPULSE_1,				-- No Pulse
		PULSE_2,					-- Second extra pulse
      NOPULSE_2,				-- No Pulse
      LOAD_COUNT,          -- Load the Shift Counter
		EN_COUNT,
      COUNT_SHIFT,         -- Count Shift SCLKS
      SHIFT_DATA_READY,    -- Shift Channel Data Ready
		LAST_SHIFT,
		SHIFT_DONE
   );

   signal nextState			: RXstateType;
   signal currState			: RXstateType;

   signal RxRegIn				: std_logic_vector(17 downto 0);
   signal RxRegOut			: std_logic_vector(17 downto 0);
	signal RxAddrReg			: std_logic_vector(8 downto 0);
	signal RxWordWrite		: std_logic;
	signal RxDesBusy			: std_logic;
   signal RxFrameCount		: UNSIGNED(15 downto 0);
   signal RxShiftCount		: UNSIGNED(4 downto 0);
	signal RxClkGate			: std_logic;
	signal DecClkGate			: std_logic;
   signal RxShiftCountEn	: std_logic;
   signal RxShiftCountLd	: std_logic;
	signal StateVal			: std_logic_vector(7 downto 0);
	signal ExtraClks			: std_logic;

	signal RecClock			: std_logic;
	signal DecClock			: std_logic;
	signal RAMClock			: std_logic;

component fast_dest_ram
	port (
		addra						: IN std_logic_VECTOR(8 downto 0);
		addrb						: IN std_logic_VECTOR(8 downto 0);
		clka						: IN std_logic;
		clkb						: IN std_logic;
		dina						: IN std_logic_VECTOR(17 downto 0);
		douta						: OUT std_logic_VECTOR(17 downto 0);
		doutb						: OUT std_logic_VECTOR(17 downto 0);
		ena						: IN std_logic;
		enb						: IN std_logic;
		wea						: IN std_logic
		);
end component;

begin
   --
   --   UPDATE THE CURRENT STATE-VECTOR REGISTER
   --
   process(SCLK, RESET, nextState) begin
       if (RESET = '1') then
           currState <= IDLE;
       elsif (rising_edge(SCLK)) then
           currState <= nextState;
       end if;
   end process;

   --
   --   NEXT STATE CONDITIONING LOGIC
   --
   process(currState, RxShiftCount, RxFrameCount, SHIFT_CMD) begin

      nextState <= IDLE;

      case currState is
         when IDLE =>
				if (SHIFT_CMD = '1') then
               nextState <= WAIT_PULSE;
            else
               nextState <= IDLE;
            end if;

 			when WAIT_PULSE =>
				nextState <= PULSE_1;

         when PULSE_1 =>
            nextState <= NOPULSE_1;

         when NOPULSE_1 =>
            nextState <= PULSE_2;

         when PULSE_2 =>
            nextState <= NOPULSE_2;

         when NOPULSE_2 =>
            nextState <= LOAD_COUNT;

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
					nextState <= SHIFT_DONE;
				
			when SHIFT_DONE =>
               nextState <= IDLE;

         when others =>
            null;

      end case;
   end process;

   --
   --   OUTPUT CONDITIONING LOGIC
   --
   process(SCLK, RESET, nextState) begin
      if (RESET = '1') then
         RxShiftCountEn		<= '0';
         RxShiftCountLd		<= '0';
			RxDesBusy			<= '0';
			StateVal				<= x"00";
--			RxWordWrite			<= '0';
			ExtraClks			<= '0';
      elsif (rising_edge(SCLK)) then
         case nextState is
            when IDLE =>
   				RxFrameCount	<= FRAME_COUNT;
--					RxAddrReg		<= "111111111";
--					RxWordWrite		<= '0';
               RxShiftCountEn   <= '0';
               RxShiftCountLd   <= '0';
					RxDesBusy		<= '0';
					ExtraClks		<= '0';
					StateVal			<= x"00";

				when WAIT_PULSE =>
					RxDesBusy			<= '1';
					StateVal			<= x"00";

            when PULSE_1 =>
					ExtraClks		<= '1';
					StateVal			<= x"01";

				when NOPULSE_1 =>
					ExtraClks		<= '0';
					StateVal			<= x"01";

            when PULSE_2 =>
					ExtraClks		<= '1';
					StateVal			<= x"02";

				when NOPULSE_2 =>
					ExtraClks		<= '0';
					StateVal			<= x"02";

            when LOAD_COUNT =>
					ExtraClks		<= '0';
--					RxWordWrite 	<= '0';
               RxShiftCountLd   <= '1';
					StateVal			<= x"03";

            when EN_COUNT =>
               RxShiftCountLd   <= '0';
               RxShiftCountEn   <= '1';					-- Must be enabled state before counting!
   				RxFrameCount 	<= RxFrameCount - "1";
--   				RxAddrReg 		<= RxAddrReg + 1;
					StateVal			<= x"04";

            when COUNT_SHIFT =>
 					RxFrameCount 	<= RxFrameCount;
--					RxAddrReg 		<= RxAddrReg;
					StateVal			<= x"05";

            when SHIFT_DATA_READY =>
--					RxWordWrite 	<= '1';
					StateVal			<= x"06";
					null;

				when LAST_SHIFT =>
--					RxWordWrite 	<= '0';
					StateVal			<= x"07";
					null;
 				
				when SHIFT_DONE =>
					RxShiftCountEn	<= '0';
					StateVal			<= x"08";
				
            when others =>
               null;

         end case;

      end if;
   end process;

   --
   --   RX CLOCK, FRAME PULSES, AND ROW SYNCS
   --
   process (SCLK, RESET, RxShiftCountEn, RxShiftCountLd, SDATA_RX) begin
     if (RESET = '1') then
			RxShiftCount <= "00000";
			FRAME_RX <= '0';
			RxClkGate <= '0';
			DecClkGate <= '0';
			RxAddrReg		<= "111111111";
     elsif (rising_edge (SCLK)) then
	  		if (CURRSTATE = IDLE) then
			RxAddrReg <= "111111111";
			end if;
        if (RxShiftCountLd = '1') then
				if (RxFrameCount(3 downto 0) = 1) then
          		 RxShiftCount <= "11111";
				else
					RxShiftCount <= "11000";
				end if;
   			RxAddrReg <= RxAddrReg + 1;
        elsif (RxShiftCountEn = '1' and RxShiftCount /= 0) then
			if (RxFrameCount(3 downto 0) = 0) then
				if (RxShiftCount > 13) then
					RxClkGate <= '1';
				else
					RxClkGate <= '0';
				end if;
				if (RxShiftCount < 31 and RxShiftCount > 12) then
					DecClkGate <= '1';
				else
					DecClkGate <= '0';
				end if;
				if (RxShiftCount = 8) then
					FRAME_RX <= '1';
					ROW_SYNC <= '1';  -- Every 16 frames add a row sync
				elsif (RxShiftCount = 6) then
					FRAME_RX <= '1';		-- Add an extra pulse every row 
					ROW_SYNC <= '0';
				else
					FRAME_RX <= '0';
					ROW_SYNC <= '0';
				end if;
			else
				if (RxShiftCount > 6) then
					RxClkGate <= '1';
				else
					RxClkGate <= '0';
				end if;
				if (RxShiftCount < 24 and RxShiftCount > 5) then
					DecClkGate <= '1';
				else
					DecClkGate <= '0';
				end if;
				if (RxShiftCount = 1) then
					FRAME_RX <= '1';
				else
					FRAME_RX <= '0';
				end if;
			end if;
			RxShiftCount <= RxShiftCount - "1";
   		RxAddrReg <= RxAddrReg;
        elsif (currState = SHIFT_DONE) then
				RxClkGate <= '0';
				DecClkGate <= '0';
				FRAME_RX <= '0';
				ROW_SYNC <= '0';
				RxShiftCount <= RxShiftCount;
   			RxAddrReg <= RxAddrReg;
        else
				RxClkGate <= ExtraClks;
				DecClkGate <= '0'; --ExtraClks;
				FRAME_RX <= ExtraClks;
				RxShiftCount <= RxShiftCount;
   			RxAddrReg <= RxAddrReg;
        end if;
     end if;
   end process;


U0 : fast_dest_ram
		port map (
			addra 	=> RxAddrReg,
			addrb 	=> ADDR_IN(8 downto 0),
			clka 		=> RAMClock, --RX_CLK_1, --RecClock, --
			clkb 		=> CLK,
			dina 		=> RxRegIn,
			douta 	=> RxRegOut,
			doutb 	=> DATA_OUT(17 downto 0),
			ena 		=> RxDesBusy,
			enb 		=> RD_IN,
			wea 		=> RxWordWrite
			);

process (RxShiftCountEn, RxShiftCount, RxDesBusy) begin
	if (RxShiftCountEn = '1' and 
		(( RxShiftCount > 3 and RxFrameCount(3 downto 0) /= 0) or RxShiftCount > 10 )) then
		RxWordWrite <= '1';
		RxRegIn <= RxRegOut(16 downto 0) & SDATA_RX;
		RAMClock <= DecClock; -- THIS MUX IS JUST TO DELAY THE CLOCK WITH DATA NOT USEFUL OTHERWISE !!!
	elsif	( RxDesBusy = '0') then
		RxRegIn <= "000000000000000000";
		RxWordWrite <= '0';
		RAMClock <= '0';
	else
		RxWordWrite <= '0';
		RxRegIn <= RxRegOut;
		RAMClock <= '0';
	end if;
end process;

	DecClock <= RX_CLK_1 and RxDesBusy; --SCLK and DecClkGate;
	RecClock <= SCLK and RxClkGate;
	RX_CLK <= RecClock;

	RX_BUSY <= RxDesBusy;
	FAST_PORT <= RX_CLK_1 & RAMClock & SDATA_RX & RxRegIn(0) & RxRegOut(0) & "000"; --std_logic_vector(RxShiftCount); --RxAddrReg(7 downto 0); --RxRegOut(7 downto 0); --

end RTL;