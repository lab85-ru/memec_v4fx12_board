////////////////////////////////////////////////////////////////////////////////
//      Project:  Virtex-4 FX Ethernet MAC Wrappers
//
//         Date:  $Date: 2004/10/12 23:11:50 $
//          Tag:  $Name: i+IP+74722 $
//         File:  $RCSfile: v4_emac_top_tb_v.ejava,v $
//          Rev:  $Revision: 1.1.2.13 $
//
//      Company:  Xilinx
// Contributors:  M. Low
//
//   Disclaimer:  XILINX IS PROVIDING THIS DESIGN, CODE, OR
//                INFORMATION "AS IS" SOLELY FOR USE IN DEVELOPING
//                PROGRAMS AND SOLUTIONS FOR XILINX DEVICES.  BY
//                PROVIDING THIS DESIGN, CODE, OR INFORMATION AS
//                ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
//                APPLICATION OR STANDARD, XILINX IS MAKING NO
//                REPRESENTATION THAT THIS IMPLEMENTATION IS FREE
//                FROM ANY CLAIMS OF INFRINGEMENT, AND YOU ARE
//                RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY
//                REQUIRE FOR YOUR IMPLEMENTATION.  XILINX
//                EXPRESSLY DISCLAIMS ANY WARRANTY WHATSOEVER WITH
//                RESPECT TO THE ADEQUACY OF THE IMPLEMENTATION,
//                INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//                REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE
//                FROM CLAIMS OF INFRINGEMENT, IMPLIED WARRANTIES
//                OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
//                PURPOSE.
//
//                (c) Copyright 2004 Xilinx, Inc.
//                All rights reserved.
//
////////////////////////////////////////////////////////////////////////////////
//
//  temac_embedded_top_tb
//
//  Author: Mary Low
//          Xilinx - Embedded Networking System Engineering Group
//
// Description:  This testbench will exercise the ports of the Virtex-4 FX
//               Tri-mode Ethernet MAC to demonstrate the functionality.
//               The testbench only supports MII, GMII, and RGMII 
//               configurations on the physical interface side.
//
//               This testbench performs the following full duplex operations on
//               the MAC core:
//               - The clock divide register is set for MDIO operation
//               - Flow control is disabled on both transmit and receive
//               - The MII/GMII/RGMII port is wired as a loopback so that
//                 transmitted frames are then injected into the receiver
//               - Four frames are then pushed into the transmitter. The first
//                 is a minimum length frame (i.e Lenghth/Type = Length = 46
//                 bytes).  The second frame sets Lenghth/Type to Type = 8000.
//                 The third has an underrun asserted. The fourth frame only 
//                 sends 4 bytes of data, therefore padding is added by the
//                 transmitter up to the minimum frame size i.e. 46 bytes.
//               - These frames are then parsed by the receiver, which supplies
//                 the data out on its client interface. The testbench verifies
//                 that this data matches that injected into the transmitter.

`timescale 1ps / 1ps

module temac_embedded_top_tb;

//**************************** Register Declarations ***************************

    // Global Set/Reset
    reg             gsr_r;
    reg             gts_r;

    // Management configuration register address (0x340)
    reg      [8:0]  config_management_address_r;

    // Flow control configuration register address (0x2C0)
    reg      [8:0]  config_flow_control_address_r;

    // Receiver configuration register address (0x240)
    reg      [8:0]  receiver_address_r;

    // Transmitter configuration register address (0x280)
    reg      [8:0]  transmitter_address_r;

    // Types to support frame data
    reg      [7:0]  frame0_data_r[0:61];
    reg      [7:0]  frame1_data_r[0:61];
    reg      [7:0]  frame2_data_r[0:61];
    reg      [7:0]  frame3_data_r[0:61];
    reg             frame0_valid_r[0:61];
    reg             frame1_valid_r[0:61];
    reg             frame2_valid_r[0:61];
    reg             frame3_valid_r[0:61];
    reg             frame0_underrun_r;
    reg             frame1_underrun_r;
    reg             frame2_underrun_r;
    reg             frame3_underrun_r;

    // DUT
    reg             reset_r;
    // EMAC0
    reg             tx_underrun_0_r;
    reg      [7:0]  tx_data_0_r;
    reg             tx_data_valid_0_r;
    reg             tx_first_byte_0_r;
    reg      [7:0]  tx_ifg_delay_0_r;
    reg             good_frame_flagged_0_r;
    reg             bad_frame_flagged_0_r;



    // Clock signals
    reg             host_clk_r;
    reg             gtx_clk_r;
    reg             mii_tx_clk_0_r;


//****************************** Wire Declarations *****************************

    // DUT Signals
    // EMAC0 signals
    wire            tx_ack_0_i;
    wire            tx_clk_0_i;
    wire            tx_retransmit_0_i;
    wire            tx_collision_0_i;
    wire     [7:0]  rx_data_0_i;
    wire            rx_data_valid_0_i;
    wire            rx_clk_0_i;
    wire            rx_good_frame_0_i;
    wire            rx_bad_frame_0_i;
    wire    [15:0]  pause_val_0_i;
    wire            pause_req_0_i;
    // GMII Signals
    wire            gmii_tx_clk_0_i;
    wire            gmii_tx_en_0_i;
    wire            gmii_tx_er_0_i;
    wire     [7:0]  gmii_txd_0_i;
    wire            gmii_rx_clk_0_i;
    wire            gmii_rx_dv_0_i;
    wire            gmii_rx_er_0_i;
    wire     [7:0]  gmii_rxd_0_i;
    wire            mii_tx_clk_0_i;
    wire            gmii_crs_0_i;
    wire            gmii_col_0_i;
    // MDIO Signals
    wire            mdc_0_i;
    wire            mdc_in_0_i;
    wire            mdio_in_0_i;
    wire            mdio_out_0_i;
    wire            mdio_tri_0_i;



//***************************** Main Body of Code ******************************

    ////////////////////////////////////////////////////////////////////////////
    // Drive Global Set/Reset and Global Tristate
    ////////////////////////////////////////////////////////////////////////////
    glbl glbl();
    assign glbl.GSR = gsr_r;
    assign glbl.GTS = gts_r;
    initial
    begin
        gsr_r = 1;
        gts_r = 1;
        #100000 gsr_r = 0;
        gts_r = 0;
    end

    ////////////////////////////////////////////////////////////////////////////
    // Define constants values
    ////////////////////////////////////////////////////////////////////////////
    initial
    begin

        // Management configuration register address (0x340)
        config_management_address_r = 9'b101000000;

        // Flow control configuration register address (0x2C0)
        config_flow_control_address_r  = 9'b011000000;

        // Receiver configuration register address (0x240)
        receiver_address_r          = 9'b001000000;

        // Transmitter configuration register address (0x280)
        transmitter_address_r       = 9'b010000000;

    end

    ////////////////////////////////////////////////////////////////////////////
    // Stimulus - Frame Data
    // The following constant holds the stimulus for the testbench. It is an
    // ordered array of frames, with frame 0 the first to be injected into the
    // core transmit interface by the testbench. 
    ////////////////////////////////////////////////////////////////////////////
    initial
    begin
        // Frame 0...
        // Destination Address (DA)
        frame0_data_r[0]  = 8'hDA;  frame0_valid_r[0]  = 1'b1;
        frame0_data_r[1]  = 8'h02;  frame0_valid_r[1]  = 1'b1;
        frame0_data_r[2]  = 8'h03;  frame0_valid_r[2]  = 1'b1;
        frame0_data_r[3]  = 8'h04;  frame0_valid_r[3]  = 1'b1;
        frame0_data_r[4]  = 8'h05;  frame0_valid_r[4]  = 1'b1;
        frame0_data_r[5]  = 8'h06;  frame0_valid_r[5]  = 1'b1;
        // Source Address      (5A)
        frame0_data_r[6]  = 8'h5A;  frame0_valid_r[6]  = 1'b1;
        frame0_data_r[7]  = 8'h02;  frame0_valid_r[7]  = 1'b1;
        frame0_data_r[8]  = 8'h03;  frame0_valid_r[8]  = 1'b1;
        frame0_data_r[9]  = 8'h04;  frame0_valid_r[9]  = 1'b1;
        frame0_data_r[10] = 8'h05;  frame0_valid_r[10] = 1'b1;
        frame0_data_r[11] = 8'h06;  frame0_valid_r[11] = 1'b1;
        // Length/Type = Length = 46
        frame0_data_r[12] = 8'h00;  frame0_valid_r[12] = 1'b1;
        frame0_data_r[13] = 8'h2E;  frame0_valid_r[13] = 1'b1;
        // Start of Data
        frame0_data_r[14] = 8'h01;  frame0_valid_r[14] = 1'b1;
        frame0_data_r[15] = 8'h02;  frame0_valid_r[15] = 1'b1;
        frame0_data_r[16] = 8'h03;  frame0_valid_r[16] = 1'b1;
        frame0_data_r[17] = 8'h04;  frame0_valid_r[17] = 1'b1;
        frame0_data_r[18] = 8'h05;  frame0_valid_r[18] = 1'b1;
        frame0_data_r[19] = 8'h06;  frame0_valid_r[19] = 1'b1;
        frame0_data_r[20] = 8'h07;  frame0_valid_r[20] = 1'b1;
        frame0_data_r[21] = 8'h08;  frame0_valid_r[21] = 1'b1;
        frame0_data_r[22] = 8'h09;  frame0_valid_r[22] = 1'b1;
        frame0_data_r[23] = 8'h0A;  frame0_valid_r[23] = 1'b1;
        frame0_data_r[24] = 8'h0B;  frame0_valid_r[24] = 1'b1;
        frame0_data_r[25] = 8'h0C;  frame0_valid_r[25] = 1'b1;
        frame0_data_r[26] = 8'h0D;  frame0_valid_r[26] = 1'b1;
        frame0_data_r[27] = 8'h0E;  frame0_valid_r[27] = 1'b1;
        frame0_data_r[28] = 8'h0F;  frame0_valid_r[28] = 1'b1;
        frame0_data_r[29] = 8'h10;  frame0_valid_r[29] = 1'b1;
        frame0_data_r[30] = 8'h11;  frame0_valid_r[30] = 1'b1;
        frame0_data_r[31] = 8'h12;  frame0_valid_r[31] = 1'b1;
        frame0_data_r[32] = 8'h13;  frame0_valid_r[32] = 1'b1;
        frame0_data_r[33] = 8'h14;  frame0_valid_r[33] = 1'b1;
        frame0_data_r[34] = 8'h15;  frame0_valid_r[34] = 1'b1;
        frame0_data_r[35] = 8'h16;  frame0_valid_r[35] = 1'b1;
        frame0_data_r[36] = 8'h17;  frame0_valid_r[36] = 1'b1;
        frame0_data_r[37] = 8'h18;  frame0_valid_r[37] = 1'b1;
        frame0_data_r[38] = 8'h19;  frame0_valid_r[38] = 1'b1;
        frame0_data_r[39] = 8'h1A;  frame0_valid_r[39] = 1'b1;
        frame0_data_r[40] = 8'h1B;  frame0_valid_r[40] = 1'b1;
        frame0_data_r[41] = 8'h1C;  frame0_valid_r[41] = 1'b1;
        frame0_data_r[42] = 8'h1D;  frame0_valid_r[42] = 1'b1;
        frame0_data_r[43] = 8'h1E;  frame0_valid_r[43] = 1'b1;
        frame0_data_r[44] = 8'h1F;  frame0_valid_r[44] = 1'b1;
        frame0_data_r[45] = 8'h20;  frame0_valid_r[45] = 1'b1;
        frame0_data_r[46] = 8'h21;  frame0_valid_r[46] = 1'b1;
        frame0_data_r[47] = 8'h22;  frame0_valid_r[47] = 1'b1;
        frame0_data_r[48] = 8'h23;  frame0_valid_r[48] = 1'b1;
        frame0_data_r[49] = 8'h24;  frame0_valid_r[49] = 1'b1;
        frame0_data_r[50] = 8'h25;  frame0_valid_r[50] = 1'b1;
        frame0_data_r[51] = 8'h26;  frame0_valid_r[51] = 1'b1;
        frame0_data_r[52] = 8'h27;  frame0_valid_r[52] = 1'b1;
        frame0_data_r[53] = 8'h28;  frame0_valid_r[53] = 1'b1;
        frame0_data_r[54] = 8'h29;  frame0_valid_r[54] = 1'b1;
        frame0_data_r[55] = 8'h2A;  frame0_valid_r[55] = 1'b1;
        frame0_data_r[56] = 8'h2B;  frame0_valid_r[56] = 1'b1;
        frame0_data_r[57] = 8'h2C;  frame0_valid_r[57] = 1'b1;
        frame0_data_r[58] = 8'h2D;  frame0_valid_r[58] = 1'b1;
        frame0_data_r[59] = 8'h2E;  frame0_valid_r[59] = 1'b1;
        // End of Data
        frame0_data_r[60] = 8'h00;  frame0_valid_r[60] = 1'b0;
        frame0_data_r[61] = 8'h00;  frame0_valid_r[61] = 1'b0;

        frame0_underrun_r = 1'b0;

        // Frame 1...
        // Destination Address (DA)
        frame1_data_r[0]  = 8'hDA;  frame1_valid_r[0]  = 1'b1;
        frame1_data_r[1]  = 8'h02;  frame1_valid_r[1]  = 1'b1;
        frame1_data_r[2]  = 8'h03;  frame1_valid_r[2]  = 1'b1;
        frame1_data_r[3]  = 8'h04;  frame1_valid_r[3]  = 1'b1;
        frame1_data_r[4]  = 8'h05;  frame1_valid_r[4]  = 1'b1;
        frame1_data_r[5]  = 8'h06;  frame1_valid_r[5]  = 1'b1;
        // Source Address      (5A)
        frame1_data_r[6]  = 8'h5A;  frame1_valid_r[6]  = 1'b1;
        frame1_data_r[7]  = 8'h02;  frame1_valid_r[7]  = 1'b1;
        frame1_data_r[8]  = 8'h03;  frame1_valid_r[8]  = 1'b1;
        frame1_data_r[9]  = 8'h04;  frame1_valid_r[9]  = 1'b1;
        frame1_data_r[10] = 8'h05;  frame1_valid_r[10] = 1'b1;
        frame1_data_r[11] = 8'h06;  frame1_valid_r[11] = 1'b1;
        // Length/Type = Type = 8000
        frame1_data_r[12] = 8'h80;  frame1_valid_r[12] = 1'b1;
        frame1_data_r[13] = 8'h00;  frame1_valid_r[13] = 1'b1;
        // Start of Data
        frame1_data_r[14] = 8'h01;  frame1_valid_r[14] = 1'b1;
        frame1_data_r[15] = 8'h02;  frame1_valid_r[15] = 1'b1;
        frame1_data_r[16] = 8'h03;  frame1_valid_r[16] = 1'b1;
        frame1_data_r[17] = 8'h04;  frame1_valid_r[17] = 1'b1;
        frame1_data_r[18] = 8'h05;  frame1_valid_r[18] = 1'b1;
        frame1_data_r[19] = 8'h06;  frame1_valid_r[19] = 1'b1;
        frame1_data_r[20] = 8'h07;  frame1_valid_r[20] = 1'b1;
        frame1_data_r[21] = 8'h08;  frame1_valid_r[21] = 1'b1;
        frame1_data_r[22] = 8'h09;  frame1_valid_r[22] = 1'b1;
        frame1_data_r[23] = 8'h0A;  frame1_valid_r[23] = 1'b1;
        frame1_data_r[24] = 8'h0B;  frame1_valid_r[24] = 1'b1;
        frame1_data_r[25] = 8'h0C;  frame1_valid_r[25] = 1'b1;
        frame1_data_r[26] = 8'h0D;  frame1_valid_r[26] = 1'b1;
        frame1_data_r[27] = 8'h0E;  frame1_valid_r[27] = 1'b1;
        frame1_data_r[28] = 8'h0F;  frame1_valid_r[28] = 1'b1;
        frame1_data_r[29] = 8'h10;  frame1_valid_r[29] = 1'b1;
        frame1_data_r[30] = 8'h11;  frame1_valid_r[30] = 1'b1;
        frame1_data_r[31] = 8'h12;  frame1_valid_r[31] = 1'b1;
        frame1_data_r[32] = 8'h13;  frame1_valid_r[32] = 1'b1;
        frame1_data_r[33] = 8'h14;  frame1_valid_r[33] = 1'b1;
        frame1_data_r[34] = 8'h15;  frame1_valid_r[34] = 1'b1;
        frame1_data_r[35] = 8'h16;  frame1_valid_r[35] = 1'b1;
        frame1_data_r[36] = 8'h17;  frame1_valid_r[36] = 1'b1;
        frame1_data_r[37] = 8'h18;  frame1_valid_r[37] = 1'b1;
        frame1_data_r[38] = 8'h19;  frame1_valid_r[38] = 1'b1;
        frame1_data_r[39] = 8'h1A;  frame1_valid_r[39] = 1'b1;
        frame1_data_r[40] = 8'h1B;  frame1_valid_r[40] = 1'b1;
        frame1_data_r[41] = 8'h1C;  frame1_valid_r[41] = 1'b1;
        frame1_data_r[42] = 8'h1D;  frame1_valid_r[42] = 1'b1;
        frame1_data_r[43] = 8'h1E;  frame1_valid_r[43] = 1'b1;
        frame1_data_r[44] = 8'h1F;  frame1_valid_r[44] = 1'b1;
        frame1_data_r[45] = 8'h20;  frame1_valid_r[45] = 1'b1;
        frame1_data_r[46] = 8'h21;  frame1_valid_r[46] = 1'b1;
        frame1_data_r[47] = 8'h22;  frame1_valid_r[47] = 1'b1;
        frame1_data_r[48] = 8'h23;  frame1_valid_r[48] = 1'b1;
        frame1_data_r[49] = 8'h24;  frame1_valid_r[49] = 1'b1;
        frame1_data_r[50] = 8'h25;  frame1_valid_r[50] = 1'b1;
        frame1_data_r[51] = 8'h26;  frame1_valid_r[51] = 1'b1;
        frame1_data_r[52] = 8'h27;  frame1_valid_r[52] = 1'b1;
        frame1_data_r[53] = 8'h28;  frame1_valid_r[53] = 1'b1;
        frame1_data_r[54] = 8'h29;  frame1_valid_r[54] = 1'b1;
        frame1_data_r[55] = 8'h2A;  frame1_valid_r[55] = 1'b1;
        frame1_data_r[56] = 8'h2B;  frame1_valid_r[56] = 1'b1;
        frame1_data_r[57] = 8'h2C;  frame1_valid_r[57] = 1'b1;
        frame1_data_r[58] = 8'h2D;  frame1_valid_r[58] = 1'b1;
        frame1_data_r[59] = 8'h2E;  frame1_valid_r[59] = 1'b1;
        frame1_data_r[60] = 8'h2F;  frame1_valid_r[60] = 1'b1;
        // End of Data
        frame1_data_r[61] = 8'h00;  frame1_valid_r[61] = 1'b0;

        frame1_underrun_r = 1'b0;

        // Frame 2...
        // Destination Address (DA) 
        frame2_data_r[0]  = 8'hDA;  frame2_valid_r[0]  = 1'b1;
        frame2_data_r[1]  = 8'h02;  frame2_valid_r[1]  = 1'b1;
        frame2_data_r[2]  = 8'h03;  frame2_valid_r[2]  = 1'b1;
        frame2_data_r[3]  = 8'h04;  frame2_valid_r[3]  = 1'b1;
        frame2_data_r[4]  = 8'h05;  frame2_valid_r[4]  = 1'b1;
        frame2_data_r[5]  = 8'h06;  frame2_valid_r[5]  = 1'b1;
        // Source Address      (5A)
        frame2_data_r[6]  = 8'h5A;  frame2_valid_r[6]  = 1'b1;
        frame2_data_r[7]  = 8'h02;  frame2_valid_r[7]  = 1'b1;
        frame2_data_r[8]  = 8'h03;  frame2_valid_r[8]  = 1'b1;
        frame2_data_r[9]  = 8'h04;  frame2_valid_r[9]  = 1'b1;
        frame2_data_r[10] = 8'h05;  frame2_valid_r[10] = 1'b1;
        frame2_data_r[11] = 8'h06;  frame2_valid_r[11] = 1'b1;
        // Length/Type = Length = 46
        frame2_data_r[12] = 8'h00;  frame2_valid_r[12] = 1'b1;
        frame2_data_r[13] = 8'h2E;  frame2_valid_r[13] = 1'b1;
        // Start of Data
        frame2_data_r[14] = 8'h01;  frame2_valid_r[14] = 1'b1;
        frame2_data_r[15] = 8'h02;  frame2_valid_r[15] = 1'b1;
        frame2_data_r[16] = 8'h03;  frame2_valid_r[16] = 1'b1;
        frame2_data_r[17] = 8'h00;  frame2_valid_r[17] = 1'b1;
        // Underrun Data
        frame2_data_r[18] = 8'h00;  frame2_valid_r[18] = 1'b0;
        frame2_data_r[19] = 8'h00;  frame2_valid_r[19] = 1'b0;
        frame2_data_r[20] = 8'h00;  frame2_valid_r[20] = 1'b0;
        frame2_data_r[21] = 8'h00;  frame2_valid_r[21] = 1'b0;
        frame2_data_r[22] = 8'h00;  frame2_valid_r[22] = 1'b0;
        frame2_data_r[23] = 8'h00;  frame2_valid_r[23] = 1'b0;
        frame2_data_r[24] = 8'h00;  frame2_valid_r[24] = 1'b0;
        frame2_data_r[25] = 8'h00;  frame2_valid_r[25] = 1'b0;
        frame2_data_r[26] = 8'h00;  frame2_valid_r[26] = 1'b0;
        frame2_data_r[27] = 8'h00;  frame2_valid_r[27] = 1'b0;
        frame2_data_r[28] = 8'h00;  frame2_valid_r[28] = 1'b0;
        frame2_data_r[29] = 8'h00;  frame2_valid_r[29] = 1'b0;
        frame2_data_r[30] = 8'h00;  frame2_valid_r[30] = 1'b0;
        frame2_data_r[31] = 8'h00;  frame2_valid_r[31] = 1'b0;
        frame2_data_r[32] = 8'h00;  frame2_valid_r[32] = 1'b0;
        frame2_data_r[33] = 8'h00;  frame2_valid_r[33] = 1'b0;
        frame2_data_r[34] = 8'h00;  frame2_valid_r[34] = 1'b0;
        frame2_data_r[35] = 8'h00;  frame2_valid_r[35] = 1'b0;
        frame2_data_r[36] = 8'h00;  frame2_valid_r[36] = 1'b0;
        frame2_data_r[37] = 8'h00;  frame2_valid_r[37] = 1'b0;
        frame2_data_r[38] = 8'h00;  frame2_valid_r[38] = 1'b0;
        frame2_data_r[39] = 8'h00;  frame2_valid_r[39] = 1'b0;
        frame2_data_r[40] = 8'h00;  frame2_valid_r[40] = 1'b0;
        frame2_data_r[41] = 8'h00;  frame2_valid_r[41] = 1'b0;
        frame2_data_r[42] = 8'h00;  frame2_valid_r[42] = 1'b0;
        frame2_data_r[43] = 8'h00;  frame2_valid_r[43] = 1'b0;
        frame2_data_r[44] = 8'h00;  frame2_valid_r[44] = 1'b0;
        frame2_data_r[45] = 8'h00;  frame2_valid_r[45] = 1'b0;
        frame2_data_r[46] = 8'h00;  frame2_valid_r[46] = 1'b0;
        frame2_data_r[47] = 8'h00;  frame2_valid_r[47] = 1'b0;
        frame2_data_r[48] = 8'h00;  frame2_valid_r[48] = 1'b0;
        frame2_data_r[49] = 8'h00;  frame2_valid_r[49] = 1'b0;
        frame2_data_r[50] = 8'h00;  frame2_valid_r[50] = 1'b0;
        frame2_data_r[51] = 8'h00;  frame2_valid_r[51] = 1'b0;
        frame2_data_r[52] = 8'h00;  frame2_valid_r[52] = 1'b0;
        frame2_data_r[53] = 8'h00;  frame2_valid_r[53] = 1'b0;
        frame2_data_r[54] = 8'h00;  frame2_valid_r[54] = 1'b0;
        frame2_data_r[55] = 8'h00;  frame2_valid_r[55] = 1'b0;
        frame2_data_r[56] = 8'h00;  frame2_valid_r[56] = 1'b0;
        frame2_data_r[57] = 8'h00;  frame2_valid_r[57] = 1'b0;
        frame2_data_r[58] = 8'h00;  frame2_valid_r[58] = 1'b0;
        frame2_data_r[59] = 8'h00;  frame2_valid_r[59] = 1'b0;
        frame2_data_r[60] = 8'h00;  frame2_valid_r[60] = 1'b0;
        frame2_data_r[61] = 8'h00;  frame2_valid_r[61] = 1'b0;

        frame2_underrun_r = 1'b1; // Underrun this frame

        // Frame 3...
        // Destination Address (DA)
        frame3_data_r[0]  = 8'hDA;  frame3_valid_r[0]  = 1'b1;
        frame3_data_r[1]  = 8'h02;  frame3_valid_r[1]  = 1'b1;
        frame3_data_r[2]  = 8'h03;  frame3_valid_r[2]  = 1'b1;
        frame3_data_r[3]  = 8'h04;  frame3_valid_r[3]  = 1'b1;
        frame3_data_r[4]  = 8'h05;  frame3_valid_r[4]  = 1'b1;
        frame3_data_r[5]  = 8'h06;  frame3_valid_r[5]  = 1'b1;
        // Source Address      (5A)
        frame3_data_r[6]  = 8'h5A;  frame3_valid_r[6]  = 1'b1;
        frame3_data_r[7]  = 8'h02;  frame3_valid_r[7]  = 1'b1;
        frame3_data_r[8]  = 8'h03;  frame3_valid_r[8]  = 1'b1;
        frame3_data_r[9]  = 8'h04;  frame3_valid_r[9]  = 1'b1;
        frame3_data_r[10] = 8'h05;  frame3_valid_r[10] = 1'b1;
        frame3_data_r[11] = 8'h06;  frame3_valid_r[11] = 1'b1;
        // Length/Type = Length = 03
        frame3_data_r[12] = 8'h00;  frame3_valid_r[12] = 1'b1;
        frame3_data_r[13] = 8'h03;  frame3_valid_r[13] = 1'b1;
        // Start of Data
        frame3_data_r[14] = 8'h01;  frame3_valid_r[14] = 1'b1;
        frame3_data_r[15] = 8'h02;  frame3_valid_r[15] = 1'b1;
        frame3_data_r[16] = 8'h03;  frame3_valid_r[16] = 1'b1;
        frame3_data_r[17] = 8'h00;  frame3_valid_r[17] = 1'b1;
        // Padding required
        frame3_data_r[18] = 8'h00;  frame3_valid_r[18] = 1'b0;
        frame3_data_r[19] = 8'h00;  frame3_valid_r[19] = 1'b0;
        frame3_data_r[20] = 8'h00;  frame3_valid_r[20] = 1'b0;
        frame3_data_r[21] = 8'h00;  frame3_valid_r[21] = 1'b0;
        frame3_data_r[22] = 8'h00;  frame3_valid_r[22] = 1'b0;
        frame3_data_r[23] = 8'h00;  frame3_valid_r[23] = 1'b0;
        frame3_data_r[24] = 8'h00;  frame3_valid_r[24] = 1'b0;
        frame3_data_r[25] = 8'h00;  frame3_valid_r[25] = 1'b0;
        frame3_data_r[26] = 8'h00;  frame3_valid_r[26] = 1'b0;
        frame3_data_r[27] = 8'h00;  frame3_valid_r[27] = 1'b0;
        frame3_data_r[28] = 8'h00;  frame3_valid_r[28] = 1'b0;
        frame3_data_r[29] = 8'h00;  frame3_valid_r[29] = 1'b0;
        frame3_data_r[30] = 8'h00;  frame3_valid_r[30] = 1'b0;
        frame3_data_r[31] = 8'h00;  frame3_valid_r[31] = 1'b0;
        frame3_data_r[32] = 8'h00;  frame3_valid_r[32] = 1'b0;
        frame3_data_r[33] = 8'h00;  frame3_valid_r[33] = 1'b0;
        frame3_data_r[34] = 8'h00;  frame3_valid_r[34] = 1'b0;
        frame3_data_r[35] = 8'h00;  frame3_valid_r[35] = 1'b0;
        frame3_data_r[36] = 8'h00;  frame3_valid_r[36] = 1'b0;
        frame3_data_r[37] = 8'h00;  frame3_valid_r[37] = 1'b0;
        frame3_data_r[38] = 8'h00;  frame3_valid_r[38] = 1'b0;
        frame3_data_r[39] = 8'h00;  frame3_valid_r[39] = 1'b0;
        frame3_data_r[40] = 8'h00;  frame3_valid_r[40] = 1'b0;
        frame3_data_r[41] = 8'h00;  frame3_valid_r[41] = 1'b0;
        frame3_data_r[42] = 8'h00;  frame3_valid_r[42] = 1'b0;
        frame3_data_r[43] = 8'h00;  frame3_valid_r[43] = 1'b0;
        frame3_data_r[44] = 8'h00;  frame3_valid_r[44] = 1'b0;
        frame3_data_r[45] = 8'h00;  frame3_valid_r[45] = 1'b0;
        frame3_data_r[46] = 8'h00;  frame3_valid_r[46] = 1'b0;
        frame3_data_r[47] = 8'h00;  frame3_valid_r[47] = 1'b0;
        frame3_data_r[48] = 8'h00;  frame3_valid_r[48] = 1'b0;
        frame3_data_r[49] = 8'h00;  frame3_valid_r[49] = 1'b0;
        frame3_data_r[50] = 8'h00;  frame3_valid_r[50] = 1'b0;
        frame3_data_r[51] = 8'h00;  frame3_valid_r[51] = 1'b0;
        frame3_data_r[52] = 8'h00;  frame3_valid_r[52] = 1'b0;
        frame3_data_r[53] = 8'h00;  frame3_valid_r[53] = 1'b0;
        frame3_data_r[54] = 8'h00;  frame3_valid_r[54] = 1'b0;
        frame3_data_r[55] = 8'h00;  frame3_valid_r[55] = 1'b0;
        frame3_data_r[56] = 8'h00;  frame3_valid_r[56] = 1'b0;
        frame3_data_r[57] = 8'h00;  frame3_valid_r[57] = 1'b0;
        frame3_data_r[58] = 8'h00;  frame3_valid_r[58] = 1'b0;
        frame3_data_r[59] = 8'h00;  frame3_valid_r[59] = 1'b0;
        frame3_data_r[60] = 8'h00;  frame3_valid_r[60] = 1'b0;
        frame3_data_r[61] = 8'h00;  frame3_valid_r[61] = 1'b0;

        frame3_underrun_r = 1'b0;

    end

    ////////////////////////////////////////////////////////////////////////////
    // Wire Device Under Test
    ////////////////////////////////////////////////////////////////////////////
    temac_embedded_top dut
    (
        // Client Receiver Interface - EMAC0
        .EMAC0CLIENTRXD                 (rx_data_0_i),
        .EMAC0CLIENTRXDVLD              (rx_data_valid_0_i),
        .EMAC0CLIENTRXDVLDMSW           (),
        .EMAC0CLIENTRXGOODFRAME         (rx_good_frame_0_i),
        .EMAC0CLIENTRXBADFRAME          (rx_bad_frame_0_i),
        .EMAC0CLIENTRXFRAMEDROP         (),
        .EMAC0CLIENTRXDVREG6            (),
        .EMAC0CLIENTRXSTATS             (),
        .EMAC0CLIENTRXSTATSVLD          (),
        .EMAC0CLIENTRXSTATSBYTEVLD      (),

        // Client Transmitter Interface - EMAC0
        .CLIENTEMAC0TXD                 (tx_data_0_r),
        .CLIENTEMAC0TXDVLD              (tx_data_valid_0_r),
        .CLIENTEMAC0TXDVLDMSW           (1'b0),
        .EMAC0CLIENTTXACK               (tx_ack_0_i),
        .CLIENTEMAC0TXFIRSTBYTE         (tx_first_byte_0_r),
        .CLIENTEMAC0TXUNDERRUN          (tx_underrun_0_r),
        .EMAC0CLIENTTXCOLLISION         (tx_collision_0_i),
        .EMAC0CLIENTTXRETRANSMIT        (tx_retransmit_0_i),
        .CLIENTEMAC0TXIFGDELAY          (tx_ifg_delay_0_r),
        .EMAC0CLIENTTXSTATS             (),
        .EMAC0CLIENTTXSTATSVLD          (),
        .EMAC0CLIENTTXSTATSBYTEVLD      (),

        // MAC Control Interface - EMAC0
        .CLIENTEMAC0PAUSEREQ            (pause_req_0_i),
        .CLIENTEMAC0PAUSEVAL            (pause_val_0_i),

        // Clock Signal - EMAC0
        .GTX_CLK_0                      (gtx_clk_r),
        .RX_CLIENT_CLK_0                (rx_clk_0_i),
        .TX_CLIENT_CLK_0                (tx_clk_0_i),

        // GMII Interface - EMAC0
        .GMII_TXD_0                     (gmii_txd_0_i),
        .GMII_TX_EN_0                   (gmii_tx_en_0_i),
        .GMII_TX_ER_0                   (gmii_tx_er_0_i),
        .GMII_TX_CLK_0                  (gmii_tx_clk_0_i),
        .GMII_RXD_0                     (gmii_rxd_0_i),
        .GMII_RX_DV_0                   (gmii_rx_dv_0_i),
        .GMII_RX_ER_0                   (gmii_rx_er_0_i),
        .GMII_RX_CLK_0                  (gmii_rx_clk_0_i),
        .MII_TX_CLK_0                   (mii_tx_clk_0_i),
        .GMII_COL_0                     (gmii_col_0_i),
        .GMII_CRS_0                     (gmii_crs_0_i),

        // MDIO Interface - EMAC0
        .MDC_0                          (mdc_0_i),
        .MDIO_IN_0                      (mdio_in_0_i),
        .MDIO_OUT_0                     (mdio_out_0_i),
        .MDIO_TRI_0                     (mdio_tri_0_i),



        // DCR Interface
        .DCREMACCLK                     (1'b0),
        .DCREMACABUS                    (2'b00),
        .DCREMACREAD                    (1'b0),
        .DCREMACWRITE                   (1'b0),
        .DCREMACDBUS                    (32'h00000000),
        .EMACDCRACK                     (),
        .EMACDCRDBUS                    (),
        .DCREMACENABLE                  (1'b0),
        .DCRHOSTDONEIR                  (),

        .HOSTCLK                        (host_clk_r),

        // Asynchronous Reset
        .RESET                          (reset_r)
    );

    ////////////////////////////////////////////////////////////////////////////
    // Flow Control held inactive
    ////////////////////////////////////////////////////////////////////////////
    assign pause_req_0_i = 1'b0;
    assign pause_val_0_i = 16'h0000;

    ////////////////////////////////////////////////////////////////////////////
    // Simulate the MDIO_IN port floating high
    ////////////////////////////////////////////////////////////////////////////
    assign mdio_in_0_i = 1'b1;

    ////////////////////////////////////////////////////////////////////////////
    // Connect GMII as a loopback ie. TX=RX
    ////////////////////////////////////////////////////////////////////////////
    assign gmii_rx_clk_0_i = gmii_tx_clk_0_i;
    assign gmii_rxd_0_i    = gmii_txd_0_i;
    assign gmii_rx_dv_0_i  = gmii_tx_en_0_i;
    assign gmii_rx_er_0_i  = gmii_tx_er_0_i;
    assign gmii_col_0_i    = 1'b0;
    assign gmii_crs_0_i    = 1'b0;

    ////////////////////////////////////////////////////////////////////////////
    // Clock drivers
    ////////////////////////////////////////////////////////////////////////////
    // Drive HOSTCLK at one third the frequency of TX_CLK/RX_CLK
    initial
    begin
        host_clk_r <= 1'b0;
        #2000;
        forever
        begin
            host_clk_r <= 1'b0;
            #12000;
            host_clk_r <= 1'b1;
            #12000;
        end
    end

    // Drive GTX_CLK at 125 MHz
    initial
    begin
        gtx_clk_r <= 1'b0;
        #10000;
        forever
        begin
            gtx_clk_r <= 1'b0;
            #4000;
            gtx_clk_r <= 1'b1;
            #4000;
        end
    end

    // Drive MII_TX_CLK_0 at 25 MHz - for 100 Mbps
    initial
    begin
        mii_tx_clk_0_r <= 1'b0;
        #10000;
        forever
        begin
            mii_tx_clk_0_r <= 1'b0;
            #20000;
            mii_tx_clk_0_r <= 1'b1;
            #20000;
        end
    end

    assign mii_tx_clk_0_i = mii_tx_clk_0_r;



    ////////////////////////////////////////////////////////////////////////////
    // Stimulus process. This process sets up the configuration by turning off
    // flow control, then starts to push frames of data through the transmit
    // side of the MAC core.
    ////////////////////////////////////////////////////////////////////////////
    // Column counter within frame transmitted
    integer CURRENT_TX_COL;

    initial
    begin 
        CURRENT_TX_COL = 0;

        tx_underrun_0_r    = 1'b0;
        tx_data_0_r        = 8'h00;
        tx_data_valid_0_r  = 1'b0;
        tx_ifg_delay_0_r   = 8'h00;
        tx_first_byte_0_r  = 1'b0;



        // Reset the core
        $display("** Note: Resetting core...");

        reset_r <= 1'b1;
        #1000000
        reset_r <= 1'b0;
        #200000

        $display("** Note: Timing checks are valid");

        $display("** Note: Start transmitting frames through EMAC0...");
        ////////////////////////////////////////////////////////////////////////
        // Transmit four frames through EMAC0
        //     Frame 0 = standard frame
        //     Frame 1 = type frame
        //     Frame 2 = underrun frame
        //     Frame 3 = minimum frame
        ////////////////////////////////////////////////////////////////////////
        $display("** Note: Transmitting Frame 0 through EMAC0...");
        @(posedge tx_clk_0_i)
            #4000;
            CURRENT_TX_COL = 0;

            tx_data_0_r       <= frame0_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame0_valid_r[CURRENT_TX_COL];

        // Read TX ACK on rising edge
        @(posedge tx_clk_0_i);
            #4000;
            while(tx_ack_0_i !== 1'b1)
            begin
                @(posedge tx_clk_0_i);
            end
            #4000;
            CURRENT_TX_COL = CURRENT_TX_COL + 1;

        // Loop over columns in frame
        while (frame0_valid_r[CURRENT_TX_COL] !== 1'b0)
        begin
            if (CURRENT_TX_COL == 1)
                tx_first_byte_0_r <= 1'b1;
            else
                tx_first_byte_0_r <= 1'b0;
            // Send one column of data
            tx_data_0_r       <= frame0_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame0_valid_r[CURRENT_TX_COL];
            CURRENT_TX_COL = CURRENT_TX_COL + 1;
            // Wait for next clock tick
            @(posedge tx_clk_0_i);
                #4000;
        end

        // Clear the data lines
        tx_data_0_r       <= 8'h00;
        tx_data_valid_0_r <= 1'b0;

        // Assert the underrun flag if required
        if (frame0_underrun_r === 1'b1)
        begin
            tx_underrun_0_r <= 1'b1;             // Asserted for one clock
            @(posedge tx_clk_0_i)
                #4000;
                tx_underrun_0_r <= 1'b0;
        end
        @(posedge tx_clk_0_i)
            #4000;

        //----------------------------------------------------------------------
        $display("** Note: Transmitting Frame 1 through EMAC0...");
        @(posedge tx_clk_0_i)
            #4000;
            CURRENT_TX_COL = 0;

            tx_data_0_r       <= frame1_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame1_valid_r[CURRENT_TX_COL];

        // Read TX_ACK on rising edge
        @(posedge tx_clk_0_i);
            #4000;
            while(tx_ack_0_i !== 1'b1)
            begin
                @(posedge tx_clk_0_i);
            end
            #4000;
            CURRENT_TX_COL = CURRENT_TX_COL + 1;

        // Loop over columns in frame
        while (frame1_valid_r[CURRENT_TX_COL] !== 1'b0)
        begin
            if (CURRENT_TX_COL == 1)
                tx_first_byte_0_r <= 1'b1;
            else
                tx_first_byte_0_r <= 1'b0;
            // Send one column of data
            tx_data_0_r       <= frame1_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame1_valid_r[CURRENT_TX_COL];
            CURRENT_TX_COL = CURRENT_TX_COL + 1;
            // Wait for next clock tick
            @(posedge tx_clk_0_i);
                #4000;
        end

        // Clear the data lines
        tx_data_0_r       <= 8'h00;
        tx_data_valid_0_r <= 1'b0;

        // Assert the underrun flag if required
        if (frame0_underrun_r === 1'b1)
        begin
            tx_underrun_0_r <= 1'b1;             // Asserted for one clock
            @(posedge tx_clk_0_i)
                #4000;
                tx_underrun_0_r <= 1'b0;
        end
        @(posedge tx_clk_0_i)
            #4000;

        //----------------------------------------------------------------------
        $display("** Note: Transmitting Frame 2 through EMAC0...");
        @(posedge tx_clk_0_i)
            #4000;
            CURRENT_TX_COL = 0;

            tx_data_0_r       <= frame2_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame2_valid_r[CURRENT_TX_COL];

        // Read TX_ACK on rising edge
        @(posedge tx_clk_0_i);
            #4000;
            while(tx_ack_0_i !== 1'b1)
            begin
                @(posedge tx_clk_0_i);
            end
            #4000;
            CURRENT_TX_COL = CURRENT_TX_COL + 1;

        // Loop over columns in frame
        while (frame2_valid_r[CURRENT_TX_COL] !== 1'b0)
        begin
            if (CURRENT_TX_COL == 1)
                tx_first_byte_0_r <= 1'b1;
            else
                tx_first_byte_0_r <= 1'b0;
            // Send one column of data
            tx_data_0_r       <= frame2_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame2_valid_r[CURRENT_TX_COL];
            CURRENT_TX_COL = CURRENT_TX_COL + 1;
            // Wait for next clock tick
            @(posedge tx_clk_0_i);
                #4000;
        end

        // Clear the data lines
        tx_data_0_r       <= 8'h00;
        tx_data_valid_0_r <= 1'b0;

        // Assert the underrun flag if required
        if (frame2_underrun_r === 1'b1)
        begin
            tx_underrun_0_r <= 1'b1;             // Asserted for one clock
            @(posedge tx_clk_0_i)
                #4000;
                tx_underrun_0_r <= 1'b0;
        end
        @(posedge tx_clk_0_i)
            #4000;

        //----------------------------------------------------------------------
        $display("** Note: Transmitting Frame 3 through EMAC0...");
        @(posedge tx_clk_0_i)
            #4000;
            CURRENT_TX_COL = 0;

            tx_data_0_r       <= frame3_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame3_valid_r[CURRENT_TX_COL];

        // Read TX_ACK on rising edge
        @(posedge tx_clk_0_i);
            #4000;
            while(tx_ack_0_i !== 1'b1)
            begin
                @(posedge tx_clk_0_i);
            end
            #4000;
            CURRENT_TX_COL = CURRENT_TX_COL + 1;

        // Loop over columns in frame
        while (frame3_valid_r[CURRENT_TX_COL] !== 1'b0)
        begin
            if (CURRENT_TX_COL == 1)
                tx_first_byte_0_r <= 1'b1;
            else
                tx_first_byte_0_r <= 1'b0;
            // Send one column of data
            tx_data_0_r       <= frame3_data_r[CURRENT_TX_COL];
            tx_data_valid_0_r <= frame3_valid_r[CURRENT_TX_COL];
            CURRENT_TX_COL = CURRENT_TX_COL + 1;
            // Wait for next clock tick
            @(posedge tx_clk_0_i);
                #4000;
        end

        // Clear the data lines
        tx_data_0_r       <= 8'h00;
        tx_data_valid_0_r <= 1'b0;

        // Assert the underrun flag if required
        if (frame3_underrun_r === 1'b1)
        begin
            tx_underrun_0_r <= 1'b1;             // Asserted for one clock
            @(posedge tx_clk_0_i)
                #4000;
                tx_underrun_0_r <= 1'b0;
        end
        @(posedge tx_clk_0_i)
            #4000;

    end

    ////////////////////////////////////////////////////////////////////////////
    // Monitor process:  this process checks the data coming out of the receiver
    // to make sure that it matches that inserted into the transmitter.
    ////////////////////////////////////////////////////////////////////////////

    // Column counter within frame
    integer CURRENT_RX_COL;

    ////////////////////////////////////////////////////////////////////////////
    // Compare the transmitted frame to the received frames of EMAC0
    //     Frame 0 = standard frame
    //     Frame 1 = type frame
    //     Frame 2 = underrun frame
    //     Frame 3 = minimum frame
    ////////////////////////////////////////////////////////////////////////////
    initial
    begin

    $display("** Note: Start checking received frames from EMAC0...");

        // First, get sync'ed up with the RX clock
        @(posedge rx_clk_0_i)
        @(posedge rx_clk_0_i)

        // Step through each frame in the stimulus

        ////////////////////////////////////////////////////////////////////////
        // Check Frame 0
        ////////////////////////////////////////////////////////////////////////
        CURRENT_RX_COL     = 0;
        good_frame_flagged_0_r = 1'b0;
        bad_frame_flagged_0_r  = 1'b0;

        // Wait until the first real column of data to come out of RX client
        while (rx_data_valid_0_i === 1'b0)
        begin
            @(negedge rx_clk_0_i);
        end

        // Start comparing transmitted data to received data
        $display("** Note: Comparing Received Frame 0 with Transmitted Frame 0 of EMAC0");

        // Frame has started, loop over columns of frame
        while (rx_data_valid_0_i !== 1'b0)
        begin
            // only check contents of good frames
            if (frame0_underrun_r !== 1'b1)
            begin
                if (rx_data_valid_0_i !== frame0_valid_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA_VALID incorrect");
                end
                if (rx_data_0_i !== frame0_data_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA incorrect");
                end
            end
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r  = rx_bad_frame_0_i;
            // Wait for next column of data
            CURRENT_RX_COL = CURRENT_RX_COL + 1;
            @(negedge rx_clk_0_i);
         end

        // Check whether frame has been flagged at the right time
        while (good_frame_flagged_0_r === 1'b0 && bad_frame_flagged_0_r === 1'b0)
        begin
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r = rx_bad_frame_0_i;
            if (rx_data_valid_0_i !== 1'b0)
            begin
                $display("** Error: New frame received before GOOD/BAD flag from previous frame");
            end
            @(negedge rx_clk_0_i);
        end

        // Check good frame/bad frame matches what was injected
        if (frame0_underrun_r === 1'b1)
        begin
            if (bad_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Bad frame flagged as good by RX");
            end
        end
        else
        begin
            if (good_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Good frame flagged as bad by RX");
            end
        end

        ////////////////////////////////////////////////////////////////////////
        // Check Frame 1
        ////////////////////////////////////////////////////////////////////////
        CURRENT_RX_COL     = 0;
        good_frame_flagged_0_r = 1'b0;
        bad_frame_flagged_0_r  = 1'b0;

        // Wait until the first real column of data to come out of RX client
        while (rx_data_valid_0_i === 1'b0)
        begin
            @(negedge rx_clk_0_i);
        end

        // Start comparing transmitted data to received data
        $display("** Note: Comparing Received Frame 1 with Transmitted Frame 1 of EMAC0");

        // Frame has started, loop over columns of frame
        while (rx_data_valid_0_i !== 1'b0)
        begin
            // only check contents of good frames
            if (frame1_underrun_r !== 1'b1)
            begin
                if (rx_data_valid_0_i !== frame1_valid_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA_VALID incorrect");
                end
                if (rx_data_0_i !== frame1_data_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA incorrect");
                end
            end
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r  = rx_bad_frame_0_i;
            // Wait for next column of data
            CURRENT_RX_COL = CURRENT_RX_COL + 1;
            @(negedge rx_clk_0_i);
         end

        // Check whether frame has been flagged at the right time
        while (good_frame_flagged_0_r === 1'b0 && bad_frame_flagged_0_r === 1'b0)
        begin
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r = rx_bad_frame_0_i;
            if (rx_data_valid_0_i !== 1'b0)
            begin
                $display("** Error: New frame received before GOOD/BAD flag from previous frame");
            end
            @(negedge rx_clk_0_i);
        end

        // Check good frame/bad frame matches what was injected
        if (frame1_underrun_r === 1'b1)
        begin
            if (bad_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Bad frame flagged as good by RX");
            end
        end
        else
        begin
            if (good_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Good frame flagged as bad by RX");
            end
        end

        ////////////////////////////////////////////////////////////////////////
        // Check Frame 2
        ////////////////////////////////////////////////////////////////////////
        CURRENT_RX_COL     = 0;
        good_frame_flagged_0_r = 1'b0;
        bad_frame_flagged_0_r  = 1'b0;

        // Wait until the first real column of data to come out of RX client
        while (rx_data_valid_0_i === 1'b0)
        begin
            @(negedge rx_clk_0_i);
        end

        // Start comparing transmitted data to received data
        $display("** Note: Comparing Received Frame 2 with Transmitted Frame 2 of EMAC0");

        // Frame has started, loop over columns of frame
        while (rx_data_valid_0_i !== 1'b0)
        begin
            // only check contents of good frames
            if (frame2_underrun_r !== 1'b1)
            begin
                if (rx_data_valid_0_i !== frame2_valid_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA_VALID incorrect");
                end
                if (rx_data_0_i !== frame1_data_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA incorrect");
                end
            end
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r  = rx_bad_frame_0_i;
            // Wait for next column of data
            CURRENT_RX_COL = CURRENT_RX_COL + 1;
            @(negedge rx_clk_0_i);
         end

        // Check whether frame has been flagged at the right time
        while (good_frame_flagged_0_r === 1'b0 && bad_frame_flagged_0_r === 1'b0)
        begin
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r = rx_bad_frame_0_i;
            if (rx_data_valid_0_i !== 1'b0)
            begin
                $display("** Error: New frame received before GOOD/BAD flag from previous frame");
            end
            @(negedge rx_clk_0_i);
        end

        // Check good frame/bad frame matches what was injected
        if (frame2_underrun_r === 1'b1)
        begin
            if (bad_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Bad frame flagged as good by RX");
            end
        end
        else
        begin
            if (good_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Good frame flagged as bad by RX");
            end
        end

        ////////////////////////////////////////////////////////////////////////
        // Check Frame 3
        ////////////////////////////////////////////////////////////////////////
        CURRENT_RX_COL     = 0;
        good_frame_flagged_0_r = 1'b0;
        bad_frame_flagged_0_r  = 1'b0;

        // Wait until the first real column of data to come out of RX client
        while (rx_data_valid_0_i === 1'b0)
        begin
            @(negedge rx_clk_0_i);
        end

        // Start comparing transmitted data to received data
        $display("** Note: Comparing Received Frame 3 with Transmitted Frame 3 of EMAC0");

        // Frame has started, loop over columns of frame
        while (rx_data_valid_0_i !== 1'b0)
        begin
            // only check contents of good frames
            if (frame3_underrun_r !== 1'b1)
            begin
                if (rx_data_valid_0_i !== frame3_valid_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA_VALID incorrect");
                end
                if (rx_data_0_i !== frame3_data_r[CURRENT_RX_COL])
                begin
                    $display("** Error: RX_DATA incorrect");
                end
            end
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r  = rx_bad_frame_0_i;
            // Wait for next column of data
            CURRENT_RX_COL = CURRENT_RX_COL + 1;
            @(negedge rx_clk_0_i);
         end

        // Check whether frame has been flagged at the right time
        while (good_frame_flagged_0_r === 1'b0 && bad_frame_flagged_0_r === 1'b0)
        begin
            good_frame_flagged_0_r = rx_good_frame_0_i;
            bad_frame_flagged_0_r = rx_bad_frame_0_i;
            if (rx_data_valid_0_i !== 1'b0)
            begin
                $display("** Error: New frame received before GOOD/BAD flag from previous frame");
            end
            @(negedge rx_clk_0_i);
        end

        // Check good frame/bad frame matches what was injected
        if (frame3_underrun_r === 1'b1)
        begin
            if (bad_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Bad frame flagged as good by RX");
            end
        end
        else
        begin
            if (good_frame_flagged_0_r !== 1'b1)
            begin
                $display("** Error: Good frame flagged as bad by RX");
            end
        end

    ////////////////////////////////////////////////////////////////////////////
    // Our work here is done
    ////////////////////////////////////////////////////////////////////////////
    $display("** End: Simulation Stopped");
    $stop;


    end


endmodule
