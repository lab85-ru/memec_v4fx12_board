//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:35 $
//
//////////////////////////////////////////////////////////////////////////////
// tx_csum_fifo - Transmit Checksum FIFO Wrapper
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: tx_csum_fifo.v
//
// Description:
//  This module serves as a black box wrapper for the tx_csum_fifo.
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
// Command      : -ofmt verilog -sim tx_csum_fifo.ngd
// Input file   : tx_csum_fifo.ngd
// Output file  : tx_csum_fifo.v
// Design name  : tx_csum_fifo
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

module tx_csum_fifo (
  rd_ack, rd_en, wr_en, full, empty, wr_clk, ainit, wr_ack, rd_clk, dout, din
); // synthesis black_box
  output rd_ack;
  input rd_en;
  input wr_en;
  output full;
  output empty;
  input wr_clk;
  input ainit;
  output wr_ack;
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
  wire N3288;
  wire N3363;
  wire N3364;
  wire N3365;
  wire N3366;
  wire N3367;
  wire N3368;
  wire N3369;
  wire N3370;
  wire N3371;
  wire N3372;
  wire N3374;
  wire N3377;
  wire N3379;
  wire N3382;
  wire N3384;
  wire N3387;
  wire N3389;
  wire N3392;
  wire N3394;
  wire N3397;
  wire N3399;
  wire N3402;
  wire N3404;
  wire N3407;
  wire N3409;
  wire N3412;
  wire N3758;
  wire N3798;
  wire N3838;
  wire N3878;
  wire N3918;
  wire N3958;
  wire N3998;
  wire N4038;
  wire N4078;
  wire N4102;
  wire N4103;
  wire N4104;
  wire N4105;
  wire N4106;
  wire N4107;
  wire N4108;
  wire N4109;
  wire N4110;
  wire N4111;
  wire N4112;
  wire N4113;
  wire N4114;
  wire N4115;
  wire N4116;
  wire N4117;
  wire N4118;
  wire N4119;
  wire N4121;
  wire N4122;
  wire N4123;
  wire N4366;
  wire N4441;
  wire N4442;
  wire N4443;
  wire N4444;
  wire N4445;
  wire N4446;
  wire N4447;
  wire N4448;
  wire N4449;
  wire N4450;
  wire N4452;
  wire N4455;
  wire N4457;
  wire N4460;
  wire N4462;
  wire N4465;
  wire N4467;
  wire N4470;
  wire N4472;
  wire N4475;
  wire N4477;
  wire N4480;
  wire N4482;
  wire N4485;
  wire N4487;
  wire N4490;
  wire N4836;
  wire N4876;
  wire N4916;
  wire N4956;
  wire N4996;
  wire N5036;
  wire N5076;
  wire N5116;
  wire N5156;
  wire N5303;
  wire N5304;
  wire N5305;
  wire N5306;
  wire N5307;
  wire N5308;
  wire N5309;
  wire N5310;
  wire N5311;
  wire N5312;
  wire N5313;
  wire N5314;
  wire N5315;
  wire N5316;
  wire N5317;
  wire N5318;
  wire N5319;
  wire N5320;
  wire N5322;
  wire N5323;
  wire N5324;
  wire \BU158/LO ;
  wire \BU158/O ;
  wire \BU161/LO ;
  wire \BU161/O ;
  wire \BU188/O ;
  wire \BU363/LO ;
  wire \BU363/O ;
  wire \BU366/LO ;
  wire \BU366/O ;
  wire \BU393/O ;
  wire GSR = glbl.GSR;
  wire \BU30.GSR.OR ;
  wire \BU41.GSR.OR ;
  wire \BU47.GSR.OR ;
  wire \BU53.GSR.OR ;
  wire \BU59.GSR.OR ;
  wire \BU65.GSR.OR ;
  wire \BU71.GSR.OR ;
  wire \BU77.GSR.OR ;
  wire \BU83.GSR.OR ;
  wire \BU88.GSR.OR ;
  wire \BU97.GSR.OR ;
  wire \BU104.GSR.OR ;
  wire \BU111.GSR.OR ;
  wire \BU118.GSR.OR ;
  wire \BU125.GSR.OR ;
  wire \BU132.GSR.OR ;
  wire \BU139.GSR.OR ;
  wire \BU146.GSR.OR ;
  wire \BU153.GSR.OR ;
  wire \BU159.GSR.OR ;
  wire \BU162.GSR.OR ;
  wire \BU168.GSR.OR ;
  wire \BU171.GSR.OR ;
  wire \BU174.GSR.OR ;
  wire \BU177.GSR.OR ;
  wire \BU180.GSR.OR ;
  wire \BU183.GSR.OR ;
  wire \BU186.GSR.OR ;
  wire \BU192.GSR.OR ;
  wire \BU215.GSR.OR ;
  wire \BU226.GSR.OR ;
  wire \BU232.GSR.OR ;
  wire \BU238.GSR.OR ;
  wire \BU244.GSR.OR ;
  wire \BU250.GSR.OR ;
  wire \BU256.GSR.OR ;
  wire \BU262.GSR.OR ;
  wire \BU268.GSR.OR ;
  wire \BU273.GSR.OR ;
  wire \BU282.GSR.OR ;
  wire \BU289.GSR.OR ;
  wire \BU296.GSR.OR ;
  wire \BU303.GSR.OR ;
  wire \BU310.GSR.OR ;
  wire \BU317.GSR.OR ;
  wire \BU324.GSR.OR ;
  wire \BU331.GSR.OR ;
  wire \BU338.GSR.OR ;
  wire \BU343.GSR.OR ;
  wire \BU345.GSR.OR ;
  wire \BU347.GSR.OR ;
  wire \BU349.GSR.OR ;
  wire \BU351.GSR.OR ;
  wire \BU353.GSR.OR ;
  wire \BU355.GSR.OR ;
  wire \BU357.GSR.OR ;
  wire \BU359.GSR.OR ;
  wire \BU364.GSR.OR ;
  wire \BU367.GSR.OR ;
  wire \BU373.GSR.OR ;
  wire \BU376.GSR.OR ;
  wire \BU379.GSR.OR ;
  wire \BU382.GSR.OR ;
  wire \BU385.GSR.OR ;
  wire \BU388.GSR.OR ;
  wire \BU391.GSR.OR ;
  wire \BU397.GSR.OR ;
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
  wire NLW_BU165_O_UNCONNECTED;
  wire NLW_BU190_O_UNCONNECTED;
  wire NLW_BU370_O_UNCONNECTED;
  wire NLW_BU395_O_UNCONNECTED;
  wire NLW_BU158_SEL_UNCONNECTED;
  wire NLW_BU363_SEL_UNCONNECTED;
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
  defparam BU29.INIT = 16'h4444;
  X_LUT4 BU29 (
    .ADR0(NlwRenamedSig_OI_empty),
    .ADR1(rd_en),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3288)
  );
  defparam BU30.INIT = 1'b0;
  X_FF BU30 (
    .CE(N1),
    .CLK(rd_clk),
    .I(N3288),
    .O(rd_ack),
    .RST(\BU30.GSR.OR ),
    .SET(GND)
  );
  defparam BU37.INIT = 16'h5555;
  X_LUT4 BU37 (
    .ADR0(N19),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3372)
  );
  X_MUX2 BU38 (
    .IB(N0),
    .IA(N19),
    .O(N3374),
    .SEL(N3372)
  );
  X_XOR2 BU39 (
    .I0(N0),
    .I1(N3372),
    .O(N3363)
  );
  defparam BU41.INIT = 1'b0;
  X_FF BU41 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3363),
    .O(N19),
    .RST(\BU41.GSR.OR ),
    .SET(GND)
  );
  defparam BU43.INIT = 16'haaaa;
  X_LUT4 BU43 (
    .ADR0(N18),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3377)
  );
  X_MUX2 BU44 (
    .IB(N3374),
    .IA(N18),
    .O(N3379),
    .SEL(N3377)
  );
  X_XOR2 BU45 (
    .I0(N3374),
    .I1(N3377),
    .O(N3364)
  );
  defparam BU47.INIT = 1'b0;
  X_FF BU47 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3364),
    .O(N18),
    .RST(\BU47.GSR.OR ),
    .SET(GND)
  );
  defparam BU49.INIT = 16'haaaa;
  X_LUT4 BU49 (
    .ADR0(N17),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3382)
  );
  X_MUX2 BU50 (
    .IB(N3379),
    .IA(N17),
    .O(N3384),
    .SEL(N3382)
  );
  X_XOR2 BU51 (
    .I0(N3379),
    .I1(N3382),
    .O(N3365)
  );
  defparam BU53.INIT = 1'b0;
  X_FF BU53 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3365),
    .O(N17),
    .RST(\BU53.GSR.OR ),
    .SET(GND)
  );
  defparam BU55.INIT = 16'haaaa;
  X_LUT4 BU55 (
    .ADR0(N16),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3387)
  );
  X_MUX2 BU56 (
    .IB(N3384),
    .IA(N16),
    .O(N3389),
    .SEL(N3387)
  );
  X_XOR2 BU57 (
    .I0(N3384),
    .I1(N3387),
    .O(N3366)
  );
  defparam BU59.INIT = 1'b0;
  X_FF BU59 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3366),
    .O(N16),
    .RST(\BU59.GSR.OR ),
    .SET(GND)
  );
  defparam BU61.INIT = 16'haaaa;
  X_LUT4 BU61 (
    .ADR0(N15),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3392)
  );
  X_MUX2 BU62 (
    .IB(N3389),
    .IA(N15),
    .O(N3394),
    .SEL(N3392)
  );
  X_XOR2 BU63 (
    .I0(N3389),
    .I1(N3392),
    .O(N3367)
  );
  defparam BU65.INIT = 1'b0;
  X_FF BU65 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3367),
    .O(N15),
    .RST(\BU65.GSR.OR ),
    .SET(GND)
  );
  defparam BU67.INIT = 16'haaaa;
  X_LUT4 BU67 (
    .ADR0(N14),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3397)
  );
  X_MUX2 BU68 (
    .IB(N3394),
    .IA(N14),
    .O(N3399),
    .SEL(N3397)
  );
  X_XOR2 BU69 (
    .I0(N3394),
    .I1(N3397),
    .O(N3368)
  );
  defparam BU71.INIT = 1'b0;
  X_FF BU71 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3368),
    .O(N14),
    .RST(\BU71.GSR.OR ),
    .SET(GND)
  );
  defparam BU73.INIT = 16'haaaa;
  X_LUT4 BU73 (
    .ADR0(N13),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3402)
  );
  X_MUX2 BU74 (
    .IB(N3399),
    .IA(N13),
    .O(N3404),
    .SEL(N3402)
  );
  X_XOR2 BU75 (
    .I0(N3399),
    .I1(N3402),
    .O(N3369)
  );
  defparam BU77.INIT = 1'b0;
  X_FF BU77 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3369),
    .O(N13),
    .RST(\BU77.GSR.OR ),
    .SET(GND)
  );
  defparam BU79.INIT = 16'haaaa;
  X_LUT4 BU79 (
    .ADR0(N12),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3407)
  );
  X_MUX2 BU80 (
    .IB(N3404),
    .IA(N12),
    .O(N3409),
    .SEL(N3407)
  );
  X_XOR2 BU81 (
    .I0(N3404),
    .I1(N3407),
    .O(N3370)
  );
  defparam BU83.INIT = 1'b0;
  X_FF BU83 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3370),
    .O(N12),
    .RST(\BU83.GSR.OR ),
    .SET(GND)
  );
  defparam BU85.INIT = 16'haaaa;
  X_LUT4 BU85 (
    .ADR0(N11),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3412)
  );
  X_XOR2 BU86 (
    .I0(N3409),
    .I1(N3412),
    .O(N3371)
  );
  defparam BU88.INIT = 1'b0;
  X_FF BU88 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3371),
    .O(N11),
    .RST(\BU88.GSR.OR ),
    .SET(GND)
  );
  defparam BU96.INIT = 16'h6666;
  X_LUT4 BU96 (
    .ADR0(N19),
    .ADR1(N18),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3758)
  );
  defparam BU97.INIT = 1'b0;
  X_FF BU97 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3758),
    .O(N2988),
    .RST(\BU97.GSR.OR ),
    .SET(GND)
  );
  defparam BU103.INIT = 16'h6666;
  X_LUT4 BU103 (
    .ADR0(N18),
    .ADR1(N17),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3798)
  );
  defparam BU104.INIT = 1'b0;
  X_FF BU104 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3798),
    .O(N2987),
    .RST(\BU104.GSR.OR ),
    .SET(GND)
  );
  defparam BU110.INIT = 16'h6666;
  X_LUT4 BU110 (
    .ADR0(N17),
    .ADR1(N16),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3838)
  );
  defparam BU111.INIT = 1'b0;
  X_FF BU111 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3838),
    .O(N2986),
    .RST(\BU111.GSR.OR ),
    .SET(GND)
  );
  defparam BU117.INIT = 16'h6666;
  X_LUT4 BU117 (
    .ADR0(N16),
    .ADR1(N15),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3878)
  );
  defparam BU118.INIT = 1'b0;
  X_FF BU118 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3878),
    .O(N2985),
    .RST(\BU118.GSR.OR ),
    .SET(GND)
  );
  defparam BU124.INIT = 16'h6666;
  X_LUT4 BU124 (
    .ADR0(N15),
    .ADR1(N14),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3918)
  );
  defparam BU125.INIT = 1'b0;
  X_FF BU125 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3918),
    .O(N2984),
    .RST(\BU125.GSR.OR ),
    .SET(GND)
  );
  defparam BU131.INIT = 16'h6666;
  X_LUT4 BU131 (
    .ADR0(N14),
    .ADR1(N13),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3958)
  );
  defparam BU132.INIT = 1'b0;
  X_FF BU132 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3958),
    .O(N2983),
    .RST(\BU132.GSR.OR ),
    .SET(GND)
  );
  defparam BU138.INIT = 16'h6666;
  X_LUT4 BU138 (
    .ADR0(N13),
    .ADR1(N12),
    .ADR2(N0),
    .ADR3(N0),
    .O(N3998)
  );
  defparam BU139.INIT = 1'b0;
  X_FF BU139 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3998),
    .O(N2982),
    .RST(\BU139.GSR.OR ),
    .SET(GND)
  );
  defparam BU145.INIT = 16'h6666;
  X_LUT4 BU145 (
    .ADR0(N12),
    .ADR1(N11),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4038)
  );
  defparam BU146.INIT = 1'b0;
  X_FF BU146 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N4038),
    .O(N2981),
    .RST(\BU146.GSR.OR ),
    .SET(GND)
  );
  defparam BU152.INIT = 16'h6666;
  X_LUT4 BU152 (
    .ADR0(N11),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4078)
  );
  defparam BU153.INIT = 1'b1;
  X_FF BU153 (
    .SET(\BU153.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N4078),
    .O(N2980),
    .RST(GND)
  );
  defparam BU157.INIT = 16'hfffe;
  X_LUT4 BU157 (
    .ADR0(rd_en),
    .ADR1(NlwRenamedSig_OI_empty),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4121)
  );
  defparam BU159.INIT = 1'b1;
  X_FF BU159 (
    .SET(\BU159.GSR.OR ),
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3060),
    .O(N3078),
    .RST(GND)
  );
  defparam BU160.INIT = 16'hffff;
  X_LUT4 BU160 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4123)
  );
  defparam BU162.INIT = 1'b0;
  X_FF BU162 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3059),
    .O(N3077),
    .RST(\BU162.GSR.OR ),
    .SET(GND)
  );
  defparam BU163.INIT = 16'h99a5;
  X_LUT4 BU163 (
    .ADR0(N2988),
    .ADR1(N3060),
    .ADR2(N3078),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4110)
  );
  X_MUX2 BU164 (
    .IB(N1),
    .IA(N0),
    .O(N4119),
    .SEL(N4110)
  );
  defparam BU165.INIT = 1'b0;
  X_FF BU165 (
    .CE(N0),
    .CLK(N0),
    .I(N0),
    .O(NLW_BU165_O_UNCONNECTED),
    .RST(GSR),
    .SET(GND)
  );
  defparam BU166.INIT = 16'h99a5;
  X_LUT4 BU166 (
    .ADR0(N2987),
    .ADR1(N3059),
    .ADR2(N3077),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4109)
  );
  X_MUX2 BU167 (
    .IB(N4119),
    .IA(N0),
    .O(N4118),
    .SEL(N4109)
  );
  defparam BU168.INIT = 1'b0;
  X_FF BU168 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3058),
    .O(N3076),
    .RST(\BU168.GSR.OR ),
    .SET(GND)
  );
  defparam BU169.INIT = 16'h99a5;
  X_LUT4 BU169 (
    .ADR0(N2986),
    .ADR1(N3058),
    .ADR2(N3076),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4108)
  );
  X_MUX2 BU170 (
    .IB(N4118),
    .IA(N0),
    .O(N4117),
    .SEL(N4108)
  );
  defparam BU171.INIT = 1'b0;
  X_FF BU171 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3057),
    .O(N3075),
    .RST(\BU171.GSR.OR ),
    .SET(GND)
  );
  defparam BU172.INIT = 16'h99a5;
  X_LUT4 BU172 (
    .ADR0(N2985),
    .ADR1(N3057),
    .ADR2(N3075),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4107)
  );
  X_MUX2 BU173 (
    .IB(N4117),
    .IA(N0),
    .O(N4116),
    .SEL(N4107)
  );
  defparam BU174.INIT = 1'b0;
  X_FF BU174 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3056),
    .O(N3074),
    .RST(\BU174.GSR.OR ),
    .SET(GND)
  );
  defparam BU175.INIT = 16'h99a5;
  X_LUT4 BU175 (
    .ADR0(N2984),
    .ADR1(N3056),
    .ADR2(N3074),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4106)
  );
  X_MUX2 BU176 (
    .IB(N4116),
    .IA(N0),
    .O(N4115),
    .SEL(N4106)
  );
  defparam BU177.INIT = 1'b0;
  X_FF BU177 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3055),
    .O(N3073),
    .RST(\BU177.GSR.OR ),
    .SET(GND)
  );
  defparam BU178.INIT = 16'h99a5;
  X_LUT4 BU178 (
    .ADR0(N2983),
    .ADR1(N3055),
    .ADR2(N3073),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4105)
  );
  X_MUX2 BU179 (
    .IB(N4115),
    .IA(N0),
    .O(N4114),
    .SEL(N4105)
  );
  defparam BU180.INIT = 1'b0;
  X_FF BU180 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3054),
    .O(N3072),
    .RST(\BU180.GSR.OR ),
    .SET(GND)
  );
  defparam BU181.INIT = 16'h99a5;
  X_LUT4 BU181 (
    .ADR0(N2982),
    .ADR1(N3054),
    .ADR2(N3072),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4104)
  );
  X_MUX2 BU182 (
    .IB(N4114),
    .IA(N0),
    .O(N4113),
    .SEL(N4104)
  );
  defparam BU183.INIT = 1'b0;
  X_FF BU183 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3053),
    .O(N3071),
    .RST(\BU183.GSR.OR ),
    .SET(GND)
  );
  defparam BU184.INIT = 16'h99a5;
  X_LUT4 BU184 (
    .ADR0(N2981),
    .ADR1(N3053),
    .ADR2(N3071),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4103)
  );
  X_MUX2 BU185 (
    .IB(N4113),
    .IA(N0),
    .O(N4112),
    .SEL(N4103)
  );
  defparam BU186.INIT = 1'b1;
  X_FF BU186 (
    .SET(\BU186.GSR.OR ),
    .CE(N2949),
    .CLK(wr_clk),
    .I(N3052),
    .O(N3070),
    .RST(GND)
  );
  defparam BU187.INIT = 16'h99a5;
  X_LUT4 BU187 (
    .ADR0(N2980),
    .ADR1(N3052),
    .ADR2(N3070),
    .ADR3(NlwRenamedSig_OI_empty),
    .O(N4102)
  );
  defparam BU190.INIT = 16'hffff;
  X_LUT4 BU190 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(NLW_BU190_O_UNCONNECTED)
  );
  X_XOR2 BU191 (
    .I0(N4111),
    .I1(N0),
    .O(N4122)
  );
  defparam BU192.INIT = 1'b1;
  X_FF BU192 (
    .SET(\BU192.GSR.OR ),
    .CE(N4121),
    .CLK(rd_clk),
    .I(N4122),
    .O(NlwRenamedSig_OI_empty),
    .RST(GND)
  );
  defparam BU201.INIT = 16'h2222;
  X_LUT4 BU201 (
    .ADR0(wr_en),
    .ADR1(NlwRenamedSig_OI_full),
    .ADR2(N0),
    .ADR3(N0),
    .O(N2949)
  );
  defparam BU207.INIT = 16'h2222;
  X_LUT4 BU207 (
    .ADR0(wr_en),
    .ADR1(NlwRenamedSig_OI_full),
    .ADR2(N0),
    .ADR3(N0),
    .O(N21)
  );
  defparam BU214.INIT = 16'h4444;
  X_LUT4 BU214 (
    .ADR0(NlwRenamedSig_OI_full),
    .ADR1(wr_en),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4366)
  );
  defparam BU215.INIT = 1'b0;
  X_FF BU215 (
    .CE(N1),
    .CLK(wr_clk),
    .I(N4366),
    .O(wr_ack),
    .RST(\BU215.GSR.OR ),
    .SET(GND)
  );
  defparam BU222.INIT = 16'h5555;
  X_LUT4 BU222 (
    .ADR0(N10),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4450)
  );
  X_MUX2 BU223 (
    .IB(N0),
    .IA(N10),
    .O(N4452),
    .SEL(N4450)
  );
  X_XOR2 BU224 (
    .I0(N0),
    .I1(N4450),
    .O(N4441)
  );
  defparam BU226.INIT = 1'b0;
  X_FF BU226 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4441),
    .O(N10),
    .RST(\BU226.GSR.OR ),
    .SET(GND)
  );
  defparam BU228.INIT = 16'haaaa;
  X_LUT4 BU228 (
    .ADR0(N9),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4455)
  );
  X_MUX2 BU229 (
    .IB(N4452),
    .IA(N9),
    .O(N4457),
    .SEL(N4455)
  );
  X_XOR2 BU230 (
    .I0(N4452),
    .I1(N4455),
    .O(N4442)
  );
  defparam BU232.INIT = 1'b0;
  X_FF BU232 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4442),
    .O(N9),
    .RST(\BU232.GSR.OR ),
    .SET(GND)
  );
  defparam BU234.INIT = 16'haaaa;
  X_LUT4 BU234 (
    .ADR0(N8),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4460)
  );
  X_MUX2 BU235 (
    .IB(N4457),
    .IA(N8),
    .O(N4462),
    .SEL(N4460)
  );
  X_XOR2 BU236 (
    .I0(N4457),
    .I1(N4460),
    .O(N4443)
  );
  defparam BU238.INIT = 1'b0;
  X_FF BU238 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4443),
    .O(N8),
    .RST(\BU238.GSR.OR ),
    .SET(GND)
  );
  defparam BU240.INIT = 16'haaaa;
  X_LUT4 BU240 (
    .ADR0(N7),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4465)
  );
  X_MUX2 BU241 (
    .IB(N4462),
    .IA(N7),
    .O(N4467),
    .SEL(N4465)
  );
  X_XOR2 BU242 (
    .I0(N4462),
    .I1(N4465),
    .O(N4444)
  );
  defparam BU244.INIT = 1'b0;
  X_FF BU244 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4444),
    .O(N7),
    .RST(\BU244.GSR.OR ),
    .SET(GND)
  );
  defparam BU246.INIT = 16'haaaa;
  X_LUT4 BU246 (
    .ADR0(N6),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4470)
  );
  X_MUX2 BU247 (
    .IB(N4467),
    .IA(N6),
    .O(N4472),
    .SEL(N4470)
  );
  X_XOR2 BU248 (
    .I0(N4467),
    .I1(N4470),
    .O(N4445)
  );
  defparam BU250.INIT = 1'b0;
  X_FF BU250 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4445),
    .O(N6),
    .RST(\BU250.GSR.OR ),
    .SET(GND)
  );
  defparam BU252.INIT = 16'haaaa;
  X_LUT4 BU252 (
    .ADR0(N5),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4475)
  );
  X_MUX2 BU253 (
    .IB(N4472),
    .IA(N5),
    .O(N4477),
    .SEL(N4475)
  );
  X_XOR2 BU254 (
    .I0(N4472),
    .I1(N4475),
    .O(N4446)
  );
  defparam BU256.INIT = 1'b0;
  X_FF BU256 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4446),
    .O(N5),
    .RST(\BU256.GSR.OR ),
    .SET(GND)
  );
  defparam BU258.INIT = 16'haaaa;
  X_LUT4 BU258 (
    .ADR0(N4),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4480)
  );
  X_MUX2 BU259 (
    .IB(N4477),
    .IA(N4),
    .O(N4482),
    .SEL(N4480)
  );
  X_XOR2 BU260 (
    .I0(N4477),
    .I1(N4480),
    .O(N4447)
  );
  defparam BU262.INIT = 1'b0;
  X_FF BU262 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4447),
    .O(N4),
    .RST(\BU262.GSR.OR ),
    .SET(GND)
  );
  defparam BU264.INIT = 16'haaaa;
  X_LUT4 BU264 (
    .ADR0(N3),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4485)
  );
  X_MUX2 BU265 (
    .IB(N4482),
    .IA(N3),
    .O(N4487),
    .SEL(N4485)
  );
  X_XOR2 BU266 (
    .I0(N4482),
    .I1(N4485),
    .O(N4448)
  );
  defparam BU268.INIT = 1'b0;
  X_FF BU268 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4448),
    .O(N3),
    .RST(\BU268.GSR.OR ),
    .SET(GND)
  );
  defparam BU270.INIT = 16'haaaa;
  X_LUT4 BU270 (
    .ADR0(N2),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4490)
  );
  X_XOR2 BU271 (
    .I0(N4487),
    .I1(N4490),
    .O(N4449)
  );
  defparam BU273.INIT = 1'b0;
  X_FF BU273 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4449),
    .O(N2),
    .RST(\BU273.GSR.OR ),
    .SET(GND)
  );
  defparam BU281.INIT = 16'h6666;
  X_LUT4 BU281 (
    .ADR0(N10),
    .ADR1(N9),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4836)
  );
  defparam BU282.INIT = 1'b0;
  X_FF BU282 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4836),
    .O(N3060),
    .RST(\BU282.GSR.OR ),
    .SET(GND)
  );
  defparam BU288.INIT = 16'h6666;
  X_LUT4 BU288 (
    .ADR0(N9),
    .ADR1(N8),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4876)
  );
  defparam BU289.INIT = 1'b0;
  X_FF BU289 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4876),
    .O(N3059),
    .RST(\BU289.GSR.OR ),
    .SET(GND)
  );
  defparam BU295.INIT = 16'h6666;
  X_LUT4 BU295 (
    .ADR0(N8),
    .ADR1(N7),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4916)
  );
  defparam BU296.INIT = 1'b0;
  X_FF BU296 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4916),
    .O(N3058),
    .RST(\BU296.GSR.OR ),
    .SET(GND)
  );
  defparam BU302.INIT = 16'h6666;
  X_LUT4 BU302 (
    .ADR0(N7),
    .ADR1(N6),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4956)
  );
  defparam BU303.INIT = 1'b0;
  X_FF BU303 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4956),
    .O(N3057),
    .RST(\BU303.GSR.OR ),
    .SET(GND)
  );
  defparam BU309.INIT = 16'h6666;
  X_LUT4 BU309 (
    .ADR0(N6),
    .ADR1(N5),
    .ADR2(N0),
    .ADR3(N0),
    .O(N4996)
  );
  defparam BU310.INIT = 1'b0;
  X_FF BU310 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N4996),
    .O(N3056),
    .RST(\BU310.GSR.OR ),
    .SET(GND)
  );
  defparam BU316.INIT = 16'h6666;
  X_LUT4 BU316 (
    .ADR0(N5),
    .ADR1(N4),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5036)
  );
  defparam BU317.INIT = 1'b0;
  X_FF BU317 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N5036),
    .O(N3055),
    .RST(\BU317.GSR.OR ),
    .SET(GND)
  );
  defparam BU323.INIT = 16'h6666;
  X_LUT4 BU323 (
    .ADR0(N4),
    .ADR1(N3),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5076)
  );
  defparam BU324.INIT = 1'b0;
  X_FF BU324 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N5076),
    .O(N3054),
    .RST(\BU324.GSR.OR ),
    .SET(GND)
  );
  defparam BU330.INIT = 16'h6666;
  X_LUT4 BU330 (
    .ADR0(N3),
    .ADR1(N2),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5116)
  );
  defparam BU331.INIT = 1'b0;
  X_FF BU331 (
    .CE(N2949),
    .CLK(wr_clk),
    .I(N5116),
    .O(N3053),
    .RST(\BU331.GSR.OR ),
    .SET(GND)
  );
  defparam BU337.INIT = 16'h6666;
  X_LUT4 BU337 (
    .ADR0(N2),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5156)
  );
  defparam BU338.INIT = 1'b1;
  X_FF BU338 (
    .SET(\BU338.GSR.OR ),
    .CE(N2949),
    .CLK(wr_clk),
    .I(N5156),
    .O(N3052),
    .RST(GND)
  );
  defparam BU343.INIT = 1'b1;
  X_FF BU343 (
    .SET(\BU343.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2988),
    .O(N3006),
    .RST(GND)
  );
  defparam BU345.INIT = 1'b0;
  X_FF BU345 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2987),
    .O(N3005),
    .RST(\BU345.GSR.OR ),
    .SET(GND)
  );
  defparam BU347.INIT = 1'b0;
  X_FF BU347 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2986),
    .O(N3004),
    .RST(\BU347.GSR.OR ),
    .SET(GND)
  );
  defparam BU349.INIT = 1'b0;
  X_FF BU349 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2985),
    .O(N3003),
    .RST(\BU349.GSR.OR ),
    .SET(GND)
  );
  defparam BU351.INIT = 1'b0;
  X_FF BU351 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2984),
    .O(N3002),
    .RST(\BU351.GSR.OR ),
    .SET(GND)
  );
  defparam BU353.INIT = 1'b0;
  X_FF BU353 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2983),
    .O(N3001),
    .RST(\BU353.GSR.OR ),
    .SET(GND)
  );
  defparam BU355.INIT = 1'b0;
  X_FF BU355 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2982),
    .O(N3000),
    .RST(\BU355.GSR.OR ),
    .SET(GND)
  );
  defparam BU357.INIT = 1'b0;
  X_FF BU357 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2981),
    .O(N2999),
    .RST(\BU357.GSR.OR ),
    .SET(GND)
  );
  defparam BU359.INIT = 1'b1;
  X_FF BU359 (
    .SET(\BU359.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2980),
    .O(N2998),
    .RST(GND)
  );
  defparam BU362.INIT = 16'hfffe;
  X_LUT4 BU362 (
    .ADR0(wr_en),
    .ADR1(NlwRenamedSig_OI_full),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5322)
  );
  defparam BU364.INIT = 1'b1;
  X_FF BU364 (
    .SET(\BU364.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3006),
    .O(N3015),
    .RST(GND)
  );
  defparam BU365.INIT = 16'hffff;
  X_LUT4 BU365 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(N5324)
  );
  defparam BU367.INIT = 1'b1;
  X_FF BU367 (
    .SET(\BU367.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3005),
    .O(N3014),
    .RST(GND)
  );
  defparam BU368.INIT = 16'h99a5;
  X_LUT4 BU368 (
    .ADR0(N3060),
    .ADR1(N3006),
    .ADR2(N3015),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5311)
  );
  X_MUX2 BU369 (
    .IB(N1),
    .IA(N0),
    .O(N5320),
    .SEL(N5311)
  );
  defparam BU370.INIT = 1'b0;
  X_FF BU370 (
    .CE(N0),
    .CLK(N0),
    .I(N0),
    .O(NLW_BU370_O_UNCONNECTED),
    .RST(GSR),
    .SET(GND)
  );
  defparam BU371.INIT = 16'h99a5;
  X_LUT4 BU371 (
    .ADR0(N3059),
    .ADR1(N3005),
    .ADR2(N3014),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5310)
  );
  X_MUX2 BU372 (
    .IB(N5320),
    .IA(N0),
    .O(N5319),
    .SEL(N5310)
  );
  defparam BU373.INIT = 1'b0;
  X_FF BU373 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3004),
    .O(N3013),
    .RST(\BU373.GSR.OR ),
    .SET(GND)
  );
  defparam BU374.INIT = 16'h99a5;
  X_LUT4 BU374 (
    .ADR0(N3058),
    .ADR1(N3004),
    .ADR2(N3013),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5309)
  );
  X_MUX2 BU375 (
    .IB(N5319),
    .IA(N0),
    .O(N5318),
    .SEL(N5309)
  );
  defparam BU376.INIT = 1'b0;
  X_FF BU376 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3003),
    .O(N3012),
    .RST(\BU376.GSR.OR ),
    .SET(GND)
  );
  defparam BU377.INIT = 16'h99a5;
  X_LUT4 BU377 (
    .ADR0(N3057),
    .ADR1(N3003),
    .ADR2(N3012),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5308)
  );
  X_MUX2 BU378 (
    .IB(N5318),
    .IA(N0),
    .O(N5317),
    .SEL(N5308)
  );
  defparam BU379.INIT = 1'b0;
  X_FF BU379 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3002),
    .O(N3011),
    .RST(\BU379.GSR.OR ),
    .SET(GND)
  );
  defparam BU380.INIT = 16'h99a5;
  X_LUT4 BU380 (
    .ADR0(N3056),
    .ADR1(N3002),
    .ADR2(N3011),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5307)
  );
  X_MUX2 BU381 (
    .IB(N5317),
    .IA(N0),
    .O(N5316),
    .SEL(N5307)
  );
  defparam BU382.INIT = 1'b0;
  X_FF BU382 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3001),
    .O(N3010),
    .RST(\BU382.GSR.OR ),
    .SET(GND)
  );
  defparam BU383.INIT = 16'h99a5;
  X_LUT4 BU383 (
    .ADR0(N3055),
    .ADR1(N3001),
    .ADR2(N3010),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5306)
  );
  X_MUX2 BU384 (
    .IB(N5316),
    .IA(N0),
    .O(N5315),
    .SEL(N5306)
  );
  defparam BU385.INIT = 1'b0;
  X_FF BU385 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N3000),
    .O(N3009),
    .RST(\BU385.GSR.OR ),
    .SET(GND)
  );
  defparam BU386.INIT = 16'h99a5;
  X_LUT4 BU386 (
    .ADR0(N3054),
    .ADR1(N3000),
    .ADR2(N3009),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5305)
  );
  X_MUX2 BU387 (
    .IB(N5315),
    .IA(N0),
    .O(N5314),
    .SEL(N5305)
  );
  defparam BU388.INIT = 1'b0;
  X_FF BU388 (
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2999),
    .O(N3008),
    .RST(\BU388.GSR.OR ),
    .SET(GND)
  );
  defparam BU389.INIT = 16'h99a5;
  X_LUT4 BU389 (
    .ADR0(N3053),
    .ADR1(N2999),
    .ADR2(N3008),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5304)
  );
  X_MUX2 BU390 (
    .IB(N5314),
    .IA(N0),
    .O(N5313),
    .SEL(N5304)
  );
  defparam BU391.INIT = 1'b1;
  X_FF BU391 (
    .SET(\BU391.GSR.OR ),
    .CE(N2947),
    .CLK(rd_clk),
    .I(N2998),
    .O(N3007),
    .RST(GND)
  );
  defparam BU392.INIT = 16'h99a5;
  X_LUT4 BU392 (
    .ADR0(N3052),
    .ADR1(N2998),
    .ADR2(N3007),
    .ADR3(NlwRenamedSig_OI_full),
    .O(N5303)
  );
  defparam BU395.INIT = 16'hffff;
  X_LUT4 BU395 (
    .ADR0(N0),
    .ADR1(N0),
    .ADR2(N0),
    .ADR3(N0),
    .O(NLW_BU395_O_UNCONNECTED)
  );
  X_XOR2 BU396 (
    .I0(N5312),
    .I1(N0),
    .O(N5323)
  );
  defparam BU397.INIT = 1'b1;
  X_FF BU397 (
    .SET(\BU397.GSR.OR ),
    .CE(N5322),
    .CLK(wr_clk),
    .I(N5323),
    .O(NlwRenamedSig_OI_full),
    .RST(GND)
  );
  X_BUF \BU158/MUXCY_L_BUF  (
    .I(\BU158/O ),
    .O(\BU158/LO )
  );
  X_MUX2 BU158 (
    .IA(N0),
    .IB(N1),
    .SEL(NLW_BU158_SEL_UNCONNECTED),
    .O(\BU158/O )
  );
  X_BUF \BU161/MUXCY_L_BUF  (
    .I(\BU161/O ),
    .O(\BU161/LO )
  );
  X_MUX2 BU161 (
    .IA(N0),
    .IB(N1),
    .SEL(N4123),
    .O(\BU161/O )
  );
  X_BUF \BU188/MUXCY_D_BUF  (
    .I(\BU188/O ),
    .O(N4111)
  );
  X_MUX2 BU188 (
    .IA(N0),
    .IB(N4112),
    .SEL(N4102),
    .O(\BU188/O )
  );
  X_BUF \BU363/MUXCY_L_BUF  (
    .I(\BU363/O ),
    .O(\BU363/LO )
  );
  X_MUX2 BU363 (
    .IA(N0),
    .IB(N1),
    .SEL(NLW_BU363_SEL_UNCONNECTED),
    .O(\BU363/O )
  );
  X_BUF \BU366/MUXCY_L_BUF  (
    .I(\BU366/O ),
    .O(\BU366/LO )
  );
  X_MUX2 BU366 (
    .IA(N0),
    .IB(N1),
    .SEL(N5324),
    .O(\BU366/O )
  );
  X_BUF \BU393/MUXCY_D_BUF  (
    .I(\BU393/O ),
    .O(N5312)
  );
  X_MUX2 BU393 (
    .IA(N0),
    .IB(N5313),
    .SEL(N5303),
    .O(\BU393/O )
  );
  X_OR2 \BU30.GSR.OR_1  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU30.GSR.OR )
  );
  X_OR2 \BU41.GSR.OR_2  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU41.GSR.OR )
  );
  X_OR2 \BU47.GSR.OR_3  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU47.GSR.OR )
  );
  X_OR2 \BU53.GSR.OR_4  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU53.GSR.OR )
  );
  X_OR2 \BU59.GSR.OR_5  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU59.GSR.OR )
  );
  X_OR2 \BU65.GSR.OR_6  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU65.GSR.OR )
  );
  X_OR2 \BU71.GSR.OR_7  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU71.GSR.OR )
  );
  X_OR2 \BU77.GSR.OR_8  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU77.GSR.OR )
  );
  X_OR2 \BU83.GSR.OR_9  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU83.GSR.OR )
  );
  X_OR2 \BU88.GSR.OR_10  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU88.GSR.OR )
  );
  X_OR2 \BU97.GSR.OR_11  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU97.GSR.OR )
  );
  X_OR2 \BU104.GSR.OR_12  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU104.GSR.OR )
  );
  X_OR2 \BU111.GSR.OR_13  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU111.GSR.OR )
  );
  X_OR2 \BU118.GSR.OR_14  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU118.GSR.OR )
  );
  X_OR2 \BU125.GSR.OR_15  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU125.GSR.OR )
  );
  X_OR2 \BU132.GSR.OR_16  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU132.GSR.OR )
  );
  X_OR2 \BU139.GSR.OR_17  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU139.GSR.OR )
  );
  X_OR2 \BU146.GSR.OR_18  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU146.GSR.OR )
  );
  X_OR2 \BU153.GSR.OR_19  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU153.GSR.OR )
  );
  X_OR2 \BU159.GSR.OR_20  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU159.GSR.OR )
  );
  X_OR2 \BU162.GSR.OR_21  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU162.GSR.OR )
  );
  X_OR2 \BU168.GSR.OR_22  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU168.GSR.OR )
  );
  X_OR2 \BU171.GSR.OR_23  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU171.GSR.OR )
  );
  X_OR2 \BU174.GSR.OR_24  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU174.GSR.OR )
  );
  X_OR2 \BU177.GSR.OR_25  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU177.GSR.OR )
  );
  X_OR2 \BU180.GSR.OR_26  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU180.GSR.OR )
  );
  X_OR2 \BU183.GSR.OR_27  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU183.GSR.OR )
  );
  X_OR2 \BU186.GSR.OR_28  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU186.GSR.OR )
  );
  X_OR2 \BU192.GSR.OR_29  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU192.GSR.OR )
  );
  X_OR2 \BU215.GSR.OR_30  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU215.GSR.OR )
  );
  X_OR2 \BU226.GSR.OR_31  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU226.GSR.OR )
  );
  X_OR2 \BU232.GSR.OR_32  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU232.GSR.OR )
  );
  X_OR2 \BU238.GSR.OR_33  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU238.GSR.OR )
  );
  X_OR2 \BU244.GSR.OR_34  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU244.GSR.OR )
  );
  X_OR2 \BU250.GSR.OR_35  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU250.GSR.OR )
  );
  X_OR2 \BU256.GSR.OR_36  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU256.GSR.OR )
  );
  X_OR2 \BU262.GSR.OR_37  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU262.GSR.OR )
  );
  X_OR2 \BU268.GSR.OR_38  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU268.GSR.OR )
  );
  X_OR2 \BU273.GSR.OR_39  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU273.GSR.OR )
  );
  X_OR2 \BU282.GSR.OR_40  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU282.GSR.OR )
  );
  X_OR2 \BU289.GSR.OR_41  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU289.GSR.OR )
  );
  X_OR2 \BU296.GSR.OR_42  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU296.GSR.OR )
  );
  X_OR2 \BU303.GSR.OR_43  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU303.GSR.OR )
  );
  X_OR2 \BU310.GSR.OR_44  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU310.GSR.OR )
  );
  X_OR2 \BU317.GSR.OR_45  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU317.GSR.OR )
  );
  X_OR2 \BU324.GSR.OR_46  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU324.GSR.OR )
  );
  X_OR2 \BU331.GSR.OR_47  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU331.GSR.OR )
  );
  X_OR2 \BU338.GSR.OR_48  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU338.GSR.OR )
  );
  X_OR2 \BU343.GSR.OR_49  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU343.GSR.OR )
  );
  X_OR2 \BU345.GSR.OR_50  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU345.GSR.OR )
  );
  X_OR2 \BU347.GSR.OR_51  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU347.GSR.OR )
  );
  X_OR2 \BU349.GSR.OR_52  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU349.GSR.OR )
  );
  X_OR2 \BU351.GSR.OR_53  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU351.GSR.OR )
  );
  X_OR2 \BU353.GSR.OR_54  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU353.GSR.OR )
  );
  X_OR2 \BU355.GSR.OR_55  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU355.GSR.OR )
  );
  X_OR2 \BU357.GSR.OR_56  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU357.GSR.OR )
  );
  X_OR2 \BU359.GSR.OR_57  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU359.GSR.OR )
  );
  X_OR2 \BU364.GSR.OR_58  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU364.GSR.OR )
  );
  X_OR2 \BU367.GSR.OR_59  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU367.GSR.OR )
  );
  X_OR2 \BU373.GSR.OR_60  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU373.GSR.OR )
  );
  X_OR2 \BU376.GSR.OR_61  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU376.GSR.OR )
  );
  X_OR2 \BU379.GSR.OR_62  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU379.GSR.OR )
  );
  X_OR2 \BU382.GSR.OR_63  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU382.GSR.OR )
  );
  X_OR2 \BU385.GSR.OR_64  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU385.GSR.OR )
  );
  X_OR2 \BU388.GSR.OR_65  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU388.GSR.OR )
  );
  X_OR2 \BU391.GSR.OR_66  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU391.GSR.OR )
  );
  X_OR2 \BU397.GSR.OR_67  (
    .I0(ainit),
    .I1(GSR),
    .O(\BU397.GSR.OR )
  );
  X_ZERO NlwBlock_tx_csum_fifo_GND (
    .O(GND)
  );
  // synthesis translate_on
endmodule

