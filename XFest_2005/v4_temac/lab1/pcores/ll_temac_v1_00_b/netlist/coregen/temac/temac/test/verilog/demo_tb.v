//----------------------------------------------------------------------
// $Revision: 1.2.2.4 $ $Date: 2004/09/07 09:39:59 $
// Title      : Demo testbench
// Project    : Tri-Mode Ethernet MAC
//----------------------------------------------------------------------
// File       : demo_tb.v
//----------------------------------------------------------------------
// Copyright (c) 2003 Xilinx Inc.
//----------------------------------------------------------------------
// Description: This testbench will exercise the ports of the MAC core
//              to demonstrate the functionality.
//----------------------------------------------------------------------
//
// This testbench performs the following operations on the MAC core 
// and its design example:

//  - The clock divide register is set for MDIO operation.
//  - Flow control is disabled on both transmit and receive.

//  - Four frames are then pushed into the receiver from the PHY 
//    interface (GMII/MII or RGMII):
//    The first is of minimum length (Length/Type = Length = 46 bytes).
//    The second frame sets Length/Type to Type = 0x8000. 
//    The third frame has an error inserted. 
//    The fourth frame only sends 4 bytes of data: the remainder of the 
//    data field is padded up to the minimum frame length i.e. 46 bytes.

//  - These frames are then parsed from the MAC into the MAC's design
//    example.  The design example provides a MAC client loopback 
//    function so that frames which are received without error will be 
//    looped back to the MAC transmitter and transmitted back to the
//    testbench.  The testbench verifies that this data matches that 
//    previously injected into the receiver.

//  - The four frames are then re-sent at both 100Mb/s and 10Mb/s. 

/*----------------------------------------------------------------------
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
*/


`timescale 1ps / 1ps




// This module abstracts the frame data for simpler manipulation
module frame_typ;

   // data field
   reg [7:0]  data  [0:61];
   reg        valid [0:61];
   reg        error [0:61];

   // FCS field for frame injected into the receiver
   reg [7:0]  rx_fcs_data  [0:3];
   reg        rx_fcs_valid [0:3];
   reg        rx_fcs_error [0:3];

   // FCS at transmitted back from the MAC.
   // This is different due to the Desination/Source address swap
   reg [7:0]  tx_fcs_data  [0:3];
   reg        tx_fcs_valid [0:3];
   reg        tx_fcs_error [0:3];

   // Indicate to the testbench that the frame contains an error
   reg        bad_frame;    

`define FRAME_TYP [8*62+62+62+8*4+4+4+8*4+4+4+1:1]

   reg `FRAME_TYP bits;

   function `FRAME_TYP tobits;
      input dummy;
      begin
	  bits = {data[ 0],  data[ 1],  data[ 2],  data[ 3],  data[ 4],
	  	      data[ 5],  data[ 6],  data[ 7],  data[ 8],  data[ 9],
	  	      data[10],  data[11],  data[12],  data[13],  data[14],
	  	      data[15],  data[16],  data[17],  data[18],  data[19],
	  	      data[20],  data[21],  data[22],  data[23],  data[24],
	  	      data[25],  data[26],  data[27],  data[28],  data[29],
	  	      data[30],  data[31],  data[32],  data[33],  data[34], 
	  	      data[35],  data[36],  data[37],  data[38],  data[39], 
	  	      data[40],  data[41],  data[42],  data[43],  data[44], 
	  	      data[45],  data[46],  data[47],  data[48],  data[49], 
	  	      data[50],  data[51],  data[52],  data[53],  data[54], 
	  	      data[55],  data[56],  data[57],  data[58],  data[59], 
	  	      data[60],  data[61],
	  	       
	          valid[ 0], valid[ 1], valid[ 2], valid[ 3], valid[ 4],
	  	      valid[ 5], valid[ 6], valid[ 7], valid[ 8], valid[ 9],
	  	      valid[10], valid[11], valid[12], valid[13], valid[14],
	  	      valid[15], valid[16], valid[17], valid[18], valid[19],
	  	      valid[20], valid[21], valid[22], valid[23], valid[24],
	  	      valid[25], valid[26], valid[27], valid[28], valid[29],
	  	      valid[30], valid[31], valid[32], valid[33], valid[34], 
	  	      valid[35], valid[36], valid[37], valid[38], valid[39], 
	  	      valid[40], valid[41], valid[42], valid[43], valid[44], 
	  	      valid[45], valid[46], valid[47], valid[48], valid[49], 
	  	      valid[50], valid[51], valid[52], valid[53], valid[54], 
	  	      valid[55], valid[56], valid[57], valid[58], valid[59], 
	  	      valid[60], valid[61], 
	  	       
	          error[ 0], error[ 1], error[ 2], error[ 3], error[ 4],
	  	      error[ 5], error[ 6], error[ 7], error[ 8], error[ 9],
	  	      error[10], error[11], error[12], error[13], error[14],
	  	      error[15], error[16], error[17], error[18], error[19],
	  	      error[20], error[21], error[22], error[23], error[24],
	  	      error[25], error[26], error[27], error[28], error[29],
	  	      error[30], error[31], error[32], error[33], error[34], 
	  	      error[35], error[36], error[37], error[38], error[39], 
	  	      error[40], error[41], error[42], error[43], error[44], 
	  	      error[45], error[46], error[47], error[48], error[49], 
	  	      error[50], error[51], error[52], error[53], error[54], 
	  	      error[55], error[56], error[57], error[58], error[59], 
	  	      error[60], error[61], 

	  	      rx_fcs_data[0], rx_fcs_data[1], rx_fcs_data[2], rx_fcs_data[3],
	  	      rx_fcs_valid[0],rx_fcs_valid[1],rx_fcs_valid[2],rx_fcs_valid[3],
	  	      rx_fcs_error[0],rx_fcs_error[1],rx_fcs_error[2],rx_fcs_error[3],
	  	      
	  	      tx_fcs_data[0], tx_fcs_data[1], tx_fcs_data[2], tx_fcs_data[3],
	  	      tx_fcs_valid[0],tx_fcs_valid[1],tx_fcs_valid[2],tx_fcs_valid[3],
	  	      tx_fcs_error[0],tx_fcs_error[1],tx_fcs_error[2],tx_fcs_error[3],
	  	      
	  	      bad_frame};
	  tobits = bits;
      end
   endfunction // tobits

   task frombits;
      input `FRAME_TYP frame;
      begin
	  bits = frame;
	         {data[ 0],  data[ 1],  data[ 2],  data[ 3],  data[ 4],
	  	      data[ 5],  data[ 6],  data[ 7],  data[ 8],  data[ 9],
	  	      data[10],  data[11],  data[12],  data[13],  data[14],
	  	      data[15],  data[16],  data[17],  data[18],  data[19],
	  	      data[20],  data[21],  data[22],  data[23],  data[24],
	  	      data[25],  data[26],  data[27],  data[28],  data[29],
	  	      data[30],  data[31],  data[32],  data[33],  data[34], 
	  	      data[35],  data[36],  data[37],  data[38],  data[39], 
	  	      data[40],  data[41],  data[42],  data[43],  data[44], 
	  	      data[45],  data[46],  data[47],  data[48],  data[49], 
	  	      data[50],  data[51],  data[52],  data[53],  data[54], 
	  	      data[55],  data[56],  data[57],  data[58],  data[59], 
	  	      data[60],  data[61],
	  	       
	          valid[ 0], valid[ 1], valid[ 2], valid[ 3], valid[ 4],
	  	      valid[ 5], valid[ 6], valid[ 7], valid[ 8], valid[ 9],
	  	      valid[10], valid[11], valid[12], valid[13], valid[14],
	  	      valid[15], valid[16], valid[17], valid[18], valid[19],
	  	      valid[20], valid[21], valid[22], valid[23], valid[24],
	  	      valid[25], valid[26], valid[27], valid[28], valid[29],
	  	      valid[30], valid[31], valid[32], valid[33], valid[34], 
	  	      valid[35], valid[36], valid[37], valid[38], valid[39], 
	  	      valid[40], valid[41], valid[42], valid[43], valid[44], 
	  	      valid[45], valid[46], valid[47], valid[48], valid[49], 
	  	      valid[50], valid[51], valid[52], valid[53], valid[54], 
	  	      valid[55], valid[56], valid[57], valid[58], valid[59], 
	  	      valid[60], valid[61], 
	  	       
	          error[ 0], error[ 1], error[ 2], error[ 3], error[ 4],
	  	      error[ 5], error[ 6], error[ 7], error[ 8], error[ 9],
	  	      error[10], error[11], error[12], error[13], error[14],
	  	      error[15], error[16], error[17], error[18], error[19],
	  	      error[20], error[21], error[22], error[23], error[24],
	  	      error[25], error[26], error[27], error[28], error[29],
	  	      error[30], error[31], error[32], error[33], error[34], 
	  	      error[35], error[36], error[37], error[38], error[39], 
	  	      error[40], error[41], error[42], error[43], error[44], 
	  	      error[45], error[46], error[47], error[48], error[49], 
	  	      error[50], error[51], error[52], error[53], error[54], 
	  	      error[55], error[56], error[57], error[58], error[59], 
	  	      error[60], error[61],
	  	      
	  	      rx_fcs_data[0], rx_fcs_data[1], rx_fcs_data[2], rx_fcs_data[3],
	  	      rx_fcs_valid[0],rx_fcs_valid[1],rx_fcs_valid[2],rx_fcs_valid[3],
	  	      rx_fcs_error[0],rx_fcs_error[1],rx_fcs_error[2],rx_fcs_error[3],
	  	      
	  	      tx_fcs_data[0], tx_fcs_data[1], tx_fcs_data[2], tx_fcs_data[3],
	  	      tx_fcs_valid[0],tx_fcs_valid[1],tx_fcs_valid[2],tx_fcs_valid[3],
	  	      tx_fcs_error[0],tx_fcs_error[1],tx_fcs_error[2],tx_fcs_error[3],
	  	      
	  	      bad_frame} = bits;
      end
   endtask // frombits
   
endmodule // frame_typ




// This module is the demonstration testbench
module testbench;


  // Define constants values....

  // Management configuration register address (0x340)
  reg [8:0] CONFIG_MANAGEMENT_ADD;
  
  // Flow control configuration register address (0x2C0)
  reg [8:0] CONFIG_FLOW_CTRL_ADD;
  
  // Receiver configuration register address	(0x240)
  reg [8:0] RECEIVER_ADD;

  // Transmitter configuration register address	(0x280)
  reg [8:0] TRANSMITTER_ADD;

  // EMAC configuration register address (0x300)
  reg [8:0] EMAC_CONFIG_ADD;
  

  // Set up constants values....
  initial
  begin

    // Management configuration register address (0x340)
    CONFIG_MANAGEMENT_ADD = 9'b101000000;
  
    // Flow control configuration register address (0x2C0)
    CONFIG_FLOW_CTRL_ADD  = 9'b011000000;
  
    // Receiver configuration register address	(0x240)
    RECEIVER_ADD          = 9'b001000000;

    // Transmitter configuration register address	(0x280)
    TRANSMITTER_ADD       = 9'b010000000;

    // Transmitter configuration register address	(0x300)
    EMAC_CONFIG_ADD       = 9'b100000000;

  end


  //--------------------------------------------------------------------
  // types to support frame data
  //--------------------------------------------------------------------

   frame_typ frame0();
   frame_typ frame1();
   frame_typ frame2();
   frame_typ frame3();

   frame_typ rx_stimulus_working_frame();
   frame_typ tx_monitor_working_frame();


  //--------------------------------------------------------------------
  // Stimulus - Frame data 
  //--------------------------------------------------------------------
  // The following constant holds the stimulus for the testbench. It is 
  // an ordered array of frames, with frame 0 the first to be injected 
  // into the core transmit interface by the testbench. 
  //--------------------------------------------------------------------
  initial
  begin
    //-----------
    // Frame 0
    //-----------
    frame0.data[0]  = 8'hDA;  frame0.valid[0]  = 1'b1;  frame0.error[0]  = 1'b0; // Destination Address (DA) 
    frame0.data[1]  = 8'h02;  frame0.valid[1]  = 1'b1;  frame0.error[1]  = 1'b0;
    frame0.data[2]  = 8'h03;  frame0.valid[2]  = 1'b1;  frame0.error[2]  = 1'b0;
    frame0.data[3]  = 8'h04;  frame0.valid[3]  = 1'b1;  frame0.error[3]  = 1'b0;
    frame0.data[4]  = 8'h05;  frame0.valid[4]  = 1'b1;  frame0.error[4]  = 1'b0;
    frame0.data[5]  = 8'h06;  frame0.valid[5]  = 1'b1;  frame0.error[5]  = 1'b0;
    frame0.data[6]  = 8'h5A;  frame0.valid[6]  = 1'b1;  frame0.error[6]  = 1'b0; // Source Address	(5A)
    frame0.data[7]  = 8'h02;  frame0.valid[7]  = 1'b1;  frame0.error[7]  = 1'b0; 
    frame0.data[8]  = 8'h03;  frame0.valid[8]  = 1'b1;  frame0.error[8]  = 1'b0; 
    frame0.data[9]  = 8'h04;  frame0.valid[9]  = 1'b1;  frame0.error[9]  = 1'b0;
    frame0.data[10] = 8'h05;  frame0.valid[10] = 1'b1;  frame0.error[10] = 1'b0;
    frame0.data[11] = 8'h06;  frame0.valid[11] = 1'b1;  frame0.error[11] = 1'b0;
    frame0.data[12] = 8'h00;  frame0.valid[12] = 1'b1;  frame0.error[12] = 1'b0;
    frame0.data[13] = 8'h2E;  frame0.valid[13] = 1'b1;  frame0.error[13] = 1'b0; // Length/Type = Length = 46
    frame0.data[14] = 8'h01;  frame0.valid[14] = 1'b1;  frame0.error[14] = 1'b0;  
    frame0.data[15] = 8'h02;  frame0.valid[15] = 1'b1;  frame0.error[15] = 1'b0;
    frame0.data[16] = 8'h03;  frame0.valid[16] = 1'b1;  frame0.error[16] = 1'b0;
    frame0.data[17] = 8'h04;  frame0.valid[17] = 1'b1;  frame0.error[17] = 1'b0;
    frame0.data[18] = 8'h05;  frame0.valid[18] = 1'b1;  frame0.error[18] = 1'b0;
    frame0.data[19] = 8'h06;  frame0.valid[19] = 1'b1;  frame0.error[19] = 1'b0;
    frame0.data[20] = 8'h07;  frame0.valid[20] = 1'b1;  frame0.error[20] = 1'b0; 
    frame0.data[21] = 8'h08;  frame0.valid[21] = 1'b1;  frame0.error[21] = 1'b0; 
    frame0.data[22] = 8'h09;  frame0.valid[22] = 1'b1;  frame0.error[22] = 1'b0;
    frame0.data[23] = 8'h0A;  frame0.valid[23] = 1'b1;  frame0.error[23] = 1'b0; 
    frame0.data[24] = 8'h0B;  frame0.valid[24] = 1'b1;  frame0.error[24] = 1'b0;
    frame0.data[25] = 8'h0C;  frame0.valid[25] = 1'b1;  frame0.error[25] = 1'b0;
    frame0.data[26] = 8'h0D;  frame0.valid[26] = 1'b1;  frame0.error[26] = 1'b0;
    frame0.data[27] = 8'h0E;  frame0.valid[27] = 1'b1;  frame0.error[27] = 1'b0;
    frame0.data[28] = 8'h0F;  frame0.valid[28] = 1'b1;  frame0.error[28] = 1'b0;
    frame0.data[29] = 8'h10;  frame0.valid[29] = 1'b1;  frame0.error[29] = 1'b0;
    frame0.data[30] = 8'h11;  frame0.valid[30] = 1'b1;  frame0.error[30] = 1'b0;
    frame0.data[31] = 8'h12;  frame0.valid[31] = 1'b1;  frame0.error[31] = 1'b0;
    frame0.data[32] = 8'h13;  frame0.valid[32] = 1'b1;  frame0.error[32] = 1'b0;
    frame0.data[33] = 8'h14;  frame0.valid[33] = 1'b1;  frame0.error[33] = 1'b0;
    frame0.data[34] = 8'h15;  frame0.valid[34] = 1'b1;  frame0.error[34] = 1'b0;
    frame0.data[35] = 8'h16;  frame0.valid[35] = 1'b1;  frame0.error[35] = 1'b0;
    frame0.data[36] = 8'h17;  frame0.valid[36] = 1'b1;  frame0.error[36] = 1'b0;
    frame0.data[37] = 8'h18;  frame0.valid[37] = 1'b1;  frame0.error[37] = 1'b0;
    frame0.data[38] = 8'h19;  frame0.valid[38] = 1'b1;  frame0.error[38] = 1'b0;
    frame0.data[39] = 8'h1A;  frame0.valid[39] = 1'b1;  frame0.error[39] = 1'b0;
    frame0.data[40] = 8'h1B;  frame0.valid[40] = 1'b1;  frame0.error[40] = 1'b0;
    frame0.data[41] = 8'h1C;  frame0.valid[41] = 1'b1;  frame0.error[41] = 1'b0;
    frame0.data[42] = 8'h1D;  frame0.valid[42] = 1'b1;  frame0.error[42] = 1'b0;
    frame0.data[43] = 8'h1E;  frame0.valid[43] = 1'b1;  frame0.error[43] = 1'b0;
    frame0.data[44] = 8'h1F;  frame0.valid[44] = 1'b1;  frame0.error[44] = 1'b0; 
    frame0.data[45] = 8'h20;  frame0.valid[45] = 1'b1;  frame0.error[45] = 1'b0;
    frame0.data[46] = 8'h21;  frame0.valid[46] = 1'b1;  frame0.error[46] = 1'b0;
    frame0.data[47] = 8'h22;  frame0.valid[47] = 1'b1;  frame0.error[47] = 1'b0;
    frame0.data[48] = 8'h23;  frame0.valid[48] = 1'b1;  frame0.error[48] = 1'b0;
    frame0.data[49] = 8'h24;  frame0.valid[49] = 1'b1;  frame0.error[49] = 1'b0;
    frame0.data[50] = 8'h25;  frame0.valid[50] = 1'b1;  frame0.error[50] = 1'b0;
    frame0.data[51] = 8'h26;  frame0.valid[51] = 1'b1;  frame0.error[51] = 1'b0; 
    frame0.data[52] = 8'h27;  frame0.valid[52] = 1'b1;  frame0.error[52] = 1'b0;
    frame0.data[53] = 8'h28;  frame0.valid[53] = 1'b1;  frame0.error[53] = 1'b0; 
    frame0.data[54] = 8'h29;  frame0.valid[54] = 1'b1;  frame0.error[54] = 1'b0;
    frame0.data[55] = 8'h2A;  frame0.valid[55] = 1'b1;  frame0.error[55] = 1'b0;
    frame0.data[56] = 8'h2B;  frame0.valid[56] = 1'b1;  frame0.error[56] = 1'b0;
    frame0.data[57] = 8'h2C;  frame0.valid[57] = 1'b1;  frame0.error[57] = 1'b0;
    frame0.data[58] = 8'h2D;  frame0.valid[58] = 1'b1;  frame0.error[58] = 1'b0;
    frame0.data[59] = 8'h2E;  frame0.valid[59] = 1'b1;  frame0.error[59] = 1'b0;	// 46th Byte of Data
    // unused
    frame0.data[60] = 8'h00;  frame0.valid[60] = 1'b0;  frame0.error[60] = 1'b0;
    frame0.data[61] = 8'h00;  frame0.valid[61] = 1'b0;  frame0.error[61] = 1'b0;

    // FCS at receiver GMII
    frame0.rx_fcs_data[0] = 8'h14; frame0.rx_fcs_valid[0] = 1'b1; frame0.rx_fcs_error[0] = 1'b0;
    frame0.rx_fcs_data[1] = 8'h19; frame0.rx_fcs_valid[1] = 1'b1; frame0.rx_fcs_error[1] = 1'b0;
    frame0.rx_fcs_data[2] = 8'hD1; frame0.rx_fcs_valid[2] = 1'b1; frame0.rx_fcs_error[2] = 1'b0;
    frame0.rx_fcs_data[3] = 8'hDD; frame0.rx_fcs_valid[3] = 1'b1; frame0.rx_fcs_error[3] = 1'b0;

    // FCS at transmitter GMII:
    // This is different due to the Desination/Source address swap
    frame0.tx_fcs_data[0] = 8'hCC; frame0.tx_fcs_valid[0] = 1'b1; frame0.tx_fcs_error[0] = 1'b0;
    frame0.tx_fcs_data[1] = 8'h43; frame0.tx_fcs_valid[1] = 1'b1; frame0.tx_fcs_error[1] = 1'b0;
    frame0.tx_fcs_data[2] = 8'h1B; frame0.tx_fcs_valid[2] = 1'b1; frame0.tx_fcs_error[2] = 1'b0;
    frame0.tx_fcs_data[3] = 8'hD6; frame0.tx_fcs_valid[3] = 1'b1; frame0.tx_fcs_error[3] = 1'b0;

    // No error in this frame
    frame0.bad_frame  = 1'b0;


    //-----------
    // Frame 1
    //-----------
    frame1.data[0]  = 8'hDA;  frame1.valid[0]  = 1'b1;  frame1.error[0]  = 1'b0; // Destination Address (DA) 
    frame1.data[1]  = 8'h02;  frame1.valid[1]  = 1'b1;  frame1.error[1]  = 1'b0;
    frame1.data[2]  = 8'h03;  frame1.valid[2]  = 1'b1;  frame1.error[2]  = 1'b0;
    frame1.data[3]  = 8'h04;  frame1.valid[3]  = 1'b1;  frame1.error[3]  = 1'b0;
    frame1.data[4]  = 8'h05;  frame1.valid[4]  = 1'b1;  frame1.error[4]  = 1'b0;
    frame1.data[5]  = 8'h06;  frame1.valid[5]  = 1'b1;  frame1.error[5]  = 1'b0;
    frame1.data[6]  = 8'h5A;  frame1.valid[6]  = 1'b1;  frame1.error[6]  = 1'b0; // Source Address	(5A)
    frame1.data[7]  = 8'h02;  frame1.valid[7]  = 1'b1;  frame1.error[7]  = 1'b0; 
    frame1.data[8]  = 8'h03;  frame1.valid[8]  = 1'b1;  frame1.error[8]  = 1'b0; 
    frame1.data[9]  = 8'h04;  frame1.valid[9]  = 1'b1;  frame1.error[9]  = 1'b0;
    frame1.data[10] = 8'h05;  frame1.valid[10] = 1'b1;  frame1.error[10] = 1'b0;
    frame1.data[11] = 8'h06;  frame1.valid[11] = 1'b1;  frame1.error[11] = 1'b0;
    frame1.data[12] = 8'h80;  frame1.valid[12] = 1'b1;  frame1.error[12] = 1'b0; // Length/Type = Type = 8000
    frame1.data[13] = 8'h00;  frame1.valid[13] = 1'b1;  frame1.error[13] = 1'b0; 
    frame1.data[14] = 8'h01;  frame1.valid[14] = 1'b1;  frame1.error[14] = 1'b0;  
    frame1.data[15] = 8'h02;  frame1.valid[15] = 1'b1;  frame1.error[15] = 1'b0;
    frame1.data[16] = 8'h03;  frame1.valid[16] = 1'b1;  frame1.error[16] = 1'b0;
    frame1.data[17] = 8'h04;  frame1.valid[17] = 1'b1;  frame1.error[17] = 1'b0;
    frame1.data[18] = 8'h05;  frame1.valid[18] = 1'b1;  frame1.error[18] = 1'b0;
    frame1.data[19] = 8'h06;  frame1.valid[19] = 1'b1;  frame1.error[19] = 1'b0;
    frame1.data[20] = 8'h07;  frame1.valid[20] = 1'b1;  frame1.error[20] = 1'b0; 
    frame1.data[21] = 8'h08;  frame1.valid[21] = 1'b1;  frame1.error[21] = 1'b0; 
    frame1.data[22] = 8'h09;  frame1.valid[22] = 1'b1;  frame1.error[22] = 1'b0;
    frame1.data[23] = 8'h0A;  frame1.valid[23] = 1'b1;  frame1.error[23] = 1'b0; 
    frame1.data[24] = 8'h0B;  frame1.valid[24] = 1'b1;  frame1.error[24] = 1'b0;
    frame1.data[25] = 8'h0C;  frame1.valid[25] = 1'b1;  frame1.error[25] = 1'b0;
    frame1.data[26] = 8'h0D;  frame1.valid[26] = 1'b1;  frame1.error[26] = 1'b0;
    frame1.data[27] = 8'h0E;  frame1.valid[27] = 1'b1;  frame1.error[27] = 1'b0;
    frame1.data[28] = 8'h0F;  frame1.valid[28] = 1'b1;  frame1.error[28] = 1'b0;
    frame1.data[29] = 8'h10;  frame1.valid[29] = 1'b1;  frame1.error[29] = 1'b0;
    frame1.data[30] = 8'h11;  frame1.valid[30] = 1'b1;  frame1.error[30] = 1'b0;
    frame1.data[31] = 8'h12;  frame1.valid[31] = 1'b1;  frame1.error[31] = 1'b0;
    frame1.data[32] = 8'h13;  frame1.valid[32] = 1'b1;  frame1.error[32] = 1'b0;
    frame1.data[33] = 8'h14;  frame1.valid[33] = 1'b1;  frame1.error[33] = 1'b0;
    frame1.data[34] = 8'h15;  frame1.valid[34] = 1'b1;  frame1.error[34] = 1'b0;
    frame1.data[35] = 8'h16;  frame1.valid[35] = 1'b1;  frame1.error[35] = 1'b0;
    frame1.data[36] = 8'h17;  frame1.valid[36] = 1'b1;  frame1.error[36] = 1'b0;
    frame1.data[37] = 8'h18;  frame1.valid[37] = 1'b1;  frame1.error[37] = 1'b0;
    frame1.data[38] = 8'h19;  frame1.valid[38] = 1'b1;  frame1.error[38] = 1'b0;
    frame1.data[39] = 8'h1A;  frame1.valid[39] = 1'b1;  frame1.error[39] = 1'b0;
    frame1.data[40] = 8'h1B;  frame1.valid[40] = 1'b1;  frame1.error[40] = 1'b0;
    frame1.data[41] = 8'h1C;  frame1.valid[41] = 1'b1;  frame1.error[41] = 1'b0;
    frame1.data[42] = 8'h1D;  frame1.valid[42] = 1'b1;  frame1.error[42] = 1'b0;
    frame1.data[43] = 8'h1E;  frame1.valid[43] = 1'b1;  frame1.error[43] = 1'b0;
    frame1.data[44] = 8'h1F;  frame1.valid[44] = 1'b1;  frame1.error[44] = 1'b0; 
    frame1.data[45] = 8'h20;  frame1.valid[45] = 1'b1;  frame1.error[45] = 1'b0;
    frame1.data[46] = 8'h21;  frame1.valid[46] = 1'b1;  frame1.error[46] = 1'b0;
    frame1.data[47] = 8'h22;  frame1.valid[47] = 1'b1;  frame1.error[47] = 1'b0;
    frame1.data[48] = 8'h23;  frame1.valid[48] = 1'b1;  frame1.error[48] = 1'b0;
    frame1.data[49] = 8'h24;  frame1.valid[49] = 1'b1;  frame1.error[49] = 1'b0;
    frame1.data[50] = 8'h25;  frame1.valid[50] = 1'b1;  frame1.error[50] = 1'b0;
    frame1.data[51] = 8'h26;  frame1.valid[51] = 1'b1;  frame1.error[51] = 1'b0; 
    frame1.data[52] = 8'h27;  frame1.valid[52] = 1'b1;  frame1.error[52] = 1'b0;
    frame1.data[53] = 8'h28;  frame1.valid[53] = 1'b1;  frame1.error[53] = 1'b0; 
    frame1.data[54] = 8'h29;  frame1.valid[54] = 1'b1;  frame1.error[54] = 1'b0;
    frame1.data[55] = 8'h2A;  frame1.valid[55] = 1'b1;  frame1.error[55] = 1'b0;
    frame1.data[56] = 8'h2B;  frame1.valid[56] = 1'b1;  frame1.error[56] = 1'b0;
    frame1.data[57] = 8'h2C;  frame1.valid[57] = 1'b1;  frame1.error[57] = 1'b0;
    frame1.data[58] = 8'h2D;  frame1.valid[58] = 1'b1;  frame1.error[58] = 1'b0;
    frame1.data[59] = 8'h2E;  frame1.valid[59] = 1'b1;  frame1.error[59] = 1'b0; 
    frame1.data[60] = 8'h2F;  frame1.valid[60] = 1'b1;  frame1.error[60] = 1'b0; // 47th Data byte
    // unused
    frame1.data[61] = 8'h00;  frame1.valid[61] = 1'b0;  frame1.error[61] = 1'b0;

    // FCS at receiver GMII
    frame1.rx_fcs_data[0] = 8'h33; frame1.rx_fcs_valid[0] = 1'b1; frame1.rx_fcs_error[0] = 1'b0;
    frame1.rx_fcs_data[1] = 8'hA9; frame1.rx_fcs_valid[1] = 1'b1; frame1.rx_fcs_error[1] = 1'b0;
    frame1.rx_fcs_data[2] = 8'hAF; frame1.rx_fcs_valid[2] = 1'b1; frame1.rx_fcs_error[2] = 1'b0;
    frame1.rx_fcs_data[3] = 8'h1D; frame1.rx_fcs_valid[3] = 1'b1; frame1.rx_fcs_error[3] = 1'b0;

    // FCS at transmitter GMII:
    // This is different due to the Desination/Source address swap
    frame1.tx_fcs_data[0] = 8'h8F; frame1.tx_fcs_valid[0] = 1'b1; frame1.tx_fcs_error[0] = 1'b0;
    frame1.tx_fcs_data[1] = 8'h39; frame1.tx_fcs_valid[1] = 1'b1; frame1.tx_fcs_error[1] = 1'b0;
    frame1.tx_fcs_data[2] = 8'hAC; frame1.tx_fcs_valid[2] = 1'b1; frame1.tx_fcs_error[2] = 1'b0;
    frame1.tx_fcs_data[3] = 8'h95; frame1.tx_fcs_valid[3] = 1'b1; frame1.tx_fcs_error[3] = 1'b0;

    // No error in this frame
    frame1.bad_frame  = 1'b0;


    //-----------
    // Frame 2
    //-----------
    frame2.data[0]  = 8'hDA;  frame2.valid[0]  = 1'b1;  frame2.error[0]  = 1'b0; // Destination Address (DA) 
    frame2.data[1]  = 8'h02;  frame2.valid[1]  = 1'b1;  frame2.error[1]  = 1'b0;
    frame2.data[2]  = 8'h03;  frame2.valid[2]  = 1'b1;  frame2.error[2]  = 1'b0;
    frame2.data[3]  = 8'h04;  frame2.valid[3]  = 1'b1;  frame2.error[3]  = 1'b0;
    frame2.data[4]  = 8'h05;  frame2.valid[4]  = 1'b1;  frame2.error[4]  = 1'b0;
    frame2.data[5]  = 8'h06;  frame2.valid[5]  = 1'b1;  frame2.error[5]  = 1'b0;
    frame2.data[6]  = 8'h5A;  frame2.valid[6]  = 1'b1;  frame2.error[6]  = 1'b0; // Source Address	(5A)
    frame2.data[7]  = 8'h02;  frame2.valid[7]  = 1'b1;  frame2.error[7]  = 1'b0;  
    frame2.data[8]  = 8'h03;  frame2.valid[8]  = 1'b1;  frame2.error[8]  = 1'b0;  
    frame2.data[9]  = 8'h04;  frame2.valid[9]  = 1'b1;  frame2.error[9]  = 1'b0;
    frame2.data[10] = 8'h05;  frame2.valid[10] = 1'b1;  frame2.error[10] = 1'b0;
    frame2.data[11] = 8'h06;  frame2.valid[11] = 1'b1;  frame2.error[11] = 1'b0;
    frame2.data[12] = 8'h00;  frame2.valid[12] = 1'b1;  frame2.error[12] = 1'b0;
    frame2.data[13] = 8'h2E;  frame2.valid[13] = 1'b1;  frame2.error[13] = 1'b0; // Length/Type = Length = 46
    frame2.data[14] = 8'h01;  frame2.valid[14] = 1'b1;  frame2.error[14] = 1'b0;  
    frame2.data[15] = 8'h02;  frame2.valid[15] = 1'b1;  frame2.error[15] = 1'b0;
    frame2.data[16] = 8'h03;  frame2.valid[16] = 1'b1;  frame2.error[16] = 1'b0;
    frame2.data[17] = 8'h00;  frame2.valid[17] = 1'b1;  frame2.error[17] = 1'b0; // Underrun this frame
    frame2.data[18] = 8'h00;  frame2.valid[18] = 1'b1;  frame2.error[18] = 1'b0;
    frame2.data[19] = 8'h00;  frame2.valid[19] = 1'b1;  frame2.error[19] = 1'b0;
    frame2.data[20] = 8'h00;  frame2.valid[20] = 1'b1;  frame2.error[20] = 1'b0;
    frame2.data[21] = 8'h00;  frame2.valid[21] = 1'b1;  frame2.error[21] = 1'b0; 
    frame2.data[22] = 8'h00;  frame2.valid[22] = 1'b1;  frame2.error[22] = 1'b0;
    frame2.data[23] = 8'h00;  frame2.valid[23] = 1'b1;  frame2.error[23] = 1'b1; // Error asserted 
    frame2.data[24] = 8'h00;  frame2.valid[24] = 1'b1;  frame2.error[24] = 1'b0;
    frame2.data[25] = 8'h00;  frame2.valid[25] = 1'b1;  frame2.error[25] = 1'b0;
    frame2.data[26] = 8'h00;  frame2.valid[26] = 1'b1;  frame2.error[26] = 1'b0;
    frame2.data[27] = 8'h00;  frame2.valid[27] = 1'b1;  frame2.error[27] = 1'b0;
    frame2.data[28] = 8'h00;  frame2.valid[28] = 1'b1;  frame2.error[28] = 1'b0;
    frame2.data[29] = 8'h00;  frame2.valid[29] = 1'b1;  frame2.error[29] = 1'b0;
    frame2.data[30] = 8'h00;  frame2.valid[30] = 1'b1;  frame2.error[30] = 1'b0;
    frame2.data[31] = 8'h00;  frame2.valid[31] = 1'b1;  frame2.error[31] = 1'b0;
    frame2.data[32] = 8'h00;  frame2.valid[32] = 1'b1;  frame2.error[32] = 1'b0;
    frame2.data[33] = 8'h00;  frame2.valid[33] = 1'b1;  frame2.error[33] = 1'b0;
    frame2.data[34] = 8'h00;  frame2.valid[34] = 1'b1;  frame2.error[34] = 1'b0;
    frame2.data[35] = 8'h00;  frame2.valid[35] = 1'b1;  frame2.error[35] = 1'b0;
    frame2.data[36] = 8'h00;  frame2.valid[36] = 1'b1;  frame2.error[36] = 1'b0;
    frame2.data[37] = 8'h00;  frame2.valid[37] = 1'b1;  frame2.error[37] = 1'b0;
    frame2.data[38] = 8'h00;  frame2.valid[38] = 1'b1;  frame2.error[38] = 1'b0;
    frame2.data[39] = 8'h00;  frame2.valid[39] = 1'b1;  frame2.error[39] = 1'b0;
    frame2.data[40] = 8'h00;  frame2.valid[40] = 1'b1;  frame2.error[40] = 1'b0;
    frame2.data[41] = 8'h00;  frame2.valid[41] = 1'b1;  frame2.error[41] = 1'b0;
    frame2.data[42] = 8'h00;  frame2.valid[42] = 1'b1;  frame2.error[42] = 1'b0;
    frame2.data[43] = 8'h00;  frame2.valid[43] = 1'b1;  frame2.error[43] = 1'b0;
    frame2.data[44] = 8'h00;  frame2.valid[44] = 1'b1;  frame2.error[44] = 1'b0; 
    frame2.data[45] = 8'h00;  frame2.valid[45] = 1'b1;  frame2.error[45] = 1'b0;
    frame2.data[46] = 8'h00;  frame2.valid[46] = 1'b1;  frame2.error[46] = 1'b0;
    frame2.data[47] = 8'h00;  frame2.valid[47] = 1'b1;  frame2.error[47] = 1'b0; 
    frame2.data[48] = 8'h00;  frame2.valid[48] = 1'b1;  frame2.error[48] = 1'b0;
    frame2.data[49] = 8'h00;  frame2.valid[49] = 1'b1;  frame2.error[49] = 1'b0;
    frame2.data[50] = 8'h00;  frame2.valid[50] = 1'b1;  frame2.error[50] = 1'b0;
    frame2.data[51] = 8'h00;  frame2.valid[51] = 1'b1;  frame2.error[51] = 1'b0; 
    frame2.data[52] = 8'h00;  frame2.valid[52] = 1'b1;  frame2.error[52] = 1'b0;
    frame2.data[53] = 8'h00;  frame2.valid[53] = 1'b1;  frame2.error[53] = 1'b0; 
    frame2.data[54] = 8'h00;  frame2.valid[54] = 1'b1;  frame2.error[54] = 1'b0;
    frame2.data[55] = 8'h00;  frame2.valid[55] = 1'b1;  frame2.error[55] = 1'b0;
    frame2.data[56] = 8'h00;  frame2.valid[56] = 1'b1;  frame2.error[56] = 1'b0;
    frame2.data[57] = 8'h00;  frame2.valid[57] = 1'b1;  frame2.error[57] = 1'b0;
    frame2.data[58] = 8'h00;  frame2.valid[58] = 1'b1;  frame2.error[58] = 1'b0;
    frame2.data[59] = 8'h00;  frame2.valid[59] = 1'b1;  frame2.error[59] = 1'b0;
    // unused
    frame2.data[60] = 8'h00;  frame2.valid[60] = 1'b0;  frame2.error[60] = 1'b0;
    frame2.data[61] = 8'h00;  frame2.valid[61] = 1'b0;  frame2.error[61] = 1'b0;
    												    
    // FCS at receiver GMII
    frame2.rx_fcs_data[0] = 8'h43; frame2.rx_fcs_valid[0] = 1'b1; frame2.rx_fcs_error[0] = 1'b0;
    frame2.rx_fcs_data[1] = 8'h25; frame2.rx_fcs_valid[1] = 1'b1; frame2.rx_fcs_error[1] = 1'b0;
    frame2.rx_fcs_data[2] = 8'hF8; frame2.rx_fcs_valid[2] = 1'b1; frame2.rx_fcs_error[2] = 1'b0;
    frame2.rx_fcs_data[3] = 8'h8A; frame2.rx_fcs_valid[3] = 1'b1; frame2.rx_fcs_error[3] = 1'b0;

    // FCS at transmitter GMII:
    // This is different due to the Desination/Source address swap
    frame2.tx_fcs_data[0] = 8'h9B; frame2.tx_fcs_valid[0] = 1'b1; frame2.tx_fcs_error[0] = 1'b0;
    frame2.tx_fcs_data[1] = 8'h7F; frame2.tx_fcs_valid[1] = 1'b1; frame2.tx_fcs_error[1] = 1'b0;
    frame2.tx_fcs_data[2] = 8'h32; frame2.tx_fcs_valid[2] = 1'b1; frame2.tx_fcs_error[2] = 1'b0;
    frame2.tx_fcs_data[3] = 8'h81; frame2.tx_fcs_valid[3] = 1'b1; frame2.tx_fcs_error[3] = 1'b0;

    // Error this frame
    frame2.bad_frame  = 1'b1;


    //-----------
    // Frame 3
    //-----------
    frame3.data[0]  = 8'hDA;  frame3.valid[0]  = 1'b1;  frame3.error[0]  = 1'b0; // Destination Address (DA) 
    frame3.data[1]  = 8'h02;  frame3.valid[1]  = 1'b1;  frame3.error[1]  = 1'b0;
    frame3.data[2]  = 8'h03;  frame3.valid[2]  = 1'b1;  frame3.error[2]  = 1'b0;
    frame3.data[3]  = 8'h04;  frame3.valid[3]  = 1'b1;  frame3.error[3]  = 1'b0;
    frame3.data[4]  = 8'h05;  frame3.valid[4]  = 1'b1;  frame3.error[4]  = 1'b0;
    frame3.data[5]  = 8'h06;  frame3.valid[5]  = 1'b1;  frame3.error[5]  = 1'b0;
    frame3.data[6]  = 8'h5A;  frame3.valid[6]  = 1'b1;  frame3.error[6]  = 1'b0; // Source Address	(5A)
    frame3.data[7]  = 8'h02;  frame3.valid[7]  = 1'b1;  frame3.error[7]  = 1'b0; 
    frame3.data[8]  = 8'h03;  frame3.valid[8]  = 1'b1;  frame3.error[8]  = 1'b0; 
    frame3.data[9]  = 8'h04;  frame3.valid[9]  = 1'b1;  frame3.error[9]  = 1'b0;
    frame3.data[10] = 8'h05;  frame3.valid[10] = 1'b1;  frame3.error[10] = 1'b0;
    frame3.data[11] = 8'h06;  frame3.valid[11] = 1'b1;  frame3.error[11] = 1'b0;
    frame3.data[12] = 8'h00;  frame3.valid[12] = 1'b1;  frame3.error[12] = 1'b0;
    frame3.data[13] = 8'h03;  frame3.valid[13] = 1'b1;  frame3.error[13] = 1'b0; // Length/Type = Length = 03
    frame3.data[14] = 8'h01;  frame3.valid[14] = 1'b1;  frame3.error[14] = 1'b0; // Therefore padding is required 
    frame3.data[15] = 8'h02;  frame3.valid[15] = 1'b1;  frame3.error[15] = 1'b0; 
    frame3.data[16] = 8'h03;  frame3.valid[16] = 1'b1;  frame3.error[16] = 1'b0;
    frame3.data[17] = 8'h00;  frame3.valid[17] = 1'b1;  frame3.error[17] = 1'b0; // Padding starts here
    frame3.data[18] = 8'h00;  frame3.valid[18] = 1'b1;  frame3.error[18] = 1'b0;
    frame3.data[19] = 8'h00;  frame3.valid[19] = 1'b1;  frame3.error[19] = 1'b0;
    frame3.data[20] = 8'h00;  frame3.valid[20] = 1'b1;  frame3.error[20] = 1'b0;
    frame3.data[21] = 8'h00;  frame3.valid[21] = 1'b1;  frame3.error[21] = 1'b0; 
    frame3.data[22] = 8'h00;  frame3.valid[22] = 1'b1;  frame3.error[22] = 1'b0;	
    frame3.data[23] = 8'h00;  frame3.valid[23] = 1'b1;  frame3.error[23] = 1'b0; 
    frame3.data[24] = 8'h00;  frame3.valid[24] = 1'b1;  frame3.error[24] = 1'b0;
    frame3.data[25] = 8'h00;  frame3.valid[25] = 1'b1;  frame3.error[25] = 1'b0;	
    frame3.data[26] = 8'h00;  frame3.valid[26] = 1'b1;  frame3.error[26] = 1'b0;
    frame3.data[27] = 8'h00;  frame3.valid[27] = 1'b1;  frame3.error[27] = 1'b0;
    frame3.data[28] = 8'h00;  frame3.valid[28] = 1'b1;  frame3.error[28] = 1'b0;
    frame3.data[29] = 8'h00;  frame3.valid[29] = 1'b1;  frame3.error[29] = 1'b0;
    frame3.data[30] = 8'h00;  frame3.valid[30] = 1'b1;  frame3.error[30] = 1'b0;
    frame3.data[31] = 8'h00;  frame3.valid[31] = 1'b1;  frame3.error[31] = 1'b0;
    frame3.data[32] = 8'h00;  frame3.valid[32] = 1'b1;  frame3.error[32] = 1'b0;
    frame3.data[33] = 8'h00;  frame3.valid[33] = 1'b1;  frame3.error[33] = 1'b0;
    frame3.data[34] = 8'h00;  frame3.valid[34] = 1'b1;  frame3.error[34] = 1'b0;
    frame3.data[35] = 8'h00;  frame3.valid[35] = 1'b1;  frame3.error[35] = 1'b0;
    frame3.data[36] = 8'h00;  frame3.valid[36] = 1'b1;  frame3.error[36] = 1'b0;
    frame3.data[37] = 8'h00;  frame3.valid[37] = 1'b1;  frame3.error[37] = 1'b0;
    frame3.data[38] = 8'h00;  frame3.valid[38] = 1'b1;  frame3.error[38] = 1'b0;
    frame3.data[39] = 8'h00;  frame3.valid[39] = 1'b1;  frame3.error[39] = 1'b0;
    frame3.data[40] = 8'h00;  frame3.valid[40] = 1'b1;  frame3.error[40] = 1'b0;
    frame3.data[41] = 8'h00;  frame3.valid[41] = 1'b1;  frame3.error[41] = 1'b0;
    frame3.data[42] = 8'h00;  frame3.valid[42] = 1'b1;  frame3.error[42] = 1'b0;
    frame3.data[43] = 8'h00;  frame3.valid[43] = 1'b1;  frame3.error[43] = 1'b0;
    frame3.data[44] = 8'h00;  frame3.valid[44] = 1'b1;  frame3.error[44] = 1'b0; 
    frame3.data[45] = 8'h00;  frame3.valid[45] = 1'b1;  frame3.error[45] = 1'b0;
    frame3.data[46] = 8'h00;  frame3.valid[46] = 1'b1;  frame3.error[46] = 1'b0;
    frame3.data[47] = 8'h00;  frame3.valid[47] = 1'b1;  frame3.error[47] = 1'b0; 
    frame3.data[48] = 8'h00;  frame3.valid[48] = 1'b1;  frame3.error[48] = 1'b0;
    frame3.data[49] = 8'h00;  frame3.valid[49] = 1'b1;  frame3.error[49] = 1'b0;
    frame3.data[50] = 8'h00;  frame3.valid[50] = 1'b1;  frame3.error[50] = 1'b0;
    frame3.data[51] = 8'h00;  frame3.valid[51] = 1'b1;  frame3.error[51] = 1'b0; 
    frame3.data[52] = 8'h00;  frame3.valid[52] = 1'b1;  frame3.error[52] = 1'b0;
    frame3.data[53] = 8'h00;  frame3.valid[53] = 1'b1;  frame3.error[53] = 1'b0; 
    frame3.data[54] = 8'h00;  frame3.valid[54] = 1'b1;  frame3.error[54] = 1'b0;
    frame3.data[55] = 8'h00;  frame3.valid[55] = 1'b1;  frame3.error[55] = 1'b0;
    frame3.data[56] = 8'h00;  frame3.valid[56] = 1'b1;  frame3.error[56] = 1'b0;
    frame3.data[57] = 8'h00;  frame3.valid[57] = 1'b1;  frame3.error[57] = 1'b0;
    frame3.data[58] = 8'h00;  frame3.valid[58] = 1'b1;  frame3.error[58] = 1'b0;
    frame3.data[59] = 8'h00;  frame3.valid[59] = 1'b1;  frame3.error[59] = 1'b0;
    // unused
    frame3.data[60] = 8'h00;  frame3.valid[60] = 1'b0;  frame3.error[60] = 1'b0;
    frame3.data[61] = 8'h00;  frame3.valid[61] = 1'b0;  frame3.error[61] = 1'b0;

    // FCS at receiver GMII
    frame3.rx_fcs_data[0] = 8'h73; frame3.rx_fcs_valid[0] = 1'b1; frame3.rx_fcs_error[0] = 1'b0;
    frame3.rx_fcs_data[1] = 8'h00; frame3.rx_fcs_valid[1] = 1'b1; frame3.rx_fcs_error[1] = 1'b0;
    frame3.rx_fcs_data[2] = 8'h75; frame3.rx_fcs_valid[2] = 1'b1; frame3.rx_fcs_error[2] = 1'b0;
    frame3.rx_fcs_data[3] = 8'h22; frame3.rx_fcs_valid[3] = 1'b1; frame3.rx_fcs_error[3] = 1'b0;

    // FCS at transmitter GMII:
    // This is different due to the Desination/Source address swap
    frame3.tx_fcs_data[0] = 8'hAB; frame3.tx_fcs_valid[0] = 1'b1; frame3.tx_fcs_error[0] = 1'b0;
    frame3.tx_fcs_data[1] = 8'h5A; frame3.tx_fcs_valid[1] = 1'b1; frame3.tx_fcs_error[1] = 1'b0;
    frame3.tx_fcs_data[2] = 8'hBF; frame3.tx_fcs_valid[2] = 1'b1; frame3.tx_fcs_error[2] = 1'b0;
    frame3.tx_fcs_data[3] = 8'h29; frame3.tx_fcs_valid[3] = 1'b1; frame3.tx_fcs_error[3] = 1'b0;

    // No error in this frame
    frame3.bad_frame  = 1'b0;

  end




  // Delay to provide setup and hold timing at the GMII/RGMII.
  parameter dly = 6000;  // 4000 ps


  // testbench signals
  reg         reset;                
  wire        tx_clk;               
  reg  [7:0]  tx_ifg_delay;         
  wire [31:0] tx_statistics_vector; 
  wire        tx_statistics_valid;  
  wire        rx_clk;               
  wire [26:0] rx_statistics_vector; 
  wire        rx_statistics_valid;  
  wire [15:0] pause_val;            
  wire        pause_req;            
  reg         host_clk;             
  reg  [1:0]  host_opcode;    
  reg  [9:0]  host_addr;      
  reg  [31:0] host_wr_data;  
  wire [31:0] host_rd_data;  
  reg         host_miim_sel;        
  reg         host_req;             
  wire        host_miim_rdy;        
  wire        mdc;                  
  wire        mdio_in;              
  wire        mdio_out;             
  wire        mdio_tri;
  reg         gtx_clk;              
  wire        gmii_tx_clk;          
  wire        gmii_tx_en;           
  wire        gmii_tx_er;           
  wire [7:0]  gmii_txd;             
  wire        gmii_rx_clk;          
  reg         gmii_rx_dv;           
  reg         gmii_rx_er;           
  reg  [7:0]  gmii_rxd;

  reg         mii_tx_clk100;
  reg         mii_tx_clk10;
  reg         mii_tx_clk;

  wire        gmii_col;
  wire        gmii_crs;
  
    wire [47:0] unicast_address;
  assign unicast_address = 48'h0605040302DA;
  
  // testbench control semaphores
  reg  management_config_finished;
  reg  tx_monitor_finished_1G;
  reg  tx_monitor_finished_10M;
  reg  tx_monitor_finished_100M;
  wire test_half_duplex;

  reg [1:0] current_speed;

  assign test_half_duplex = 1'b0;

  //--------------------------------------------------------------------
  // Wire up Device Under Test
  //--------------------------------------------------------------------
  netlist dut
     (.reset(reset),
      //------------------------------------------------------------------------
      //-- Receiver Interface.
      //------------------------------------------------------------------------
      .rx_clk(rx_clk),
      .rx_statistics_vector(rx_statistics_vector),
      .rx_statistics_valid(rx_statistics_valid),  
      //------------------------------------------------------------------------
      //-- Transmitter Interface
      //------------------------------------------------------------------------
      .tx_clk(tx_clk),
      .tx_ifg_delay(tx_ifg_delay),        
      .tx_statistics_vector(tx_statistics_vector),
      .tx_statistics_valid(tx_statistics_valid), 
      //------------------------------------------------------------------------
      //-- Flow Control
      //------------------------------------------------------------------------
      .pause_req(pause_req),
      .pause_val(pause_val),
      //------------------------------------------------------------------------
      //-- GMII Interface
      //------------------------------------------------------------------------
      .gtx_clk(gtx_clk),

      .gmii_txd(gmii_txd),
      .gmii_tx_en(gmii_tx_en),
      .gmii_tx_er(gmii_tx_er),
      .gmii_tx_clk(gmii_tx_clk),
      .gmii_rxd(gmii_rxd),
      .gmii_rx_dv(gmii_rx_dv),
      .gmii_rx_er(gmii_rx_er),
      .gmii_rx_clk(gmii_rx_clk),
      .gmii_crs(gmii_crs),
      .gmii_col(gmii_col),
      .mii_tx_clk(mii_tx_clk), 
      .unicast_address(unicast_address),
      //------------------------------------------------------------------------
      //-- MDIO Interface
      //------------------------------------------------------------------------
      .mdc(mdc),
      .mdio_in(mdio_in),  
      .mdio_out(mdio_out),
      .mdio_tri(mdio_tri),     
      //------------------------------------------------------------------------
      //-- Host Interface
      //------------------------------------------------------------------------
      .host_clk(host_clk),
      .host_opcode(host_opcode),
      .host_addr(host_addr),
      .host_wr_data(host_wr_data),
      .host_rd_data(host_rd_data),
      .host_miim_sel(host_miim_sel),
      .host_req(host_req),
      .host_miim_rdy(host_miim_rdy)
       );
  
  
  //--------------------------------------------------------------------
  // Flow Control held inactive
  //--------------------------------------------------------------------
  assign pause_req = 1'b0;
  assign pause_val = 16'h0;

  //--------------------------------------------------------------------
  // Simulate the MDIO_IN port floating high
  //--------------------------------------------------------------------
  assign mdio_in = 1'b1;

  //--------------------------------------------------------------------
  // Clock drivers
  //--------------------------------------------------------------------
  initial                 // drives HOST_CLK at one third the frequency of TX_CLK/RX_CLK
  begin
    host_clk <= 1'b0;
	#2000;
    forever
    begin	 
      host_clk <= 1'b0;
      #12000;
      host_clk <= 1'b1;
      #12000;
    end
  end

  initial                   // drives gtx_clk at 125 MHz
  begin
    gtx_clk <= 1'b0;
	#80000;
    forever
    begin	 
      gtx_clk <= 1'b0;
      #4000;
      gtx_clk <= 1'b1;
      #4000;
    end
  end

  initial                   // drives mii_tx_clk at 25 MHz
  begin
    mii_tx_clk100 <= 1'b0;
    #20000;
    forever
    begin
      mii_tx_clk100 <= 1'b0;
      #20000;
      mii_tx_clk100 <= 1'b1;
      #20000;
    end
  end

  initial                   // drives mii_tx_clk at 2.5 MHz
  begin
    mii_tx_clk10 <= 1'b0;
    #10000;
    forever
    begin
      mii_tx_clk10 <= 1'b0;
      #200000;
      mii_tx_clk10 <= 1'b1;
      #200000;
    end
  end

  always @(mii_tx_clk10, mii_tx_clk100, current_speed)
  begin
    if (current_speed == 2'b00)
      mii_tx_clk = mii_tx_clk10;
    else
      mii_tx_clk = mii_tx_clk100;
  end


  
  assign gmii_rx_clk = gmii_tx_clk;
  

  assign gmii_col = (gmii_tx_en | gmii_tx_er) & (gmii_rx_dv | gmii_rx_er);
  assign gmii_crs = (gmii_tx_en | gmii_tx_er) | (gmii_rx_dv | gmii_rx_er);

  //---------------------------------------------------------------------------
  //-- If the simulation is still going after 500 us then 
  //-- something has gone wrong
  //---------------------------------------------------------------------------
  initial
  begin
    #500000000;
    $display("** error: Simulation Running Forever");
    $stop;
  end

  //--------------------------------------------------------------------
  // Management process. This process sets up the configuration by 
  // turning off flow control, then checks gathered statistics at the 
  // end of transmission
  //--------------------------------------------------------------------

  initial
  begin : p_management  
    integer I;
    host_req       <= 1'b0;
    host_miim_sel  <= 1'b0;
    host_opcode    <= 2'b11;
    host_addr      <= 32'h0;
    host_wr_data   <= 32'h0;


    current_speed <= 2'b10;
    // reset the core
    $display("** Note: Resetting core...");
      
    reset <= 1'b1;
    #200000

    reset <= 1'b0;
	#500000
	$display("** Note: Timing checks are valid");

    //------------------------------------------------------------------
    // set up MDC frequency. Write 2E to Management configuration  
    // (register Add=340). This will enable MDIO and set MDC to 2.3 MHz
    //------------------------------------------------------------------
    $display("** Note: Setting MDC Frequency to 2.3MHZ....");

    // set CLOCK_DIVIDE value to 9 dec. for 41.66. MHz HOST_CLK and enable MDIO
    @(negedge host_clk)
    host_addr[9]   <= 1'b1;
    host_addr[8:0] <= CONFIG_MANAGEMENT_ADD;
    host_miim_sel  <= 1'b0;
    host_opcode    <= 2'b01;
    host_wr_data   <= 32'b00000000000000000000000001001001;

    //------------------------------------------------------------------
    // Reading Management Configuration Register (Add=340).  
    //------------------------------------------------------------------
    $display("** Note: Reading Management Configuration  Register....");

    // Read from management configuration register
    @(negedge host_clk)
    host_addr[9]   <= 1'b1;
    host_addr[8:0] <= CONFIG_MANAGEMENT_ADD;
    host_miim_sel  <= 1'b0;
    host_opcode    <= 2'b11;

    //------------------------------------------------------------------
    // Disable Flow Control. Set top 3 bits of the flow control 
    // configuration register (Add=2C0) to zero therefore disabling tx 
    // and rx flow control. 
    //------------------------------------------------------------------
    $display("** Note: Disabling tx and rx flow control...");

    // Turn off flow control by writing relevant bits into the register    
    @(negedge host_clk)
    host_addr[9]   <= 1'b1;
    host_addr[8:0] <= CONFIG_FLOW_CTRL_ADD;
    host_miim_sel  <= 1'b0;
    host_opcode    <= 2'b01;
    host_wr_data   <= 32'b00000000000000000000000000000000;

    //------------------------------------------------------------------
    // Reading Flow Control Configuration Register (Add=2C0).  
    //------------------------------------------------------------------
    $display("** Note: Reading Flow Control Configuration  Register....");

    // Read from flow control register
    @(negedge host_clk)
    host_addr[9]   <= 1'b1;
    host_addr[8:0] <= CONFIG_FLOW_CTRL_ADD;
    host_miim_sel  <= 1'b0;
    host_opcode    <= 2'b11;

    @(negedge host_clk)

    if (test_half_duplex == 1'b1)
    begin
      $display("Putting device into half duplex mode...."); 
      @(negedge host_clk)
      host_addr[9]          <= 1'b1;
      host_miim_sel         <= 1'b0;
      host_opcode           <= 2'b11;
      host_addr[8:0]        <= TRANSMITTER_ADD;
      @(negedge host_clk)
      // set tx duplex mode
      host_wr_data          <= 32'b00010100000000000000000000000000;
      host_opcode           <= 2'b01;
      @(negedge host_clk)
      host_addr[9]          <= 1'b1;
      host_miim_sel         <= 1'b0;
      host_opcode           <= 2'b11;
      host_addr[8:0]        <= RECEIVER_ADD;
      @(negedge host_clk)
      // set rx duplex mode
      host_wr_data          <= 32'b00010100000000000000000000000000;
      host_opcode           <= 2'b01;
      @(negedge host_clk);
    end

    // Signal that configuration is complete.  Other processes will now
    // be allowed to run.
    management_config_finished = 1;

    // Wait for monitor process to complete following the end of frame
    // reception and transmission.
    wait (tx_monitor_finished_1G == 1);

    $display("Setting speed to 100Mb/s...."); 
    current_speed <= 2'b01;    
    @(negedge host_clk)
    host_addr[9]          <= 1'b1;
    host_miim_sel         <= 1'b0;
    host_opcode           <= 2'b11;
    host_addr[8:0]        <= EMAC_CONFIG_ADD;
    @(negedge host_clk)
    // set speed
    host_wr_data          <= 32'b01000000000000000000000000000000;
    host_opcode           <= 2'b01;
    @(negedge host_clk)
    current_speed <= 2'b01;
    #100000;

    wait (tx_monitor_finished_100M == 1);

    $display("Setting speed to 10Mb/s...."); 
    @(negedge host_clk)
    host_addr[9]          <= 1'b1;
    host_miim_sel         <= 1'b0;
    host_opcode           <= 2'b11;
    host_addr[8:0]        <= EMAC_CONFIG_ADD;
    @(negedge host_clk)
    // set speed
    host_wr_data          <= 32'b00000000000000000000000000000000;
    host_opcode           <= 2'b01;
    @(negedge host_clk)
    current_speed <= 2'b00;
    #100000;

    wait (tx_monitor_finished_10M == 1);

    // Our work here is done
    $display("** failure: Simulation Stopped");
    $stop;

  end // p_management



  //--------------------------------------------------------------------
  // Stimulus process. This process will inject frames of data into the
  // PHY side of the receiver.
  //--------------------------------------------------------------------

  //  A task to inject the current frame (1G mode)
  task rx_stimulus_send_frame_1G;
    input   `FRAME_TYP frame;
    integer column_index;
    integer I;
    begin
      // import the frame into scratch space
      rx_stimulus_working_frame.frombits(frame);

	  column_index = 0;

      // Adding the preamble field
      for (I = 0; I < 7; I = I + 1)
      begin
        #dly; 
        gmii_rxd   <= 8'h55;
        gmii_rx_dv <= 1'b1;
        @(posedge gmii_rx_clk);
      end

      // Adding the Start of Frame Delimiter (SFD)
      #dly; 
      gmii_rxd   <= 8'hD5;
      gmii_rx_dv <= 1'b1;
      @(posedge gmii_rx_clk);

      // loop over columns in frame.
      while (rx_stimulus_working_frame.valid[column_index] !== 1'b0)
      begin
        // send one column of data
        #dly;
        gmii_rxd    <= rx_stimulus_working_frame.data[column_index];	 
        gmii_rx_dv  <= rx_stimulus_working_frame.valid[column_index];
        gmii_rx_er  <= rx_stimulus_working_frame.error[column_index];
        column_index = column_index + 1;
        @(posedge gmii_rx_clk);
	  end

      // Send the CRC.
      for (I = 0; I < 4; I = I + 1)
      begin
        #dly;
        gmii_rxd    <= rx_stimulus_working_frame.rx_fcs_data[I];	 
        gmii_rx_dv  <= rx_stimulus_working_frame.rx_fcs_valid[I];
        gmii_rx_er  <= rx_stimulus_working_frame.rx_fcs_error[I];
        @(posedge gmii_rx_clk);
      end

      // Clear the data lines.
      #dly; 
      gmii_rxd       <= 8'h0;
      gmii_rx_dv     <= 1'b0;

      // Adding the minimum Interframe gap for a receiver (8 idles)
      for (I = 0; I < 9; I = I + 1)
        @(posedge gmii_rx_clk);

    end 
  endtask // rx_stimulus_send_frame_1G;

  //  A task to inject the current frame (10/100M mode)
  task rx_stimulus_send_frame_10100M;
    input   `FRAME_TYP frame;
    integer column_index;
    integer I;
    begin
      // import the frame into scratch space
      rx_stimulus_working_frame.frombits(frame);

      column_index = 0;
      @(posedge gmii_rx_clk);

      // Adding the preamble field
      for (I = 0; I < 15; I = I + 1)
      begin
        #30000; 
        gmii_rxd   <= 8'h05;
        gmii_rx_dv <= 1'b1;
        @(posedge gmii_rx_clk);
      end

      // Adding the Start of Frame Delimiter (SFD)
      #30000; 
      gmii_rxd   <= 8'h0D;
      gmii_rx_dv <= 1'b1;
      @(posedge gmii_rx_clk);

      // loop over columns in frame.
      while (rx_stimulus_working_frame.valid[column_index] !== 1'b0)
      begin
        // send one column of data
        #30000;
        gmii_rxd    <= {4'h0, rx_stimulus_working_frame.data[column_index][3:0]};	 
        gmii_rx_dv  <= rx_stimulus_working_frame.valid[column_index];
        gmii_rx_er  <= rx_stimulus_working_frame.error[column_index];
        @(posedge gmii_rx_clk);
        #30000;
        gmii_rxd    <= {4'h0, rx_stimulus_working_frame.data[column_index][7:4]};	 
        gmii_rx_dv  <= rx_stimulus_working_frame.valid[column_index];
        gmii_rx_er  <= rx_stimulus_working_frame.error[column_index];
        column_index = column_index + 1;
        @(posedge gmii_rx_clk);
	  end

      // Send the CRC.
      for (I = 0; I < 4; I = I + 1)
      begin
        #30000;
        gmii_rxd    <= {4'h0, rx_stimulus_working_frame.rx_fcs_data[I][3:0]};	 
        gmii_rx_dv  <= rx_stimulus_working_frame.rx_fcs_valid[I];
        gmii_rx_er  <= rx_stimulus_working_frame.rx_fcs_error[I];
        @(posedge gmii_rx_clk);
        #30000;
        gmii_rxd    <= {4'h0, rx_stimulus_working_frame.rx_fcs_data[I][7:4]};	 
        gmii_rx_dv  <= rx_stimulus_working_frame.rx_fcs_valid[I];
        gmii_rx_er  <= rx_stimulus_working_frame.rx_fcs_error[I];
        @(posedge gmii_rx_clk);
      end

      // Clear the data lines.
      #30000; 
      gmii_rxd       <= 8'h0;
      gmii_rx_dv     <= 1'b0;

      // Adding the minimum Interframe gap for a receiver (8 idles)
      for (I = 0; I < 15; I = I + 1)
        @(posedge gmii_rx_clk);

    end 
  endtask // rx_stimulus_send_frame;



  // loop over all the frames in the stimulus vector 
  initial
  begin : p_rx_stimulus 

    // Initialise stimulus    
    gmii_rxd       = 8'h0;
    gmii_rx_dv     = 1'b0;
    gmii_rx_er     = 1'b0;
    tx_ifg_delay   = 8'h0;

    // Wait for the Management MDIO transaction to finish.
    while (management_config_finished !== 1)
      @(posedge gmii_rx_clk);
   
    // Inject four frames into the receiver PHY interface
    //      -- frame 0 = standard frame
    //      -- frame 1 = type frame
    //      -- frame 2 = frame containing an error
    //      -- frame 3 = standard frame with padding
	$display("Rx Stimulus: sending 4 frames at 1G ... ");

    rx_stimulus_send_frame_1G(frame0.tobits(0));
    rx_stimulus_send_frame_1G(frame1.tobits(1));
    rx_stimulus_send_frame_1G(frame2.tobits(2));
    rx_stimulus_send_frame_1G(frame3.tobits(3));

    wait (tx_monitor_finished_1G == 1);

    #1000000;
    $display("Rx Stimulus: sending 4 frames at 100M ... ");

    rx_stimulus_send_frame_10100M(frame0.tobits(0));
    rx_stimulus_send_frame_10100M(frame1.tobits(1));
    rx_stimulus_send_frame_10100M(frame2.tobits(2));
    rx_stimulus_send_frame_10100M(frame3.tobits(3));

    wait (tx_monitor_finished_100M == 1);

    #1000000;
    $display("Rx Stimulus: sending 4 frames at 10M ... ");

    rx_stimulus_send_frame_10100M(frame0.tobits(0));
    rx_stimulus_send_frame_10100M(frame1.tobits(1));
    rx_stimulus_send_frame_10100M(frame2.tobits(2));
    rx_stimulus_send_frame_10100M(frame3.tobits(3));
	 
  end // p_rx_stimulus



  //--------------------------------------------------------------------
  // Monitor process. This process checks the data coming out of the 
  // receiver to make sure that it matches that inserted into the 
  // transmitter.
  //--------------------------------------------------------------------

  // A task to compare the current frame being transmitted with the
  // injected frame	(1G)
  task tx_monitor_check_frame_1G;
    input `FRAME_TYP frame;
    integer column_index;
    integer I;
  begin
    // import the frame into scratch space
    tx_monitor_working_frame.frombits(frame);

    column_index = 0;

    // If the current frame had an error inserted then it would have 
    // been dropped by the FIFO in the design example.  Therefore 
    // exit this task and move immediately on to the next frame.
    if (tx_monitor_working_frame.bad_frame !== 1'b1)
    begin

      // wait until the first real column of data to come out of RX client
      while (gmii_tx_en !== 1'b1)
        @(posedge gmii_tx_clk);

      // Parse over the preamble field
      while (gmii_txd === 8'h55)
        @(posedge gmii_tx_clk);

      // Parse over the SFD
      @(posedge gmii_tx_clk);

      // Start comparing transmitted data to received data
      $display("** Note: Comparing Transmitted Frame with Injected Frame");

      // frame has started, loop over columns of frame
      while (tx_monitor_working_frame.valid[column_index] !== 1'b0)
      begin
          
        // The transmitted Destination Address was the Source Address
        // of the injected frame
        if (column_index < 6) 
        begin
          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index+6])
            $display("** Error: gmii_tx_en incorrect during Destination Address");

          if (gmii_txd !== tx_monitor_working_frame.data[(column_index+6)])
            $display("** Error: gmii_txd incorrect during Destination Address");
        end

        // The transmitted Source Address was the Destination Address
        // of the injected frame
        else if (column_index < 12)
        begin
          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index-6])
            $display("** Error: gmii_tx_en incorrect during Source Address");

          if (gmii_txd !== tx_monitor_working_frame.data[(column_index-6)])
            $display("** Error: gmii_txd incorrect during Source Address");
        end

        // check all other data in the frame 
        else
        begin   
          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index])
            $display("** Error: gmii_tx_en incorrect");

          if (gmii_txd !== tx_monitor_working_frame.data[column_index])
            $display("** Error: gmii_txd incorrect");
        end

        // wait for next column of data
        column_index = column_index + 1;
        @(posedge gmii_tx_clk);
      end 
      		 
      // Check the FCS
      // Having checked all data columns, txd must contain FCS.
      for (I = 0; I < 4; I = I + 1)
      begin
        if (gmii_tx_en !== tx_monitor_working_frame.tx_fcs_valid[I])
          $display("** Error: gmii_tx_en incorrect during FCS field");

        if (gmii_txd !== tx_monitor_working_frame.tx_fcs_data[I])
          $display("** Error: gmii_txd incorrect during FCS field");

        @(posedge gmii_tx_clk);
      end
    
    end 
   end
  endtask // tx_monitor_check_frame

  // A task to compare the current frame being transmitted with the
  // injected frame	(10/100M)
  task tx_monitor_check_frame_10100M;
    input `FRAME_TYP frame;
    integer column_index;
    integer I;
  begin
    // import the frame into scratch space
    tx_monitor_working_frame.frombits(frame);

    column_index = 0;

    // If the current frame had an error inserted then it would have 
    // been dropped by the FIFO in the design example.  Therefore 
    // exit this task and move immediately on to the next frame.
    if (tx_monitor_working_frame.bad_frame !== 1'b1)
    begin

      // wait until the first real column of data to come out of RX client
      while (gmii_tx_en !== 1'b1)
        @(posedge gmii_tx_clk);

      // Parse over the preamble field
      while (gmii_txd === 8'h05)
        @(posedge gmii_tx_clk);

      // Parse over the SFD
      @(posedge gmii_tx_clk);

      // Start comparing transmitted data to received data
      $display("** Note: Comparing Transmitted Frame with Injected Frame");

      // frame has started, loop over columns of frame
      while (tx_monitor_working_frame.valid[column_index] !== 1'b0)
      begin
          
        // The transmitted Destination Address was the Source Address
        // of the injected frame
        if (column_index < 6) 
        begin
          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index+6])
            $display("** Error: gmii_tx_en incorrect during Destination Address");

          if (gmii_txd !== {4'h0, tx_monitor_working_frame.data[(column_index+6)][3:0]})
            $display("** Error: gmii_txd incorrect during Destination Address");

          @(posedge gmii_tx_clk);

          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index+6])
            $display("** Error: gmii_tx_en incorrect during Destination Address");

          if (gmii_txd !== {4'h0, tx_monitor_working_frame.data[(column_index+6)][7:4]})
            $display("** Error: gmii_txd incorrect during Destination Address");
        end

        // The transmitted Source Address was the Destination Address
        // of the injected frame
        else if (column_index < 12)
        begin
          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index-6])
            $display("** Error: gmii_tx_en incorrect during Source Address");

          if (gmii_txd !== {4'h0, tx_monitor_working_frame.data[(column_index-6)][3:0]})
            $display("** Error: gmii_txd incorrect during Source Address");

          @(posedge gmii_tx_clk);

          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index-6])
            $display("** Error: gmii_tx_en incorrect during Source Address");

          if (gmii_txd !== {4'h0, tx_monitor_working_frame.data[(column_index-6)][7:4]})
            $display("** Error: gmii_txd incorrect during Source Address"); 
        end

        // check all other data in the frame 
        else
        begin   
          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index])
            $display("** Error: gmii_tx_en incorrect");

          if (gmii_txd !== {4'h0, tx_monitor_working_frame.data[column_index][3:0]})
            $display("** Error: gmii_txd incorrect");

          @(posedge gmii_tx_clk);

          if (gmii_tx_en !== tx_monitor_working_frame.valid[column_index])
            $display("** Error: gmii_tx_en incorrect");

          if (gmii_txd !== {4'h0, tx_monitor_working_frame.data[column_index][7:4]})
            $display("** Error: gmii_txd incorrect");
        end

        // wait for next column of data
        column_index = column_index + 1;
        @(posedge gmii_tx_clk);
      end 
      		 
      // Check the FCS
      // Having checked all data columns, txd must contain FCS.
      for (I = 0; I < 4; I = I + 1)
      begin
        if (gmii_tx_en !== tx_monitor_working_frame.tx_fcs_valid[I])
          $display("** Error: gmii_tx_en incorrect during FCS field");

        if (gmii_txd !== {4'h0, tx_monitor_working_frame.tx_fcs_data[I][3:0]})
          $display("** Error: gmii_txd incorrect during FCS field");

        @(posedge gmii_tx_clk);

        if (gmii_tx_en !== tx_monitor_working_frame.tx_fcs_valid[I])
          $display("** Error: gmii_tx_en incorrect during FCS field");

        if (gmii_txd !== {4'h0, tx_monitor_working_frame.tx_fcs_data[I][7:4]})
          $display("** Error: gmii_txd incorrect during FCS field");

        @(posedge gmii_tx_clk);
      end
    
    end 
   end
  endtask // tx_monitor_check_frame


  
  // loop over all the frames in the stimulus vector 
  initial
  begin : p_tx_monitor 
    tx_monitor_finished_1G    <= 0;
    tx_monitor_finished_100M  <= 0;
    tx_monitor_finished_10M   <= 0;


    // Compare the transmitted frame to the received frames   
    //      -- frame 0 = minimum length frame
    //      -- frame 1 = type frame
    //      -- frame 2 = errored frame
    //      -- frame 3 = padded frame
   
    // first, wait for reset to be deasserted
    wait (reset == 1'b0);
    #1000000

    // then get synced up with the clock
    @(posedge tx_clk)
   
    // parse all the frames in the stimulus vector
    tx_monitor_check_frame_1G(frame0.tobits(0));
    tx_monitor_check_frame_1G(frame1.tobits(0));
    tx_monitor_check_frame_1G(frame2.tobits(0));
    tx_monitor_check_frame_1G(frame3.tobits(0));

    #200000
    tx_monitor_finished_1G  <= 1;

    // then get synced up with the clock
    @(posedge tx_clk)
   
    // parse all the frames in the stimulus vector
    tx_monitor_check_frame_10100M(frame0.tobits(0));
    tx_monitor_check_frame_10100M(frame1.tobits(0));
    tx_monitor_check_frame_10100M(frame2.tobits(0));
    tx_monitor_check_frame_10100M(frame3.tobits(0));

    #200000
    tx_monitor_finished_100M  <= 1;

    // then get synced up with the clock
    @(posedge tx_clk)
   
    // parse all the frames in the stimulus vector
    tx_monitor_check_frame_10100M(frame0.tobits(0));
    tx_monitor_check_frame_10100M(frame1.tobits(0));
    tx_monitor_check_frame_10100M(frame2.tobits(0));
    tx_monitor_check_frame_10100M(frame3.tobits(0));

    #200000
    tx_monitor_finished_10M  <= 1;

  end // p_tx_monitor 	
  


endmodule

