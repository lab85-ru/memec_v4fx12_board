-------------------------------------------------------------------------------
-- $Revision: 1.2.2.7 $
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- Title      : FIFO for FIFO loopback design
-- Project    : Tri-Mode Ethernet MAC
-------------------------------------------------------------------------------
-- File       : fifo.vhd
-- Author     : Xilinx
-------------------------------------------------------------------------------
-- Description: This is the fifo for the client loopback design example
--              of the Tri-Mode Ethernet MAC core
--
--              The FIFO is created from Block RAM and is of size 2048
--              words of 9-bits per word.
--
--              Frame data received from the Address Swapping Module is
--              written into the FIFO on the rx_clk: both registered
--              versions of rx_data[7:0] and rx_data_valid are stored.
--
--              The rx_good_frame and rx_bad_frame signals are used to
--              qualify the frame.  A frame for which rx_bad_frame was
--              asserted will cause the FIFO write address pointer to be
--              reset to the base address of that frame.  In this way
--              the bad frame will be overwritten with the next received
--              frame and is therefore dropped from the FIFO.
--
--              When there is at least one complete frame in the FIFO,
--              the MAC transmitter client interface will be driven to
--              request frame transmission by placing the first byte of
--              the frame onto tx_data[7:0] and by asserting
--              tx_data_valid.  The MAC will later respond by asserting
--              tx_ack.  At this point the remaining frame data is read
--              out of the FIFO in a continuous burst. Data is read out
--              of the FIFO on the tx_clk.

library unisim;

use unisim.vcomponents.all;

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

use ieee.numeric_std.all;

entity FIFO is
  port (reset         : in  std_logic;  -- asynchronous reset signal for BRAM's
        tx_reset      : in  std_logic;  -- synchronous reset (transmitter clock)
        rx_reset      : in  std_logic;  -- synchronous reset (receiver clock)

        tx_data       : out std_logic_vector(7 downto 0);
        tx_data_valid : out std_logic;
        tx_underrun   : out std_logic;
        tx_ack        : in  std_logic;
        tx_clk        : in  std_logic;
        rx_data       : in  std_logic_vector(7 downto 0);
        rx_data_valid : in  std_logic;
        rx_good_frame : in  std_logic;
        rx_bad_frame  : in  std_logic;
        rx_clk        : in  std_logic;
        overflow      : out std_logic;
        -- TX Half Duplex Signals
        tx_collision  : in  std_logic;
        tx_retransmit : in  std_logic);
end FIFO;

architecture RTL of FIFO is

  -- Internal signals.
  signal rx_data_reg            : std_logic_vector(7 downto 0);
  signal rx_data_valid_reg      : std_logic;
  signal rx_data_valid_reg_reg  : std_logic;
  signal rx_good_frame_reg      : std_logic;
  signal rx_bad_frame_reg       : std_logic;
  signal rx_addr_enable         : std_logic;

  signal tx_data_int            : std_logic_vector(7 downto 0);
  signal tx_data_valid_int      : std_logic;
  signal tx_data_reg            : std_logic_vector(7 downto 0);
  signal tx_data_valid_reg      : std_logic;
  signal tx_addr_enable         : std_logic;
  signal tx_addr_enable_reg     : std_logic;
  signal frame_in_progress      : std_logic;
  signal queue                  : std_logic;
  signal queue_pipe             : std_logic_vector(0 to 2);
  signal ret_queue              : std_logic;
  signal ret_queue_reg          : std_logic;
  signal queue_for_retransmit   : std_logic;
  
  signal frame_in_fifo            : std_logic;
  signal frame_in_fifo_held       : std_logic;
  signal overflow_int             : std_logic;
  signal overflow_int_held        : std_logic;
  signal frame_received_toggle    : std_logic;
  signal frame_transmitted        : std_logic;
  signal tx_frame_received        : std_logic;
  signal tx_frame_received_toggle : std_logic_vector(2 downto 0);
  signal frame_count              : std_logic_vector(7 downto 0);

  type data_pipe is array (0 to 1) of std_logic_vector(7 downto 0);
  signal tx_data_pipe           : data_pipe;
  signal tx_data_valid_pipe     : std_logic_vector(0 to 1);

  -- Address signals.
  signal rx_addr                : std_logic_vector(10 downto 0);
  signal rx_addr_int            : std_logic_vector(10 downto 0);
  signal tx_addr                : std_logic_vector(10 downto 0);
  signal tx_addr_int            : std_logic_vector(10 downto 0);
  signal rx_addr_reg            : std_logic_vector(10 downto 0);
  signal tx_addr_reg            : std_logic_vector(10 downto 0);
  signal start_addr             : std_logic_vector(10 downto 0);

  signal tx_addr_gray           : std_logic_vector(10 downto 0);
  signal rx_tx_addr_gray        : std_logic_vector(10 downto 0);
  signal rx_tx_addr_bin         : std_logic_vector(10 downto 0);
  signal full_pulse             : std_logic;

  signal rx_dv_dv               : std_logic_vector(0 downto 0);
  signal tx_dv_dv               : std_logic_vector(0 downto 0);
  signal tx_mem_enable          : std_logic;
  signal rx_mem_enable          : std_logic;

  signal tx_start_addr          : std_logic_vector(10 downto 0);
  signal not_frame_in_progress  : std_logic;
  signal col_no_retransmit      : std_logic;
  signal rx_start_addr          : std_logic_vector(10 downto 0);
  signal rx_start_addr_gray     : std_logic_vector(10 downto 0);
  signal rx_start_addr_bin      : std_logic_vector(10 downto 0);
  signal stop_retransmit        : std_logic;
  signal tx_retransmit_reg      : std_logic;
  signal tx_retransmit_reg_reg  : std_logic;
  signal tx_collision_reg       : std_logic;
  signal rx_start_addr_bin_reg  : std_logic_vector(10 downto 0);
  signal tx_start_addr_reg      : std_logic_vector(10 downto 0);
  signal same_cycle             : std_logic;
      
  signal GND     : std_logic;
  signal VCC     : std_logic;
  signal GND_BUS : std_logic_vector(7 downto 0);

  -- ASYNC_REG attributes added to simulate actual behaviour under
  -- asynchronous operating conditions.
  attribute ASYNC_REG               : string;
  attribute ASYNC_REG of rx_tx_addr_gray : signal is "TRUE";
  attribute ASYNC_REG of tx_frame_received_toggle : signal is "TRUE";
  attribute ASYNC_REG of rx_start_addr_gray : signal is "TRUE";

  -- Small delay for simulation purposes.
  constant dly : time := 1 ps;

begin

  GND     <= '0';
  VCC     <= '1';
  GND_BUS <= (others => '0');

  -----------------------------------------------------------------------------
  -- Register the input signals from the receiver side of the MAC.
  -----------------------------------------------------------------------------
  regips : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        rx_data_reg           <= (others => '0') after dly;
        rx_data_valid_reg     <= '0' after dly;
        rx_good_frame_reg     <= '0' after dly;
        rx_bad_frame_reg      <= '0' after dly;
        rx_data_valid_reg_reg <= '0' after dly;
      else
        rx_data_reg           <= rx_data after dly;
        rx_data_valid_reg     <= rx_data_valid after dly;
        rx_good_frame_reg     <= rx_good_frame after dly;
        rx_bad_frame_reg      <= rx_bad_frame after dly;
        rx_data_valid_reg_reg <= rx_data_valid_reg after dly;
      end if;
    end if;
  end process regips;
  
  -----------------------------------------------------------------------------
  -- Now write the registered data and data_valid signals into the memory
  -- on the rx clock. Starting and stopping the address will hopefully 
  -- control the flow of data into the memory.
  ----------------------------------------------------------------------------- 
  ramgen : RAMB16_S9_S9
    port map (
      WEA   => tx_mem_enable,
      ENA   => VCC,
      SSRA  => reset,
      CLKA  => rx_clk,
      ADDRA => rx_addr,
      DIA   => rx_data_reg,
      DIPA  => rx_dv_dv,
      WEB   => GND,
      ENB   => rx_mem_enable,
      SSRB  => reset,
      CLKB  => tx_clk,
      ADDRB => tx_addr,
      DIB   => GND_BUS(7 downto 0),
      DIPB  => GND_BUS(0 downto 0),
      DOB   => tx_data_int,
      DOPB  => tx_dv_dv);

  ----------------------------------------------------------------------
  -- The RAMB16_S9_S9 primitive defines the parity inputs and outputs 
  -- as signals of type std_logic_vector(0 downto 0). These are 
  -- connected to single bit std_logic signals in the FIFO. The 
  -- following lines convert between the different types.
  ----------------------------------------------------------------------
  tx_data_valid_int <= tx_dv_dv(0);
  rx_dv_dv(0) <= rx_data_valid_reg;
  
  ----------------------------------------------------------------------
  -- The write enable for the memory is asserted when the data_valid_reg 
  -- or data_valid_reg_reg are high. This will enable the data to be 
  -- stored along with 1 extra 'empty' byte to 
  -- delineate between the frames.
  ---------------------------------------------------------------------- 
  rx_mem_enable <= frame_in_fifo or frame_in_fifo_held;

  ----------------------------------------------------------------------
  -- The read enable is asserted when the FIFO contains 
  -- at least one frame of data.
  ---------------------------------------------------------------------- 
  tx_mem_enable  <= rx_data_valid_reg or rx_data_valid_reg_reg;
      
  -----------------------------------------------------------------------------
  -- Register the output of the block ram to improve timing.
  -----------------------------------------------------------------------------
  regops : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_data_pipe       <= (others => (others => '0')) after dly;
      else
        if (tx_ack = '1' or tx_addr_enable_reg = '1') then
          tx_data_pipe(0)       <= tx_data_int after dly;
        end if;
        tx_data_pipe(1)       <= tx_data_pipe(0) after dly;
      end if;
    end if;
  end process regops;

  regops2 : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' or tx_data_valid_int = '0' then
        tx_data_valid_pipe <= (others => '0') after dly;
      else
        tx_data_valid_pipe(0) <= tx_data_valid_int after dly;
        tx_data_valid_pipe(1) <= tx_data_valid_pipe(0) after dly;
      end if;
    end if;
  end process regops2;

  tx_data       <= tx_data_pipe(0);
  tx_data_valid <= tx_data_valid_pipe(0) and frame_in_fifo_held and not(col_no_retransmit); 

  -----------------------------------------------------------------------------
  -- We need to drop bad frames. Therefore we have to keep a note of the address
  -- in the fifo that the first byte of data has been written to. This means 
  -- that in the event of a bad frame occuring we can go back to its' first 
  -- byte and write over it with the next frame. By looking at the 
  -- rx_data_valid signal we can see when the gap between the frames is and 
  -- go back to this address when a bad frame indicator is sent.
  ----------------------------------------------------------------------------- 
  storestart : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        start_addr        <= (others => '0') after dly;
      elsif rx_good_frame_reg = '1' and overflow_int_held = '0' then
        -- End address of the last good frame.
        start_addr        <= rx_addr after dly;
      end if;
    end if;
  end process storestart;

  -----------------------------------------------------------------------------
  -- Now do the rx_addr generation. We want to count up basically when 
  -- rx_data_valid is high. We also want one cycle where data valid is 
  -- low to seperate the frames. So we'll count up when data_valid or 
  -- data_valid_reg is high.
  -----------------------------------------------------------------------------
  rxaddrgen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        rx_addr_int <= (others => '0') after dly;
      elsif overflow_int_held = '1' or rx_bad_frame_reg = '1' then
        rx_addr_int <= start_addr after dly;
      elsif rx_addr_enable = '1' then
        rx_addr_int <= rx_addr + 1 after dly;
      end if;
    end if;
  end process rxaddrgen;

  ----------------------------------------------------------------------
  -- The receiver address counter is enabled when the data_valid or 
  -- the registered data_valid is high. This will enable the frame data 
  -- and 1 extra empty byte to be stored.
  ---------------------------------------------------------------------- 
  rx_addr_enable <= rx_data_valid or rx_data_valid_reg;
  rx_addr        <= rx_addr_int;

  -----------------------------------------------------------------------------
  -- A signal that indicates that there has been a frame received
  -----------------------------------------------------------------------------
  frgen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        frame_received_toggle <= '0' after dly;
      elsif rx_good_frame_reg = '1' and overflow_int_held = '0' then
        frame_received_toggle <= not(frame_received_toggle) after dly;
      end if;
    end if;
  end process frgen;

  -----------------------------------------------------------------------------
  -- Now on to the tx side.
  -- tx_addr will count up when there is a data to be transmitted
  -----------------------------------------------------------------------------
  txaddrgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_addr_int <= "00000000001" after dly;
      elsif tx_collision_reg = '1' and tx_retransmit_reg = '1' then
        tx_addr_int <= tx_start_addr + not_frame_in_progress after dly;
      elsif tx_addr_enable = '1' then
        tx_addr_int <= tx_addr + 1 after dly;
      end if;
    end if;
  end process txaddrgen;

  ----------------------------------------------------------------------
  -- When the acknowledge is received from the MAC the address is
  -- incremented. This ensures that the data is output correctly
  ---------------------------------------------------------------------- 
  tx_addr <= tx_addr_int + tx_ack;
  
  ----------------------------------------------------------------------
  -- The transmitter address counter is enabled when there is a frame 
  -- in the FIFO, the data_valid output from the block memory is high, 
  -- there is an acknowledge or an acknowledge has been received for the 
  -- current frame or when the it is necessary to 'queue' the data up. 
  -- This may be necessary to get the first byte of the frame at the 
  -- output of the circuit, ready for an acknowledge signal from the MAC.
  ----------------------------------------------------------------------  
  tx_addr_enable <= (((tx_ack or frame_in_progress) and 
                  ((tx_data_valid_int and (frame_in_fifo or tx_data_valid_pipe(0))) and 
                      frame_in_fifo_held))) or queue or queue_for_retransmit;	    

  -----------------------------------------------------------------------------
  -- Register the enable for use on the output register.
  -----------------------------------------------------------------------------
  regengen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_addr_enable_reg <= '0' after dly;
      else
        tx_addr_enable_reg <= tx_addr_enable after dly;
      end if;
    end if;
  end process regengen;

  -----------------------------------------------------------------------------
  -- A signal that indicates that there has been a frame transmitted
  -----------------------------------------------------------------------------
  ftgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        frame_transmitted <= '0' after dly;
      else
        frame_transmitted <= tx_ack after dly;
      end if;
    end if;
  end process ftgen;

  ----------------------------------------------------------------------
  -- In order to gauge whether there is a frame in the fifo we have to 
  -- generate a counter that holds the number of frames that are  
  -- present.  If a frame is received then we increment this, if one  
  -- is transmitted then we decrement it. The tx_frame_received_toggle 
  -- signal is the frame_received_toggle signal re-clocked onto 
  -- tx_clk. The tx_frame_received signal is asserted for 1 cycle when 
  -- an edge is detected on tx_frame_received_toggle.
  ----------------------------------------------------------------------
  frtxgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_frame_received_toggle <= (others => '0') after dly;
        tx_frame_received <= '0' after dly;
      else
        tx_frame_received_toggle(0) <= frame_received_toggle after dly;
        tx_frame_received_toggle(1) <= tx_frame_received_toggle(0) after dly;
        tx_frame_received_toggle(2) <= tx_frame_received_toggle(1) after dly;
        tx_frame_received <= tx_frame_received_toggle(2) xor tx_frame_received_toggle(1) after dly;
      end if;
    end if;
  end process frtxgen;

  fcgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        frame_count <= (others => '0') after dly;
      else
        if frame_transmitted = '1' and tx_frame_received = '0' then
		  frame_count <= frame_count - 1 after dly;
        elsif (frame_transmitted = '0' and tx_frame_received = '1' and tx_retransmit_reg = '0') or
                (tx_retransmit_reg = '1' and tx_frame_received = '0') then
          frame_count <= frame_count + 1 after dly;
        elsif (tx_retransmit_reg = '1' and tx_frame_received = '1') then
          frame_count <= frame_count + 2 after dly;
        end if;
      end if;
    end if;
  end process fcgen;
  frame_in_fifo <= '0' when frame_count = "00000000" else '1';		

  ----------------------------------------------------------------------
  -- We want to count up through the frame data after we have received  
  -- an ack back from the MAC. When data_valid goes low then we stop.
  -- If frame_in_fifo_held is low then the signal is de-asserted to 
  -- prevent an underrun.
  ----------------------------------------------------------------------
  ackrecgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' or (tx_data_valid_pipe(0) = '0' or frame_in_fifo_held = '0') then
        frame_in_progress <= '0' after dly;
      elsif tx_ack = '1' then
        frame_in_progress <= '1' after dly;
      end if;
    end if;
  end process ackrecgen;
  
  overflow <= overflow_int_held;

  ----------------------------------------------------------------------
  -- tx_underrun is driven if we want to corrupt a frame. This is 
  -- tied low as we do not want to do this in the FIFO.
  ----------------------------------------------------------------------
  tx_underrun <= '0';

  not_frame_in_progress <= not(frame_in_progress);

  -----------------------------------------------------------------------------
  -- Hold the frame_in_fifo signal until the frame has actually been 
  -- transmitted. This will be used to gate the data_valid output.
  -----------------------------------------------------------------------------
  fifheldgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        frame_in_fifo_held <= '0' after dly;
      elsif (frame_in_progress = '1' and tx_data_valid_pipe(0) = '0') or frame_in_fifo = '1' then
        frame_in_fifo_held <= frame_in_fifo;
      end if;
    end if;
  end process fifheldgen;

  ----------------------------------------------------------------------
  -- At the start of each frame we need to clock the first byte of  
  -- data from the memory as we have to change this as soon as ack is 
  -- received. 
  ----------------------------------------------------------------------
  queuegen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        queue <= '0' after dly;
      else
        queue <= (frame_in_fifo and not(frame_in_fifo_held) and not(queue_for_retransmit)) after dly;
      end if;
    end if;
  end process queuegen;

  -----------------------------------------------------------------------------
  -- If a retransmit comes in we may also have to queue up the data.
  -----------------------------------------------------------------------------
  queuegen2 : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        ret_queue     <= '0' after dly;
        ret_queue_reg <= '0' after dly;
      else
        ret_queue     <= (tx_retransmit_reg and not_frame_in_progress)
                           or (tx_retransmit_reg_reg and (not_frame_in_progress
                             or (not(tx_data_valid_pipe(0)) or not(frame_in_fifo_held) 
                               or not(tx_addr_enable)))
                               and not(ret_queue)) after dly;
        ret_queue_reg <= ret_queue after dly;
      end if;
    end if;
  end process queuegen2;

  queue_for_retransmit <= ret_queue or (ret_queue_reg and not(tx_data_valid_int)); 

  ----------------------------------------------------------------------
  -- We have to calculate the occupancy of the fifo as we need to drop  
  -- frames when it is about to overflow. This will be calculated on  
  -- the rx clock and so we need to get the tx_addr into the rx clock  
  -- domain. To do this we first convert the tx_addr to gray codes as 
  -- this helps to counter problems with the 2 addresses being on 
  -- different clock domains. This gray code representation of the  
  -- tx_addr is then clocked onto the rx_clk and converted back to 
  -- binary.  The binary version can then be compared to to the 
  -- rx_addr on the rx_clk.
  ----------------------------------------------------------------------

  -- Convert tx address to gray codes.
  txaddrg1gen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_addr_gray <= "00000000001" after dly;
      else --if tx_addr_enable = '1' then
        tx_addr_gray(10) <= tx_addr_reg(10) after dly;
        tx_addr_gray(9)  <= tx_addr_reg(10) xor tx_addr_reg(9) after dly;
        tx_addr_gray(8)  <= tx_addr_reg(9)  xor tx_addr_reg(8) after dly;
        tx_addr_gray(7)  <= tx_addr_reg(8)  xor tx_addr_reg(7) after dly;
        tx_addr_gray(6)  <= tx_addr_reg(7)  xor tx_addr_reg(6) after dly;
        tx_addr_gray(5)  <= tx_addr_reg(6)  xor tx_addr_reg(5) after dly;
        tx_addr_gray(4)  <= tx_addr_reg(5)  xor tx_addr_reg(4) after dly;
        tx_addr_gray(3)  <= tx_addr_reg(4)  xor tx_addr_reg(3) after dly;
        tx_addr_gray(2)  <= tx_addr_reg(3)  xor tx_addr_reg(2) after dly;
        tx_addr_gray(1)  <= tx_addr_reg(2)  xor tx_addr_reg(1) after dly;
        tx_addr_gray(0)  <= tx_addr_reg(1)  xor tx_addr_reg(0) after dly;
      end if;
    end if;
  end process txaddrg1gen;

  -- Clock this onto the rx_clk.
  txaddrg2gen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        rx_tx_addr_gray <= (others => '0') after dly;
      else
        rx_tx_addr_gray <= tx_addr_gray after dly;
      end if;
    end if;
  end process txaddrg2gen;

  -- Convert this back to binary.
  txaddrg3gen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        rx_tx_addr_bin <= (others => '0') after dly;
      else
       rx_tx_addr_bin(10) <= rx_tx_addr_gray(10) after dly;
        rx_tx_addr_bin(9)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) after dly;
        rx_tx_addr_bin(8)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) after dly;
        rx_tx_addr_bin(7)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) after dly;
        rx_tx_addr_bin(6)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) after dly;
        rx_tx_addr_bin(5)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) xor rx_tx_addr_gray(5) after dly;
        rx_tx_addr_bin(4)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) xor rx_tx_addr_gray(5)
                          xor rx_tx_addr_gray(4) after dly;       
        rx_tx_addr_bin(3)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) xor rx_tx_addr_gray(5)
                          xor rx_tx_addr_gray(4) xor rx_tx_addr_gray(3) after dly;
        rx_tx_addr_bin(2)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) xor rx_tx_addr_gray(5)
                          xor rx_tx_addr_gray(4) xor rx_tx_addr_gray(3) 
                          xor rx_tx_addr_gray(2) after dly;
        rx_tx_addr_bin(1)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) xor rx_tx_addr_gray(5)
                          xor rx_tx_addr_gray(4) xor rx_tx_addr_gray(3) 
                          xor rx_tx_addr_gray(2) xor rx_tx_addr_gray(1) after dly;
        rx_tx_addr_bin(0)  <= rx_tx_addr_gray(10) xor rx_tx_addr_gray(9) 
                          xor rx_tx_addr_gray(8) xor rx_tx_addr_gray(7) 
                          xor rx_tx_addr_gray(6) xor rx_tx_addr_gray(5)
                          xor rx_tx_addr_gray(4) xor rx_tx_addr_gray(3) 
                          xor rx_tx_addr_gray(2) xor rx_tx_addr_gray(1) 
                          xor rx_tx_addr_gray(0) after dly;
      end if;
    end if;
  end process txaddrg3gen;

  -- Set the full flag to go up when the rx address is 16 bytes 
  -- away from the tx address.
  full_pulse <= '1' when (rx_tx_addr_bin - rx_addr_reg < 16) 
                            and (rx_tx_addr_bin - rx_addr_reg > 1) else '0';
  
  -----------------------------------------------------------------------------
  -- Set overflow to 1 when the almost full pulse goes high. Wait until 
  -- the rx input is quiet before setting it low again.
  -----------------------------------------------------------------------------
  overflowgen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        overflow_int <= '0' after dly;
      elsif full_pulse = '1' then
        overflow_int <= '1' after dly;
      elsif rx_data_valid_reg = '0' then
        overflow_int <= '0' after dly; 
      end if;
    end if;
  end process overflowgen;

  -----------------------------------------------------------------------------
  -- Hold this signal until the good/bad indicator that signals the 
  -- end of the frame arrives.
  -----------------------------------------------------------------------------
  overflowhgen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        overflow_int_held <= '0' after dly;
      elsif full_pulse = '1' then
        overflow_int_held <= '1' after dly;
      elsif rx_good_frame_reg = '1' or rx_bad_frame_reg = '1' then
        overflow_int_held <= '0' after dly; 
      end if;
    end if;
  end process overflowhgen;
  
  -----------------------------------------------------------------------------
  -- Register the rx and tx addresses on their respective clocks. These 
  -- are then input to the overflow processes above. This is to help with 
  -- timing in the slower (Virtex, Spartan2E) parts. Not really neccessary 
  -- in the virtex2 or virtex2p implementations.
  -----------------------------------------------------------------------------  
  rxaddreggen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        rx_addr_reg <= (others => '0') after dly;
      else
        rx_addr_reg <= rx_addr after dly;
      end if;
    end if;
  end process rxaddreggen;

  txaddreggen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_addr_reg <= "00000000001" after dly;
      else
        tx_addr_reg <= tx_addr_int after dly;
      end if;
    end if;
  end process txaddreggen;

  -----------------------------------------------------------------------------
  -- TX Half Duplex Collision handling circuit. On retransmit the circuit 
  -- should go back to the start of the current frame and count up the 
  -- frame counter. If a collision signal is seen without a retransmit 
  -- then the circuit should drop the current frame.
  -----------------------------------------------------------------------------
  -- Store the tx_address at the start of a frame transmission.
  txstorestart : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_start_addr        <= "00000000001" after dly;
      elsif tx_ack = '1' then
        tx_start_addr        <= tx_addr - 3 after dly;
      end if;
    end if;
  end process txstorestart;

  -- If the collision is asserted without retransmit then we kill the rest
  -- of the frame
  colnrgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        col_no_retransmit <= '0' after dly;
      else
        if (tx_collision_reg = '1' and tx_retransmit_reg = '0' 
            and frame_in_progress = '1' and tx_data_valid_pipe(0) = '1') then
          col_no_retransmit <= '1' after dly;
        elsif tx_data_valid_pipe(0) = '0' or frame_in_fifo_held = '0' then
          col_no_retransmit <= '0' after dly;
        end if;
      end if;
    end if;
  end process colnrgen;

  -----------------------------------------------------------------------------
  -- If the retransmit takes the write pointer below the read pointer then 
  -- this is pretty disasterous. Reclock start_addr onto the tx_clk domain 
  -- so that we can check that the tx_start_addr is below it before we 
  -- try to retransmit the frame. If not then the frame has to be dropped.
  -----------------------------------------------------------------------------
  -- Convert start_addr to gray codes.
  staddrg1gen : process(rx_clk)
  begin
    if rx_clk'event and rx_clk = '1' then
      if rx_reset = '1' then
        rx_start_addr <= "00000000000" after dly;
      else
        rx_start_addr(10) <= rx_addr_reg(10) after dly;
        rx_start_addr(9)  <= rx_addr_reg(10) xor rx_addr_reg(9) after dly;
        rx_start_addr(8)  <= rx_addr_reg(9)  xor rx_addr_reg(8) after dly;
        rx_start_addr(7)  <= rx_addr_reg(8)  xor rx_addr_reg(7) after dly;
        rx_start_addr(6)  <= rx_addr_reg(7)  xor rx_addr_reg(6) after dly;
        rx_start_addr(5)  <= rx_addr_reg(6)  xor rx_addr_reg(5) after dly;
        rx_start_addr(4)  <= rx_addr_reg(5)  xor rx_addr_reg(4) after dly;
        rx_start_addr(3)  <= rx_addr_reg(4)  xor rx_addr_reg(3) after dly;
        rx_start_addr(2)  <= rx_addr_reg(3)  xor rx_addr_reg(2) after dly;
        rx_start_addr(1)  <= rx_addr_reg(2)  xor rx_addr_reg(1) after dly;
        rx_start_addr(0)  <= rx_addr_reg(1)  xor rx_addr_reg(0) after dly;
      end if;
    end if;
  end process staddrg1gen;

  -- Clock this onto the tx_clk.
  staddrg2gen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        rx_start_addr_gray <= (others => '0') after dly;
      else
        rx_start_addr_gray <= rx_start_addr after dly;
      end if;
    end if;
  end process staddrg2gen;

  -- Convert this back to binary.
  staddrg3gen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        rx_start_addr_bin <= (others => '0') after dly;
      else
        rx_start_addr_bin(10) <= rx_start_addr_gray(10) after dly;
        rx_start_addr_bin(9)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) after dly;
        rx_start_addr_bin(8)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) after dly;
        rx_start_addr_bin(7)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) after dly;
        rx_start_addr_bin(6)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) after dly;
        rx_start_addr_bin(5)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) xor rx_start_addr_gray(5) after dly;
        rx_start_addr_bin(4)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) xor rx_start_addr_gray(5)
                          xor rx_start_addr_gray(4) after dly;       
        rx_start_addr_bin(3)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) xor rx_start_addr_gray(5)
                          xor rx_start_addr_gray(4) xor rx_start_addr_gray(3) after dly;
        rx_start_addr_bin(2)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) xor rx_start_addr_gray(5)
                          xor rx_start_addr_gray(4) xor rx_start_addr_gray(3) 
                          xor rx_start_addr_gray(2) after dly;
        rx_start_addr_bin(1)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) xor rx_start_addr_gray(5)
                          xor rx_start_addr_gray(4) xor rx_start_addr_gray(3) 
                          xor rx_start_addr_gray(2) xor rx_start_addr_gray(1) after dly;
        rx_start_addr_bin(0)  <= rx_start_addr_gray(10) xor rx_start_addr_gray(9) 
                          xor rx_start_addr_gray(8) xor rx_start_addr_gray(7) 
                          xor rx_start_addr_gray(6) xor rx_start_addr_gray(5)
                          xor rx_start_addr_gray(4) xor rx_start_addr_gray(3) 
                          xor rx_start_addr_gray(2) xor rx_start_addr_gray(1) 
                          xor rx_start_addr_gray(0) after dly;
      end if;
    end if;
  end process staddrg3gen;

  -----------------------------------------------------------------------------
  -- Generate the tx_retransmit_reg signal that is used to count back to 
  -- the start of the frame.
  -----------------------------------------------------------------------------
  rtreggen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_retransmit_reg     <= '0' after dly;
        tx_retransmit_reg_reg <= '0' after dly;
      elsif (tx_start_addr > (rx_start_addr_bin+8)) or same_cycle = '1' then
        tx_retransmit_reg     <= tx_retransmit after dly;
        tx_retransmit_reg_reg <= tx_retransmit_reg after dly;
      else
        tx_retransmit_reg     <= '0' after dly;
        tx_retransmit_reg_reg <= '0' after dly;
      end if;
    end if;
  end process rtreggen;

  ctreggen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        tx_collision_reg <= '0' after dly;
      else
        tx_collision_reg <= tx_collision after dly;
      end if;
    end if;
  end process ctreggen;

  -----------------------------------------------------------------------------
  -- If the rx counter has cycled round one more time than the tx then we need 
  -- to pay attention to the write pointer going below the read pointer.
  -----------------------------------------------------------------------------
  startaddrswitchgen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        same_cycle <= '1' after dly;
      else
        if (rx_start_addr_bin_reg < tx_addr_reg) and frame_in_fifo = '1' then
          same_cycle <= '0' after dly;
        elsif (rx_start_addr_bin_reg >= tx_addr_reg) then
          same_cycle <= '1' after dly;
        end if;
      end if;
    end if;
  end process startaddrswitchgen;
  
  regsagen : process(tx_clk)
  begin
    if tx_clk'event and tx_clk = '1' then
      if tx_reset = '1' then
        rx_start_addr_bin_reg <= (others => '0') after dly;
      else
        rx_start_addr_bin_reg <= rx_start_addr_bin after dly;
      end if;
    end if;
  end process regsagen; 

end RTL;
