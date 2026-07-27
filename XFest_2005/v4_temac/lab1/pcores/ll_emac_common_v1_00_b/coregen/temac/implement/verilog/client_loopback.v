/*----------------------------------------------------------------------
-- $Revision: 1.2.2.1 $ $Date: 2004/08/02 13:07:47 $
------------------------------------------------------------------------
------------------------------------------------------------------------
-- Title      : Client Side Loopback Design Example
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : client_loopback.v  
-- Author     : Xilinx Inc.
------------------------------------------------------------------------
-- Copyright (c) 2004 Xilinx Inc.
------------------------------------------------------------------------
-- Description: This is the top level module of the design example for  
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
*/



module client_loopback
  (
   // asynchronous reset     
   reset,

   // direct connection to the core's transmitter client interface.
   tx_data,
   tx_data_valid,
   tx_underrun,
   tx_ack,
   tx_clk,

   // direct connection to the core's receiver client interface.
   rx_data,
   rx_data_valid,
   rx_good_frame,
   rx_bad_frame,
   rx_clk,

   // An overflow (error condition) has occured in the FIFO.
   overflow,
   tx_retransmit,
   tx_collision
);


   input        reset;
   output [7:0] tx_data;
   output       tx_data_valid;
   output       tx_underrun;
   input        tx_ack;
   input        tx_clk;
   input  [7:0] rx_data;
   input        rx_data_valid;
   input        rx_good_frame;
   input        rx_bad_frame;
   input        rx_clk;
   output       overflow;
   input        tx_retransmit;
   input        tx_collision;

  //------------------------------------------------------------------
  // internal signals used in this design example.
  //------------------------------------------------------------------
  
  // intermediate connections between address swap module and FIFO
  wire [7:0] rx_data_to_fifo;
  wire       rx_data_valid_to_fifo;
  wire       rx_good_frame_to_fifo;
  wire       rx_bad_frame_to_fifo;

  // create a synchronous reset in the transmitter clock domain
  reg tx_pre_reset;
  reg tx_reset;

  // create a synchronous reset in the receiver clock domain
  reg rx_pre_reset;
  reg rx_reset;

  // synthesis attribute ASYNC_REG of rx_pre_reset is "TRUE";
  // synthesis attribute ASYNC_REG of tx_pre_reset is "TRUE";


  //-------------------------------------------------------------------
  // Create synchronous reset signals for use in the Address swapping 
  // and FIFO modules.  A synchronous reset signal is created in each
  // clock domain.
  //-------------------------------------------------------------------


  // Create synchronous reset in the transmitter clock domain.
  always @(posedge tx_clk, posedge reset)
  begin
    if (reset === 1'b1)
    begin
      tx_pre_reset <= 1'b1;
      tx_reset     <= 1'b1;
    end
    else
    begin
      tx_pre_reset <= 1'b0;
      tx_reset     <= tx_pre_reset;
    end
  end

  // Create synchronous reset in the receiver clock domain.
  always @(posedge rx_clk, posedge reset)
  begin
    if (reset === 1'b1)
    begin
      rx_pre_reset <= 1'b1;
      rx_reset     <= 1'b1;
    end
    else
    begin
      rx_pre_reset <= 1'b0;
      rx_reset     <= rx_pre_reset;
    end
  end


  //-------------------------------------------------------------------
  //  Instatiate the address swapping module
  //-------------------------------------------------------------------

  address_swap_module client_side_asm
    (.rx_clk(rx_clk),
     .reset(rx_reset),
     .rx_data_in(rx_data),
     .rx_data_valid_in(rx_data_valid),
     .rx_good_frame_in(rx_good_frame),
     .rx_bad_frame_in(rx_bad_frame),
     .rx_data_out(rx_data_to_fifo),
     .rx_data_valid_out(rx_data_valid_to_fifo),
     .rx_good_frame_out(rx_good_frame_to_fifo),
     .rx_bad_frame_out(rx_bad_frame_to_fifo));


  //-------------------------------------------------------------------
  // Instantiate the client side FIFO								 
  //-------------------------------------------------------------------
  fifo client_side_FIFO
    (.reset(reset),
     .tx_reset(tx_reset),
     .rx_reset(rx_reset),
     .tx_data(tx_data),
     .tx_data_valid(tx_data_valid),
     .tx_underrun(tx_underrun),
     .tx_ack(tx_ack),
     .tx_clk(tx_clk),
     .rx_data(rx_data_to_fifo),
     .rx_data_valid(rx_data_valid_to_fifo),
     .rx_good_frame(rx_good_frame_to_fifo),
     .rx_bad_frame(rx_bad_frame_to_fifo),
     .rx_clk(rx_clk),
     .overflow(),
     .tx_retransmit(tx_retransmit),
     .tx_collision(tx_collision));


endmodule
