-------------------------------------------------------------------------------
-- Title         : ASIC1
-- Project       : ADSC ASIC TEST PROGRAM
-------------------------------------------------------------------------------
-- File          : rabbit_slave.vhd
-- Author        : D. Stevenson
-- Created       : 9.AUG.2004
-- Last modified : 9.AUG.2004
-------------------------------------------------------------------------------
-- Description :
--
--    Decode and generate timing to access the Rabbit registers.  Runs at the
--			system clock rate of 50 Mhz.
--
-------------------------------------------------------------------------------
-- Modification history :
--
-- VERSION     :  1.0    9.AUG.2004    D. Stevenson
-- DESCRIPTION :  First Draft
--
-------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity rabbit_slave_port is
    Port ( 
		CLK 			: in std_logic;
		RESET 		: in std_logic;
		SLAVE_RD 	: out std_logic;
		SLAVE_WR 	: out std_logic;
		SLAVE_CS 	: out std_logic;
		SLAVE_ADDR 	: in std_logic_vector(1 downto 0);
		DATA_IN 		: in std_logic_vector(7 downto 0);
		DATA_OUT 	: out std_logic_vector(7 downto 0);

		SPD0R_RD 	: out std_logic_vector(7 downto 0);
		SPD0R_WR 	: in std_logic_vector(7 downto 0);
		SPD1R 		: out std_logic_vector(7 downto 0);
		SPD2R 		: in std_logic_vector(7 downto 0);
		SPSR_RD 		: out std_logic_vector(7 downto 0);
		SPSR_WR 		: in std_logic_vector(7 downto 0);

		RD_CMD		: in std_logic;
		WR_CMD		: in std_logic;
		CMD_ACK		: out std_logic
		);
end rabbit_slave_port;

architecture Behavioral of rabbit_slave_port is

   type slaveStateType is (
      IDLE,					-- State Machine is IDLE

		PREREAD,				-- State required to setup downcounter
      STARTREAD,			-- Set the Address and CS
      RDPULSE,				-- Hold the RD Pulse
		READDATA,			-- Read data
      POSTREAD,			-- Remove the RD pulse

		PREWRITE,			-- State required to setup downcounter
      STARTWRITE,			-- Set the Address and CS
      WRPULSE,				-- Hold the WR	Pulse
		POSTWRITE			-- Remove the WR pulse
		);

-- 4-bit register to count states plenty large enough to implement Rabbit timing

	signal downCount			: UNSIGNED(3 downto 0);
	signal downCountData		: UNSIGNED(3 downto 0);

	signal downCountEnable	: STD_LOGIC;
	signal downCountLoad		: STD_LOGIC;

	signal currState			: slaveStateType;
	signal nextState			: slaveStateType;


begin

   --
   --   UPDATE THE CURRENT STATE-VECTOR REGISTER
   --
   process(CLK, RESET, nextState) begin
      if (RESET = '1') then
			currState <= IDLE;
      elsif (rising_edge (CLK)) then
			currState <= nextState;
      end if;
   end process;

   --
   --   NEXT STATE CONDITIONING LOGIC
   --
   process(currState, downCount, RD_CMD, WR_CMD) begin
               
      nextState <= IDLE;

      case currState is
         when IDLE =>
            if (RD_CMD = '1') then
               nextState <= PREREAD;
				elsif (WR_CMD = '1') then
					nextState <= PREWRITE;
            else
               nextState <= IDLE;
            end if;

			when PREREAD =>
				nextState <= STARTREAD;

			when STARTREAD => 
				nextState <= RDPULSE;

         when RDPULSE =>
            if (downCount = 0) then
               nextState <= READDATA;
            else
               nextState <= RDPULSE;
            end if;

			when READDATA =>
				nextState <= POSTREAD;

         when POSTREAD =>
				nextState <= IDLE;

			when PREWRITE =>
				nextState <= STARTWRITE;

         when STARTWRITE =>
            nextState <= WRPULSE;

         when WRPULSE =>
            if (downCount = 0) then
               nextState <= POSTWRITE;
            else
               nextState <= WRPULSE;
            end if;

         when POSTWRITE =>
				nextState <= IDLE;

         when others =>
            null;

      end case;
      
   end process;

   --
   --   OUTPUT CONDITIONING LOGIC
	--		Note: Since state machine is running at main clock freq.
	--		downcounter takes one additional state to take effect.  So it
	--		must be presented one state earlier than needed.
   --
   process(CLK, RESET, currState) begin
      if (RESET = '1') then
         downCountEnable <= '0';
         downCountLoad   <= '0';
         downCountData <= x"0";
			SLAVE_RD <= '0';
			SLAVE_WR <= '0';
			SLAVE_CS <= '0';
			CMD_ACK <= '0';

      elsif (rising_edge(CLK)) then
         case currState is
            when IDLE =>
               downCountEnable <= '0';
               downCountLoad   <= '0';
					downCountData <= x"0";
					SLAVE_RD <= '0';
					SLAVE_WR <= '0';
					SLAVE_CS <= '0';

				when PREREAD =>
					SLAVE_RD <= '0';
               downCountEnable <= '0';
               downCountLoad <= '1';
               downCountData <= x"2";					
            when STARTREAD =>
               downCountEnable <= '1';
               downCountLoad <= '0';
					SLAVE_CS <= '1';
					CMD_ACK <= '0';
				when RDPULSE =>
					SLAVE_RD <= '1';
				when READDATA =>
               downCountEnable <= '0';
               null;
            when POSTREAD =>
					SLAVE_RD <= '0';
					CMD_ACK <= '1';

				when PREWRITE =>
					SLAVE_WR <= '0';
               downCountEnable <= '0';
               downCountLoad <= '1';
               downCountData <= x"3";
            when STARTWRITE =>
               downCountEnable <= '1';
               downCountLoad <= '0';
					SLAVE_CS <= '1';
					CMD_ACK <= '0';
				when WRPULSE =>
					SLAVE_WR <= '1';
            when POSTWRITE =>
               downCountEnable <= '0';
					SLAVE_WR <= '0';
					CMD_ACK <= '1';

            when others =>
               null;
 
         end case;
 
      end if;
 
   end process;

   --
   --   Register Decoding
   --
   process (CLK, RESET, SLAVE_ADDR, currState) begin
      if (RESET = '1') then
         SPD0R_RD <= x"00";
			SPD1R		<= x"00";
			SPSR_RD	<= x"00";

      elsif (rising_edge (CLK)) then
         if (currState = READDATA) then
--			SPD1R <= DATA_IN;
					case SLAVE_ADDR is
						when "00" =>
							SPD0R_RD <= DATA_IN;
						when "01" =>
							SPD1R <= DATA_IN;
						when "11" =>
							SPSR_RD <= DATA_IN;
						when others =>
							null;
					end case;
         end if;
      end if;
   end process;

   process (CLK, RESET, SLAVE_ADDR, currState) begin
      if (RESET = '1') then
         DATA_OUT <= x"00";

      elsif (rising_edge (CLK)) then
         if (currState = WRPULSE) then
					case SLAVE_ADDR is
						when "00" =>
							DATA_OUT <= SPD0R_WR;
						when "10" =>
							DATA_OUT <= SPD2R;
						when "11" =>
							DATA_OUT <= SPSR_WR;
						when others =>
							null;
					end case;
         end if;
      end if;
   end process;

   --
   --   DOWN COUNTER
   --
   process (CLK, RESET, downCountEnable, downCount) begin
      if (RESET = '1') then
         downCount <= x"0";

      elsif (rising_edge (CLK)) then
         if (downCountLoad = '1') then
            downCount <= downCountData;
         elsif (downCountEnable = '1' and downCount /= 0) then
            downCount <= downCount - "1";
         else
            downCount <= downCount;
         end if;
      end if;

   end process;

end Behavioral;
