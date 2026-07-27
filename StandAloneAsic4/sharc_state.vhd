-------------------------------------------------------------------------------
-- Title         : ASIC4
-- Project       : ADSC ASIC TEST PROGRAM
-------------------------------------------------------------------------------
-- File          : sharc_state.vhd
-- Author        : D. Stevenson
-- Created       : 9.AUG.2004
-- Last modified : 9.AUG.2004
-------------------------------------------------------------------------------
-- Description :
--
--    Module to sequence data transfers from rabbit slave port
--			to/from the serial port.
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

entity sharc_state is
    Port (	CLK 				: in std_logic;
				RESET 			: in std_logic;
				STATECLK			: in std_logic;
				STATECLK_HI		: in std_logic;

				COMMAND_REG		: in std_logic_vector(7 downto 0);
				COMMAND_RESP	: out std_logic_vector(7 downto 0);
				DATA_IN_REG		: in std_logic_vector(7 downto 0);
				DATA_OUT_REG	: out std_logic_vector(7 downto 0);
				STATUS_RD_REG	: in std_logic_vector(7 downto 0);
				STATUS_WR_REG	: out std_logic_vector(7 downto 0);

				WRIT_RAM_DATA	: out std_logic_vector(23 downto 0);
				WRIT_RAM_ADDR	: out UNSIGNED(15 downto 0);
				SRCE_RAM_WRIT	: out std_logic;
				DAC_RAM_WRIT	: out std_logic;
				REG_RAM_WRIT	: out std_logic;

				DEST_RAM_LOCK	: out std_logic;
				DEST_RAM_BUSY	: in std_logic;
				DEST_RAM_DATA	: in std_logic_vector(23 downto 0);
				DEST_RAM_ADDR	: out UNSIGNED(15 downto 0);
				DEST_RAM_READ	: out std_logic;

				TXSRC_LOOP		: out std_logic;
				TXSRC_SHFT_CD	: out std_logic;
				TXDAC_LOOP		: out std_logic;
				TXDAC_SHFT_CD	: out std_logic;
				DAC_COUNT		: out UNSIGNED(15 downto 0);
				SRC_COUNT		: out UNSIGNED(15 downto 0);
				TX_COUNT			: out UNSIGNED(15 downto 0);
				RX_COUNT			: out UNSIGNED(15 downto 0);
				CONNECTED		: out std_logic;
				DESTAVAILABLE	: in std_logic;
				DESTFLGCLR		: out std_logic;

				RD_CMD			: out std_logic;
				WR_CMD			: out std_logic;
				ADDRESS			: out std_logic_vector(1 downto 0);
				SLAVEATTN		: in std_logic;
				CMD_ACK			: in std_logic;
				STATEVAL			: out std_logic_vector(7 downto 0);
				TESTPORT			: out std_logic_vector(7 downto 0) --UNSIGNED(7 downto 0)
				);
end sharc_state;

architecture RTL of sharc_state is

	type sharcStateType is (
		INIT,				-- First state after power-up
		IDLE,				-- State Machine is IDLE
		GET_CMD,			-- Read the Rabbit Command register
		CLEAR_INT,		-- Clear the Command interrupt
		REG2_RDY,		-- Wait till Rabbit has cleared Register 2
		ACK_CMD,			-- Acknowledge receipt of command
		ACK_WAIT,		-- Wait for Rabbit to read the ACK
		PARSE_CMD,		-- Got a command, dispatch it

		LOADREG,			-- Load Registers
		LOADREG1,

		CONNECT,			-- Connect to the Rabbit
		DECONNECT,		-- Disconnect from the Rabbit
		UNKNOWN_CMD,	-- Unknown

		NEW_DEST,		-- Rabbit checks new destination file is ready
		NEW_DEST1,		-- Check for Register 2 ready
		RESP_DEST,		-- Respond with an snswer

		RDDEST,			-- Read the asic (destination) file
		RDDEST1,			--	Check for trans byte available

		TRANS_LO,		-- Transfer the Low byte count
		TRANS1,			-- Check high byte ready
		TRANS_HI,		-- Transfer the High byte count

		DEST_RDY,		-- Respond to the Rabbit that data is ready

		WRDATA_1_RDY,
		WRDATA_1,
		WRDATA_2_RDY,
		WRDATA_2,
		WRDATA_3_RDY,
		WRDATA_3,
		WRDATA_DONE,

		WRDAC,			-- Receives the DAC file from the HOST computer
		WRDAC1,

		WRSRCE,			-- Receives the Source file from the HOST computer
		WRSRCE1,
		RDDATA_1_RDY,
		RDDATA_1,		-- READ low byte from Rabbit
		RDDATA_2_RDY,
		RDDATA_2,		-- READ mid bytes from Rabbit
		RDDATA_3_RDY,
		RDDATA_3,		-- READ high bytes from Rabbit
		RDDATA_4,
		RDDATA_DONE,

		WRASRC,
		SHIFTOUT,
		STRTSRCLUP,
		WRADAC,
		SHIFTDAC,
		STRTDACLUP,
		STPSRCLUP,
		STPDACLUP
		);

	signal downCountEnable	: std_logic;
	signal downCountLoad		: std_logic;
	signal transferCount		: UNSIGNED(15 downto 0);
	signal downCount			: UNSIGNED(15 downto 0);
	signal downCountData		: UNSIGNED(15 downto 0);

	signal DacCount			: UNSIGNED(15 downto 0);
	signal SrcCount			: UNSIGNED(15 downto 0);
	signal RegCount			: UNSIGNED(15 downto 0);
	signal TxCount				: UNSIGNED(15 downto 0);
	signal RxCount				: UNSIGNED(15 downto 0);
	signal TxDacLoop			: std_logic;
	signal TxSrcLoop			: std_logic;

	signal currState			: sharcStateType;
	signal nextState			: sharcStateType;

	signal sourceFlag			: std_logic_vector(1 downto 0);

	signal clkdiv_reg			: std_logic_vector(3 downto 0);

	signal SlaveIrq0			: std_logic;
	signal SlaveIrq			: std_logic;
	signal doOneRead			: std_logic;
	signal doOneWrite			: std_logic;
	signal WriteFlag			: std_logic;
	signal destination		: std_logic_vector(23 downto 0);
	signal source				: std_logic_vector(23 downto 0);
	signal stateclk_1			: std_logic;
	signal stateclk_2			: std_logic;
	signal stateclk_3			: std_logic;
	signal stateclk_4			: std_logic;

	constant CMD_CONECT	: std_logic_vector(7 downto 0) := x"A5";
	constant CMD_DISCON	: std_logic_vector(7 downto 0) := x"A8";
	constant CMD_RDDEST	: std_logic_vector(7 downto 0) := x"31";
	constant CMD_WRSRCE	: std_logic_vector(7 downto 0) := x"32";
	constant CMD_WRDAC	: std_logic_vector(7 downto 0) := x"33";
	constant CMD_RDSRCE	: std_logic_vector(7 downto 0) := x"34";
	constant CMD_RDDAC	: std_logic_vector(7 downto 0) := x"35";
	constant CMD_LOADREG : std_logic_vector(7 downto 0) := x"40";
	constant CMD_WRASIC	: std_logic_vector(7 downto 0) := x"81";
	constant CMD_WRADAC	: std_logic_vector(7 downto 0) := x"84";
	constant CMD_STRTSL	: std_logic_vector(7 downto 0) := x"82";
	constant CMD_STRTDL	: std_logic_vector(7 downto 0) := x"83";
	constant CMD_STPSLP	: std_logic_vector(7 downto 0) := x"86";
	constant CMD_STPDLP	: std_logic_vector(7 downto 0) := x"87";

	constant CMD_NWDEST	: std_logic_vector(7 downto 0) := x"B7";

	constant ACK_HASDAT	: std_logic_vector(7 downto 0) := x"C4";
	constant ACK_NODATA	: std_logic_vector(7 downto 0) := x"C3";

begin

   --
   --   UPDATE THE CURRENT STATE-VECTOR REGISTER
   --
   process(CLK, RESET, STATECLK_HI) begin
      if (RESET = '1') then
           currState <= IDLE;
      elsif (rising_edge (CLK)) then
         -- Only allow state changes on the
         -- rising edge of the StateClk
         if (STATECLK_HI = '1') then
            currState <= nextState;
         else
            currState <= currState;
         end if;
      end if;
   end process;

   --
   --   NEXT STATE CONDITIONING LOGIC
   --
   process(currState, downcount, COMMAND_REG, SlaveIrq, STATUS_RD_REG, WriteFlag) begin
               
      nextState <= INIT;

      case currState is
			when INIT =>
				nextState <= IDLE;

         when IDLE =>
--				if (SlaveIrq = '0') then
 					nextState <= GET_CMD;
--				else
--					nextState <= IDLE;					
--				end if;

			when GET_CMD =>
				nextState <= CLEAR_INT;

			when CLEAR_INT =>
				nextState <= REG2_RDY;

			when REG2_RDY =>
				if (STATUS_RD_REG(6) = '1') then		-- Wait till Rabbit Reg 2 NOT Full
					nextState <= REG2_RDY;
				else
					nextState <= ACK_CMD;
				end if;

			when ACK_CMD =>
				nextState <= ACK_WAIT;

			when ACK_WAIT =>
				if (STATUS_RD_REG(6) = '1') then		-- Wait till Rabbit Reg 2 NOT Full
					nextState <= ACK_WAIT;
				else
					nextState <= PARSE_CMD;
				end if;

			when PARSE_CMD =>
            case COMMAND_REG is
            	when CMD_CONECT =>
               	nextState <= CONNECT;

            	when CMD_DISCON =>
               	nextState <= DECONNECT;

					when CMD_NWDEST =>
						nextState <= NEW_DEST;

					when CMD_RDDEST =>
						nextState <= RDDEST;

					when CMD_WRSRCE =>
						nextState <= WRSRCE;

					when CMD_WRDAC =>
						nextState <= WRDAC;

					when CMD_WRASIC =>
						nextState <= WRASRC;

					when CMD_STRTSL =>
						nextState <= STRTSRCLUP;

					when CMD_WRADAC =>
						nextState <= WRADAC;

					when CMD_STRTDL =>
						nextState <= STRTDACLUP;

					when CMD_STPSLP =>
						nextState <= STPSRCLUP;

					when CMD_STPDLP =>
						nextState <= STPDACLUP;

					when CMD_LOADREG =>
						nextState <= LOADREG;

					when others =>
						nextState <= UNKNOWN_CMD;
				end case;
				
			when UNKNOWN_CMD =>
				nextState <= IDLE;

			when CONNECT =>
				nextState <=IDLE;

			when NEW_DEST =>
				nextState <= NEW_DEST1;

			when NEW_DEST1 =>
				if (STATUS_RD_REG(4) = '1') then		-- Wait till Rabbit Reg 0 NOT Full
					nextState <= NEW_DEST1;
				else
					nextState <= RESP_DEST;
				end if;

			when RESP_DEST =>
				nextState <= IDLE;

			when WRSRCE =>
			 	nextState <= WRSRCE1;

			when WRSRCE1 =>
				if (STATUS_RD_REG(1) = '0') then		-- Wait till Rabbit Writes Reg 1
					nextState <= WRSRCE1;
				else
					nextState <= TRANS_LO;
				end if;

			when WRDAC =>
			 	nextState <= WRDAC1;

			when WRDAC1 =>
				if (STATUS_RD_REG(1) = '0') then		-- Wait till Rabbit Writes Reg 1
					nextState <= WRDAC1;
				else
					nextState <= TRANS_LO;
				end if;

			when LOADREG =>
			 	nextState <= LOADREG1;

			when LOADREG1 =>
				if (STATUS_RD_REG(1) = '0') then		-- Wait till Rabbit Writes Reg 1
					nextState <= LOADREG1;
				else
					nextState <= TRANS_LO;
				end if;

			when RDDEST =>
				if (DEST_RAM_BUSY = '1') then
			 		nextState <= RDDEST;
				else
					nextState <= RDDEST1;
				end if;

			when RDDEST1 =>
				if (STATUS_RD_REG(1) = '0') then		-- Wait till Rabbit Writes Reg 1
					nextState <= RDDEST1;
				else
					nextState <= TRANS_LO;
				end if;

			when TRANS_LO =>
				nextState <= TRANS1;

			when TRANS1 =>
				if (STATUS_RD_REG(1) = '0') then		-- Wait till Rabbit Writes Reg 1
					nextState <= TRANS1;
				else
					nextState <= TRANS_HI;
				end if;

			when TRANS_HI =>
				if (WriteFlag = '1') then
					nextState <= DEST_RDY;
				else
					nextState <= RDDATA_1_RDY;
				end if;

			when DEST_RDY =>
				nextState <= WRDATA_1_RDY;

			when WRDATA_1_RDY =>
				if (STATUS_RD_REG(6) = '1') then		-- Wait till Rabbit Reg 2 NOT Full
					nextState <= WRDATA_1_RDY;
				else
					nextState <= WRDATA_1;
				end if;
				
			when WRDATA_1 =>
				if (downCount = 0) then
					nextState <= WRDATA_DONE;
				else
					nextState <= WRDATA_2_RDY;
				end if;

			when WRDATA_2_RDY =>
				if (STATUS_RD_REG(6) = '1') then		-- Wait till Rabbit Reg 2 NOT Full
					nextState <= WRDATA_2_RDY;
				else
					nextState <= WRDATA_2;
				end if;
				
			when WRDATA_2 =>
				if (downCount = 0) then
					nextState <= WRDATA_DONE;
				else
					nextState <= WRDATA_3_RDY;
				end if;

			when WRDATA_3_RDY =>
				if (STATUS_RD_REG(6) = '1') then		-- Wait till Rabbit Reg 2 NOT Full
					nextState <= WRDATA_3_RDY;
				else
					nextState <= WRDATA_3;
				end if;
				
			when WRDATA_3 =>
				if (downCount = 0) then
					nextState <= WRDATA_DONE;
				else
					nextState <= WRDATA_1_RDY;
				end if;

			when WRDATA_DONE =>
				nextState <= IDLE;


			when RDDATA_1_RDY =>
				if (STATUS_RD_REG(1) = '1') then		-- Wait till Rabbit Reg 1 Written
					nextState <= RDDATA_1;
				else
					nextState <= RDDATA_1_RDY;
				end if;
				
			when RDDATA_1 =>
				if (downCount = 0) then
					nextState <= RDDATA_DONE;
				else
					nextState <= RDDATA_2_RDY;
				end if;

			when RDDATA_2_RDY =>
				if (STATUS_RD_REG(1) = '1') then		-- Wait till Rabbit Reg 1 Written
					nextState <= RDDATA_2;
				else
					nextState <= RDDATA_2_RDY;
				end if;
				
			when RDDATA_2 =>
				if (downCount = 0) then
					nextState <= RDDATA_DONE;
				else
					nextState <= RDDATA_3_RDY;
				end if;

			when RDDATA_3_RDY =>
				if (STATUS_RD_REG(1) = '1') then		-- Wait till Rabbit Reg 1 Written
					nextState <= RDDATA_3;
				else
					nextState <= RDDATA_3_RDY;
				end if;
				
			when RDDATA_3 =>
				nextState <= RDDATA_4;

			when RDDATA_4 =>
				if (downCount = 0) then
					nextState <= RDDATA_DONE;
				else
					nextState <= RDDATA_1_RDY;
				end if;

			when RDDATA_DONE =>
				nextState <= IDLE;

         when WRASRC =>
				nextState <=SHIFTOUT;

			when SHIFTOUT =>
				nextState <= IDLE;

			when STRTSRCLUP =>
				nextState <= IDLE;

         when WRADAC =>
				nextState <=SHIFTDAC;

			when SHIFTDAC =>
				nextState <= IDLE;

			when STRTDACLUP =>
				nextState <= IDLE;

			when STPSRCLUP =>
				nextState <= IDLE;

			when STPDACLUP =>
				nextState <= IDLE;

          when others =>
            null;

      end case;
      
   end process;


   --
   --   OUTPUT CONDITIONING LOGIC
   --
   process(CLK, RESET, nextState) begin
      if (RESET = '1') then
			COMMAND_RESP <= x"00";
			DATA_OUT_REG <= x"00";
			STATUS_WR_REG <= x"00";
			transferCount <= x"0000";
         downCountData <= x"0000";
         downCountEnable <= '0';
         downCountLoad   <= '0';
			doOneRead <= '0';
			doOneWrite <= '0';
			RxCount <= x"0000";
			TxCount <= x"0100";
			TxSrcLoop <= '0';
         CONNECTED <= '0';
			STATEVAL <= x"00";
			DEST_RAM_LOCK <= '0';
			RegCount <= x"0100";
			DacCount <= x"000A";
			SrcCount <= x"0040";

      elsif (rising_edge (CLK)) then
         case currState is
				when INIT =>
					STATEVAL <= x"FF";
					doOneRead <= '0';
					doOneWrite <= '0';
					TxSrcLoop <= '0';
					TxDacLoop <= '0';

            when IDLE =>
					STATEVAL <= x"00";
					doOneRead <= '0';
					doOneWrite <= '0';
					DEST_RAM_LOCK <= '0';

	--
	-- GET A COMMAND FROM RABBIT TO FPGA
	--
				when GET_CMD =>
					STATEVAL <= x"01";
					ADDRESS <= "00";
					doOneRead <= '1';

				when CLEAR_INT =>
					STATEVAL <= x"02";
					ADDRESS <= "11"; 				-- Write the Status Register (clear Interrupt)
					doOneRead <= '0';
					doOneWrite <= '1';

				when REG2_RDY =>
					STATEVAL <= x"03";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
					doOneWrite <= '0';

				when ACK_CMD =>
					STATEVAL <= x"04";
					DATA_OUT_REG <= COMMAND_REG;	--	Loop back the command
					ADDRESS <= "10";
					doOneRead <= '0';
					doOneWrite <= '1';

				when ACK_WAIT =>
					STATEVAL <= x"05";
					ADDRESS <= "11";
					doOneRead <= '1';
					doOneWrite <= '0';
														
				when PARSE_CMD =>
					STATEVAL <= x"06";
					doOneRead <= '0';
					doOneWrite <= '0';

				when UNKNOWN_CMD =>
					STATEVAL <= x"07";
					COMMAND_RESP <= x"00";
					ADDRESS <= "00";
					doOneWrite <= '1';

	--
	-- RABBIT ESTABLISHES A CONNECTION WITH FPGA
	--
	         when CONNECT =>
					STATEVAL <= x"08";
               CONNECTED <= '1';
					TxSrcLoop <= '0';
					TxDacLoop <= '0';

	         when DECONNECT =>
					STATEVAL <= x"09";
               CONNECTED <= '0';

	--
	-- RABBIT CHECKS FOR AN UNDATED DESTINATION FILE
	--
				when NEW_DEST =>
					STATEVAL <= x"0a";

				when NEW_DEST1 =>
					STATEVAL <= x"0b";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';

				when RESP_DEST =>
					STATEVAL <= x"0c";
					If (DESTAVAILABLE = '1') then
						COMMAND_RESP <= ACK_HASDAT;  -- NEW DATA AVAILABLE
					else
						COMMAND_RESP <= ACK_NODATA;  -- NO DATA AVAILABLE
					end if;
					ADDRESS <= "00";
					doOneWrite <= '1';
					doOneRead <= '0';

	--
	-- READ ARRAY BLOCK WITH DATA (DESTINATION FILE) - FROM FPGA TO RABBIT
	--
				when RDDEST =>
					STATEVAL <= x"0d";
					WriteFlag <= '1';					-- Used to steer through trans count
					DESTFLGCLR <= '1';				-- Start the counter again
					RxCount <= x"0000";

				when RDDEST1 =>
					STATEVAL <= x"0e";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
					DESTFLGCLR <= '0';
					DEST_RAM_LOCK <= '1';

				when TRANS_LO =>
					STATEVAL <= x"0f";
					doOneWrite <= '0';
					ADDRESS <= "01"; 				-- Read Register 1
					doOneRead <= '1';
					transferCount <= x"00" & UNSIGNED(DATA_IN_REG(7 downto 0));

				when TRANS1 =>
					STATEVAL <= x"10";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';

				when TRANS_HI =>
					STATEVAL <= x"11";
					ADDRESS <= "01"; 				-- Read Register 1
					doOneRead <= '1';
					downCountData <= UNSIGNED(DATA_IN_REG(7 downto 0)) & transferCount(7 downto 0);
	        		downCountEnable <= '0';
         		downCountLoad   <= '1';

				when DEST_RDY =>
					STATEVAL <= x"12";
					COMMAND_RESP <= ACK_HASDAT;	-- Tell the Rabbit Data is ready
					ADDRESS <= "00";
					doOneRead <= '0';
					doOneWrite <= '1';
         		downCountLoad   <= '0';
					RxCount <= x"0000";

				when WRDATA_1_RDY =>
					STATEVAL <= x"13";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneWrite <= '0';
					doOneRead <= '1';
         		downCountEnable <= '0';
					if (stateclk_2 = '1') then				-- Read RAM
						DEST_RAM_READ <= '1';
					elsif (stateclk_3 = '1') then
						DEST_RAM_READ <= '1';
					elsif (stateclk_4 = '1') then
						destination <= DEST_RAM_DATA;		-- One clock cycle later data is available
					else
						DEST_RAM_READ <= '0';
						destination <= destination;
					end if;
					DEST_RAM_ADDR <= RxCount;

				when WRDATA_1 =>
					STATEVAL <= x"14";
					ADDRESS <= "10"; 				-- Write Register 2
					doOneRead <= '0';
					doOneWrite <= '1';
         		downCountEnable <= '1';
         		downCountLoad   <= '0';
					DATA_OUT_REG <= destination(23 downto 16);

				when WRDATA_2_RDY =>
					STATEVAL <= x"15";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneWrite <= '0';
					doOneRead <= '1';
         		downCountEnable <= '0';

				when WRDATA_2 =>
					STATEVAL <= x"16";
					ADDRESS <= "10"; 				-- Write Register 2
					doOneRead <= '0';
					doOneWrite <= '1';
         		downCountEnable <= '1';
 					DATA_OUT_REG <= destination(15 downto 8);

				when WRDATA_3_RDY =>
					STATEVAL <= x"17";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneWrite <= '0';
					doOneRead <= '1';
         		downCountEnable <= '0';

				when WRDATA_3 =>
					STATEVAL <= x"18";
					ADDRESS <= "10"; 				-- Write Register 2
					doOneRead <= '0';
					doOneWrite <= '1';
         		downCountEnable <= '1';
 					DATA_OUT_REG <= destination(7 downto 0);
					if (stateclk_2 = '1') then
						RxCount <= RxCount + "1";
					else
						RxCount <= RxCount;
					end if;

				when WRDATA_DONE =>
					STATEVAL <= x"19";
					doOneRead <= '0';
					doOneWrite <= '0';
--					RX_COUNT <= x"0100";
					RX_COUNT <= RxCount;
         		downCountEnable <= '0';

	--
	-- WRITE ARRAY BLOCK WITH DATA (SOURCE FILE) - FROM RABBIT TO FPGA
	--
				when WRSRCE =>
					STATEVAL <= x"1a";
					WriteFlag <= '0';				-- Tell the Transfer Count to go to Read_Data
					SourceFlag <= "01";
					TxCount <= x"0000";

				when WRSRCE1 =>
					STATEVAL <= x"1b";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
					TxCount <= x"0000";

	--
	-- WRITE ARRAY BLOCK WITH DATA (DAC FILE) - FROM RABBIT TO FPGA
	--
				when WRDAC =>
					STATEVAL <= x"1c";
					WriteFlag <= '0';				-- Tell the Transfer Count to go to Read_Data
					SourceFlag <= "00";
					TxCount <= x"0000";

				when WRDAC1 =>
					STATEVAL <= x"1d";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
					TxCount <= x"0000";

	--
	-- WRITE ARRAY BLOCK WITH DATA (REG FILE) - FROM RABBIT TO FPGA
	--
				when LOADREG =>
					STATEVAL <= x"5c";
					WriteFlag <= '0';				-- Tell the Transfer Count to go to Read_Data
					SourceFlag <= "10";
					TxCount <= x"0000";

				when LOADREG1 =>
					STATEVAL <= x"5d";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
					TxCount <= x"0000";

				when RDDATA_1_RDY =>
					STATEVAL <= x"1e";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneWrite <= '0';
					doOneRead <= '1';
          		downCountEnable <= '0';
         		downCountLoad   <= '0';

				when RDDATA_1 =>
					STATEVAL <= x"1f";
					ADDRESS <= "01";
					doOneRead <= '1';
         		downCountEnable <= '1';
					source <= DATA_IN_REG(7 downto 0) & source(15 downto 0);

				when RDDATA_2_RDY =>
					STATEVAL <= x"20";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
         		downCountEnable <= '0';
         		downCountLoad   <= '0';
					source <= source;

				when RDDATA_2 =>
					STATEVAL <= x"21";
					ADDRESS <= "01";
					doOneRead <= '1';
         		downCountEnable <= '1';
					source <= source(23 downto 16) & DATA_IN_REG(7 downto 0) & source(7 downto 0);

				when RDDATA_3_RDY =>
					STATEVAL <= x"22";
					ADDRESS <= "11"; 				-- Read the Status Register
					doOneRead <= '1';
         		downCountEnable <= '0';
         		downCountLoad   <= '0';
					source <= source;

				when RDDATA_3 =>
					STATEVAL <= x"23";
					ADDRESS <= "01";
					doOneRead <= '1';
         		downCountEnable <= '1';
					source <= source(23 downto 8) & DATA_IN_REG(7 downto 0);

 				when RDDATA_4 =>
					STATEVAL <= x"24";
					doOneRead <= '0';
         		downCountEnable <= '0';
					source <= source;
 					if (stateclk_1 = '1') then
						WRIT_RAM_ADDR <= TxCount;
						WRIT_RAM_DATA <= source;
						SRCE_RAM_WRIT <= SourceFlag(0) and not SourceFlag(1);		  -- "01"
						DAC_RAM_WRIT <= not SourceFlag(0) and not SourceFlag(1);	  -- "00"
						REG_RAM_WRIT <= SourceFlag(1) and not SourceFlag(0);		  -- "10"
					elsif (stateclk_2 = '1') then
						SRCE_RAM_WRIT <= '0';
						DAC_RAM_WRIT <= '0';
						REG_RAM_WRIT <= '0';
						TxCount <= TxCount + "1";
					else
						TxCount <= TxCount;
					end if;

				when RDDATA_DONE =>
					STATEVAL <= x"25";
					doOneRead <= '0';
					case SourceFlag(1 downto 0) is
						when "00" =>
							DacCount <= TxCount;
						when "01" =>
							SrcCount <= TxCount;
						when others =>
							RegCount <= TxCount;
					end case;
         		downCountEnable <= '0';
					source <= source;
					 
	-- SHIFT OUT the Source File to the ASIC
				when WRASRC =>
					STATEVAL <= x"26";
					TXSRC_SHFT_CD <= '1';

				when SHIFTOUT =>
					STATEVAL <= x"27";
					TXSRC_SHFT_CD <= '0';

				when STRTSRCLUP =>
					STATEVAL <= x"28";
					TxSrcLoop <= '1';

	-- SHIFT OUT the DAC File to the ASIC
				when WRADAC =>
					STATEVAL <= x"29";
					TXDAC_SHFT_CD <= '1';

				when SHIFTDAC =>
					STATEVAL <= x"2a";
					TXDAC_SHFT_CD <= '0';

				when STRTDACLUP =>
					STATEVAL <= x"2b";
					TxDacLoop <= '1';

	-- STOP the DAC or Source Looping
 				when STPSRCLUP =>
					STATEVAL <= x"2c";
					TxSrcLoop <= '0';

				when STPDACLUP =>
					STATEVAL <= x"2d";
					TxDacLoop <= '0';

            when others =>
               null;
 
         end case;
 
      end if;

	end process; -- State Machine Output

   --
   --   DOWN COUNTER
   --
   process (CLK, RESET, downCountEnable, STATECLK_HI, downCount) begin
      if (RESET = '1') then
         downCount <= x"0000";

      elsif (rising_edge (CLK)) then
         if (downCountLoad = '1') then
            downCount <= downCountData - 1;
         elsif (downCountEnable = '1' and STATECLK_HI = '1' and downCount /= 0) then
            downCount <= downCount - "1";
         else
            downCount <= downCount;
         end if;
      end if;

   end process;

   --
   --   Double Clock the SlaveAttn signal
   --
   process (CLK, RESET, SLAVEATTN) begin
      if (RESET = '1') then
         SlaveIrq <= '1';

      elsif (rising_edge (CLK)) then
			SlaveIrq0 <= SLAVEATTN;
			SlaveIrq <= SlaveIrq0;
      end if;

   end process;

   --
   --   Generate the RD_CMD and WR_CMD Strobes
   --
   process (CLK, RESET, STATECLK_HI, doOneRead, doOneWrite) begin
      if (RESET = '1') then
         RD_CMD <= '0';
         WR_CMD <= '0';

      elsif (rising_edge (CLK)) then
			stateclk_1 <= STATECLK_HI;
			stateclk_2 <= stateclk_1;
			stateclk_3 <= stateclk_2;
			stateclk_4 <= stateclk_3;
         if (doOneRead = '1' and stateclk_2 = '1') then
            RD_CMD <= '1';
         elsif (doOneWrite = '1' and stateclk_2 = '1') then
            WR_CMD <= '1';
         else
            RD_CMD <= '0';
				WR_CMD <= '0';
         end if;
      end if;

   end process;

TESTPORT <= source(7 downto 0); --downCount(7 downto 0);
TXSRC_LOOP <= TxSrcLoop;
TXDAC_LOOP <= TxDacLoop;
TX_COUNT <= RegCount;
DAC_COUNT <= DacCount;
SRC_COUNT <= SrcCount;

end RTL;
