//------------------------------------------------------------------------
//-- $Revision: 1.2.2.4 $ $Date: 2004/08/25 14:55:21 $
//------------------------------------------------------------------------
//-- File       : temac_top.v  
//-- Author     : Xilinx Inc.
//------------------------------------------------------------------------
//-- Copyright (c) 2003 Xilinx Inc.
//------------------------------------------------------------------------
//-- Description: This is the top level verilog wrapper for the Tri-Mode  
//--              Ethernet MAC core and for the design example provided
//--              with it.
//--           
//--              This design example connects directly to the client 
//--              interface of the Tri-Mode Ethernet MAC core.  Frames
//--              received by the MAC are passed out of the MAC receiver
//--              client interface and passed into the design example.
//--              The design example provides a MAC client loopback 
//--              function so that frames which are received without error
//--              will be looped back to the MAC transmitter client 
//--              interface and transmitted back to the link partner. 
//--              
//--              This wrapper also instantiates IOB flip-flops and input/
//--              output buffers on the PHY side interface of the MAC
//--
//--              This wrapper for the Tri-Mode Ethernet MAC core and its
//--              design example can be synthesised, and if placed on a  
//--              suitable board, could be connected to test equipment to
//--              provide a basic proof of function for the core.
//--
//--
//--
//--    -----------------------------------------------------------
//--    |                                                          |
//--    |                   TOP LEVEL WRAPPER                      |
//--    |                                                          |
//--    |   ---------------------       -----------------------    |
//--    |   |  CLIENT LOOPBACK  |       |  TRI MODE           |    |
//--    |   |  DESIGN EXAMPLE   |       |  ETHERNET MAC       |    |
//--    |   |                   |       |  CORE               |    |
//--    |   |                   |       |                     |    |
//--    |   |          -------->|------>| Tx              Tx  |--------->   	    
//--    |   |          |        |       | client          PHY |    |    
//--    |   |          |        |       | I/F             I/F |    |
//--    |   |          |        |       |                     |    | GMII/MII
//--    |   |          |        |       |                     |    |
//--    |   |          |        |       |                     |    |
//--    |   |          |        |       | Rx              Rx  |    |
//--    |   |          |        |       | client          PHY |    |   
//--    |   |          ---------|<------| I/F             I/F |<---------
//--    |   |                   |       |                     |    |
//--    |   ---------------------       -----------------------    |
//--    |                                                          |
//--    ------------------------------------------------------------



module temac_top
    ( //-- asynchronous reset     
      reset,   
      //------------------------------------------------------------------
      //-- Client Receiver Interface
      //------------------------------------------------------------------
      rx_clk,
      rx_statistics_vector,
      rx_statistics_valid,
      //------------------------------------------------------------------
      //-- Client Transmitter Interface
      //------------------------------------------------------------------
      tx_clk,    
      tx_ifg_delay,
      tx_statistics_vector,
      tx_statistics_valid,
      //------------------------------------------------------------------
      //-- MAC Control Interface
      //------------------------------------------------------------------
      pause_req,    
      pause_val, 
      //----------------------------------------------------------------
      //-- GMII Interface
      //----------------------------------------------------------------
      gtx_clk,    
      gmii_txd, 
      gmii_tx_en,    
      gmii_tx_er,    
      gmii_tx_clk,    
      gmii_rxd, 
      gmii_rx_dv,    
      gmii_rx_er,    
      gmii_rx_clk,
      gmii_col,
      gmii_crs,
      mii_tx_clk,
      unicast_address,
      //------------------------------------------------------------------
      //-- MDIO Interface
      //------------------------------------------------------------------
      mdio_in,    
      mdio_out,    
      mdio_tri,    
      mdc,    
      //------------------------------------------------------------------
      //-- Host Interface
      //------------------------------------------------------------------
      host_clk,   
      host_opcode,  
      host_addr,
      host_wr_data,  
      host_req,   
      host_miim_sel,  
      host_rd_data,  
      host_miim_rdy

      );

      input  reset;                  
      output rx_clk;              
      output [26:0] rx_statistics_vector;
      output rx_statistics_valid;
      
      output tx_clk;    
      input  [7:0] tx_ifg_delay;
      output [31:0] tx_statistics_vector;
      output tx_statistics_valid;
      input  pause_req;    
      input  [15:0] pause_val; 
      

      input  gtx_clk;    
      output [7:0] gmii_txd; 
      output gmii_tx_en;    
      output gmii_tx_er;    
      output gmii_tx_clk;    
      input  [7:0] gmii_rxd; 
      input  gmii_rx_dv;    
      input  gmii_rx_er;    
      input  gmii_rx_clk;
      input  gmii_col;
      input  gmii_crs;
      input  mii_tx_clk;
      input  [47:0] unicast_address;
      

      input  mdio_in;    
      output mdio_out;    
      output mdio_tri;    
      output mdc;    
      
      input  host_clk;   
      input  [1:0] host_opcode;  
      input  [9:0] host_addr; 
      input  [31:0] host_wr_data;  
      input  host_req;   
      input  host_miim_sel;  
      output [31:0] host_rd_data;  
      output host_miim_rdy;
  
  //----------------------------------------------------------------------
  //-- internal signals used in this top level wrapper.
  //----------------------------------------------------------------------

  wire host_clk_ibufg;                   // host_clk routed through an IBUFG.
  wire host_clk_bufg;                    // host_clk_ibufg routed through a BUFG.
  wire gtx_clk_ibufg;                    // gtx_clk routed through an IBUFG.
  wire gtx_clk_bufg;                     // gtx_clk_ibufg routed through a BUFG.
  wire gmii_tx_clk_int;                  // Internal GMII/MII transmit clock. 
  wire not_gmii_tx_clk_int;              // gmii_tx_clk_int routed through an inverter.
  wire gmii_tx_clk_obuf;                 // gmii_tx_clk_int routed to an OBUF.
  
  wire gmii_tx_en_int;                   // Internal gmii_tx_en signal. 
  wire gmii_tx_er_int;                   // Internal gmii_tx_er signal.
  wire [7:0] gmii_txd_int;               // Internal gmii_txd signal.
  reg gmii_tx_en_reg;                    // gmii_tx_en registered in IOBs.
  reg gmii_tx_er_reg;                    // gmii_tx_er registered in IOBs.
  reg [7:0] gmii_txd_reg;                // gmii_txd registered in IOBs.
  
  wire gmii_rx_clk_ibufg;                // gmii_rx_clk routed through an IBUFG.
  wire gmii_rx_clk_bufg;                 // gmii_rx_clk_ibufg routed through a BUFG.

  
  wire gmii_rx_dv_ibuf;                  // gmii_rx_dv routed through an IBUF. 
  wire gmii_rx_er_ibuf;                  // gmii_rx_er routed through an IBUF.
  wire [7:0] gmii_rxd_ibuf;              // gmii_rxd routed through an IBUF.
  reg gmii_rx_dv_reg;                    // gmii_rx_dv_ibuf registered in IOBs.
  reg gmii_rx_er_reg;                    // gmii_rx_er_ibuf registered in IOBs.
  reg [7:0] gmii_rxd_reg;                // gmii_rxd_ibuf registered in IOBs.
  wire reset_int;                        // Internal reset signal.   
  wire rx_clk_int;                       // Internal receiver core clock signal
  wire rx_good_frame_int;                // rx_good_frame signal routed from MAC to client loopback design example.
  wire rx_bad_frame_int;                 // rx_bad_frame signal routed from MAC to client loopback design example.
  wire [7:0] rx_data_int;                // rx_data signal routed from MAC to client loopback design example.
  wire rx_data_valid_int;                // rx_data_valid signal routed from MAC to client loopback design example.
  wire [26:0] rx_statistics_vector_int;  // Internal rx_statistics_vector signal.
  wire rx_statistics_valid_int;          // Internal rx_statistics_valid signal.
  wire tx_clk_int;                       // Internal transmitter core clock signal.
  wire [7:0] tx_data_int;                // tx_data signal routed from client loopback design example to MAC core.
  wire tx_data_valid_int;                // tx_data_valid signal routed from client loopback design example to MAC core.
  wire tx_underrun_int;                  // tx_underrun signal routed from client loopback design example to MAC core.
  wire tx_ack_int;                       // tx_ack signal routed from client loopback design example to MAC core.
  wire [7:0] tx_ifg_delay_int;           // Internal tx_ifg_delay signal.
  wire [31:0] tx_statistics_vector_int;	 // Internal tx_statistics_vector signal.
  wire tx_statistics_valid_int;          // Internal tx_statistics_valid signal.
  wire tx_collision_int;                 // Internal tx_collision signal.
  wire tx_retransmit_int;                // Internal tx_retransmit signal.
  wire pause_req_int;                    // Internal pause_req signal.
  wire[15:0] pause_val_int;              // Internal pause_val signal.
										 
  reg rx_statistics_valid_reg;           // rx_statistics_vector registered in IOBs.
  reg [26:0] rx_statistics_vector_reg;   // rx_statistics_valid registered in an IOB.
  reg tx_statistics_valid_reg;           // tx_statistics_vector registered in IOBs.
  reg [31:0] tx_statistics_vector_reg;   // tx_statistics_valid registered in an IOB.

  wire mdio_in_int;                      // Internal mdio_in signal.    
  wire mdio_out_int;                     // Internal mdio_out signal.    
  wire mdio_tri_int;                     // Internal mdio_tri signal.
  wire mdc_int;                          // Internal mdc signal.
  wire host_clk_int;                     // Internal host_clk signal.
  wire [1:0] host_opcode_int;            // Internal host_opcode signal.
  wire [9:0] host_addr_int;              // Internal host_addr signal.
  wire [31:0] host_wr_data_int;          // Internal host_wr_data signal.
  wire host_req_int;                     // Internal host_req signal.
  wire host_miim_sel_int;                // Internal host_miim_sel signal.
  wire [31:0] host_rd_data_int;          // Internal host_rd_data signal.
  wire host_miim_rdy_int;                // Internal host_miim_rdy signal.

  wire speedis100_int;                   // Asserted when speed is 100Mb/s.
  wire speedis10100_int;                 // Asserted when speed is 10Mb/s or 100Mb/s.
  wire rx_gmii_mii_clk_int;              // Internal receive gmii/mii clock signal.
  wire tx_gmii_mii_clk_int;              // Internal transmit gmii/mii clock signal.
  wire mii_tx_clk_ibufg;                 // mii_tx_clk routed through an IBUFG.
  wire mii_tx_clk_bufg;                  // mii_tx_clk_ibufg routed through a BUFG.

  wire gmii_col_int;                     // Collision signal from the gmii/mii routed through an IBUF.
  wire gmii_crs_int;                     // Carrier Sense signal from the gmii/mii routed through an IBUF.

  wire [47:0] unicast_address_int;       // Unicast Address for the address filter routed through IBUFs.

  //synthesis attribute max_fanout of rx_clk_int is 1000

  //synthesis attribute keep of tx_data_int       is "true";
  //synthesis attribute keep of tx_data_valid_int is "true";
  //synthesis attribute keep of tx_underrun_int   is "true";


  //---------------------------------------------------------------------------
  //-- Clock generation circuit. These circuits produce the clocks for 
  //-- 10/100/1000 operation.
  //---------------------------------------------------------------------------
  clk_gen clock_inst 
    (.reset(reset_int),
     .speed_is_10_100(speedis10100_int),
     .speed_is_100(speedis100_int),
     .rx_clk(gmii_rx_clk_bufg),
     .clk(gtx_clk_ibufg),
     .mii_tx_clk(mii_tx_clk_ibufg),
     .rx_core_clk(rx_clk_int),
     .rx_gmii_mii_clk(rx_gmii_mii_clk_int),
     .tx_gmii_mii_clk(tx_gmii_mii_clk_int),    
     .tx_core_clk(tx_clk_int)
  );

  
  assign gmii_tx_clk_int = tx_gmii_mii_clk_int;


  //----------------------------------------------------------------------
  //-- HOST Clock Management
  //----------------------------------------------------------------------
  //-- the following instance of a clock buffer should be added if one is not
  //-- provided elsewhere in your design. Remember to add the signal 
  //-- declarations and rename the signal in the core port map.
  IBUFG ibufg_host_clk (.I(host_clk),          .O(host_clk_ibufg));
  BUFG  bufg_host_clk  (.I(host_clk_ibufg),    .O(host_clk_bufg));

  //----------------------------------------------------------------------
  //-- gtx_clk Clock Management
  //----------------------------------------------------------------------

   IBUF ibufg_gtx_clk (.I(gtx_clk),           .O(gtx_clk_ibufg));

  //----------------------------------------------------------------------
  //-- GMII Transmitter Clock Management : drive gmii_tx_clk through IOB onto GMII interface
  //----------------------------------------------------------------------

   //-- gmii_tx_clk_int is inverted.  This inversion will take place 
   //-- locally in IOBs.
   INV invert_gmii_tx_clk_int(.I(gmii_tx_clk_int), .O(not_gmii_tx_clk_int));


   //-- Instantiate a DDR output register.  This is a good way to 
   //-- drive GMII_TX_CLK since the clock-to-PAD delay will be the same 
   //-- as that for data driven from IOB Ouput flip-flops eg gmii_rxd[7:0].  
   //-- This is set to produce an inverted clock w.r.t. gmii_tx_clk_int 
   //-- so that the rising edge is centralised within the 
   //-- gmii_rxd[7:0] valid window.
   FDDRRSE gmii_tx_clk_ddr_iob
        (.Q(gmii_tx_clk_obuf), 
         .D0(1'b0),
         .D1(1'b1),
         .C0(gmii_tx_clk_int),
         .C1(not_gmii_tx_clk_int), 
         .CE(1'b1), 
         .R(1'b0), 
         .S(1'b0) 
      );

   //--  drive clock through Output Buffers and onto PADS.
   OBUF drive_gmii_tx_clk(.I(gmii_tx_clk_obuf), .O(gmii_tx_clk));
  //----------------------------------------------------------------------
  //-- GMII Transmitter Logic : drive TX signals through IOBs onto 
  //-- GMII interface
  //----------------------------------------------------------------------
  //-- Infer IOB Output flip-flops.
  always @(posedge gmii_tx_clk_int or posedge reset_int)
  begin
    if (reset_int == 1'b1)
    begin
      gmii_tx_en_reg <= 1'b0;
      gmii_tx_er_reg <= 1'b0;
      gmii_txd_reg   <= 8'h00;
    end
    else
    begin
      gmii_tx_en_reg <= gmii_tx_en_int;
      gmii_tx_er_reg <= gmii_tx_er_int;
      gmii_txd_reg   <= gmii_txd_int;
    end
  end


  //--  drive GMII Tx signals through Output Buffers and onto PADS.
  OBUF drive_gmii_tx_en(.I(gmii_tx_en_reg), .O(gmii_tx_en));
  OBUF drive_gmii_tx_er(.I(gmii_tx_er_reg), .O(gmii_tx_er));

  IBUF drive_gmii_col(.I(gmii_col), .O(gmii_col_int));
  IBUF drive_gmii_crs(.I(gmii_crs), .O(gmii_crs_int));

  OBUF drive_gmii_txd0(.I(gmii_txd_reg[0]), .O(gmii_txd[0]));
  OBUF drive_gmii_txd1(.I(gmii_txd_reg[1]), .O(gmii_txd[1]));
  OBUF drive_gmii_txd2(.I(gmii_txd_reg[2]), .O(gmii_txd[2]));
  OBUF drive_gmii_txd3(.I(gmii_txd_reg[3]), .O(gmii_txd[3]));
  OBUF drive_gmii_txd4(.I(gmii_txd_reg[4]), .O(gmii_txd[4]));
  OBUF drive_gmii_txd5(.I(gmii_txd_reg[5]), .O(gmii_txd[5]));
  OBUF drive_gmii_txd6(.I(gmii_txd_reg[6]), .O(gmii_txd[6]));
  OBUF drive_gmii_txd7(.I(gmii_txd_reg[7]), .O(gmii_txd[7]));

  //----------------------------------------------------------------------
  //-- GMII Receiver Clock Management : receive RX_CLK through IOBs from 
  //-- GMII interface
  //----------------------------------------------------------------------

   //-- Route gmii_rx_clk through an IBUFG and then through a BUFG 
   //-- (onto Global Clock Routing)
   IBUFG ibufg_gmii_rx_clk(.I(gmii_rx_clk),     .O(gmii_rx_clk_ibufg));

   // Route gmii_rx_clk_ibufg through a BUFG and onto global clock routing
   BUFG bufg_gmii_rx_clk (.I(gmii_rx_clk_ibufg), .O(gmii_rx_clk_bufg));

   IBUF ibufg_mii_tx_clk(.I(mii_tx_clk),        .O(mii_tx_clk_ibufg));

  //----------------------------------------------------------------------
  //-- GMII Receiver Logic : receive RX signals through IOBs from GMII interface
  //----------------------------------------------------------------------
   
  //--  Drive input GMII Rx signals from PADS through Input Buffers. 
  IBUF drive_gmii_rx_dv(.I(gmii_rx_dv), .O(gmii_rx_dv_ibuf));
  IBUF drive_gmii_rx_er(.I(gmii_rx_er), .O(gmii_rx_er_ibuf));

  IBUF drive_gmii_rxd0(.I(gmii_rxd[0]), .O(gmii_rxd_ibuf[0]));
  IBUF drive_gmii_rxd1(.I(gmii_rxd[1]), .O(gmii_rxd_ibuf[1]));
  IBUF drive_gmii_rxd2(.I(gmii_rxd[2]), .O(gmii_rxd_ibuf[2]));
  IBUF drive_gmii_rxd3(.I(gmii_rxd[3]), .O(gmii_rxd_ibuf[3]));
  IBUF drive_gmii_rxd4(.I(gmii_rxd[4]), .O(gmii_rxd_ibuf[4]));
  IBUF drive_gmii_rxd5(.I(gmii_rxd[5]), .O(gmii_rxd_ibuf[5]));
  IBUF drive_gmii_rxd6(.I(gmii_rxd[6]), .O(gmii_rxd_ibuf[6]));
  IBUF drive_gmii_rxd7(.I(gmii_rxd[7]), .O(gmii_rxd_ibuf[7]));

  //-- Infer IOB Input flip-flops.
  always @(posedge rx_gmii_mii_clk_int or posedge reset_int)
  begin
    if (reset_int == 1'b1)
	begin
       gmii_rx_dv_reg <= 1'b0;
       gmii_rx_er_reg <= 1'b0;
       gmii_rxd_reg   <= 8'h00;
	end
    else
	begin
       gmii_rx_dv_reg <= gmii_rx_dv_ibuf;
       gmii_rx_er_reg <= gmii_rx_er_ibuf;
       gmii_rxd_reg   <= gmii_rxd_ibuf;
	end
  end
  
  //----------------------------------------------------------------------
  //-- MDIO interface 
  //----------------------------------------------------------------------
   
  //-- This example keeps the mdio_in, mdio_out, mdio_tri signals as
  //-- separate connections: these could be connected to an external
  //-- Tri-state buffer.  Alternatively they could be connected to a 
  //-- Tri-state buffer in a Xilinx IOB and an appropriate SelectIO
  //-- standard chosen.

  IBUF mdio_in_i(.I(mdio_in), .O(mdio_in_int));

  OBUF mdio_out_o(.I(mdio_out_int), .O(mdio_out));

  OBUF mdio_tri_o(.I(mdio_tri_int), .O(mdio_tri));

  OBUF mdc_o(.I(mdc_int), .O(mdc));

  //----------------------------------------------------------------------
  //-- Instantiate the TRIMAC core
  //----------------------------------------------------------------------
  temac trimac_core( 
      .reset(reset_int),

      .emacphytxd(gmii_txd_int),
      .emacphytxen(gmii_tx_en_int),
      .emacphytxer(gmii_tx_er_int),
      .phyemaccrs(gmii_crs_int),
      .phyemaccol(gmii_col_int),
      .phyemacrxd(gmii_rxd_reg),
      .phyemacrxdv(gmii_rx_dv_reg),
      .phyemacrxer(gmii_rx_er_reg),
      .emacphymclkout(mdc_int),
      .emacphymdtri(mdio_tri_int),
      .emacphymdout(mdio_out_int),
      .phyemacmdin(mdio_in_int),
      
      .clientemactxd(tx_data_int),
      .clientemactxdvld(tx_data_valid_int),
      .emacclienttxack(tx_ack_int),
      .clientemactxunderrun(tx_underrun_int),
      .emacclienttxcollision(tx_collision_int),
      .emacclienttxretransmit(tx_retransmit_int),
      .clientemactxifgdelay(tx_ifg_delay_int),
      .clientemacpausereq(pause_req_int),
      .clientemacpauseval(pause_val_int),

      .emacclientrxd(rx_data_int),
      .emacclientrxdvld(rx_data_valid_int),
      .emacclientrxgoodframe(rx_good_frame_int),
      .emacclientrxbadframe(rx_bad_frame_int),
       
      .emacclienttxstats(tx_statistics_vector_int),
      .emacclienttxstatsvld(tx_statistics_valid_int),

      .emacclientrxstats(rx_statistics_vector_int),
      .emacclientrxstatsvld(rx_statistics_valid_int),
      .tieemacunicastaddr(unicast_address_int),
       
      .txcoreclk(tx_clk_int),
      .rxcoreclk(rx_clk_int),
      .txgmiimiiclk(tx_gmii_mii_clk_int),
      .rxgmiimiiclk(rx_gmii_mii_clk_int),
      .speedis100(speedis100_int),
      .speedis10100(speedis10100_int),      
       
      .hostclk(host_clk_bufg),
      .hostopcode(host_opcode_int),
      .hostreq(host_req_int),
      .hostmiimsel(host_miim_sel_int),
      .hostaddr(host_addr_int),
      .hostwrdata(host_wr_data_int),
      .hostmiimrdy(host_miim_rdy_int),
      .hostrddata(host_rd_data_int),

      .corehassgmii(1'b0)
      );

  //----------------------------------------------------------------------
  //-- Instantiate the client side loopback design example
  //----------------------------------------------------------------------
  client_loopback design_example
    (.reset(reset_int),
     .tx_data(tx_data_int),
     .tx_data_valid(tx_data_valid_int),
     .tx_underrun(tx_underrun_int),
     .tx_ack(tx_ack_int),
     .tx_clk(tx_clk_int),
     .rx_data(rx_data_int),
     .rx_data_valid(rx_data_valid_int),
     .rx_good_frame(rx_good_frame_int),
     .rx_bad_frame(rx_bad_frame_int),
     .rx_clk(rx_clk_int),
     .tx_collision(tx_collision_int),
     .tx_retransmit(tx_retransmit_int));

  //----------------------------------------------------------------------
  //-- The following logic deals with the remaining client connections 
  //-- to the core.  These are designed to be internal connections within 
  //-- the FPGA fabric.  IOB's are placed on these only for the purpose of
  //-- allowing the core and design example to be implemented in an FPGA 
  //-- device and simulated using the demonstration testbench provided.
  //-- 
  //-- These remaining client connections can be summarised as:
  //--    * Transmitter and Receiver Statistic Vectors
  //--    * Management Interface (or Configuration Vector)
  //--    * Flow Control interface
  //----------------------------------------------------------------------


  IBUF reset_i(.I(reset), .O(reset_int));
                         
  OBUF rx_clk_o(.I(rx_clk_int), .O(rx_clk));   
          
  //-- register the Rx statistic vector to allow the usage of IOB registers
  always @(posedge rx_clk_int or posedge reset_int)
  begin
    if (reset_int == 1'b1)
    begin
      rx_statistics_valid_reg  <= 1'b0;
      rx_statistics_vector_reg <= 26'h0000000;
    end
    else
    begin
      rx_statistics_valid_reg  <= rx_statistics_valid_int;
      rx_statistics_vector_reg <= rx_statistics_vector_int;
    end
  end
   
   OBUF rx_statistics_vector_o0(.I(rx_statistics_vector_reg[0]), .O(rx_statistics_vector[0]));
   OBUF rx_statistics_vector_o1(.I(rx_statistics_vector_reg[1]), .O(rx_statistics_vector[1]));
   OBUF rx_statistics_vector_o2(.I(rx_statistics_vector_reg[2]), .O(rx_statistics_vector[2]));
   OBUF rx_statistics_vector_o3(.I(rx_statistics_vector_reg[3]), .O(rx_statistics_vector[3]));
   OBUF rx_statistics_vector_o4(.I(rx_statistics_vector_reg[4]), .O(rx_statistics_vector[4]));
   OBUF rx_statistics_vector_o5(.I(rx_statistics_vector_reg[5]), .O(rx_statistics_vector[5]));
   OBUF rx_statistics_vector_o6(.I(rx_statistics_vector_reg[6]), .O(rx_statistics_vector[6]));
   OBUF rx_statistics_vector_o7(.I(rx_statistics_vector_reg[7]), .O(rx_statistics_vector[7]));
   OBUF rx_statistics_vector_o8(.I(rx_statistics_vector_reg[8]), .O(rx_statistics_vector[8]));
   OBUF rx_statistics_vector_o9(.I(rx_statistics_vector_reg[9]), .O(rx_statistics_vector[9]));
   OBUF rx_statistics_vector_o10(.I(rx_statistics_vector_reg[10]), .O(rx_statistics_vector[10]));
   OBUF rx_statistics_vector_o11(.I(rx_statistics_vector_reg[11]), .O(rx_statistics_vector[11]));
   OBUF rx_statistics_vector_o12(.I(rx_statistics_vector_reg[12]), .O(rx_statistics_vector[12]));
   OBUF rx_statistics_vector_o13(.I(rx_statistics_vector_reg[13]), .O(rx_statistics_vector[13]));
   OBUF rx_statistics_vector_o14(.I(rx_statistics_vector_reg[14]), .O(rx_statistics_vector[14]));
   OBUF rx_statistics_vector_o15(.I(rx_statistics_vector_reg[15]), .O(rx_statistics_vector[15]));
   OBUF rx_statistics_vector_o16(.I(rx_statistics_vector_reg[16]), .O(rx_statistics_vector[16]));
   OBUF rx_statistics_vector_o17(.I(rx_statistics_vector_reg[17]), .O(rx_statistics_vector[17]));
   OBUF rx_statistics_vector_o18(.I(rx_statistics_vector_reg[18]), .O(rx_statistics_vector[18]));
   OBUF rx_statistics_vector_o19(.I(rx_statistics_vector_reg[19]), .O(rx_statistics_vector[19]));
   OBUF rx_statistics_vector_o20(.I(rx_statistics_vector_reg[20]), .O(rx_statistics_vector[20]));
   OBUF rx_statistics_vector_o21(.I(rx_statistics_vector_reg[21]), .O(rx_statistics_vector[21]));
   OBUF rx_statistics_vector_o22(.I(rx_statistics_vector_reg[22]), .O(rx_statistics_vector[22]));
   OBUF rx_statistics_vector_o23(.I(rx_statistics_vector_reg[23]), .O(rx_statistics_vector[23]));
   OBUF rx_statistics_vector_o24(.I(rx_statistics_vector_reg[24]), .O(rx_statistics_vector[24]));
   OBUF rx_statistics_vector_o25(.I(rx_statistics_vector_reg[25]), .O(rx_statistics_vector[25]));
   OBUF rx_statistics_vector_o26(.I(rx_statistics_vector_reg[26]), .O(rx_statistics_vector[26]));    
                 
   OBUF rx_statistics_valid_o(.I(rx_statistics_valid_reg), .O(rx_statistics_valid)); 

   OBUF tx_clk_o(.I(tx_clk_int), .O(tx_clk));  
         
   IBUF tx_ifg_delay_i0(.I(tx_ifg_delay[0]), .O(tx_ifg_delay_int[0]));
   IBUF tx_ifg_delay_i1(.I(tx_ifg_delay[1]), .O(tx_ifg_delay_int[1]));
   IBUF tx_ifg_delay_i2(.I(tx_ifg_delay[2]), .O(tx_ifg_delay_int[2]));
   IBUF tx_ifg_delay_i3(.I(tx_ifg_delay[3]), .O(tx_ifg_delay_int[3]));
   IBUF tx_ifg_delay_i4(.I(tx_ifg_delay[4]), .O(tx_ifg_delay_int[4]));
   IBUF tx_ifg_delay_i5(.I(tx_ifg_delay[5]), .O(tx_ifg_delay_int[5]));
   IBUF tx_ifg_delay_i6(.I(tx_ifg_delay[6]), .O(tx_ifg_delay_int[6]));
   IBUF tx_ifg_delay_i7(.I(tx_ifg_delay[7]), .O(tx_ifg_delay_int[7]));        
          
   //-- register the Rx statistic vector to allow the usage of IOB registers
   always @(posedge tx_clk_int or posedge reset_int)
   begin
     if (reset_int == 1'b1)
     begin
       tx_statistics_valid_reg  <= 1'b0;
       tx_statistics_vector_reg <= 32'h00000000;
     end
     else
     begin
       tx_statistics_valid_reg  <= tx_statistics_valid_int;
       tx_statistics_vector_reg <= tx_statistics_vector_int;
     end
   end                  

   OBUF tx_statistics_vector_o0(.I(tx_statistics_vector_reg[0]), .O(tx_statistics_vector[0]));
   OBUF tx_statistics_vector_o1(.I(tx_statistics_vector_reg[1]), .O(tx_statistics_vector[1]));
   OBUF tx_statistics_vector_o2(.I(tx_statistics_vector_reg[2]), .O(tx_statistics_vector[2]));
   OBUF tx_statistics_vector_o3(.I(tx_statistics_vector_reg[3]), .O(tx_statistics_vector[3]));
   OBUF tx_statistics_vector_o4(.I(tx_statistics_vector_reg[4]), .O(tx_statistics_vector[4]));
   OBUF tx_statistics_vector_o5(.I(tx_statistics_vector_reg[5]), .O(tx_statistics_vector[5]));
   OBUF tx_statistics_vector_o6(.I(tx_statistics_vector_reg[6]), .O(tx_statistics_vector[6]));
   OBUF tx_statistics_vector_o7(.I(tx_statistics_vector_reg[7]), .O(tx_statistics_vector[7]));
   OBUF tx_statistics_vector_o8(.I(tx_statistics_vector_reg[8]), .O(tx_statistics_vector[8]));
   OBUF tx_statistics_vector_o9(.I(tx_statistics_vector_reg[9]), .O(tx_statistics_vector[9]));
   OBUF tx_statistics_vector_o10(.I(tx_statistics_vector_reg[10]), .O(tx_statistics_vector[10]));
   OBUF tx_statistics_vector_o11(.I(tx_statistics_vector_reg[11]), .O(tx_statistics_vector[11]));
   OBUF tx_statistics_vector_o12(.I(tx_statistics_vector_reg[12]), .O(tx_statistics_vector[12]));
   OBUF tx_statistics_vector_o13(.I(tx_statistics_vector_reg[13]), .O(tx_statistics_vector[13]));
   OBUF tx_statistics_vector_o14(.I(tx_statistics_vector_reg[14]), .O(tx_statistics_vector[14]));
   OBUF tx_statistics_vector_o15(.I(tx_statistics_vector_reg[15]), .O(tx_statistics_vector[15]));
   OBUF tx_statistics_vector_o16(.I(tx_statistics_vector_reg[16]), .O(tx_statistics_vector[16]));
   OBUF tx_statistics_vector_o17(.I(tx_statistics_vector_reg[17]), .O(tx_statistics_vector[17]));
   OBUF tx_statistics_vector_o18(.I(tx_statistics_vector_reg[18]), .O(tx_statistics_vector[18]));
   OBUF tx_statistics_vector_o19(.I(tx_statistics_vector_reg[19]), .O(tx_statistics_vector[19]));
   OBUF tx_statistics_vector_o20(.I(tx_statistics_vector_reg[20]), .O(tx_statistics_vector[20]));
   OBUF tx_statistics_vector_o21(.I(tx_statistics_vector_reg[21]), .O(tx_statistics_vector[21]));
   OBUF tx_statistics_vector_o22(.I(tx_statistics_vector_reg[22]), .O(tx_statistics_vector[22]));
   OBUF tx_statistics_vector_o23(.I(tx_statistics_vector_reg[23]), .O(tx_statistics_vector[23]));
   OBUF tx_statistics_vector_o24(.I(tx_statistics_vector_reg[24]), .O(tx_statistics_vector[24]));
   OBUF tx_statistics_vector_o25(.I(tx_statistics_vector_reg[25]), .O(tx_statistics_vector[25]));
   OBUF tx_statistics_vector_o26(.I(tx_statistics_vector_reg[26]), .O(tx_statistics_vector[26]));
   OBUF tx_statistics_vector_o27(.I(tx_statistics_vector_reg[27]), .O(tx_statistics_vector[27]));
   OBUF tx_statistics_vector_o28(.I(tx_statistics_vector_reg[28]), .O(tx_statistics_vector[28]));
   OBUF tx_statistics_vector_o29(.I(tx_statistics_vector_reg[29]), .O(tx_statistics_vector[29]));
   OBUF tx_statistics_vector_o30(.I(tx_statistics_vector_reg[30]), .O(tx_statistics_vector[30]));
   OBUF tx_statistics_vector_o31(.I(tx_statistics_vector_reg[31]), .O(tx_statistics_vector[31]));                  

   OBUF tx_statistics_valid_o(.I(tx_statistics_valid_reg), .O(tx_statistics_valid)); 
    
   IBUF pause_req_i(.I(pause_req), .O(pause_req_int));  
            
   IBUF pause_val_i0(.I(pause_val[0]), .O(pause_val_int[0]));           
   IBUF pause_val_i1(.I(pause_val[1]), .O(pause_val_int[1]));
   IBUF pause_val_i2(.I(pause_val[2]), .O(pause_val_int[2]));
   IBUF pause_val_i3(.I(pause_val[3]), .O(pause_val_int[3]));
   IBUF pause_val_i4(.I(pause_val[4]), .O(pause_val_int[4]));
   IBUF pause_val_i5(.I(pause_val[5]), .O(pause_val_int[5]));
   IBUF pause_val_i6(.I(pause_val[6]), .O(pause_val_int[6]));
   IBUF pause_val_i7(.I(pause_val[7]), .O(pause_val_int[7]));
   IBUF pause_val_i8(.I(pause_val[8]), .O(pause_val_int[8]));
   IBUF pause_val_i9(.I(pause_val[9]), .O(pause_val_int[9]));
   IBUF pause_val_i10(.I(pause_val[10]), .O(pause_val_int[10]));           
   IBUF pause_val_i11(.I(pause_val[11]), .O(pause_val_int[11]));
   IBUF pause_val_i12(.I(pause_val[12]), .O(pause_val_int[12]));
   IBUF pause_val_i13(.I(pause_val[13]), .O(pause_val_int[13]));
   IBUF pause_val_i14(.I(pause_val[14]), .O(pause_val_int[14]));
   IBUF pause_val_i15(.I(pause_val[15]), .O(pause_val_int[15]));                  

   
   IBUF host_opcode_i0(.I(host_opcode[0]), .O(host_opcode_int[0]));
   IBUF host_opcode_i1(.I(host_opcode[1]), .O(host_opcode_int[1]));  
     
   IBUF host_addr_i0(.I(host_addr[0]), .O(host_addr_int[0]));
   IBUF host_addr_i1(.I(host_addr[1]), .O(host_addr_int[1]));
   IBUF host_addr_i2(.I(host_addr[2]), .O(host_addr_int[2]));
   IBUF host_addr_i3(.I(host_addr[3]), .O(host_addr_int[3]));
   IBUF host_addr_i4(.I(host_addr[4]), .O(host_addr_int[4]));
   IBUF host_addr_i5(.I(host_addr[5]), .O(host_addr_int[5]));
   IBUF host_addr_i6(.I(host_addr[6]), .O(host_addr_int[6]));
   IBUF host_addr_i7(.I(host_addr[7]), .O(host_addr_int[7]));
   IBUF host_addr_i8(.I(host_addr[8]), .O(host_addr_int[8]));
   IBUF host_addr_i9(.I(host_addr[9]), .O(host_addr_int[9])); 
      
   IBUF host_wr_data_i0(.I(host_wr_data[0]), .O(host_wr_data_int[0]));
   IBUF host_wr_data_i1(.I(host_wr_data[1]), .O(host_wr_data_int[1]));
   IBUF host_wr_data_i2(.I(host_wr_data[2]), .O(host_wr_data_int[2]));
   IBUF host_wr_data_i3(.I(host_wr_data[3]), .O(host_wr_data_int[3]));
   IBUF host_wr_data_i4(.I(host_wr_data[4]), .O(host_wr_data_int[4]));
   IBUF host_wr_data_i5(.I(host_wr_data[5]), .O(host_wr_data_int[5]));
   IBUF host_wr_data_i6(.I(host_wr_data[6]), .O(host_wr_data_int[6]));
   IBUF host_wr_data_i7(.I(host_wr_data[7]), .O(host_wr_data_int[7]));
   IBUF host_wr_data_i8(.I(host_wr_data[8]), .O(host_wr_data_int[8]));
   IBUF host_wr_data_i9(.I(host_wr_data[9]), .O(host_wr_data_int[9]));
   IBUF host_wr_data_i10(.I(host_wr_data[10]), .O(host_wr_data_int[10]));
   IBUF host_wr_data_i11(.I(host_wr_data[11]), .O(host_wr_data_int[11]));
   IBUF host_wr_data_i12(.I(host_wr_data[12]), .O(host_wr_data_int[12]));
   IBUF host_wr_data_i13(.I(host_wr_data[13]), .O(host_wr_data_int[13]));
   IBUF host_wr_data_i14(.I(host_wr_data[14]), .O(host_wr_data_int[14]));
   IBUF host_wr_data_i15(.I(host_wr_data[15]), .O(host_wr_data_int[15]));
   IBUF host_wr_data_i16(.I(host_wr_data[16]), .O(host_wr_data_int[16]));
   IBUF host_wr_data_i17(.I(host_wr_data[17]), .O(host_wr_data_int[17]));
   IBUF host_wr_data_i18(.I(host_wr_data[18]), .O(host_wr_data_int[18]));
   IBUF host_wr_data_i19(.I(host_wr_data[19]), .O(host_wr_data_int[19]));
   IBUF host_wr_data_i20(.I(host_wr_data[20]), .O(host_wr_data_int[20]));
   IBUF host_wr_data_i21(.I(host_wr_data[21]), .O(host_wr_data_int[21]));
   IBUF host_wr_data_i22(.I(host_wr_data[22]), .O(host_wr_data_int[22]));
   IBUF host_wr_data_i23(.I(host_wr_data[23]), .O(host_wr_data_int[23]));
   IBUF host_wr_data_i24(.I(host_wr_data[24]), .O(host_wr_data_int[24]));
   IBUF host_wr_data_i25(.I(host_wr_data[25]), .O(host_wr_data_int[25]));
   IBUF host_wr_data_i26(.I(host_wr_data[26]), .O(host_wr_data_int[26]));
   IBUF host_wr_data_i27(.I(host_wr_data[27]), .O(host_wr_data_int[27]));
   IBUF host_wr_data_i28(.I(host_wr_data[28]), .O(host_wr_data_int[28]));
   IBUF host_wr_data_i29(.I(host_wr_data[29]), .O(host_wr_data_int[29]));
   IBUF host_wr_data_i30(.I(host_wr_data[30]), .O(host_wr_data_int[30]));
   IBUF host_wr_data_i31(.I(host_wr_data[31]), .O(host_wr_data_int[31]));    

   IBUF host_req_i(.I(host_req), .O(host_req_int));

   IBUF host_miim_sel_i(.I(host_miim_sel), .O(host_miim_sel_int));

   OBUF host_rd_data_o0(.I(host_rd_data_int[0]), .O(host_rd_data[0]));
   OBUF host_rd_data_o1(.I(host_rd_data_int[1]), .O(host_rd_data[1]));
   OBUF host_rd_data_o2(.I(host_rd_data_int[2]), .O(host_rd_data[2]));
   OBUF host_rd_data_o3(.I(host_rd_data_int[3]), .O(host_rd_data[3]));
   OBUF host_rd_data_o4(.I(host_rd_data_int[4]), .O(host_rd_data[4]));
   OBUF host_rd_data_o5(.I(host_rd_data_int[5]), .O(host_rd_data[5]));
   OBUF host_rd_data_o6(.I(host_rd_data_int[6]), .O(host_rd_data[6]));
   OBUF host_rd_data_o7(.I(host_rd_data_int[7]), .O(host_rd_data[7]));
   OBUF host_rd_data_o8(.I(host_rd_data_int[8]), .O(host_rd_data[8]));
   OBUF host_rd_data_o9(.I(host_rd_data_int[9]), .O(host_rd_data[9]));
   OBUF host_rd_data_o10(.I(host_rd_data_int[10]), .O(host_rd_data[10]));
   OBUF host_rd_data_o11(.I(host_rd_data_int[11]), .O(host_rd_data[11]));
   OBUF host_rd_data_o12(.I(host_rd_data_int[12]), .O(host_rd_data[12]));
   OBUF host_rd_data_o13(.I(host_rd_data_int[13]), .O(host_rd_data[13]));
   OBUF host_rd_data_o14(.I(host_rd_data_int[14]), .O(host_rd_data[14]));
   OBUF host_rd_data_o15(.I(host_rd_data_int[15]), .O(host_rd_data[15]));
   OBUF host_rd_data_o16(.I(host_rd_data_int[16]), .O(host_rd_data[16]));
   OBUF host_rd_data_o17(.I(host_rd_data_int[17]), .O(host_rd_data[17]));
   OBUF host_rd_data_o18(.I(host_rd_data_int[18]), .O(host_rd_data[18]));
   OBUF host_rd_data_o19(.I(host_rd_data_int[19]), .O(host_rd_data[19]));
   OBUF host_rd_data_o20(.I(host_rd_data_int[20]), .O(host_rd_data[20]));
   OBUF host_rd_data_o21(.I(host_rd_data_int[21]), .O(host_rd_data[21]));
   OBUF host_rd_data_o22(.I(host_rd_data_int[22]), .O(host_rd_data[22]));
   OBUF host_rd_data_o23(.I(host_rd_data_int[23]), .O(host_rd_data[23]));
   OBUF host_rd_data_o24(.I(host_rd_data_int[24]), .O(host_rd_data[24]));
   OBUF host_rd_data_o25(.I(host_rd_data_int[25]), .O(host_rd_data[25]));
   OBUF host_rd_data_o26(.I(host_rd_data_int[26]), .O(host_rd_data[26]));
   OBUF host_rd_data_o27(.I(host_rd_data_int[27]), .O(host_rd_data[27]));
   OBUF host_rd_data_o28(.I(host_rd_data_int[28]), .O(host_rd_data[28]));
   OBUF host_rd_data_o29(.I(host_rd_data_int[29]), .O(host_rd_data[29]));
   OBUF host_rd_data_o30(.I(host_rd_data_int[30]), .O(host_rd_data[30]));
   OBUF host_rd_data_o31(.I(host_rd_data_int[31]), .O(host_rd_data[31]));    

   OBUF host_miim_rdy_o(.I(host_miim_rdy_int), .O(host_miim_rdy));
   IBUF uaipgen0(.I(unicast_address[0]), .O(unicast_address_int[0]));
   IBUF uaipgen1(.I(unicast_address[1]), .O(unicast_address_int[1]));
   IBUF uaipgen2(.I(unicast_address[2]), .O(unicast_address_int[2]));
   IBUF uaipgen3(.I(unicast_address[3]), .O(unicast_address_int[3]));
   IBUF uaipgen4(.I(unicast_address[4]), .O(unicast_address_int[4]));
   IBUF uaipgen5(.I(unicast_address[5]), .O(unicast_address_int[5]));
   IBUF uaipgen6(.I(unicast_address[6]), .O(unicast_address_int[6]));
   IBUF uaipgen7(.I(unicast_address[7]), .O(unicast_address_int[7]));
   IBUF uaipgen8(.I(unicast_address[8]), .O(unicast_address_int[8]));
   IBUF uaipgen9(.I(unicast_address[9]), .O(unicast_address_int[9]));
   IBUF uaipgen10(.I(unicast_address[10]), .O(unicast_address_int[10]));
   IBUF uaipgen11(.I(unicast_address[11]), .O(unicast_address_int[11]));
   IBUF uaipgen12(.I(unicast_address[12]), .O(unicast_address_int[12]));
   IBUF uaipgen13(.I(unicast_address[13]), .O(unicast_address_int[13]));
   IBUF uaipgen14(.I(unicast_address[14]), .O(unicast_address_int[14]));
   IBUF uaipgen15(.I(unicast_address[15]), .O(unicast_address_int[15]));
   IBUF uaipgen16(.I(unicast_address[16]), .O(unicast_address_int[16]));
   IBUF uaipgen17(.I(unicast_address[17]), .O(unicast_address_int[17]));
   IBUF uaipgen18(.I(unicast_address[18]), .O(unicast_address_int[18]));
   IBUF uaipgen19(.I(unicast_address[19]), .O(unicast_address_int[19]));
   IBUF uaipgen20(.I(unicast_address[20]), .O(unicast_address_int[20]));
   IBUF uaipgen21(.I(unicast_address[21]), .O(unicast_address_int[21]));
   IBUF uaipgen22(.I(unicast_address[22]), .O(unicast_address_int[22]));
   IBUF uaipgen23(.I(unicast_address[23]), .O(unicast_address_int[23]));
   IBUF uaipgen24(.I(unicast_address[24]), .O(unicast_address_int[24]));
   IBUF uaipgen25(.I(unicast_address[25]), .O(unicast_address_int[25]));
   IBUF uaipgen26(.I(unicast_address[26]), .O(unicast_address_int[26]));
   IBUF uaipgen27(.I(unicast_address[27]), .O(unicast_address_int[27]));
   IBUF uaipgen28(.I(unicast_address[28]), .O(unicast_address_int[28]));
   IBUF uaipgen29(.I(unicast_address[29]), .O(unicast_address_int[29]));
   IBUF uaipgen30(.I(unicast_address[30]), .O(unicast_address_int[30]));
   IBUF uaipgen31(.I(unicast_address[31]), .O(unicast_address_int[31]));
   IBUF uaipgen32(.I(unicast_address[32]), .O(unicast_address_int[32]));
   IBUF uaipgen33(.I(unicast_address[33]), .O(unicast_address_int[33]));
   IBUF uaipgen34(.I(unicast_address[34]), .O(unicast_address_int[34]));
   IBUF uaipgen35(.I(unicast_address[35]), .O(unicast_address_int[35]));
   IBUF uaipgen36(.I(unicast_address[36]), .O(unicast_address_int[36]));
   IBUF uaipgen37(.I(unicast_address[37]), .O(unicast_address_int[37]));
   IBUF uaipgen38(.I(unicast_address[38]), .O(unicast_address_int[38]));
   IBUF uaipgen39(.I(unicast_address[39]), .O(unicast_address_int[39]));
   IBUF uaipgen40(.I(unicast_address[40]), .O(unicast_address_int[40]));
   IBUF uaipgen41(.I(unicast_address[41]), .O(unicast_address_int[41]));
   IBUF uaipgen42(.I(unicast_address[42]), .O(unicast_address_int[42]));
   IBUF uaipgen43(.I(unicast_address[43]), .O(unicast_address_int[43]));
   IBUF uaipgen44(.I(unicast_address[44]), .O(unicast_address_int[44]));
   IBUF uaipgen45(.I(unicast_address[45]), .O(unicast_address_int[45]));
   IBUF uaipgen46(.I(unicast_address[46]), .O(unicast_address_int[46]));
   IBUF uaipgen47(.I(unicast_address[47]), .O(unicast_address_int[47]));


  
endmodule
