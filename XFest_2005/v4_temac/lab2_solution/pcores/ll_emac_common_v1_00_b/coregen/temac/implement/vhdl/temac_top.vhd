------------------------------------------------------------------------
-- $Revision: 1.2.2.4 $ $Date: 2004/08/25 14:55:21 $
------------------------------------------------------------------------
-- File       : temac_top.vhd  
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2003 Xilinx Inc.
------------------------------------------------------------------------
-- Description: This is the top level vhdl wrapper for the Tri-Mode  
--              Ethernet MAC core and for the design example provided
--              with it.
--           
--              This design example connects directly to the client 
--              interface of the Tri-Mode Ethernet MAC core.  Frames
--              received by the MAC are passed out of the MAC receiver
--              client interface and passed into the design example.
--              The design example provides a MAC client loopback 
--              function so that frames which are received without error
--              will be looped back to the MAC transmitter client 
--              interface and transmitted back to the link partner. 
--              
--              This wrapper also instantiates IOB flip-flops and input/
--              output buffers on the PHY side interface of the MAC
--
--              This wrapper for the Tri-Mode Ethernet MAC core and its
--              design example can be synthesised, and if placed on a  
--              suitable board, could be connected to test equipment to
--              provide a basic proof of function for the core.
--
--
--
--    -----------------------------------------------------------
--    |                                                          |
--    |                   TOP LEVEL WRAPPER                      |
--    |                                                          |
--    |   ---------------------       -----------------------    |
--    |   |  CLIENT LOOPBACK  |       |  TRI MODE           |    |
--    |   |  DESIGN EXAMPLE   |       |  ETHERNET MAC       |    |
--    |   |                   |       |  CORE               |    |
--    |   |                   |       |                     |    |
--    |   |          -------->|------>| Tx              Tx  |--------->   	    
--    |   |          |        |       | client          PHY |    |    
--    |   |          |        |       | I/F             I/F |    |
--    |   |          |        |       |                     |    | GMII/MII
--    |   |          |        |       |                     |    | 
--    |   |          |        |       |                     |    | 
--    |   |          |        |       | Rx              Rx  |    |
--    |   |          |        |       | client          PHY |    |   
--    |   |          ---------|<------| I/F             I/F |<---------
--    |   |                   |       |                     |    |
--    |   ---------------------       -----------------------    |
--    |                                                          |
--    ------------------------------------------------------------



library unisim;
use unisim.vcomponents.all;

library ieee;
use ieee.std_logic_1164.all;


------------------------------------------------------------------------
-- The entity declaration for the top level wrapper.
------------------------------------------------------------------------

entity temac_top is
    port(
      -- asynchronous reset     
      reset                : in  std_logic;   
      ------------------------------------------------------------------
      -- Client Receiver Interface
      ------------------------------------------------------------------
      rx_clk               : out std_logic;
      rx_statistics_vector : out std_logic_vector(26 downto 0);
      rx_statistics_valid  : out std_logic;
      ------------------------------------------------------------------
      -- Client Transmitter Interface
      ------------------------------------------------------------------
      tx_clk               : out std_logic;    
      tx_ifg_delay         : in  std_logic_vector(7 downto 0);
      tx_statistics_vector : out std_logic_vector(31 downto 0);
      tx_statistics_valid  : out std_logic;
      ------------------------------------------------------------------
      -- MAC Control Interface
      ------------------------------------------------------------------
      pause_req            : in  std_logic;    
      pause_val            : in  std_logic_vector(15 downto 0); 
      ------------------------------------------------------------------
      -- GMII Interface
      ------------------------------------------------------------------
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
      ------------------------------------------------------------------
      -- MDIO Interface
      ------------------------------------------------------------------
      mdio_in              : in  std_logic;    
      mdio_out             : out std_logic;    
      mdio_tri             : out std_logic;    
      mdc                  : out std_logic;    
      ------------------------------------------------------------------
      -- Host Interface
      ------------------------------------------------------------------
      host_clk             : in  std_logic;   
      host_opcode          : in  std_logic_vector(1 downto 0);  
      host_addr            : in  std_logic_vector(9 downto 0); 
      host_wr_data         : in  std_logic_vector(31 downto 0);  
      host_req             : in  std_logic;   
      host_miim_sel        : in  std_logic;  
      host_rd_data         : out std_logic_vector(31 downto 0);  
      host_miim_rdy        : out std_logic

      );
end temac_top;


architecture wrapper of temac_top is


  ----------------------------------------------------------------------
  -- Component Declaration for TRIMAC (the Tri-Mode EMAC core).
  ----------------------------------------------------------------------
  component temac
    port(
      reset                       : in std_logic;

      emacphytxd                  : out std_logic_vector(7 downto 0);
      emacphytxen                 : out std_logic;
      emacphytxer                 : out std_logic;
      phyemaccrs                  : in std_logic;
      phyemaccol                  : in std_logic;
      phyemacrxd                  : in std_logic_vector(7 downto 0);
      phyemacrxdv                 : in std_logic;
      phyemacrxer                 : in std_logic;
      emacphymclkout              : out std_logic;
      emacphymdtri                : out std_logic;
      emacphymdout                : out std_logic;
      phyemacmdin                 : in std_logic;
      
      clientemactxd               : in std_logic_vector(7 downto 0);
      clientemactxdvld            : in std_logic;
      emacclienttxack             : out std_logic;
      clientemactxunderrun        : in std_logic;
      emacclienttxcollision       : out std_logic;
      emacclienttxretransmit      : out std_logic;
      clientemactxifgdelay        : in std_logic_vector(7 downto 0);
      clientemacpausereq          : in std_logic;
      clientemacpauseval          : in std_logic_vector(15 downto 0);

      emacclientrxd               : out std_logic_vector(7 downto 0);
      emacclientrxdvld            : out std_logic;
      emacclientrxgoodframe       : out std_logic;
      emacclientrxbadframe        : out std_logic;
       
      emacclienttxstats           : out std_logic_vector(31 downto 0);
      emacclienttxstatsvld        : out std_logic;

      emacclientrxstats           : out std_logic_vector(26 downto 0);
      emacclientrxstatsvld        : out std_logic;
      tieemacunicastaddr          : in std_logic_vector(47 downto 0);
       
      txcoreclk                   : in  std_logic;
      rxcoreclk                   : in  std_logic;
      txgmiimiiclk                : in  std_logic;
      rxgmiimiiclk                : in  std_logic;
      speedis100                  : out std_logic;
      speedis10100                : out std_logic;      
       
      hostclk                     : in std_logic;
      hostopcode                  : in std_logic_vector(1 downto 0);
      hostreq                     : in std_logic;
      hostmiimsel                 : in std_logic;
      hostaddr                    : in std_logic_vector(9 downto 0);
      hostwrdata                  : in std_logic_vector(31 downto 0);
      hostmiimrdy                 : out std_logic;
      hostrddata                  : out std_logic_vector(31 downto 0);

      corehassgmii                : in  std_logic
      );
   end component;


  ----------------------------------------------------------------------
  -- Component Declaration for the client side loopback design example
  ----------------------------------------------------------------------
   component client_loopback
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
   end component;

   component clk_gen 
    port (
      RESET               : in  std_logic;
      SPEED_IS_10_100     : in  std_logic;
      SPEED_IS_100        : in  std_logic;
      RX_CLK              : in  std_logic;
      CLK                 : in  std_logic;   
      MII_TX_CLK          : in  std_logic;
      RX_CORE_CLK         : out std_logic;
      RX_GMII_MII_CLK     : out std_logic;
      TX_GMII_MII_CLK     : out std_logic; 
      TX_CORE_CLK         : out std_logic 
    );
   end component;
  
  ----------------------------------------------------------------------
  -- internal signals used in this top level wrapper.
  ----------------------------------------------------------------------
  signal gnd                  : std_logic;                         -- Logic 0.
  signal vcc                  : std_logic;                         -- Logic 1.

  signal host_clk_ibufg       : std_logic;                         -- host_clk routed through an IBUFG.
  signal host_clk_bufg        : std_logic;                         -- host_clk_ibufg routed through a BUFG.
  signal gtx_clk_ibufg        : std_logic;                         -- gtx_clk routed through an IBUFG.
  signal gtx_clk_bufg         : std_logic;                         -- gtx_clk_ibufg routed through a BUFG.
  signal gmii_tx_clk_int      : std_logic;                         -- Internal gmii_tx_clk 
  signal not_gmii_tx_clk_int  : std_logic;                         -- gmii_tx_clk_int routed through an inverter.
  signal gmii_tx_clk_obuf     : std_logic;                         -- Internal GMII_TX_CLK routed to OBUF
  
  signal gmii_tx_en_int       : std_logic;                         -- Internal gmii_tx_en signal. 
  signal gmii_tx_er_int       : std_logic;                         -- Internal gmii_tx_er signal.
  signal gmii_txd_int         : std_logic_vector(7 downto 0);      -- Internal gmii_txd signal.
  signal gmii_tx_en_reg       : std_logic;                         -- gmii_tx_en registered in IOBs. 
  signal gmii_tx_er_reg       : std_logic;                         -- gmii_tx_er registered in IOBs.  
  signal gmii_txd_reg         : std_logic_vector(7 downto 0);      -- gmii_txd registered in IOBs. 
  
  signal gmii_rx_clk_ibufg    : std_logic;                         -- gmii_rx_clk routed through an IBUFG.
  signal gmii_rx_clk_bufg     : std_logic;                         -- gmii_rx_clk_ibufg routed through a BUFG


  
  signal gmii_rx_dv_ibuf      : std_logic;                         -- gmii_rx_dv routed through an IBUF. 
  signal gmii_rx_er_ibuf      : std_logic;                         -- gmii_rx_er routed through an IBUF.
  signal gmii_rxd_ibuf        : std_logic_vector(7 downto 0);      -- gmii_rxd routed through an IBUF.
  signal gmii_rx_dv_reg       : std_logic;                         -- gmii_rx_dv_ibuf registered in IOBs. 
  signal gmii_rx_er_reg       : std_logic;                         -- gmii_rx_er_ibuf registered in IOBs.  
  signal gmii_rxd_reg         : std_logic_vector(7 downto 0);      -- gmii_rxd_ibuf registered in IOBs. 
  signal reset_int                : std_logic;                     -- Internal reset signal.   
  signal rx_clk_int               : std_logic;                     -- Internal receiver core clock signal.
  signal rx_good_frame_int        : std_logic;                     -- rx_good_frame signal routed from MAC to client loopback design example.
  signal rx_bad_frame_int         : std_logic;                     -- rx_bad_frame signal routed from MAC to client loopback design example.
  signal rx_data_int              : std_logic_vector(7 downto 0);  -- rx_data signal routed from MAC to client loopback design example.
  signal rx_data_valid_int        : std_logic;                     -- rx_data_valid signal routed from MAC to client loopback design example.
  signal rx_statistics_vector_int : std_logic_vector(26 downto 0); -- Internal rx_statistics_vector signal.
  signal rx_statistics_valid_int  : std_logic;                     -- Internal rx_statistics_valid signal.
  signal tx_clk_int               : std_logic;                     -- Internal transmitter core clock signal.
  signal tx_data_int              : std_logic_vector(7 downto 0);  -- tx_data signal routed from client loopback design example to MAC core.
  signal tx_data_valid_int        : std_logic;                     -- tx_data_valid signal routed from client loopback design example to MAC core.
  signal tx_underrun_int          : std_logic;                     -- tx_underrun signal routed from client loopback design example to MAC core.
  signal tx_ack_int               : std_logic;                     -- tx_ack signal routed from client loopback design example to MAC core.
  signal tx_ifg_delay_int         : std_logic_vector(7 downto 0);  -- Internal tx_ifg_delay signal.
  signal tx_statistics_vector_int : std_logic_vector(31 downto 0); -- Internal tx_statistics_vector signal.
  signal tx_statistics_valid_int  : std_logic;                     -- Internal tx_statistics_valid signal.
  signal tx_collision_int         : std_logic;                     -- Internal tx_collision signal.
  signal tx_retransmit_int        : std_logic;                     -- Internal tx_retransmit signal.
  signal pause_req_int            : std_logic;                     -- Internal pause_req signal.
  signal pause_val_int            : std_logic_vector(15 downto 0); -- Internal pause_val signal.
																   
  signal rx_statistics_valid_reg  : std_logic;                     -- rx_statistics_vector_int registered in IOBs.
  signal rx_statistics_vector_reg : std_logic_vector(26 downto 0); -- rx_statistics_valid_int registered in an IOB.
  signal tx_statistics_valid_reg  : std_logic;                     -- tx_statistics_vector_int registered in IOBs.
  signal tx_statistics_vector_reg : std_logic_vector(31 downto 0); -- tx_statistics_valid_int registered in an IOB.

  signal mdio_in_int              : std_logic;                     -- Internal mdio_in signal.    
  signal mdio_out_int             : std_logic;                     -- Internal mdio_out signal.    
  signal mdio_tri_int             : std_logic;                     -- Internal mdio_tri signal.
  signal mdc_int                  : std_logic;                     -- Internal mdc signal.
  signal host_clk_int             : std_logic;                     -- Internal host_clk signal.
  signal host_opcode_int          : std_logic_vector(1 downto 0);  -- Internal host_opcode signal.
  signal host_addr_int            : std_logic_vector(9 downto 0);  -- Internal host_addr signal.
  signal host_wr_data_int         : std_logic_vector(31 downto 0); -- Internal host_wr_data signal.
  signal host_req_int             : std_logic;                     -- Internal host_req signal. 
  signal host_miim_sel_int        : std_logic;                     -- Internal host_miim_sel signal.
  signal host_rd_data_int         : std_logic_vector(31 downto 0); -- Internal host_rd_data signal. 
  signal host_miim_rdy_int        : std_logic;                     -- Internal host_miim_rdy signal.

  signal speedis100_int           : std_logic;                     -- Asserted when speed is 100Mb/s.
  signal speedis10100_int         : std_logic;                     -- Asserted when speed is 10Mb/s or 100Mb/s.
  signal rx_gmii_mii_clk_int      : std_logic;                     -- Internal receive gmii/mii clock signal.
  signal tx_gmii_mii_clk_int      : std_logic;                     -- Internal transmit gmii/mii clock signal.
  signal mii_tx_clk_ibufg         : std_logic;                     -- mii_tx_clk routed through an IBUFG.
  signal mii_tx_clk_bufg          : std_logic;                     -- mii_tx_clk_ibufg routed through a BUFG.

  signal gmii_col_int     : std_logic;                             -- Collision signal from the gmii/mii routed through an IBUF.
  signal gmii_crs_int     : std_logic;                             -- Carrier Sense signal from the gmii/mii routed through an IBUF.

  signal unicast_address_int  : std_logic_vector(47 downto 0);     -- Unicast Address for the address filter routed through IBUFs.

  attribute max_fanout : integer;
  attribute max_fanout of rx_clk_int : signal is 1000;

  attribute keep : string;
  attribute keep of tx_data_int       : signal is "true";
  attribute keep of tx_data_valid_int : signal is "true";
  attribute keep of tx_underrun_int   : signal is "true";
  
begin


  gnd <= '0';              -- Logic 0.
  vcc <= '1';              -- Logic 1.

  -----------------------------------------------------------------------------
  -- Clock generation circuit. These circuits produce the clocks for 
  -- 10/100/1000 operation.
  -----------------------------------------------------------------------------
  clock_inst : clk_gen 
    port map (
      RESET               => reset_int,
      SPEED_IS_10_100     => speedis10100_int,
      SPEED_IS_100        => speedis100_int,
      RX_CLK              => gmii_rx_clk_bufg,
      CLK                 => gtx_clk_ibufg,
      MII_TX_CLK          => mii_tx_clk_ibufg,
      RX_CORE_CLK         => rx_clk_int,
      RX_GMII_MII_CLK     => rx_gmii_mii_clk_int,
      TX_GMII_MII_CLK     => tx_gmii_mii_clk_int,    
      TX_CORE_CLK         => tx_clk_int
  );

  
  gmii_tx_clk_int <= tx_gmii_mii_clk_int;


  ----------------------------------------------------------------------
  -- HOST Clock Management
  ----------------------------------------------------------------------
  -- the following instance of a clock buffer should be added if one is not
  -- provided elsewhere in your design. Remember to add the signal declarations
  -- and rename the signal in the core port map.
  ibufg_host_clk : IBUFG port map (I => host_clk,          O => host_clk_ibufg);
  bufg_host_clk  : BUFG  port map (I => host_clk_ibufg,    O => host_clk_bufg);

  ----------------------------------------------------------------------
  -- gtx_clk Clock Management
  ----------------------------------------------------------------------

   -- route gtx_clk through an IBUFG
   ibufg_gtx_clk     : IBUFG port map (I => gtx_clk,           O => gtx_clk_ibufg);

  ----------------------------------------------------------------------
  -- GMII Transmitter Clock Management : drive gmii_tx_clk through IOB 
  -- onto GMII interface
  ----------------------------------------------------------------------

   -- gmii_tx_clk_int is inverted.  This inversion will take place 
   -- locally in IOBs.
   invert_gmii_tx_clk_int : INV port map(I => gmii_tx_clk_int, O => not_gmii_tx_clk_int);


   -- Instantiate a DDR output register.  This is a good way to drive 
   -- GMII_TX_CLK since the clock-to-PAD delay will be the same as that 
   -- for data driven from IOB Ouput flip-flops eg gmii_rxd[7:0].  This is set 
   -- to produce an inverted clock w.r.t. gmii_tx_clk_int so that 
   -- the rising edge is centralised within the 
   -- gmii_rxd[7:0] valid window.
      gmii_tx_clk_ddr_iob: FDDRRSE
      port map (
         Q               => gmii_tx_clk_obuf, 
         D0              => gnd,
         D1              => vcc,
         C0              => gmii_tx_clk_int,
         C1              => not_gmii_tx_clk_int, 
         CE              => vcc, 
         R               => gnd, 
         S               => gnd 
      );

   --  drive clock through Output Buffers and onto PADS.
   drive_gmii_tx_clk: OBUF port map (I => gmii_tx_clk_obuf, O => gmii_tx_clk);
  ----------------------------------------------------------------------
  -- GMII Transmitter Logic : drive TX signals through IOBs onto GMII interface
  ----------------------------------------------------------------------
  -- Infer IOB Output flip-flops.
  reg_gmii_tx_out : process (gmii_tx_clk_int, reset_int)
  begin
    if reset_int = '1' then
      gmii_tx_en_reg <= '0';
      gmii_tx_er_reg <= '0';
      gmii_txd_reg   <= (others => '0');

    elsif gmii_tx_clk_int'event and gmii_tx_clk_int = '1' then
      gmii_tx_en_reg <= gmii_tx_en_int;
      gmii_tx_er_reg <= gmii_tx_er_int;
      gmii_txd_reg   <= gmii_txd_int;

    end if;
  end process reg_gmii_tx_out;


  --  drive GMII Tx signals through Output Buffers and onto PADS.
  drive_gmii_tx_en  : OBUF port map (I => gmii_tx_en_reg, O => gmii_tx_en);
  drive_gmii_tx_er   : OBUF port map (I => gmii_tx_er_reg, O => gmii_tx_er);

  drive_gmii_col   : IBUF port map (I => gmii_col, O => gmii_col_int);
  drive_gmii_crs   : IBUF port map (I => gmii_crs, O => gmii_crs_int);

  txdata_bus: for I in 7 downto 0 generate
    drive_gmii_txd : OBUF port map (I => gmii_txd_reg(I), O => gmii_txd(I));
  end generate;


  ----------------------------------------------------------------------
  -- GMII Receiver Clock Management : receive RX_CLK through IOBs 
  -- from GMII interface
  ----------------------------------------------------------------------

   -- Route gmii_rx_clk through an IBUFG
   ibufg_gmii_rx_clk : IBUFG port map (I => gmii_rx_clk,       O => gmii_rx_clk_ibufg);

   -- Route gmii_rx_clk_ibufg through a BUFG and onto global clock routing
   bufg_gmii_rx_clk : BUFG port map (I => gmii_rx_clk_ibufg, O => gmii_rx_clk_bufg);
   
    
   ibufg_mii_tx_clk  : IBUF port map (I => mii_tx_clk,        O => mii_tx_clk_ibufg);


  ----------------------------------------------------------------------
  -- GMII Receiver Logic : receive RX signals through IOBs from GMII interface
  ----------------------------------------------------------------------
   
  --  Drive input GMII Rx signals from PADS through Input Buffers. 
  drive_gmii_rx_dv: IBUF port map (I => gmii_rx_dv, O => gmii_rx_dv_ibuf);  
  drive_gmii_rx_er: IBUF port map (I => gmii_rx_er, O => gmii_rx_er_ibuf);

  rxdata_bus: for I in 7 downto 0 generate
    drive_gmii_rxd: IBUF port map (I => gmii_rxd(I), O => gmii_rxd_ibuf(I));
  end generate;

  -- Infer IOB Input flip-flops.
  reg_gmii_rx_in : process (rx_gmii_mii_clk_int, reset_int)
  begin
    if reset_int = '1' then
       gmii_rx_dv_reg <= '0';
       gmii_rx_er_reg <= '0';
       gmii_rxd_reg   <= (others => '0');

    elsif rx_gmii_mii_clk_int'event and rx_gmii_mii_clk_int = '1' then
       gmii_rx_dv_reg <= gmii_rx_dv_ibuf;
       gmii_rx_er_reg <= gmii_rx_er_ibuf;
       gmii_rxd_reg   <= gmii_rxd_ibuf;

    end if;
  end process reg_gmii_rx_in;

  
  ----------------------------------------------------------------------
  -- MDIO interface 
  ----------------------------------------------------------------------
   
  -- This example keeps the mdio_in, mdio_out, mdio_tri signals as
  -- separate connections: these could be connected to an external
  -- Tri-state buffer.  Alternatively they could be connected to a 
  -- Tri-state buffer in a Xilinx IOB and an appropriate SelectIO
  -- standard chosen.

   mdio_in_i : IBUF port map (I => mdio_in, O=> mdio_in_int);

   mdio_out_o : OBUF port map (I => mdio_out_int, O => mdio_out);

   mdio_tri_o : OBUF port map (I => mdio_tri_int, O => mdio_tri);

   mdc_o : OBUF port map (I => mdc_int, O => mdc);

  ----------------------------------------------------------------------
  -- Instantiate the TRIMAC core
  ----------------------------------------------------------------------
  trimac_core : temac
    port map (
      reset                       => reset_int,

      emacphytxd                  => gmii_txd_int,
      emacphytxen                 => gmii_tx_en_int,
      emacphytxer                 => gmii_tx_er_int,
      phyemaccrs                  => gmii_crs_int,
      phyemaccol                  => gmii_col_int,
      phyemacrxd                  => gmii_rxd_reg,
      phyemacrxdv                 => gmii_rx_dv_reg,
      phyemacrxer                 => gmii_rx_er_reg,
      emacphymclkout              => mdc_int,
      emacphymdtri                => mdio_tri_int,
      emacphymdout                => mdio_out_int,
      phyemacmdin                 => mdio_in_int,
      
      clientemactxd               => tx_data_int,
      clientemactxdvld            => tx_data_valid_int,
      emacclienttxack             => tx_ack_int,
      clientemactxunderrun        => tx_underrun_int,
      emacclienttxcollision       => tx_collision_int,
      emacclienttxretransmit      => tx_retransmit_int,
      clientemactxifgdelay        => tx_ifg_delay_int,
      clientemacpausereq          => pause_req_int,
      clientemacpauseval          => pause_val_int,

      emacclientrxd               => rx_data_int,
      emacclientrxdvld            => rx_data_valid_int,
      emacclientrxgoodframe       => rx_good_frame_int,
      emacclientrxbadframe        => rx_bad_frame_int,
       
      emacclienttxstats           => tx_statistics_vector_int,
      emacclienttxstatsvld        => tx_statistics_valid_int,

      emacclientrxstats           => rx_statistics_vector_int,
      emacclientrxstatsvld        => rx_statistics_valid_int,
      tieemacunicastaddr          => unicast_address_int,
       
      txcoreclk                   => tx_clk_int,
      rxcoreclk                   => rx_clk_int,
      txgmiimiiclk                => tx_gmii_mii_clk_int,
      rxgmiimiiclk                => rx_gmii_mii_clk_int,
      speedis100                  => speedis100_int,
      speedis10100                => speedis10100_int,      
       
      hostclk                     => host_clk_bufg,
      hostopcode                  => host_opcode_int,
      hostreq                     => host_req_int,
      hostmiimsel                 => host_miim_sel_int,
      hostaddr                    => host_addr_int,
      hostwrdata                  => host_wr_data_int,
      hostmiimrdy                 => host_miim_rdy_int,
      hostrddata                  => host_rd_data_int,

      corehassgmii                => gnd
      );

  ----------------------------------------------------------------------
  -- Instantiate the client side loopback design example
  ----------------------------------------------------------------------
  design_example : client_loopback
    port map (
      reset                => reset_int,
      tx_data              => tx_data_int,
      tx_data_valid        => tx_data_valid_int,
      tx_underrun          => tx_underrun_int,
      tx_ack               => tx_ack_int,
      tx_clk               => tx_clk_int,
      rx_data              => rx_data_int,
      rx_data_valid        => rx_data_valid_int,
      rx_good_frame        => rx_good_frame_int,
      rx_bad_frame         => rx_bad_frame_int,
      rx_clk               => rx_clk_int,
      tx_collision         => tx_collision_int,
      tx_retransmit        => tx_retransmit_int);

  ----------------------------------------------------------------------
  -- The following logic deals with the remaining client connections 
  -- to the core.  These are designed to be internal connections within 
  -- the FPGA fabric.  IOB's are placed on these only for the purpose of
  -- allowing the core and design example to be implemented in an FPGA 
  -- device and simulated using the demonstration testbench provided.
  -- 
  -- These remaining client connections can be summarised as:
  --    * Transmitter and Receiver Statistic Vectors
  --    * Management Interface (or Configuration Vector)
  --    * Flow Control interface
  ----------------------------------------------------------------------


   reset_i : IBUF port map (I => reset, O => reset_int);
                         
   rx_clk_o : OBUF port map (I => rx_clk_int, O => rx_clk);   
          
   -- register the Rx statistic vector to allow the usage of IOB registers
   register_rx_statistics : process(reset_int, rx_clk_int)
   begin
     if (reset_int = '1') then
       rx_statistics_valid_reg <= '0';
       rx_statistics_vector_reg <= (others => '0');
     elsif (rx_clk_int'event and rx_clk_int = '1') then
       rx_statistics_valid_reg <= rx_statistics_valid_int;
       rx_statistics_vector_reg <= rx_statistics_vector_int;
     end if;
   end process;
   
   rx_statistics_bus: for I in 26 downto 0 generate
      rx_statistics_vector_o : OBUF port map (I => rx_statistics_vector_reg(I), O => rx_statistics_vector(I));
   end generate;    
                 
   rx_statistics_valid_o : OBUF port map (I => rx_statistics_valid_reg, O => rx_statistics_valid); 

   tx_clk_o : OBUF port map (I => tx_clk_int, O => tx_clk);  
         
   tx_ifg_bus: for I in 7 downto 0 generate
      tx_ifg_delay_i : IBUF port map (I => tx_ifg_delay(I), O => tx_ifg_delay_int(I));        
   end generate;
          
   -- register the Rx statistic vector to allow the usage of IOB registers
   register_tx_statistics : process(reset_int, tx_clk_int)
   begin
     if (reset_int = '1') then
       tx_statistics_valid_reg <= '0';
       tx_statistics_vector_reg <= (others => '0');
     elsif (tx_clk_int'event and tx_clk_int = '1') then
       tx_statistics_valid_reg <= tx_statistics_valid_int;
       tx_statistics_vector_reg <= tx_statistics_vector_int;
     end if;
   end process;                  

   tx_statistics_bus: for I in 31 downto 0 generate
      tx_statistics_vector_o : OBUF port map (I => tx_statistics_vector_reg(I), O => tx_statistics_vector(I));
   end generate;                  

   tx_statistics_valid_o : OBUF port map (I => tx_statistics_valid_reg, O => tx_statistics_valid); 
    
   pause_req_i : IBUF port map (I => pause_req, O => pause_req_int);  
            
   pause_val_bus: for I in 15 downto 0 generate
      pause_val_i : IBUF port map (I => pause_val(I), O => pause_val_int(I));           
   end generate;                  

   host_opcode_bus: for I in 1 downto 0 generate
      host_opcode_i : IBUF port map (I => host_opcode(I), O => host_opcode_int(I));
   end generate;  
     
   host_addr_bus: for I in 9 downto 0 generate
      host_addr_i : IBUF port map (I => host_addr(I), O => host_addr_int(I));
   end generate; 
      
   host_wr_bus: for I in 31 downto 0 generate
      host_wr_data_i : IBUF port map (I => host_wr_data(I), O => host_wr_data_int(I));
   end generate;    

   host_req_i : IBUF port map (I => host_req, O => host_req_int);

   host_miim_sel_i : IBUF port map (I => host_miim_sel, O => host_miim_sel_int);

   host_rd_bus: for I in 31 downto 0 generate
      host_rd_data_o : OBUF port map (I => host_rd_data_int(I), O => host_rd_data(I));
   end generate;    

   host_miim_rdy_o : OBUF port map (I => host_miim_rdy_int, O => host_miim_rdy);
   uniipgen : for i in	0 to 47 generate
     uaipgen : IBUF port map (I => unicast_address(i), O => unicast_address_int(i));
   end generate;


  
end wrapper;
