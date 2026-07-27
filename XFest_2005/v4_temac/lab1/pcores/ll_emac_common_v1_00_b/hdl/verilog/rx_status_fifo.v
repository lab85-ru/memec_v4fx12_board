//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:34 $
//
//////////////////////////////////////////////////////////////////////////////
// rx_status_fifo - Receive Status FIFO Wrapper
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: rx_status_fifo.v
//
// Description:
//  This module serves as a black box wrapper for the rx_status_fifo.
//  Note: Synthesis attributes were added after netgen created this file.
//        "// synthesis black_box", "// synthesis translate_off", and
//        "// synthesis translate_on" attributes were added so this module
//        can be used for both synthesis and simulation.  If a new model
//        is generated, these attributes must be replaced by hand.
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      CJB
// History:
//
//////////////////////////////////////////////////////////////////////////////

// Xilinx Verilog netlist produced by netgen application (version G.28)
// Command      : -ofmt verilog -sim rx_status_fifo.ngd
// Input file   : rx_status_fifo.ngd
// Output file  : rx_status_fifo.v
// Design name  : rx_status_fifo
// # of Modules : 1
// Xilinx       :
// Device       : 2vp20ff896-6

// This verilog netlist is a simulation model and uses simulation
// primitives which may not represent the true implementation of the
// device, however the netlist is functionally correct and should not
// be modified. This file cannot be synthesized and should only be used
// with supported simulation tools.

`timescale 1 ns/1 ps
// synthesis translate_off
`uselib lib=unisims_ver lib=simprims_ver
// synthesis translate_on

module rx_status_fifo (
  rd_en, wr_en, full, empty, wr_clk, ainit, rd_clk, dout, din
); // synthesis black_box
  input rd_en;
  input wr_en;
  output full;
  output empty;
  input wr_clk;
  input ainit;
  input rd_clk;
  output [35 : 0] dout;
  input [35 : 0] din;
  // synthesis translate_off
  wire N0;
  wire N1;
  wire N2;
  wire N3;
  wire N4;
  wire N5;
  wire N6;
  wire N7;
  wire N8;
  wire N9;
  wire N10;
  wire N11;
  wire N12;
  wire N13;
  wire N14;
  wire N15;
  wire N16;
  wire N17;
  wire N18;
  wire N19;
  wire N20;
  wire N21;
  wire NlwRenamedSig_OI_full;
  wire NlwRenamedSig_OI_empty;
  wire N2947;
  wire N2949;
  wire N2980;
  wire N2981;
  wire N2982;
  wire N2983;
  wire N2984;
  wire N2985;
  wire N2986;
  wire N2987;
  wire N2988;
  wire N2998;
  wire N2999;
  wire N3000;
  wire N3001;
  wire N3002;
  wire N3003;
  wire N3004;
  wire N3005;
  wire N3006;
  wire N3007;
  wire N3008;
  wire N3009;
  wire N3010;
  wire N3011;
  wire N3012;
  wire N3013;
  wire N3014;
  wire N3015;
  wire N3052;
  wire N3053;
  wire N3054;
  wire N3055;
  wire N3056;
  wire N3057;
  wire N3058;
  wire N3059;
  wire N3060;
  wire N3070;
  wire N3071;
  wire N3072;
  wire N3073;
  wire N3074;
  wire N3075;
  wire N3076;
  wire N3077;
  wire N3078;
  wire N3314;
  wire N3315;
  wire N3316;
  wire N3317;
  wire N3318;
  wire N3319;
  wire N3320;
  wire N3321;
  wire N3322;
  wire N3323;
  wire N3325;
  wire N3328;
  wire N3330;
  wire N3333;
  wire N3335;
  wire N3338;
  wire N3340;
  wire N3343;
  wire N3345;
  wire N3348;
  wire N3350;
  wire N3353;
  wire N3355;
  wire N3358;
  wire N3360;
  wire N3363;
  wire N3709;
  wire N3749;
  wire N3789;
  wire N3829;
  wire N3869;
  wire N3909;
  wire N3949;
  wire N3989;
  wire N4029;
  wire N4053;
  wire N4054;
  wire N4055;
  wire N4056;
  wire N4057;
  wire N4058;
  wire N4059;
  wire N4060;
  wire N4061;
  wire N4062;
  wire N4063;
  wire N4064;
  wire N4065;
  wire N4066;
  wire N4067;
  wire N4068;
  wire N4069;
  wire N4070;
  wire N4072;
  wire N4073;
  wire N4074;
  wire N4343;
  wire N4344;
  wire N4345;
  wire N4346;
  wire N4347;
  wire N4348;
  wire N4349;
  wire N4350;
  wire N4351;
  wire N4352;
  wire N4354;
  wire N4357;
  wire N4359;
  wire N4362;
  wire N4364;
  wire N4367;
  wire N4369;
  wire N4372;
  wire N4374;
  wire N4377;
  wire N4379;
  wire N4382;
  wire N4384;
  wire N4387;
  wire N4389;
  wire N4392;
  wire N4738;
  wire N4778;
  wire N4818;
  wire N4858;
  wire N4898;
  wire N4938;
  wire N4978;
  wire N5018;
  wire N5058;
  wire N5205;
  wire N5206;
  wire N5207;
  wire N5208;
  wire N5209;
  wire N5210;
  wire N5211;
  wire N5212;
  wire N5213;
  wire N5214;
  wire N5215;
  wire N5216;
  wire N5217;
  wire N5218;
  wire N5219;
  wire N5220;
  wire N5221;
  wire N5222;
  wire N5224;
  wire N5225;
  wire N5226;
  wire \BU150/LO ;
  wire \BU150/O ;
  wire \BU153/LO ;
  wire \BU153/O ;
  wire \BU180/O ;
  wire \BU347/LO ;
  wire \BU347/O ;
  wire \BU350/LO ;
  wire \BU350/O ;
  wire \BU377/O ;
  wire GSR = glbl.GSR;
  wire \BU33.GSR.OR ;
  wire \BU39.GSR.OR ;
  wire \BU45.GSR.OR ;
  wire \BU51.GSR.OR ;
  wire \BU57.GSR.OR ;
  wire \BU63.GSR.OR ;
  wire \BU69.GSR.OR ;
  wire \BU75.GSR.OR ;
  wire \BU80.GSR.OR ;
  wire \BU89.GSR.OR ;
  wire \BU96.GSR.OR ;
  wire \BU103.GSR.OR ;
  wire \BU110.GSR.OR ;
  wire \BU117.GSR.OR ;
  wire \BU124.GSR.OR ;
  wire \BU131.GSR.OR ;
  wire \BU138.GSR.OR ;
  wire \BU145.GSR.OR ;
  wire \BU151.GSR.OR ;
  wire \BU154.GSR.OR ;
  wire \BU160.GSR.OR ;
  wire \BU163.GSR.OR ;
  wire \BU166.GSR.OR ;
  wire \BU169.GSR.OR ;
  wire \BU172.GSR.OR ;
  wire \BU175.GSR.OR ;
  wire \BU178.GSR.OR ;
  wire \BU184.GSR.OR ;
  wire \BU210.GSR.OR ;
  wire \BU216.GSR.OR ;
  wire \BU222.GSR.OR ;
  wire \BU228.GSR.OR ;
  wire \BU234.GSR.OR ;
  wire \BU240.GSR.OR ;
  wire \BU246.GSR.OR ;
  wire \BU252.GSR.OR ;
  wire \BU257.GSR.OR ;
  wire \BU266.GSR.OR ;
  wire \BU273.GSR.OR ;
  wire \BU280.GSR.OR ;
  wire \BU287.GSR.OR ;
  wire \BU294.GSR.OR ;
  wire \BU301.GSR.OR ;
  wire \BU308.GSR.OR ;
  wire \BU315.GSR.OR ;
  wire \BU322.GSR.OR ;
  wire \BU327.GSR.OR ;
  wire \BU329.GSR.OR ;
  wire \BU331.GSR.OR ;
  wire \BU333.GSR.OR ;
  wire \BU335.GSR.OR ;
  wire \BU337.GSR.OR ;
  wire \BU339.GSR.OR ;
  wire \BU341.GSR.OR ;
  wire \BU343.GSR.OR ;
  wire \BU348.GSR.OR ;
  wire \BU351.GSR.OR ;
  wire \BU357.GSR.OR ;
  wire \BU360.GSR.OR ;
  wire \BU363.GSR.OR ;
  wire \BU366.GSR.OR ;
  wire \BU369.GSR.OR ;
  wire \BU372.GSR.OR ;
  wire \BU375.GSR.OR ;
  wire \BU381.GSR.OR ;
  wire \NLW_B7_DOA[31]_UNCONNECTED ;
  wire \NLW_B7_DOA[28]_UNCONNECTED ;
  wire \NLW_B7_DOA[3]_UNCONNECTED ;
  wire \NLW_B7_DOA[29]_UNCONNECTED ;
  wire \NLW_B7_DOA[4]_UNCONNECTED ;
  wire \NLW_B7_DOA[5]_UNCONNECTED ;
  wire \NLW_B7_DOA[6]_UNCONNECTED ;
  wire \NLW_B7_DOA[7]_UNCONNECTED ;
  wire \NLW_B7_DOA[8]_UNCONNECTED ;
  wire \NLW_B7_DOA[9]_UNCONNECTED ;
  wire \NLW_B7_DOPA[0]_UNCONNECTED ;
  wire \NLW_B7_DOPA[1]_UNCONNECTED ;
  wire \NLW_B7_DOPA[2]_UNCONNECTED ;
  wire \NLW_B7_DOPA[3]_UNCONNECTED ;
  wire \NLW_B7_DOA[10]_UNCONNECTED ;
  wire \NLW_B7_DOA[11]_UNCONNECTED ;
  wire \NLW_B7_DOA[12]_UNCONNECTED ;
  wire \NLW_B7_DOA[13]_UNCONNECTED ;
  wire \NLW_B7_DOA[14]_UNCONNECTED ;
  wire \NLW_B7_DOA[15]_UNCONNECTED ;
  wire \NLW_B7_DOA[16]_UNCONNECTED ;
  wire \NLW_B7_DOA[20]_UNCONNECTED ;
  wire \NLW_B7_DOA[17]_UNCONNECTED ;
  wire \NLW_B7_DOA[21]_UNCONNECTED ;
  wire \NLW_B7_DOA[18]_UNCONNECTED ;
  wire \NLW_B7_DOA[22]_UNCONNECTED ;
  wire \NLW_B7_DOA[19]_UNCONNECTED ;
  wire \NLW_B7_DOA[23]_UNCONNECTED ;
  wire \NLW_B7_DOA[24]_UNCONNECTED ;
  wire \NLW_B7_DOA[25]_UNCONNECTED ;
  wire \NLW_B7_DOA[0]_UNCONNECTED ;
  wire \NLW_B7_DOA[26]_UNCONNECTED ;
  wire \NLW_B7_DOA[1]_UNCONNECTED ;
  wire \NLW_B7_DOA[30]_UNCONNECTED ;
  wire \NLW_B7_DOA[27]_UNCONNECTED ;
  wire \NLW_B7_DOA[2]_UNCONNECTED ;
  wire GND;
  wire NLW_BU157_O_UNCONNECTED;
  wire NLW_BU182_O_UNCONNECTED;
  wire NLW_BU354_O_UNCONNECTED;
  wire NLW_BU379_O_UNCONNECTED;
  wire NLW_BU150_SEL_UNCONNECTED;
  wire NLW_BU347_SEL_UNCONNECTED;
  assign
    full = NlwRenamedSig_OI_full,
    empty = NlwRenamedSig_OI_empty;
  X_ONE VCC (
    .O(N1)
  );
  X_ZERO GND_0 (
    .O(N0)
  );
  defparam B7.WRITE_MODE_A = "NO_CHANGE";
  defparam B7.WRITE_MODE_B = "NO_CHANGE";
  defparam B7.INIT_00 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_01 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_02 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_03 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_04 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_05 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_06 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_07 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_08 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_09 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_0A = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_0B = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_0C = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_0D = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_0E = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_0F = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_10 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_11 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_12 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_13 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_14 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_15 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_16 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_17 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_18 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_19 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_1A = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_1B = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_1C = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_1D = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_1E = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_1F = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_20 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_21 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_22 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_23 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_24 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_25 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_26 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_27 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_28 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_29 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_2A = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_2B = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_2C = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_2D = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_2E = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_2F = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_30 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_31 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_32 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_33 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_34 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_35 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_36 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_37 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_38 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_39 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_3A = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_3B = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_3C = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_3D = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_3E = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_3F = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_00 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_01 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_02 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_03 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_04 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_05 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_06 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INITP_07 = 256'h0000000000000000000000000000000000000000000000000000000000000000;
  defparam B7.INIT_A = 36'h000000000;
  defparam B7.INIT_B = 36'h000000000;
  defparam B7.SRVAL_A = 36'h000000000;
  defparam B7.SRVAL_B = 36'h000000000;
  X_RAMB16_S36_S36 B7 (
    .ENA(N1),
    .ENB(N20),
    .SSRA(N0),
    .SSRB(N0),
    .WEA(N21),
    .WEB(N0),
    .CLKA(wr_clk),
    .CLKB(rd_clk),
    .GSR(GSR),
    .DIA({din[31], din[30], din[29], din[28], din[27], din[26], din[25], din[24], din[23], din[22], din[21], din[20], din[19], din[18], din[17],
din[16], din[15], din[14], din[13], din[12], din[11], din[10], din[9], din[8], din[7], din[6], din[5], din[4], din[3], din[2], din[1], din[0]}),
    .DOA({\NLW_B7_DOA[31]_UNCONNECTED , \NLW_B7_DOA[30]_UNCONNECTED , \NLW_B7_DOA[29]_UNCONNECTED , \NLW_B7_DOA[28]_UNCONNECTED ,
\NLW_B7_DOA[27]_UNCONNECTED , \NLW_B7_DOA[26]_UNCONNECTED , \NLW_B7_DOA[25]_UNCONNECTED , \NLW_B7_DOA[24]_UNCONNECTED , \NLW_B7_DOA[23]_UNCONNECTED ,
\NLW_B7_DOA[22]_UNCONNECTED , \NLW_B7_DOA[21]_UNCONNECTED , \NLW_B7_DOA[20]_UNCONNECTED , \NLW_B7_DOA[19]_UNCONNECTED , \NLW_B7_DOA[18]_UNCONNECTED ,
\NLW_B7_DOA[17]_UNCONNECTED , \NLW_B7_DOA[16]_UNCONNECTED , \NLW_B7_DOA[15]_UNCONNECTED , \NLW_B7_DOA[14]_UNCONNECTED , \NLW_B7_DOA[13]_UNCONNECTED ,
\NLW_B7_DOA[12]_UNCONNECTED , \NLW_B7_DOA[11]_UNCONNECTED , \NLW_B7_DOA[10]_UNCONNECTED , \NLW_B7_DOA[9]_UNCONNECTED , \NLW_B7_DOA[8]_UNCONNECTED ,
\NLW_B7_DOA[7]_UNCONNECTED , \NLW_B7_DOA[6]_UNCONNECTED , \NLW_B7_DOA[5]_UNCONNECTED , \NLW_B7_DOA[4]_UNCONNECTED , \NLW_B7_DOA[3]_UNCONNECTED ,
\NLW_B7_DOA[2]_UNCONNECTED , \NLW_B7_DOA[1]_UNCONNECTED , \NLW_B7_DOA[0]_UNCONNECTED }),
    .DOB({dout[31], dout[30], dout[29], dout[28], dout[27], dout[26], dout[25], dout[24], dout[23], dout[22], dout[21], dout[20], dout[19], dout[18],
dout[17], dout[16], dout[15], dout[14], dout[13], dout[12], dout[11], dout[10], dout[9], dout[8], dout[7], dout[6], dout[5], dout[4], dout[3], dout[2]
, dout[1], dout[0]}),
    .DIB({N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0, N0}),
    .DOPB({dout[35], dout[34], dout[33], dout[32]}),
    .ADDRB({N11, N12, N13, N14, N15, N16, N17, N18, N19}),
    .DOPA({\NLW_B7_DOPA[3]_UNCONNECTED , \NLW_B7_DOPA[2]_UNCONNECTED , \NLW_B7_DOPA[1]_UNCONNECTED , \NLW_B7_DOPA[0]_UNCONNECTED }),
    .ADDRA({N2, N3, N4, N5, N6, N7, N8, N9, N10}),
    .DIPB({N0, N0, N0, N0}),
    .DIPA({din[35], din[34], din[33], din[32]})
  );
  defparam BU16.INIT = 16'h2222;
  X_LUT4 BU16 (
    .ADR0(rd_en),
    .ADR1(NlwRenamedSig_OI_empty),
    .ADR2(N0),
    .ADR3(N0),
    .O(N2947)
  );
  defparam BU22.INIT = 16'h2222;
  X_LUT4 BU22 (
    .ADR0(rd_en),
    .ADR1(NlwRenamedSig_OI_empty),
    .ADR2(N0),
    .ADR3(N0),
    .O(N20)
  );
  defparam BU29.INIT = 16'h5555;
  X_LUT4 BU29 (
    .ADR0(N19),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3323)
  );
  X_MUX2 BU30 (
    .IB(N0),
    .IA(N19),
    .O(N3325),
    .SEL(N3323)
  );
  X_XOR2 BU31 (
    .I0(N0),
    .I1(N3323),
    .O(N3314)
  );
  defparam BU33.INIT = 1'b0;
  X_FF BU33 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3314),
    .O(N19),
    .RST(\BU33.GSR.OR ),
    .SET(GND)
  );
  defparam BU35.INIT = 16'haaaa;
  X_LUT4 BU35 (
    .ADR0(N18),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3328)
  );
  X_MUX2 BU36 (
    .IB(N3325),
    .IA(N18),
    .O(N3330),
    .SEL(N3328)
  );
  X_XOR2 BU37 (
    .I0(N3325),
    .I1(N3328),
    .O(N3315)
  );
  defparam BU39.INIT = 1'b0;
  X_FF BU39 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3315),
    .O(N18),
    .RST(\BU39.GSR.OR ),
    .SET(GND)
  );
  defparam BU41.INIT = 16'haaaa;
  X_LUT4 BU41 (
    .ADR0(N17),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3333)
  );
  X_MUX2 BU42 (
    .IB(N3330),
    .IA(N17),
    .O(N3335),
    .SEL(N3333)
  );
  X_XOR2 BU43 (
    .I0(N3330),
    .I1(N3333),
    .O(N3316)
  );
  defparam BU45.INIT = 1'b0;
  X_FF BU45 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3316),
    .O(N17),
    .RST(\BU45.GSR.OR ),
    .SET(GND)
  );
  defparam BU47.INIT = 16'haaaa;
  X_LUT4 BU47 (
    .ADR0(N16),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3338)
  );
  X_MUX2 BU48 (
    .IB(N3335),
    .IA(N16),
    .O(N3340),
    .SEL(N3338)
  );
  X_XOR2 BU49 (
    .I0(N3335),
    .I1(N3338),
    .O(N3317)
  );
  defparam BU51.INIT = 1'b0;
  X_FF BU51 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3317),
    .O(N16),
    .RST(\BU51.GSR.OR ),
    .SET(GND)
  );
  defparam BU53.INIT = 16'haaaa;
  X_LUT4 BU53 (
    .ADR0(N15),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3343)
  );
  X_MUX2 BU54 (
    .IB(N3340),
    .IA(N15),
    .O(N3345),
    .SEL(N3343)
  );
  X_XOR2 BU55 (
    .I0(N3340),
    .I1(N3343),
    .O(N3318)
  );
  defparam BU57.INIT = 1'b0;
  X_FF BU57 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3318),
    .O(N15),
    .RST(\BU57.GSR.OR ),
    .SET(GND)
  );
  defparam BU59.INIT = 16'haaaa;
  X_LUT4 BU59 (
    .ADR0(N14),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3348)
  );
  X_MUX2 BU60 (
    .IB(N3345),
    .IA(N14),
    .O(N3350),
    .SEL(N3348)
  );
  X_XOR2 BU61 (
    .I0(N3345),
    .I1(N3348),
    .O(N3319)
  );
  defparam BU63.INIT = 1'b0;
  X_FF BU63 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3319),
    .O(N14),
    .RST(\BU63.GSR.OR ),
    .SET(GND)
  );
  defparam BU65.INIT = 16'haaaa;
  X_LUT4 BU65 (
    .ADR0(N13),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3353)
  );
  X_MUX2 BU66 (
    .IB(N3350),
    .IA(N13),
    .O(N3355),
    .SEL(N3353)
  );
  X_XOR2 BU67 (
    .I0(N3350),
    .I1(N3353),
    .O(N3320)
  );
  defparam BU69.INIT = 1'b0;
  X_FF BU69 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3320),
    .O(N13),
    .RST(\BU69.GSR.OR ),
    .SET(GND)
  );
  defparam BU71.INIT = 16'haaaa;
  X_LUT4 BU71 (
    .ADR0(N12),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3358)
  );
  X_MUX2 BU72 (
    .IB(N3355),
    .IA(N12),
    .O(N3360),
    .SEL(N3358)
  );
  X_XOR2 BU73 (
    .I0(N3355),
    .I1(N3358),
    .O(N3321)
  );
  defparam BU75.INIT = 1'b0;
  X_FF BU75 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3321),
    .O(N12),
    .RST(\BU75.GSR.OR ),
    .SET(GND)
  );
  defparam BU77.INIT = 16'haaaa;
  X_LUT4 BU77 (
    .ADR0(N11),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3363)
  );
  X_XOR2 BU78 (
    .I0(N3360),
    .I1(N3363),
    .O(N3322)
  );
  defparam BU80.INIT = 1'b0;
  X_FF BU80 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3322),
    .O(N11),
    .RST(\BU80.GSR.OR ),
    .SET(GND)
  );
  defparam BU88.INIT = 16'h6666;
  X_LUT4 BU88 (
    .ADR0(N19),
    .ADR1(N18),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3709)
  );
  defparam BU89.INIT = 1'b0;
  X_FF BU89 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3709),
    .O(N2988),
    .RST(\BU89.GSR.OR ),
    .SET(GND)
  );
  defparam BU95.INIT = 16'h6666;
  X_LUT4 BU95 (
    .ADR0(N18),
    .ADR1(N17),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3749)
  );
  defparam BU96.INIT = 1'b0;
  X_FF BU96 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3749),
    .O(N2987),
    .RST(\BU96.GSR.OR ),
    .SET(GND)
  );
  defparam BU102.INIT = 16'h6666;
  X_LUT4 BU102 (
    .ADR0(N17),
    .ADR1(N16),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3789)
  );
  defparam BU103.INIT = 1'b0;
  X_FF BU103 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3789),
    .O(N2986),
    .RST(\BU103.GSR.OR ),
    .SET(GND)
  );
  defparam BU109.INIT = 16'h6666;
  X_LUT4 BU109 (
    .ADR0(N16),
    .ADR1(N15),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3829)
  );
  defparam BU110.INIT = 1'b0;
  X_FF BU110 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3829),
    .O(N2985),
    .RST(\BU110.GSR.OR ),
    .SET(GND)
  );
  defparam BU116.INIT = 16'h6666;
  X_LUT4 BU116 (
    .ADR0(N15),
    .ADR1(N14),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3869)
  );
  defparam BU117.INIT = 1'b0;
  X_FF BU117 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3869),
    .O(N2984),
    .RST(\BU117.GSR.OR ),
    .SET(GND)
  );
  defparam BU123.INIT = 16'h6666;
  X_LUT4 BU123 (
    .ADR0(N14),
    .ADR1(N13),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3909)
  );
  defparam BU124.INIT = 1'b0;
  X_FF BU124 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3909),
    .O(N2983),
    .RST(\BU124.GSR.OR ),
    .SET(GND)
  );
  defparam BU130.INIT = 16'h6666;
  X_LUT4 BU130 (
    .ADR0(N13),
    .ADR1(N12),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3949)
  );
  defparam BU131.INIT = 1'b0;
  X_FF BU131 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3949),
    .O(N2982),
    .RST(\BU131.GSR.OR ),
    .SET(GND)
  );
  defparam BU137.INIT = 16'h6666;
  X_LUT4 BU137 (
    .ADR0(N12),
    .ADR1(N11),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3989)
  );
  defparam BU138.INIT = 1'b0;
  X_FF BU138 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3989),
    .O(N2981),
    .RST(\BU138.GSR.OR ),
    .SET(GND)
  );
  defparam BU144.INIT = 16'h6666;
  X_LUT4 BU144 (
    .ADR0(N11),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4029)
  );
  defparam BU145.INIT = 1'b1;
  X_FF BU145 (
    .SET(\BU145.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N4029),
    .O(N2980),
    .RST(GND)
  );
  defparam BU149.INIT = 16'hfffe;
  X_LUT4 BU149 (
    .ADR0(rd_en),
    .ADR1(NlwRenamedSig_OI_empty),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4072)
  );
  defparam BU151.INIT = 1'b1;
  X_FF BU151 (
    .SET(\BU151.GSR.OR ),
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3060),
    .O(N3078),
    .RST(GND)
  );
  defparam BU152.INIT = 16'hffff;
  X_LUT4 BU152 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4074)
  );
  defparam BU154.INIT = 1'b0;
  X_FF BU154 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3059),
    .O(N3077),
    .RST(\BU154.GSR.OR ),
    .SET(GND)
  );
  defparam BU155.INIT = 16'h99a5;
  X_LUT4 BU155 (
    .ADR0(N2988),
    .ADR1(N3060),
    .ADR2(N3078),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4061)
  );
  X_MUX2 BU156 (
    .IB(N1),
    .IA(N0),
    .O(N4070),
    .SEL(N4061)
  );
  defparam BU157.INIT = 1'b0;
  X_FF BU157 (
    .CE(N0),
    .CLK(N0),
    .I(N0),
    .O(NLW_BU157_O_UNCONNECTED),
    .RST(GSR),
    .SET(GND)
  );
  defparam BU158.INIT = 16'h99a5;
  X_LUT4 BU158 (
    .ADR0(N2987),
    .ADR1(N3059),
    .ADR2(N3077),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4060)
  );
  X_MUX2 BU159 (
    .IB(N4070),
    .IA(N0),
    .O(N4069),
    .SEL(N4060)
  );
  defparam BU160.INIT = 1'b0;
  X_FF BU160 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3058),
    .O(N3076),
    .RST(\BU160.GSR.OR ),
    .SET(GND)
  );
  defparam BU161.INIT = 16'h99a5;
  X_LUT4 BU161 (
    .ADR0(N2986),
    .ADR1(N3058),
    .ADR2(N3076),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4059)
  );
  X_MUX2 BU162 (
    .IB(N4069),
    .IA(N0),
    .O(N4068),
    .SEL(N4059)
  );
  defparam BU163.INIT = 1'b0;
  X_FF BU163 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3057),
    .O(N3075),
    .RST(\BU163.GSR.OR ),
    .SET(GND)
  );
  defparam BU164.INIT = 16'h99a5;
  X_LUT4 BU164 (
    .ADR0(N2985),
    .ADR1(N3057),
    .ADR2(N3075),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4058)
  );
  X_MUX2 BU165 (
    .IB(N4068),
    .IA(N0),
    .O(N4067),
    .SEL(N4058)
  );
  defparam BU166.INIT = 1'b0;
  X_FF BU166 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3056),
    .O(N3074),
    .RST(\BU166.GSR.OR ),
    .SET(GND)
  );
  defparam BU167.INIT = 16'h99a5;
  X_LUT4 BU167 (
    .ADR0(N2984),
    .ADR1(N3056),
    .ADR2(N3074),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4057)
  );
  X_MUX2 BU168 (
    .IB(N4067),
    .IA(N0),
    .O(N4066),
    .SEL(N4057)
  );
  defparam BU169.INIT = 1'b0;
  X_FF BU169 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3055),
    .O(N3073),
    .RST(\BU169.GSR.OR ),
    .SET(GND)
  );
  defparam BU170.INIT = 16'h99a5;
  X_LUT4 BU170 (
    .ADR0(N2983),
    .ADR1(N3055),
    .ADR2(N3073),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4056)
  );
  X_MUX2 BU171 (
    .IB(N4066),
    .IA(N0),
    .O(N4065),
    .SEL(N4056)
  );
  defparam BU172.INIT = 1'b0;
  X_FF BU172 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3054),
    .O(N3072),
    .RST(\BU172.GSR.OR ),
    .SET(GND)
  );
  defparam BU173.INIT = 16'h99a5;
  X_LUT4 BU173 (
    .ADR0(N2982),
    .ADR1(N3054),
    .ADR2(N3072),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4055)
  );
  X_MUX2 BU174 (
    .IB(N4065),
    .IA(N0),
    .O(N4064),
    .SEL(N4055)
  );
  defparam BU175.INIT = 1'b0;
  X_FF BU175 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3053),
    .O(N3071),
    .RST(\BU175.GSR.OR ),
    .SET(GND)
  );
  defparam BU176.INIT = 16'h99a5;
  X_LUT4 BU176 (
    .ADR0(N2981),
    .ADR1(N3053),
    .ADR2(N3071),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4054)
  );
  X_MUX2 BU177 (
    .IB(N4064),
    .IA(N0),
    .O(N4063),
    .SEL(N4054)
  );
  defparam BU178.INIT = 1'b1;
  X_FF BU178 (
    .SET(\BU178.GSR.OR ),
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3052),
    .O(N3070),
    .RST(GND)
  );
  defparam BU179.INIT = 16'h99a5;
  X_LUT4 BU179 (
    .ADR0(N2980),
    .ADR1(N3052),
    .ADR2(N3070),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4053)
  );
  defparam BU182.INIT = 16'hffff;
  X_LUT4 BU182 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(NLW_BU182_O_UNCONNECTED)
  );
  X_XOR2 BU183 (
    .I0(N4062),
    .I1(N0),
    .O(N4073)
  );
  defparam BU184.INIT = 1'b1;
  X_FF BU184 (
    .SET(\BU184.GSR.OR ),
    .CE(N4072),
    .CLK(rd_clk),
    .I(N4073),
    .O(NlwRenamedSig_OI_empty),
    .RST(GND)
  );
  defparam BU193.INIT = 16'h2222;
  X_LUT4 BU193 (
    .ADR0(wr_en),
    .ADR1(NlwRenamedSig_OI_full),
    .ADR2(N0),
    .ADR3(N0),
    .O(N2949)
  );
  defparam BU199.INIT = 16'h2222;
  X_LUT4 BU199 (
    .ADR0(wr_en),
    .ADR1(NlwRenamedSig_OI_full),
    .ADR2(N0),
    .ADR3(N0),
    .O(N21)
  );
  defparam BU206.INIT = 16'h5555;
  X_LUT4 BU206 (
    .ADR0(N10),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4352)
  );
  X_MUX2 BU207 (
    .IB(N0),
    .IA(N10),
    .O(N4354),
    .SEL(N4352)
  );
  X_XOR2 BU208 (
    .I0(N0),
    .I1(N4352),
    .O(N4343)
  );
  defparam BU210.INIT = 1'b0;
  X_FF BU210 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4343),
    .O(N10),
    .RST(\BU210.GSR.OR ),
    .SET(GND)
  );
  defparam BU212.INIT = 16'haaaa;
  X_LUT4 BU212 (
    .ADR0(N9),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4357)
  );
  X_MUX2 BU213 (
    .IB(N4354),
    .IA(N9),
    .O(N4359),
    .SEL(N4357)
  );
  X_XOR2 BU214 (
    .I0(N4354),
    .I1(N4357),
    .O(N4344)
  );
  defparam BU216.INIT = 1'b0;
  X_FF BU216 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4344),
    .O(N9),
    .RST(\BU216.GSR.OR ),
    .SET(GND)
  );
  defparam BU218.INIT = 16'haaaa;
  X_LUT4 BU218 (
    .ADR0(N8),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4362)
  );
  X_MUX2 BU219 (
    .IB(N4359),
    .IA(N8),
    .O(N4364),
    .SEL(N4362)
  );
  X_XOR2 BU220 (
    .I0(N4359),
    .I1(N4362),
    .O(N4345)
  );
  defparam BU222.INIT = 1'b0;
  X_FF BU222 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4345),
    .O(N8),
    .RST(\BU222.GSR.OR ),
    .SET(GND)
  );
  defparam BU224.INIT = 16'haaaa;
  X_LUT4 BU224 (
    .ADR0(N7),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4367)
  );
  X_MUX2 BU225 (
    .IB(N4364),
    .IA(N7),
    .O(N4369),
    .SEL(N4367)
  );
  X_XOR2 BU226 (
    .I0(N4364),
    .I1(N4367),
    .O(N4346)
  );
  defparam BU228.INIT = 1'b0;
  X_FF BU228 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4346),
    .O(N7),
    .RST(\BU228.GSR.OR ),
    .SET(GND)
  );
  defparam BU230.INIT = 16'haaaa;
  X_LUT4 BU230 (
    .ADR0(N6),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4372)
  );
  X_MUX2 BU231 (
    .IB(N4369),
    .IA(N6),
    .O(N4374),
    .SEL(N4372)
  );
  X_XOR2 BU232 (
    .I0(N4369),
    .I1(N4372),
    .O(N4347)
  );
  defparam BU234.INIT = 1'b0;
  X_FF BU234 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4347),
    .O(N6),
    .RST(\BU234.GSR.OR ),
    .SET(GND)
  );
  defparam BU236.INIT = 16'haaaa;
  X_LUT4 BU236 (
    .ADR0(N5),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4377)
  );
  X_MUX2 BU237 (
    .IB(N4374),
    .IA(N5),
    .O(N4379),
    .SEL(N4377)
  );
  X_XOR2 BU238 (
    .I0(N4374),
    .I1(N4377),
    .O(N4348)
  );
  defparam BU240.INIT = 1'b0;
  X_FF BU240 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4348),
    .O(N5),
    .RST(\BU240.GSR.OR ),
    .SET(GND)
  );
  defparam BU242.INIT = 16'haaaa;
  X_LUT4 BU242 (
    .ADR0(N4),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4382)
  );
  X_MUX2 BU243 (
    .IB(N4379),
    .IA(N4),
    .O(N4384),
    .SEL(N4382)
  );
  X_XOR2 BU244 (
    .I0(N4379),
    .I1(N4382),
    .O(N4349)
  );
  defparam BU246.INIT = 1'b0;
  X_FF BU246 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4349),
    .O(N4),
    .RST(\BU246.GSR.OR ),
    .SET(GND)
  );
  defparam BU248.INIT = 16'haaaa;
  X_LUT4 BU248 (
    .ADR0(N3),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4387)
  );
  X_MUX2 BU249 (
    .IB(N4384),
    .IA(N3),
    .O(N4389),
    .SEL(N4387)
  );
  X_XOR2 BU250 (
    .I0(N4384),
    .I1(N4387),
    .O(N4350)
  );
  defparam BU252.INIT = 1'b0;
  X_FF BU252 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4350),
    .O(N3),
    .RST(\BU252.GSR.OR ),
    .SET(GND)
  );
  defparam BU254.INIT = 16'haaaa;
  X_LUT4 BU254 (
    .ADR0(N2),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4392)
  );
  X_XOR2 BU255 (
    .I0(N4389),
    .I1(N4392),
    .O(N4351)
  );
  defparam BU257.INIT = 1'b0;
  X_FF BU257 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4351),
    .O(N2),
    .RST(\BU257.GSR.OR ),
    .SET(GND)
  );
  defparam BU265.INIT = 16'h6666;
  X_LUT4 BU265 (
    .ADR0(N10),
    .ADR1(N9),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4738)
  );
  defparam BU266.INIT = 1'b0;
  X_FF BU266 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4738),
    .O(N3060),
    .RST(\BU266.GSR.OR ),
    .SET(GND)
  );
  defparam BU272.INIT = 16'h6666;
  X_LUT4 BU272 (
    .ADR0(N9),
    .ADR1(N8),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4778)
  );
  defparam BU273.INIT = 1'b0;
  X_FF BU273 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4778),
    .O(N3059),
    .RST(\BU273.GSR.OR ),
    .SET(GND)
  );
  defparam BU279.INIT = 16'h6666;
  X_LUT4 BU279 (
    .ADR0(N8),
    .ADR1(N7),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4818)
  );
  defparam BU280.INIT = 1'b0;
  X_FF BU280 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4818),
    .O(N3058),
    .RST(\BU280.GSR.OR ),
    .SET(GND)
  );
  defparam BU286.INIT = 16'h6666;
  X_LUT4 BU286 (
    .ADR0(N7),
    .ADR1(N6),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4858)
  );
  defparam BU287.INIT = 1'b0;
  X_FF BU287 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4858),
    .O(N3057),
    .RST(\BU287.GSR.OR ),
    .SET(GND)
  );
  defparam BU293.INIT = 16'h6666;
  X_LUT4 BU293 (
    .ADR0(N6),
    .ADR1(N5),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4898)
  );
  defparam BU294.INIT = 1'b0;
  X_FF BU294 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4898),
    .O(N3056),
    .RST(\BU294.GSR.OR ),
    .SET(GND)
  );
  defparam BU300.INIT = 16'h6666;
  X_LUT4 BU300 (
    .ADR0(N5),
    .ADR1(N4),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4938)
  );
  defparam BU301.INIT = 1'b0;
  X_FF BU301 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4938),
    .O(N3055),
    .RST(\BU301.GSR.OR ),
    .SET(GND)
  );
  defparam BU307.INIT = 16'h6666;
  X_LUT4 BU307 (
    .ADR0(N4),
    .ADR1(N3),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4978)
  );
  defparam BU308.INIT = 1'b0;
  X_FF BU308 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4978),
    .O(N3054),
    .RST(\BU308.GSR.OR ),
    .SET(GND)
  );
  defparam BU314.INIT = 16'h6666;
  X_LUT4 BU314 (
    .ADR0(N3),
    .ADR1(N2),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5018)
  );
  defparam BU315.INIT = 1'b0;
  X_FF BU315 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N5018),
    .O(N3053),
    .RST(\BU315.GSR.OR ),
    .SET(GND)
  );
  defparam BU321.INIT = 16'h6666;
  X_LUT4 BU321 (
    .ADR0(N2),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5058)
  );
  defparam BU322.INIT = 1'b1;
  X_FF BU322 (
    .SET(\BU322.GSR.OR ),
    .CE(N2949),
    .CLK(wr_clk),
    .I(N5058),
    .O(N3052),
    .RST(GND)
  );
  defparam BU327.INIT = 1'b1;
  X_FF BU327 (
    .SET(\BU327.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2988),
    .O(N3006),
    .RST(GND)
  );
  defparam BU329.INIT = 1'b0;
  X_FF BU329 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2987),
    .O(N3005),
    .RST(\BU329.GSR.OR ),
    .SET(GND)
  );
  defparam BU331.INIT = 1'b0;
  X_FF BU331 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2986),
    .O(N3004),
    .RST(\BU331.GSR.OR ),
    .SET(GND)
  );
  defparam BU333.INIT = 1'b0;
  X_FF BU333 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2985),
    .O(N3003),
    .RST(\BU333.GSR.OR ),
    .SET(GND)
  );
  defparam BU335.INIT = 1'b0;
  X_FF BU335 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2984),
    .O(N3002),
    .RST(\BU335.GSR.OR ),
    .SET(GND)
  );
  defparam BU337.INIT = 1'b0;
  X_FF BU337 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2983),
    .O(N3001),
    .RST(\BU337.GSR.OR ),
    .SET(GND)
  );
  defparam BU339.INIT = 1'b0;
  X_FF BU339 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2982),
    .O(N3000),
    .RST(\BU339.GSR.OR ),
    .SET(GND)
  );
  defparam BU341.INIT = 1'b0;
  X_FF BU341 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2981),
    .O(N2999),
    .RST(\BU341.GSR.OR ),
    .SET(GND)
  );
  defparam BU343.INIT = 1'b1;
  X_FF BU343 (
    .SET(\BU343.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2980),
    .O(N2998),
    .RST(GND)
  );
  defparam BU346.INIT = 16'hfffe;
  X_LUT4 BU346 (
    .ADR0(wr_en),
    .ADR1(NlwRenamedSig_OI_full),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5224)
  );
  defparam BU348.INIT = 1'b1;
  X_FF BU348 (
    .SET(\BU348.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3006),
    .O(N3015),
    .RST(GND)
  );
  defparam BU349.INIT = 16'hffff;
  X_LUT4 BU349 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5226)
  );
  defparam BU351.INIT = 1'b1;
  X_FF BU351 (
    .SET(\BU351.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3005),
    .O(N3014),
    .RST(GND)
  );
  defparam BU352.INIT = 16'h99a5;
  X_LUT4 BU352 (
    .ADR0(N3060),
    .ADR1(N3006),
    .ADR2(N3015),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5213)
  );
  X_MUX2 BU353 (
    .IB(N1),
    .IA(N0),
    .O(N5222),
    .SEL(N5213)
  );
  defparam BU354.INIT = 1'b0;
  X_FF BU354 (
    .CE(N0),
    .CLK(N0),
    .I(N0),
    .O(NLW_BU354_O_UNCONNECTED),
    .RST(GSR),
    .SET(GND)
  );
  defparam BU355.INIT = 16'h99a5;
  X_LUT4 BU355 (
    .ADR0(N3059),
    .ADR1(N3005),
    .ADR2(N3014),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5212)
  );
  X_MUX2 BU356 (
    .IB(N5222),
    .IA(N0),
    .O(N5221),
    .SEL(N5212)
  );
  defparam BU357.INIT = 1'b0;
  X_FF BU357 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3004),
    .O(N3013),
    .RST(\BU357.GSR.OR ),
    .SET(GND)
  );
  defparam BU358.INIT = 16'h99a5;
  X_LUT4 BU358 (
    .ADR0(N3058),
    .ADR1(N3004),
    .ADR2(N3013),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5211)
  );
  X_MUX2 BU359 (
    .IB(N5221),
    .IA(N0),
    .O(N5220),
    .SEL(N5211)
  );
  defparam BU360.INIT = 1'b0;
  X_FF BU360 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3003),
    .O(N3012),
    .RST(\BU360.GSR.OR ),
    .SET(GND)
  );
  defparam BU361.INIT = 16'h99a5;
  X_LUT4 BU361 (
    .ADR0(N3057),
    .ADR1(N3003),
    .ADR2(N3012),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5210)
  );
  X_MUX2 BU362 (
    .IB(N5220),
    .IA(N0),
    .O(N5219),
    .SEL(N5210)
  );
  defparam BU363.INIT = 1'b0;
  X_FF BU363 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3002),
    .O(N3011),
    .RST(\BU363.GSR.OR ),
    .SET(GND)
  );
  defparam BU364.INIT = 16'h99a5;
  X_LUT4 BU364 (
    .ADR0(N3056),
    .ADR1(N3002),
    .ADR2(N3011),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5209)
  );
  X_MUX2 BU365 (
    .IB(N5219),
    .IA(N0),
    .O(N5218),
    .SEL(N5209)
  );
  defparam BU366.INIT = 1'b0;
  X_FF BU366 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3001),
    .O(N3010),
    .RST(\BU366.GSR.OR ),
    .SET(GND)
  );
  defparam BU367.INIT = 16'h99a5;
  X_LUT4 BU367 (
    .ADR0(N3055),
    .ADR1(N3001),
    .ADR2(N3010),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5208)
  );
  X_MUX2 BU368 (
    .IB(N5218),
    .IA(N0),
    .O(N5217),
    .SEL(N5208)
  );
  defparam BU369.INIT = 1'b0;
  X_FF BU369 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3000),
    .O(N3009),
    .RST(\BU369.GSR.OR ),
    .SET(GND)
  );
  defparam BU370.INIT = 16'h99a5;
  X_LUT4 BU370 (
    .ADR0(N3054),
    .ADR1(N3000),
    .ADR2(N3009),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5207)
  );
  X_MUX2 BU371 (
    .IB(N5217),
    .IA(N0),
    .O(N5216),
    .SEL(N5207)
  );
  defparam BU372.INIT = 1'b0;
  X_FF BU372 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2999),
    .O(N3008),
    .RST(\BU372.GSR.OR ),
    .SET(GND)
  );
  defparam BU373.INIT = 16'h99a5;
  X_LUT4 BU373 (
    .ADR0(N3053),
    .ADR1(N2999),
    .ADR2(N3008),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5206)
  );
  X_MUX2 BU374 (
    .IB(N5216),
    .IA(N0),
    .O(N5215),
    .SEL(N5206)
  );
  defparam BU375.INIT = 1'b1;
  X_FF BU375 (
    .SET(\BU375.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2998),
    .O(N3007),
    .RST(GND)
  );
  defparam BU376.INIT = 16'h99a5;
  X_LUT4 BU376 (
    .ADR0(N3052),
    .ADR1(N2998),
    .ADR2(N3007),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5205)
  );
  defparam BU379.INIT = 16'hffff;
  X_LUT4 BU379 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(NLW_BU379_O_UNCONNECTED)
  );
  X_XOR2 BU380 (
    .I0(N5214),
    .I1(N0),
    .O(N5225)
  );
  defparam BU381.INIT = 1'b1;
  X_FF BU381 (
    .SET(\BU381.GSR.OR ),
    .CE(N5224),
    .CLK(wr_clk),
    .I(N5225),
    .O(NlwRenamedSig_OI_full),
    .RST(GND)
  );
  X_BUF \BU150/MUXCY_L_BUF  (
    .I(\BU150/O ),
    .O(\BU150/LO )
  );
  X_MUX2 BU150 (
    .IA(N0),
    .IB(N1),
    .SEL(NLW_BU150_SEL_UNCONNECTED),
    .O(\BU150/O )
  );
  X_BUF \BU153/MUXCY_L_BUF  (
    .I(\BU153/O ),
    .O(\BU153/LO )
  );
  X_MUX2 BU153 (
    .IA(N0),
    .IB(N1),
    .SEL(N4074),
    .O(\BU153/O )
  );
  X_BUF \BU180/MUXCY_D_BUF  (
    .I(\BU180/O ),
    .O(N4062)
  );
  X_MUX2 BU180 (
    .IA(N0),
    .IB(N4063),
    .SEL(N4053),
    .O(\BU180/O )
  );
  X_BUF \BU347/MUXCY_L_BUF  (
    .I(\BU347/O ),
    .O(\BU347/LO )
  );
  X_MUX2 BU347 (
    .IA(N0),
    .IB(N1),
    .SEL(NLW_BU347_SEL_UNCONNECTED),
    .O(\BU347/O )
  );
  X_BUF \BU350/MUXCY_L_BUF  (
    .I(\BU350/O ),
    .O(\BU350/LO )
  );
  X_MUX2 BU350 (
    .IA(N0),
    .IB(N1),
    .SEL(N5226),
    .O(\BU350/O )
  );
  X_BUF \BU377/MUXCY_D_BUF  (
    .I(\BU377/O ),
    .O(N5214)
  );
  X_MUX2 BU377 (
    .IA(N0),
    .IB(N5215),
    .SEL(N5205),
    .O(\BU377/O )
  );
  X_OR2 \BU33.GSR.OR_1  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU33.GSR.OR )
  );
  X_OR2 \BU39.GSR.OR_2  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU39.GSR.OR )
  );
  X_OR2 \BU45.GSR.OR_3  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU45.GSR.OR )
  );
  X_OR2 \BU51.GSR.OR_4  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU51.GSR.OR )
  );
  X_OR2 \BU57.GSR.OR_5  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU57.GSR.OR )
  );
  X_OR2 \BU63.GSR.OR_6  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU63.GSR.OR )
  );
  X_OR2 \BU69.GSR.OR_7  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU69.GSR.OR )
  );
  X_OR2 \BU75.GSR.OR_8  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU75.GSR.OR )
  );
  X_OR2 \BU80.GSR.OR_9  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU80.GSR.OR )
  );
  X_OR2 \BU89.GSR.OR_10  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU89.GSR.OR )
  );
  X_OR2 \BU96.GSR.OR_11  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU96.GSR.OR )
  );
  X_OR2 \BU103.GSR.OR_12  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU103.GSR.OR )
  );
  X_OR2 \BU110.GSR.OR_13  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU110.GSR.OR )
  );
  X_OR2 \BU117.GSR.OR_14  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU117.GSR.OR )
  );
  X_OR2 \BU124.GSR.OR_15  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU124.GSR.OR )
  );
  X_OR2 \BU131.GSR.OR_16  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU131.GSR.OR )
  );
  X_OR2 \BU138.GSR.OR_17  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU138.GSR.OR )
  );
  X_OR2 \BU145.GSR.OR_18  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU145.GSR.OR )
  );
  X_OR2 \BU151.GSR.OR_19  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU151.GSR.OR )
  );
  X_OR2 \BU154.GSR.OR_20  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU154.GSR.OR )
  );
  X_OR2 \BU160.GSR.OR_21  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU160.GSR.OR )
  );
  X_OR2 \BU163.GSR.OR_22  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU163.GSR.OR )
  );
  X_OR2 \BU166.GSR.OR_23  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU166.GSR.OR )
  );
  X_OR2 \BU169.GSR.OR_24  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU169.GSR.OR )
  );
  X_OR2 \BU172.GSR.OR_25  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU172.GSR.OR )
  );
  X_OR2 \BU175.GSR.OR_26  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU175.GSR.OR )
  );
  X_OR2 \BU178.GSR.OR_27  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU178.GSR.OR )
  );
  X_OR2 \BU184.GSR.OR_28  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU184.GSR.OR )
  );
  X_OR2 \BU210.GSR.OR_29  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU210.GSR.OR )
  );
  X_OR2 \BU216.GSR.OR_30  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU216.GSR.OR )
  );
  X_OR2 \BU222.GSR.OR_31  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU222.GSR.OR )
  );
  X_OR2 \BU228.GSR.OR_32  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU228.GSR.OR )
  );
  X_OR2 \BU234.GSR.OR_33  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU234.GSR.OR )
  );
  X_OR2 \BU240.GSR.OR_34  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU240.GSR.OR )
  );
  X_OR2 \BU246.GSR.OR_35  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU246.GSR.OR )
  );
  X_OR2 \BU252.GSR.OR_36  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU252.GSR.OR )
  );
  X_OR2 \BU257.GSR.OR_37  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU257.GSR.OR )
  );
  X_OR2 \BU266.GSR.OR_38  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU266.GSR.OR )
  );
  X_OR2 \BU273.GSR.OR_39  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU273.GSR.OR )
  );
  X_OR2 \BU280.GSR.OR_40  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU280.GSR.OR )
  );
  X_OR2 \BU287.GSR.OR_41  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU287.GSR.OR )
  );
  X_OR2 \BU294.GSR.OR_42  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU294.GSR.OR )
  );
  X_OR2 \BU301.GSR.OR_43  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU301.GSR.OR )
  );
  X_OR2 \BU308.GSR.OR_44  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU308.GSR.OR )
  );
  X_OR2 \BU315.GSR.OR_45  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU315.GSR.OR )
  );
  X_OR2 \BU322.GSR.OR_46  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU322.GSR.OR )
  );
  X_OR2 \BU327.GSR.OR_47  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU327.GSR.OR )
  );
  X_OR2 \BU329.GSR.OR_48  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU329.GSR.OR )
  );
  X_OR2 \BU331.GSR.OR_49  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU331.GSR.OR )
  );
  X_OR2 \BU333.GSR.OR_50  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU333.GSR.OR )
  );
  X_OR2 \BU335.GSR.OR_51  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU335.GSR.OR )
  );
  X_OR2 \BU337.GSR.OR_52  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU337.GSR.OR )
  );
  X_OR2 \BU339.GSR.OR_53  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU339.GSR.OR )
  );
  X_OR2 \BU341.GSR.OR_54  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU341.GSR.OR )
  );
  X_OR2 \BU343.GSR.OR_55  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU343.GSR.OR )
  );
  X_OR2 \BU348.GSR.OR_56  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU348.GSR.OR )
  );
  X_OR2 \BU351.GSR.OR_57  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU351.GSR.OR )
  );
  X_OR2 \BU357.GSR.OR_58  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU357.GSR.OR )
  );
  X_OR2 \BU360.GSR.OR_59  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU360.GSR.OR )
  );
  X_OR2 \BU363.GSR.OR_60  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU363.GSR.OR )
  );
  X_OR2 \BU366.GSR.OR_61  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU366.GSR.OR )
  );
  X_OR2 \BU369.GSR.OR_62  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU369.GSR.OR )
  );
  X_OR2 \BU372.GSR.OR_63  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU372.GSR.OR )
  );
  X_OR2 \BU375.GSR.OR_64  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU375.GSR.OR )
  );
  X_OR2 \BU381.GSR.OR_65  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU381.GSR.OR )
  );
  X_ZERO NlwBlock_rx_status_fifo_GND (
    .O(GND)
  );
  // synthesis translate_on
endmodule

