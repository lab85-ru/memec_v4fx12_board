------------------------------------------------------------------------
-- $Revision: 1.2.2.6 $ $Date: 2004/09/08 12:06:22 $
-- Title      : Demo testbench
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : demo_tb.vhd
------------------------------------------------------------------------
-- Copyright (c) 2003 Xilinx Inc.
------------------------------------------------------------------------
-- Description: This testbench will exercise the ports of the MAC core
--              to demonstrate the functionality.
------------------------------------------------------------------------
--
-- This testbench performs the following operations on the MAC core 
-- and its design example:

--  - The clock divide register is set for MDIO operation.
--  - Flow control is disabled on both transmit and receive.

--  - Four frames are then pushed into the receiver from the PHY 
--    interface (GMII or RGMII):
--    The first is of minimum length (Length/Type = Length = 46 bytes).
--    The second frame sets Length/Type to Type = 0x8000. 
--    The third frame has an error inserted. 
--    The fourth frame only sends 4 bytes of data: the remainder of the 
--    data field is padded up to the minimum frame length i.e. 46 bytes.

--  - These frames are then parsed from the MAC into the MAC's design
--    example.  The design example provides a MAC client loopback 
--    function so that frames which are received without error will be 
--    looped back to the MAC transmitter and transmitted back to the
--    testbench.  The testbench verifies that this data matches that 
--    previously injected into the receiver.

------------------------------------------------------------------------
--                         DEMONSTRATION TESTBENCH                     |
--                                                                     |
--                                                                     |
--     ----------------------------------------------                  |
--     |           TOP LEVEL WRAPPER (DUT)          |                  |
--     |  -------------------    ----------------   |                  |
--     |  | CLIENT LOOPBACK |    | TRI-MODE     |   |                  |
--     |  | DESIGN EXAMPLE  |    | ETHERNET MAC |   |                  |
--     |  |                 |    | CORE         |   |                  |
--     |  |                 |    |              |   |       Monitor    |
--     |  |         ------->|--->|          Tx  |-------->  Frames     |   	    
--     |  |         |       |    |          PHY |   |                  |    
--     |  |         |       |    |          I/F |   |                  |
--     |  |         |       |    |              |   |                  |
--     |  |         |       |    |              |   |                  |
--     |  |         |       |    |              |   |                  |
--     |  |         |       |    |          Rx  |   |                  |
--     |  |         |       |    |          PHY |   |                  |   
--     |  |         --------|<---|          I/F |<-------- Generate    |
--     |  |                 |    |              |   |      Frames      |
--     |  -------------------    ----------------   |                  |
--     --------------------------------^-------------                  |
--                                     |                               |
--                                     |                               |
--                                 Stimulate                           |
--                               Management I/F                        |
--                               (if present)                          |
--                                                                     |
------------------------------------------------------------------------



entity testbench is
end testbench;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

architecture behav of testbench is
  
  -----------------------------------------------------------------------------
  -- Component Declaration for TRIMAC_TOP (the top level wrapper example).
  -----------------------------------------------------------------------------
  component netlist
    port(
      reset                : in  std_logic;   
      -------------------------------------------------------------------------
      -- Client Receiver Interface
      -------------------------------------------------------------------------
      rx_clk               : out std_logic;
      rx_statistics_vector : out std_logic_vector(26 downto 0);
      rx_statistics_valid  : out std_logic;
      -------------------------------------------------------------------------
      -- Client Transmitter Interface
      -------------------------------------------------------------------------
      tx_clk               : out std_logic;
      tx_ifg_delay         : in  std_logic_vector(7 downto 0);
      tx_statistics_vector : out std_logic_vector(31 downto 0);
      tx_statistics_valid  : out std_logic;
      -------------------------------------------------------------------------
      -- MAC Control Interface
      -------------------------------------------------------------------------
      pause_req            : in  std_logic;    
      pause_val            : in  std_logic_vector(15 downto 0); 
      -------------------------------------------------------------------------
      -- GMII Interface
      -------------------------------------------------------------------------
      gtx_clk              : in  std_logic;    
      gmii_txd             : out std_logic_vector(7 downto 0); 
      gmii_tx_en           : out std_logic;    
      gmii_tx_er           : out std_logic;    
      gmii_tx_clk          : out std_logic;    
      gmii_rxd             : in  std_logic_vector(7 downto 0); 
      gmii_rx_dv           : in  std_logic;    
      gmii_rx_er           : in  std_logic;    
      gmii_rx_clk          : in  std_logic;
      gmii_col             : in  std_logic;
      gmii_crs             : in  std_logic;
      mii_tx_clk           : in  std_logic;
      unicast_address      : in  std_logic_vector(47 downto 0);
      -------------------------------------------------------------------------
      -- MDIO Interface
      -------------------------------------------------------------------------
      mdio_in              : in  std_logic;    
      mdio_out             : out std_logic;    
      mdio_tri             : out std_logic;    
      mdc                  : out std_logic;    
      -------------------------------------------------------------------------
      -- Host Interface
      -------------------------------------------------------------------------
      host_clk             : in  std_logic;   
      host_opcode          : in  std_logic_vector(1 downto 0);  
      host_addr            : in  std_logic_vector(9 downto 0); 
      host_wr_data         : in  std_logic_vector(31 downto 0);  
      host_req             : in  std_logic;   
      host_miim_sel        : in  std_logic;  
      host_rd_data         : out std_logic_vector(31 downto 0);  
      host_miim_rdy        : out std_logic
);
  end component;



  -- Management configuration register address (0x340)
  constant config_management_add : std_logic_vector(8 downto 0) := "101000000";
  
  -- Flow control configuration register address (0x2C0)
  constant config_flow_ctrl_add  : std_logic_vector(8 downto 0) := "011000000";
  
  -- Receiver configuration register address	(0x240)
  constant receiver_add          : std_logic_vector(8 downto 0) := "001000000";

  -- Transmitter configuration register address	(0x280)
  constant transmitter_add       : std_logic_vector(8 downto 0) := "010000000";

  -- EMAC configuration register address (0x300)
  constant emac_config_add       : std_logic_vector(8 downto 0) := "100000000";


  ----------------------------------------------------------------------
  -- types to support frame data
  ----------------------------------------------------------------------
  -- Tx Data and Data_valid record
  type data_typ is record
      data : bit_vector(7 downto 0);  -- data
      valid : bit;                    -- data_valid
      error : bit;                    -- data_error
  end record;
  type frame_of_data_typ is array (natural range <>) of data_typ;

  -- Tx Data, Data_valid and underrun record
  type frame_typ is record
      columns   : frame_of_data_typ(0 to 65);-- data field
      rx_fcs    : frame_of_data_typ(0 to 3); -- holds receiver FCS
      tx_fcs    : frame_of_data_typ(0 to 3); -- holds transmitted FCS
      bad_frame : boolean;  -- does this frame contain an error?
  end record;
  type frame_typ_ary is array (natural range <>) of frame_typ;

  -----------------------------------------------------------------------------
  -- Stimulus - Frame data 
  -----------------------------------------------------------------------------
  -- The following constant holds the stimulus for the testbench. It is an
  -- ordered array of frames, with frame 0 the first to be injected into the
  -- core transmit interface by the testbench. 
  -----------------------------------------------------------------------------
  constant frame_data : frame_typ_ary := (
    0          => (                     -- Frame 0
      columns  => (
        0      => ( DATA => X"DA", VALID => '1', ERROR => '0'), -- Destination Address (DA)
        1      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"04", VALID => '1', ERROR => '0'),
        4      => ( DATA => X"05", VALID => '1', ERROR => '0'),
        5      => ( DATA => X"06", VALID => '1', ERROR => '0'),
        6      => ( DATA => X"5A", VALID => '1', ERROR => '0'), -- Source Address	(5A)
        7      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        8      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        9      => ( DATA => X"04", VALID => '1', ERROR => '0'),
       10      => ( DATA => X"05", VALID => '1', ERROR => '0'),
       11      => ( DATA => X"06", VALID => '1', ERROR => '0'),
       12      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       13      => ( DATA => X"2E", VALID => '1', ERROR => '0'), -- Length/Type = Length = 46
       14      => ( DATA => X"01", VALID => '1', ERROR => '0'), 
       15      => ( DATA => X"02", VALID => '1', ERROR => '0'),
       16      => ( DATA => X"03", VALID => '1', ERROR => '0'),
       17      => ( DATA => X"04", VALID => '1', ERROR => '0'),
       18      => ( DATA => X"05", VALID => '1', ERROR => '0'),
       19      => ( DATA => X"06", VALID => '1', ERROR => '0'),
       20      => ( DATA => X"07", VALID => '1', ERROR => '0'), 
       21      => ( DATA => X"08", VALID => '1', ERROR => '0'),
       22      => ( DATA => X"09", VALID => '1', ERROR => '0'),
       23      => ( DATA => X"0A", VALID => '1', ERROR => '0'),
       24      => ( DATA => X"0B", VALID => '1', ERROR => '0'),
       25      => ( DATA => X"0C", VALID => '1', ERROR => '0'),
       26      => ( DATA => X"0D", VALID => '1', ERROR => '0'),
       27      => ( DATA => X"0E", VALID => '1', ERROR => '0'),
       28      => ( DATA => X"0F", VALID => '1', ERROR => '0'),
       29      => ( DATA => X"10", VALID => '1', ERROR => '0'),
       30      => ( DATA => X"11", VALID => '1', ERROR => '0'),
       31      => ( DATA => X"12", VALID => '1', ERROR => '0'),
       32      => ( DATA => X"13", VALID => '1', ERROR => '0'),
       33      => ( DATA => X"14", VALID => '1', ERROR => '0'),
       34      => ( DATA => X"15", VALID => '1', ERROR => '0'),
       35      => ( DATA => X"16", VALID => '1', ERROR => '0'),
       36      => ( DATA => X"17", VALID => '1', ERROR => '0'),
       37      => ( DATA => X"18", VALID => '1', ERROR => '0'),
       38      => ( DATA => X"19", VALID => '1', ERROR => '0'),
       39      => ( DATA => X"1A", VALID => '1', ERROR => '0'),
       40      => ( DATA => X"1B", VALID => '1', ERROR => '0'),
       41      => ( DATA => X"1C", VALID => '1', ERROR => '0'),
       42      => ( DATA => X"1D", VALID => '1', ERROR => '0'),
       43      => ( DATA => X"1E", VALID => '1', ERROR => '0'),
       44      => ( DATA => X"1F", VALID => '1', ERROR => '0'),
       45      => ( DATA => X"20", VALID => '1', ERROR => '0'),
       46      => ( DATA => X"21", VALID => '1', ERROR => '0'),
       47      => ( DATA => X"22", VALID => '1', ERROR => '0'),
       48      => ( DATA => X"23", VALID => '1', ERROR => '0'),
       49      => ( DATA => X"24", VALID => '1', ERROR => '0'),
       50      => ( DATA => X"25", VALID => '1', ERROR => '0'),
       51      => ( DATA => X"26", VALID => '1', ERROR => '0'),
       52      => ( DATA => X"27", VALID => '1', ERROR => '0'),
       53      => ( DATA => X"28", VALID => '1', ERROR => '0'),
       54      => ( DATA => X"29", VALID => '1', ERROR => '0'),
       55      => ( DATA => X"2A", VALID => '1', ERROR => '0'),
       56      => ( DATA => X"2B", VALID => '1', ERROR => '0'),
       57      => ( DATA => X"2C", VALID => '1', ERROR => '0'),
       58      => ( DATA => X"2D", VALID => '1', ERROR => '0'),
       59      => ( DATA => X"2E", VALID => '1', ERROR => '0'),	-- 46th Byte of Data
       others  => ( DATA => X"00", VALID => '0', ERROR => '0')),

      -- FCS at receiver:
      rx_fcs  => (
          -- FCS at receiver GMII
         0      => ( DATA => X"14", VALID => '1', ERROR => '0'),
         1      => ( DATA => X"19", VALID => '1', ERROR => '0'),
         2      => ( DATA => X"D1", VALID => '1', ERROR => '0'),
         3      => ( DATA => X"DD", VALID => '1', ERROR => '0')),

      -- FCS at transmitter GMII
      tx_fcs  => (
        0      => ( DATA => X"CC", VALID => '1', ERROR => '0'), 
        1      => ( DATA => X"43", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"1B", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"D6", VALID => '1', ERROR => '0')),

      -- No error in this frame
      bad_frame => false),
    1          => (                     -- Frame 1
      columns  => (
        0      => ( DATA => X"DA", VALID => '1', ERROR => '0'), -- Destination Address (DA)
        1      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"04", VALID => '1', ERROR => '0'),
        4      => ( DATA => X"05", VALID => '1', ERROR => '0'),
        5      => ( DATA => X"06", VALID => '1', ERROR => '0'),
        6      => ( DATA => X"5A", VALID => '1', ERROR => '0'), -- Source Address	(5A)
        7      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        8      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        9      => ( DATA => X"04", VALID => '1', ERROR => '0'),
       10      => ( DATA => X"05", VALID => '1', ERROR => '0'),
       11      => ( DATA => X"06", VALID => '1', ERROR => '0'),
       12      => ( DATA => X"80", VALID => '1', ERROR => '0'), -- Length/Type = Type = 8000
       13      => ( DATA => X"00", VALID => '1', ERROR => '0'), 
       14      => ( DATA => X"01", VALID => '1', ERROR => '0'), 
       15      => ( DATA => X"02", VALID => '1', ERROR => '0'),
       16      => ( DATA => X"03", VALID => '1', ERROR => '0'),
       17      => ( DATA => X"04", VALID => '1', ERROR => '0'),
       18      => ( DATA => X"05", VALID => '1', ERROR => '0'),
       19      => ( DATA => X"06", VALID => '1', ERROR => '0'),
       20      => ( DATA => X"07", VALID => '1', ERROR => '0'), 
       21      => ( DATA => X"08", VALID => '1', ERROR => '0'),
       22      => ( DATA => X"09", VALID => '1', ERROR => '0'),
       23      => ( DATA => X"0A", VALID => '1', ERROR => '0'),
       24      => ( DATA => X"0B", VALID => '1', ERROR => '0'),
       25      => ( DATA => X"0C", VALID => '1', ERROR => '0'),
       26      => ( DATA => X"0D", VALID => '1', ERROR => '0'),
       27      => ( DATA => X"0E", VALID => '1', ERROR => '0'),
       28      => ( DATA => X"0F", VALID => '1', ERROR => '0'),
       29      => ( DATA => X"10", VALID => '1', ERROR => '0'),
       30      => ( DATA => X"11", VALID => '1', ERROR => '0'),
       31      => ( DATA => X"12", VALID => '1', ERROR => '0'),
       32      => ( DATA => X"13", VALID => '1', ERROR => '0'),
       33      => ( DATA => X"14", VALID => '1', ERROR => '0'),
       34      => ( DATA => X"15", VALID => '1', ERROR => '0'),
       35      => ( DATA => X"16", VALID => '1', ERROR => '0'),
       36      => ( DATA => X"17", VALID => '1', ERROR => '0'),
       37      => ( DATA => X"18", VALID => '1', ERROR => '0'),
       38      => ( DATA => X"19", VALID => '1', ERROR => '0'),
       39      => ( DATA => X"1A", VALID => '1', ERROR => '0'),
       40      => ( DATA => X"1B", VALID => '1', ERROR => '0'),
       41      => ( DATA => X"1C", VALID => '1', ERROR => '0'),
       42      => ( DATA => X"1D", VALID => '1', ERROR => '0'),
       43      => ( DATA => X"1E", VALID => '1', ERROR => '0'),
       44      => ( DATA => X"1F", VALID => '1', ERROR => '0'),
       45      => ( DATA => X"20", VALID => '1', ERROR => '0'),
       46      => ( DATA => X"21", VALID => '1', ERROR => '0'),
       47      => ( DATA => X"22", VALID => '1', ERROR => '0'),
       48      => ( DATA => X"23", VALID => '1', ERROR => '0'),
       49      => ( DATA => X"24", VALID => '1', ERROR => '0'),
       50      => ( DATA => X"25", VALID => '1', ERROR => '0'),
       51      => ( DATA => X"26", VALID => '1', ERROR => '0'),
       52      => ( DATA => X"27", VALID => '1', ERROR => '0'),
       53      => ( DATA => X"28", VALID => '1', ERROR => '0'),
       54      => ( DATA => X"29", VALID => '1', ERROR => '0'),
       55      => ( DATA => X"2A", VALID => '1', ERROR => '0'),
       56      => ( DATA => X"2B", VALID => '1', ERROR => '0'),
       57      => ( DATA => X"2C", VALID => '1', ERROR => '0'),
       58      => ( DATA => X"2D", VALID => '1', ERROR => '0'),
       59      => ( DATA => X"2E", VALID => '1', ERROR => '0'), 
       60      => ( DATA => X"2F", VALID => '1', ERROR => '0'), -- 47th Data byte
       others  => ( DATA => X"00", VALID => '0', ERROR => '0')),

      -- FCS at receiver GMII
      rx_fcs => (
       0      => ( DATA => X"33", VALID => '1', ERROR => '0'),
       1      => ( DATA => X"A9", VALID => '1', ERROR => '0'),
       2      => ( DATA => X"AF", VALID => '1', ERROR => '0'),
       3      => ( DATA => X"1D", VALID => '1', ERROR => '0')),

      -- FCS at transmitter GMII
      tx_fcs  => (
        0      => ( DATA => X"8F", VALID => '1', ERROR => '0'),
        1      => ( DATA => X"39", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"AC", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"95", VALID => '1', ERROR => '0')),
      -- No error in this frame
      bad_frame => false),
    2          => (                     -- Frame 2
      columns  => (
        0      => ( DATA => X"DA", VALID => '1', ERROR => '0'), -- Destination Address (DA)
        1      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"04", VALID => '1', ERROR => '0'),
        4      => ( DATA => X"05", VALID => '1', ERROR => '0'),
        5      => ( DATA => X"06", VALID => '1', ERROR => '0'),
        6      => ( DATA => X"5A", VALID => '1', ERROR => '0'), -- Source Address	(5A)
        7      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        8      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        9      => ( DATA => X"04", VALID => '1', ERROR => '0'),
       10      => ( DATA => X"05", VALID => '1', ERROR => '0'),
       11      => ( DATA => X"06", VALID => '1', ERROR => '0'),
       12      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       13      => ( DATA => X"2E", VALID => '1', ERROR => '0'), -- Length/Type = Length = 46
       14      => ( DATA => X"01", VALID => '1', ERROR => '0'), 
       15      => ( DATA => X"02", VALID => '1', ERROR => '0'),
       16      => ( DATA => X"03", VALID => '1', ERROR => '0'),
       17      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       18      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       19      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       20      => ( DATA => X"00", VALID => '1', ERROR => '0'), 
       21      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       22      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       23      => ( DATA => X"00", VALID => '1', ERROR => '1'),
       24      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       25      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       26      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       27      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       28      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       29      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       30      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       31      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       32      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       33      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       34      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       35      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       36      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       37      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       38      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       39      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       40      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       41      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       42      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       43      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       44      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       45      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       46      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       47      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       48      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       49      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       50      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       51      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       52      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       53      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       54      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       55      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       56      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       57      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       58      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       59      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       others  => ( DATA => X"00", VALID => '0', ERROR => '0')),

      -- FCS at receiver GMII
      rx_fcs => (
       0      => ( DATA => X"43", VALID => '1', ERROR => '0'),
       1      => ( DATA => X"25", VALID => '1', ERROR => '0'),
       2      => ( DATA => X"F8", VALID => '1', ERROR => '0'),
       3      => ( DATA => X"8A", VALID => '1', ERROR => '0')), 

      -- FCS at transmitter GMII
      tx_fcs  => (
        0      => ( DATA => X"9B", VALID => '1', ERROR => '0'), 
        1      => ( DATA => X"7F", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"32", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"81", VALID => '1', ERROR => '0')),
       -- Error this frame
      bad_frame => true),
   3          => (                     -- Frame 3
      columns  => (
        0      => ( DATA => X"DA", VALID => '1', ERROR => '0'), -- Destination Address (DA)
        1      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"04", VALID => '1', ERROR => '0'),
        4      => ( DATA => X"05", VALID => '1', ERROR => '0'),
        5      => ( DATA => X"06", VALID => '1', ERROR => '0'),
        6      => ( DATA => X"5A", VALID => '1', ERROR => '0'), -- Source Address	(5A)
        7      => ( DATA => X"02", VALID => '1', ERROR => '0'),
        8      => ( DATA => X"03", VALID => '1', ERROR => '0'),
        9      => ( DATA => X"04", VALID => '1', ERROR => '0'),
       10      => ( DATA => X"05", VALID => '1', ERROR => '0'),
       11      => ( DATA => X"06", VALID => '1', ERROR => '0'),
       12      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       13      => ( DATA => X"03", VALID => '1', ERROR => '0'), -- Length/Type = Length = 03
       14      => ( DATA => X"01", VALID => '1', ERROR => '0'), -- Therefore padding is required
       15      => ( DATA => X"02", VALID => '1', ERROR => '0'), 
       16      => ( DATA => X"03", VALID => '1', ERROR => '0'),
       17      => ( DATA => X"00", VALID => '1', ERROR => '0'), -- Padding starts here
       18      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       19      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       20      => ( DATA => X"00", VALID => '1', ERROR => '0'), 
       21      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       22      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       23      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       24      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       25      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       26      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       27      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       28      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       29      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       30      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       31      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       32      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       33      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       34      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       35      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       36      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       37      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       38      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       39      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       40      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       41      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       42      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       43      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       44      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       45      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       46      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       47      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       48      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       49      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       50      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       51      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       52      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       53      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       54      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       55      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       56      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       57      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       58      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       59      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       others  => ( DATA => X"00", VALID => '0', ERROR => '0')),

      -- FCS at receiver GMII
      rx_fcs => (
       0      => ( DATA => X"73", VALID => '1', ERROR => '0'),
       1      => ( DATA => X"00", VALID => '1', ERROR => '0'),
       2      => ( DATA => X"75", VALID => '1', ERROR => '0'),
       3      => ( DATA => X"22", VALID => '1', ERROR => '0')),

      -- FCS at transmitter GMII
      tx_fcs  => (
        0      => ( DATA => X"AB", VALID => '1', ERROR => '0'), 
        1      => ( DATA => X"5A", VALID => '1', ERROR => '0'),
        2      => ( DATA => X"BF", VALID => '1', ERROR => '0'),
        3      => ( DATA => X"29", VALID => '1', ERROR => '0')),
      -- No error in this frame
      bad_frame => false));


  -- Delay to provide setup and hold timing at the GMII/RGMII.
  constant dly : time := 6 ns; 

  -- testbench signals
  signal reset                : std_logic                     := '1';  -- start in	reset
  signal tx_clk               : std_logic;
  signal tx_ifg_delay         : std_logic_vector(7 downto 0)  := (others => '0'); -- IFG stretching not used in demo.
  signal tx_statistics_vector : std_logic_vector(31 downto 0);
  signal tx_statistics_valid  : std_logic;
  signal rx_clk               : std_logic;
  signal rx_statistics_vector : std_logic_vector(26 downto 0);
  signal rx_statistics_valid  : std_logic;
  signal pause_val            : std_logic_vector(15 downto 0) := (others => '0');
  signal pause_req            : std_logic                     := '0';
  signal host_clk             : std_logic                     := '0';
  signal host_opcode          : std_logic_vector(1 downto 0)  := (others => '1');
  signal host_addr            : std_logic_vector(9 downto 0)  := (others => '1');
  signal host_wr_data         : std_logic_vector(31 downto 0) := (others => '0');
  signal host_rd_data         : std_logic_vector(31 downto 0);
  signal host_miim_sel        : std_logic                     := '0';
  signal host_req             : std_logic                     := '0';
  signal host_miim_rdy        : std_logic;
  signal mdc                  : std_logic;
  signal mdio_in              : std_logic                     := '1';
  signal mdio_out             : std_logic;
  signal mdio_tri             : std_logic;
  signal gtx_clk              : std_logic;
  signal gmii_tx_clk          : std_logic;
  signal gmii_tx_en           : std_logic;
  signal gmii_tx_er           : std_logic;
  signal gmii_txd             : std_logic_vector(7 downto 0) := (others => '0');
  signal gmii_rx_clk          : std_logic;
  signal gmii_rx_dv           : std_logic := '0';
  signal gmii_rx_er           : std_logic := '0';
  signal gmii_rxd             : std_logic_vector(7 downto 0) := (others => '0');
  signal gmii_crs             : std_logic := '0';
  signal gmii_col             : std_logic := '0';
  signal mii_tx_clk           : std_logic := '0';
  signal mii_tx_clk100        : std_logic := '0';
  signal mii_tx_clk10         : std_logic := '0';

  signal unicast_address      : std_logic_vector(47 downto 0) := X"0605040302DA";

  -- testbench control signals
  signal current_speed              : std_logic_vector(1 downto 0) := "10";
  signal tx_monitor_finished_1G     : boolean := false;
  signal tx_monitor_finished_10M    : boolean := false;
  signal tx_monitor_finished_100M   : boolean := false;
  signal management_config_finished : boolean := false;
  signal rx_stimulus_finished       : boolean := false;

  signal test_half_duplex         : std_logic := '0';
  
begin  -- behav

  -----------------------------------------------------------------------------
  -- Wire up Device Under Test
  -----------------------------------------------------------------------------
   dut: netlist
     port map (
       reset                => reset,
      -------------------------------------------------------------------------
      -- Receiver Interface.
      -------------------------------------------------------------------------
       rx_clk               => rx_clk,
       rx_statistics_vector => rx_statistics_vector,
       rx_statistics_valid  => rx_statistics_valid,  
      -------------------------------------------------------------------------
      -- Transmitter Interface
      -------------------------------------------------------------------------
       tx_clk               => tx_clk,
       tx_ifg_delay         => tx_ifg_delay,        
       tx_statistics_vector => tx_statistics_vector,
       tx_statistics_valid  => tx_statistics_valid, 
      --------------------------------------------------------------------------
      -- Flow Control
      --------------------------------------------------------------------------
       pause_req            => pause_req,
       pause_val            => pause_val,
      --------------------------------------------------------------------------
      -- GMII Interface
      --------------------------------------------------------------------------
       gtx_clk              => gtx_clk,

       gmii_txd             => gmii_txd,
       gmii_tx_en           => gmii_tx_en,
       gmii_tx_er           => gmii_tx_er,
       gmii_tx_clk          => gmii_tx_clk,
       gmii_rxd             => gmii_rxd,
       gmii_rx_dv           => gmii_rx_dv,
       gmii_rx_er           => gmii_rx_er,
       gmii_rx_clk          => gmii_rx_clk,
       gmii_crs             => gmii_crs,
       gmii_col             => gmii_col,
       mii_tx_clk           => mii_tx_clk, 
      unicast_address       => unicast_address,
      --------------------------------------------------------------------------
      -- MDIO Interface
      -------------------------------------------------------------------------- 
       mdc                  => mdc,
       mdio_in              => mdio_in,  
       mdio_out             => mdio_out,
       mdio_tri             => mdio_tri,     
      --------------------------------------------------------------------------
      -- Host Interface
      --------------------------------------------------------------------------  
       host_clk             => host_clk,
       host_opcode          => host_opcode,
       host_addr            => host_addr,
       host_wr_data         => host_wr_data,
       host_rd_data         => host_rd_data,
       host_miim_sel        => host_miim_sel,
       host_req             => host_req,
       host_miim_rdy        => host_miim_rdy
       );

  -----------------------------------------------------------------------------
  -- If the simulation is still going after 500 us 
  -- then something has gone wrong
  -----------------------------------------------------------------------------
  p_timebomb : process
  begin
    wait for 500 us;
	assert false
	report "ERROR - Simulation running forever!"
	severity failure;
  end process p_timebomb;
  
  
  -----------------------------------------------------------------------------
  -- Simulate the MDIO_IN port floating high
  -----------------------------------------------------------------------------
  mdio_in <= '1';

  -----------------------------------------------------------------------------
  -- Clock drivers
  -----------------------------------------------------------------------------
  p_host_clk : process                    -- drives host_clk at one third the frequency of tx_clk/rx_clk
  begin
    host_clk <= '0';
    wait for 2 ns;	 
    loop
      wait for 12 ns;                
      host_clk <= '1';
      wait for 12 ns;
      host_clk <= '0';
    end loop;
  end process p_host_clk;

  p_gtx_clk : process                   -- drives gtx_clk at 125 MHz
  begin
    gtx_clk <= '0';
    wait for 80 ns;
    loop
      wait for 4 ns;                  
      gtx_clk <= '1';
      wait for 4 ns;
      gtx_clk <= '0';
    end loop;
  end process p_gtx_clk;

  p_mii_tx_clk100 : process             -- drives mii_tx_clk at 25 MHz
  begin
    mii_tx_clk100 <= '0';
    wait for 20 ns;
    loop
      wait for 20 ns;                  
      mii_tx_clk100 <= '1';
      wait for 20 ns;
      mii_tx_clk100 <= '0';
    end loop;
  end process p_mii_tx_clk100;

  p_mii_tx_clk10 : process              -- drives mii_tx_clk at 2.5 MHz
  begin
    mii_tx_clk10 <= '0';
    wait for 10 ns;
    loop
      wait for 200 ns;                  
      mii_tx_clk10 <= '1';
      wait for 200 ns;
      mii_tx_clk10 <= '0';
    end loop;
  end process p_mii_tx_clk10;

  p_mii_tx_clk : process(current_speed, mii_tx_clk100, mii_tx_clk10)
  begin
    if current_speed = "01" then
      mii_tx_clk <= mii_tx_clk100;
    else
      mii_tx_clk <= mii_tx_clk10;
    end if;
  end process p_mii_tx_clk;
 

  gmii_rx_clk <= gmii_tx_clk;


  gmii_col <= (gmii_tx_en or gmii_tx_er) and (gmii_rx_dv or gmii_rx_er);
  gmii_crs <= (gmii_tx_en or gmii_tx_er) or (gmii_rx_dv or gmii_rx_er);
  -----------------------------------------------------------------------------
  -- Stimulus process. This process sets up the configuration by turning off
  -- flow control, then starts to push frames of data through the transmit side
  -- of the MAC core.
  -----------------------------------------------------------------------------
  p_management : process
  begin  -- process p_management
    current_speed <= "10";
    -- reset the core
    assert false
      report "Resetting core..." & cr
      severity note;
    reset <= '1';
    wait for 200 ns;

    reset <= '0';
	wait for 500 ns;
	assert false
	  report "Timing checks are valid" & cr
	  severity note;

    ---------------------------------------------------------------------------
    -- set up MDC frequency. Write 2E to Management configuration register 
    -- (Add=340). This will enable MDIO and set MDC to 2.3 MHz
    ---------------------------------------------------------------------------
    assert false
      report "Setting MDC Frequency to 2.3MHz...." & cr
      severity note;    
    wait until host_clk'event and host_clk = '0';
    host_addr(9)          <= '1';
    host_miim_sel         <= '0';
    host_opcode           <= "11";
    host_addr(8 downto 0) <= config_management_add;
    wait until host_clk'event and host_clk = '0';
    -- set CLOCK_DIVIDE value to 9 dec. for 41.66. MHz host_clk and enable mdio
    host_wr_data          <= "00000000000000000000000001001001";
    host_opcode           <= "01";
    wait until host_clk'event and host_clk = '0';
    ---------------------------------------------------------------------------
    -- Reading Management Configuration Register (Add=340).  
    ---------------------------------------------------------------------------
    assert false
      report "Reading Management Configuration  Register...." & cr
      severity note;    
    wait until HOST_CLK'event and HOST_CLK = '0';
    host_addr(9)          <= '1';
    host_miim_sel         <= '0';
    host_opcode           <= "11";
    host_addr(8 downto 0) <= config_management_add;
    wait until host_clk'event and host_clk = '0';
    ---------------------------------------------------------------------------
    -- Disable Flow Control. Set top 3 bits of the flow control configuration
    -- register (Add=2C0) to zero therefore disabling tx and rx flow control. 
    ---------------------------------------------------------------------------
    assert false
      report "Disabling tx and rx flow control..." & cr 
      severity note;
    wait until host_clk'event and host_clk = '0';
    -- read the current config value from the register.
    host_addr(8 downto 0) <= config_flow_ctrl_add;
    host_opcode           <= "11";
    -- now turn off the relevant bits and write back into the register
    host_wr_data          <= "000" & host_rd_data(28 downto 0);
    host_wr_data          <= "00000000000000000000000000000000";
    host_opcode           <= "01";
    wait until host_clk'event and host_clk = '0';
    ---------------------------------------------------------------------------
    -- Reading Flow Control Configuration  Register (Add=2C0).  
    ---------------------------------------------------------------------------
    assert false
      report "Reading Flow Control Configuration  Register...." & cr
      severity note;    
    wait until host_clk'event and host_clk = '0';
    host_addr(9)          <= '1';
    host_miim_sel         <= '0';
    host_opcode           <= "11";
    host_addr(8 downto 0) <= config_flow_ctrl_add;
    wait until host_clk'event and host_clk = '0';
    
    if (test_half_duplex = '1') then
      assert false
        report "Putting device into half duplex mode...." & cr
        severity note;
      wait until host_clk'event and host_clk = '0';
      host_addr(9)          <= '1';
      host_miim_sel         <= '0';
      host_opcode           <= "11";
      host_addr(8 downto 0) <= transmitter_add;
      wait until host_clk'event and host_clk = '0';
      -- set tx duplex mode
      host_wr_data          <= "00010100000000000000000000000000";
      host_opcode           <= "01";
      wait until host_clk'event and host_clk = '0';
      host_addr(9)          <= '1';
      host_miim_sel         <= '0';
      host_opcode           <= "11";
      host_addr(8 downto 0) <= receiver_add;
      wait until host_clk'event and host_clk = '0';
      -- set rx duplex mode
      host_wr_data          <= "00010100000000000000000000000000";
      host_opcode           <= "01";
      wait until host_clk'event and host_clk = '0';
    end if;
      -- Signal that configuration is complete.  Other processes will now
      -- be allowed to run.
      management_config_finished <= true;

      -- Wait for 1G monitor process to complete.
      wait until tx_monitor_finished_1G;



      -- Now change the speed to 100Mb/s and send the same 4 frames again
      -- this time in MII format.
      assert false
        report "Setting speed to 100Mb/s...." & cr
        severity note;    
      wait until host_clk'event and host_clk = '0';
      host_addr(9)          <= '1';
      host_miim_sel         <= '0';
      host_opcode           <= "11";
      host_addr(8 downto 0) <= emac_config_add;
      wait until host_clk'event and host_clk = '0';
      -- set speed
      host_wr_data          <= "01000000000000000000000000000000";
      host_opcode           <= "01";
      wait until host_clk'event and host_clk = '0';
      current_speed <= "01";

      -- Wait for 100M monitor process to complete.
      wait until tx_monitor_finished_100M;

      -- Now change the speed to 10Mb/s and send the same 4 frames again
      -- this time in MII format.
      assert false
        report "Setting speed to 10Mb/s...." & cr
        severity note;
      wait until host_clk'event and host_clk = '0';
      host_addr(9)          <= '1';
      host_miim_sel         <= '0';
      host_opcode           <= "11";
      host_addr(8 downto 0) <= emac_config_add;
      wait until host_clk'event and host_clk = '0';
      -- set speed
      host_wr_data          <= "00000000000000000000000000000000";
      host_opcode           <= "01";
      wait until host_clk'event and host_clk = '0';
      current_speed <= "00";

      wait;

    end process p_management;

    p_stimulus : process
    variable current_col : natural := 0;  -- Column counter within frame
    variable stats_value : std_logic_vector(63 downto 0);
    begin

    wait until management_config_finished;

    ---------------------------------------------------------------------------
    -- Send four frames through the MAC and Design Example
    --      -- frame 0 = minimum length frame
    --      -- frame 1 = type frame
    --      -- frame 2 = errored frame
    --      -- frame 3 = padded frame
    ---------------------------------------------------------------------------
    assert false
      report "Sending four frames..." & cr 
      severity note;
    wait until gmii_rx_clk'event and gmii_rx_clk = '1';
	
    for i in frame_data'low to frame_data'high loop
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      -- Adding the preamble field
      for j in 0 to 7 loop
        gmii_rxd   <= "01010101" after dly;
        gmii_rx_dv <= '1' after dly;
        gmii_rx_er <= '0' after dly;
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      end loop;

      -- Adding the Start of Frame Delimiter (SFD)
      gmii_rxd   <= "11010101" after dly;
      gmii_rx_dv <= '1' after dly;
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';
	  
      current_col := 0;
      gmii_rxd     <= to_stdlogicvector(frame_data(i).columns(current_col).data) after dly;
      gmii_rx_dv   <= to_stdUlogic(frame_data(i).columns(current_col).valid) after dly;
      gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after dly;
      
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';
	  
      current_col := current_col + 1;
      -- loop over columns in frame.
      while frame_data(i).columns(current_col).valid /= '0' loop
        -- send one column of data
        gmii_rxd   <= to_stdlogicvector(frame_data(i).columns(current_col).data) after dly;
        gmii_rx_dv <= to_stdUlogic(frame_data(i).columns(current_col).valid) after dly;
        gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after dly;
        current_col := current_col + 1;
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
	    
	  end loop;

      -- Send the CRC.
      for j in 0 to 3 loop
         gmii_rxd   <= to_stdlogicvector(frame_data(i).rx_fcs(j).data) after dly;
         gmii_rx_dv <= to_stdUlogic(frame_data(i).rx_fcs(j).valid) after dly;
         gmii_rx_er <= to_stdUlogic(frame_data(i).rx_fcs(j).error) after dly;
         wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
      end loop;

      if (test_half_duplex = '1') then
        -- Extend to slot time
        if i = 0 then
          for j in 0 to 447 loop
            gmii_rxd   <= "00001111" after dly;
            gmii_rx_dv <= '0' after dly;
            gmii_rx_er <= '1' after dly;
            wait until gmii_rx_clk'event and gmii_rx_clk = '1';
          end loop;
        elsif i = 3 then
          gmii_rxd   <= (others => '0') after dly;
          gmii_rx_dv <= '0' after dly;
          gmii_rx_er <= '0' after dly;
          for j in 0 to 7 loop
            wait until gmii_rx_clk'event and gmii_rx_clk = '1';
          end loop;
        else
          for j in 0 to 11 loop
            gmii_rxd   <= "00001111" after dly;
            gmii_rx_dv <= '0' after dly;
            gmii_rx_er <= '1' after dly;
            wait until gmii_rx_clk'event and gmii_rx_clk = '1';
          end loop;
        end if;
      else
        -- Clear the data lines.
        gmii_rxd   <= (others => '0') after dly;
        gmii_rx_dv <=  '0' after dly;

        -- Adding the minimum Interframe gap for a receiver (8 idles)
        for j in 0 to 7 loop
          wait until gmii_rx_clk'event and gmii_rx_clk = '1';
        end loop;
      end if;

    end loop;  -- i

    -- Wait for 1G monitor process to complete.
    wait until tx_monitor_finished_1G;

    wait for 1 us;



    assert false
      report "Sending four frames..." & cr 
      severity note;
    wait until gmii_rx_clk'event and gmii_rx_clk = '1';
    
    for i in frame_data'low to frame_data'high loop
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      -- Adding the preamble field
      for j in 0 to 15 loop
        gmii_rxd   <= "00000101" after 30 ns;
        gmii_rx_dv <= '1' after 30 ns;
        gmii_rx_er <= '0' after 30 ns;
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      end loop;

      -- Adding the Start of Frame Delimiter (SFD)
      gmii_rxd   <= "00001101" after 30 ns;
      gmii_rx_dv <= '1' after 30 ns;
      gmii_rx_er <= '0' after 30 ns;
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      
      current_col := 0;
      gmii_rxd     <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(3 downto 0)) after 30 ns;
      gmii_rx_dv   <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 30 ns;
      gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 30 ns;
      
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      gmii_rxd     <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(7 downto 4)) after 30 ns;
      gmii_rx_dv   <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 30 ns;
      gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 30 ns;
      
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      current_col := current_col + 1;
      -- loop over columns in frame.
      while frame_data(i).columns(current_col).valid /= '0' loop
        -- send one column of data
        gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(3 downto 0)) after 30 ns;
        gmii_rx_dv <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 30 ns;
        gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 30 ns;

        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
        gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(7 downto 4)) after 30 ns;
        gmii_rx_dv <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 30 ns;
        gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 30 ns;
        
        current_col := current_col + 1;
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
        
      end loop;

      -- Send the CRC.
      for j in 0 to 3 loop
         gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).rx_fcs(j).data(3 downto 0)) after 30 ns;
         gmii_rx_dv <= to_stdUlogic(frame_data(i).rx_fcs(j).valid) after 30 ns;
         gmii_rx_er <= to_stdUlogic(frame_data(i).rx_fcs(j).error) after 30 ns;
         wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
      
         gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).rx_fcs(j).data(7 downto 4)) after 30 ns;
         gmii_rx_dv <= to_stdUlogic(frame_data(i).rx_fcs(j).valid) after 30 ns;
         gmii_rx_er <= to_stdUlogic(frame_data(i).rx_fcs(j).error) after 30 ns;
         wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
      
      end loop;

      -- Clear the data lines.
      gmii_rxd   <= (others => '0') after 30 ns;
      gmii_rx_dv <=  '0' after 30 ns;
      gmii_rx_er <=  '0' after 30 ns;

      -- Adding the minimum Interframe gap for a receiver (8 idles)
      for j in 0 to 7 loop
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      end loop;

    end loop;  -- i

    -- Wait for 100M monitor process to complete.
    wait until tx_monitor_finished_100M;

    wait for 1 us;

    assert false
      report "Sending four frames..." & cr 
      severity note;
    wait until gmii_rx_clk'event and gmii_rx_clk = '1';
    
    for i in frame_data'low to frame_data'high loop
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      -- Adding the preamble field
      for j in 0 to 15 loop
        gmii_rxd   <= "00000101" after 390 ns;
        gmii_rx_dv <= '1' after 390 ns;
        gmii_rx_er <= '0' after 390 ns;
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      end loop;

      -- Adding the Start of Frame Delimiter (SFD)
      gmii_rxd   <= "00001101" after 390 ns;
      gmii_rx_dv <= '1' after 390 ns;
      gmii_rx_er <= '0' after 390 ns;
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      
      current_col := 0;
      gmii_rxd     <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(3 downto 0)) after 390 ns;
      gmii_rx_dv   <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 390 ns;
      gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 390 ns;
      
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      gmii_rxd     <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(7 downto 4)) after 390 ns;
      gmii_rx_dv   <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 390 ns;
      gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 390 ns;
      
      wait until gmii_rx_clk'event and gmii_rx_clk = '1';

      current_col := current_col + 1;
      -- loop over columns in frame.
      while frame_data(i).columns(current_col).valid /= '0' loop
        -- send one column of data
        gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(3 downto 0)) after 390 ns;
        gmii_rx_dv <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 390 ns;
        gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 390 ns;

        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
        gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).columns(current_col).data(7 downto 4)) after 390 ns;
        gmii_rx_dv <= to_stdUlogic(frame_data(i).columns(current_col).valid) after 390 ns;
        gmii_rx_er   <= to_stdUlogic(frame_data(i).columns(current_col).error) after 390 ns;
        
        current_col := current_col + 1;
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
        
      end loop;

      -- Send the CRC.
      for j in 0 to 3 loop
         gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).rx_fcs(j).data(3 downto 0)) after 390 ns;
         gmii_rx_dv <= to_stdUlogic(frame_data(i).rx_fcs(j).valid) after 390 ns;
         gmii_rx_er <= to_stdUlogic(frame_data(i).rx_fcs(j).error) after 390 ns;
         wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
      
         gmii_rxd   <= "0000" & to_stdlogicvector(frame_data(i).rx_fcs(j).data(7 downto 4)) after 390 ns;
         gmii_rx_dv <= to_stdUlogic(frame_data(i).rx_fcs(j).valid) after 390 ns;
         gmii_rx_er <= to_stdUlogic(frame_data(i).rx_fcs(j).error) after 390 ns;
         wait until gmii_rx_clk'event and gmii_rx_clk = '1';  -- wait for next clock tick
      
      end loop;

      -- Clear the data lines.
      gmii_rxd   <= (others => '0') after 390 ns;
      gmii_rx_dv <=  '0' after 390 ns;
      gmii_rx_er <=  '0' after 390 ns;

      -- Adding the minimum Interframe gap for a receiver (8 idles)
      for j in 0 to 7 loop
        wait until gmii_rx_clk'event and gmii_rx_clk = '1';
      end loop;

    end loop;  -- i
    -- Wait for 100M monitor process to complete.
    wait until tx_monitor_finished_10M;


    rx_stimulus_finished <= true;

    -- Our work here is done
      assert false
	report "Simulation stopped"
	severity failure;
  end process p_stimulus;

  -----------------------------------------------------------------------------
  -- Monitor process. This process checks the data coming out of the transmitter
  -- to make sure that it matches that inserted into the receiver.
  -----------------------------------------------------------------------------
  p_monitor : process
    variable f                  : frame_typ;       -- temporary frame variable
    variable current_col        : natural   := 0;  -- Column counter
    variable current_frame      : natural   := 0;
  begin  -- process p_monitor
    
    ---------------------------------------------------------------------------
    -- Compare the transmitted frame to the received frames   
    --      -- frame 0 = minimum length frame
    --      -- frame 1 = type frame
    --      -- frame 2 = errored frame
    --      -- frame 3 = padded frame
	-- Repeated for all 3 speeds.
    ---------------------------------------------------------------------------
   
    -- first, get synced up with the TX clock
    wait until gmii_tx_clk'event and gmii_tx_clk = '1';
    wait until gmii_tx_clk'event and gmii_tx_clk = '1';
    
    -- loop over all the frames in the stimulus vector
    loop
      current_col        := 0;

      -- If the current frame had an error inserted then it would have been 
      -- dropped by the FIFO in the design example.  Therefore move 
      -- immediately on to the next frame.	   
      while frame_data(current_frame).bad_frame loop
        current_frame := current_frame + 1;
	    if current_frame = frame_data'high + 1 then
          exit;
        end if;
      end loop; 
      
      -- There are only 4 frames in this test.
      if current_frame = frame_data'high + 1 then
        exit;
      end if;
      
      -- Parse over the preamble field
      while gmii_tx_en /= '1' or gmii_txd = "01010101" loop
        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;
  
      -- Start comparing transmitted dat to received data
      assert false
        report "Comparing Transmitted Data Frames to Received Data Frames" & cr
        severity note;

      -- Parse over the Start of Frame Delimiter (SFD)
      if (gmii_txd /= "11010101") then
        assert false
          report "SFD not present" & cr
          severity error;
      end if;
      wait until gmii_tx_clk'event and gmii_tx_clk = '1';
  
      -- frame has started, loop over columns of frame
      while ((frame_data(current_frame).columns(current_col).valid)='1') loop         
          
          assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).columns(current_col).valid))
            report "gmii_tx_en incorrect" & cr
            severity error;
         
          if gmii_tx_en = '1' then

          -- The transmitted Destination Address was the Source Address of the injected frame
            if current_col < 6 then 
              assert (gmii_txd(7 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col+6).data(7 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;

          -- The transmitted Source Address was the Destination Address of the injected frame
            elsif current_col >= 6 and current_col < 12 then
              assert (gmii_txd(7 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col-6).data(7 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;   
                 
          -- for remainder of frame
            else
              assert (gmii_txd(7 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col).data(7 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
            end if;
        end if;
        -- wait for next column of data
        current_col        := current_col + 1;
        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;  -- while data valid

      -- Check the FCS
      -- Having checked all data columns, txd must contain FCS.
      for j in 0 to 3 loop
        assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).tx_fcs(j).valid))
          report "gmii_tx_en incorrect during FCS field"	& cr
          severity error;

        assert (gmii_txd = to_stdlogicvector(frame_data(current_frame).tx_fcs(j).data))
          report "gmii_txd incorrect during FCS field"	& cr
          severity error;

        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;  -- j

      -- move to the next frame
      if current_frame = frame_data'high then
        exit;
      else		  
        current_frame := current_frame + 1;
      end if;

    end loop;

    tx_monitor_finished_1G <= true;



    -- Now monitor the 100M frames
    -- loop over all the frames in the stimulus vector
    current_frame      := 0;
    loop
      current_col        := 0;

      -- If the current frame had an error inserted then it would have been 
      -- dropped by the FIFO in the design example.  Therefore move 
      -- immediately on to the next frame.	   
      while frame_data(current_frame).bad_frame loop
        current_frame := current_frame + 1;
	    if current_frame = frame_data'high + 1 then
          exit;
        end if;
      end loop; 
      
      -- There are only 4 frames in this test.
      if current_frame = frame_data'high + 1 then
        exit;
      end if;
      
      -- Parse over the preamble field
      while gmii_tx_en /= '1' or gmii_txd = "00000101" loop
        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;
  
      -- Start comparing transmitted dat to received data
      assert false
        report "Comparing Transmitted Data Frames to Received Data Frames" & cr
        severity note;

      -- Parse over the Start of Frame Delimiter (SFD)
      if (gmii_txd /= "00001101") then
        assert false
          report "SFD not present" & cr
          severity error;
      end if;
      wait until gmii_tx_clk'event and gmii_tx_clk = '1';
  
      -- frame has started, loop over columns of frame
      while ((frame_data(current_frame).columns(current_col).valid)='1') loop         
          
          assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).columns(current_col).valid))
            report "gmii_tx_en incorrect" & cr
            severity error;
         
          if gmii_tx_en = '1' then

          -- The transmitted Destination Address was the Source Address of the injected frame
            if current_col < 6 then 
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col+6).data(3 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
              wait until gmii_tx_clk'event and gmii_tx_clk = '1';
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col+6).data(7 downto 4)))
                report "gmii_txd incorrect"	& cr
                severity error;

          -- The transmitted Source Address was the Destination Address of the injected frame
            elsif current_col >= 6 and current_col < 12 then
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col-6).data(3 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
              wait until gmii_tx_clk'event and gmii_tx_clk = '1';
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col-6).data(7 downto 4)))
                report "gmii_txd incorrect"	& cr
                severity error;   
                 
          -- for remainder of frame
            else
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col).data(3 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
              wait until gmii_tx_clk'event and gmii_tx_clk = '1';
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col).data(7 downto 4)))
                report "gmii_txd incorrect"	& cr
                severity error;
            end if;
        end if;
        -- wait for next column of data
        current_col        := current_col + 1;
        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;  -- while data valid

      -- Check the FCS
      -- Having checked all data columns, txd must contain FCS.
      for j in 0 to 3 loop
        assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).tx_fcs(j).valid))
          report "gmii_tx_en incorrect during FCS field"	& cr
          severity error;

        assert (gmii_txd(3 downto 0) = to_stdlogicvector(frame_data(current_frame).tx_fcs(j).data(3 downto 0)))
          report "gmii_txd incorrect during FCS field"	& cr
          severity error;
        
		wait until gmii_tx_clk'event and gmii_tx_clk = '1';

        assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).tx_fcs(j).valid))
          report "gmii_tx_en incorrect during FCS field"	& cr
          severity error;

        assert (gmii_txd(3 downto 0) = to_stdlogicvector(frame_data(current_frame).tx_fcs(j).data(7 downto 4)))
          report "gmii_txd incorrect during FCS field"	& cr
          severity error;

        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;  -- j

      -- move to the next frame
      if current_frame = frame_data'high then
        exit;
      else		  
        current_frame := current_frame + 1;
      end if;

    end loop;

    tx_monitor_finished_100M <= true;

    -- Now monitor the 10M frames
    -- loop over all the frames in the stimulus vector
    current_frame      := 0;
    loop
      current_col        := 0;

      -- If the current frame had an error inserted then it would have been 
      -- dropped by the FIFO in the design example.  Therefore move 
      -- immediately on to the next frame.	   
      while frame_data(current_frame).bad_frame loop
        current_frame := current_frame + 1;
	    if current_frame = frame_data'high + 1 then
          exit;
        end if;
      end loop; 
      
      -- There are only 4 frames in this test.
      if current_frame = frame_data'high + 1 then
        exit;
      end if;
      
      -- Parse over the preamble field
      while gmii_tx_en /= '1' or gmii_txd = "00000101" loop
        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;
  
      -- Start comparing transmitted dat to received data
      assert false
        report "Comparing Transmitted Data Frames to Received Data Frames" & cr
        severity note;

      -- Parse over the Start of Frame Delimiter (SFD)
      if (gmii_txd /= "00001101") then
        assert false
          report "SFD not present" & cr
          severity error;
      end if;
      wait until gmii_tx_clk'event and gmii_tx_clk = '1';
  
      -- frame has started, loop over columns of frame
      while ((frame_data(current_frame).columns(current_col).valid)='1') loop         
          
          assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).columns(current_col).valid))
            report "gmii_tx_en incorrect" & cr
            severity error;
         
          if gmii_tx_en = '1' then

          -- The transmitted Destination Address was the Source Address of the injected frame
            if current_col < 6 then 
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col+6).data(3 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
              wait until gmii_tx_clk'event and gmii_tx_clk = '1';
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col+6).data(7 downto 4)))
                report "gmii_txd incorrect"	& cr
                severity error;

          -- The transmitted Source Address was the Destination Address of the injected frame
            elsif current_col >= 6 and current_col < 12 then
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col-6).data(3 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
              wait until gmii_tx_clk'event and gmii_tx_clk = '1';
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col-6).data(7 downto 4)))
                report "gmii_txd incorrect"	& cr
                severity error;   
                 
          -- for remainder of frame
            else
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col).data(3 downto 0)))
                report "gmii_txd incorrect"	& cr
                severity error;
              wait until gmii_tx_clk'event and gmii_tx_clk = '1';
              assert (gmii_txd(3 downto 0) =
                    to_stdlogicvector(frame_data(current_frame).columns(current_col).data(7 downto 4)))
                report "gmii_txd incorrect"	& cr
                severity error;
            end if;
        end if;
        -- wait for next column of data
        current_col        := current_col + 1;
        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;  -- while data valid

      -- Check the FCS
      -- Having checked all data columns, txd must contain FCS.
      for j in 0 to 3 loop
        assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).tx_fcs(j).valid))
          report "gmii_tx_en incorrect during FCS field"	& cr
          severity error;

        assert (gmii_txd(3 downto 0) = to_stdlogicvector(frame_data(current_frame).tx_fcs(j).data(3 downto 0)))
          report "gmii_txd incorrect during FCS field"	& cr
          severity error;
        
		wait until gmii_tx_clk'event and gmii_tx_clk = '1';

        assert (gmii_tx_en = to_stdulogic(frame_data(current_frame).tx_fcs(j).valid))
          report "gmii_tx_en incorrect during FCS field"	& cr
          severity error;

        assert (gmii_txd(3 downto 0) = to_stdlogicvector(frame_data(current_frame).tx_fcs(j).data(7 downto 4)))
          report "gmii_txd incorrect during FCS field"	& cr
          severity error;

        wait until gmii_tx_clk'event and gmii_tx_clk = '1';
      end loop;  -- j

      -- move to the next frame
      if current_frame = frame_data'high then
        exit;
      else		  
        current_frame := current_frame + 1;
      end if;

    end loop;

    tx_monitor_finished_10M <= true;

    
    wait;
  end process p_monitor;
  
end behav;

