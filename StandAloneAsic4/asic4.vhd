-------------------------------------------------------------------------------
-- Title         : ASIC4
-- Project       : ADSC ASIC TEST PROGRAM
-------------------------------------------------------------------------------
-- File          : asic4.vhd
-- Author        : D. Stevenson
-- Created       : 9.AUG.2004
-- Last modified : 9.AUG.2004
-------------------------------------------------------------------------------
-- Description :
--
--    Top level module to connect FPGA IO's
--
-------------------------------------------------------------------------------
-- Modification history :
--
-- VERSION     :  1.0    9.AUG.2004    D. Stevenson
-- DESCRIPTION :  First Draft
--
-------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

	entity asic4 is
	   port (
	      Clk_osc			: in std_logic;
			BUTTON1			: in std_logic;
			BUTTON2			: in std_logic;
	      LEDS				: out std_logic_vector(3 downto 0);

			--Destination Port
			RxD2				: in std_logic;
	      IO2A				: out std_logic; --ASIC_Read(slow)
	      RxF2				: out std_logic;
	      IO2B				: out std_logic; --ASIC_Mrstb
	      RxC2				: out std_logic;
			--Misc Signals
	      RxD3				: out std_logic;
	      IO3A				: out std_logic;
	      RxF3				: out std_logic; --ASIC_Prst
	      IO3B				: out std_logic; --ASIC_Pcl
	      RxC3				: out std_logic; --ASIC_Psh
			-- Source Port
	      TxD2				: out std_logic;
	      IO2C				: out std_logic;
			TxF2				: out std_logic;
	      IO2D				: out std_logic;
			TxC2				: out std_logic;
			-- DAC Port
	      TxD3				: out std_logic;
	      IO3C				: out std_logic;
			TxF3				: out std_logic;
	      IO3D				: out std_logic;
			TxC3				: out std_logic;

			--Fast Dest Port Prototype
	      RxD4				: in std_logic;
	      IO4A				: out std_logic; --ASIC_Read(fast)
	      RxF4				: out std_logic;
	      IO4B				: out std_logic; --ASIC_Mrstb
	      RxC4				: out std_logic;
			-- ASIC Emulator port
	      TxD4				: out std_logic;
	      IO4C				: out std_logic;
			TxF4				: out std_logic;
	      IO4D				: out std_logic;
			TXC4				: in std_logic;

			-- Rabbit Slave BUS interface
	      DataBus			: inout std_logic_vector(7 DOWNTO 0);
	      AddressBus		: out std_logic_vector(1 DOWNTO 0);
			WR					: out std_logic;
			RD					: out std_logic;
			CS					: out std_logic;
			SLAVEATTN		: in std_logic;

			--Test Points
			TP37				: out std_logic;
			TP38				: out std_logic;
			TP39				: out std_logic;
			TP40				: out std_logic;
			TP41				: out std_logic;
			TP42				: out std_logic;
			TP43				: out std_logic;
			TP44				: out std_logic
	      );
	end asic4;

	architecture rtl of asic4 is

		signal Clk_2osc		: std_logic;
		signal DestRateReg	: std_logic_vector(25 downto 0);
		signal Reset			: std_logic;
		signal Bus_RD			: std_logic;
		signal Bus_WR			: std_logic;
		signal Bus_CS			: std_logic;
		signal isConnected	: std_logic;
		signal Address			: std_logic_vector(1 downto 0);
		signal DataIn			: std_logic_vector(7 downto 0);
		signal DataOut			: std_logic_vector(7 downto 0);
		signal CommandReg		: std_logic_vector(7 downto 0);
		signal CommandResp	: std_logic_vector(7 downto 0);
		signal DataInReg		: std_logic_vector(7 downto 0);
		signal DataOutReg		: std_logic_vector(7 downto 0);
		signal StatusReg		: std_logic_vector(7 downto 0);
		signal StatusResp		: std_logic_vector(7 downto 0);
		signal ReadCommand	: std_logic;
		signal WritCommand	: std_logic;
		signal Acknowledge	: std_logic;

		signal stateclk		: std_logic;
		signal stateclk_hi	: std_logic;
		signal stateclk_reg	: std_logic_vector(4 downto 0);

		signal TxSrcStart		: std_logic;
		signal TxSrcShftCd	: std_logic;
		signal TxSrcLoop		: std_logic;
		signal TxDacStart		: std_logic;
		signal TxDacShftCd	: std_logic;
		signal TxDacLoop		: std_logic;
		signal TxCount			: std_logic_vector(15 downto 0);
		signal DACCount		: std_logic_vector(15 downto 0);
		signal SRCCount		: std_logic_vector(15 downto 0);
		signal SdataOut		: std_logic;

		signal srcClk_reg		: std_logic_vector(7 downto 0);
		signal sourceClk		: std_logic;
		signal sourceClk_hi	: std_logic;

		signal dacClk_reg		: std_logic_vector(7 downto 0);
		signal DacClk			: std_logic;
		signal DacClk_hi		: std_logic;

		signal DestClk_reg		: std_logic_vector(7 downto 0);
		signal DestClk			: std_logic;
		signal DestClk_hi		: std_logic;

		signal RxCount			: std_logic_vector(15 downto 0);
		signal FastDebug		: std_logic_vector(7 downto 0);

		signal RxDataReg		: std_logic_vector(23 downto 0);
		signal RxAddrReg		: std_logic_vector(15 downto 0);
		signal RxRAMwrite		: std_logic;

		signal FastRAMdata	: std_logic_vector(23 downto 0);
		signal DestRAMdata	: std_logic_vector(23 downto 0);
		signal DestDataOut	: std_logic_vector(23 downto 0);
		signal DestRAMaddr	: std_logic_vector(15 downto 0);
		signal DestRAMread	: std_logic;
		signal DestRAMlock	: std_logic;

		signal TxSrcDatReg	: std_logic_vector(23 downto 0);
		signal TxDacDatReg	: std_logic_vector(23 downto 0);
		signal TxSrcAdrReg	: std_logic_vector(15 downto 0);
		signal TxDacAdrReg	: std_logic_vector(15 downto 0);
		signal TxSrcRAMrd		: std_logic;
		signal TxDacRAMrd		: std_logic;

		signal WritRAMdata	: std_logic_vector(23 downto 0);
		signal WritRAMaddr	: std_logic_vector(15 downto 0);
		signal SrceRAMwrit	: std_logic;
		signal DacRAMwrit		: std_logic;

		signal RegRAMwrit		: std_logic;

		signal RxRowSync		: std_logic;

		signal RxFastRow		: std_logic;

		signal TxSrcBusy		: std_logic;
		signal TxDacBusy		: std_logic;
		signal DacLdbReg		: std_logic_vector(2 downto 0);
		signal DacLdbDel		: std_logic;
		signal DacLdbSig		: std_logic;

		signal SdataIn			: std_logic;
		signal FrameRX			: std_logic;

		signal SourceStart	: std_logic;
		signal DestStart 		: std_logic;
		signal DestStart_1	: std_logic;
		signal DestStartCmd	: std_logic;
		signal DestIntegrate	: std_logic;
		signal DestAvailable	: std_logic;
		signal DestFlagClr	: std_logic;
		signal DestFreeze		: std_logic;
		signal DestFastBit	: std_logic;

		signal StateValue		: std_logic_vector(7 downto 0);
		signal testport		: std_logic_vector(7 downto 0);

		signal AsicDestReg1	: std_logic_vector(15 downto 0);
		signal AsicDestReg2	: std_logic_vector(15 downto 0);
		signal AsicDestReg3	: std_logic_vector(17 downto 0);
		signal AsicDestReg4	: std_logic_vector(17 downto 0);
		signal AsicCountReg	: UNSIGNED(15 downto 0);
		signal AsicSwallow	: UNSIGNED(1 downto 0);

		signal PresetDreg		: std_logic_vector(7 downto 0);
		signal PresetWreg		: std_logic_vector(7 downto 0);
		signal PshDreg			: std_logic_vector(15 downto 0);
		signal PshWreg			: std_logic_vector(7 downto 0);
		signal PclDreg			: std_logic_vector(15 downto 0);
		signal PclWreg			: std_logic_vector(7 downto 0);

		-- Registers
		signal DestFreq		: std_logic_vector(7 downto 0);
		signal DestRate		: std_logic_vector(7 downto 0);
		signal SrcFreq			: std_logic_vector(7 downto 0);
		signal DacFreq			: std_logic_vector(7 downto 0);
		signal DestRowAddr	: std_logic_vector(15 downto 0);
		signal PrstDelayReg	: std_logic_vector(15 downto 0);
		signal PrstWidthReg	: std_logic_vector(7 downto 0);
		signal PshDelayReg	: std_logic_vector(15 downto 0);
		signal PshWidthReg	: std_logic_vector(7 downto 0);
		signal PclDelayReg	: std_logic_vector(15 downto 0);
		signal PclWidthReg	: std_logic_vector(7 downto 0);

		-- ASIC interface signal
		signal ASIC_Mrstb		: std_logic;
		signal ASIC_Read		: std_logic;
		signal ASIC_ReadSlow	: std_logic;
		signal ASIC_ReadFast	: std_logic;
		signal ASIC_Pcl		: std_logic;
		signal ASIC_Prst		: std_logic;
		signal ASIC_Psh		: std_logic;
		--
		-- Rabbit Slave Port - decode registers from Rabbit interface
		--
		component rabbit_slave_port is
	      port (
	         CLK				: in STD_LOGIC;
	         RESET				: in STD_LOGIC;

	         SLAVE_RD			: out STD_LOGIC;
	         SLAVE_WR			: out STD_LOGIC;
	         SLAVE_CS			: out STD_LOGIC;
				SLAVE_ADDR		: in STD_LOGIC_VECTOR(1 downto 0);
				DATA_IN			: in STD_LOGIC_VECTOR(7 downto 0);
	         DATA_OUT			: out STD_LOGIC_VECTOR(7 downto 0);

				SPD0R_RD			: out std_logic_vector(7 downto 0);
				SPD0R_WR			: in std_logic_vector(7 downto 0);
				SPD1R				: out std_logic_vector(7 downto 0);
				SPD2R				: in std_logic_vector(7 downto 0);
				SPSR_RD			: out std_logic_vector(7 downto 0);
				SPSR_WR			: in std_logic_vector(7 downto 0);

				RD_CMD			: in std_logic;
				WR_CMD			: in std_logic;
				CMD_ACK			: out std_logic
				);
		end component;

		--
		-- Component to sequence states
		--
		component SHARC_STATE is
			port (
				CLK				: in STD_LOGIC;
				RESET				: in STD_LOGIC;
				STATECLK			: in STD_LOGIC;
				STATECLK_HI		: in STD_LOGIC;

				COMMAND_REG		: in std_logic_vector(7 downto 0);
				COMMAND_RESP	: out std_logic_vector(7 downto 0);
				DATA_IN_REG		: in std_logic_vector(7 downto 0);
				DATA_OUT_REG	: out std_logic_vector(7 downto 0);
				STATUS_RD_REG	: in std_logic_vector(7 downto 0);
				STATUS_WR_REG	: out std_logic_vector(7 downto 0);

				WRIT_RAM_DATA	: out std_logic_vector(23 downto 0);
				WRIT_RAM_ADDR	: out std_logic_vector(15 downto 0);
				SRCE_RAM_WRIT	: out std_logic;
				DAC_RAM_WRIT	: out std_logic;
				REG_RAM_WRIT	: out std_logic;

				DEST_RAM_BUSY	: in std_logic;
				DEST_RAM_LOCK	: out std_logic;
				DEST_RAM_DATA	: in std_logic_vector(23 downto 0);
				DEST_RAM_ADDR	: out std_logic_vector(15 downto 0);
				DEST_RAM_READ	: out std_logic;

				TXSRC_LOOP		: out std_logic;
				TXSRC_SHFT_CD	: out std_logic;
				TXDAC_LOOP		: out std_logic;
				TXDAC_SHFT_CD	: out std_logic;
				DAC_COUNT		: out std_logic_vector(15 downto 0);
				SRC_COUNT		: out std_logic_vector(15 downto 0);
				TX_COUNT			: out std_logic_vector(15 downto 0);
				RX_COUNT			: out std_logic_vector(15 downto 0);
				CONNECTED		: out std_logic;
				DESTAVAILABLE	: in std_logic;
				DESTFLGCLR		: out std_logic;

				RD_CMD			: out std_logic;
				WR_CMD			: out std_logic;
				ADDRESS			: out std_logic_vector(1 downto 0);
				SLAVEATTN		: in std_logic;
				CMD_ACK			: in std_logic;
				STATEVAL			: out std_logic_vector(7 downto 0);
				TESTPORT			: out std_logic_vector(7 downto 0)
				);
		end component;

		--
		-- Component to implement 24-bit serial port
		--
		component TX_PORT is
			port (
				CLK				: in STD_LOGIC;
				RESET				: in STD_LOGIC;
				SCLK				: in STD_LOGIC;
				SCLK_HI			: in STD_LOGIC;

				SHIFT_CMD		: in std_logic;
				FRAME_COUNT		: in std_logic_vector(15 downto 0);
				DATA_IN			: in std_logic_vector(23 downto 0);
				ADDR_OUT			: out std_logic_vector(15 downto 0);
				RD_OUT			: out std_logic;
				SDATA_TX			: out STD_LOGIC;
				FRAME_TX			: out std_logic;
				TX_CLK			: out std_logic;
				TX_BUSY			: out std_logic
				);
		end component;

		component RX_PORT_1824 is
			port (
				CLK				: in STD_LOGIC;
				RESET				: in STD_LOGIC;
				SCLK				: in STD_LOGIC;

				SHIFT_CMD		: in std_logic;
				FRAME_COUNT		: in std_logic_vector(15 downto 0);
				FRAME_LIMIT		: in std_logic_vector(15 downto 0);
				DATA_OUT			: out std_logic_vector(23 downto 0);
				ADDR_OUT			: out std_logic_vector(15 downto 0);
				WE_OUT			: out std_logic;
				SDATA_RX			: in STD_LOGIC;
				FRAME_RX			: out std_logic;
				ROW_SYNC			: out std_logic;
				RX_CLK			: out std_logic;
				RX_BUSY			: out std_logic
				);
		end component;

		component FAST_1824 is
			port (
				CLK				: in STD_LOGIC;
				RESET				: in STD_LOGIC;
				SCLK				: in STD_LOGIC;
				RX_CLK_1			: in STD_LOGIC;

				SHIFT_CMD		: in std_logic;
				FRAME_COUNT		: in std_logic_vector(15 downto 0);
				DATA_OUT			: out std_logic_vector(23 downto 0);
				ADDR_IN			: in std_logic_vector(15 downto 0);
				RD_IN				: in std_logic;
				SDATA_RX			: in STD_LOGIC;
				FRAME_RX			: out std_logic;
				ROW_SYNC			: out std_logic;
				RX_CLK			: out std_logic;
				RX_BUSY			: out std_logic;
				FAST_PORT		: out std_logic_vector(7 downto 0)
				);
		end component;

		--
		-- Component for general purpose dual-port RAM
		--
		component DUAL_RAM is
			port (
				addra				: in std_logic_vector(10 downto 0);
				addrb				: in std_logic_vector(10 downto 0);
				clka				: in std_logic;
				clkb				: in std_logic;
				dina				: in std_logic_vector(23 downto 0);
				dinb				: in std_logic_vector(23 downto 0);
				douta				: out std_logic_vector(23 downto 0);
				doutb				: out std_logic_vector(23 downto 0);
				ena				: in std_logic;
				enb				: in std_logic;
				wea				: in std_logic;
				web				: in std_logic
				);
		end component;

		component DAC_BRAM is
			port (
				addra				: in std_logic_vector(3 downto 0);
				addrb				: in std_logic_vector(3 downto 0);
				clka				: in std_logic;
				clkb				: in std_logic;
				dina				: in std_logic_vector(23 downto 0);
				doutb				: out std_logic_vector(23 downto 0);
				enb				: in std_logic;
				wea				: in std_logic
				);
		end component;

		--
		-- Component to simulate an ASIC transmitter
		--
		component ASIC_PORT is
			port (
				CLK				: in STD_LOGIC;
				RESET				: in STD_LOGIC;
				TxCMD				: in std_logic;
				TxCount			: in std_logic_vector(15 downto 0);
				TxD				: out STD_LOGIC;
				TxC				: in std_logic
				);
		end component;

		--
		-- Component to double clock
		--

		COMPONENT ClockDoubler
		PORT(
			CLKIN_IN					: IN std_logic;
			RST_IN					: IN std_logic;          
			CLK0_OUT					: OUT std_logic;
			CLK2X_OUT				: OUT std_logic;
			LOCKED_OUT				: OUT std_logic
			);
		END COMPONENT;


begin

	STATECK : process (Clk_osc) begin

		-- Divide the input 50 MHz clock by 32
		-- Stateclk - resulting in a 1.5625 MHz internal clock
			if (rising_edge(Clk_osc)) then
				stateclk_reg <= stateclk_reg + 1;
				if (stateclk_reg = "1----") then  -- (16/32 duty cycle)
					stateclk <='1';
				else
					stateclk <='0';
				end if;
				if (stateclk_reg = "10000") then  -- (1/32 duty cycle)
					stateclk_hi <='1';
				else
					stateclk_hi <='0';
				end if;
			end if;
	end process;


	SRCCK : process (Clk_osc) begin
		-- Source clk - resulting in a divide by up to 256 ~200khz internal clock
			if (rising_edge(Clk_osc)) then
				srcClk_reg <= srcClk_reg - 1;
				if (SourceClk = '0') then
					if (SrcFreq = x"01") then
						SourceClk <= '1';
					else
						if (srcClk_reg = "00000000") then
							srcClk_reg <= SrcFreq(7 downto 0);
							SourceClk_hi <= '1';
							SourceClk <= '1';
						end if;
					end if;
				else
					SourceClk_hi <= '0';
					if (SrcFreq = x"01") then
						SourceClk <= '0';
					else
						if (srcClk_reg = "00000000") then
							srcClk_reg <= SrcFreq(7 downto 0);
							SourceClk <= '0';
						end if;
					end if;
				end if;
			end if;
		end process;

	DACCK : process (Clk_osc) begin
		-- Source clk - resulting in a divide by up to 256 ~200khz internal clock
			if (rising_edge(Clk_osc)) then
				dacClk_reg <= dacClk_reg - 1;
				if (DacClk = '0') then
					if (DacFreq = x"01") then
						DacClk <= '1';
					else
						if (dacClk_reg = "00000000") then
							dacClk_reg <= DacFreq(7 downto 0);
							DacClk_hi <= '1';
							DacClk <= '1';
						end if;
					end if;
				else
					DacClk_hi <= '0';
					if (DacFreq = x"01") then
						DacClk <= '0';
					else
						if (dacClk_reg = "00000000") then
							dacClk_reg <= DacFreq(7 downto 0);
							DacClk <= '0';
						end if;
					end if;
				end if;
			end if;
	end process;

	DSTCK : process (Clk_2osc) begin
		-- Programmable Clock
			if (DestFreq = x"00") then
				DestClk <= Clk_2osc;
			elsif (rising_edge(Clk_2osc)) then
				DestClk_reg <= DestClk_reg - 1;
				if (DestClk = '0') then
					if (DestFreq = x"01") then
						DestClk <= '1';
					else
						if (DestClk_reg = "00000000") then
							DestClk_reg <= DestFreq(7 downto 0);
							DestClk_hi <= '1';
							DestClk <= '1';
						end if;
					end if;
				else
					DestClk_hi <= '0';
					if (DestFreq = x"01") then
						DestClk <= '0';
					else
						if (DestClk_reg = "00000000") then
							DestClk_reg <= DestFreq(7 downto 0);
							DestClk <= '0';
						end if;
					end if;
				end if;
			end if;
	end process;

 	DSTRT : process (Clk_osc, Reset) begin
		if (rising_edge(Clk_osc)) then
			if (Reset = '1') then -- Synchronous Reset, what are benefits?
				DestRateReg <= "00000000000000000000000000";
				DestStart <= '0';
				SourceStart <= '0';
				DestIntegrate <= '0';
			else
				DestRateReg <= DestRateReg - 1;
				if (DestIntegrate = '0') then
					SourceStart <= '0';
					if (DestRateReg = "00000000000000000000000000") then
						DestRateReg <= DestRate(7 downto 0) & "000000000000000000";
						DestStart <= '1';
						DestIntegrate <= '1';
					else
						DestStart <= '0';
					end if;
				else
					DestStart <= '0';
					if (DestRateReg = "00000000000000000000000000") then
						DestRateReg <= DestRate(7 downto 0) & "000000000000000000";
						SourceStart <= '1';
						DestIntegrate <= '0';
					else
						SourceStart <= '0';
					end if;
				end if;
			end if;
		end if;
	end process;

	DBLCK : ClockDoubler
		PORT MAP(
			CLKIN_IN => Clk_osc,
			RST_IN => '0',
			CLK0_OUT => open,
			CLK2X_OUT => Clk_2osc,
			LOCKED_OUT => open
		);


   --
   --   Source Transmitter Port - Gets data from Dual Port RAM
   --
	SRC : TX_PORT 		 		--PORT 2 Transmits the Source file
	   port map (
	      CLK			=> Clk_osc,
	      RESET			=> Reset,
      	SCLK			=> SourceClk,
			SCLK_HI		=> SourceClk_hi,

			SHIFT_CMD	=> TxSrcShftCd,
			FRAME_COUNT	=> SRCCount,
	      DATA_IN		=> TxSrcDatReg,
			ADDR_OUT		=> TxSrcAdrReg,
			RD_OUT		=> TxSrcRAMrd,
			SDATA_TX		=> TxD2,
			FRAME_TX		=> TxF2,
			TX_CLK		=> TxC2,
			TX_BUSY		=> TxSrcBusy
			);


	SRCRAM : dual_ram			-- SOURCE RAM 
	   port map (
			addra			=> WritRAMaddr(10 downto 0),
			addrb			=> TxSrcAdrReg(10 downto 0),
			clka			=> Clk_osc,
			clkb			=> Clk_osc,
			dina			=> WritRAMdata,
			dinb			=> x"000000",
			douta			=> open,
			doutb			=> TxSrcDatReg,
			ena			=> SrceRAMwrit,
			enb			=> TxSrcRAMrd,
			wea			=> SrceRAMwrit,
			web			=> '0'
			);


   --
   --   DAC Transmitter Port - Gets data from Dual Port RAM
   --
	DAC : TX_PORT 				--PORT 3 Transmits the DAC signal 
	   port map (
	      CLK			=> Clk_osc,
	      RESET			=> Reset,
      	SCLK			=> DacClk,
			SCLK_HI		=> DacClk_hi,

			SHIFT_CMD	=> TxDacShftCd,
			FRAME_COUNT	=> DACCount,
	      DATA_IN		=> TxDacDatReg,
			ADDR_OUT		=> TxDacAdrReg,
			RD_OUT		=> TxDacRAMrd,
			SDATA_TX		=> TxD3,
			FRAME_TX		=> TxF3,
			TX_CLK		=> TxC3,
			TX_BUSY		=> TxDacBusy
			);

			IO3C <= TxDacShftCd;
			IO3D <= not DacLdbSig;


	DACRAM : dac_bram			-- DAC RAM 
	   port map (
			addra			=> WritRAMaddr(3 downto 0),
			addrb			=> TxDacAdrReg(3 downto 0),
			clka			=> Clk_osc,
			clkb			=> Clk_osc,
			dina			=> WritRAMdata,
			doutb			=> TxDacDatReg,
			enb			=> TxDacRAMrd,
			wea			=> DacRAMwrit
			);


	DACLDB : process (Clk_osc, Reset, TxDacBusy) begin
		if (Reset = '1') then
			DacLdbSig <= '0';
			DacLdbReg <= "000";
		elsif (rising_edge (Clk_osc) and (DacClk_hi = '1')) then
			if (TxDacBusy = '1') then
				DacLdbReg <= "000";
				DacLdbSig <= '0';
			else 
				if (DacLdbReg = "0--") then  -- States 0-3 OFF
					DacLdbReg <= DacLdbReg + 1;
					DacLdbSig <= '0';
				elsif (DacLdbReg = "111") then -- State 7 OFF and STOP
					DacLdbReg <= DacLdbReg;
					DacLdbSig <= '0';
				else								 		-- Other state PULSE
					DacLdbReg <= DacLdbReg + 1;
					DacLdbSig <= '1';
				end if;
			end if;
		end if;
	end process;


   --
   --   Destination Receiver Port - Slow, State Machine Version
	--			Stores data in Dual Port RAM
   --
	DEST : RX_PORT_1824 		 --PORT 2 Receives Dest file
	   port map (
	      CLK			=> Clk_osc,
	      RESET			=> Reset,
      	SCLK			=> DestClk,

			SHIFT_CMD	=> DestStartCmd,
			FRAME_COUNT	=> RxCount,
			FRAME_LIMIT	=> DestRowAddr,
			DATA_OUT		=> RxDataReg,
			ADDR_OUT		=> RxAddrReg,
			WE_OUT		=> RxRAMwrite,
			SDATA_RX		=> RxD2,
			FRAME_RX		=> RxF2,
			ROW_SYNC		=> RxRowSync,
			RX_CLK		=> RxC2,
			RX_BUSY		=> ASIC_ReadSlow
	      );

			IO2A <= ASIC_ReadSlow;
			IO2B <= not ASIC_Mrstb;

			IO2C <= TxSrcShftCd;
			IO2D <= RxRowSync;

   --
   --   Destination Receiver Port - Fast Version
   --
	DEST1 : FAST_1824 		 --PORT 4 Receives Dest file
	   port map (
	      CLK			=> Clk_2osc,
	      RESET			=> Reset,
      	SCLK			=> DestClk,
			RX_CLK_1		=> TxC4,

			SHIFT_CMD	=> DestStartCmd,
			FRAME_COUNT	=> RxCount,
			DATA_OUT		=> FastRAMdata,
			ADDR_IN		=> DestRAMaddr,
			RD_IN			=> DestRAMread,
			SDATA_RX		=> RxD4,
			FRAME_RX		=> RxF4,
			ROW_SYNC		=> RxFastRow,
			RX_CLK		=> RxC4,
			RX_BUSY		=> ASIC_ReadFast,
			FAST_PORT	=> FastDebug
	      );

			IO4A <= ASIC_ReadFast;
			IO4B <= not ASIC_Mrstb;

			IO4C <= '0';
			IO4D <= RxFastRow;


			RxD3 <= '0';
			IO3A <= DestStartCmd; --'0';
			RxF3 <= ASIC_Prst;
			IO3B <= ASIC_Pcl;
			RxC3 <= ASIC_Psh;

	DSTRAM : dual_ram			-- DESTINATION RAM 
	   port map (
			addra			=> RxAddrReg(10 downto 0),
			addrb			=> DestRAMaddr(10 downto 0),
			clka			=> Clk_osc,
			clkb			=> Clk_osc,
			dina			=> RxDataReg,
			dinb			=> x"000000",
			douta			=> open,
			doutb			=> DestRAMdata,
			ena			=> RxRAMwrite,
			enb			=> DestRAMread,
			wea			=> RxRAMwrite,
			web			=> '0'
			);

	DestMux : process(DestFastBit) begin
		if (DestFastBit = '1') then
			DestDataOut <= FastRAMdata(17 downto 0) & "000000";
			ASIC_Read <= ASIC_ReadFast;
		else
			DestDataOut <= DestRAMdata;
			ASIC_Read <= ASIC_ReadSlow;
		end if;
	end process;


-- BE CAREFUL USING DestClk_hi, it's generated by clk_2osc so might miss clk_osc!	 
   MRSTB : process (Clk_2osc, Reset, DestStart, ASIC_Read) begin
      if (Reset = '1' ) then
         ASIC_Mrstb <= '0';
         DestStartCmd <= '0';
-- Changed this to Clk_2osc to sync with fast1824?
      elsif (rising_edge (Clk_2osc)) then
         if (ASIC_Read = '0' and DestStart = '1' and DestFreeze = '0') then
            DestStart_1 <= '1';
         elsif (ASIC_Mrstb = '1') then -- Catch DestStart and hold till DestClk_hi
				DestStart_1 <= '0';
			else
				DestStart_1 <= DestStart_1;
         end if;

         if (DestStart_1 = '1' and DestClk_hi = '1') then
            ASIC_Mrstb <= '1';
         elsif (DestStartCmd = '1') then -- Hold for one more cycle of DestClk 
				ASIC_Mrstb <= '0';
			else
				ASIC_Mrstb <= ASIC_Mrstb;
         end if;

         if (ASIC_Mrstb = '1' and DestClk_hi = '1') then
            DestStartCmd <= '1';
         elsif (ASIC_Read = '1') then
				DestStartCmd <= '0';
			else
				DestStartCmd <= DestStartCmd;
         end if;
      end if;
   end process;


	PRESET : process (Clk_osc, Reset, ASIC_Read) begin
		if (Reset = '1') then
			ASIC_Prst <= '0';
			PresetDreg <= PrstDelayReg(7 downto 0);
			PresetWreg <= PrstWidthReg(7 downto 0);
		elsif (rising_edge (Clk_2osc) and (DestClk_hi = '1')) then
			if (ASIC_Read = '1') then
				PresetDreg <= PrstDelayReg(7 downto 0);
				PresetWreg <= PrstWidthReg(7 downto 0);
				ASIC_Prst <= '0';
			else
				if (PresetDreg = 0) then
					PresetDreg <= PresetDreg;
					if (PresetWreg = 0) then						
						PresetWreg <= PresetWreg;
						ASIC_Prst <= '0';
					else
						PresetWreg <= PresetWreg-1;
						ASIC_Prst <= '1';
					end if;
				else
					PresetDreg <= PresetDreg - 1;
					ASIC_Prst <= '0';
				end if;
			end if;
		end if;
	end process;


	PSH : process (Clk_osc, Reset, ASIC_Mrstb) begin
		if (Reset = '1') then
			ASIC_Psh <= '0';
			PshDreg <= PshDelayReg;
			PshWreg <= PshWidthReg;
		elsif (rising_edge (Clk_2osc) and (DestClk_hi = '1')) then
			if (ASIC_Mrstb = '1') then
				PshDreg <= PshDelayReg;
				PshWreg <= PshWidthReg;
				ASIC_Psh <= '0';
			else
				if (PshDreg = 0) then
					PshDreg <= PshDreg;
					if (PshWreg = 0) then						
						PshWreg <= PshWreg;
						ASIC_Psh <= '0';
					else
						PshWreg <= PshWreg-1;
						ASIC_Psh <= '1';
					end if;
				else
					PshDreg <= PshDreg - 1;
					ASIC_Psh <= '0';
				end if;
			end if;
		end if;
	end process;


	PCL : process (Clk_osc, Reset, ASIC_Mrstb) begin
		if (Reset = '1') then
			ASIC_Pcl <= '0';
			PclDreg <= PclDelayReg;
			PclWreg <= PclWidthReg;
		elsif (rising_edge (Clk_2osc) and (DestClk_hi = '1')) then
			if (ASIC_Mrstb = '1') then
				PclDreg <= PclDelayReg;
				PclWreg <= PclWidthReg;
				ASIC_Pcl <= '0';
			else
				if (PclDreg = 0) then
					PclDreg <= PclDreg;
					if (PclWreg = 0) then						
						PclWreg <= PclWreg;
						ASIC_Pcl <= '0';
					else
						PclWreg <= PclWreg-1;
						ASIC_Pcl <= '1';
					end if;
				else
					PclDreg <= PclDreg - 1;
					ASIC_Pcl <= '0';
				end if;
			end if;
		end if;
	end process;


   --
   --   Rabbit Slave Port - Handle Read/Write to Slave Port
   --
	RABBIT : rabbit_slave_port
		port map (
			CLK			=> Clk_osc,
			RESET			=> Reset,
			SLAVE_RD		=> Bus_RD,
			SLAVE_WR		=> Bus_WR,
			SLAVE_CS		=> Bus_CS,
			SLAVE_ADDR	=> Address,
			DATA_IN		=> DataIn,
			DATA_OUT		=> DataOut,

			SPD0R_RD		=> CommandReg,
			SPD0R_WR		=> CommandResp,
			SPD1R			=> DataInReg,
			SPD2R			=> DataOutReg,
			SPSR_RD		=> StatusReg,
			SPSR_WR		=> StatusResp,

			RD_CMD		=> ReadCommand,
			WR_CMD		=> WritCommand,
			CMD_ACK		=> Acknowledge
			);


	STATE : SHARC_STATE
		port map(
			CLK				=> Clk_osc,	
			RESET	  			=> Reset,
			STATECLK			=> stateclk,
			STATECLK_HI		=> stateclk_hi,

			COMMAND_REG		=> CommandReg,
			COMMAND_RESP 	=> CommandResp,
			DATA_IN_REG		=> DataInReg,
			DATA_OUT_REG 	=> DataOutReg,
			STATUS_RD_REG	=> StatusReg,
			STATUS_WR_REG	=> StatusResp,

			WRIT_RAM_DATA	=> WritRAMdata,
			WRIT_RAM_ADDR	=> WritRAMaddr,
			SRCE_RAM_WRIT	=> SrceRAMwrit,
			DAC_RAM_WRIT	=> DacRAMwrit,
			REG_RAM_WRIT	=> RegRAMwrit,

			DEST_RAM_BUSY	=> ASIC_Read,
			DEST_RAM_LOCK	=> DestRAMlock,
			DEST_RAM_DATA	=> DestDataOut,
			DEST_RAM_ADDR	=> DestRAMaddr,
			DEST_RAM_READ	=> DestRAMread,

			TXSRC_LOOP		=> TxSrcLoop,
			TXSRC_SHFT_CD	=> TxSrcStart,
			TXDAC_LOOP		=> TxDacLoop,
			TXDAC_SHFT_CD	=> TxDacStart,
			DAC_COUNT		=> DACCount,
			SRC_COUNT		=> SRCCount,
			TX_COUNT			=> TxCount,
			RX_COUNT			=> RxCount,
         CONNECTED		=> isConnected,
			DESTAVAILABLE	=> DestAvailable,
			DESTFLGCLR		=> DestFlagClr,

			RD_CMD			=> ReadCommand,
			WR_CMD			=> WritCommand,
			ADDRESS			=> Address,
			SLAVEATTN		=> SLAVEATTN,
			CMD_ACK			=> Acknowledge,
			STATEVAL			=> StateValue,
			TESTPORT			=> testport
			);


   --
   --   ASIC Emulator - State Machine based - NOT CONNECTED NOW -
   --
	ASIC : asic_port 
	   port map (
	      CLK			=> Clk_osc,
	      RESET			=> Reset,
			TxCMD			=> DestStartCmd,
			TxCount		=> RxCount,
			TxD			=> open,
			TxC			=> TXC4
			);

   --
   --   ASIC Emulator - Swallows two pulses then puts out data for each clock
	--							in groups of 16 bits alternating "AAAA" - "5555"
   --
   ASIC1 : process (TxC4, Reset) begin
      if (Reset = '1') then
         TxD4 <= '0';
			AsicDestReg3 <= "111111111111111111";
			AsicDestReg4 <= "111111111111111111";
			AsicCountReg <= x"0000";
			AsicSwallow <= "00";

      elsif (rising_edge (TxC4)) then
			if (AsicSwallow < 2) then
				AsicSwallow <= AsicSwallow + '1';
			else
				AsicCountReg <= AsicCountReg + '1';
				if (AsicCountReg = 18) then
					AsicCountReg <= x"0000";
					AsicDestReg3 <= AsicDestReg4;
					TxD4 <= AsicDestReg3(17);
					AsicDestReg4 <= AsicDestReg4(16 downto 0) & '0';
					if (AsicDestReg4 = "111111100000000000") then
						AsicDestReg4 <= "111111111111111111";
					end if;					
				else
					AsicDestReg3 <= AsicDestReg3(16 downto 0) & '0';
					TxD4 <= AsicDestReg3(17);
				end if;
			end if;
      end if;

--   ASIC1 : process (TxC4, Reset, ASIC_Read) begin
--      if (Reset = '1' or ASIC_Read = '0') then
--         TxD4 <= '0';
--			AsicDestReg1 <= x"AAAA";
--			AsicDestReg2 <= x"5555";
--			AsicCountReg <= x"0000";
--			AsicSwallow <= "00";
--
--      elsif (rising_edge (TxC4)) then
--			if (AsicSwallow < 2) then
--				AsicSwallow <= AsicSwallow + '1';
--			else
--				AsicCountReg <= AsicCountReg + '1';
--				if (AsicCountReg(4) = '0') then
--					TxD4 <= AsicDestReg1(15);
--					AsicDestReg1 <= AsicDestReg1(14 downto 0) & AsicDestReg1(15);
--				else
--					TxD4 <= AsicDestReg2(15);
--					AsicDestReg2 <= AsicDestReg2(14 downto 0) & AsicDestReg2(15);
--				end if;
--			end if;
--      end if;

   end process;

   --
   --   Set/Clear the Dest file flag
   --
   DSTSTRT : process (Clk_osc, Reset, DestStart, DestFlagClr) begin
      if (Reset = '1' or DestFlagClr = '1') then
         DestAvailable <= '0';

      elsif (rising_edge (Clk_osc)) then
         if (DestStart = '1') then
            DestAvailable <= '1';
         else
				DestAvailable <= DestAvailable;
         end if;
      end if;

   end process;

	--
	--		Implements Registers holding system configuration info
   --   Update the Registers
	--

   REGFILE : process (Clk_osc, Reset, RegRAMwrit) begin
      if (Reset = '1') then
         DestRate <= x"5F"; -- ~1 Hz
         DestFreq <= x"08"; -- 6.25MHz --x"02"; -- ~25 mhz
			SrcFreq <= x"64";	-- ~200 khz
			DacFreq <= x"19";	-- ~1 Mhz
			DestRowAddr <= x"0000"; --0 actually a limit (do them all)
			PrstDelayReg <= x"0008";
			PrstWidthReg <= x"08";
			PshDelayReg <= x"1880";
			PshWidthReg <= x"08";
			PclDelayReg <= x"1880";
			PclWidthReg <= x"08";

      elsif (rising_edge (Clk_osc)) then
         if (RegRAMwrit = '1') then
		-- REGISTERS ARE 24 bit, some are shared
				case WritRAMaddr(7 downto 0) is
					when x"00" =>
						DestFreq <= WritRAMdata(7 downto 0);
--						SrcRate <= WritRAMdata(15 downto 8); -- NOT SUPPORTED
						SrcFreq <= WritRAMdata(23 downto 16);
					when x"01" =>
--						DacRate <= WritRAMdata(7 downto 0); -- NOT SUPPORTED
						DacFreq <= WritRAMdata(15 downto 8);
						DestRate <= WritRAMdata(23 downto 16);
					when x"02" =>
						DestRowAddr(7 downto 0) <= WritRAMdata(7 downto 0);
						DestRowAddr(15 downto 8) <= WritRAMdata(15 downto 8);
						DestFreeze <= WritRAMdata(23);
						DestFastBit <= WritRAMdata(22);
					when x"03" =>
						PrstDelayReg(7 downto 0) <= WritRAMdata(7 downto 0);
						PrstDelayReg(15 downto 8) <= WritRAMdata(15 downto 8);
						PrstWidthReg <= WritRAMdata(23 downto 16);
					when x"04" =>
						PshDelayReg(7 downto 0) <= WritRAMdata(7 downto 0);
						PshDelayReg(15 downto 8) <= WritRAMdata(15 downto 8);
						PshWidthReg <= WritRAMdata(23 downto 16);
					when x"05" =>
						PclDelayReg(7 downto 0) <= WritRAMdata(7 downto 0);
						PclDelayReg(15 downto 8) <= WritRAMdata(15 downto 8);
						PclWidthReg <= WritRAMdata(23 downto 16);

					when others =>
						null;
				end case;
         end if;
      end if;

   end process;


   SRCSTRT : process (Clk_osc, Reset, SourceStart, TxSrcBusy, TxSrcLoop) begin
      if (Reset = '1' ) then
         TxSrcShftCd <= '0';

      elsif (rising_edge (Clk_osc)) then
         if (TxSrcBusy = '0' and SourceStart = '1' and TxSrcLoop = '1') then
            TxSrcShftCd <= '1';
			elsif (TxSrcStart = '1') then
				TxSrcShftCd <= '1';
         elsif (TxSrcBusy = '1') then
				TxSrcShftCd <= '0';
			else
				TxSrcShftCd <= '0';
         end if;
      end if;

   end process;

   DACSTRT : process (Clk_osc, Reset, SourceStart, TxDacBusy, TxDacLoop) begin
      if (Reset = '1' ) then
         TxDacShftCd <= '0';

      elsif (rising_edge (Clk_osc)) then
         if (TxDacBusy = '0' and SourceStart = '1' and TxDacLoop = '1') then
            TxDacShftCd <= '1';
			elsif (TxDacStart = '1') then
				TxDacShftCd <= '1';
         elsif (TxDacBusy = '1') then
				TxDacShftCd <= '0';
			else
				TxDacShftCd <= '0';
         end if;
      end if;

   end process;

	--
	-- Implement Rabbit Tristate bus, only enables when Rab_CS*
   -- is Asserted, otherwise tristates.
	--

   RABBUSO : process (Bus_WR, Bus_CS, DataOut) begin
      if (Bus_CS = '1' and Bus_WR = '1') then
         DataBus <= DataOut;
      else
         DataBus <= (others => 'Z');
      end if;
   end process;

   RABBUSI : process (Bus_RD, Bus_CS, DataBus) begin
      if (Bus_CS = '1' and Bus_RD = '1') then
         DataIn <= DataBus;
      else
         DataIn <= (others => 'Z');
      end if;
   end process;

	WR <= not Bus_WR;
	RD <= not Bus_RD;
	CS <= not Bus_CS;
	Reset <= not BUTTON1;

	AddressBus <= Address;

	TxF4 <= DestClk;

-- This Construct for syntax reference only
--	Signal <= '1' when (Register(23 downto 16) = x"ff") else '0';
--

	LEDS <= not StateValue(3 downto 0);

	TP37 <= PresetDreg(0); --FastDebug(0); --StateValue(0); --
	TP38 <= PresetDreg(1); --FastDebug(1); --StateValue(1); --
	TP39 <= PresetDreg(2); --FastDebug(2); --StateValue(2); --
	TP40 <= PresetDreg(3); --FastDebug(3); --StateValue(3); --
	TP41 <= PresetWreg(0); --FastDebug(4); --StateValue(4); --
	TP42 <= PresetWreg(1); --FastDebug(5); --StateValue(5); --
	TP43 <= PresetWreg(2); --FastDebug(6); --StateValue(6); --
	TP44 <= PresetWreg(3); --FastDebug(7); --StateValue(7); --

end rtl;
