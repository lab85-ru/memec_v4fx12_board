------------------------------------------------------------------------
-- $Revision: 1.2.2.1 $ $Date: 2004/08/02 13:07:47 $
------------------------------------------------------------------------
------------------------------------------------------------------------
-- Title      : Client Side Loopback Design Example
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : client_loopback.vhd  
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2004 Xilinx Inc.
------------------------------------------------------------------------
-- Description: This is the top level entity of the design example for  
--              the Xilinx Tri-Mode Ethernet MAC core.
--
--              This design example connects directly to the client 
--              interface of the Tri-Mode Ethernet MAC core.  Frames
--              received by the MAC are passed into the design example
--              and run through the address swapping module;  this swaps
--              around the Destination and Source Address fields in the 
--              Ethernet frame.
--
--              The frame is then written into a small FIFO.  Upon 
--              completion of frame reception, if the frame is marked 
--              as bad by the Tri-Mode Ethernet MAC core, the frame
--              will be entirely removed from the FIFO; if the frame is
--              marked as good it will be queued for transmission back
--              to the transmitter client interface of the Tri-Mode
--              Ethernet MAC core.
--
--              In this way, frames that are received without error 
--              will be transmitted back to the link partner; the 
--              address swapping module ensures that the destination
--              address of the outgoing frame matches the source address
--              of the link partner.  
--
--              The design example for the Tri-Mode Ethernet MAC core
--              can be synthesised, and if placed on a suitable board, 
--              could be connected to test equipment to provide a basic
--              proof of function for the core.
--
--
--
--    ----------------------------------------         -----------------
--    |          CLIENT LOOPBACK             |         |  TRI-MODE
--    |          DESIGN EXAMPLE              |         |  ETHERNET MAC
--    |                                      |         |  CORE
--    |                                      |         |
--    |             ---------------          |         |
--    |             |             |          |         |
--    |      ------>|   FIFO      |------------------->| Tx client I/F             	    
--    |      |      |             |          |         |
--    |      |      ---------------          |         |
--    |      |                               |         |
--    |      |                               |         |
--    |      |                               |         |
--    |      |      ---------------          |         |
--    |      |      |   ADDRESS   |          |         |
--    |      -------|   SWAPPING  |<-------------------| Rx client I/F
--    |             |   MODULE    |          |         |
--    |             ---------------          |         |
--    |                                      |         |
--    |                                      |         |
--    ----------------------------------------         ----------------





library ieee;
use ieee.std_logic_1164.all;


------------------------------------------------------------------------
-- The entity declaration for the client side loopback design example.
------------------------------------------------------------------------

entity client_loopback is
   port (
      -- asynchronous reset     
      reset                : in  std_logic;        

      -- direct connection to the core's transmitter client interface.
      tx_data              : out std_logic_vector(7 downto 0);
      tx_data_valid        : out std_logic;
      tx_underrun          : out std_logic;
      tx_ack               : in  std_logic;
      tx_clk               : in  std_logic;

      -- direct connection to the core's receiver client interface.
      rx_data              : in  std_logic_vector(7 downto 0);
      rx_data_valid        : in  std_logic;
      rx_good_frame        : in  std_logic;
      rx_bad_frame         : in  std_logic;
      rx_clk               : in  std_logic;

      -- An overflow (error condition) has occured in the FIFO.
      overflow             : out std_logic;
      tx_collision         : in  std_logic;
      tx_retransmit        : in  std_logic 
      );
end client_loopback;


architecture rtl of client_loopback is


   ---------------------------------------------------------------------
   --  Component Declaration for address swapping module
   ---------------------------------------------------------------------
   component address_swap_module
   port (
      rx_clk               : in  std_logic; 
      reset                : in  std_logic;  
      rx_data_in           : in  std_logic_vector(7 downto 0);
      rx_data_valid_in     : in  std_logic;
      rx_good_frame_in     : in  std_logic;
      rx_bad_frame_in      : in  std_logic;
      rx_data_out          : out std_logic_vector(7 downto 0);
      rx_data_valid_out    : out std_logic;
      rx_good_frame_out    : out std_logic;
      rx_bad_frame_out     : out std_logic);
   end component;


   ---------------------------------------------------------------------
   -- Component Declaration for the client side FIFO
   ---------------------------------------------------------------------
   component FIFO
   port (
      reset                : in  std_logic;  
      tx_reset             : in  std_logic;  
      rx_reset             : in  std_logic;  
      tx_data              : out std_logic_vector(7 downto 0);
      tx_data_valid        : out std_logic;
      tx_underrun          : out std_logic;
      tx_ack               : in  std_logic;
      tx_clk               : in  std_logic;
      rx_data              : in  std_logic_vector(7 downto 0);
      rx_data_valid        : in  std_logic;
      rx_good_frame        : in  std_logic;
      rx_bad_frame         : in  std_logic;
      rx_clk               : in  std_logic;
      overflow             : out std_logic;
      tx_collision         : in  std_logic;
      tx_retransmit        : in  std_logic);
   end component;
   

   ---------------------------------------------------------------------
   -- internal signals used in this design example.
   ---------------------------------------------------------------------
   signal gnd                   : std_logic;   -- Logic 0.
   signal vcc                   : std_logic;   -- Logic 1.
   
   -- intermediate connections between address swap module and FIFO
   signal rx_data_to_fifo       : std_logic_vector(7 downto 0);
   signal rx_data_valid_to_fifo : std_logic;
   signal rx_good_frame_to_fifo : std_logic;
   signal rx_bad_frame_to_fifo  : std_logic;

   -- create a synchronous reset in the transmitter clock domain
   signal tx_pre_reset          : std_logic;
   signal tx_reset              : std_logic;

   -- create a synchronous reset in the receiver clock domain
   signal rx_pre_reset          : std_logic;
   signal rx_reset              : std_logic;

   attribute async_reg : string;
   attribute async_reg of rx_pre_reset : signal is "true";
   attribute async_reg of tx_pre_reset : signal is "true";
  
begin


   gnd <= '0';             -- Logic 0.
   vcc <= '1';             -- Logic 1.


  ----------------------------------------------------------------------
  -- Create synchronous reset signals for use in the address swapping 
  -- and FIFO modules.  A synchronous reset signal is created in each
  -- clock domain.
  ----------------------------------------------------------------------


  -- Create synchronous reset in the transmitter clock domain.
  gen_tx_reset : process (tx_clk, reset)
  begin
    if reset = '1' then
      tx_pre_reset <= '1';
      tx_reset     <= '1';
    elsif tx_clk'event and tx_clk = '1' then
      tx_pre_reset <= '0';
      tx_reset     <= tx_pre_reset;
    end if;
  end process gen_tx_reset;


  -- Create synchronous reset in the receiver clock domain.
  gen_rx_reset : process (rx_clk, reset)
  begin
    if reset = '1' then
      rx_pre_reset <= '1';
      rx_reset     <= '1';
    elsif rx_clk'event and rx_clk = '1' then
      rx_pre_reset <= '0';
      rx_reset     <= rx_pre_reset;
    end if;
  end process gen_rx_reset;


  ---------------------------------------------------------------------
  --  Instatiate the address swapping module
  ---------------------------------------------------------------------
  
  client_side_asm : address_swap_module
    port map (
      rx_clk               => rx_clk,
      reset                => rx_reset,
      rx_data_in           => rx_data,
      rx_data_valid_in     => rx_data_valid,
      rx_good_frame_in     => rx_good_frame,
      rx_bad_frame_in      => rx_bad_frame,
      rx_data_out          => rx_data_to_fifo,
      rx_data_valid_out    => rx_data_valid_to_fifo,
      rx_good_frame_out    => rx_good_frame_to_fifo,
      rx_bad_frame_out     => rx_bad_frame_to_fifo);


  ---------------------------------------------------------------------
  -- Instantiate the client side FIFO
  ---------------------------------------------------------------------

  client_side_FIFO : FIFO
    port map (
      reset                => reset,     
      tx_reset             => tx_reset,  
      rx_reset             => rx_reset,  

      tx_data              => tx_data,
      tx_data_valid        => tx_data_valid,
      tx_underrun          => tx_underrun,
      tx_ack               => tx_ack,
      tx_clk               => tx_clk,
      rx_data              => rx_data_to_fifo,
      rx_data_valid        => rx_data_valid_to_fifo,
      rx_good_frame        => rx_good_frame_to_fifo,
      rx_bad_frame         => rx_bad_frame_to_fifo,
      rx_clk               => rx_clk,
      overflow             => open,
      tx_collision         => tx_collision,
      tx_retransmit        => tx_retransmit);


end rtl;
