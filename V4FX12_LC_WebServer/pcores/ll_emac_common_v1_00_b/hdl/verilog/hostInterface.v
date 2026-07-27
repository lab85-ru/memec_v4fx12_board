//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:32 $
//
//////////////////////////////////////////////////////////////////////////////
// hostInterface - GEMAC Host Interface to DCR Bridge Module
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: hostInterface.v
//
// Description:
//  This module serves as a black box wrapper for the hostInterface module.
//  Note: Synthesis attributes were added after netgen created this file.
//        "// synthesis black_box", "// synthesis translate_off", and
//        "// synthesis translate_on" attributes were added so this module
//        can be used for both synthesis and simulation.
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
// Command      : -ofmt verilog -log ngd2ver.log hostInterface.ngd hostInterface.v
// Input file   : hostInterface.ngd
// Output file  : hostInterface.v
// Design name  : hostInterface
// # of Modules : 1
// Xilinx       : /build/sjxfndry/G.28/rtf
// Device       : 2vp7ff672-6

// This verilog netlist is a simulation model and uses simulation
// primitives which may not represent the true implementation of the
// device, however the netlist is functionally correct and should not
// be modified. This file cannot be synthesized and should only be used
// with supported simulation tools.

`timescale 1 ns/1 ps

module hostInterface (
  HOST_MIIM_SEL, HOST_emac1Sel, dcrClk, HOST_RESET, HOST_REQe0, HOST_REQe1, dcrAck, HOST_AddrFilRdE0, HOST_AddrFilRdE1, host_AFcamRdE0, host_AFcamRdE1
, HOST_MIIM_SELe0, HOST_MIIM_SELe1, dcrWrite, HOST_REQ, HOST_MIIM_RDYe0, HOST_MIIM_RDYe1, DCRemacEnable, bus_reset, dcrRead, dcr_hostDoneIR,
HOST_MIIM_RDY, HOST_AddrFilWrE0, HOST_AddrFilWrE1, HOST_CLK, HOST_WR_DATAe0, HOST_WR_DATAe1, RdDe0, RdDe1, dcrWrDBus, HOST_ADDR, dcrABus, TIE_dcrAddr
, HOST_OPCODEe0, HOST_OPCODEe1, HOST_RD_DATA, HOST_WR_DATA, HOST_ADDRe0, HOST_ADDRe1, dcrRdDBus, HOST_OPCODE, AddrFilRdDe0, AddrFilRdDe1
);
// synthesis syn_black_box
  input HOST_MIIM_SEL;
  input HOST_emac1Sel;
  input dcrClk;
  input HOST_RESET;
  output HOST_REQe0;
  output HOST_REQe1;
  output dcrAck;
  output HOST_AddrFilRdE0;
  output HOST_AddrFilRdE1;
  output host_AFcamRdE0;
  output host_AFcamRdE1;
  output HOST_MIIM_SELe0;
  output HOST_MIIM_SELe1;
  input dcrWrite;
  input HOST_REQ;
  input HOST_MIIM_RDYe0;
  input HOST_MIIM_RDYe1;
  input DCRemacEnable;
  input bus_reset;
  input dcrRead;
  output dcr_hostDoneIR;
  output HOST_MIIM_RDY;
  output HOST_AddrFilWrE0;
  output HOST_AddrFilWrE1;
  input HOST_CLK;
  output [31 : 0] HOST_WR_DATAe0;
  output [31 : 0] HOST_WR_DATAe1;
  input [31 : 0] RdDe0;
  input [31 : 0] RdDe1;
  input [0 : 31] dcrWrDBus;
  input [9 : 0] HOST_ADDR;
  input [0 : 9] dcrABus;
  input [0 : 7] TIE_dcrAddr;
  output [1 : 0] HOST_OPCODEe0;
  output [1 : 0] HOST_OPCODEe1;
  output [31 : 0] HOST_RD_DATA;
  input [31 : 0] HOST_WR_DATA;
  output [9 : 0] HOST_ADDRe0;
  output [9 : 0] HOST_ADDRe1;
  output [0 : 31] dcrRdDBus;
  input [1 : 0] HOST_OPCODE;
  input [47 : 0] AddrFilRdDe0;
  input [47 : 0] AddrFilRdDe1;
/* synthesis translate_off */
  wire NlwRenamedSig_OI_HOST_MIIM_RDY;
  wire HOST_RESET_0;
  wire HOST_RESET_1;
  wire \DCRbridge1.dcrABusReg[5] ;
  wire \DCRbridge1.un3_dcrEn_3 ;
  wire G_4_sx;
  wire N_1775;
  wire \DCRbridge1.dcrABusReg[6] ;
  wire \DCRbridge1.dcrABusReg[7] ;
  wire \DCRbridge1.un3_dcrEn_NE_3 ;
  wire N_1776;
  wire G_6_sx;
  wire \DCRbridge1.dcrEn ;
  wire G_4_30_n;
  wire \DCRbridge1.dcrABusReg[9] ;
  wire \DCRbridge1.dcrABusReg[8] ;
  wire G_1_1_fast;
  wire G_2_0_sx;
  wire \DCRbridge1.un1_dcr_AFcamRdSel_2 ;
  wire G_4_6_0_and2_102_n;
  wire nextRdy_1204_n;
  wire nextRdy_1203_n;
  wire G_4_6_0_and2_sx_sx;
  wire G_4_6_0_and2_sx;
  wire \DCRbridge1.dcrWriteReg2 ;
  wire \DCRbridge1.dcrWrEn_wait ;
  wire nextRdy_1196_n;
  wire nextRdy_1205_n;
  wire \DCRbridge1.LSWinWrEn ;
  wire \DCRbridge1.hostRegRdEn ;
  wire G_5_0_i_100_n;
  wire N_10_i_fast;
  wire G_4_0_0_and2_87_n;
  wire G_4_0_0_and2_86_n;
  wire \DCRbridge1.cntlReg[15] ;
  wire \DCRbridge1.cntlReg[4] ;
  wire G_4_0_0_and2_fast;
  wire G_2_0_0_and2_65_n;
  wire G_2_0_0_and2_64_n;
  wire \DCRbridge1.cntlReg[3] ;
  wire G_2_0_0_and2_fast;
  wire \DCRbridge1.dcrWrEn_1 ;
  wire G_4_6_0_and2_fast;
  wire \DCRbridge1.nextRdy ;
  wire G_2_3_n;
  wire G_1_2_26_n;
  wire \DCRbridge1.dcrWrEn_ack_1 ;
  wire G_2_0_rep1_sx;
  wire \DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 ;
  wire G_2_0_fast_sx;
  wire \DCRbridge1.un1_dcr_AFcamRdSel_2_fast ;
  wire N_10_i_fast_fast;
  wire \DCRbridge1.RdDlsw ;
  wire G_4_2_i_and2_58_n;
  wire \DCRbridge1.N_292_rep1 ;
  wire \DCRbridge1.N_292_fast ;
  wire G_1_0_fast;
  wire N_10_i_iso;
  wire \DCRbridge1.MSWinWrEn ;
  wire \DCRbridge1.dcrWrEn_waitAct ;
  wire \DCRbridge1.dcrABusReg[1] ;
  wire \DCRbridge1.dcrABusReg[0] ;
  wire G_1_3_27_n;
  wire \DCRbridge1.dcrWriteReg ;
  wire G_1_2_23_n;
  wire G_4_3_i_and2_72_n;
  wire G_4_3_i_and2_71_n;
  wire \DCRbridge1.rdD_hostIFreg27 ;
  wire \DCRbridge1.N_292 ;
  wire \DCRbridge1.un1_LSWinWrEn_1 ;
  wire G_24_99_n;
  wire \DCRbridge1.cntlReg[8] ;
  wire \DCRbridge1.cntlGen1.N_313 ;
  wire G_4_5_0_and2_94_n;
  wire G_4_5_0_and2_93_n;
  wire \DCRbridge1.IRenableRE_1 ;
  wire \DCRbridge1.IRstatusRE ;
  wire G_4_7_and2_79_n;
  wire G_4_7_and2_78_n;
  wire \DCRbridge1.cntlReg[9] ;
  wire \DCRbridge1.cntlReg[6] ;
  wire \DCRbridge1.MIIMwrDataRE_1 ;
  wire \DCRbridge1.MIIMwrDataRE ;
  wire G_5_0_i_and2_49_n;
  wire G_5_0_i_and2_48_n;
  wire \DCRbridge1.cntlReg[2] ;
  wire \DCRbridge1.cntlReg[5] ;
  wire \DCRbridge1.cntlGen1.cntlRegWrEnReg ;
  wire \DCRbridge1.cntlReg[7] ;
  wire G_4_2_i_and2_55_n;
  wire G_4_2_i_and2_56_n;
  wire \DCRbridge1.cntlGen1.N_307 ;
  wire \DCRbridge1.nextRdy_fast ;
  wire \DCRbridge1.dcrRdEn_ack ;
  wire G_1268_n;
  wire currentState_ns_0_and2_0_1255_n;
  wire \DCRbridge1.dcrWrEn_ack ;
  wire G_1267_n;
  wire G_1266_n;
  wire N_1629_4;
  wire N_1628_3;
  wire G_1270_n;
  wire N_1628_4;
  wire G_1269_n;
  wire N_1632_9;
  wire \DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ;
  wire G_1273_n;
  wire \DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_28 ;
  wire \DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[4] ;
  wire \DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[2] ;
  wire G_1272_n;
  wire N_1630_7;
  wire N_1630_6;
  wire \DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[0] ;
  wire N_1629_1;
  wire G_1271_n;
  wire N_1633_1;
  wire G_1274_n;
  wire N_1635_1;
  wire \DCRbridge1.cntlGen1.configRdReg ;
  wire G_1276_n;
  wire N_1634_1;
  wire \DCRbridge1.cntlGen1.configWrReg ;
  wire G_1275_n;
  wire \DCRbridge1.cntlGen1.StatsRdReg ;
  wire G_1277_n;
  wire \DCRbridge1.cntlGen1.MIIMrwCntl1.currentState_h.currentState[1] ;
  wire emac1SelReg;
  wire G_1280_n;
  wire \DCRbridge1.MIIMwrDone ;
  wire dRegLSWwe_miim;
  wire \DCRbridge1.cntlGen1.MIIMwrR ;
  wire \DCRbridge1.cntlGen1.MIIMrwCntl1.N_34 ;
  wire G_1279_n;
  wire \DCRbridge1.cntlGen1.MIIMrwCntl1.currentState_h.currentState[3] ;
  wire G_1278_n;
  wire \DCRbridge1.cntlGen1.AddrFilRdReg ;
  wire G_1282_n;
  wire \DCRbridge1.cntlGen1.AddrFilWrReg ;
  wire G_1281_n;
  wire N_1642_4;
  wire \DCRbridge1.cntlGen1.Req_Stats ;
  wire G_1283_n;
  wire \DCRbridge1.cntlRegRdEn ;
  wire \DCRbridge1.dataRegLSWrdEn ;
  wire G_1299_n;
  wire G_1298_n;
  wire G_1297_n;
  wire G_1296_n;
  wire G_1295_n;
  wire G_1294_n;
  wire G_1293_n;
  wire G_1292_n;
  wire G_1291_n;
  wire G_1290_n;
  wire G_1289_n;
  wire G_1288_n;
  wire G_1287_n;
  wire G_1286_n;
  wire G_1285_n;
  wire G_1284_n;
  wire MIIMrdEn;
  wire StatsRdEn;
  wire configRdEn;
  wire \emacRegRdSel1.currentState[0] ;
  wire G_1302_n;
  wire N_1660_6;
  wire N_1270;
  wire N_1057;
  wire G_1301_n;
  wire \emacRegRdSel1.currentState[6] ;
  wire G_1300_n;
  wire N_1237;
  wire AFcfgRdEn;
  wire N_1234;
  wire dcr_AddrFilRd;
  wire N_1343;
  wire N_1129;
  wire \emacRegRdSel1.N_104 ;
  wire \emacRegRdSel1.currentState[8] ;
  wire HOST_RD_DATA15;
  wire N_1425;
  wire N_1457;
  wire configRdEn_0_0_and2_0_1161_n;
  wire N_1241;
  wire \DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ;
  wire N_1068;
  wire N_1242;
  wire \DCRbridge1.cntlGen1.N_27 ;
  wire N_1443;
  wire N_1081;
  wire dcr_emac1Sel;
  wire N_1442;
  wire N_1444;
  wire N_1445;
  wire N_1446;
  wire N_1447;
  wire N_1450;
  wire N_1451;
  wire N_1452;
  wire N_1453;
  wire N_1454;
  wire N_1449;
  wire \DCRbridge1.cntlGen1.N_17 ;
  wire \DCRbridge1.cntlGen1.N_33 ;
  wire N_1070;
  wire N_1069;
  wire N_1238;
  wire HOST_AddrFilWrE0_0_0_and2_0_1239_n;
  wire \DCRbridge1.cntlGen1.N_250 ;
  wire \DCRbridge1.cntlGen1.N_285 ;
  wire AFcfgCAMrdEn;
  wire dcr_AFcamRd;
  wire N_1448;
  wire N_1456;
  wire N_1455;
  wire \DCRbridge1.cntlGen1.N_31 ;
  wire \DCRbridge1.cntlGen1.N_29 ;
  wire \DCRbridge1.cntlGen1.N_25 ;
  wire \DCRbridge1.cntlGen1.N_23 ;
  wire \DCRbridge1.cntlGen1.N_21 ;
  wire \DCRbridge1.cntlGen1.N_19 ;
  wire G_955_1212_n;
  wire N_1628_2;
  wire N_1630_4;
  wire N_1632_3;
  wire N_1632_6;
  wire \DCRbridge1.cntlGen1.N_226 ;
  wire \DCRbridge1.cntlGen1.N_220 ;
  wire \G_1268/O ;
  wire \G_1267/O ;
  wire \G_1266/O ;
  wire \G_1270/O ;
  wire \G_1269/O ;
  wire \G_1273/O ;
  wire \G_1272/O ;
  wire \G_1271/O ;
  wire \G_1274/O ;
  wire \G_1276/O ;
  wire \G_1275/O ;
  wire \G_1277/O ;
  wire \G_1280/O ;
  wire \G_1279/O ;
  wire \G_1278/O ;
  wire \G_1282/O ;
  wire \G_1281/O ;
  wire \G_1283/O ;
  wire \G_1299/O ;
  wire \G_1298/O ;
  wire \G_1297/O ;
  wire \G_1296/O ;
  wire \G_1295/O ;
  wire \G_1294/O ;
  wire \G_1293/O ;
  wire \G_1292/O ;
  wire \G_1291/O ;
  wire \G_1290/O ;
  wire \G_1289/O ;
  wire \G_1288/O ;
  wire \G_1287/O ;
  wire \G_1286/O ;
  wire \G_1285/O ;
  wire \G_1284/O ;
  wire \G_1302/O ;
  wire \G_1301/O ;
  wire \G_1300/O ;
  wire \DCRbridge1/dcrRdD[16]/O ;
  wire \DCRbridge1/dcrRdD[17]/O ;
  wire \DCRbridge1/dcrRdD[18]/O ;
  wire \DCRbridge1/dcrRdD[19]/O ;
  wire \DCRbridge1/dcrRdD[20]/O ;
  wire \DCRbridge1/dcrRdD[24]/O ;
  wire \DCRbridge1/un59_IRmuxIn2_u/O ;
  wire \DCRbridge1/un67_IRmuxIn2_u/O ;
  wire \DCRbridge1/un75_IRmuxIn2_u/O ;
  wire \DCRbridge1/un83_IRmuxIn2_u/O ;
  wire \DCRbridge1/un91_IRmuxIn2_u/O ;
  wire \DCRbridge1/un99_IRmuxIn2_u/O ;
  wire \DCRbridge1/un107_IRmuxIn2_u/O ;
  wire \DCRbridge1/un3_IRmuxIn2_u/O ;
  wire \DCRbridge1/un11_IRmuxIn2_u/O ;
  wire \DCRbridge1/un19_IRmuxIn2_u/O ;
  wire \DCRbridge1/un27_IRmuxIn2_u/O ;
  wire \DCRbridge1/un35_IRmuxIn2_u/O ;
  wire \DCRbridge1/un43_IRmuxIn2_u/O ;
  wire \DCRbridge1/un51_IRmuxIn2_u/O ;
  wire \DCRbridge1/un69_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un79_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un90_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un100_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un110_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un120_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un130_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un4_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un13_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un23_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un32_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un41_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un50_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/un59_rdyMuxIn3_iv[0]/O ;
  wire \DCRbridge1/DRegLSW[31]/O ;
  wire \DCRbridge1/DRegLSW[30]/O ;
  wire \DCRbridge1/DRegLSW[29]/O ;
  wire \DCRbridge1/DRegLSW[28]/O ;
  wire \DCRbridge1/DRegLSW[27]/O ;
  wire \DCRbridge1/DRegLSW[26]/O ;
  wire \DCRbridge1/DRegLSW[25]/O ;
  wire \DCRbridge1/DRegLSW[24]/O ;
  wire \DCRbridge1/DRegLSW[23]/O ;
  wire \DCRbridge1/DRegLSW[22]/O ;
  wire \DCRbridge1/DRegLSW[21]/O ;
  wire \DCRbridge1/DRegLSW[20]/O ;
  wire \DCRbridge1/DRegLSW[19]/O ;
  wire \DCRbridge1/DRegLSW[18]/O ;
  wire \DCRbridge1/DRegLSW[17]/O ;
  wire \DCRbridge1/DRegLSW[16]/O ;
  wire \DCRbridge1/DRegMSW[31]/O ;
  wire \DCRbridge1/DRegMSW[30]/O ;
  wire \DCRbridge1/DRegMSW[29]/O ;
  wire \DCRbridge1/DRegMSW[28]/O ;
  wire \DCRbridge1/DRegMSW[27]/O ;
  wire \DCRbridge1/DRegMSW[26]/O ;
  wire \DCRbridge1/DRegMSW[25]/O ;
  wire \DCRbridge1/DRegMSW[24]/O ;
  wire \DCRbridge1/DRegMSW[23]/O ;
  wire \DCRbridge1/DRegMSW[22]/O ;
  wire \DCRbridge1/DRegMSW[21]/O ;
  wire \DCRbridge1/DRegMSW[20]/O ;
  wire \DCRbridge1/DRegMSW[19]/O ;
  wire \DCRbridge1/DRegMSW[18]/O ;
  wire \DCRbridge1/DRegMSW[17]/O ;
  wire \DCRbridge1/DRegMSW[16]/O ;
  wire \DCRbridge1/IRenableWE ;
  wire \DCRbridge1/dRegLSWwe_Stats ;
  wire \DCRbridge1/dcrRdEn_neg_1159_n ;
  wire \DCRbridge1/dcrEnReg ;
  wire \DCRbridge1/RDYstatusWrEn_1240_n ;
  wire \DCRbridge1/cntlRegWrEn ;
  wire \DCRbridge1/dcr_hostDoneIR_1180_n ;
  wire \DCRbridge1/dcr_hostDoneIR_1179_n ;
  wire \DCRbridge1/dcr_hostDoneIR_1172_n ;
  wire \DCRbridge1/dcr_hostDoneIR_1181_n ;
  wire \DCRbridge1/dcrRdD_bm_n[30] ;
  wire \DCRbridge1/dcrRdD_am_n[30] ;
  wire \DCRbridge1/dcrRdD_bm_n[27] ;
  wire \DCRbridge1/dcrRdD_am_n[27] ;
  wire \DCRbridge1/dcrRdD_bm_n[26] ;
  wire \DCRbridge1/dcrRdD_am_n[26] ;
  wire \DCRbridge1/dcrRdD_bm_n[25] ;
  wire \DCRbridge1/dcrRdD_am_n[25] ;
  wire \DCRbridge1/dcrRdD_bm_n[22] ;
  wire \DCRbridge1/dcrRdD_am_n[22] ;
  wire \DCRbridge1/dcrRdD_bm_n[21] ;
  wire \DCRbridge1/dcrRdD_am_n[21] ;
  wire \DCRbridge1/rdD_hostIFreg[5] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[5] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[5] ;
  wire \DCRbridge1/rdD_hostIFreg[9] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[9] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[9] ;
  wire \DCRbridge1/rdD_hostIFreg[10] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[10] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[10] ;
  wire \DCRbridge1/rdD_hostIFreg[12] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[12] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[12] ;
  wire \DCRbridge1/rdD_hostIFreg[13] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[13] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[13] ;
  wire \DCRbridge1/RDYstatus[5] ;
  wire \DCRbridge1/RDYstatus[8] ;
  wire \DCRbridge1/dcrRdD_bm_n[23] ;
  wire \DCRbridge1/dcrRdD_am_n[23] ;
  wire \DCRbridge1/dcrRdD_bm_n[29] ;
  wire \DCRbridge1/dcrRdD_am_n[29] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[14] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[14] ;
  wire \DCRbridge1/rdD_hostIFreg[14] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[11] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[11] ;
  wire \DCRbridge1/rdD_hostIFreg[11] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[6] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[6] ;
  wire \DCRbridge1/rdD_hostIFreg[6] ;
  wire \DCRbridge1/RDYstatus[6] ;
  wire \DCRbridge1/RDYstatus[0] ;
  wire \DCRbridge1/dcrRdD_bm_n[31] ;
  wire \DCRbridge1/dcrRdD_am_n[31] ;
  wire \DCRbridge1/rdD_hostIFreg[0] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[0] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[0] ;
  wire \DCRbridge1/IRenable[2] ;
  wire \DCRbridge1/rdD_hostIFreg[2] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[2] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[2] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[1] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[1] ;
  wire \DCRbridge1/rdD_hostIFreg[1] ;
  wire \DCRbridge1/IRenable[0] ;
  wire \DCRbridge1/IRenable[3] ;
  wire \DCRbridge1/rdD_hostIFreg[3] ;
  wire \DCRbridge1/N_376 ;
  wire \DCRbridge1/IRenable[4] ;
  wire \DCRbridge1/rdD_hostIFreg[4] ;
  wire \DCRbridge1/rdD_hostIFreg_bm_n[4] ;
  wire \DCRbridge1/rdD_hostIFreg_am_n[4] ;
  wire \DCRbridge1/IRenable[6] ;
  wire \DCRbridge1/un1_LSWinWrEn_2 ;
  wire \DCRbridge1/IRenable[14] ;
  wire \DCRbridge1/IRenable[5] ;
  wire \DCRbridge1/N_387 ;
  wire \DCRbridge1/rdD_hostIFreg[8] ;
  wire \DCRbridge1/N_380 ;
  wire \DCRbridge1/IRenable[8] ;
  wire \DCRbridge1/IRenable[1] ;
  wire \DCRbridge1/IRenable[9] ;
  wire \DCRbridge1/IRenable[10] ;
  wire \DCRbridge1/IRenable[11] ;
  wire \DCRbridge1/IRenable[13] ;
  wire \DCRbridge1/RDYstatus[3] ;
  wire \DCRbridge1/dcrRdD_bm_n[28] ;
  wire \DCRbridge1/dcrRdD_am_n[28] ;
  wire \DCRbridge1/un123_rdyMuxIn2 ;
  wire \DCRbridge1/un54_rdyMuxIn2 ;
  wire \DCRbridge1/StatsRd ;
  wire \DCRbridge1/AddrFilWrDone ;
  wire \DCRbridge1/RDYstatus[4] ;
  wire \DCRbridge1/un1_dcrReadReg_i ;
  wire \DCRbridge1/un1_nextRdy_2_i ;
  wire \DCRbridge1/dcrRdEn_waitP ;
  wire \DCRbridge1/un1_nextRdy_1_i ;
  wire \DCRbridge1/dcrWrEn_waitP ;
  wire \DCRbridge1/IRenable[12] ;
  wire \DCRbridge1/RDYstatus[9] ;
  wire \DCRbridge1/RDYstatus[2] ;
  wire \DCRbridge1/RDYstatus[10] ;
  wire \DCRbridge1/RDYstatus[1] ;
  wire \DCRbridge1/RDYstatusWrEn ;
  wire \DCRbridge1/dcrReadReg ;
  wire \DCRbridge1/dcrReadReg2 ;
  wire \DCRbridge1/dcrRdEn_wait ;
  wire \DCRbridge1/dcrRdEn_ack_1 ;
  wire \DCRbridge1/N_70 ;
  wire \DCRbridge1/RDYstatus[14] ;
  wire \DCRbridge1/N_69 ;
  wire \DCRbridge1/RDYstatus[13] ;
  wire \DCRbridge1/N_68 ;
  wire \DCRbridge1/RDYstatus[12] ;
  wire \DCRbridge1/N_67 ;
  wire \DCRbridge1/RDYstatus[11] ;
  wire \DCRbridge1/N_66 ;
  wire \DCRbridge1/un36_dcrRdD ;
  wire \DCRbridge1/N_62 ;
  wire \DCRbridge1/un59_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[6] ;
  wire \DCRbridge1/un64_IRmuxIn1 ;
  wire \DCRbridge1/un67_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[5] ;
  wire \DCRbridge1/un73_IRmuxIn1 ;
  wire \DCRbridge1/un75_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[4] ;
  wire \DCRbridge1/un82_IRmuxIn1 ;
  wire \DCRbridge1/un83_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[3] ;
  wire \DCRbridge1/un92_IRmuxIn1 ;
  wire \DCRbridge1/un91_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[2] ;
  wire \DCRbridge1/un101_IRmuxIn1 ;
  wire \DCRbridge1/un99_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[1] ;
  wire \DCRbridge1/un110_IRmuxIn1 ;
  wire \DCRbridge1/un107_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[0] ;
  wire \DCRbridge1/un119_IRmuxIn1 ;
  wire \DCRbridge1/un3_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[14] ;
  wire \DCRbridge1/IRmuxIn1 ;
  wire \DCRbridge1/un11_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[13] ;
  wire \DCRbridge1/un9_IRmuxIn1 ;
  wire \DCRbridge1/un19_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[12] ;
  wire \DCRbridge1/un18_IRmuxIn1 ;
  wire \DCRbridge1/un27_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[11] ;
  wire \DCRbridge1/un28_IRmuxIn1 ;
  wire \DCRbridge1/un35_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[10] ;
  wire \DCRbridge1/un37_IRmuxIn1 ;
  wire \DCRbridge1/un43_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[9] ;
  wire \DCRbridge1/un46_IRmuxIn1 ;
  wire \DCRbridge1/un51_IRmuxIn2_u_n ;
  wire \DCRbridge1/IRstatus[8] ;
  wire \DCRbridge1/un55_IRmuxIn1 ;
  wire \DCRbridge1/IRstatusWE ;
  wire \DCRbridge1/rdyMuxIn1[6] ;
  wire \DCRbridge1/rdyMuxIn1[5] ;
  wire \DCRbridge1/configRdDoneE0 ;
  wire \DCRbridge1/AddrFilWr ;
  wire \DCRbridge1/rdyMuxIn1[4] ;
  wire \DCRbridge1/un84_rdyMuxIn3 ;
  wire \DCRbridge1/rdyMuxIn1[3] ;
  wire \DCRbridge1/un130_rdyMuxIn3_iv_0_1153_n ;
  wire \DCRbridge1/rdyMuxIn1[14] ;
  wire \DCRbridge1/configWrDone ;
  wire \DCRbridge1/rdyMuxIn1[13] ;
  wire \DCRbridge1/configRdDoneE1 ;
  wire \DCRbridge1/un18_rdyMuxIn2 ;
  wire \DCRbridge1/rdyMuxIn1[12] ;
  wire \DCRbridge1/AFcamRdDoneE1 ;
  wire \DCRbridge1/AddrFilWrDoneE1 ;
  wire \DCRbridge1/AddrFilRd ;
  wire \DCRbridge1/rdyMuxIn1[11] ;
  wire \DCRbridge1/dRegLSWwe_AF ;
  wire \DCRbridge1/MIIMwr ;
  wire \DCRbridge1/MIIMrd ;
  wire \DCRbridge1/un59_rdyMuxIn3_iv_0_1152_n ;
  wire \DCRbridge1/N_223 ;
  wire \DCRbridge1/N_222 ;
  wire \DCRbridge1/N_221 ;
  wire \DCRbridge1/N_220 ;
  wire \DCRbridge1/N_219 ;
  wire \DCRbridge1/N_218 ;
  wire \DCRbridge1/N_217 ;
  wire \DCRbridge1/N_216 ;
  wire \DCRbridge1/N_215 ;
  wire \DCRbridge1/N_214 ;
  wire \DCRbridge1/N_213 ;
  wire \DCRbridge1/N_212 ;
  wire \DCRbridge1/N_211 ;
  wire \DCRbridge1/N_210 ;
  wire \DCRbridge1/N_209 ;
  wire \DCRbridge1/N_208 ;
  wire \DCRbridge1/un36_dcrRdD_iso ;
  wire \DCRbridge1/un1_LSWinWrEn_2_iso ;
  wire \DCRbridge1/un36_dcrRdD_fast ;
  wire \DCRbridge1/un1_LSWinWrEn_2_fast_fast ;
  wire \DCRbridge1/un1_LSWinWrEn_2_fast ;
  wire \DCRbridge1/dataRegLSWwe_1262_n ;
  wire \DCRbridge1/dataRegLSWwe_1263_n ;
  wire \DCRbridge1/N_121 ;
  wire \DCRbridge1/cntlRegRdEn_sx ;
  wire \DCRbridge1/MSWinWrEn_0_fast_iso ;
  wire \DCRbridge1/dataRegLSWrdEn_iso ;
  wire \DCRbridge1/MSWinWrEn_0_fast_iso_fast ;
  wire \DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ;
  wire \DCRbridge1/MSWinWrEn_0_fast_1_0 ;
  wire \DCRbridge1/RDYstatusRdEn_1 ;
  wire \DCRbridge1/un36_dcrRdD_fast_fast ;
  wire \DCRbridge1/dcrRdOutEn ;
  wire \DCRbridge1/dcrEn_notRDYstatus_fast ;
  wire \DCRbridge1/G_3_0_fast ;
  wire \DCRbridge1/G_5_fast ;
  wire \DCRbridge1/G_5_sx ;
  wire \DCRbridge1/dcrEn_notRDYstatus ;
  wire \DCRbridge1/dataRegMSWwe_rep1_sx ;
  wire \DCRbridge1/dataRegMSWwe_sx ;
  wire \DCRbridge1/AFcamRdDone ;
  wire \DCRbridge1/dRegMSWwe_Stats ;
  wire \DCRbridge1/dataRegLSWwe ;
  wire \DCRbridge1/dataRegLSWwe_rep1 ;
  wire \DCRbridge1/dataRegLSWwe_fast ;
  wire \DCRbridge1/dataRegMSWwe ;
  wire \DCRbridge1/dataRegMSWwe_rep1 ;
  wire \DCRbridge1/dataRegMSWwe_fast ;
  wire \DCRbridge1/MIIMwrDataWE ;
  wire \DCRbridge1/dcrAckGen/N_39 ;
  wire \DCRbridge1/cntlGen1/camWr ;
  wire \DCRbridge1/cntlGen1/camWrReg ;
  wire \DCRbridge1/cntlGen1/camRd ;
  wire \DCRbridge1/cntlGen1/camRdReg ;
  wire \DCRbridge1/cntlGen1/MIIMwrReg ;
  wire \DCRbridge1/cntlGen1/MIIMrdReg ;
  wire \DCRbridge1/cntlGen1/N_321 ;
  wire \DCRbridge1/cntlGen1/N_324 ;
  wire \DCRbridge1/cntlGen1/N_349 ;
  wire \DCRbridge1/cntlGen1/N_309 ;
  wire \DCRbridge1/cntlGen1/un1_cntlGen1_3 ;
  wire \DCRbridge1/cntlGen1/N_346 ;
  wire \DCRbridge1/cntlGen1/busCntlMain1/GND ;
  wire \DCRbridge1/cntlGen1/busCntlMain1/sigGenEn_negReg ;
  wire \DCRbridge1/cntlGen1/busCntlMain1/camWr_1 ;
  wire \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/GND ;
  wire \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_9_0_0_and2/O ;
  wire \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_6_0_and2/O ;
  wire \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/N_35 ;
  wire \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/N_36 ;
  wire \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_9_0_0_and2/O ;
  wire \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_6_0_and2/O ;
  wire \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/N_35 ;
  wire \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/N_36 ;
  wire \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0/O ;
  wire \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/N_283 ;
  wire \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/N_284 ;
  wire \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0_1217_n ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i/O ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[3] ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[1] ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[2] ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[6] ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[7] ;
  wire \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i ;
  wire \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/GND ;
  wire \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/N_29 ;
  wire \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/N_32 ;
  wire \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2_0/O ;
  wire \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_6_0_0_and2/O ;
  wire \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_272 ;
  wire \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_273 ;
  wire \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_274 ;
  wire \DCRbridge1/dcrRdBypassMuxEn1/N_31_i/O ;
  wire \DCRbridge1/dcrRdBypassMuxEn1/N_31_i ;
  wire \emacRegRdSel1/currentState[2] ;
  wire \emacRegRdSel1/currentState[7] ;
  wire \emacRegRdSel1/currentState[4] ;
  wire \emacRegRdSel1/currentState_h/N_66_i/O ;
  wire \emacRegRdSel1/currentState_h/currentState[10] ;
  wire \emacRegRdSel1/currentState_h/currentState[9] ;
  wire \emacRegRdSel1/currentState_h/currentState[5] ;
  wire \emacRegRdSel1/currentState_h/currentState[1] ;
  wire \emacRegRdSel1/currentState_h/currentState[3] ;
  wire \emacRegRdSel1/currentState_h/GND ;
  wire \emacRegRdSel1/currentState_h/N_93 ;
  wire \emacRegRdSel1/currentState_h/N_66_i ;
  wire \emacRegRdSel1/currentState_h/currentState_ns_i_and2_0_0_1214_n ;
  wire \AFrd1/currentState_h/currentState_ns_0_and2_0[0]/O ;
  wire \AFrd1/currentState_h/N_37 ;
  wire GSR = glbl.GSR;
  wire VCC;
  wire GND;
  wire [1 : 0] \DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState ;
  wire [1 : 0] \DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState ;
  wire [0 : 0] \DCRbridge1.dcrAckGen.currentState ;
  wire [4 : 3] \DCRbridge1.dcrAckGen.currentState_h.currentState ;
  wire [1 : 0] \DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState ;
  wire [1 : 0] \DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState ;
  wire [0 : 0] \DCRbridge1.cntlGen1.StatsRcntl1.currentState_h.currentState ;
  wire [1 : 0] \DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState ;
  wire [31 : 16] \DCRbridge1.dataRegLSW ;
  wire [31 : 16] \DCRbridge1.dataRegMSW ;
  wire [0 : 0] \AFrd1.currentState_h.currentState ;
  wire [1 : 0] dcr_hostOpCode;
  wire [28 : 28] HOST_RD_DATA_0_am_n;
  wire [28 : 28] HOST_RD_DATA_0_bm_n;
  wire [15 : 0] dcr_hostWrData;
  wire [31 : 0] hostRdD;
  wire [31 : 0] hostAddrFilRdD;
  wire [1 : 0] \DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState ;
  wire [31 : 0] \DCRbridge1/dcrRdD_reg ;
  wire [1 : 0] \DCRbridge1/cntlReg ;
  wire [15 : 0] \DCRbridge1/DRegMSW_bm_n ;
  wire [15 : 0] \DCRbridge1/DRegMSW_am_n ;
  wire [15 : 0] \DCRbridge1/DRegLSW_bm_n ;
  wire [15 : 0] \DCRbridge1/DRegLSW_am_n ;
  wire [1 : 1] \DCRbridge1/currentState_iso ;
  wire [4 : 2] \DCRbridge1/dcrABusReg ;
  wire [1 : 0] \DCRbridge1/currentState_2 ;
  wire [0 : 0] \DCRbridge1/un69_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un79_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un90_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un100_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un110_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un110_rdyMuxIn3_iv_1 ;
  wire [0 : 0] \DCRbridge1/un120_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un120_rdyMuxIn3_iv_1 ;
  wire [0 : 0] \DCRbridge1/un130_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un4_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un13_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un23_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un32_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un41_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un41_rdyMuxIn3_iv_1 ;
  wire [0 : 0] \DCRbridge1/un50_rdyMuxIn3_iv_n ;
  wire [0 : 0] \DCRbridge1/un50_rdyMuxIn3_iv_1 ;
  wire [0 : 0] \DCRbridge1/un59_rdyMuxIn3_iv_n ;
  wire [31 : 16] \DCRbridge1/dcrRdD ;
  wire [31 : 0] \DCRbridge1/DRegLSW ;
  wire [31 : 0] \DCRbridge1/DRegMSW ;
  wire [15 : 0] \DCRbridge1/dataRegMSW ;
  wire [15 : 0] \DCRbridge1/dataRegLSW ;
  wire [15 : 0] \DCRbridge1/MIIMwrData ;
  wire [2 : 2] \DCRbridge1/dcrAckGen/currentState ;
  wire [1 : 1] \DCRbridge1/dcrAckGen/currentState_h/currentState ;
  wire [1 : 1] \DCRbridge1/cntlGen1/Opcode_miim ;
  wire [0 : 0] \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx ;
  wire [0 : 0] \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx_sx ;
  wire [0 : 0] \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState ;
  assign
    HOST_MIIM_RDY = NlwRenamedSig_OI_HOST_MIIM_RDY;
  X_BUF HOST_RESET_1_0 (
    .I(HOST_RESET),
    .O(HOST_RESET_1)
  );
  X_BUF HOST_RESET_0_1 (
    .I(HOST_RESET),
    .O(HOST_RESET_0)
  );
  defparam G_4.INIT = 16'hFFF6;
  X_LUT4 G_4 (
    .ADR0(\DCRbridge1.dcrABusReg[5] ),
    .ADR1(TIE_dcrAddr[5]),
    .ADR2(\DCRbridge1.un3_dcrEn_3 ),
    .ADR3(G_4_sx),
    .O(N_1775)
  );
  defparam G_4_sx_2.INIT = 16'h6FF6;
  X_LUT4 G_4_sx_2 (
    .ADR0(\DCRbridge1.dcrABusReg[6] ),
    .ADR1(TIE_dcrAddr[6]),
    .ADR2(\DCRbridge1.dcrABusReg[7] ),
    .ADR3(TIE_dcrAddr[7]),
    .O(G_4_sx)
  );
  defparam G_6.INIT = 16'h0001;
  X_LUT4 G_6 (
    .ADR0(\DCRbridge1.un3_dcrEn_NE_3 ),
    .ADR1(N_1776),
    .ADR2(\DCRbridge1.un3_dcrEn_3 ),
    .ADR3(G_6_sx),
    .O(\DCRbridge1.dcrEn )
  );
  defparam G_6_sx_3.INIT = 16'hFF7D;
  X_LUT4 G_6_sx_3 (
    .ADR0(DCRemacEnable),
    .ADR1(\DCRbridge1.dcrABusReg[5] ),
    .ADR2(TIE_dcrAddr[5]),
    .ADR3(G_4_30_n),
    .O(G_6_sx)
  );
  defparam G_2_0.INIT = 16'h00EF;
  X_LUT4 G_2_0 (
    .ADR0(\DCRbridge1.dcrABusReg[9] ),
    .ADR1(\DCRbridge1.dcrABusReg[8] ),
    .ADR2(G_1_1_fast),
    .ADR3(G_2_0_sx),
    .O(\DCRbridge1.un1_dcr_AFcamRdSel_2 )
  );
  defparam G_2_0_sx_4.INIT = 4'h7;
  X_LUT2 G_2_0_sx_4 (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .O(G_2_0_sx)
  );
  defparam G_4_6_0_and2_sx_5.INIT = 16'hFF7F;
  X_LUT4 G_4_6_0_and2_sx_5 (
    .ADR0(G_4_6_0_and2_102_n),
    .ADR1(nextRdy_1204_n),
    .ADR2(nextRdy_1203_n),
    .ADR3(G_4_6_0_and2_sx_sx),
    .O(G_4_6_0_and2_sx)
  );
  defparam G_4_6_0_and2_sx_sx_6.INIT = 16'h2FFF;
  X_LUT4 G_4_6_0_and2_sx_sx_6 (
    .ADR0(\DCRbridge1.dcrWriteReg2 ),
    .ADR1(\DCRbridge1.dcrWrEn_wait ),
    .ADR2(nextRdy_1196_n),
    .ADR3(nextRdy_1205_n),
    .O(G_4_6_0_and2_sx_sx)
  );
  defparam N_10_i_fast_0.INIT = 8'h01;
  X_LUT3 N_10_i_fast_0 (
    .ADR0(\DCRbridge1.LSWinWrEn ),
    .ADR1(\DCRbridge1.hostRegRdEn ),
    .ADR2(G_5_0_i_100_n),
    .O(N_10_i_fast)
  );
  defparam G_4_0_0_and2_fast_7.INIT = 16'h0008;
  X_LUT4 G_4_0_0_and2_fast_7 (
    .ADR0(G_4_0_0_and2_87_n),
    .ADR1(G_4_0_0_and2_86_n),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[4] ),
    .O(G_4_0_0_and2_fast)
  );
  defparam G_2_0_0_and2_fast_8.INIT = 16'h0008;
  X_LUT4 G_2_0_0_and2_fast_8 (
    .ADR0(G_2_0_0_and2_65_n),
    .ADR1(G_2_0_0_and2_64_n),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[3] ),
    .O(G_2_0_0_and2_fast)
  );
  defparam G_4_6_0_and2_fast_9.INIT = 8'h0E;
  X_LUT3 G_4_6_0_and2_fast_9 (
    .ADR0(\DCRbridge1.dcrWrEn_wait ),
    .ADR1(\DCRbridge1.dcrWrEn_1 ),
    .ADR2(G_4_6_0_and2_sx),
    .O(G_4_6_0_and2_fast)
  );
  defparam G_1_1_fast_10.INIT = 16'hF888;
  X_LUT4 G_1_1_fast_10 (
    .ADR0(\DCRbridge1.nextRdy ),
    .ADR1(\DCRbridge1.dcrWrEn_wait ),
    .ADR2(G_2_3_n),
    .ADR3(G_1_2_26_n),
    .O(G_1_1_fast)
  );
  defparam G_2_0_rep1.INIT = 16'h00EF;
  X_LUT4 G_2_0_rep1 (
    .ADR0(\DCRbridge1.dcrABusReg[9] ),
    .ADR1(\DCRbridge1.dcrABusReg[8] ),
    .ADR2(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR3(G_2_0_rep1_sx),
    .O(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam G_2_0_rep1_sx_11.INIT = 4'h7;
  X_LUT2 G_2_0_rep1_sx_11 (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .O(G_2_0_rep1_sx)
  );
  defparam G_2_0_fast.INIT = 16'h00EF;
  X_LUT4 G_2_0_fast (
    .ADR0(\DCRbridge1.dcrABusReg[9] ),
    .ADR1(\DCRbridge1.dcrABusReg[8] ),
    .ADR2(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR3(G_2_0_fast_sx),
    .O(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam G_2_0_fast_sx_12.INIT = 4'h7;
  X_LUT2 G_2_0_fast_sx_12 (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .O(G_2_0_fast_sx)
  );
  defparam G_1_1.INIT = 16'hF888;
  X_LUT4 G_1_1 (
    .ADR0(\DCRbridge1.nextRdy ),
    .ADR1(\DCRbridge1.dcrWrEn_wait ),
    .ADR2(G_2_3_n),
    .ADR3(G_1_2_26_n),
    .O(\DCRbridge1.dcrWrEn_ack_1 )
  );
  defparam G_4_6_0_and2.INIT = 8'h0E;
  X_LUT3 G_4_6_0_and2 (
    .ADR0(\DCRbridge1.dcrWrEn_wait ),
    .ADR1(\DCRbridge1.dcrWrEn_1 ),
    .ADR2(G_4_6_0_and2_sx),
    .O(\DCRbridge1.LSWinWrEn )
  );
  defparam N_10_i_fast_fast_13.INIT = 8'h01;
  X_LUT3 N_10_i_fast_fast_13 (
    .ADR0(\DCRbridge1.LSWinWrEn ),
    .ADR1(\DCRbridge1.hostRegRdEn ),
    .ADR2(G_5_0_i_100_n),
    .O(N_10_i_fast_fast)
  );
  defparam N_13_i_rep1.INIT = 8'hCE;
  X_LUT3 N_13_i_rep1 (
    .ADR0(\DCRbridge1.RdDlsw ),
    .ADR1(\DCRbridge1.LSWinWrEn ),
    .ADR2(G_4_2_i_and2_58_n),
    .O(\DCRbridge1.N_292_rep1 )
  );
  defparam N_13_i_fast.INIT = 8'hCE;
  X_LUT3 N_13_i_fast (
    .ADR0(\DCRbridge1.RdDlsw ),
    .ADR1(G_4_6_0_and2_fast),
    .ADR2(G_4_2_i_and2_58_n),
    .O(\DCRbridge1.N_292_fast )
  );
  defparam G_1_0_fast_14.INIT = 8'h02;
  X_LUT3 G_1_0_fast_14 (
    .ADR0(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR1(\DCRbridge1.dcrABusReg[8] ),
    .ADR2(\DCRbridge1.dcrABusReg[9] ),
    .O(G_1_0_fast)
  );
  defparam N_10_i_fast_15.INIT = 8'h01;
  X_LUT3 N_10_i_fast_15 (
    .ADR0(G_4_6_0_and2_fast),
    .ADR1(\DCRbridge1.hostRegRdEn ),
    .ADR2(G_5_0_i_100_n),
    .O(N_10_i_iso)
  );
  defparam G_1_0.INIT = 8'h02;
  X_LUT3 G_1_0 (
    .ADR0(G_1_1_fast),
    .ADR1(\DCRbridge1.dcrABusReg[8] ),
    .ADR2(\DCRbridge1.dcrABusReg[9] ),
    .O(\DCRbridge1.MSWinWrEn )
  );
  defparam G_1_5.INIT = 4'h8;
  X_LUT2 G_1_5 (
    .ADR0(\DCRbridge1.dcrWrEn_wait ),
    .ADR1(\DCRbridge1.nextRdy ),
    .O(\DCRbridge1.dcrWrEn_waitAct )
  );
  defparam G_6_i_and2_0.INIT = 16'h6FF6;
  X_LUT4 G_6_i_and2_0 (
    .ADR0(TIE_dcrAddr[1]),
    .ADR1(\DCRbridge1.dcrABusReg[1] ),
    .ADR2(TIE_dcrAddr[0]),
    .ADR3(\DCRbridge1.dcrABusReg[0] ),
    .O(N_1776)
  );
  defparam G_1_3.INIT = 16'h0100;
  X_LUT4 G_1_3 (
    .ADR0(N_1775),
    .ADR1(N_1776),
    .ADR2(\DCRbridge1.un3_dcrEn_NE_3 ),
    .ADR3(G_1_3_27_n),
    .O(\DCRbridge1.dcrWrEn_1 )
  );
  defparam G_1_2_23.INIT = 4'h8;
  X_LUT2 G_1_2_23 (
    .ADR0(DCRemacEnable),
    .ADR1(\DCRbridge1.dcrWriteReg ),
    .O(G_1_2_23_n)
  );
  defparam G_1_2_26.INIT = 16'h0100;
  X_LUT4 G_1_2_26 (
    .ADR0(N_1775),
    .ADR1(N_1776),
    .ADR2(\DCRbridge1.un3_dcrEn_NE_3 ),
    .ADR3(G_1_2_23_n),
    .O(G_1_2_26_n)
  );
  defparam G_1_3_27.INIT = 4'h8;
  X_LUT2 G_1_3_27 (
    .ADR0(DCRemacEnable),
    .ADR1(\DCRbridge1.dcrWriteReg ),
    .O(G_1_3_27_n)
  );
  defparam G_4_30.INIT = 16'h6FF6;
  X_LUT4 G_4_30 (
    .ADR0(TIE_dcrAddr[7]),
    .ADR1(\DCRbridge1.dcrABusReg[7] ),
    .ADR2(TIE_dcrAddr[6]),
    .ADR3(\DCRbridge1.dcrABusReg[6] ),
    .O(G_4_30_n)
  );
  defparam G_3_0_1.INIT = 16'hF888;
  X_LUT4 G_3_0_1 (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1.RdDlsw )
  );
  defparam N_38_i.INIT = 16'hFFF7;
  X_LUT4 N_38_i (
    .ADR0(G_4_3_i_and2_72_n),
    .ADR1(G_4_3_i_and2_71_n),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .ADR3(\DCRbridge1.cntlReg[3] ),
    .O(\DCRbridge1.rdD_hostIFreg27 )
  );
  defparam N_13_i.INIT = 8'hCE;
  X_LUT3 N_13_i (
    .ADR0(\DCRbridge1.RdDlsw ),
    .ADR1(\DCRbridge1.LSWinWrEn ),
    .ADR2(G_4_2_i_and2_58_n),
    .O(\DCRbridge1.N_292 )
  );
  defparam N_10_i.INIT = 8'h01;
  X_LUT3 N_10_i (
    .ADR0(\DCRbridge1.LSWinWrEn ),
    .ADR1(\DCRbridge1.hostRegRdEn ),
    .ADR2(G_5_0_i_100_n),
    .O(\DCRbridge1.un1_LSWinWrEn_1 )
  );
  defparam G_24.INIT = 8'h20;
  X_LUT3 G_24 (
    .ADR0(G_24_99_n),
    .ADR1(\DCRbridge1.cntlReg[3] ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .O(\DCRbridge1.cntlGen1.N_313 )
  );
  defparam G_4_5_0_and2.INIT = 16'h0800;
  X_LUT4 G_4_5_0_and2 (
    .ADR0(G_4_5_0_and2_94_n),
    .ADR1(G_4_5_0_and2_93_n),
    .ADR2(\DCRbridge1.cntlReg[3] ),
    .ADR3(\DCRbridge1.cntlReg[8] ),
    .O(\DCRbridge1.IRenableRE_1 )
  );
  defparam G_4_0_0_and2.INIT = 16'h0008;
  X_LUT4 G_4_0_0_and2 (
    .ADR0(G_4_0_0_and2_87_n),
    .ADR1(G_4_0_0_and2_86_n),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[4] ),
    .O(\DCRbridge1.IRstatusRE )
  );
  defparam G_4_7_and2.INIT = 16'h0080;
  X_LUT4 G_4_7_and2 (
    .ADR0(G_4_7_and2_79_n),
    .ADR1(G_4_7_and2_78_n),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .ADR3(\DCRbridge1.cntlReg[6] ),
    .O(\DCRbridge1.MIIMwrDataRE_1 )
  );
  defparam G_2_0_0_and2.INIT = 16'h0008;
  X_LUT4 G_2_0_0_and2 (
    .ADR0(G_2_0_0_and2_65_n),
    .ADR1(G_2_0_0_and2_64_n),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[3] ),
    .O(\DCRbridge1.MIIMwrDataRE )
  );
  defparam G_5_0_i_and2.INIT = 16'h0888;
  X_LUT4 G_5_0_i_and2 (
    .ADR0(G_5_0_i_and2_49_n),
    .ADR1(G_5_0_i_and2_48_n),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .ADR3(\DCRbridge1.cntlReg[2] ),
    .O(\DCRbridge1.hostRegRdEn )
  );
  defparam G_5_0_i_and2_48.INIT = 16'h8000;
  X_LUT4 G_5_0_i_and2_48 (
    .ADR0(\DCRbridge1.cntlReg[5] ),
    .ADR1(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .ADR3(\DCRbridge1.cntlReg[7] ),
    .O(G_5_0_i_and2_48_n)
  );
  defparam G_5_0_i_and2_49.INIT = 16'h0002;
  X_LUT4 G_5_0_i_and2_49 (
    .ADR0(\DCRbridge1.cntlReg[9] ),
    .ADR1(\DCRbridge1.cntlReg[6] ),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[3] ),
    .O(G_5_0_i_and2_49_n)
  );
  defparam G_4_2_i_and2_55.INIT = 16'h8000;
  X_LUT4 G_4_2_i_and2_55 (
    .ADR0(\DCRbridge1.cntlReg[5] ),
    .ADR1(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .ADR3(\DCRbridge1.cntlReg[7] ),
    .O(G_4_2_i_and2_55_n)
  );
  defparam G_4_2_i_and2_56.INIT = 16'h0002;
  X_LUT4 G_4_2_i_and2_56 (
    .ADR0(\DCRbridge1.cntlReg[9] ),
    .ADR1(\DCRbridge1.cntlReg[6] ),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[3] ),
    .O(G_4_2_i_and2_56_n)
  );
  defparam G_4_2_i_and2_58.INIT = 16'h0888;
  X_LUT4 G_4_2_i_and2_58 (
    .ADR0(G_4_2_i_and2_56_n),
    .ADR1(G_4_2_i_and2_55_n),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .ADR3(\DCRbridge1.cntlReg[2] ),
    .O(G_4_2_i_and2_58_n)
  );
  defparam G_2_0_0_and2_64.INIT = 16'h0080;
  X_LUT4 G_2_0_0_and2_64 (
    .ADR0(\DCRbridge1.cntlReg[4] ),
    .ADR1(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .ADR2(\DCRbridge1.cntlReg[5] ),
    .ADR3(\DCRbridge1.cntlReg[2] ),
    .O(G_2_0_0_and2_64_n)
  );
  defparam G_2_0_0_and2_65.INIT = 16'h0080;
  X_LUT4 G_2_0_0_and2_65 (
    .ADR0(\DCRbridge1.cntlReg[8] ),
    .ADR1(\DCRbridge1.cntlReg[7] ),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .ADR3(\DCRbridge1.cntlReg[6] ),
    .O(G_2_0_0_and2_65_n)
  );
  defparam G_4_3_i_and2_71.INIT = 8'h40;
  X_LUT3 G_4_3_i_and2_71 (
    .ADR0(\DCRbridge1.cntlReg[15] ),
    .ADR1(\DCRbridge1.cntlReg[5] ),
    .ADR2(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .O(G_4_3_i_and2_71_n)
  );
  defparam G_4_3_i_and2_72.INIT = 16'h0080;
  X_LUT4 G_4_3_i_and2_72 (
    .ADR0(\DCRbridge1.cntlReg[8] ),
    .ADR1(\DCRbridge1.cntlReg[7] ),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .ADR3(\DCRbridge1.cntlReg[6] ),
    .O(G_4_3_i_and2_72_n)
  );
  defparam G_4_7_and2_78.INIT = 8'h40;
  X_LUT3 G_4_7_and2_78 (
    .ADR0(\DCRbridge1.cntlReg[3] ),
    .ADR1(\DCRbridge1.cntlReg[4] ),
    .ADR2(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .O(G_4_7_and2_78_n)
  );
  defparam G_4_7_and2_79.INIT = 16'h2000;
  X_LUT4 G_4_7_and2_79 (
    .ADR0(\DCRbridge1.cntlReg[5] ),
    .ADR1(\DCRbridge1.cntlReg[2] ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .ADR3(\DCRbridge1.cntlReg[7] ),
    .O(G_4_7_and2_79_n)
  );
  defparam G_4_0_0_and2_86.INIT = 16'h0400;
  X_LUT4 G_4_0_0_and2_86 (
    .ADR0(\DCRbridge1.cntlReg[2] ),
    .ADR1(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .ADR2(\DCRbridge1.cntlReg[6] ),
    .ADR3(\DCRbridge1.cntlReg[5] ),
    .O(G_4_0_0_and2_86_n)
  );
  defparam G_4_0_0_and2_87.INIT = 16'h0800;
  X_LUT4 G_4_0_0_and2_87 (
    .ADR0(\DCRbridge1.cntlReg[7] ),
    .ADR1(\DCRbridge1.cntlReg[9] ),
    .ADR2(\DCRbridge1.cntlReg[3] ),
    .ADR3(\DCRbridge1.cntlReg[8] ),
    .O(G_4_0_0_and2_87_n)
  );
  defparam G_4_5_0_and2_93.INIT = 8'h40;
  X_LUT3 G_4_5_0_and2_93 (
    .ADR0(\DCRbridge1.cntlReg[4] ),
    .ADR1(\DCRbridge1.cntlReg[2] ),
    .ADR2(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .O(G_4_5_0_and2_93_n)
  );
  defparam G_4_5_0_and2_94.INIT = 16'h4000;
  X_LUT4 G_4_5_0_and2_94 (
    .ADR0(\DCRbridge1.cntlReg[6] ),
    .ADR1(\DCRbridge1.cntlReg[5] ),
    .ADR2(\DCRbridge1.cntlReg[7] ),
    .ADR3(\DCRbridge1.cntlReg[9] ),
    .O(G_4_5_0_and2_94_n)
  );
  defparam G_24_99.INIT = 16'h4000;
  X_LUT4 G_24_99 (
    .ADR0(\DCRbridge1.cntlReg[6] ),
    .ADR1(\DCRbridge1.cntlReg[5] ),
    .ADR2(\DCRbridge1.cntlReg[7] ),
    .ADR3(\DCRbridge1.cntlReg[9] ),
    .O(G_24_99_n)
  );
  defparam G_5_0_i_100.INIT = 16'hF888;
  X_LUT4 G_5_0_i_100 (
    .ADR0(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .O(G_5_0_i_100_n)
  );
  defparam G_4_6_0_and2_102.INIT = 4'h4;
  X_LUT2 G_4_6_0_and2_102 (
    .ADR0(\DCRbridge1.dcrABusReg[8] ),
    .ADR1(\DCRbridge1.dcrABusReg[9] ),
    .O(G_4_6_0_and2_102_n)
  );
  defparam G_3_1.INIT = 8'h40;
  X_LUT3 G_3_1 (
    .ADR0(\DCRbridge1.cntlReg[6] ),
    .ADR1(\DCRbridge1.cntlReg[7] ),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .O(\DCRbridge1.cntlGen1.N_307 )
  );
  defparam G_2_3.INIT = 4'h4;
  X_LUT2 G_2_3 (
    .ADR0(\DCRbridge1.dcrWriteReg2 ),
    .ADR1(\DCRbridge1.nextRdy_fast ),
    .O(G_2_3_n)
  );
  defparam HOST_AddrFilRdE1_0_0.INIT = 16'hF888;
  X_LUT4 HOST_AddrFilRdE1_0_0 (
    .ADR0(N_1237),
    .ADR1(AFcfgRdEn),
    .ADR2(N_1234),
    .ADR3(dcr_AddrFilRd),
    .O(HOST_AddrFilRdE1)
  );
  defparam un1_hostAddrFilWr.INIT = 16'h4F44;
  X_LUT4 un1_hostAddrFilWr (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .O(N_1343)
  );
  defparam HOST_AddrFilWrE1_0_0.INIT = 8'hEA;
  X_LUT3 HOST_AddrFilWrE1_0_0 (
    .ADR0(N_1129),
    .ADR1(N_1343),
    .ADR2(N_1234),
    .O(HOST_AddrFilWrE1)
  );
  defparam HOST_RD_DATA15_16.INIT = 16'h0008;
  X_LUT4 HOST_RD_DATA15_16 (
    .ADR0(\AFrd1.currentState_h.currentState [0]),
    .ADR1(\emacRegRdSel1.N_104 ),
    .ADR2(\emacRegRdSel1.currentState[6] ),
    .ADR3(\emacRegRdSel1.currentState[8] ),
    .O(HOST_RD_DATA15)
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[31] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[31]  (
    .ADR0(N_1425),
    .ADR1(N_1457),
    .O(HOST_WR_DATAe0[31])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[31] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[31]  (
    .ADR0(N_1425),
    .ADR1(N_1457),
    .O(HOST_WR_DATAe1[31])
  );
  defparam configRdEn_0_0.INIT = 16'h888C;
  X_LUT4 configRdEn_0_0 (
    .ADR0(configRdEn_0_0_and2_0_1161_n),
    .ADR1(N_1241),
    .ADR2(DCRemacEnable),
    .ADR3(HOST_ADDR[8]),
    .O(configRdEn)
  );
  defparam G_967.INIT = 16'hEAEE;
  X_LUT4 G_967 (
    .ADR0(N_1270),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.Req_Stats ),
    .ADR3(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .O(N_1068)
  );
  defparam G_856.INIT = 4'h8;
  X_LUT2 G_856 (
    .ADR0(N_1241),
    .ADR1(N_1242),
    .O(AFcfgRdEn)
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[5] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[5]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_27 ),
    .ADR3(HOST_ADDR[5]),
    .O(HOST_ADDRe1[5])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[5] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[5]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_27 ),
    .ADR3(HOST_ADDR[5]),
    .O(HOST_ADDRe0[5])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[17] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[17]  (
    .ADR0(N_1425),
    .ADR1(N_1443),
    .O(HOST_WR_DATAe1[17])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[17] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[17]  (
    .ADR0(N_1425),
    .ADR1(N_1443),
    .O(HOST_WR_DATAe0[17])
  );
  defparam G_980.INIT = 8'hCA;
  X_LUT3 G_980 (
    .ADR0(HOST_OPCODE[0]),
    .ADR1(dcr_hostOpCode[0]),
    .ADR2(DCRemacEnable),
    .O(N_1081)
  );
  defparam G_982.INIT = 8'hCA;
  X_LUT3 G_982 (
    .ADR0(HOST_emac1Sel),
    .ADR1(dcr_emac1Sel),
    .ADR2(DCRemacEnable),
    .O(N_1425)
  );
  defparam G_999.INIT = 16'h22E2;
  X_LUT4 G_999 (
    .ADR0(HOST_WR_DATA[16]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [16]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1442)
  );
  defparam G_1000.INIT = 16'h22E2;
  X_LUT4 G_1000 (
    .ADR0(HOST_WR_DATA[17]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [17]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1443)
  );
  defparam G_1001.INIT = 16'h22E2;
  X_LUT4 G_1001 (
    .ADR0(HOST_WR_DATA[18]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [18]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1444)
  );
  defparam G_1002.INIT = 16'h22E2;
  X_LUT4 G_1002 (
    .ADR0(HOST_WR_DATA[19]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [19]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1445)
  );
  defparam G_1003.INIT = 16'h22E2;
  X_LUT4 G_1003 (
    .ADR0(HOST_WR_DATA[20]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [20]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1446)
  );
  defparam G_1004.INIT = 16'h22E2;
  X_LUT4 G_1004 (
    .ADR0(HOST_WR_DATA[21]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [21]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1447)
  );
  defparam G_1007.INIT = 16'h22E2;
  X_LUT4 G_1007 (
    .ADR0(HOST_WR_DATA[24]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [24]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1450)
  );
  defparam G_1008.INIT = 16'h22E2;
  X_LUT4 G_1008 (
    .ADR0(HOST_WR_DATA[25]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [25]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1451)
  );
  defparam G_1009.INIT = 16'h22E2;
  X_LUT4 G_1009 (
    .ADR0(HOST_WR_DATA[26]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [26]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1452)
  );
  defparam G_1010.INIT = 16'h22E2;
  X_LUT4 G_1010 (
    .ADR0(HOST_WR_DATA[27]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [27]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1453)
  );
  defparam G_1011.INIT = 16'h22E2;
  X_LUT4 G_1011 (
    .ADR0(HOST_WR_DATA[28]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [28]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1454)
  );
  defparam G_1014.INIT = 16'h22E2;
  X_LUT4 G_1014 (
    .ADR0(HOST_WR_DATA[31]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [31]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1457)
  );
  defparam G_1006.INIT = 16'h22E2;
  X_LUT4 G_1006 (
    .ADR0(HOST_WR_DATA[23]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [23]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1449)
  );
  defparam G_850.INIT = 4'h4;
  X_LUT2 G_850 (
    .ADR0(DCRemacEnable),
    .ADR1(HOST_emac1Sel),
    .O(N_1237)
  );
  defparam G_847.INIT = 4'h8;
  X_LUT2 G_847 (
    .ADR0(DCRemacEnable),
    .ADR1(dcr_emac1Sel),
    .O(N_1234)
  );
  X_MUX2 \HOST_RD_DATA_0[28]  (
    .IA(HOST_RD_DATA_0_am_n[28]),
    .IB(HOST_RD_DATA_0_bm_n[28]),
    .O(HOST_RD_DATA[28]),
    .SEL(HOST_RD_DATA15)
  );
  defparam \HOST_RD_DATA_0_bm[28] .INIT = 8'hD8;
  X_LUT3 \HOST_RD_DATA_0_bm[28]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[28]),
    .ADR2(AddrFilRdDe0[28]),
    .O(HOST_RD_DATA_0_bm_n[28])
  );
  defparam \HOST_RD_DATA_0_am[28] .INIT = 8'hD8;
  X_LUT3 \HOST_RD_DATA_0_am[28]  (
    .ADR0(emac1SelReg),
    .ADR1(RdDe1[28]),
    .ADR2(RdDe0[28]),
    .O(HOST_RD_DATA_0_am_n[28])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[18] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[18]  (
    .ADR0(N_1425),
    .ADR1(N_1444),
    .O(HOST_WR_DATAe1[18])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[14] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[14]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[14]),
    .ADR3(HOST_WR_DATA[14]),
    .O(HOST_WR_DATAe0[14])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[18] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[18]  (
    .ADR0(N_1425),
    .ADR1(N_1444),
    .O(HOST_WR_DATAe0[18])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[14] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[14]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[14]),
    .ADR3(HOST_WR_DATA[14]),
    .O(HOST_WR_DATAe1[14])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[8] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[8]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[8]),
    .ADR3(HOST_WR_DATA[8]),
    .O(HOST_WR_DATAe1[8])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[8] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[8]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[8]),
    .ADR3(HOST_WR_DATA[8]),
    .O(HOST_WR_DATAe0[8])
  );
  defparam \HOST_RD_DATA_0[4] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[4]  (
    .ADR0(hostRdD[4]),
    .ADR1(hostAddrFilRdD[4]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[4])
  );
  defparam \hostAddrFilRdD[4] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[4]  (
    .ADR0(AddrFilRdDe0[4]),
    .ADR1(AddrFilRdDe1[4]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[4])
  );
  defparam \hostRdD[4] .INIT = 8'hCA;
  X_LUT3 \hostRdD[4]  (
    .ADR0(RdDe0[4]),
    .ADR1(RdDe1[4]),
    .ADR2(emac1SelReg),
    .O(hostRdD[4])
  );
  defparam \HOST_RD_DATA_0[3] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[3]  (
    .ADR0(hostRdD[3]),
    .ADR1(hostAddrFilRdD[3]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[3])
  );
  defparam \hostAddrFilRdD[3] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[3]  (
    .ADR0(AddrFilRdDe0[3]),
    .ADR1(AddrFilRdDe1[3]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[3])
  );
  defparam \hostRdD[3] .INIT = 8'hCA;
  X_LUT3 \hostRdD[3]  (
    .ADR0(RdDe0[3]),
    .ADR1(RdDe1[3]),
    .ADR2(emac1SelReg),
    .O(hostRdD[3])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[0] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[0]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[0]),
    .ADR3(HOST_WR_DATA[0]),
    .O(HOST_WR_DATAe1[0])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[0] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[0]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[0]),
    .ADR3(HOST_WR_DATA[0]),
    .O(HOST_WR_DATAe0[0])
  );
  defparam \hostAddrFilRdD[29] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[29]  (
    .ADR0(AddrFilRdDe0[29]),
    .ADR1(AddrFilRdDe1[29]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[29])
  );
  defparam \HOST_RD_DATA_0[1] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[1]  (
    .ADR0(hostRdD[1]),
    .ADR1(hostAddrFilRdD[1]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[1])
  );
  defparam \HOST_RD_DATA_0[30] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[30]  (
    .ADR0(hostRdD[30]),
    .ADR1(hostAddrFilRdD[30]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[30])
  );
  defparam \HOST_RD_DATA_0[2] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[2]  (
    .ADR0(hostRdD[2]),
    .ADR1(hostAddrFilRdD[2]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[2])
  );
  defparam \hostAddrFilRdD[2] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[2]  (
    .ADR0(AddrFilRdDe0[2]),
    .ADR1(AddrFilRdDe1[2]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[2])
  );
  defparam \hostRdD[2] .INIT = 8'hCA;
  X_LUT3 \hostRdD[2]  (
    .ADR0(RdDe0[2]),
    .ADR1(RdDe1[2]),
    .ADR2(emac1SelReg),
    .O(hostRdD[2])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[1] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[1]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[1]),
    .ADR3(HOST_WR_DATA[1]),
    .O(HOST_WR_DATAe1[1])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[1] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[1]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[1]),
    .ADR3(HOST_WR_DATA[1]),
    .O(HOST_WR_DATAe0[1])
  );
  defparam \HOST_RD_DATA_0[0] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[0]  (
    .ADR0(hostRdD[0]),
    .ADR1(hostAddrFilRdD[0]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[0])
  );
  defparam \hostAddrFilRdD[0] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[0]  (
    .ADR0(AddrFilRdDe0[0]),
    .ADR1(AddrFilRdDe1[0]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[0])
  );
  defparam \hostRdD[0] .INIT = 8'hCA;
  X_LUT3 \hostRdD[0]  (
    .ADR0(RdDe0[0]),
    .ADR1(RdDe1[0]),
    .ADR2(emac1SelReg),
    .O(hostRdD[0])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[2] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[2]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[2]),
    .ADR3(HOST_WR_DATA[2]),
    .O(HOST_WR_DATAe0[2])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[3] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[3]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[3]),
    .ADR3(HOST_WR_DATA[3]),
    .O(HOST_WR_DATAe0[3])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[2] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[2]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[2]),
    .ADR3(HOST_WR_DATA[2]),
    .O(HOST_WR_DATAe1[2])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[3] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[3]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[3]),
    .ADR3(HOST_WR_DATA[3]),
    .O(HOST_WR_DATAe1[3])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[4] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[4]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[4]),
    .ADR3(HOST_WR_DATA[4]),
    .O(HOST_WR_DATAe0[4])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[5] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[5]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[5]),
    .ADR3(HOST_WR_DATA[5]),
    .O(HOST_WR_DATAe0[5])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[6] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[6]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[6]),
    .ADR3(HOST_WR_DATA[6]),
    .O(HOST_WR_DATAe0[6])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[4] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[4]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[4]),
    .ADR3(HOST_WR_DATA[4]),
    .O(HOST_WR_DATAe1[4])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[5] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[5]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[5]),
    .ADR3(HOST_WR_DATA[5]),
    .O(HOST_WR_DATAe1[5])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[6] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[6]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[6]),
    .ADR3(HOST_WR_DATA[6]),
    .O(HOST_WR_DATAe1[6])
  );
  defparam \hostRdD[6] .INIT = 8'hCA;
  X_LUT3 \hostRdD[6]  (
    .ADR0(RdDe0[6]),
    .ADR1(RdDe1[6]),
    .ADR2(emac1SelReg),
    .O(hostRdD[6])
  );
  defparam \hostAddrFilRdD[6] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[6]  (
    .ADR0(AddrFilRdDe0[6]),
    .ADR1(AddrFilRdDe1[6]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[6])
  );
  defparam \HOST_RD_DATA_0[6] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[6]  (
    .ADR0(hostRdD[6]),
    .ADR1(hostAddrFilRdD[6]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[6])
  );
  defparam \hostRdD[8] .INIT = 8'hCA;
  X_LUT3 \hostRdD[8]  (
    .ADR0(RdDe0[8]),
    .ADR1(RdDe1[8]),
    .ADR2(emac1SelReg),
    .O(hostRdD[8])
  );
  defparam \hostAddrFilRdD[8] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[8]  (
    .ADR0(AddrFilRdDe0[8]),
    .ADR1(AddrFilRdDe1[8]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[8])
  );
  defparam \HOST_RD_DATA_0[8] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[8]  (
    .ADR0(hostRdD[8]),
    .ADR1(hostAddrFilRdD[8]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[8])
  );
  defparam \hostRdD[11] .INIT = 8'hCA;
  X_LUT3 \hostRdD[11]  (
    .ADR0(RdDe0[11]),
    .ADR1(RdDe1[11]),
    .ADR2(emac1SelReg),
    .O(hostRdD[11])
  );
  defparam \hostAddrFilRdD[11] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[11]  (
    .ADR0(AddrFilRdDe0[11]),
    .ADR1(AddrFilRdDe1[11]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[11])
  );
  defparam \HOST_RD_DATA_0[11] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[11]  (
    .ADR0(hostRdD[11]),
    .ADR1(hostAddrFilRdD[11]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[11])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[11] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[11]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[11]),
    .ADR3(HOST_WR_DATA[11]),
    .O(HOST_WR_DATAe0[11])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[11] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[11]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[11]),
    .ADR3(HOST_WR_DATA[11]),
    .O(HOST_WR_DATAe1[11])
  );
  defparam \hostRdD[14] .INIT = 8'hCA;
  X_LUT3 \hostRdD[14]  (
    .ADR0(RdDe0[14]),
    .ADR1(RdDe1[14]),
    .ADR2(emac1SelReg),
    .O(hostRdD[14])
  );
  defparam \hostAddrFilRdD[14] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[14]  (
    .ADR0(AddrFilRdDe0[14]),
    .ADR1(AddrFilRdDe1[14]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[14])
  );
  defparam \HOST_RD_DATA_0[14] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[14]  (
    .ADR0(hostRdD[14]),
    .ADR1(hostAddrFilRdD[14]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[14])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[0] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[0]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_17 ),
    .ADR3(HOST_ADDR[0]),
    .O(HOST_ADDRe0[0])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[0] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[0]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_17 ),
    .ADR3(HOST_ADDR[0]),
    .O(HOST_ADDRe1[0])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[8] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[8]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_33 ),
    .ADR3(HOST_ADDR[8]),
    .O(HOST_ADDRe0[8])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[9] .INIT = 4'h4;
  X_LUT2 \HOST_ADDRe0_0_and2_0_and2[9]  (
    .ADR0(N_1425),
    .ADR1(N_1070),
    .O(HOST_ADDRe0[9])
  );
  defparam HOST_MIIM_SELe0_0_and2_0_and2.INIT = 4'h4;
  X_LUT2 HOST_MIIM_SELe0_0_and2_0_and2 (
    .ADR0(N_1425),
    .ADR1(N_1069),
    .O(HOST_MIIM_SELe0)
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[8] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[8]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_33 ),
    .ADR3(HOST_ADDR[8]),
    .O(HOST_ADDRe1[8])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[9] .INIT = 4'h8;
  X_LUT2 \HOST_ADDRe1_0_and2_0_and2[9]  (
    .ADR0(N_1425),
    .ADR1(N_1070),
    .O(HOST_ADDRe1[9])
  );
  defparam HOST_MIIM_SELe1_0_and2_0_and2.INIT = 4'h8;
  X_LUT2 HOST_MIIM_SELe1_0_and2_0_and2 (
    .ADR0(N_1425),
    .ADR1(N_1069),
    .O(HOST_MIIM_SELe1)
  );
  defparam G_851.INIT = 4'h4;
  X_LUT2 G_851 (
    .ADR0(HOST_MIIM_SEL),
    .ADR1(HOST_ADDR[9]),
    .O(N_1238)
  );
  defparam G_854.INIT = 8'h08;
  X_LUT3 G_854 (
    .ADR0(HOST_OPCODE[1]),
    .ADR1(HOST_ADDR[9]),
    .ADR2(HOST_MIIM_SEL),
    .O(N_1241)
  );
  defparam HOST_AddrFilWrE0_0_0.INIT = 16'h00CA;
  X_LUT4 HOST_AddrFilWrE0_0_0 (
    .ADR0(HOST_AddrFilWrE0_0_0_and2_0_1239_n),
    .ADR1(N_1343),
    .ADR2(DCRemacEnable),
    .ADR3(N_1425),
    .O(HOST_AddrFilWrE0)
  );
  defparam G_968.INIT = 8'h3A;
  X_LUT3 G_968 (
    .ADR0(HOST_MIIM_SEL),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[0] ),
    .ADR2(DCRemacEnable),
    .O(N_1069)
  );
  defparam G_969.INIT = 16'h22E2;
  X_LUT4 G_969 (
    .ADR0(HOST_ADDR[9]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_250 ),
    .ADR3(\DCRbridge1.cntlGen1.N_285 ),
    .O(N_1070)
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[24] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[24]  (
    .ADR0(N_1425),
    .ADR1(N_1450),
    .O(HOST_WR_DATAe1[24])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[25] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[25]  (
    .ADR0(N_1425),
    .ADR1(N_1451),
    .O(HOST_WR_DATAe1[25])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[26] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[26]  (
    .ADR0(N_1425),
    .ADR1(N_1452),
    .O(HOST_WR_DATAe1[26])
  );
  defparam \HOST_OPCODEe1_0_and2_0_and2[1] .INIT = 16'hA280;
  X_LUT4 \HOST_OPCODEe1_0_and2_0_and2[1]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostOpCode[1]),
    .ADR3(HOST_OPCODE[1]),
    .O(HOST_OPCODEe1[1])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[24] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[24]  (
    .ADR0(N_1425),
    .ADR1(N_1450),
    .O(HOST_WR_DATAe0[24])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[25] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[25]  (
    .ADR0(N_1425),
    .ADR1(N_1451),
    .O(HOST_WR_DATAe0[25])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[26] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[26]  (
    .ADR0(N_1425),
    .ADR1(N_1452),
    .O(HOST_WR_DATAe0[26])
  );
  defparam \HOST_OPCODEe0_0_and2_0_and2[1] .INIT = 16'h5140;
  X_LUT4 \HOST_OPCODEe0_0_and2_0_and2[1]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostOpCode[1]),
    .ADR3(HOST_OPCODE[1]),
    .O(HOST_OPCODEe0[1])
  );
  defparam HOST_AddrFilRdE0_0_0.INIT = 16'h00CA;
  X_LUT4 HOST_AddrFilRdE0_0_0 (
    .ADR0(AFcfgRdEn),
    .ADR1(dcr_AddrFilRd),
    .ADR2(DCRemacEnable),
    .ADR3(N_1425),
    .O(HOST_AddrFilRdE0)
  );
  defparam host_AFcamRdE0_0_and2_0.INIT = 16'h00CA;
  X_LUT4 host_AFcamRdE0_0_and2_0 (
    .ADR0(AFcfgCAMrdEn),
    .ADR1(dcr_AFcamRd),
    .ADR2(DCRemacEnable),
    .ADR3(N_1425),
    .O(host_AFcamRdE0)
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[22] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[22]  (
    .ADR0(N_1425),
    .ADR1(N_1448),
    .O(HOST_WR_DATAe1[22])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[22] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[22]  (
    .ADR0(N_1425),
    .ADR1(N_1448),
    .O(HOST_WR_DATAe0[22])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[13] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[13]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[13]),
    .ADR3(HOST_WR_DATA[13]),
    .O(HOST_WR_DATAe0[13])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[13] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[13]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[13]),
    .ADR3(HOST_WR_DATA[13]),
    .O(HOST_WR_DATAe1[13])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[19] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[19]  (
    .ADR0(N_1425),
    .ADR1(N_1445),
    .O(HOST_WR_DATAe1[19])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[19] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[19]  (
    .ADR0(N_1425),
    .ADR1(N_1445),
    .O(HOST_WR_DATAe0[19])
  );
  defparam host_AFcamRdE1_0_and2_0.INIT = 16'hF888;
  X_LUT4 host_AFcamRdE1_0_and2_0 (
    .ADR0(N_1237),
    .ADR1(AFcfgCAMrdEn),
    .ADR2(N_1234),
    .ADR3(dcr_AFcamRd),
    .O(host_AFcamRdE1)
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[23] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[23]  (
    .ADR0(N_1425),
    .ADR1(N_1449),
    .O(HOST_WR_DATAe1[23])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[23] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[23]  (
    .ADR0(N_1425),
    .ADR1(N_1449),
    .O(HOST_WR_DATAe0[23])
  );
  defparam G_1013.INIT = 16'h22E2;
  X_LUT4 G_1013 (
    .ADR0(HOST_WR_DATA[30]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [30]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1456)
  );
  defparam G_1012.INIT = 16'h22E2;
  X_LUT4 G_1012 (
    .ADR0(HOST_WR_DATA[29]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [29]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1455)
  );
  defparam G_1005.INIT = 16'h22E2;
  X_LUT4 G_1005 (
    .ADR0(HOST_WR_DATA[22]),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.dataRegLSW [22]),
    .ADR3(dcr_hostOpCode[0]),
    .O(N_1448)
  );
  defparam HOST_REQe1_0_and2_0_and2.INIT = 4'h8;
  X_LUT2 HOST_REQe1_0_and2_0_and2 (
    .ADR0(N_1425),
    .ADR1(N_1068),
    .O(HOST_REQe1)
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[7] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[7]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_31 ),
    .ADR3(HOST_ADDR[7]),
    .O(HOST_ADDRe1[7])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[6] .INIT = 16'h2A20;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[6]  (
    .ADR0(N_1425),
    .ADR1(\DCRbridge1.cntlGen1.N_29 ),
    .ADR2(DCRemacEnable),
    .ADR3(HOST_ADDR[6]),
    .O(HOST_ADDRe1[6])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[4] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[4]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_25 ),
    .ADR3(HOST_ADDR[4]),
    .O(HOST_ADDRe1[4])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[3] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[3]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_23 ),
    .ADR3(HOST_ADDR[3]),
    .O(HOST_ADDRe1[3])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[2] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[2]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_21 ),
    .ADR3(HOST_ADDR[2]),
    .O(HOST_ADDRe1[2])
  );
  defparam \HOST_ADDRe1_0_and2_0_and2[1] .INIT = 16'h2A08;
  X_LUT4 \HOST_ADDRe1_0_and2_0_and2[1]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_19 ),
    .ADR3(HOST_ADDR[1]),
    .O(HOST_ADDRe1[1])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[16] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[16]  (
    .ADR0(N_1425),
    .ADR1(N_1442),
    .O(HOST_WR_DATAe1[16])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[15] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[15]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[15]),
    .ADR3(HOST_WR_DATA[15]),
    .O(HOST_WR_DATAe1[15])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[12] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[12]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[12]),
    .ADR3(HOST_WR_DATA[12]),
    .O(HOST_WR_DATAe1[12])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[10] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[10]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[10]),
    .ADR3(HOST_WR_DATA[10]),
    .O(HOST_WR_DATAe1[10])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[9] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[9]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[9]),
    .ADR3(HOST_WR_DATA[9]),
    .O(HOST_WR_DATAe1[9])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[7] .INIT = 16'hA280;
  X_LUT4 \HOST_WR_DATAe1_0_and2_0_and2[7]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[7]),
    .ADR3(HOST_WR_DATA[7]),
    .O(HOST_WR_DATAe1[7])
  );
  defparam \HOST_OPCODEe0_0_and2_0_and2[0] .INIT = 4'h4;
  X_LUT2 \HOST_OPCODEe0_0_and2_0_and2[0]  (
    .ADR0(N_1425),
    .ADR1(N_1081),
    .O(HOST_OPCODEe0[0])
  );
  defparam HOST_REQe0_0_and2_0_and2.INIT = 4'h4;
  X_LUT2 HOST_REQe0_0_and2_0_and2 (
    .ADR0(N_1425),
    .ADR1(N_1068),
    .O(HOST_REQe0)
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[7] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[7]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_31 ),
    .ADR3(HOST_ADDR[7]),
    .O(HOST_ADDRe0[7])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[6] .INIT = 16'h1510;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[6]  (
    .ADR0(N_1425),
    .ADR1(\DCRbridge1.cntlGen1.N_29 ),
    .ADR2(DCRemacEnable),
    .ADR3(HOST_ADDR[6]),
    .O(HOST_ADDRe0[6])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[4] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[4]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_25 ),
    .ADR3(HOST_ADDR[4]),
    .O(HOST_ADDRe0[4])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[3] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[3]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_23 ),
    .ADR3(HOST_ADDR[3]),
    .O(HOST_ADDRe0[3])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[2] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[2]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_21 ),
    .ADR3(HOST_ADDR[2]),
    .O(HOST_ADDRe0[2])
  );
  defparam \HOST_ADDRe0_0_and2_0_and2[1] .INIT = 16'h1504;
  X_LUT4 \HOST_ADDRe0_0_and2_0_and2[1]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(\DCRbridge1.cntlGen1.N_19 ),
    .ADR3(HOST_ADDR[1]),
    .O(HOST_ADDRe0[1])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[28] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[28]  (
    .ADR0(N_1425),
    .ADR1(N_1454),
    .O(HOST_WR_DATAe0[28])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[27] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[27]  (
    .ADR0(N_1425),
    .ADR1(N_1453),
    .O(HOST_WR_DATAe0[27])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[21] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[21]  (
    .ADR0(N_1425),
    .ADR1(N_1447),
    .O(HOST_WR_DATAe0[21])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[20] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[20]  (
    .ADR0(N_1425),
    .ADR1(N_1446),
    .O(HOST_WR_DATAe0[20])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[16] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[16]  (
    .ADR0(N_1425),
    .ADR1(N_1442),
    .O(HOST_WR_DATAe0[16])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[15] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[15]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[15]),
    .ADR3(HOST_WR_DATA[15]),
    .O(HOST_WR_DATAe0[15])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[12] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[12]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[12]),
    .ADR3(HOST_WR_DATA[12]),
    .O(HOST_WR_DATAe0[12])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[10] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[10]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[10]),
    .ADR3(HOST_WR_DATA[10]),
    .O(HOST_WR_DATAe0[10])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[9] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[9]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[9]),
    .ADR3(HOST_WR_DATA[9]),
    .O(HOST_WR_DATAe0[9])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[7] .INIT = 16'h5140;
  X_LUT4 \HOST_WR_DATAe0_0_and2_0_and2[7]  (
    .ADR0(N_1425),
    .ADR1(DCRemacEnable),
    .ADR2(dcr_hostWrData[7]),
    .ADR3(HOST_WR_DATA[7]),
    .O(HOST_WR_DATAe0[7])
  );
  defparam \HOST_OPCODEe1_0_and2_0_and2[0] .INIT = 4'h8;
  X_LUT2 \HOST_OPCODEe1_0_and2_0_and2[0]  (
    .ADR0(N_1425),
    .ADR1(N_1081),
    .O(HOST_OPCODEe1[0])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[30] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[30]  (
    .ADR0(N_1425),
    .ADR1(N_1456),
    .O(HOST_WR_DATAe1[30])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[29] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[29]  (
    .ADR0(N_1425),
    .ADR1(N_1455),
    .O(HOST_WR_DATAe1[29])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[28] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[28]  (
    .ADR0(N_1425),
    .ADR1(N_1454),
    .O(HOST_WR_DATAe1[28])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[27] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[27]  (
    .ADR0(N_1425),
    .ADR1(N_1453),
    .O(HOST_WR_DATAe1[27])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[21] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[21]  (
    .ADR0(N_1425),
    .ADR1(N_1447),
    .O(HOST_WR_DATAe1[21])
  );
  defparam \HOST_WR_DATAe1_0_and2_0_and2[20] .INIT = 4'h8;
  X_LUT2 \HOST_WR_DATAe1_0_and2_0_and2[20]  (
    .ADR0(N_1425),
    .ADR1(N_1446),
    .O(HOST_WR_DATAe1[20])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[30] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[30]  (
    .ADR0(N_1425),
    .ADR1(N_1456),
    .O(HOST_WR_DATAe0[30])
  );
  defparam \HOST_WR_DATAe0_0_and2_0_and2[29] .INIT = 4'h4;
  X_LUT2 \HOST_WR_DATAe0_0_and2_0_and2[29]  (
    .ADR0(N_1425),
    .ADR1(N_1455),
    .O(HOST_WR_DATAe0[29])
  );
  defparam \HOST_RD_DATA_0[31] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[31]  (
    .ADR0(hostRdD[31]),
    .ADR1(hostAddrFilRdD[31]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[31])
  );
  defparam \HOST_RD_DATA_0[29] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[29]  (
    .ADR0(hostRdD[29]),
    .ADR1(hostAddrFilRdD[29]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[29])
  );
  defparam \HOST_RD_DATA_0[27] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[27]  (
    .ADR0(hostRdD[27]),
    .ADR1(hostAddrFilRdD[27]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[27])
  );
  defparam \HOST_RD_DATA_0[26] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[26]  (
    .ADR0(hostRdD[26]),
    .ADR1(hostAddrFilRdD[26]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[26])
  );
  defparam \HOST_RD_DATA_0[25] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[25]  (
    .ADR0(hostRdD[25]),
    .ADR1(hostAddrFilRdD[25]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[25])
  );
  defparam \HOST_RD_DATA_0[24] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[24]  (
    .ADR0(hostRdD[24]),
    .ADR1(hostAddrFilRdD[24]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[24])
  );
  defparam \HOST_RD_DATA_0[23] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[23]  (
    .ADR0(hostRdD[23]),
    .ADR1(hostAddrFilRdD[23]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[23])
  );
  defparam \HOST_RD_DATA_0[22] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[22]  (
    .ADR0(hostRdD[22]),
    .ADR1(hostAddrFilRdD[22]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[22])
  );
  defparam \HOST_RD_DATA_0[21] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[21]  (
    .ADR0(hostRdD[21]),
    .ADR1(hostAddrFilRdD[21]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[21])
  );
  defparam \HOST_RD_DATA_0[20] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[20]  (
    .ADR0(hostRdD[20]),
    .ADR1(hostAddrFilRdD[20]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[20])
  );
  defparam \HOST_RD_DATA_0[19] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[19]  (
    .ADR0(hostRdD[19]),
    .ADR1(hostAddrFilRdD[19]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[19])
  );
  defparam \HOST_RD_DATA_0[18] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[18]  (
    .ADR0(hostRdD[18]),
    .ADR1(hostAddrFilRdD[18]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[18])
  );
  defparam \HOST_RD_DATA_0[17] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[17]  (
    .ADR0(hostRdD[17]),
    .ADR1(hostAddrFilRdD[17]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[17])
  );
  defparam \HOST_RD_DATA_0[16] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[16]  (
    .ADR0(hostRdD[16]),
    .ADR1(hostAddrFilRdD[16]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[16])
  );
  defparam \HOST_RD_DATA_0[15] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[15]  (
    .ADR0(hostRdD[15]),
    .ADR1(hostAddrFilRdD[15]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[15])
  );
  defparam \HOST_RD_DATA_0[13] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[13]  (
    .ADR0(hostRdD[13]),
    .ADR1(hostAddrFilRdD[13]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[13])
  );
  defparam \HOST_RD_DATA_0[12] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[12]  (
    .ADR0(hostRdD[12]),
    .ADR1(hostAddrFilRdD[12]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[12])
  );
  defparam \HOST_RD_DATA_0[10] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[10]  (
    .ADR0(hostRdD[10]),
    .ADR1(hostAddrFilRdD[10]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[10])
  );
  defparam \HOST_RD_DATA_0[9] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[9]  (
    .ADR0(hostRdD[9]),
    .ADR1(hostAddrFilRdD[9]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[9])
  );
  defparam \HOST_RD_DATA_0[7] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[7]  (
    .ADR0(hostRdD[7]),
    .ADR1(hostAddrFilRdD[7]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[7])
  );
  defparam \HOST_RD_DATA_0[5] .INIT = 8'hCA;
  X_LUT3 \HOST_RD_DATA_0[5]  (
    .ADR0(hostRdD[5]),
    .ADR1(hostAddrFilRdD[5]),
    .ADR2(HOST_RD_DATA15),
    .O(HOST_RD_DATA[5])
  );
  defparam \hostAddrFilRdD[31] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[31]  (
    .ADR0(AddrFilRdDe0[31]),
    .ADR1(AddrFilRdDe1[31]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[31])
  );
  defparam \hostAddrFilRdD[30] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[30]  (
    .ADR0(AddrFilRdDe0[30]),
    .ADR1(AddrFilRdDe1[30]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[30])
  );
  defparam \hostAddrFilRdD[28] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[28]  (
    .ADR0(AddrFilRdDe0[28]),
    .ADR1(AddrFilRdDe1[28]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[28])
  );
  defparam \hostAddrFilRdD[27] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[27]  (
    .ADR0(AddrFilRdDe0[27]),
    .ADR1(AddrFilRdDe1[27]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[27])
  );
  defparam \hostAddrFilRdD[26] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[26]  (
    .ADR0(AddrFilRdDe0[26]),
    .ADR1(AddrFilRdDe1[26]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[26])
  );
  defparam \hostAddrFilRdD[25] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[25]  (
    .ADR0(AddrFilRdDe0[25]),
    .ADR1(AddrFilRdDe1[25]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[25])
  );
  defparam \hostAddrFilRdD[24] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[24]  (
    .ADR0(AddrFilRdDe0[24]),
    .ADR1(AddrFilRdDe1[24]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[24])
  );
  defparam \hostAddrFilRdD[23] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[23]  (
    .ADR0(AddrFilRdDe0[23]),
    .ADR1(AddrFilRdDe1[23]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[23])
  );
  defparam \hostAddrFilRdD[22] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[22]  (
    .ADR0(AddrFilRdDe0[22]),
    .ADR1(AddrFilRdDe1[22]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[22])
  );
  defparam \hostAddrFilRdD[21] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[21]  (
    .ADR0(AddrFilRdDe0[21]),
    .ADR1(AddrFilRdDe1[21]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[21])
  );
  defparam \hostAddrFilRdD[20] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[20]  (
    .ADR0(AddrFilRdDe0[20]),
    .ADR1(AddrFilRdDe1[20]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[20])
  );
  defparam \hostAddrFilRdD[19] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[19]  (
    .ADR0(AddrFilRdDe0[19]),
    .ADR1(AddrFilRdDe1[19]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[19])
  );
  defparam \hostAddrFilRdD[18] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[18]  (
    .ADR0(AddrFilRdDe0[18]),
    .ADR1(AddrFilRdDe1[18]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[18])
  );
  defparam \hostAddrFilRdD[17] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[17]  (
    .ADR0(AddrFilRdDe0[17]),
    .ADR1(AddrFilRdDe1[17]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[17])
  );
  defparam \hostAddrFilRdD[16] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[16]  (
    .ADR0(AddrFilRdDe0[16]),
    .ADR1(AddrFilRdDe1[16]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[16])
  );
  defparam \hostAddrFilRdD[15] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[15]  (
    .ADR0(AddrFilRdDe0[15]),
    .ADR1(AddrFilRdDe1[15]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[15])
  );
  defparam \hostAddrFilRdD[13] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[13]  (
    .ADR0(AddrFilRdDe0[13]),
    .ADR1(AddrFilRdDe1[13]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[13])
  );
  defparam \hostAddrFilRdD[12] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[12]  (
    .ADR0(AddrFilRdDe0[12]),
    .ADR1(AddrFilRdDe1[12]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[12])
  );
  defparam \hostAddrFilRdD[10] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[10]  (
    .ADR0(AddrFilRdDe0[10]),
    .ADR1(AddrFilRdDe1[10]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[10])
  );
  defparam \hostAddrFilRdD[9] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[9]  (
    .ADR0(AddrFilRdDe0[9]),
    .ADR1(AddrFilRdDe1[9]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[9])
  );
  defparam \hostAddrFilRdD[7] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[7]  (
    .ADR0(AddrFilRdDe0[7]),
    .ADR1(AddrFilRdDe1[7]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[7])
  );
  defparam \hostAddrFilRdD[5] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[5]  (
    .ADR0(AddrFilRdDe0[5]),
    .ADR1(AddrFilRdDe1[5]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[5])
  );
  defparam \hostAddrFilRdD[1] .INIT = 8'hCA;
  X_LUT3 \hostAddrFilRdD[1]  (
    .ADR0(AddrFilRdDe0[1]),
    .ADR1(AddrFilRdDe1[1]),
    .ADR2(emac1SelReg),
    .O(hostAddrFilRdD[1])
  );
  defparam \hostRdD[31] .INIT = 8'hCA;
  X_LUT3 \hostRdD[31]  (
    .ADR0(RdDe0[31]),
    .ADR1(RdDe1[31]),
    .ADR2(emac1SelReg),
    .O(hostRdD[31])
  );
  defparam \hostRdD[30] .INIT = 8'hCA;
  X_LUT3 \hostRdD[30]  (
    .ADR0(RdDe0[30]),
    .ADR1(RdDe1[30]),
    .ADR2(emac1SelReg),
    .O(hostRdD[30])
  );
  defparam \hostRdD[29] .INIT = 8'hCA;
  X_LUT3 \hostRdD[29]  (
    .ADR0(RdDe0[29]),
    .ADR1(RdDe1[29]),
    .ADR2(emac1SelReg),
    .O(hostRdD[29])
  );
  defparam \hostRdD[28] .INIT = 8'hCA;
  X_LUT3 \hostRdD[28]  (
    .ADR0(RdDe0[28]),
    .ADR1(RdDe1[28]),
    .ADR2(emac1SelReg),
    .O(hostRdD[28])
  );
  defparam \hostRdD[27] .INIT = 8'hCA;
  X_LUT3 \hostRdD[27]  (
    .ADR0(RdDe0[27]),
    .ADR1(RdDe1[27]),
    .ADR2(emac1SelReg),
    .O(hostRdD[27])
  );
  defparam \hostRdD[26] .INIT = 8'hCA;
  X_LUT3 \hostRdD[26]  (
    .ADR0(RdDe0[26]),
    .ADR1(RdDe1[26]),
    .ADR2(emac1SelReg),
    .O(hostRdD[26])
  );
  defparam \hostRdD[25] .INIT = 8'hCA;
  X_LUT3 \hostRdD[25]  (
    .ADR0(RdDe0[25]),
    .ADR1(RdDe1[25]),
    .ADR2(emac1SelReg),
    .O(hostRdD[25])
  );
  defparam \hostRdD[24] .INIT = 8'hCA;
  X_LUT3 \hostRdD[24]  (
    .ADR0(RdDe0[24]),
    .ADR1(RdDe1[24]),
    .ADR2(emac1SelReg),
    .O(hostRdD[24])
  );
  defparam \hostRdD[23] .INIT = 8'hCA;
  X_LUT3 \hostRdD[23]  (
    .ADR0(RdDe0[23]),
    .ADR1(RdDe1[23]),
    .ADR2(emac1SelReg),
    .O(hostRdD[23])
  );
  defparam \hostRdD[22] .INIT = 8'hCA;
  X_LUT3 \hostRdD[22]  (
    .ADR0(RdDe0[22]),
    .ADR1(RdDe1[22]),
    .ADR2(emac1SelReg),
    .O(hostRdD[22])
  );
  defparam \hostRdD[21] .INIT = 8'hCA;
  X_LUT3 \hostRdD[21]  (
    .ADR0(RdDe0[21]),
    .ADR1(RdDe1[21]),
    .ADR2(emac1SelReg),
    .O(hostRdD[21])
  );
  defparam \hostRdD[20] .INIT = 8'hCA;
  X_LUT3 \hostRdD[20]  (
    .ADR0(RdDe0[20]),
    .ADR1(RdDe1[20]),
    .ADR2(emac1SelReg),
    .O(hostRdD[20])
  );
  defparam \hostRdD[19] .INIT = 8'hCA;
  X_LUT3 \hostRdD[19]  (
    .ADR0(RdDe0[19]),
    .ADR1(RdDe1[19]),
    .ADR2(emac1SelReg),
    .O(hostRdD[19])
  );
  defparam \hostRdD[18] .INIT = 8'hCA;
  X_LUT3 \hostRdD[18]  (
    .ADR0(RdDe0[18]),
    .ADR1(RdDe1[18]),
    .ADR2(emac1SelReg),
    .O(hostRdD[18])
  );
  defparam \hostRdD[17] .INIT = 8'hCA;
  X_LUT3 \hostRdD[17]  (
    .ADR0(RdDe0[17]),
    .ADR1(RdDe1[17]),
    .ADR2(emac1SelReg),
    .O(hostRdD[17])
  );
  defparam \hostRdD[16] .INIT = 8'hCA;
  X_LUT3 \hostRdD[16]  (
    .ADR0(RdDe0[16]),
    .ADR1(RdDe1[16]),
    .ADR2(emac1SelReg),
    .O(hostRdD[16])
  );
  defparam \hostRdD[15] .INIT = 8'hCA;
  X_LUT3 \hostRdD[15]  (
    .ADR0(RdDe0[15]),
    .ADR1(RdDe1[15]),
    .ADR2(emac1SelReg),
    .O(hostRdD[15])
  );
  defparam \hostRdD[13] .INIT = 8'hCA;
  X_LUT3 \hostRdD[13]  (
    .ADR0(RdDe0[13]),
    .ADR1(RdDe1[13]),
    .ADR2(emac1SelReg),
    .O(hostRdD[13])
  );
  defparam \hostRdD[12] .INIT = 8'hCA;
  X_LUT3 \hostRdD[12]  (
    .ADR0(RdDe0[12]),
    .ADR1(RdDe1[12]),
    .ADR2(emac1SelReg),
    .O(hostRdD[12])
  );
  defparam \hostRdD[10] .INIT = 8'hCA;
  X_LUT3 \hostRdD[10]  (
    .ADR0(RdDe0[10]),
    .ADR1(RdDe1[10]),
    .ADR2(emac1SelReg),
    .O(hostRdD[10])
  );
  defparam \hostRdD[9] .INIT = 8'hCA;
  X_LUT3 \hostRdD[9]  (
    .ADR0(RdDe0[9]),
    .ADR1(RdDe1[9]),
    .ADR2(emac1SelReg),
    .O(hostRdD[9])
  );
  defparam \hostRdD[7] .INIT = 8'hCA;
  X_LUT3 \hostRdD[7]  (
    .ADR0(RdDe0[7]),
    .ADR1(RdDe1[7]),
    .ADR2(emac1SelReg),
    .O(hostRdD[7])
  );
  defparam \hostRdD[5] .INIT = 8'hCA;
  X_LUT3 \hostRdD[5]  (
    .ADR0(RdDe0[5]),
    .ADR1(RdDe1[5]),
    .ADR2(emac1SelReg),
    .O(hostRdD[5])
  );
  defparam \hostRdD[1] .INIT = 8'hCA;
  X_LUT3 \hostRdD[1]  (
    .ADR0(RdDe0[1]),
    .ADR1(RdDe1[1]),
    .ADR2(emac1SelReg),
    .O(hostRdD[1])
  );
  defparam HOST_MIIM_RDY_17.INIT = 8'hCA;
  X_LUT3 HOST_MIIM_RDY_17 (
    .ADR0(HOST_MIIM_RDYe0),
    .ADR1(HOST_MIIM_RDYe1),
    .ADR2(emac1SelReg),
    .O(NlwRenamedSig_OI_HOST_MIIM_RDY)
  );
  defparam G_956.INIT = 8'hE8;
  X_LUT3 G_956 (
    .ADR0(HOST_ADDR[4]),
    .ADR1(HOST_ADDR[5]),
    .ADR2(HOST_ADDR[6]),
    .O(N_1057)
  );
  defparam StatsRdEn_0_and2_0_and2.INIT = 8'h40;
  X_LUT3 StatsRdEn_0_and2_0_and2 (
    .ADR0(N_1057),
    .ADR1(N_1660_6),
    .ADR2(N_1270),
    .O(StatsRdEn)
  );
  defparam MIIMrdEn_0_and2_0_and2.INIT = 16'h2000;
  X_LUT4 MIIMrdEn_0_and2_0_and2 (
    .ADR0(N_1270),
    .ADR1(HOST_OPCODE[0]),
    .ADR2(HOST_OPCODE[1]),
    .ADR3(HOST_MIIM_SEL),
    .O(MIIMrdEn)
  );
  defparam G_955.INIT = 16'h0008;
  X_LUT4 G_955 (
    .ADR0(AFcfgRdEn),
    .ADR1(G_955_1212_n),
    .ADR2(HOST_ADDR[0]),
    .ADR3(HOST_ADDR[1]),
    .O(AFcfgCAMrdEn)
  );
  defparam G_855.INIT = 16'h0008;
  X_LUT4 G_855 (
    .ADR0(HOST_ADDR[7]),
    .ADR1(HOST_ADDR[8]),
    .ADR2(HOST_ADDR[5]),
    .ADR3(HOST_ADDR[6]),
    .O(N_1242)
  );
  defparam HOST_AddrFilWrE1_0_0_and2_0.INIT = 16'h0080;
  X_LUT4 HOST_AddrFilWrE1_0_0_and2_0 (
    .ADR0(N_1238),
    .ADR1(N_1242),
    .ADR2(N_1237),
    .ADR3(HOST_OPCODE[1]),
    .O(N_1129)
  );
  defparam configRdEn_0_0_and2_0_1161.INIT = 8'h04;
  X_LUT3 configRdEn_0_0_and2_0_1161 (
    .ADR0(HOST_ADDR[7]),
    .ADR1(HOST_ADDR[6]),
    .ADR2(DCRemacEnable),
    .O(configRdEn_0_0_and2_0_1161_n)
  );
  defparam StatsRdEn_0_and2_0_and2_1169.INIT = 16'h0001;
  X_LUT4 StatsRdEn_0_and2_0_and2_1169 (
    .ADR0(HOST_ADDR[7]),
    .ADR1(HOST_MIIM_SEL),
    .ADR2(HOST_ADDR[8]),
    .ADR3(HOST_ADDR[9]),
    .O(N_1660_6)
  );
  defparam G_955_1212.INIT = 8'h40;
  X_LUT3 G_955_1212 (
    .ADR0(HOST_ADDR[4]),
    .ADR1(HOST_ADDR[2]),
    .ADR2(HOST_ADDR[3]),
    .O(G_955_1212_n)
  );
  defparam HOST_AddrFilWrE0_0_0_and2_0_1239.INIT = 8'h40;
  X_LUT3 HOST_AddrFilWrE0_0_0_and2_0_1239 (
    .ADR0(HOST_OPCODE[1]),
    .ADR1(N_1238),
    .ADR2(N_1242),
    .O(HOST_AddrFilWrE0_0_0_and2_0_1239_n)
  );
  defparam G_1301_2.INIT = 4'h4;
  X_LUT2 G_1301_2 (
    .ADR0(DCRemacEnable),
    .ADR1(HOST_REQ),
    .O(N_1270)
  );
  defparam G_1270_2.INIT = 16'h2A22;
  X_LUT4 G_1270_2 (
    .ADR0(\DCRbridge1.cntlReg[9] ),
    .ADR1(\DCRbridge1.cntlReg[8] ),
    .ADR2(\DCRbridge1.cntlReg[7] ),
    .ADR3(\DCRbridge1.cntlReg[6] ),
    .O(N_1628_2)
  );
  defparam G_1270_3.INIT = 4'h1;
  X_LUT2 G_1270_3 (
    .ADR0(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [1]),
    .O(N_1628_3)
  );
  defparam G_1271_4.INIT = 4'h8;
  X_LUT2 G_1271_4 (
    .ADR0(\DCRbridge1.cntlReg[4] ),
    .ADR1(\DCRbridge1.cntlReg[2] ),
    .O(N_1630_4)
  );
  defparam G_1271_6.INIT = 16'h0200;
  X_LUT4 G_1271_6 (
    .ADR0(\DCRbridge1.cntlReg[9] ),
    .ADR1(\DCRbridge1.cntlReg[6] ),
    .ADR2(\DCRbridge1.cntlReg[3] ),
    .ADR3(\DCRbridge1.cntlReg[7] ),
    .O(N_1630_6)
  );
  defparam G_1271_7.INIT = 16'h8000;
  X_LUT4 G_1271_7 (
    .ADR0(\DCRbridge1.cntlReg[8] ),
    .ADR1(\DCRbridge1.cntlReg[5] ),
    .ADR2(\DCRbridge1.cntlReg[2] ),
    .ADR3(\DCRbridge1.cntlReg[4] ),
    .O(N_1630_7)
  );
  defparam G_1273_3.INIT = 4'h4;
  X_LUT2 G_1273_3 (
    .ADR0(\DCRbridge1.cntlReg[3] ),
    .ADR1(\DCRbridge1.cntlReg[5] ),
    .O(N_1632_3)
  );
  defparam G_1273_6.INIT = 16'h4000;
  X_LUT4 G_1273_6 (
    .ADR0(\DCRbridge1.cntlReg[6] ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[0] ),
    .ADR2(\DCRbridge1.cntlReg[7] ),
    .ADR3(\DCRbridge1.cntlReg[9] ),
    .O(N_1632_6)
  );
  defparam G_1273_9.INIT = 16'h8000;
  X_LUT4 G_1273_9 (
    .ADR0(N_1632_6),
    .ADR1(N_1632_3),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .ADR3(\DCRbridge1.cntlReg[8] ),
    .O(N_1632_9)
  );
  defparam G_1274_1.INIT = 4'h2;
  X_LUT2 G_1274_1 (
    .ADR0(\DCRbridge1.cntlGen1.N_226 ),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .O(N_1633_1)
  );
  defparam G_1281_1.INIT = 4'h2;
  X_LUT2 G_1281_1 (
    .ADR0(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .O(N_1634_1)
  );
  defparam G_1282_1.INIT = 4'h2;
  X_LUT2 G_1282_1 (
    .ADR0(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .O(N_1635_1)
  );
  defparam G_1283_3.INIT = 4'h4;
  X_LUT2 G_1283_3 (
    .ADR0(\DCRbridge1.cntlReg[15] ),
    .ADR1(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .O(N_1629_1)
  );
  defparam G_1283_4.INIT = 16'h0001;
  X_LUT4 G_1283_4 (
    .ADR0(\DCRbridge1.cntlReg[7] ),
    .ADR1(\DCRbridge1.cntlGen1.N_220 ),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .ADR3(\DCRbridge1.cntlReg[8] ),
    .O(N_1642_4)
  );
  defparam emac1SelReg_18.INIT = 1'b0;
  X_SFF emac1SelReg_18 (
    .CLK(dcrClk),
    .I(N_1425),
    .O(emac1SelReg),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  X_BUF \G_1268/LUT2_L_BUF  (
    .I(\G_1268/O ),
    .O(G_1268_n)
  );
  defparam G_1268.INIT = 4'h8;
  X_LUT2 G_1268 (
    .ADR0(\DCRbridge1.dcrRdEn_ack ),
    .ADR1(\DCRbridge1.dcrAckGen.currentState [0]),
    .O(\G_1268/O )
  );
  X_BUF \G_1267/LUT4_L_BUF  (
    .I(\G_1267/O ),
    .O(G_1267_n)
  );
  defparam G_1267.INIT = 16'hEEFE;
  X_LUT4 G_1267 (
    .ADR0(\DCRbridge1.dcrAckGen.currentState_h.currentState [3]),
    .ADR1(\DCRbridge1.dcrAckGen.currentState_h.currentState [4]),
    .ADR2(currentState_ns_0_and2_0_1255_n),
    .ADR3(\DCRbridge1.dcrWrEn_ack ),
    .O(\G_1267/O )
  );
  X_BUF \G_1266/LUT3_L_BUF  (
    .I(\G_1266/O ),
    .O(G_1266_n)
  );
  defparam G_1266.INIT = 8'h08;
  X_LUT3 G_1266 (
    .ADR0(\DCRbridge1.dcrWrEn_ack ),
    .ADR1(\DCRbridge1.dcrAckGen.currentState [0]),
    .ADR2(\DCRbridge1.dcrRdEn_ack ),
    .O(\G_1266/O )
  );
  X_BUF \G_1270/LUT2_L_BUF  (
    .I(\G_1270/O ),
    .O(G_1270_n)
  );
  defparam G_1270.INIT = 4'h8;
  X_LUT2 G_1270 (
    .ADR0(N_1629_4),
    .ADR1(N_1628_3),
    .O(\G_1270/O )
  );
  X_BUF \G_1269/LUT2_L_BUF  (
    .I(\G_1269/O ),
    .O(G_1269_n)
  );
  defparam G_1269.INIT = 4'h8;
  X_LUT2 G_1269 (
    .ADR0(N_1628_4),
    .ADR1(N_1628_3),
    .O(\G_1269/O )
  );
  X_BUF \G_1273/LUT4_L_BUF  (
    .I(\G_1273/O ),
    .O(G_1273_n)
  );
  defparam G_1273.INIT = 16'h8000;
  X_LUT4 G_1273 (
    .ADR0(N_1632_9),
    .ADR1(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlReg[2] ),
    .O(\G_1273/O )
  );
  X_BUF \G_1272/LUT4_L_BUF  (
    .I(\G_1272/O ),
    .O(G_1272_n)
  );
  defparam G_1272.INIT = 16'hFAEA;
  X_LUT4 G_1272 (
    .ADR0(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_28 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[4] ),
    .ADR2(NlwRenamedSig_OI_HOST_MIIM_RDY),
    .ADR3(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[2] ),
    .O(\G_1272/O )
  );
  X_BUF \G_1271/LUT4_L_BUF  (
    .I(\G_1271/O ),
    .O(G_1271_n)
  );
  defparam G_1271.INIT = 16'h8000;
  X_LUT4 G_1271 (
    .ADR0(N_1630_7),
    .ADR1(N_1630_6),
    .ADR2(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[0] ),
    .ADR3(N_1629_1),
    .O(\G_1271/O )
  );
  X_BUF \G_1274/LUT4_L_BUF  (
    .I(\G_1274/O ),
    .O(G_1274_n)
  );
  defparam G_1274.INIT = 16'h0080;
  X_LUT4 G_1274 (
    .ADR0(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .ADR1(N_1633_1),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .ADR3(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .O(\G_1274/O )
  );
  X_BUF \G_1276/LUT4_L_BUF  (
    .I(\G_1276/O ),
    .O(G_1276_n)
  );
  defparam G_1276.INIT = 16'h0040;
  X_LUT4 G_1276 (
    .ADR0(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .ADR1(N_1635_1),
    .ADR2(\DCRbridge1.cntlGen1.configRdReg ),
    .ADR3(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .O(\G_1276/O )
  );
  X_BUF \G_1275/LUT4_L_BUF  (
    .I(\G_1275/O ),
    .O(G_1275_n)
  );
  defparam G_1275.INIT = 16'h0040;
  X_LUT4 G_1275 (
    .ADR0(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .ADR1(N_1634_1),
    .ADR2(\DCRbridge1.cntlGen1.configWrReg ),
    .ADR3(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .O(\G_1275/O )
  );
  X_BUF \G_1277/LUT4_L_BUF  (
    .I(\G_1277/O ),
    .O(G_1277_n)
  );
  defparam G_1277.INIT = 16'h4000;
  X_LUT4 G_1277 (
    .ADR0(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .ADR2(\DCRbridge1.cntlGen1.StatsRdReg ),
    .ADR3(\DCRbridge1.cntlGen1.StatsRcntl1.currentState_h.currentState [0]),
    .O(\G_1277/O )
  );
  X_BUF \G_1280/LUT4_L_BUF  (
    .I(\G_1280/O ),
    .O(G_1280_n)
  );
  defparam G_1280.INIT = 16'hA280;
  X_LUT4 G_1280 (
    .ADR0(\DCRbridge1.cntlGen1.MIIMrwCntl1.currentState_h.currentState[1] ),
    .ADR1(emac1SelReg),
    .ADR2(HOST_MIIM_RDYe1),
    .ADR3(HOST_MIIM_RDYe0),
    .O(\G_1280/O )
  );
  X_BUF \G_1279/LUT4_L_BUF  (
    .I(\G_1279/O ),
    .O(G_1279_n)
  );
  defparam G_1279.INIT = 16'hEFEE;
  X_LUT4 G_1279 (
    .ADR0(\DCRbridge1.MIIMwrDone ),
    .ADR1(dRegLSWwe_miim),
    .ADR2(\DCRbridge1.cntlGen1.MIIMwrR ),
    .ADR3(\DCRbridge1.cntlGen1.MIIMrwCntl1.N_34 ),
    .O(\G_1279/O )
  );
  X_BUF \G_1278/LUT4_L_BUF  (
    .I(\G_1278/O ),
    .O(G_1278_n)
  );
  defparam G_1278.INIT = 16'hA280;
  X_LUT4 G_1278 (
    .ADR0(\DCRbridge1.cntlGen1.MIIMrwCntl1.currentState_h.currentState[3] ),
    .ADR1(emac1SelReg),
    .ADR2(HOST_MIIM_RDYe1),
    .ADR3(HOST_MIIM_RDYe0),
    .O(\G_1278/O )
  );
  X_BUF \G_1282/LUT4_L_BUF  (
    .I(\G_1282/O ),
    .O(G_1282_n)
  );
  defparam G_1282.INIT = 16'h0400;
  X_LUT4 G_1282 (
    .ADR0(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .ADR1(N_1635_1),
    .ADR2(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.AddrFilRdReg ),
    .O(\G_1282/O )
  );
  X_BUF \G_1281/LUT4_L_BUF  (
    .I(\G_1281/O ),
    .O(G_1281_n)
  );
  defparam G_1281.INIT = 16'h0400;
  X_LUT4 G_1281 (
    .ADR0(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .ADR1(N_1634_1),
    .ADR2(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.AddrFilWrReg ),
    .O(\G_1281/O )
  );
  X_BUF \G_1283/LUT3_L_BUF  (
    .I(\G_1283/O ),
    .O(G_1283_n)
  );
  defparam G_1283.INIT = 8'h20;
  X_LUT3 G_1283 (
    .ADR0(N_1642_4),
    .ADR1(\DCRbridge1.cntlGen1.Req_Stats ),
    .ADR2(N_1629_1),
    .O(\G_1283/O )
  );
  X_BUF \G_1299/LUT4_L_BUF  (
    .I(\G_1299/O ),
    .O(G_1299_n)
  );
  defparam G_1299.INIT = 16'h5140;
  X_LUT4 G_1299 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [20]),
    .ADR3(\DCRbridge1.dataRegMSW [20]),
    .O(\G_1299/O )
  );
  X_BUF \G_1298/LUT4_L_BUF  (
    .I(\G_1298/O ),
    .O(G_1298_n)
  );
  defparam G_1298.INIT = 16'h5140;
  X_LUT4 G_1298 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [19]),
    .ADR3(\DCRbridge1.dataRegMSW [19]),
    .O(\G_1298/O )
  );
  X_BUF \G_1297/LUT4_L_BUF  (
    .I(\G_1297/O ),
    .O(G_1297_n)
  );
  defparam G_1297.INIT = 16'h5140;
  X_LUT4 G_1297 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [18]),
    .ADR3(\DCRbridge1.dataRegMSW [18]),
    .O(\G_1297/O )
  );
  X_BUF \G_1296/LUT4_L_BUF  (
    .I(\G_1296/O ),
    .O(G_1296_n)
  );
  defparam G_1296.INIT = 16'h5140;
  X_LUT4 G_1296 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [17]),
    .ADR3(\DCRbridge1.dataRegMSW [17]),
    .O(\G_1296/O )
  );
  X_BUF \G_1295/LUT4_L_BUF  (
    .I(\G_1295/O ),
    .O(G_1295_n)
  );
  defparam G_1295.INIT = 16'h5140;
  X_LUT4 G_1295 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [16]),
    .ADR3(\DCRbridge1.dataRegMSW [16]),
    .O(\G_1295/O )
  );
  X_BUF \G_1294/LUT4_L_BUF  (
    .I(\G_1294/O ),
    .O(G_1294_n)
  );
  defparam G_1294.INIT = 16'h5140;
  X_LUT4 G_1294 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [31]),
    .ADR3(\DCRbridge1.dataRegMSW [31]),
    .O(\G_1294/O )
  );
  X_BUF \G_1293/LUT4_L_BUF  (
    .I(\G_1293/O ),
    .O(G_1293_n)
  );
  defparam G_1293.INIT = 16'h5140;
  X_LUT4 G_1293 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [30]),
    .ADR3(\DCRbridge1.dataRegMSW [30]),
    .O(\G_1293/O )
  );
  X_BUF \G_1292/LUT4_L_BUF  (
    .I(\G_1292/O ),
    .O(G_1292_n)
  );
  defparam G_1292.INIT = 16'h5140;
  X_LUT4 G_1292 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [29]),
    .ADR3(\DCRbridge1.dataRegMSW [29]),
    .O(\G_1292/O )
  );
  X_BUF \G_1291/LUT4_L_BUF  (
    .I(\G_1291/O ),
    .O(G_1291_n)
  );
  defparam G_1291.INIT = 16'h5140;
  X_LUT4 G_1291 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [28]),
    .ADR3(\DCRbridge1.dataRegMSW [28]),
    .O(\G_1291/O )
  );
  X_BUF \G_1290/LUT4_L_BUF  (
    .I(\G_1290/O ),
    .O(G_1290_n)
  );
  defparam G_1290.INIT = 16'h5140;
  X_LUT4 G_1290 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [27]),
    .ADR3(\DCRbridge1.dataRegMSW [27]),
    .O(\G_1290/O )
  );
  X_BUF \G_1289/LUT4_L_BUF  (
    .I(\G_1289/O ),
    .O(G_1289_n)
  );
  defparam G_1289.INIT = 16'h5140;
  X_LUT4 G_1289 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [26]),
    .ADR3(\DCRbridge1.dataRegMSW [26]),
    .O(\G_1289/O )
  );
  X_BUF \G_1288/LUT4_L_BUF  (
    .I(\G_1288/O ),
    .O(G_1288_n)
  );
  defparam G_1288.INIT = 16'h5140;
  X_LUT4 G_1288 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [25]),
    .ADR3(\DCRbridge1.dataRegMSW [25]),
    .O(\G_1288/O )
  );
  X_BUF \G_1287/LUT4_L_BUF  (
    .I(\G_1287/O ),
    .O(G_1287_n)
  );
  defparam G_1287.INIT = 16'h5140;
  X_LUT4 G_1287 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [24]),
    .ADR3(\DCRbridge1.dataRegMSW [24]),
    .O(\G_1287/O )
  );
  X_BUF \G_1286/LUT4_L_BUF  (
    .I(\G_1286/O ),
    .O(G_1286_n)
  );
  defparam G_1286.INIT = 16'h5140;
  X_LUT4 G_1286 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [23]),
    .ADR3(\DCRbridge1.dataRegMSW [23]),
    .O(\G_1286/O )
  );
  X_BUF \G_1285/LUT4_L_BUF  (
    .I(\G_1285/O ),
    .O(G_1285_n)
  );
  defparam G_1285.INIT = 16'h5140;
  X_LUT4 G_1285 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [22]),
    .ADR3(\DCRbridge1.dataRegMSW [22]),
    .O(\G_1285/O )
  );
  X_BUF \G_1284/LUT4_L_BUF  (
    .I(\G_1284/O ),
    .O(G_1284_n)
  );
  defparam G_1284.INIT = 16'h5140;
  X_LUT4 G_1284 (
    .ADR0(\DCRbridge1.cntlRegRdEn ),
    .ADR1(\DCRbridge1.dataRegLSWrdEn ),
    .ADR2(\DCRbridge1.dataRegLSW [21]),
    .ADR3(\DCRbridge1.dataRegMSW [21]),
    .O(\G_1284/O )
  );
  X_BUF \G_1302/LUT4_L_BUF  (
    .I(\G_1302/O ),
    .O(G_1302_n)
  );
  defparam G_1302.INIT = 16'h1000;
  X_LUT4 G_1302 (
    .ADR0(MIIMrdEn),
    .ADR1(StatsRdEn),
    .ADR2(configRdEn),
    .ADR3(\emacRegRdSel1.currentState[0] ),
    .O(\G_1302/O )
  );
  X_BUF \G_1301/LUT4_L_BUF  (
    .I(\G_1301/O ),
    .O(G_1301_n)
  );
  defparam G_1301.INIT = 16'h0800;
  X_LUT4 G_1301 (
    .ADR0(N_1660_6),
    .ADR1(N_1270),
    .ADR2(N_1057),
    .ADR3(\emacRegRdSel1.currentState[0] ),
    .O(\G_1301/O )
  );
  X_BUF \G_1300/LUT4_L_BUF  (
    .I(\G_1300/O ),
    .O(G_1300_n)
  );
  defparam G_1300.INIT = 16'hA280;
  X_LUT4 G_1300 (
    .ADR0(\emacRegRdSel1.currentState[6] ),
    .ADR1(emac1SelReg),
    .ADR2(HOST_MIIM_RDYe1),
    .ADR3(HOST_MIIM_RDYe0),
    .O(\G_1300/O )
  );
  defparam \DCRbridge1/dcrRdD[16] .INIT = 16'h0C0A;
  X_LUT4 \DCRbridge1/dcrRdD[16]  (
    .ADR0(\DCRbridge1/N_70 ),
    .ADR1(\DCRbridge1.cntlReg[15] ),
    .ADR2(\DCRbridge1/un36_dcrRdD ),
    .ADR3(\DCRbridge1.cntlRegRdEn ),
    .O(\DCRbridge1/dcrRdD[16]/O )
  );
  X_BUF \DCRbridge1/dcrRdD[16]/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdD[16]/O ),
    .O(\DCRbridge1/dcrRdD [16])
  );
  defparam \DCRbridge1/dcrRdD[17] .INIT = 16'hC0CA;
  X_LUT4 \DCRbridge1/dcrRdD[17]  (
    .ADR0(\DCRbridge1/N_69 ),
    .ADR1(\DCRbridge1/RDYstatus[14] ),
    .ADR2(\DCRbridge1/un36_dcrRdD ),
    .ADR3(\DCRbridge1.cntlRegRdEn ),
    .O(\DCRbridge1/dcrRdD[17]/O )
  );
  X_BUF \DCRbridge1/dcrRdD[17]/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdD[17]/O ),
    .O(\DCRbridge1/dcrRdD [17])
  );
  defparam \DCRbridge1/dcrRdD[18] .INIT = 16'hC0CA;
  X_LUT4 \DCRbridge1/dcrRdD[18]  (
    .ADR0(\DCRbridge1/N_68 ),
    .ADR1(\DCRbridge1/RDYstatus[13] ),
    .ADR2(\DCRbridge1/un36_dcrRdD ),
    .ADR3(\DCRbridge1.cntlRegRdEn ),
    .O(\DCRbridge1/dcrRdD[18]/O )
  );
  X_BUF \DCRbridge1/dcrRdD[18]/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdD[18]/O ),
    .O(\DCRbridge1/dcrRdD [18])
  );
  defparam \DCRbridge1/dcrRdD[19] .INIT = 16'hC0CA;
  X_LUT4 \DCRbridge1/dcrRdD[19]  (
    .ADR0(\DCRbridge1/N_67 ),
    .ADR1(\DCRbridge1/RDYstatus[12] ),
    .ADR2(\DCRbridge1/un36_dcrRdD ),
    .ADR3(\DCRbridge1.cntlRegRdEn ),
    .O(\DCRbridge1/dcrRdD[19]/O )
  );
  X_BUF \DCRbridge1/dcrRdD[19]/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdD[19]/O ),
    .O(\DCRbridge1/dcrRdD [19])
  );
  defparam \DCRbridge1/dcrRdD[20] .INIT = 16'hC0CA;
  X_LUT4 \DCRbridge1/dcrRdD[20]  (
    .ADR0(\DCRbridge1/N_66 ),
    .ADR1(\DCRbridge1/RDYstatus[11] ),
    .ADR2(\DCRbridge1/un36_dcrRdD ),
    .ADR3(\DCRbridge1.cntlRegRdEn ),
    .O(\DCRbridge1/dcrRdD[20]/O )
  );
  X_BUF \DCRbridge1/dcrRdD[20]/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdD[20]/O ),
    .O(\DCRbridge1/dcrRdD [20])
  );
  defparam \DCRbridge1/dcrRdD[24] .INIT = 16'h0C0A;
  X_LUT4 \DCRbridge1/dcrRdD[24]  (
    .ADR0(\DCRbridge1/N_62 ),
    .ADR1(\DCRbridge1.cntlReg[7] ),
    .ADR2(\DCRbridge1/un36_dcrRdD ),
    .ADR3(\DCRbridge1.cntlRegRdEn ),
    .O(\DCRbridge1/dcrRdD[24]/O )
  );
  X_BUF \DCRbridge1/dcrRdD[24]/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdD[24]/O ),
    .O(\DCRbridge1/dcrRdD [24])
  );
  defparam \DCRbridge1/un59_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un59_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [6]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un64_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[6] ),
    .O(\DCRbridge1/un59_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un59_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un59_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un59_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un67_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un67_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [5]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un73_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[5] ),
    .O(\DCRbridge1/un67_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un67_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un67_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un67_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un75_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un75_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [4]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un82_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[4] ),
    .O(\DCRbridge1/un75_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un75_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un75_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un75_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un83_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un83_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [3]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un92_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[3] ),
    .O(\DCRbridge1/un83_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un83_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un83_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un83_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un91_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un91_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [2]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un101_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[2] ),
    .O(\DCRbridge1/un91_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un91_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un91_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un91_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un99_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un99_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [1]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un110_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[1] ),
    .O(\DCRbridge1/un99_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un99_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un99_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un99_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un107_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un107_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [0]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un119_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[0] ),
    .O(\DCRbridge1/un107_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un107_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un107_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un107_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un3_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un3_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [14]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[14] ),
    .O(\DCRbridge1/un3_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un3_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un3_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un3_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un11_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un11_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [13]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un9_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[13] ),
    .O(\DCRbridge1/un11_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un11_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un11_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un11_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un19_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un19_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [12]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un18_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[12] ),
    .O(\DCRbridge1/un19_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un19_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un19_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un19_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un27_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un27_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [11]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un28_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[11] ),
    .O(\DCRbridge1/un27_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un27_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un27_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un27_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un35_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un35_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [10]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un37_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[10] ),
    .O(\DCRbridge1/un35_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un35_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un35_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un35_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un43_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un43_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [9]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un46_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[9] ),
    .O(\DCRbridge1/un43_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un43_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un43_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un43_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un51_IRmuxIn2_u .INIT = 16'hBBB8;
  X_LUT4 \DCRbridge1/un51_IRmuxIn2_u  (
    .ADR0(\DCRbridge1/dataRegLSW [8]),
    .ADR1(\DCRbridge1/IRstatusWE ),
    .ADR2(\DCRbridge1/un55_IRmuxIn1 ),
    .ADR3(\DCRbridge1/IRstatus[8] ),
    .O(\DCRbridge1/un51_IRmuxIn2_u/O )
  );
  X_BUF \DCRbridge1/un51_IRmuxIn2_u/LUT4_L_BUF  (
    .I(\DCRbridge1/un51_IRmuxIn2_u/O ),
    .O(\DCRbridge1/un51_IRmuxIn2_u_n )
  );
  defparam \DCRbridge1/un69_rdyMuxIn3_iv[0] .INIT = 16'hE2F2;
  X_LUT4 \DCRbridge1/un69_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/configWrDone ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/rdyMuxIn1[6] ),
    .ADR3(N_1628_4),
    .O(\DCRbridge1/un69_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un69_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un69_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un69_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un79_rdyMuxIn3_iv[0] .INIT = 16'hEEAE;
  X_LUT4 \DCRbridge1/un79_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/configRdDoneE0 ),
    .ADR1(\DCRbridge1/rdyMuxIn1[5] ),
    .ADR2(N_1629_4),
    .ADR3(dcr_emac1Sel),
    .O(\DCRbridge1/un79_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un79_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un79_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un79_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un90_rdyMuxIn3_iv[0] .INIT = 16'hEEAE;
  X_LUT4 \DCRbridge1/un90_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un84_rdyMuxIn3 ),
    .ADR1(\DCRbridge1/rdyMuxIn1[4] ),
    .ADR2(\DCRbridge1/AddrFilWr ),
    .ADR3(dcr_emac1Sel),
    .O(\DCRbridge1/un90_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un90_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un90_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un90_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un100_rdyMuxIn3_iv[0] .INIT = 16'hE2F2;
  X_LUT4 \DCRbridge1/un100_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/dRegLSWwe_AF ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/rdyMuxIn1[3] ),
    .ADR3(\DCRbridge1/AddrFilRd ),
    .O(\DCRbridge1/un100_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un100_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un100_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un100_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un110_rdyMuxIn3_iv[0] .INIT = 16'hBB8A;
  X_LUT4 \DCRbridge1/un110_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un110_rdyMuxIn3_iv_1 [0]),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/MIIMwr ),
    .ADR3(\DCRbridge1.MIIMwrDone ),
    .O(\DCRbridge1/un110_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un110_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un110_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un110_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un120_rdyMuxIn3_iv[0] .INIT = 16'hBB8A;
  X_LUT4 \DCRbridge1/un120_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un120_rdyMuxIn3_iv_1 [0]),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/MIIMrd ),
    .ADR3(dRegLSWwe_miim),
    .O(\DCRbridge1/un120_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un120_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un120_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un120_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un130_rdyMuxIn3_iv[0] .INIT = 8'hAE;
  X_LUT3 \DCRbridge1/un130_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un130_rdyMuxIn3_iv_0_1153_n ),
    .ADR1(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un130_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un130_rdyMuxIn3_iv[0]/LUT3_L_BUF  (
    .I(\DCRbridge1/un130_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un130_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un4_rdyMuxIn3_iv[0] .INIT = 16'hB8F8;
  X_LUT4 \DCRbridge1/un4_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/configWrDone ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/rdyMuxIn1[14] ),
    .ADR3(N_1628_4),
    .O(\DCRbridge1/un4_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un4_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un4_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un4_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un13_rdyMuxIn3_iv[0] .INIT = 16'hAEEE;
  X_LUT4 \DCRbridge1/un13_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/configRdDoneE1 ),
    .ADR1(\DCRbridge1/rdyMuxIn1[13] ),
    .ADR2(N_1629_4),
    .ADR3(dcr_emac1Sel),
    .O(\DCRbridge1/un13_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un13_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un13_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un13_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un23_rdyMuxIn3_iv[0] .INIT = 16'hEEFE;
  X_LUT4 \DCRbridge1/un23_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/AddrFilWrDoneE1 ),
    .ADR1(\DCRbridge1/AFcamRdDoneE1 ),
    .ADR2(\DCRbridge1/rdyMuxIn1[12] ),
    .ADR3(\DCRbridge1/un18_rdyMuxIn2 ),
    .O(\DCRbridge1/un23_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un23_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un23_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un23_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un32_rdyMuxIn3_iv[0] .INIT = 16'hB8F8;
  X_LUT4 \DCRbridge1/un32_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/dRegLSWwe_AF ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/rdyMuxIn1[11] ),
    .ADR3(\DCRbridge1/AddrFilRd ),
    .O(\DCRbridge1/un32_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un32_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un32_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un32_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un41_rdyMuxIn3_iv[0] .INIT = 16'hEE2A;
  X_LUT4 \DCRbridge1/un41_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un41_rdyMuxIn3_iv_1 [0]),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/MIIMwr ),
    .ADR3(\DCRbridge1.MIIMwrDone ),
    .O(\DCRbridge1/un41_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un41_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un41_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un41_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un50_rdyMuxIn3_iv[0] .INIT = 16'hEE2A;
  X_LUT4 \DCRbridge1/un50_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un50_rdyMuxIn3_iv_1 [0]),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1/MIIMrd ),
    .ADR3(dRegLSWwe_miim),
    .O(\DCRbridge1/un50_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un50_rdyMuxIn3_iv[0]/LUT4_L_BUF  (
    .I(\DCRbridge1/un50_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un50_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/un59_rdyMuxIn3_iv[0] .INIT = 8'hEA;
  X_LUT3 \DCRbridge1/un59_rdyMuxIn3_iv[0]  (
    .ADR0(\DCRbridge1/un59_rdyMuxIn3_iv_0_1152_n ),
    .ADR1(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un59_rdyMuxIn3_iv[0]/O )
  );
  X_BUF \DCRbridge1/un59_rdyMuxIn3_iv[0]/LUT3_L_BUF  (
    .I(\DCRbridge1/un59_rdyMuxIn3_iv[0]/O ),
    .O(\DCRbridge1/un59_rdyMuxIn3_iv_n [0])
  );
  defparam \DCRbridge1/DRegLSW[31] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[31]  (
    .ADR0(\DCRbridge1/N_223 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[31]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[31]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[31]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[31]/O ),
    .O(\DCRbridge1/DRegLSW [31])
  );
  defparam \DCRbridge1/DRegLSW[30] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[30]  (
    .ADR0(\DCRbridge1/N_222 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[30]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[30]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[30]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[30]/O ),
    .O(\DCRbridge1/DRegLSW [30])
  );
  defparam \DCRbridge1/DRegLSW[29] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[29]  (
    .ADR0(\DCRbridge1/N_221 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[29]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[29]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[29]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[29]/O ),
    .O(\DCRbridge1/DRegLSW [29])
  );
  defparam \DCRbridge1/DRegLSW[28] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[28]  (
    .ADR0(\DCRbridge1/N_220 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[28]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[28]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[28]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[28]/O ),
    .O(\DCRbridge1/DRegLSW [28])
  );
  defparam \DCRbridge1/DRegLSW[27] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[27]  (
    .ADR0(\DCRbridge1/N_219 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[27]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[27]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[27]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[27]/O ),
    .O(\DCRbridge1/DRegLSW [27])
  );
  defparam \DCRbridge1/DRegLSW[26] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[26]  (
    .ADR0(\DCRbridge1/N_218 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[26]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[26]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[26]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[26]/O ),
    .O(\DCRbridge1/DRegLSW [26])
  );
  defparam \DCRbridge1/DRegLSW[25] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[25]  (
    .ADR0(\DCRbridge1/N_217 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[25]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[25]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[25]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[25]/O ),
    .O(\DCRbridge1/DRegLSW [25])
  );
  defparam \DCRbridge1/DRegLSW[24] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[24]  (
    .ADR0(\DCRbridge1/N_216 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[24]),
    .ADR3(\DCRbridge1.un1_LSWinWrEn_1 ),
    .O(\DCRbridge1/DRegLSW[24]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[24]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[24]/O ),
    .O(\DCRbridge1/DRegLSW [24])
  );
  defparam \DCRbridge1/DRegLSW[23] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[23]  (
    .ADR0(\DCRbridge1/N_215 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[23]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[23]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[23]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[23]/O ),
    .O(\DCRbridge1/DRegLSW [23])
  );
  defparam \DCRbridge1/DRegLSW[22] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[22]  (
    .ADR0(\DCRbridge1/N_214 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[22]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[22]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[22]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[22]/O ),
    .O(\DCRbridge1/DRegLSW [22])
  );
  defparam \DCRbridge1/DRegLSW[21] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[21]  (
    .ADR0(\DCRbridge1/N_213 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[21]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[21]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[21]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[21]/O ),
    .O(\DCRbridge1/DRegLSW [21])
  );
  defparam \DCRbridge1/DRegLSW[20] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[20]  (
    .ADR0(\DCRbridge1/N_212 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[20]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[20]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[20]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[20]/O ),
    .O(\DCRbridge1/DRegLSW [20])
  );
  defparam \DCRbridge1/DRegLSW[19] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[19]  (
    .ADR0(\DCRbridge1/N_211 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[19]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[19]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[19]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[19]/O ),
    .O(\DCRbridge1/DRegLSW [19])
  );
  defparam \DCRbridge1/DRegLSW[18] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[18]  (
    .ADR0(\DCRbridge1/N_210 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[18]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[18]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[18]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[18]/O ),
    .O(\DCRbridge1/DRegLSW [18])
  );
  defparam \DCRbridge1/DRegLSW[17] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[17]  (
    .ADR0(\DCRbridge1/N_209 ),
    .ADR1(\DCRbridge1.N_292 ),
    .ADR2(hostRdD[17]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[17]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[17]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[17]/O ),
    .O(\DCRbridge1/DRegLSW [17])
  );
  defparam \DCRbridge1/DRegLSW[16] .INIT = 16'hB888;
  X_LUT4 \DCRbridge1/DRegLSW[16]  (
    .ADR0(\DCRbridge1/N_208 ),
    .ADR1(\DCRbridge1.N_292_rep1 ),
    .ADR2(hostRdD[16]),
    .ADR3(N_10_i_fast),
    .O(\DCRbridge1/DRegLSW[16]/O )
  );
  X_BUF \DCRbridge1/DRegLSW[16]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegLSW[16]/O ),
    .O(\DCRbridge1/DRegLSW [16])
  );
  defparam \DCRbridge1/DRegMSW[31] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[31]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[31]),
    .ADR3(dcrWrDBus[0]),
    .O(\DCRbridge1/DRegMSW[31]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[31]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[31]/O ),
    .O(\DCRbridge1/DRegMSW [31])
  );
  defparam \DCRbridge1/DRegMSW[30] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[30]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[30]),
    .ADR3(dcrWrDBus[1]),
    .O(\DCRbridge1/DRegMSW[30]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[30]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[30]/O ),
    .O(\DCRbridge1/DRegMSW [30])
  );
  defparam \DCRbridge1/DRegMSW[29] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[29]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1.MSWinWrEn ),
    .ADR2(dcrWrDBus[2]),
    .ADR3(hostRdD[29]),
    .O(\DCRbridge1/DRegMSW[29]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[29]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[29]/O ),
    .O(\DCRbridge1/DRegMSW [29])
  );
  defparam \DCRbridge1/DRegMSW[28] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[28]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[28]),
    .ADR3(dcrWrDBus[3]),
    .O(\DCRbridge1/DRegMSW[28]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[28]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[28]/O ),
    .O(\DCRbridge1/DRegMSW [28])
  );
  defparam \DCRbridge1/DRegMSW[27] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[27]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[27]),
    .ADR3(dcrWrDBus[4]),
    .O(\DCRbridge1/DRegMSW[27]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[27]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[27]/O ),
    .O(\DCRbridge1/DRegMSW [27])
  );
  defparam \DCRbridge1/DRegMSW[26] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[26]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[26]),
    .ADR3(dcrWrDBus[5]),
    .O(\DCRbridge1/DRegMSW[26]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[26]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[26]/O ),
    .O(\DCRbridge1/DRegMSW [26])
  );
  defparam \DCRbridge1/DRegMSW[25] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[25]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[25]),
    .ADR3(dcrWrDBus[6]),
    .O(\DCRbridge1/DRegMSW[25]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[25]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[25]/O ),
    .O(\DCRbridge1/DRegMSW [25])
  );
  defparam \DCRbridge1/DRegMSW[24] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[24]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[24]),
    .ADR3(dcrWrDBus[7]),
    .O(\DCRbridge1/DRegMSW[24]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[24]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[24]/O ),
    .O(\DCRbridge1/DRegMSW [24])
  );
  defparam \DCRbridge1/DRegMSW[23] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[23]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[23]),
    .ADR3(dcrWrDBus[8]),
    .O(\DCRbridge1/DRegMSW[23]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[23]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[23]/O ),
    .O(\DCRbridge1/DRegMSW [23])
  );
  defparam \DCRbridge1/DRegMSW[22] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[22]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[22]),
    .ADR3(dcrWrDBus[9]),
    .O(\DCRbridge1/DRegMSW[22]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[22]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[22]/O ),
    .O(\DCRbridge1/DRegMSW [22])
  );
  defparam \DCRbridge1/DRegMSW[21] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[21]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[21]),
    .ADR3(dcrWrDBus[10]),
    .O(\DCRbridge1/DRegMSW[21]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[21]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[21]/O ),
    .O(\DCRbridge1/DRegMSW [21])
  );
  defparam \DCRbridge1/DRegMSW[20] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[20]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[20]),
    .ADR3(dcrWrDBus[11]),
    .O(\DCRbridge1/DRegMSW[20]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[20]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[20]/O ),
    .O(\DCRbridge1/DRegMSW [20])
  );
  defparam \DCRbridge1/DRegMSW[19] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[19]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[19]),
    .ADR3(dcrWrDBus[12]),
    .O(\DCRbridge1/DRegMSW[19]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[19]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[19]/O ),
    .O(\DCRbridge1/DRegMSW [19])
  );
  defparam \DCRbridge1/DRegMSW[18] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[18]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[18]),
    .ADR3(dcrWrDBus[13]),
    .O(\DCRbridge1/DRegMSW[18]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[18]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[18]/O ),
    .O(\DCRbridge1/DRegMSW [18])
  );
  defparam \DCRbridge1/DRegMSW[17] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[17]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso ),
    .ADR2(hostRdD[17]),
    .ADR3(dcrWrDBus[14]),
    .O(\DCRbridge1/DRegMSW[17]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[17]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[17]/O ),
    .O(\DCRbridge1/DRegMSW [17])
  );
  defparam \DCRbridge1/DRegMSW[16] .INIT = 16'h5140;
  X_LUT4 \DCRbridge1/DRegMSW[16]  (
    .ADR0(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 ),
    .ADR1(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR2(hostRdD[16]),
    .ADR3(dcrWrDBus[15]),
    .O(\DCRbridge1/DRegMSW[16]/O )
  );
  X_BUF \DCRbridge1/DRegMSW[16]/LUT4_L_BUF  (
    .I(\DCRbridge1/DRegMSW[16]/O ),
    .O(\DCRbridge1/DRegMSW [16])
  );
  defparam \DCRbridge1/IRenable[8]_19 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[8]_19  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [8]),
    .O(\DCRbridge1/IRenable[8] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[9]_20 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[9]_20  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [9]),
    .O(\DCRbridge1/IRenable[9] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[10]_21 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[10]_21  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [10]),
    .O(\DCRbridge1/IRenable[10] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[11]_22 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[11]_22  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [11]),
    .O(\DCRbridge1/IRenable[11] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[12]_23 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[12]_23  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [12]),
    .O(\DCRbridge1/IRenable[12] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[13]_24 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[13]_24  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [13]),
    .O(\DCRbridge1/IRenable[13] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[14]_25 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[14]_25  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [14]),
    .O(\DCRbridge1/IRenable[14] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[0]_26 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[0]_26  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [0]),
    .O(\DCRbridge1/IRenable[0] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[1]_27 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[1]_27  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [1]),
    .O(\DCRbridge1/IRenable[1] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[2]_28 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[2]_28  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [2]),
    .O(\DCRbridge1/IRenable[2] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[3]_29 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[3]_29  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [3]),
    .O(\DCRbridge1/IRenable[3] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[4]_30 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[4]_30  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [4]),
    .O(\DCRbridge1/IRenable[4] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[5]_31 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[5]_31  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [5]),
    .O(\DCRbridge1/IRenable[5] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRenable[6]_32 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRenable[6]_32  (
    .CE(\DCRbridge1/IRenableWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [6]),
    .O(\DCRbridge1/IRenable[6] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/RDYstatus[8]_33 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[8]_33  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un59_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[8] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[9]_34 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[9]_34  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un50_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[9] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[10]_35 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[10]_35  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un41_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[10] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[11]_36 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[11]_36  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un32_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[11] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[12]_37 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[12]_37  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un23_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[12] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[13]_38 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[13]_38  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un13_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[13] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[14]_39 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[14]_39  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un4_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[14] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[0]_40 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[0]_40  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un130_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[0] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[1]_41 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[1]_41  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un120_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[1] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[2]_42 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[2]_42  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un110_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[2] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[3]_43 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[3]_43  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un100_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[3] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[4]_44 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[4]_44  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un90_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[4] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[5]_45 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[5]_45  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un79_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[5] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/RDYstatus[6]_46 .INIT = 1'b1;
  X_SFF \DCRbridge1/RDYstatus[6]_46  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un69_rdyMuxIn3_iv_n [0]),
    .O(\DCRbridge1/RDYstatus[6] ),
    .SSET(HOST_RESET_1),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/IRstatus[8]_47 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[8]_47  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un51_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[8] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[9]_48 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[9]_48  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un43_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[9] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[10]_49 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[10]_49  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un35_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[10] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[11]_50 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[11]_50  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un27_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[11] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[12]_51 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[12]_51  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un19_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[12] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[13]_52 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[13]_52  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un11_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[13] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[14]_53 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[14]_53  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un3_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[14] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[0]_54 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[0]_54  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un107_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[0] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[1]_55 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[1]_55  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un99_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[1] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[2]_56 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[2]_56  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un91_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[2] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[3]_57 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[3]_57  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un83_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[3] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[4]_58 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[4]_58  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un75_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[4] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[5]_59 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[5]_59  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un67_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[5] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/IRstatus[6]_60 .INIT = 1'b0;
  X_SFF \DCRbridge1/IRstatus[6]_60  (
    .CLK(dcrClk),
    .I(\DCRbridge1/un59_IRmuxIn2_u_n ),
    .O(\DCRbridge1/IRstatus[6] ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrWrEn_wait .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrWrEn_wait  (
    .CE(\DCRbridge1/un1_nextRdy_1_i ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrWrEn_waitP ),
    .O(\DCRbridge1.dcrWrEn_wait ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdEn_wait_61 .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdEn_wait_61  (
    .CE(\DCRbridge1/un1_nextRdy_2_i ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdEn_waitP ),
    .O(\DCRbridge1/dcrRdEn_wait ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[15] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[15]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[16]),
    .O(\DCRbridge1.cntlReg[15] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[0]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[31]),
    .O(\DCRbridge1/cntlReg [0]),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[1]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[30]),
    .O(\DCRbridge1/cntlReg [1]),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[2] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[2]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[29]),
    .O(\DCRbridge1.cntlReg[2] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[3] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[3]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[28]),
    .O(\DCRbridge1.cntlReg[3] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[4]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[27]),
    .O(\DCRbridge1.cntlReg[4] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[5] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[5]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[26]),
    .O(\DCRbridge1.cntlReg[5] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[6] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[6]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[25]),
    .O(\DCRbridge1.cntlReg[6] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[7] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[7]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[24]),
    .O(\DCRbridge1.cntlReg[7] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[8] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[8]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[23]),
    .O(\DCRbridge1.cntlReg[8] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[9] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[9]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[22]),
    .O(\DCRbridge1.cntlReg[9] ),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlReg[10] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlReg[10]  (
    .CE(\DCRbridge1/cntlRegWrEn ),
    .CLK(dcrClk),
    .I(dcrWrDBus[21]),
    .O(dcr_emac1Sel),
    .SRST(HOST_RESET_1),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrEnReg_62 .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrEnReg_62  (
    .CLK(dcrClk),
    .I(\DCRbridge1.dcrEn ),
    .O(\DCRbridge1/dcrEnReg ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[9] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[9]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[9]),
    .O(\DCRbridge1.dcrABusReg[9] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[8] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[8]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[8]),
    .O(\DCRbridge1.dcrABusReg[8] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[7] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[7]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[7]),
    .O(\DCRbridge1.dcrABusReg[7] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[6] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[6]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[6]),
    .O(\DCRbridge1.dcrABusReg[6] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[5] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[5]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[5]),
    .O(\DCRbridge1.dcrABusReg[5] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[4]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[4]),
    .O(\DCRbridge1/dcrABusReg [4]),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[3] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[3]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[3]),
    .O(\DCRbridge1/dcrABusReg [3]),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[2] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[2]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[2]),
    .O(\DCRbridge1/dcrABusReg [2]),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[1]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[1]),
    .O(\DCRbridge1.dcrABusReg[1] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrABusReg[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrABusReg[0]  (
    .CE(\DCRbridge1/un1_dcrReadReg_i ),
    .CLK(dcrClk),
    .I(dcrABus[0]),
    .O(\DCRbridge1.dcrABusReg[0] ),
    .SRST(HOST_RESET_0),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrWriteReg2 .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrWriteReg2  (
    .CLK(dcrClk),
    .I(\DCRbridge1.dcrWriteReg ),
    .O(\DCRbridge1.dcrWriteReg2 ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrReadReg2_63 .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrReadReg2_63  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrReadReg ),
    .O(\DCRbridge1/dcrReadReg2 ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrWriteReg .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrWriteReg  (
    .CLK(dcrClk),
    .I(dcrWrite),
    .O(\DCRbridge1.dcrWriteReg ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrReadReg_64 .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrReadReg_64  (
    .CLK(dcrClk),
    .I(dcrRead),
    .O(\DCRbridge1/dcrReadReg ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[11] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[11]  (
    .CLK(dcrClk),
    .I(G_1299_n),
    .O(\DCRbridge1/dcrRdD_reg [11]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[12] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[12]  (
    .CLK(dcrClk),
    .I(G_1298_n),
    .O(\DCRbridge1/dcrRdD_reg [12]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[13] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[13]  (
    .CLK(dcrClk),
    .I(G_1297_n),
    .O(\DCRbridge1/dcrRdD_reg [13]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[14] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[14]  (
    .CLK(dcrClk),
    .I(G_1296_n),
    .O(\DCRbridge1/dcrRdD_reg [14]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[15] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[15]  (
    .CLK(dcrClk),
    .I(G_1295_n),
    .O(\DCRbridge1/dcrRdD_reg [15]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[0]  (
    .CLK(dcrClk),
    .I(G_1294_n),
    .O(\DCRbridge1/dcrRdD_reg [0]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[1]  (
    .CLK(dcrClk),
    .I(G_1293_n),
    .O(\DCRbridge1/dcrRdD_reg [1]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[2] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[2]  (
    .CLK(dcrClk),
    .I(G_1292_n),
    .O(\DCRbridge1/dcrRdD_reg [2]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[3] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[3]  (
    .CLK(dcrClk),
    .I(G_1291_n),
    .O(\DCRbridge1/dcrRdD_reg [3]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[4]  (
    .CLK(dcrClk),
    .I(G_1290_n),
    .O(\DCRbridge1/dcrRdD_reg [4]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[5] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[5]  (
    .CLK(dcrClk),
    .I(G_1289_n),
    .O(\DCRbridge1/dcrRdD_reg [5]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[6] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[6]  (
    .CLK(dcrClk),
    .I(G_1288_n),
    .O(\DCRbridge1/dcrRdD_reg [6]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[7] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[7]  (
    .CLK(dcrClk),
    .I(G_1287_n),
    .O(\DCRbridge1/dcrRdD_reg [7]),
    .SRST(\DCRbridge1/un36_dcrRdD_fast_fast ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[8] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[8]  (
    .CLK(dcrClk),
    .I(G_1286_n),
    .O(\DCRbridge1/dcrRdD_reg [8]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[9] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[9]  (
    .CLK(dcrClk),
    .I(G_1285_n),
    .O(\DCRbridge1/dcrRdD_reg [9]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrRdD_reg[10] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdD_reg[10]  (
    .CLK(dcrClk),
    .I(G_1284_n),
    .O(\DCRbridge1/dcrRdD_reg [10]),
    .SRST(\DCRbridge1/un36_dcrRdD_iso ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dataRegLSWwe_1263 .INIT = 16'h4F44;
  X_LUT4 \DCRbridge1/dataRegLSWwe_1263  (
    .ADR0(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .ADR2(\DCRbridge1/currentState_2 [0]),
    .ADR3(\DCRbridge1/currentState_2 [1]),
    .O(\DCRbridge1/dataRegLSWwe_1263_n )
  );
  defparam \DCRbridge1/dataRegLSWwe_1262 .INIT = 16'hEFEE;
  X_LUT4 \DCRbridge1/dataRegLSWwe_1262  (
    .ADR0(dRegLSWwe_miim),
    .ADR1(\DCRbridge1/dRegLSWwe_Stats ),
    .ADR2(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .O(\DCRbridge1/dataRegLSWwe_1262_n )
  );
  defparam \DCRbridge1/RDYstatusWrEn_1240 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/RDYstatusWrEn_1240  (
    .ADR0(\DCRbridge1.dcrWriteReg ),
    .ADR1(\DCRbridge1.dcrWriteReg2 ),
    .O(\DCRbridge1/RDYstatusWrEn_1240_n )
  );
  defparam \DCRbridge1/nextRdy_1205 .INIT = 16'h8000;
  X_LUT4 \DCRbridge1/nextRdy_1205  (
    .ADR0(\DCRbridge1/RDYstatus[9] ),
    .ADR1(\DCRbridge1/RDYstatus[10] ),
    .ADR2(\DCRbridge1/RDYstatus[11] ),
    .ADR3(\DCRbridge1/RDYstatus[12] ),
    .O(nextRdy_1205_n)
  );
  defparam \DCRbridge1/nextRdy_1204 .INIT = 16'h8000;
  X_LUT4 \DCRbridge1/nextRdy_1204  (
    .ADR0(\DCRbridge1/RDYstatus[4] ),
    .ADR1(\DCRbridge1/RDYstatus[5] ),
    .ADR2(\DCRbridge1/RDYstatus[6] ),
    .ADR3(\DCRbridge1/RDYstatus[8] ),
    .O(nextRdy_1204_n)
  );
  defparam \DCRbridge1/nextRdy_1203 .INIT = 16'h8000;
  X_LUT4 \DCRbridge1/nextRdy_1203  (
    .ADR0(\DCRbridge1/RDYstatus[0] ),
    .ADR1(\DCRbridge1/RDYstatus[1] ),
    .ADR2(\DCRbridge1/RDYstatus[2] ),
    .ADR3(\DCRbridge1/RDYstatus[3] ),
    .O(nextRdy_1203_n)
  );
  defparam \DCRbridge1/nextRdy_1196 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/nextRdy_1196  (
    .ADR0(\DCRbridge1/RDYstatus[14] ),
    .ADR1(\DCRbridge1/RDYstatus[13] ),
    .O(nextRdy_1196_n)
  );
  defparam \DCRbridge1/dcr_hostDoneIR_1181 .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dcr_hostDoneIR_1181  (
    .ADR0(\DCRbridge1/IRstatus[9] ),
    .ADR1(\DCRbridge1/IRstatus[10] ),
    .ADR2(\DCRbridge1/IRstatus[11] ),
    .ADR3(\DCRbridge1/IRstatus[12] ),
    .O(\DCRbridge1/dcr_hostDoneIR_1181_n )
  );
  defparam \DCRbridge1/dcr_hostDoneIR_1180 .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dcr_hostDoneIR_1180  (
    .ADR0(\DCRbridge1/IRstatus[4] ),
    .ADR1(\DCRbridge1/IRstatus[5] ),
    .ADR2(\DCRbridge1/IRstatus[6] ),
    .ADR3(\DCRbridge1/IRstatus[8] ),
    .O(\DCRbridge1/dcr_hostDoneIR_1180_n )
  );
  defparam \DCRbridge1/dcr_hostDoneIR_1179 .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dcr_hostDoneIR_1179  (
    .ADR0(\DCRbridge1/IRstatus[0] ),
    .ADR1(\DCRbridge1/IRstatus[1] ),
    .ADR2(\DCRbridge1/IRstatus[2] ),
    .ADR3(\DCRbridge1/IRstatus[3] ),
    .O(\DCRbridge1/dcr_hostDoneIR_1179_n )
  );
  defparam \DCRbridge1/dcr_hostDoneIR_1172 .INIT = 4'hE;
  X_LUT2 \DCRbridge1/dcr_hostDoneIR_1172  (
    .ADR0(\DCRbridge1/IRstatus[14] ),
    .ADR1(\DCRbridge1/IRstatus[13] ),
    .O(\DCRbridge1/dcr_hostDoneIR_1172_n )
  );
  defparam \DCRbridge1/dcrRdEn_neg_1159 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/dcrRdEn_neg_1159  (
    .ADR0(dcrRead),
    .ADR1(\DCRbridge1/dcrEnReg ),
    .O(\DCRbridge1/dcrRdEn_neg_1159_n )
  );
  defparam \DCRbridge1/un130_rdyMuxIn3_iv_0_1153 .INIT = 16'h3120;
  X_LUT4 \DCRbridge1/un130_rdyMuxIn3_iv_0_1153  (
    .ADR0(\DCRbridge1/RDYstatusWrEn ),
    .ADR1(\DCRbridge1/un123_rdyMuxIn2 ),
    .ADR2(dcrWrDBus[31]),
    .ADR3(\DCRbridge1/RDYstatus[0] ),
    .O(\DCRbridge1/un130_rdyMuxIn3_iv_0_1153_n )
  );
  defparam \DCRbridge1/un59_rdyMuxIn3_iv_0_1152 .INIT = 16'h3120;
  X_LUT4 \DCRbridge1/un59_rdyMuxIn3_iv_0_1152  (
    .ADR0(\DCRbridge1/RDYstatusWrEn ),
    .ADR1(\DCRbridge1/un54_rdyMuxIn2 ),
    .ADR2(dcrWrDBus[23]),
    .ADR3(\DCRbridge1/RDYstatus[8] ),
    .O(\DCRbridge1/un59_rdyMuxIn3_iv_0_1152_n )
  );
  defparam \DCRbridge1/dcrRdEn_waitP_65 .INIT = 16'h0020;
  X_LUT4 \DCRbridge1/dcrRdEn_waitP_65  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus ),
    .ADR1(\DCRbridge1.nextRdy ),
    .ADR2(\DCRbridge1/dcrReadReg ),
    .ADR3(\DCRbridge1/dcrReadReg2 ),
    .O(\DCRbridge1/dcrRdEn_waitP )
  );
  defparam \DCRbridge1/dcrWrEn_waitP_66 .INIT = 16'h0020;
  X_LUT4 \DCRbridge1/dcrWrEn_waitP_66  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus ),
    .ADR1(\DCRbridge1.nextRdy ),
    .ADR2(\DCRbridge1.dcrWriteReg ),
    .ADR3(\DCRbridge1.dcrWriteReg2 ),
    .O(\DCRbridge1/dcrWrEn_waitP )
  );
  defparam \DCRbridge1/RDYstatusWrEn_67 .INIT = 16'hE000;
  X_LUT4 \DCRbridge1/RDYstatusWrEn_67  (
    .ADR0(\DCRbridge1.dcrWrEn_waitAct ),
    .ADR1(\DCRbridge1.dcrEn ),
    .ADR2(\DCRbridge1/RDYstatusRdEn_1 ),
    .ADR3(\DCRbridge1/RDYstatusWrEn_1240_n ),
    .O(\DCRbridge1/RDYstatusWrEn )
  );
  defparam \DCRbridge1/dataRegLSWrdEn .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/dataRegLSWrdEn  (
    .ADR0(\DCRbridge1.dcrEn ),
    .ADR1(\DCRbridge1.dcrABusReg[9] ),
    .ADR2(\DCRbridge1.dcrABusReg[8] ),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(\DCRbridge1.dataRegLSWrdEn )
  );
  defparam \DCRbridge1/cntlRegWrEn_68 .INIT = 8'h20;
  X_LUT3 \DCRbridge1/cntlRegWrEn_68  (
    .ADR0(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR1(\DCRbridge1.dcrABusReg[9] ),
    .ADR2(\DCRbridge1.dcrABusReg[8] ),
    .O(\DCRbridge1/cntlRegWrEn )
  );
  defparam \DCRbridge1/dcr_hostDoneIR .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dcr_hostDoneIR  (
    .ADR0(\DCRbridge1/dcr_hostDoneIR_1181_n ),
    .ADR1(\DCRbridge1/dcr_hostDoneIR_1172_n ),
    .ADR2(\DCRbridge1/dcr_hostDoneIR_1179_n ),
    .ADR3(\DCRbridge1/dcr_hostDoneIR_1180_n ),
    .O(dcr_hostDoneIR)
  );
  defparam \DCRbridge1/un1_LSWinWrEn_2_69 .INIT = 8'h10;
  X_LUT3 \DCRbridge1/un1_LSWinWrEn_2_69  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(G_4_6_0_and2_fast),
    .ADR2(\DCRbridge1.RdDlsw ),
    .O(\DCRbridge1/un1_LSWinWrEn_2 )
  );
  defparam \DCRbridge1/dataRegLSWwe_70 .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dataRegLSWwe_70  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(\DCRbridge1.LSWinWrEn ),
    .ADR2(\DCRbridge1/dataRegLSWwe_1263_n ),
    .ADR3(\DCRbridge1/dataRegLSWwe_1262_n ),
    .O(\DCRbridge1/dataRegLSWwe )
  );
  defparam \DCRbridge1/nextRdy .INIT = 16'h8000;
  X_LUT4 \DCRbridge1/nextRdy  (
    .ADR0(nextRdy_1205_n),
    .ADR1(nextRdy_1196_n),
    .ADR2(nextRdy_1203_n),
    .ADR3(nextRdy_1204_n),
    .O(\DCRbridge1.nextRdy )
  );
  defparam \DCRbridge1/un18_rdyMuxIn2_71 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/un18_rdyMuxIn2_71  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1/AddrFilWr ),
    .O(\DCRbridge1/un18_rdyMuxIn2 )
  );
  defparam \DCRbridge1/rdyMuxIn1[12]_72 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[12]_72  (
    .ADR0(\DCRbridge1/RDYstatus[12] ),
    .ADR1(dcrWrDBus[19]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[12] )
  );
  defparam \DCRbridge1/dcrRdDBus[31] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[31]  (
    .ADR0(dcrWrDBus[31]),
    .ADR1(\DCRbridge1/dcrRdD_reg [31]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[31])
  );
  defparam \DCRbridge1/dcrRdDBus[30] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[30]  (
    .ADR0(dcrWrDBus[30]),
    .ADR1(\DCRbridge1/dcrRdD_reg [30]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[30])
  );
  defparam \DCRbridge1/dcrRdDBus[29] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[29]  (
    .ADR0(dcrWrDBus[29]),
    .ADR1(\DCRbridge1/dcrRdD_reg [29]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[29])
  );
  defparam \DCRbridge1/dcrRdDBus[28] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[28]  (
    .ADR0(dcrWrDBus[28]),
    .ADR1(\DCRbridge1/dcrRdD_reg [28]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[28])
  );
  defparam \DCRbridge1/dcrRdDBus[27] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[27]  (
    .ADR0(dcrWrDBus[27]),
    .ADR1(\DCRbridge1/dcrRdD_reg [27]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[27])
  );
  defparam \DCRbridge1/dcrRdDBus[26] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[26]  (
    .ADR0(dcrWrDBus[26]),
    .ADR1(\DCRbridge1/dcrRdD_reg [26]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[26])
  );
  defparam \DCRbridge1/dcrRdDBus[25] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[25]  (
    .ADR0(dcrWrDBus[25]),
    .ADR1(\DCRbridge1/dcrRdD_reg [25]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[25])
  );
  defparam \DCRbridge1/dcrRdDBus[24] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[24]  (
    .ADR0(dcrWrDBus[24]),
    .ADR1(\DCRbridge1/dcrRdD_reg [24]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[24])
  );
  defparam \DCRbridge1/dcrRdDBus[23] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[23]  (
    .ADR0(dcrWrDBus[23]),
    .ADR1(\DCRbridge1/dcrRdD_reg [23]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[23])
  );
  defparam \DCRbridge1/dcrRdDBus[22] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[22]  (
    .ADR0(dcrWrDBus[22]),
    .ADR1(\DCRbridge1/dcrRdD_reg [22]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[22])
  );
  defparam \DCRbridge1/dcrRdDBus[21] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[21]  (
    .ADR0(dcrWrDBus[21]),
    .ADR1(\DCRbridge1/dcrRdD_reg [21]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[21])
  );
  defparam \DCRbridge1/dcrRdDBus[20] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[20]  (
    .ADR0(dcrWrDBus[20]),
    .ADR1(\DCRbridge1/dcrRdD_reg [20]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[20])
  );
  defparam \DCRbridge1/dcrRdDBus[19] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[19]  (
    .ADR0(dcrWrDBus[19]),
    .ADR1(\DCRbridge1/dcrRdD_reg [19]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[19])
  );
  defparam \DCRbridge1/dcrRdDBus[18] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[18]  (
    .ADR0(dcrWrDBus[18]),
    .ADR1(\DCRbridge1/dcrRdD_reg [18]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[18])
  );
  defparam \DCRbridge1/dcrRdDBus[17] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[17]  (
    .ADR0(dcrWrDBus[17]),
    .ADR1(\DCRbridge1/dcrRdD_reg [17]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[17])
  );
  defparam \DCRbridge1/dcrRdDBus[16] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[16]  (
    .ADR0(dcrWrDBus[16]),
    .ADR1(\DCRbridge1/dcrRdD_reg [16]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[16])
  );
  defparam \DCRbridge1/dcrRdDBus[15] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[15]  (
    .ADR0(dcrWrDBus[15]),
    .ADR1(\DCRbridge1/dcrRdD_reg [15]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[15])
  );
  defparam \DCRbridge1/dcrRdDBus[14] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[14]  (
    .ADR0(dcrWrDBus[14]),
    .ADR1(\DCRbridge1/dcrRdD_reg [14]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[14])
  );
  defparam \DCRbridge1/dcrRdDBus[13] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[13]  (
    .ADR0(dcrWrDBus[13]),
    .ADR1(\DCRbridge1/dcrRdD_reg [13]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[13])
  );
  defparam \DCRbridge1/dcrRdDBus[12] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[12]  (
    .ADR0(dcrWrDBus[12]),
    .ADR1(\DCRbridge1/dcrRdD_reg [12]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[12])
  );
  defparam \DCRbridge1/dcrRdDBus[11] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[11]  (
    .ADR0(dcrWrDBus[11]),
    .ADR1(\DCRbridge1/dcrRdD_reg [11]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[11])
  );
  defparam \DCRbridge1/dcrRdDBus[10] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[10]  (
    .ADR0(dcrWrDBus[10]),
    .ADR1(\DCRbridge1/dcrRdD_reg [10]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[10])
  );
  defparam \DCRbridge1/dcrRdDBus[9] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[9]  (
    .ADR0(dcrWrDBus[9]),
    .ADR1(\DCRbridge1/dcrRdD_reg [9]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[9])
  );
  defparam \DCRbridge1/dcrRdDBus[8] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[8]  (
    .ADR0(dcrWrDBus[8]),
    .ADR1(\DCRbridge1/dcrRdD_reg [8]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[8])
  );
  defparam \DCRbridge1/dcrRdDBus[7] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[7]  (
    .ADR0(dcrWrDBus[7]),
    .ADR1(\DCRbridge1/dcrRdD_reg [7]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[7])
  );
  defparam \DCRbridge1/dcrRdDBus[6] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[6]  (
    .ADR0(dcrWrDBus[6]),
    .ADR1(\DCRbridge1/dcrRdD_reg [6]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[6])
  );
  defparam \DCRbridge1/dcrRdDBus[5] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[5]  (
    .ADR0(dcrWrDBus[5]),
    .ADR1(\DCRbridge1/dcrRdD_reg [5]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[5])
  );
  defparam \DCRbridge1/dcrRdDBus[4] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[4]  (
    .ADR0(dcrWrDBus[4]),
    .ADR1(\DCRbridge1/dcrRdD_reg [4]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[4])
  );
  defparam \DCRbridge1/dcrRdDBus[3] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[3]  (
    .ADR0(dcrWrDBus[3]),
    .ADR1(\DCRbridge1/dcrRdD_reg [3]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[3])
  );
  defparam \DCRbridge1/dcrRdDBus[0] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[0]  (
    .ADR0(dcrWrDBus[0]),
    .ADR1(\DCRbridge1/dcrRdD_reg [0]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[0])
  );
  defparam \DCRbridge1/dcr_hostWrData[4] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[4]  (
    .ADR0(\DCRbridge1/dataRegLSW [4]),
    .ADR1(\DCRbridge1/MIIMwrData [4]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[4])
  );
  defparam \DCRbridge1/dcr_hostWrData[6] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[6]  (
    .ADR0(\DCRbridge1/dataRegLSW [6]),
    .ADR1(\DCRbridge1/MIIMwrData [6]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[6])
  );
  defparam \DCRbridge1/dcr_hostWrData[9] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[9]  (
    .ADR0(\DCRbridge1/dataRegLSW [9]),
    .ADR1(\DCRbridge1/MIIMwrData [9]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[9])
  );
  defparam \DCRbridge1/dcr_hostWrData[10] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[10]  (
    .ADR0(\DCRbridge1/dataRegLSW [10]),
    .ADR1(\DCRbridge1/MIIMwrData [10]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[10])
  );
  defparam \DCRbridge1/dcr_hostWrData[15] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[15]  (
    .ADR0(\DCRbridge1/dataRegLSW [15]),
    .ADR1(\DCRbridge1/MIIMwrData [15]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[15])
  );
  defparam \DCRbridge1/dcrRdD_1[24] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcrRdD_1[24]  (
    .ADR0(\DCRbridge1/dataRegMSW [7]),
    .ADR1(\DCRbridge1/dataRegLSW [7]),
    .ADR2(\DCRbridge1.dataRegLSWrdEn ),
    .O(\DCRbridge1/N_62 )
  );
  defparam \DCRbridge1/dcrRdD_1[17] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcrRdD_1[17]  (
    .ADR0(\DCRbridge1/dataRegMSW [14]),
    .ADR1(\DCRbridge1/dataRegLSW [14]),
    .ADR2(\DCRbridge1.dataRegLSWrdEn ),
    .O(\DCRbridge1/N_69 )
  );
  defparam \DCRbridge1/dcrRdD_1[16] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcrRdD_1[16]  (
    .ADR0(\DCRbridge1/dataRegMSW [15]),
    .ADR1(\DCRbridge1/dataRegLSW [15]),
    .ADR2(\DCRbridge1.dataRegLSWrdEn ),
    .O(\DCRbridge1/N_70 )
  );
  defparam \DCRbridge1/dcrRdD_am[30] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[30]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[1] ),
    .ADR2(\DCRbridge1/cntlReg [1]),
    .O(\DCRbridge1/dcrRdD_am_n[30] )
  );
  defparam \DCRbridge1/dcrRdD_bm[30] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[30]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [1]),
    .ADR2(\DCRbridge1/dataRegMSW [1]),
    .O(\DCRbridge1/dcrRdD_bm_n[30] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[30]  (
    .IA(\DCRbridge1/dcrRdD_am_n[30] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[30] ),
    .O(\DCRbridge1/dcrRdD [30]),
    .SEL(\DCRbridge1/N_121 )
  );
  defparam \DCRbridge1/dcrRdD_am[27] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[27]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[4] ),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .O(\DCRbridge1/dcrRdD_am_n[27] )
  );
  defparam \DCRbridge1/dcrRdD_bm[27] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[27]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [4]),
    .ADR2(\DCRbridge1/dataRegMSW [4]),
    .O(\DCRbridge1/dcrRdD_bm_n[27] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[27]  (
    .IA(\DCRbridge1/dcrRdD_am_n[27] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[27] ),
    .O(\DCRbridge1/dcrRdD [27]),
    .SEL(\DCRbridge1/N_121 )
  );
  defparam \DCRbridge1/dcrRdD_am[26] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[26]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[5] ),
    .ADR2(\DCRbridge1.cntlReg[5] ),
    .O(\DCRbridge1/dcrRdD_am_n[26] )
  );
  defparam \DCRbridge1/dcrRdD_bm[26] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[26]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [5]),
    .ADR2(\DCRbridge1/dataRegMSW [5]),
    .O(\DCRbridge1/dcrRdD_bm_n[26] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[26]  (
    .IA(\DCRbridge1/dcrRdD_am_n[26] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[26] ),
    .O(\DCRbridge1/dcrRdD [26]),
    .SEL(\DCRbridge1/G_5_fast )
  );
  defparam \DCRbridge1/dcrRdD_am[25] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[25]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[6] ),
    .ADR2(\DCRbridge1.cntlReg[6] ),
    .O(\DCRbridge1/dcrRdD_am_n[25] )
  );
  defparam \DCRbridge1/dcrRdD_bm[25] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[25]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [6]),
    .ADR2(\DCRbridge1/dataRegMSW [6]),
    .O(\DCRbridge1/dcrRdD_bm_n[25] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[25]  (
    .IA(\DCRbridge1/dcrRdD_am_n[25] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[25] ),
    .O(\DCRbridge1/dcrRdD [25]),
    .SEL(\DCRbridge1/G_5_fast )
  );
  defparam \DCRbridge1/dcrRdD_am[22] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[22]  (
    .ADR0(\DCRbridge1/un36_dcrRdD_fast ),
    .ADR1(\DCRbridge1/RDYstatus[9] ),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .O(\DCRbridge1/dcrRdD_am_n[22] )
  );
  defparam \DCRbridge1/dcrRdD_bm[22] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[22]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [9]),
    .ADR2(\DCRbridge1/dataRegMSW [9]),
    .O(\DCRbridge1/dcrRdD_bm_n[22] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[22]  (
    .IA(\DCRbridge1/dcrRdD_am_n[22] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[22] ),
    .O(\DCRbridge1/dcrRdD [22]),
    .SEL(\DCRbridge1/G_5_fast )
  );
  defparam \DCRbridge1/dcrRdD_am[21] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[21]  (
    .ADR0(\DCRbridge1/un36_dcrRdD_fast ),
    .ADR1(\DCRbridge1/RDYstatus[10] ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/dcrRdD_am_n[21] )
  );
  defparam \DCRbridge1/dcrRdD_bm[21] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[21]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [10]),
    .ADR2(\DCRbridge1/dataRegMSW [10]),
    .O(\DCRbridge1/dcrRdD_bm_n[21] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[21]  (
    .IA(\DCRbridge1/dcrRdD_am_n[21] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[21] ),
    .O(\DCRbridge1/dcrRdD [21]),
    .SEL(\DCRbridge1/G_5_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[15] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[15]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR1(hostRdD[15]),
    .ADR2(dcrWrDBus[16]),
    .O(\DCRbridge1/DRegMSW_am_n [15])
  );
  defparam \DCRbridge1/DRegMSW_bm[15] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[15]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[47]),
    .ADR2(AddrFilRdDe0[47]),
    .O(\DCRbridge1/DRegMSW_bm_n [15])
  );
  X_MUX2 \DCRbridge1/DRegMSW[15]  (
    .IA(\DCRbridge1/DRegMSW_am_n [15]),
    .IB(\DCRbridge1/DRegMSW_bm_n [15]),
    .O(\DCRbridge1/DRegMSW [15]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/DRegLSW_0[16] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[16]  (
    .ADR0(dcrWrDBus[15]),
    .ADR1(hostAddrFilRdD[16]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_208 )
  );
  defparam \DCRbridge1/DRegLSW_0[17] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[17]  (
    .ADR0(dcrWrDBus[14]),
    .ADR1(hostAddrFilRdD[17]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_209 )
  );
  defparam \DCRbridge1/DRegLSW_0[18] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[18]  (
    .ADR0(dcrWrDBus[13]),
    .ADR1(hostAddrFilRdD[18]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_210 )
  );
  defparam \DCRbridge1/DRegLSW_0[19] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[19]  (
    .ADR0(dcrWrDBus[12]),
    .ADR1(hostAddrFilRdD[19]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_211 )
  );
  defparam \DCRbridge1/DRegLSW_0[20] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[20]  (
    .ADR0(dcrWrDBus[11]),
    .ADR1(hostAddrFilRdD[20]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_212 )
  );
  defparam \DCRbridge1/DRegLSW_0[21] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[21]  (
    .ADR0(dcrWrDBus[10]),
    .ADR1(hostAddrFilRdD[21]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_213 )
  );
  defparam \DCRbridge1/DRegLSW_0[22] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[22]  (
    .ADR0(dcrWrDBus[9]),
    .ADR1(hostAddrFilRdD[22]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_214 )
  );
  defparam \DCRbridge1/DRegLSW_0[23] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[23]  (
    .ADR0(dcrWrDBus[8]),
    .ADR1(hostAddrFilRdD[23]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_fast_fast ),
    .O(\DCRbridge1/N_215 )
  );
  defparam \DCRbridge1/DRegLSW_0[24] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[24]  (
    .ADR0(dcrWrDBus[7]),
    .ADR1(hostAddrFilRdD[24]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_216 )
  );
  defparam \DCRbridge1/DRegLSW_0[25] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[25]  (
    .ADR0(dcrWrDBus[6]),
    .ADR1(hostAddrFilRdD[25]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_217 )
  );
  defparam \DCRbridge1/DRegLSW_0[26] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[26]  (
    .ADR0(dcrWrDBus[5]),
    .ADR1(hostAddrFilRdD[26]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_218 )
  );
  defparam \DCRbridge1/DRegLSW_0[27] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[27]  (
    .ADR0(dcrWrDBus[4]),
    .ADR1(hostAddrFilRdD[27]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_219 )
  );
  defparam \DCRbridge1/DRegLSW_0[28] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[28]  (
    .ADR0(dcrWrDBus[3]),
    .ADR1(hostAddrFilRdD[28]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_220 )
  );
  defparam \DCRbridge1/DRegLSW_0[31] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[31]  (
    .ADR0(dcrWrDBus[0]),
    .ADR1(hostAddrFilRdD[31]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_223 )
  );
  defparam \DCRbridge1/DRegLSW_am[5] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[5]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[5]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[5] ),
    .O(\DCRbridge1/DRegLSW_am_n [5])
  );
  defparam \DCRbridge1/DRegLSW_bm[5] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[5]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[5]),
    .ADR2(dcrWrDBus[26]),
    .O(\DCRbridge1/DRegLSW_bm_n [5])
  );
  X_MUX2 \DCRbridge1/DRegLSW[5]  (
    .IA(\DCRbridge1/DRegLSW_am_n [5]),
    .IB(\DCRbridge1/DRegLSW_bm_n [5]),
    .O(\DCRbridge1/DRegLSW [5]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/DRegLSW_am[7] .INIT = 16'hD888;
  X_LUT4 \DCRbridge1/DRegLSW_am[7]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[7]),
    .ADR2(\DCRbridge1/MIIMwrData [7]),
    .ADR3(\DCRbridge1.rdD_hostIFreg27 ),
    .O(\DCRbridge1/DRegLSW_am_n [7])
  );
  defparam \DCRbridge1/DRegLSW_bm[7] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[7]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[7]),
    .ADR2(dcrWrDBus[24]),
    .O(\DCRbridge1/DRegLSW_bm_n [7])
  );
  X_MUX2 \DCRbridge1/DRegLSW[7]  (
    .IA(\DCRbridge1/DRegLSW_am_n [7]),
    .IB(\DCRbridge1/DRegLSW_bm_n [7]),
    .O(\DCRbridge1/DRegLSW [7]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/DRegLSW_am[9] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[9]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[9]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[9] ),
    .O(\DCRbridge1/DRegLSW_am_n [9])
  );
  defparam \DCRbridge1/DRegLSW_bm[9] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[9]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[9]),
    .ADR2(dcrWrDBus[22]),
    .O(\DCRbridge1/DRegLSW_bm_n [9])
  );
  X_MUX2 \DCRbridge1/DRegLSW[9]  (
    .IA(\DCRbridge1/DRegLSW_am_n [9]),
    .IB(\DCRbridge1/DRegLSW_bm_n [9]),
    .O(\DCRbridge1/DRegLSW [9]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/DRegLSW_am[10] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[10]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[10]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[10] ),
    .O(\DCRbridge1/DRegLSW_am_n [10])
  );
  defparam \DCRbridge1/DRegLSW_bm[10] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[10]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[10]),
    .ADR2(dcrWrDBus[21]),
    .O(\DCRbridge1/DRegLSW_bm_n [10])
  );
  X_MUX2 \DCRbridge1/DRegLSW[10]  (
    .IA(\DCRbridge1/DRegLSW_am_n [10]),
    .IB(\DCRbridge1/DRegLSW_bm_n [10]),
    .O(\DCRbridge1/DRegLSW [10]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/DRegLSW_am[12] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[12]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[12]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[12] ),
    .O(\DCRbridge1/DRegLSW_am_n [12])
  );
  defparam \DCRbridge1/DRegLSW_bm[12] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[12]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[12]),
    .ADR2(dcrWrDBus[19]),
    .O(\DCRbridge1/DRegLSW_bm_n [12])
  );
  X_MUX2 \DCRbridge1/DRegLSW[12]  (
    .IA(\DCRbridge1/DRegLSW_am_n [12]),
    .IB(\DCRbridge1/DRegLSW_bm_n [12]),
    .O(\DCRbridge1/DRegLSW [12]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/DRegLSW_am[13] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[13]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[13]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[13] ),
    .O(\DCRbridge1/DRegLSW_am_n [13])
  );
  defparam \DCRbridge1/DRegLSW_bm[13] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[13]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[13]),
    .ADR2(dcrWrDBus[18]),
    .O(\DCRbridge1/DRegLSW_bm_n [13])
  );
  X_MUX2 \DCRbridge1/DRegLSW[13]  (
    .IA(\DCRbridge1/DRegLSW_am_n [13]),
    .IB(\DCRbridge1/DRegLSW_bm_n [13]),
    .O(\DCRbridge1/DRegLSW [13]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/DRegLSW_am[15] .INIT = 16'hD888;
  X_LUT4 \DCRbridge1/DRegLSW_am[15]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[15]),
    .ADR2(\DCRbridge1/MIIMwrData [15]),
    .ADR3(\DCRbridge1.rdD_hostIFreg27 ),
    .O(\DCRbridge1/DRegLSW_am_n [15])
  );
  defparam \DCRbridge1/DRegLSW_bm[15] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[15]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[15]),
    .ADR2(dcrWrDBus[16]),
    .O(\DCRbridge1/DRegLSW_bm_n [15])
  );
  X_MUX2 \DCRbridge1/DRegLSW[15]  (
    .IA(\DCRbridge1/DRegLSW_am_n [15]),
    .IB(\DCRbridge1/DRegLSW_bm_n [15]),
    .O(\DCRbridge1/DRegLSW [15]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[5] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[5]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [5]),
    .ADR2(\DCRbridge1/IRenable[5] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[5] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[5] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[5]  (
    .ADR0(\DCRbridge1/IRstatus[5] ),
    .ADR1(\DCRbridge1/G_3_0_fast ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[5] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[5]_73  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[5] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[5] ),
    .O(\DCRbridge1/rdD_hostIFreg[5] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[9] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[9]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [9]),
    .ADR2(\DCRbridge1/IRenable[9] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[9] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[9] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[9]  (
    .ADR0(\DCRbridge1/IRstatus[9] ),
    .ADR1(\DCRbridge1/N_387 ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[9] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[9]_74  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[9] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[9] ),
    .O(\DCRbridge1/rdD_hostIFreg[9] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[10] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[10]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [10]),
    .ADR2(\DCRbridge1/IRenable[10] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[10] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[10] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[10]  (
    .ADR0(\DCRbridge1/IRstatus[10] ),
    .ADR1(\DCRbridge1/N_387 ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[10] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[10]_75  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[10] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[10] ),
    .O(\DCRbridge1/rdD_hostIFreg[10] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[12] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[12]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [12]),
    .ADR2(\DCRbridge1/IRenable[12] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[12] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[12] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[12]  (
    .ADR0(\DCRbridge1/IRstatus[12] ),
    .ADR1(\DCRbridge1/N_387 ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[12] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[12]_76  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[12] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[12] ),
    .O(\DCRbridge1/rdD_hostIFreg[12] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[13] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[13]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [13]),
    .ADR2(\DCRbridge1/IRenable[13] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[13] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[13] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[13]  (
    .ADR0(\DCRbridge1/IRstatus[13] ),
    .ADR1(\DCRbridge1/N_387 ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[13] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[13]_77  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[13] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[13] ),
    .O(\DCRbridge1/rdD_hostIFreg[13] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/dcrRdD_1[18] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcrRdD_1[18]  (
    .ADR0(\DCRbridge1/dataRegMSW [13]),
    .ADR1(\DCRbridge1/dataRegLSW [13]),
    .ADR2(\DCRbridge1.dataRegLSWrdEn ),
    .O(\DCRbridge1/N_68 )
  );
  defparam \DCRbridge1/rdyMuxIn1[5]_78 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[5]_78  (
    .ADR0(\DCRbridge1/RDYstatus[5] ),
    .ADR1(dcrWrDBus[26]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[5] )
  );
  defparam \DCRbridge1/dcrRdD_am[23] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[23]  (
    .ADR0(\DCRbridge1/un36_dcrRdD_fast ),
    .ADR1(\DCRbridge1/RDYstatus[8] ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .O(\DCRbridge1/dcrRdD_am_n[23] )
  );
  defparam \DCRbridge1/dcrRdD_bm[23] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[23]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [8]),
    .ADR2(\DCRbridge1/dataRegMSW [8]),
    .O(\DCRbridge1/dcrRdD_bm_n[23] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[23]  (
    .IA(\DCRbridge1/dcrRdD_am_n[23] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[23] ),
    .O(\DCRbridge1/dcrRdD [23]),
    .SEL(\DCRbridge1/G_5_fast )
  );
  defparam \DCRbridge1/dcrRdD_am[29] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[29]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[2] ),
    .ADR2(\DCRbridge1.cntlReg[2] ),
    .O(\DCRbridge1/dcrRdD_am_n[29] )
  );
  defparam \DCRbridge1/dcrRdD_bm[29] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[29]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [2]),
    .ADR2(\DCRbridge1/dataRegMSW [2]),
    .O(\DCRbridge1/dcrRdD_bm_n[29] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[29]  (
    .IA(\DCRbridge1/dcrRdD_am_n[29] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[29] ),
    .O(\DCRbridge1/dcrRdD [29]),
    .SEL(\DCRbridge1/N_121 )
  );
  defparam \DCRbridge1/dcrRdD_1[19] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcrRdD_1[19]  (
    .ADR0(\DCRbridge1/dataRegMSW [12]),
    .ADR1(\DCRbridge1/dataRegLSW [12]),
    .ADR2(\DCRbridge1.dataRegLSWrdEn ),
    .O(\DCRbridge1/N_67 )
  );
  defparam \DCRbridge1/dcr_hostWrData[12] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[12]  (
    .ADR0(\DCRbridge1/dataRegLSW [12]),
    .ADR1(\DCRbridge1/MIIMwrData [12]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[12])
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[14] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[14]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [14]),
    .ADR2(\DCRbridge1/IRenable[14] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[14] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[14] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[14]  (
    .ADR0(\DCRbridge1/IRstatus[14] ),
    .ADR1(\DCRbridge1/N_387 ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[14] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[14]_79  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[14] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[14] ),
    .O(\DCRbridge1/rdD_hostIFreg[14] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/DRegLSW_am[14] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[14]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[14]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[14] ),
    .O(\DCRbridge1/DRegLSW_am_n [14])
  );
  defparam \DCRbridge1/DRegLSW_bm[14] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[14]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[14]),
    .ADR2(dcrWrDBus[17]),
    .O(\DCRbridge1/DRegLSW_bm_n [14])
  );
  X_MUX2 \DCRbridge1/DRegLSW[14]  (
    .IA(\DCRbridge1/DRegLSW_am_n [14]),
    .IB(\DCRbridge1/DRegLSW_bm_n [14]),
    .O(\DCRbridge1/DRegLSW [14]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/DRegMSW_am[14] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[14]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR1(hostRdD[14]),
    .ADR2(dcrWrDBus[17]),
    .O(\DCRbridge1/DRegMSW_am_n [14])
  );
  defparam \DCRbridge1/DRegMSW_bm[14] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[14]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[46]),
    .ADR2(AddrFilRdDe0[46]),
    .O(\DCRbridge1/DRegMSW_bm_n [14])
  );
  X_MUX2 \DCRbridge1/DRegMSW[14]  (
    .IA(\DCRbridge1/DRegMSW_am_n [14]),
    .IB(\DCRbridge1/DRegMSW_bm_n [14]),
    .O(\DCRbridge1/DRegMSW [14]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/rdyMuxIn1[14]_80 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[14]_80  (
    .ADR0(\DCRbridge1/RDYstatus[14] ),
    .ADR1(dcrWrDBus[17]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[14] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[11] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[11]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [11]),
    .ADR2(\DCRbridge1/IRenable[11] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[11] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[11] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[11]  (
    .ADR0(\DCRbridge1/IRstatus[11] ),
    .ADR1(\DCRbridge1/N_387 ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[11] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[11]_81  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[11] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[11] ),
    .O(\DCRbridge1/rdD_hostIFreg[11] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/DRegLSW_am[11] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[11]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[11]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[11] ),
    .O(\DCRbridge1/DRegLSW_am_n [11])
  );
  defparam \DCRbridge1/DRegLSW_bm[11] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[11]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[11]),
    .ADR2(dcrWrDBus[20]),
    .O(\DCRbridge1/DRegLSW_bm_n [11])
  );
  X_MUX2 \DCRbridge1/DRegLSW[11]  (
    .IA(\DCRbridge1/DRegLSW_am_n [11]),
    .IB(\DCRbridge1/DRegLSW_bm_n [11]),
    .O(\DCRbridge1/DRegLSW [11]),
    .SEL(\DCRbridge1.N_292_rep1 )
  );
  defparam \DCRbridge1/dcrRdD_1[20] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcrRdD_1[20]  (
    .ADR0(\DCRbridge1/dataRegMSW [11]),
    .ADR1(\DCRbridge1/dataRegLSW [11]),
    .ADR2(\DCRbridge1.dataRegLSWrdEn ),
    .O(\DCRbridge1/N_66 )
  );
  defparam \DCRbridge1/rdyMuxIn1[11]_82 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[11]_82  (
    .ADR0(\DCRbridge1/RDYstatus[11] ),
    .ADR1(dcrWrDBus[20]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[11] )
  );
  defparam \DCRbridge1/DRegMSW_am[13] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[13]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR1(hostRdD[13]),
    .ADR2(dcrWrDBus[18]),
    .O(\DCRbridge1/DRegMSW_am_n [13])
  );
  defparam \DCRbridge1/DRegMSW_bm[13] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[13]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[45]),
    .ADR2(AddrFilRdDe0[45]),
    .O(\DCRbridge1/DRegMSW_bm_n [13])
  );
  X_MUX2 \DCRbridge1/DRegMSW[13]  (
    .IA(\DCRbridge1/DRegMSW_am_n [13]),
    .IB(\DCRbridge1/DRegMSW_bm_n [13]),
    .O(\DCRbridge1/DRegMSW [13]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/DRegMSW_am[12] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[12]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR1(hostRdD[12]),
    .ADR2(dcrWrDBus[19]),
    .O(\DCRbridge1/DRegMSW_am_n [12])
  );
  defparam \DCRbridge1/DRegMSW_bm[12] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[12]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[44]),
    .ADR2(AddrFilRdDe0[44]),
    .O(\DCRbridge1/DRegMSW_bm_n [12])
  );
  X_MUX2 \DCRbridge1/DRegMSW[12]  (
    .IA(\DCRbridge1/DRegMSW_am_n [12]),
    .IB(\DCRbridge1/DRegMSW_bm_n [12]),
    .O(\DCRbridge1/DRegMSW [12]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/DRegMSW_am[11] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[11]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR1(hostRdD[11]),
    .ADR2(dcrWrDBus[20]),
    .O(\DCRbridge1/DRegMSW_am_n [11])
  );
  defparam \DCRbridge1/DRegMSW_bm[11] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[11]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[43]),
    .ADR2(AddrFilRdDe0[43]),
    .O(\DCRbridge1/DRegMSW_bm_n [11])
  );
  X_MUX2 \DCRbridge1/DRegMSW[11]  (
    .IA(\DCRbridge1/DRegMSW_am_n [11]),
    .IB(\DCRbridge1/DRegMSW_bm_n [11]),
    .O(\DCRbridge1/DRegMSW [11]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/DRegMSW_am[10] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[10]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 ),
    .ADR1(hostRdD[10]),
    .ADR2(dcrWrDBus[21]),
    .O(\DCRbridge1/DRegMSW_am_n [10])
  );
  defparam \DCRbridge1/DRegMSW_bm[10] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[10]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[42]),
    .ADR2(AddrFilRdDe0[42]),
    .O(\DCRbridge1/DRegMSW_bm_n [10])
  );
  X_MUX2 \DCRbridge1/DRegMSW[10]  (
    .IA(\DCRbridge1/DRegMSW_am_n [10]),
    .IB(\DCRbridge1/DRegMSW_bm_n [10]),
    .O(\DCRbridge1/DRegMSW [10]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/DRegMSW_am[9] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[9]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[9]),
    .ADR2(dcrWrDBus[22]),
    .O(\DCRbridge1/DRegMSW_am_n [9])
  );
  defparam \DCRbridge1/DRegMSW_bm[9] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[9]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[41]),
    .ADR2(AddrFilRdDe0[41]),
    .O(\DCRbridge1/DRegMSW_bm_n [9])
  );
  X_MUX2 \DCRbridge1/DRegMSW[9]  (
    .IA(\DCRbridge1/DRegMSW_am_n [9]),
    .IB(\DCRbridge1/DRegMSW_bm_n [9]),
    .O(\DCRbridge1/DRegMSW [9]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_rep1 )
  );
  defparam \DCRbridge1/DRegMSW_am[7] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[7]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[7]),
    .ADR2(dcrWrDBus[24]),
    .O(\DCRbridge1/DRegMSW_am_n [7])
  );
  defparam \DCRbridge1/DRegMSW_bm[7] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[7]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[39]),
    .ADR2(AddrFilRdDe0[39]),
    .O(\DCRbridge1/DRegMSW_bm_n [7])
  );
  X_MUX2 \DCRbridge1/DRegMSW[7]  (
    .IA(\DCRbridge1/DRegMSW_am_n [7]),
    .IB(\DCRbridge1/DRegMSW_bm_n [7]),
    .O(\DCRbridge1/DRegMSW [7]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[6] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[6]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[6]),
    .ADR2(dcrWrDBus[25]),
    .O(\DCRbridge1/DRegMSW_am_n [6])
  );
  defparam \DCRbridge1/DRegMSW_bm[6] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[6]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[38]),
    .ADR2(AddrFilRdDe0[38]),
    .O(\DCRbridge1/DRegMSW_bm_n [6])
  );
  X_MUX2 \DCRbridge1/DRegMSW[6]  (
    .IA(\DCRbridge1/DRegMSW_am_n [6]),
    .IB(\DCRbridge1/DRegMSW_bm_n [6]),
    .O(\DCRbridge1/DRegMSW [6]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[5] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[5]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[5]),
    .ADR2(dcrWrDBus[26]),
    .O(\DCRbridge1/DRegMSW_am_n [5])
  );
  defparam \DCRbridge1/DRegMSW_bm[5] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[5]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[37]),
    .ADR2(AddrFilRdDe0[37]),
    .O(\DCRbridge1/DRegMSW_bm_n [5])
  );
  X_MUX2 \DCRbridge1/DRegMSW[5]  (
    .IA(\DCRbridge1/DRegMSW_am_n [5]),
    .IB(\DCRbridge1/DRegMSW_bm_n [5]),
    .O(\DCRbridge1/DRegMSW [5]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[4] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[4]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[4]),
    .ADR2(dcrWrDBus[27]),
    .O(\DCRbridge1/DRegMSW_am_n [4])
  );
  defparam \DCRbridge1/DRegMSW_bm[4] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[4]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[36]),
    .ADR2(AddrFilRdDe0[36]),
    .O(\DCRbridge1/DRegMSW_bm_n [4])
  );
  X_MUX2 \DCRbridge1/DRegMSW[4]  (
    .IA(\DCRbridge1/DRegMSW_am_n [4]),
    .IB(\DCRbridge1/DRegMSW_bm_n [4]),
    .O(\DCRbridge1/DRegMSW [4]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[6] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[6]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [6]),
    .ADR2(\DCRbridge1/IRenable[6] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[6] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[6] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[6]  (
    .ADR0(\DCRbridge1/IRstatus[6] ),
    .ADR1(\DCRbridge1/G_3_0_fast ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[6] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[6]_83  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[6] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[6] ),
    .O(\DCRbridge1/rdD_hostIFreg[6] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/DRegLSW_am[6] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[6]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[6]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[6] ),
    .O(\DCRbridge1/DRegLSW_am_n [6])
  );
  defparam \DCRbridge1/DRegLSW_bm[6] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[6]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[6]),
    .ADR2(dcrWrDBus[25]),
    .O(\DCRbridge1/DRegLSW_bm_n [6])
  );
  X_MUX2 \DCRbridge1/DRegLSW[6]  (
    .IA(\DCRbridge1/DRegLSW_am_n [6]),
    .IB(\DCRbridge1/DRegLSW_bm_n [6]),
    .O(\DCRbridge1/DRegLSW [6]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/rdyMuxIn1[6]_84 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[6]_84  (
    .ADR0(\DCRbridge1/RDYstatus[6] ),
    .ADR1(dcrWrDBus[25]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[6] )
  );
  defparam \DCRbridge1/dcr_hostWrData[2] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[2]  (
    .ADR0(\DCRbridge1/dataRegLSW [2]),
    .ADR1(\DCRbridge1/MIIMwrData [2]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[2])
  );
  defparam \DCRbridge1/un101_IRmuxIn1_85 .INIT = 8'h08;
  X_LUT3 \DCRbridge1/un101_IRmuxIn1_85  (
    .ADR0(\DCRbridge1/IRenable[2] ),
    .ADR1(\DCRbridge1.MIIMwrDone ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un101_IRmuxIn1 )
  );
  defparam \DCRbridge1/dcrRdD_am[31] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[31]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[0] ),
    .ADR2(\DCRbridge1/cntlReg [0]),
    .O(\DCRbridge1/dcrRdD_am_n[31] )
  );
  defparam \DCRbridge1/dcrRdD_bm[31] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[31]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [0]),
    .ADR2(\DCRbridge1/dataRegMSW [0]),
    .O(\DCRbridge1/dcrRdD_bm_n[31] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[31]  (
    .IA(\DCRbridge1/dcrRdD_am_n[31] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[31] ),
    .O(\DCRbridge1/dcrRdD [31]),
    .SEL(\DCRbridge1/N_121 )
  );
  defparam \DCRbridge1/dcr_hostWrData[1] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[1]  (
    .ADR0(\DCRbridge1/dataRegLSW [1]),
    .ADR1(\DCRbridge1/MIIMwrData [1]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[1])
  );
  defparam \DCRbridge1/DRegLSW_am[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[0]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[0]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[0] ),
    .O(\DCRbridge1/DRegLSW_am_n [0])
  );
  defparam \DCRbridge1/DRegLSW_bm[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[0]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[0]),
    .ADR2(dcrWrDBus[31]),
    .O(\DCRbridge1/DRegLSW_bm_n [0])
  );
  X_MUX2 \DCRbridge1/DRegLSW[0]  (
    .IA(\DCRbridge1/DRegLSW_am_n [0]),
    .IB(\DCRbridge1/DRegLSW_bm_n [0]),
    .O(\DCRbridge1/DRegLSW [0]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[0]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [0]),
    .ADR2(\DCRbridge1/IRenable[0] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[0] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[0] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[0]  (
    .ADR0(\DCRbridge1/IRstatus[0] ),
    .ADR1(\DCRbridge1/G_3_0_fast ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[0] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[0]_86  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[0] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[0] ),
    .O(\DCRbridge1/rdD_hostIFreg[0] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/DRegLSW_am[2] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[2]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[2]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[2] ),
    .O(\DCRbridge1/DRegLSW_am_n [2])
  );
  defparam \DCRbridge1/DRegLSW_bm[2] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[2]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[2]),
    .ADR2(dcrWrDBus[29]),
    .O(\DCRbridge1/DRegLSW_bm_n [2])
  );
  X_MUX2 \DCRbridge1/DRegLSW[2]  (
    .IA(\DCRbridge1/DRegLSW_am_n [2]),
    .IB(\DCRbridge1/DRegLSW_bm_n [2]),
    .O(\DCRbridge1/DRegLSW [2]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[2] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[2]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [2]),
    .ADR2(\DCRbridge1/IRenable[2] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[2] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[2] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[2]  (
    .ADR0(\DCRbridge1/IRstatus[2] ),
    .ADR1(\DCRbridge1/G_3_0_fast ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[2] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[2]_87  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[2] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[2] ),
    .O(\DCRbridge1/rdD_hostIFreg[2] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/DRegMSW_am[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[0]  (
    .ADR0(\DCRbridge1.MSWinWrEn ),
    .ADR1(dcrWrDBus[31]),
    .ADR2(hostRdD[0]),
    .O(\DCRbridge1/DRegMSW_am_n [0])
  );
  defparam \DCRbridge1/DRegMSW_bm[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[0]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[32]),
    .ADR2(AddrFilRdDe0[32]),
    .O(\DCRbridge1/DRegMSW_bm_n [0])
  );
  X_MUX2 \DCRbridge1/DRegMSW[0]  (
    .IA(\DCRbridge1/DRegMSW_am_n [0]),
    .IB(\DCRbridge1/DRegMSW_bm_n [0]),
    .O(\DCRbridge1/DRegMSW [0]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[1] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[1]  (
    .ADR0(\DCRbridge1.MSWinWrEn ),
    .ADR1(dcrWrDBus[30]),
    .ADR2(hostRdD[1]),
    .O(\DCRbridge1/DRegMSW_am_n [1])
  );
  defparam \DCRbridge1/DRegMSW_bm[1] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[1]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[33]),
    .ADR2(AddrFilRdDe0[33]),
    .O(\DCRbridge1/DRegMSW_bm_n [1])
  );
  X_MUX2 \DCRbridge1/DRegMSW[1]  (
    .IA(\DCRbridge1/DRegMSW_am_n [1]),
    .IB(\DCRbridge1/DRegMSW_bm_n [1]),
    .O(\DCRbridge1/DRegMSW [1]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[2] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[2]  (
    .ADR0(\DCRbridge1.MSWinWrEn ),
    .ADR1(dcrWrDBus[29]),
    .ADR2(hostRdD[2]),
    .O(\DCRbridge1/DRegMSW_am_n [2])
  );
  defparam \DCRbridge1/DRegMSW_bm[2] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[2]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[34]),
    .ADR2(AddrFilRdDe0[34]),
    .O(\DCRbridge1/DRegMSW_bm_n [2])
  );
  X_MUX2 \DCRbridge1/DRegMSW[2]  (
    .IA(\DCRbridge1/DRegMSW_am_n [2]),
    .IB(\DCRbridge1/DRegMSW_bm_n [2]),
    .O(\DCRbridge1/DRegMSW [2]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/dcrWrRDYstatusEn_1 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/dcrWrRDYstatusEn_1  (
    .ADR0(\DCRbridge1.dcrABusReg[8] ),
    .ADR1(\DCRbridge1.dcrABusReg[9] ),
    .O(\DCRbridge1/RDYstatusRdEn_1 )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[1] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[1]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [1]),
    .ADR2(\DCRbridge1/IRenable[1] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[1] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[1] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[1]  (
    .ADR0(\DCRbridge1/IRstatus[1] ),
    .ADR1(\DCRbridge1/G_3_0_fast ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[1] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[1]_88  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[1] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[1] ),
    .O(\DCRbridge1/rdD_hostIFreg[1] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/DRegLSW_am[1] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[1]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[1]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[1] ),
    .O(\DCRbridge1/DRegLSW_am_n [1])
  );
  defparam \DCRbridge1/DRegLSW_bm[1] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[1]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[1]),
    .ADR2(dcrWrDBus[30]),
    .O(\DCRbridge1/DRegLSW_bm_n [1])
  );
  X_MUX2 \DCRbridge1/DRegLSW[1]  (
    .IA(\DCRbridge1/DRegLSW_am_n [1]),
    .IB(\DCRbridge1/DRegLSW_bm_n [1]),
    .O(\DCRbridge1/DRegLSW [1]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/DRegLSW_0[30] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[30]  (
    .ADR0(dcrWrDBus[1]),
    .ADR1(hostAddrFilRdD[30]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_222 )
  );
  defparam \DCRbridge1/DRegLSW_0[29] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/DRegLSW_0[29]  (
    .ADR0(dcrWrDBus[2]),
    .ADR1(hostAddrFilRdD[29]),
    .ADR2(\DCRbridge1/un1_LSWinWrEn_2_iso ),
    .O(\DCRbridge1/N_221 )
  );
  defparam \DCRbridge1/dcrRdDBus[1] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[1]  (
    .ADR0(dcrWrDBus[1]),
    .ADR1(\DCRbridge1/dcrRdD_reg [1]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[1])
  );
  defparam \DCRbridge1/dcrRdDBus[2] .INIT = 16'hCAAA;
  X_LUT4 \DCRbridge1/dcrRdDBus[2]  (
    .ADR0(dcrWrDBus[2]),
    .ADR1(\DCRbridge1/dcrRdD_reg [2]),
    .ADR2(dcrRead),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(dcrRdDBus[2])
  );
  defparam \DCRbridge1/un119_IRmuxIn1_89 .INIT = 8'h08;
  X_LUT3 \DCRbridge1/un119_IRmuxIn1_89  (
    .ADR0(\DCRbridge1/IRenable[0] ),
    .ADR1(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un119_IRmuxIn1 )
  );
  defparam \DCRbridge1/un92_IRmuxIn1_90 .INIT = 16'h0200;
  X_LUT4 \DCRbridge1/un92_IRmuxIn1_90  (
    .ADR0(\DCRbridge1/IRenable[3] ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .O(\DCRbridge1/un92_IRmuxIn1 )
  );
  defparam \DCRbridge1/DRegLSW_am[3] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[3]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[3]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[3] ),
    .O(\DCRbridge1/DRegLSW_am_n [3])
  );
  defparam \DCRbridge1/DRegLSW_bm[3] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[3]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[3]),
    .ADR2(dcrWrDBus[28]),
    .O(\DCRbridge1/DRegLSW_bm_n [3])
  );
  X_MUX2 \DCRbridge1/DRegLSW[3]  (
    .IA(\DCRbridge1/DRegLSW_am_n [3]),
    .IB(\DCRbridge1/DRegLSW_bm_n [3]),
    .O(\DCRbridge1/DRegLSW [3]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/rdD_hostIFreg_0[3] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_0[3]  (
    .ADR0(\DCRbridge1/IRenable[3] ),
    .ADR1(\DCRbridge1/MIIMwrData [3]),
    .ADR2(G_2_0_0_and2_fast),
    .O(\DCRbridge1/N_376 )
  );
  defparam \DCRbridge1/rdD_hostIFreg[3]_91 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdD_hostIFreg[3]_91  (
    .ADR0(\DCRbridge1/N_376 ),
    .ADR1(\DCRbridge1/IRstatus[3] ),
    .ADR2(\DCRbridge1.IRstatusRE ),
    .O(\DCRbridge1/rdD_hostIFreg[3] )
  );
  defparam \DCRbridge1/un82_IRmuxIn1_92 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/un82_IRmuxIn1_92  (
    .ADR0(\DCRbridge1/un84_rdyMuxIn3 ),
    .ADR1(\DCRbridge1/IRenable[4] ),
    .O(\DCRbridge1/un82_IRmuxIn1 )
  );
  defparam \DCRbridge1/DRegLSW_am[4] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[4]  (
    .ADR0(N_10_i_fast_fast),
    .ADR1(hostRdD[4]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[4] ),
    .O(\DCRbridge1/DRegLSW_am_n [4])
  );
  defparam \DCRbridge1/DRegLSW_bm[4] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[4]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2_fast ),
    .ADR1(hostAddrFilRdD[4]),
    .ADR2(dcrWrDBus[27]),
    .O(\DCRbridge1/DRegLSW_bm_n [4])
  );
  X_MUX2 \DCRbridge1/DRegLSW[4]  (
    .IA(\DCRbridge1/DRegLSW_am_n [4]),
    .IB(\DCRbridge1/DRegLSW_bm_n [4]),
    .O(\DCRbridge1/DRegLSW [4]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/rdD_hostIFreg_am[4] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_am[4]  (
    .ADR0(\DCRbridge1.MIIMwrDataRE ),
    .ADR1(\DCRbridge1/MIIMwrData [4]),
    .ADR2(\DCRbridge1/IRenable[4] ),
    .O(\DCRbridge1/rdD_hostIFreg_am_n[4] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_bm[4] .INIT = 4'h2;
  X_LUT2 \DCRbridge1/rdD_hostIFreg_bm[4]  (
    .ADR0(\DCRbridge1/IRstatus[4] ),
    .ADR1(\DCRbridge1/G_3_0_fast ),
    .O(\DCRbridge1/rdD_hostIFreg_bm_n[4] )
  );
  X_MUX2 \DCRbridge1/rdD_hostIFreg[4]_93  (
    .IA(\DCRbridge1/rdD_hostIFreg_am_n[4] ),
    .IB(\DCRbridge1/rdD_hostIFreg_bm_n[4] ),
    .O(\DCRbridge1/rdD_hostIFreg[4] ),
    .SEL(\DCRbridge1.IRstatusRE )
  );
  defparam \DCRbridge1/un64_IRmuxIn1_94 .INIT = 16'h0200;
  X_LUT4 \DCRbridge1/un64_IRmuxIn1_94  (
    .ADR0(\DCRbridge1/IRenable[6] ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1/un64_IRmuxIn1 )
  );
  defparam \DCRbridge1/un55_IRmuxIn1_95 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/un55_IRmuxIn1_95  (
    .ADR0(\DCRbridge1/IRenable[8] ),
    .ADR1(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un55_IRmuxIn1 )
  );
  defparam \DCRbridge1/DRegMSW_am[3] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[3]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[3]),
    .ADR2(dcrWrDBus[28]),
    .O(\DCRbridge1/DRegMSW_am_n [3])
  );
  defparam \DCRbridge1/DRegMSW_bm[3] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[3]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[35]),
    .ADR2(AddrFilRdDe0[35]),
    .O(\DCRbridge1/DRegMSW_bm_n [3])
  );
  X_MUX2 \DCRbridge1/DRegMSW[3]  (
    .IA(\DCRbridge1/DRegMSW_am_n [3]),
    .IB(\DCRbridge1/DRegMSW_bm_n [3]),
    .O(\DCRbridge1/DRegMSW [3]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegMSW_am[8] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_am[8]  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_iso_fast ),
    .ADR1(hostRdD[8]),
    .ADR2(dcrWrDBus[23]),
    .O(\DCRbridge1/DRegMSW_am_n [8])
  );
  defparam \DCRbridge1/DRegMSW_bm[8] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegMSW_bm[8]  (
    .ADR0(emac1SelReg),
    .ADR1(AddrFilRdDe1[40]),
    .ADR2(AddrFilRdDe0[40]),
    .O(\DCRbridge1/DRegMSW_bm_n [8])
  );
  X_MUX2 \DCRbridge1/DRegMSW[8]  (
    .IA(\DCRbridge1/DRegMSW_am_n [8]),
    .IB(\DCRbridge1/DRegMSW_bm_n [8]),
    .O(\DCRbridge1/DRegMSW [8]),
    .SEL(\DCRbridge1.un1_dcr_AFcamRdSel_2_fast )
  );
  defparam \DCRbridge1/DRegLSW_am[8] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_am[8]  (
    .ADR0(N_10_i_iso),
    .ADR1(hostRdD[8]),
    .ADR2(\DCRbridge1/rdD_hostIFreg[8] ),
    .O(\DCRbridge1/DRegLSW_am_n [8])
  );
  defparam \DCRbridge1/DRegLSW_bm[8] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/DRegLSW_bm[8]  (
    .ADR0(\DCRbridge1/un1_LSWinWrEn_2 ),
    .ADR1(hostAddrFilRdD[8]),
    .ADR2(dcrWrDBus[23]),
    .O(\DCRbridge1/DRegLSW_bm_n [8])
  );
  X_MUX2 \DCRbridge1/DRegLSW[8]  (
    .IA(\DCRbridge1/DRegLSW_am_n [8]),
    .IB(\DCRbridge1/DRegLSW_bm_n [8]),
    .O(\DCRbridge1/DRegLSW [8]),
    .SEL(\DCRbridge1.N_292_fast )
  );
  defparam \DCRbridge1/IRmuxIn1_96 .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/IRmuxIn1_96  (
    .ADR0(\DCRbridge1/IRenable[14] ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1/IRmuxIn1 )
  );
  defparam \DCRbridge1/un73_IRmuxIn1_97 .INIT = 16'h0200;
  X_LUT4 \DCRbridge1/un73_IRmuxIn1_97  (
    .ADR0(\DCRbridge1/IRenable[5] ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/un73_IRmuxIn1 )
  );
  defparam \DCRbridge1/G_3_0 .INIT = 4'h1;
  X_LUT2 \DCRbridge1/G_3_0  (
    .ADR0(G_2_0_0_and2_fast),
    .ADR1(G_4_0_0_and2_fast),
    .O(\DCRbridge1/N_387 )
  );
  defparam \DCRbridge1/rdD_hostIFreg[8]_98 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdD_hostIFreg[8]_98  (
    .ADR0(\DCRbridge1/N_380 ),
    .ADR1(\DCRbridge1/IRstatus[8] ),
    .ADR2(\DCRbridge1.IRstatusRE ),
    .O(\DCRbridge1/rdD_hostIFreg[8] )
  );
  defparam \DCRbridge1/rdD_hostIFreg_0[8] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdD_hostIFreg_0[8]  (
    .ADR0(\DCRbridge1/IRenable[8] ),
    .ADR1(\DCRbridge1/MIIMwrData [8]),
    .ADR2(\DCRbridge1.MIIMwrDataRE ),
    .O(\DCRbridge1/N_380 )
  );
  defparam \DCRbridge1/dcr_hostWrData[8] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[8]  (
    .ADR0(\DCRbridge1/dataRegLSW [8]),
    .ADR1(\DCRbridge1/MIIMwrData [8]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[8])
  );
  defparam \DCRbridge1/un110_IRmuxIn1_99 .INIT = 8'h08;
  X_LUT3 \DCRbridge1/un110_IRmuxIn1_99  (
    .ADR0(\DCRbridge1/IRenable[1] ),
    .ADR1(dRegLSWwe_miim),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un110_IRmuxIn1 )
  );
  defparam \DCRbridge1/un46_IRmuxIn1_100 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/un46_IRmuxIn1_100  (
    .ADR0(\DCRbridge1/IRenable[9] ),
    .ADR1(dRegLSWwe_miim),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un46_IRmuxIn1 )
  );
  defparam \DCRbridge1/un37_IRmuxIn1_101 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/un37_IRmuxIn1_101  (
    .ADR0(\DCRbridge1/IRenable[10] ),
    .ADR1(\DCRbridge1.MIIMwrDone ),
    .ADR2(dcr_emac1Sel),
    .O(\DCRbridge1/un37_IRmuxIn1 )
  );
  defparam \DCRbridge1/un28_IRmuxIn1_102 .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/un28_IRmuxIn1_102  (
    .ADR0(\DCRbridge1/IRenable[11] ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .O(\DCRbridge1/un28_IRmuxIn1 )
  );
  defparam \DCRbridge1/un9_IRmuxIn1_103 .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/un9_IRmuxIn1_103  (
    .ADR0(\DCRbridge1/IRenable[13] ),
    .ADR1(dcr_emac1Sel),
    .ADR2(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/un9_IRmuxIn1 )
  );
  defparam \DCRbridge1/dcr_hostWrData[0] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[0]  (
    .ADR0(\DCRbridge1/dataRegLSW [0]),
    .ADR1(\DCRbridge1/MIIMwrData [0]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[0])
  );
  defparam \DCRbridge1/dcr_hostWrData[3] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[3]  (
    .ADR0(\DCRbridge1/dataRegLSW [3]),
    .ADR1(\DCRbridge1/MIIMwrData [3]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[3])
  );
  defparam \DCRbridge1/dcr_hostWrData[5] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[5]  (
    .ADR0(\DCRbridge1/dataRegLSW [5]),
    .ADR1(\DCRbridge1/MIIMwrData [5]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[5])
  );
  defparam \DCRbridge1/dcr_hostWrData[11] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[11]  (
    .ADR0(\DCRbridge1/dataRegLSW [11]),
    .ADR1(\DCRbridge1/MIIMwrData [11]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[11])
  );
  defparam \DCRbridge1/dcr_hostWrData[13] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[13]  (
    .ADR0(\DCRbridge1/dataRegLSW [13]),
    .ADR1(\DCRbridge1/MIIMwrData [13]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[13])
  );
  defparam \DCRbridge1/dcr_hostWrData[14] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[14]  (
    .ADR0(\DCRbridge1/dataRegLSW [14]),
    .ADR1(\DCRbridge1/MIIMwrData [14]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[14])
  );
  defparam \DCRbridge1/dcr_hostWrData[7] .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/dcr_hostWrData[7]  (
    .ADR0(\DCRbridge1/dataRegLSW [7]),
    .ADR1(\DCRbridge1/MIIMwrData [7]),
    .ADR2(\DCRbridge1/currentState_iso [1]),
    .O(dcr_hostWrData[7])
  );
  defparam \DCRbridge1/rdyMuxIn1[3]_104 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[3]_104  (
    .ADR0(\DCRbridge1/RDYstatus[3] ),
    .ADR1(dcrWrDBus[28]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[3] )
  );
  defparam \DCRbridge1/dcrRdD_am[28] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_am[28]  (
    .ADR0(\DCRbridge1/un36_dcrRdD ),
    .ADR1(\DCRbridge1/RDYstatus[3] ),
    .ADR2(\DCRbridge1.cntlReg[3] ),
    .O(\DCRbridge1/dcrRdD_am_n[28] )
  );
  defparam \DCRbridge1/dcrRdD_bm[28] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/dcrRdD_bm[28]  (
    .ADR0(\DCRbridge1/dataRegLSWrdEn_iso ),
    .ADR1(\DCRbridge1/dataRegLSW [3]),
    .ADR2(\DCRbridge1/dataRegMSW [3]),
    .O(\DCRbridge1/dcrRdD_bm_n[28] )
  );
  X_MUX2 \DCRbridge1/dcrRdD[28]  (
    .IA(\DCRbridge1/dcrRdD_am_n[28] ),
    .IB(\DCRbridge1/dcrRdD_bm_n[28] ),
    .O(\DCRbridge1/dcrRdD [28]),
    .SEL(\DCRbridge1/N_121 )
  );
  defparam \DCRbridge1/un36_dcrRdD_105 .INIT = 8'h7F;
  X_LUT3 \DCRbridge1/un36_dcrRdD_105  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus_fast ),
    .ADR1(\DCRbridge1/dcrRdOutEn ),
    .ADR2(\DCRbridge1.dcrEn ),
    .O(\DCRbridge1/un36_dcrRdD )
  );
  defparam \DCRbridge1/un3_dcrEn_3 .INIT = 4'h6;
  X_LUT2 \DCRbridge1/un3_dcrEn_3  (
    .ADR0(TIE_dcrAddr[4]),
    .ADR1(\DCRbridge1/dcrABusReg [4]),
    .O(\DCRbridge1.un3_dcrEn_3 )
  );
  defparam \DCRbridge1/un3_dcrEn_NE_3 .INIT = 16'h6FF6;
  X_LUT4 \DCRbridge1/un3_dcrEn_NE_3  (
    .ADR0(\DCRbridge1/dcrABusReg [3]),
    .ADR1(TIE_dcrAddr[3]),
    .ADR2(\DCRbridge1/dcrABusReg [2]),
    .ADR3(TIE_dcrAddr[2]),
    .O(\DCRbridge1.un3_dcrEn_NE_3 )
  );
  defparam \DCRbridge1/dcrWrEn_ack .INIT = 16'hAAEA;
  X_LUT4 \DCRbridge1/dcrWrEn_ack  (
    .ADR0(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR1(\DCRbridge1.dcrWrEn_1 ),
    .ADR2(\DCRbridge1/RDYstatusRdEn_1 ),
    .ADR3(\DCRbridge1.dcrWriteReg2 ),
    .O(\DCRbridge1.dcrWrEn_ack )
  );
  defparam \DCRbridge1/dcrEn_notRDYstatus_106 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/dcrEn_notRDYstatus_106  (
    .ADR0(\DCRbridge1.dcrEn ),
    .ADR1(\DCRbridge1/RDYstatusRdEn_1 ),
    .O(\DCRbridge1/dcrEn_notRDYstatus )
  );
  defparam \DCRbridge1/un123_rdyMuxIn2_107 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/un123_rdyMuxIn2_107  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1/StatsRd ),
    .O(\DCRbridge1/un123_rdyMuxIn2 )
  );
  defparam \DCRbridge1/un54_rdyMuxIn2_108 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/un54_rdyMuxIn2_108  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1/StatsRd ),
    .O(\DCRbridge1/un54_rdyMuxIn2 )
  );
  defparam \DCRbridge1/AFcamRdDoneE1_109 .INIT = 8'h20;
  X_LUT3 \DCRbridge1/AFcamRdDoneE1_109  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1/currentState_2 [0]),
    .ADR2(\DCRbridge1/currentState_2 [1]),
    .O(\DCRbridge1/AFcamRdDoneE1 )
  );
  defparam \DCRbridge1/AddrFilWrDoneE1_110 .INIT = 8'h20;
  X_LUT3 \DCRbridge1/AddrFilWrDoneE1_110  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .ADR2(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .O(\DCRbridge1/AddrFilWrDoneE1 )
  );
  defparam \DCRbridge1/un84_rdyMuxIn3_111 .INIT = 8'h54;
  X_LUT3 \DCRbridge1/un84_rdyMuxIn3_111  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1/AddrFilWrDone ),
    .ADR2(\DCRbridge1/AFcamRdDone ),
    .O(\DCRbridge1/un84_rdyMuxIn3 )
  );
  defparam \DCRbridge1/rdyMuxIn1[4]_112 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[4]_112  (
    .ADR0(\DCRbridge1/RDYstatus[4] ),
    .ADR1(dcrWrDBus[27]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[4] )
  );
  defparam \DCRbridge1/configRdDoneE1_113 .INIT = 8'h20;
  X_LUT3 \DCRbridge1/configRdDoneE1_113  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/configRdDoneE1 )
  );
  defparam \DCRbridge1/configRdDoneE0_114 .INIT = 8'h10;
  X_LUT3 \DCRbridge1/configRdDoneE0_114  (
    .ADR0(dcr_emac1Sel),
    .ADR1(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/configRdDoneE0 )
  );
  defparam \DCRbridge1/rdyMuxIn1[13]_115 .INIT = 8'hCA;
  X_LUT3 \DCRbridge1/rdyMuxIn1[13]_115  (
    .ADR0(\DCRbridge1/RDYstatus[13] ),
    .ADR1(dcrWrDBus[18]),
    .ADR2(\DCRbridge1/RDYstatusWrEn ),
    .O(\DCRbridge1/rdyMuxIn1[13] )
  );
  defparam \DCRbridge1/un1_dcrReadReg_i_116 .INIT = 4'h1;
  X_LUT2 \DCRbridge1/un1_dcrReadReg_i_116  (
    .ADR0(\DCRbridge1.dcrWriteReg ),
    .ADR1(\DCRbridge1/dcrReadReg ),
    .O(\DCRbridge1/un1_dcrReadReg_i )
  );
  defparam \DCRbridge1/un1_nextRdy_2_i_117 .INIT = 4'hE;
  X_LUT2 \DCRbridge1/un1_nextRdy_2_i_117  (
    .ADR0(\DCRbridge1/dcrRdEn_waitP ),
    .ADR1(\DCRbridge1.nextRdy ),
    .O(\DCRbridge1/un1_nextRdy_2_i )
  );
  defparam \DCRbridge1/un1_nextRdy_1_i_118 .INIT = 4'hE;
  X_LUT2 \DCRbridge1/un1_nextRdy_1_i_118  (
    .ADR0(\DCRbridge1/dcrWrEn_waitP ),
    .ADR1(\DCRbridge1.nextRdy ),
    .O(\DCRbridge1/un1_nextRdy_1_i )
  );
  defparam \DCRbridge1/un18_IRmuxIn1_119 .INIT = 8'hA8;
  X_LUT3 \DCRbridge1/un18_IRmuxIn1_119  (
    .ADR0(\DCRbridge1/IRenable[12] ),
    .ADR1(\DCRbridge1/AddrFilWrDoneE1 ),
    .ADR2(\DCRbridge1/AFcamRdDoneE1 ),
    .O(\DCRbridge1/un18_IRmuxIn1 )
  );
  defparam \DCRbridge1/un50_rdyMuxIn3_iv_1[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/un50_rdyMuxIn3_iv_1[0]  (
    .ADR0(\DCRbridge1/RDYstatusWrEn ),
    .ADR1(dcrWrDBus[22]),
    .ADR2(\DCRbridge1/RDYstatus[9] ),
    .O(\DCRbridge1/un50_rdyMuxIn3_iv_1 [0])
  );
  defparam \DCRbridge1/un110_rdyMuxIn3_iv_1[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/un110_rdyMuxIn3_iv_1[0]  (
    .ADR0(\DCRbridge1/RDYstatusWrEn ),
    .ADR1(dcrWrDBus[29]),
    .ADR2(\DCRbridge1/RDYstatus[2] ),
    .O(\DCRbridge1/un110_rdyMuxIn3_iv_1 [0])
  );
  defparam \DCRbridge1/un41_rdyMuxIn3_iv_1[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/un41_rdyMuxIn3_iv_1[0]  (
    .ADR0(\DCRbridge1/RDYstatusWrEn ),
    .ADR1(dcrWrDBus[21]),
    .ADR2(\DCRbridge1/RDYstatus[10] ),
    .O(\DCRbridge1/un41_rdyMuxIn3_iv_1 [0])
  );
  defparam \DCRbridge1/un120_rdyMuxIn3_iv_1[0] .INIT = 8'hD8;
  X_LUT3 \DCRbridge1/un120_rdyMuxIn3_iv_1[0]  (
    .ADR0(\DCRbridge1/RDYstatusWrEn ),
    .ADR1(dcrWrDBus[30]),
    .ADR2(\DCRbridge1/RDYstatus[1] ),
    .O(\DCRbridge1/un120_rdyMuxIn3_iv_1 [0])
  );
  defparam \DCRbridge1/dcrRdEn_ack_1_120 .INIT = 8'h40;
  X_LUT3 \DCRbridge1/dcrRdEn_ack_1_120  (
    .ADR0(\DCRbridge1/dcrReadReg2 ),
    .ADR1(\DCRbridge1.dcrEn ),
    .ADR2(\DCRbridge1/dcrReadReg ),
    .O(\DCRbridge1/dcrRdEn_ack_1 )
  );
  defparam \DCRbridge1/dcrRdEn_ack .INIT = 16'hEAC8;
  X_LUT4 \DCRbridge1/dcrRdEn_ack  (
    .ADR0(\DCRbridge1/dcrRdEn_ack_1 ),
    .ADR1(\DCRbridge1.nextRdy ),
    .ADR2(\DCRbridge1/dcrRdEn_wait ),
    .ADR3(\DCRbridge1/RDYstatusRdEn_1 ),
    .O(\DCRbridge1.dcrRdEn_ack )
  );
  defparam \DCRbridge1/un36_dcrRdD_fast_121 .INIT = 8'h7F;
  X_LUT3 \DCRbridge1/un36_dcrRdD_fast_121  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus_fast ),
    .ADR1(\DCRbridge1/dcrRdOutEn ),
    .ADR2(\DCRbridge1.dcrEn ),
    .O(\DCRbridge1/un36_dcrRdD_iso )
  );
  defparam \DCRbridge1/un1_LSWinWrEn_2_fast_122 .INIT = 8'h10;
  X_LUT3 \DCRbridge1/un1_LSWinWrEn_2_fast_122  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(G_4_6_0_and2_fast),
    .ADR2(\DCRbridge1.RdDlsw ),
    .O(\DCRbridge1/un1_LSWinWrEn_2_iso )
  );
  defparam \DCRbridge1/nextRdy_fast .INIT = 16'h8000;
  X_LUT4 \DCRbridge1/nextRdy_fast  (
    .ADR0(nextRdy_1205_n),
    .ADR1(nextRdy_1196_n),
    .ADR2(nextRdy_1203_n),
    .ADR3(nextRdy_1204_n),
    .O(\DCRbridge1.nextRdy_fast )
  );
  defparam \DCRbridge1/dataRegMSWwe_fast_123 .INIT = 8'hFE;
  X_LUT3 \DCRbridge1/dataRegMSWwe_fast_123  (
    .ADR0(G_1_0_fast),
    .ADR1(\DCRbridge1/AFcamRdDone ),
    .ADR2(\DCRbridge1/dRegMSWwe_Stats ),
    .O(\DCRbridge1/dataRegMSWwe_fast )
  );
  defparam \DCRbridge1/un36_dcrRdD_fast_0 .INIT = 8'h7F;
  X_LUT3 \DCRbridge1/un36_dcrRdD_fast_0  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus ),
    .ADR1(\DCRbridge1/dcrRdOutEn ),
    .ADR2(\DCRbridge1.dcrEn ),
    .O(\DCRbridge1/un36_dcrRdD_fast )
  );
  defparam \DCRbridge1/un1_LSWinWrEn_2_fast_fast_124 .INIT = 8'h10;
  X_LUT3 \DCRbridge1/un1_LSWinWrEn_2_fast_fast_124  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(G_4_6_0_and2_fast),
    .ADR2(\DCRbridge1.RdDlsw ),
    .O(\DCRbridge1/un1_LSWinWrEn_2_fast_fast )
  );
  defparam \DCRbridge1/un1_LSWinWrEn_2_fast_0 .INIT = 8'h10;
  X_LUT3 \DCRbridge1/un1_LSWinWrEn_2_fast_0  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(G_4_6_0_and2_fast),
    .ADR2(\DCRbridge1.RdDlsw ),
    .O(\DCRbridge1/un1_LSWinWrEn_2_fast )
  );
  defparam \DCRbridge1/dataRegLSWwe_fast_125 .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dataRegLSWwe_fast_125  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(\DCRbridge1.LSWinWrEn ),
    .ADR2(\DCRbridge1/dataRegLSWwe_1263_n ),
    .ADR3(\DCRbridge1/dataRegLSWwe_1262_n ),
    .O(\DCRbridge1/dataRegLSWwe_fast )
  );
  defparam \DCRbridge1/dataRegLSWwe_rep1_126 .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/dataRegLSWwe_rep1_126  (
    .ADR0(\DCRbridge1.hostRegRdEn ),
    .ADR1(\DCRbridge1.LSWinWrEn ),
    .ADR2(\DCRbridge1/dataRegLSWwe_1263_n ),
    .ADR3(\DCRbridge1/dataRegLSWwe_1262_n ),
    .O(\DCRbridge1/dataRegLSWwe_rep1 )
  );
  defparam \DCRbridge1/G_5_sx_127 .INIT = 16'h7F77;
  X_LUT4 \DCRbridge1/G_5_sx_127  (
    .ADR0(\DCRbridge1/dcrRdOutEn ),
    .ADR1(\DCRbridge1.dcrEn ),
    .ADR2(\DCRbridge1.dcrABusReg[9] ),
    .ADR3(\DCRbridge1.dcrABusReg[8] ),
    .O(\DCRbridge1/G_5_sx )
  );
  defparam \DCRbridge1/G_5 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/G_5  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus ),
    .ADR1(\DCRbridge1/G_5_sx ),
    .O(\DCRbridge1/N_121 )
  );
  defparam \DCRbridge1/cntlRegRdEn_sx_128 .INIT = 16'hDFFF;
  X_LUT4 \DCRbridge1/cntlRegRdEn_sx_128  (
    .ADR0(\DCRbridge1/dcrRdOutEn ),
    .ADR1(\DCRbridge1.dcrABusReg[9] ),
    .ADR2(\DCRbridge1.dcrABusReg[8] ),
    .ADR3(DCRemacEnable),
    .O(\DCRbridge1/cntlRegRdEn_sx )
  );
  defparam \DCRbridge1/cntlRegRdEn .INIT = 16'h0001;
  X_LUT4 \DCRbridge1/cntlRegRdEn  (
    .ADR0(\DCRbridge1.un3_dcrEn_NE_3 ),
    .ADR1(N_1776),
    .ADR2(N_1775),
    .ADR3(\DCRbridge1/cntlRegRdEn_sx ),
    .O(\DCRbridge1.cntlRegRdEn )
  );
  defparam \DCRbridge1/MSWinWrEn_0_fast_1_0_129 .INIT = 16'hAABF;
  X_LUT4 \DCRbridge1/MSWinWrEn_0_fast_1_0_129  (
    .ADR0(\DCRbridge1.dcrABusReg[8] ),
    .ADR1(G_2_3_n),
    .ADR2(G_1_2_26_n),
    .ADR3(\DCRbridge1.dcrWrEn_waitAct ),
    .O(\DCRbridge1/MSWinWrEn_0_fast_1_0 )
  );
  defparam \DCRbridge1/MSWinWrEn_0_fast_fast .INIT = 16'h3F2A;
  X_LUT4 \DCRbridge1/MSWinWrEn_0_fast_fast  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_1_0 ),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.dcrABusReg[9] ),
    .O(\DCRbridge1/MSWinWrEn_0_fast_iso )
  );
  defparam \DCRbridge1/dataRegLSWrdEn_fast .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/dataRegLSWrdEn_fast  (
    .ADR0(\DCRbridge1.dcrEn ),
    .ADR1(\DCRbridge1.dcrABusReg[9] ),
    .ADR2(\DCRbridge1.dcrABusReg[8] ),
    .ADR3(\DCRbridge1/dcrRdOutEn ),
    .O(\DCRbridge1/dataRegLSWrdEn_iso )
  );
  defparam \DCRbridge1/MSWinWrEn_0_fast_fast_fast .INIT = 16'h3F2A;
  X_LUT4 \DCRbridge1/MSWinWrEn_0_fast_fast_fast  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_1_0 ),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.dcrABusReg[9] ),
    .O(\DCRbridge1/MSWinWrEn_0_fast_iso_fast )
  );
  defparam \DCRbridge1/MSWinWrEn_0_fast_fast_rep1 .INIT = 16'h3F2A;
  X_LUT4 \DCRbridge1/MSWinWrEn_0_fast_fast_rep1  (
    .ADR0(\DCRbridge1/MSWinWrEn_0_fast_1_0 ),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.dcrABusReg[9] ),
    .O(\DCRbridge1/MSWinWrEn_0_fast_iso_rep1 )
  );
  defparam \DCRbridge1/dcrEn_notRDYstatus_fast_130 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/dcrEn_notRDYstatus_fast_130  (
    .ADR0(\DCRbridge1.dcrEn ),
    .ADR1(\DCRbridge1/RDYstatusRdEn_1 ),
    .O(\DCRbridge1/dcrEn_notRDYstatus_fast )
  );
  defparam \DCRbridge1/un36_dcrRdD_fast_fast_131 .INIT = 8'h7F;
  X_LUT3 \DCRbridge1/un36_dcrRdD_fast_fast_131  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus_fast ),
    .ADR1(\DCRbridge1/dcrRdOutEn ),
    .ADR2(\DCRbridge1.dcrEn ),
    .O(\DCRbridge1/un36_dcrRdD_fast_fast )
  );
  defparam \DCRbridge1/G_3_0_fast_132 .INIT = 4'h1;
  X_LUT2 \DCRbridge1/G_3_0_fast_132  (
    .ADR0(G_2_0_0_and2_fast),
    .ADR1(G_4_0_0_and2_fast),
    .O(\DCRbridge1/G_3_0_fast )
  );
  defparam \DCRbridge1/G_5_fast_133 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/G_5_fast_133  (
    .ADR0(\DCRbridge1/dcrEn_notRDYstatus ),
    .ADR1(\DCRbridge1/G_5_sx ),
    .O(\DCRbridge1/G_5_fast )
  );
  defparam \DCRbridge1/dataRegMSWwe_rep1_sx_134 .INIT = 16'h1110;
  X_LUT4 \DCRbridge1/dataRegMSWwe_rep1_sx_134  (
    .ADR0(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR1(\DCRbridge1/AFcamRdDone ),
    .ADR2(\DCRbridge1.dcrABusReg[9] ),
    .ADR3(\DCRbridge1.dcrABusReg[8] ),
    .O(\DCRbridge1/dataRegMSWwe_rep1_sx )
  );
  defparam \DCRbridge1/dataRegMSWwe_rep1_135 .INIT = 16'h00FE;
  X_LUT4 \DCRbridge1/dataRegMSWwe_rep1_135  (
    .ADR0(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR1(\DCRbridge1/AFcamRdDone ),
    .ADR2(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR3(\DCRbridge1/dataRegMSWwe_rep1_sx ),
    .O(\DCRbridge1/dataRegMSWwe_rep1 )
  );
  defparam \DCRbridge1/dataRegMSWwe_sx_136 .INIT = 16'h1110;
  X_LUT4 \DCRbridge1/dataRegMSWwe_sx_136  (
    .ADR0(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR1(\DCRbridge1/AFcamRdDone ),
    .ADR2(\DCRbridge1.dcrABusReg[9] ),
    .ADR3(\DCRbridge1.dcrABusReg[8] ),
    .O(\DCRbridge1/dataRegMSWwe_sx )
  );
  defparam \DCRbridge1/dataRegMSWwe_137 .INIT = 16'h00FE;
  X_LUT4 \DCRbridge1/dataRegMSWwe_137  (
    .ADR0(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR1(\DCRbridge1/AFcamRdDone ),
    .ADR2(\DCRbridge1.dcrWrEn_ack_1 ),
    .ADR3(\DCRbridge1/dataRegMSWwe_sx ),
    .O(\DCRbridge1/dataRegMSWwe )
  );
  defparam \DCRbridge1/dcrRdD_reg[26] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[26]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [26]),
    .O(\DCRbridge1/dcrRdD_reg [26]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[27] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[27]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [27]),
    .O(\DCRbridge1/dcrRdD_reg [27]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[28] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[28]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [28]),
    .O(\DCRbridge1/dcrRdD_reg [28]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[29] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[29]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [29]),
    .O(\DCRbridge1/dcrRdD_reg [29]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[30] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[30]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [30]),
    .O(\DCRbridge1/dcrRdD_reg [30]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[31] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[31]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [31]),
    .O(\DCRbridge1/dcrRdD_reg [31]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[16] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[16]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [16]),
    .O(\DCRbridge1/dcrRdD_reg [16]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[17] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[17]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [17]),
    .O(\DCRbridge1/dcrRdD_reg [17]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[18] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[18]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [18]),
    .O(\DCRbridge1/dcrRdD_reg [18]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[19] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[19]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [19]),
    .O(\DCRbridge1/dcrRdD_reg [19]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[20] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[20]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [20]),
    .O(\DCRbridge1/dcrRdD_reg [20]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[21] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[21]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [21]),
    .O(\DCRbridge1/dcrRdD_reg [21]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[22] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[22]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [22]),
    .O(\DCRbridge1/dcrRdD_reg [22]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[23] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[23]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [23]),
    .O(\DCRbridge1/dcrRdD_reg [23]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[24] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[24]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [24]),
    .O(\DCRbridge1/dcrRdD_reg [24]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrRdD_reg[25] .INIT = 1'b0;
  X_FF \DCRbridge1/dcrRdD_reg[25]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdD [25]),
    .O(\DCRbridge1/dcrRdD_reg [25]),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[31] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[31]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [31]),
    .O(\DCRbridge1.dataRegLSW [31]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[30] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[30]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [30]),
    .O(\DCRbridge1.dataRegLSW [30]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[29] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[29]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [29]),
    .O(\DCRbridge1.dataRegLSW [29]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[28] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[28]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [28]),
    .O(\DCRbridge1.dataRegLSW [28]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[27] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[27]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [27]),
    .O(\DCRbridge1.dataRegLSW [27]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[26] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[26]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [26]),
    .O(\DCRbridge1.dataRegLSW [26]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[25] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[25]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [25]),
    .O(\DCRbridge1.dataRegLSW [25]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[24] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[24]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [24]),
    .O(\DCRbridge1.dataRegLSW [24]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[23] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[23]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [23]),
    .O(\DCRbridge1.dataRegLSW [23]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[22] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[22]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [22]),
    .O(\DCRbridge1.dataRegLSW [22]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[21] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[21]  (
    .CE(\DCRbridge1/dataRegLSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [21]),
    .O(\DCRbridge1.dataRegLSW [21]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[20] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[20]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [20]),
    .O(\DCRbridge1.dataRegLSW [20]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[19] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[19]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [19]),
    .O(\DCRbridge1.dataRegLSW [19]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[18] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[18]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [18]),
    .O(\DCRbridge1.dataRegLSW [18]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[17] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[17]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [17]),
    .O(\DCRbridge1.dataRegLSW [17]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[16] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[16]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [16]),
    .O(\DCRbridge1.dataRegLSW [16]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[15] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[15]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [15]),
    .O(\DCRbridge1/dataRegLSW [15]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[14] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[14]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [14]),
    .O(\DCRbridge1/dataRegLSW [14]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[13] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[13]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [13]),
    .O(\DCRbridge1/dataRegLSW [13]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[12] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[12]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [12]),
    .O(\DCRbridge1/dataRegLSW [12]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[11] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[11]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [11]),
    .O(\DCRbridge1/dataRegLSW [11]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[10] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[10]  (
    .CE(\DCRbridge1/dataRegLSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [10]),
    .O(\DCRbridge1/dataRegLSW [10]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[9] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[9]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [9]),
    .O(\DCRbridge1/dataRegLSW [9]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[8] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[8]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [8]),
    .O(\DCRbridge1/dataRegLSW [8]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[7] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[7]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [7]),
    .O(\DCRbridge1/dataRegLSW [7]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[6] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[6]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [6]),
    .O(\DCRbridge1/dataRegLSW [6]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[5] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[5]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [5]),
    .O(\DCRbridge1/dataRegLSW [5]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[4] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[4]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [4]),
    .O(\DCRbridge1/dataRegLSW [4]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[3] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[3]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [3]),
    .O(\DCRbridge1/dataRegLSW [3]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[2] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[2]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [2]),
    .O(\DCRbridge1/dataRegLSW [2]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[1] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[1]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [1]),
    .O(\DCRbridge1/dataRegLSW [1]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegLSW[0] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegLSW[0]  (
    .CE(\DCRbridge1/dataRegLSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegLSW [0]),
    .O(\DCRbridge1/dataRegLSW [0]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[31] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[31]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [31]),
    .O(\DCRbridge1.dataRegMSW [31]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[30] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[30]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [30]),
    .O(\DCRbridge1.dataRegMSW [30]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[29] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[29]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [29]),
    .O(\DCRbridge1.dataRegMSW [29]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[28] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[28]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [28]),
    .O(\DCRbridge1.dataRegMSW [28]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[27] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[27]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [27]),
    .O(\DCRbridge1.dataRegMSW [27]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[26] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[26]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [26]),
    .O(\DCRbridge1.dataRegMSW [26]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[25] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[25]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [25]),
    .O(\DCRbridge1.dataRegMSW [25]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[24] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[24]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [24]),
    .O(\DCRbridge1.dataRegMSW [24]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[23] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[23]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [23]),
    .O(\DCRbridge1.dataRegMSW [23]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[22] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[22]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [22]),
    .O(\DCRbridge1.dataRegMSW [22]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[21] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[21]  (
    .CE(\DCRbridge1/dataRegMSWwe ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [21]),
    .O(\DCRbridge1.dataRegMSW [21]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[20] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[20]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [20]),
    .O(\DCRbridge1.dataRegMSW [20]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[19] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[19]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [19]),
    .O(\DCRbridge1.dataRegMSW [19]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[18] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[18]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [18]),
    .O(\DCRbridge1.dataRegMSW [18]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[17] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[17]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [17]),
    .O(\DCRbridge1.dataRegMSW [17]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[16] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[16]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [16]),
    .O(\DCRbridge1.dataRegMSW [16]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[15] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[15]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [15]),
    .O(\DCRbridge1/dataRegMSW [15]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[14] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[14]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [14]),
    .O(\DCRbridge1/dataRegMSW [14]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[13] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[13]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [13]),
    .O(\DCRbridge1/dataRegMSW [13]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[12] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[12]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [12]),
    .O(\DCRbridge1/dataRegMSW [12]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[11] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[11]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [11]),
    .O(\DCRbridge1/dataRegMSW [11]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[10] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[10]  (
    .CE(\DCRbridge1/dataRegMSWwe_rep1 ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [10]),
    .O(\DCRbridge1/dataRegMSW [10]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[9] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[9]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [9]),
    .O(\DCRbridge1/dataRegMSW [9]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[8] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[8]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [8]),
    .O(\DCRbridge1/dataRegMSW [8]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[7] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[7]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [7]),
    .O(\DCRbridge1/dataRegMSW [7]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[6] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[6]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [6]),
    .O(\DCRbridge1/dataRegMSW [6]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[5] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[5]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [5]),
    .O(\DCRbridge1/dataRegMSW [5]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[4] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[4]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [4]),
    .O(\DCRbridge1/dataRegMSW [4]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[3] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[3]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [3]),
    .O(\DCRbridge1/dataRegMSW [3]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[2] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[2]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [2]),
    .O(\DCRbridge1/dataRegMSW [2]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[1] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[1]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [1]),
    .O(\DCRbridge1/dataRegMSW [1]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dataRegMSW[0] .INIT = 1'b0;
  X_FF \DCRbridge1/dataRegMSW[0]  (
    .CE(\DCRbridge1/dataRegMSWwe_fast ),
    .CLK(dcrClk),
    .I(\DCRbridge1/DRegMSW [0]),
    .O(\DCRbridge1/dataRegMSW [0]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[15] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[15]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [15]),
    .O(\DCRbridge1/MIIMwrData [15]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[14] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[14]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [14]),
    .O(\DCRbridge1/MIIMwrData [14]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[13] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[13]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [13]),
    .O(\DCRbridge1/MIIMwrData [13]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[12] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[12]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [12]),
    .O(\DCRbridge1/MIIMwrData [12]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[11] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[11]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [11]),
    .O(\DCRbridge1/MIIMwrData [11]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[10] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[10]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [10]),
    .O(\DCRbridge1/MIIMwrData [10]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[9] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[9]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [9]),
    .O(\DCRbridge1/MIIMwrData [9]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[8] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[8]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [8]),
    .O(\DCRbridge1/MIIMwrData [8]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[7] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[7]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [7]),
    .O(\DCRbridge1/MIIMwrData [7]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[6] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[6]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [6]),
    .O(\DCRbridge1/MIIMwrData [6]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[5] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[5]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [5]),
    .O(\DCRbridge1/MIIMwrData [5]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[4] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[4]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [4]),
    .O(\DCRbridge1/MIIMwrData [4]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[3] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[3]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [3]),
    .O(\DCRbridge1/MIIMwrData [3]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[2] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[2]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [2]),
    .O(\DCRbridge1/MIIMwrData [2]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[1] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[1]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [1]),
    .O(\DCRbridge1/MIIMwrData [1]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/MIIMwrData[0] .INIT = 1'b0;
  X_FF \DCRbridge1/MIIMwrData[0]  (
    .CE(\DCRbridge1/MIIMwrDataWE ),
    .CLK(dcrClk),
    .I(\DCRbridge1/dataRegLSW [0]),
    .O(\DCRbridge1/MIIMwrData [0]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/dcrAckGen/dcrAck .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrAckGen/dcrAck  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrAckGen/currentState [2]),
    .O(dcrAck),
    .SSET(\DCRbridge1/dcrAckGen/N_39 ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SRST(GND)
  );
  defparam \DCRbridge1/dcrAckGen/G_15 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/dcrAckGen/G_15  (
    .ADR0(\DCRbridge1.dcrAckGen.currentState [0]),
    .ADR1(\DCRbridge1.dcrWrEn_ack ),
    .O(\DCRbridge1/dcrAckGen/N_39 )
  );
  defparam \DCRbridge1/dcrAckGen/currentState_h/currentState[2] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrAckGen/currentState_h/currentState[2]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrAckGen/currentState_h/currentState [1]),
    .O(\DCRbridge1/dcrAckGen/currentState [2]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrAckGen/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrAckGen/currentState_h/currentState[1]  (
    .CLK(dcrClk),
    .I(G_1268_n),
    .O(\DCRbridge1/dcrAckGen/currentState_h/currentState [1]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrAckGen/currentState_h/currentState[0] .INIT = 1'b1;
  X_SFF \DCRbridge1/dcrAckGen/currentState_h/currentState[0]  (
    .CLK(dcrClk),
    .I(G_1267_n),
    .O(\DCRbridge1.dcrAckGen.currentState [0]),
    .SSET(HOST_RESET_0),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/dcrAckGen/currentState_h/currentState[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrAckGen/currentState_h/currentState[4]  (
    .CLK(dcrClk),
    .I(G_1266_n),
    .O(\DCRbridge1.dcrAckGen.currentState_h.currentState [4]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrAckGen/currentState_h/currentState[3] .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrAckGen/currentState_h/currentState[3]  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrAckGen/currentState [2]),
    .O(\DCRbridge1.dcrAckGen.currentState_h.currentState [3]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/dcrAckGen/currentState_h/currentState_ns_0_and2_0_1255 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/dcrAckGen/currentState_h/currentState_ns_0_and2_0_1255  (
    .ADR0(\DCRbridge1.dcrAckGen.currentState [0]),
    .ADR1(\DCRbridge1.dcrRdEn_ack ),
    .O(currentState_ns_0_and2_0_1255_n)
  );
  defparam \DCRbridge1/cntlGen1/cntlRegWrEnReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/cntlRegWrEnReg  (
    .CLK(dcrClk),
    .I(\DCRbridge1/cntlRegWrEn ),
    .O(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/configWrReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/configWrReg  (
    .CLK(HOST_CLK),
    .I(N_1628_4),
    .O(\DCRbridge1.cntlGen1.configWrReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/configRdReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/configRdReg  (
    .CLK(HOST_CLK),
    .I(N_1629_4),
    .O(\DCRbridge1.cntlGen1.configRdReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/camWrReg_138 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/camWrReg_138  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/camWr ),
    .O(\DCRbridge1/cntlGen1/camWrReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/camRdReg_139 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/camRdReg_139  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/camRd ),
    .O(\DCRbridge1/cntlGen1/camRdReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRdReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRdReg  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/StatsRd ),
    .O(\DCRbridge1.cntlGen1.StatsRdReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMwrReg_140 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMwrReg_140  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/MIIMwr ),
    .O(\DCRbridge1/cntlGen1/MIIMwrReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrdReg_141 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrdReg_141  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/MIIMrd ),
    .O(\DCRbridge1/cntlGen1/MIIMrdReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/AddrFilWrReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AddrFilWrReg  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/AddrFilWr ),
    .O(\DCRbridge1.cntlGen1.AddrFilWrReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/AddrFilRdReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AddrFilRdReg  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/AddrFilRd ),
    .O(\DCRbridge1.cntlGen1.AddrFilRdReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/G_221 .INIT = 8'h08;
  X_LUT3 \DCRbridge1/cntlGen1/G_221  (
    .ADR0(\DCRbridge1/cntlGen1/N_321 ),
    .ADR1(N_1629_1),
    .ADR2(\DCRbridge1.cntlReg[9] ),
    .O(\DCRbridge1/StatsRd )
  );
  defparam \DCRbridge1/cntlGen1/G_224 .INIT = 8'hE8;
  X_LUT3 \DCRbridge1/cntlGen1/G_224  (
    .ADR0(\DCRbridge1.cntlReg[6] ),
    .ADR1(\DCRbridge1.cntlReg[4] ),
    .ADR2(\DCRbridge1.cntlReg[5] ),
    .O(\DCRbridge1.cntlGen1.N_220 )
  );
  defparam \DCRbridge1/cntlGen1/G_191 .INIT = 8'h01;
  X_LUT3 \DCRbridge1/cntlGen1/G_191  (
    .ADR0(\DCRbridge1.cntlGen1.N_220 ),
    .ADR1(\DCRbridge1.cntlReg[8] ),
    .ADR2(\DCRbridge1.cntlReg[7] ),
    .O(\DCRbridge1/cntlGen1/N_321 )
  );
  defparam \DCRbridge1/cntlGen1/IRstatusWE_0_and2_0_and2 .INIT = 8'h20;
  X_LUT3 \DCRbridge1/cntlGen1/IRstatusWE_0_and2_0_and2  (
    .ADR0(\DCRbridge1/cntlGen1/N_324 ),
    .ADR1(\DCRbridge1.cntlReg[4] ),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .O(\DCRbridge1/IRstatusWE )
  );
  defparam \DCRbridge1/cntlGen1/G_195 .INIT = 8'h08;
  X_LUT3 \DCRbridge1/cntlGen1/G_195  (
    .ADR0(\DCRbridge1.cntlGen1.N_313 ),
    .ADR1(\DCRbridge1.cntlGen1.cntlRegWrEnReg ),
    .ADR2(\DCRbridge1.cntlReg[2] ),
    .O(\DCRbridge1/cntlGen1/N_324 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[7] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[7]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[7] ),
    .ADR3(\DCRbridge1/dataRegLSW [7]),
    .O(\DCRbridge1.cntlGen1.N_31 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostOpCode_0_0[1] .INIT = 8'hBA;
  X_LUT3 \DCRbridge1/cntlGen1/dcr_hostOpCode_0_0[1]  (
    .ADR0(\DCRbridge1/cntlGen1/Opcode_miim [1]),
    .ADR1(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [1]),
    .O(dcr_hostOpCode[1])
  );
  defparam \DCRbridge1/cntlGen1/G_254 .INIT = 16'hAAAC;
  X_LUT4 \DCRbridge1/cntlGen1/G_254  (
    .ADR0(\DCRbridge1/dataRegLSW [9]),
    .ADR1(\DCRbridge1.cntlReg[9] ),
    .ADR2(\DCRbridge1/cntlGen1/Opcode_miim [1]),
    .ADR3(dcr_hostOpCode[0]),
    .O(\DCRbridge1.cntlGen1.N_250 )
  );
  defparam \DCRbridge1/cntlGen1/MIIMwrDataWE_0_and2_0_and2 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/MIIMwrDataWE_0_and2_0_and2  (
    .ADR0(\DCRbridge1.cntlReg[15] ),
    .ADR1(\DCRbridge1.MIIMwrDataRE_1 ),
    .O(\DCRbridge1/MIIMwrDataWE )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[0] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[0]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1/cntlReg [0]),
    .ADR3(\DCRbridge1/dataRegLSW [0]),
    .O(\DCRbridge1.cntlGen1.N_17 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[8] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[8]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .ADR3(\DCRbridge1/dataRegLSW [8]),
    .O(\DCRbridge1.cntlGen1.N_33 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[4] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[4]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .ADR3(\DCRbridge1/dataRegLSW [4]),
    .O(\DCRbridge1.cntlGen1.N_25 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[3] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[3]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[3] ),
    .ADR3(\DCRbridge1/dataRegLSW [3]),
    .O(\DCRbridge1.cntlGen1.N_23 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[2] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[2]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[2] ),
    .ADR3(\DCRbridge1/dataRegLSW [2]),
    .O(\DCRbridge1.cntlGen1.N_21 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[1] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[1]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1/cntlReg [1]),
    .ADR3(\DCRbridge1/dataRegLSW [1]),
    .O(\DCRbridge1.cntlGen1.N_19 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[6] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[6]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[6] ),
    .ADR3(\DCRbridge1/dataRegLSW [6]),
    .O(\DCRbridge1.cntlGen1.N_29 )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[5] .INIT = 16'hAEBF;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0[5]  (
    .ADR0(\DCRbridge1.cntlGen1.N_285 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 ),
    .ADR2(\DCRbridge1.cntlReg[5] ),
    .ADR3(\DCRbridge1/dataRegLSW [5]),
    .O(\DCRbridge1.cntlGen1.N_27 )
  );
  defparam \DCRbridge1/cntlGen1/IRenableWE_0_and2_0_and2 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/IRenableWE_0_and2_0_and2  (
    .ADR0(\DCRbridge1.cntlReg[15] ),
    .ADR1(\DCRbridge1.IRenableRE_1 ),
    .O(\DCRbridge1/IRenableWE )
  );
  defparam \DCRbridge1/cntlGen1/G_220 .INIT = 8'h08;
  X_LUT3 \DCRbridge1/cntlGen1/G_220  (
    .ADR0(\DCRbridge1.cntlReg[3] ),
    .ADR1(\DCRbridge1.cntlReg[2] ),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .O(\DCRbridge1/cntlGen1/N_349 )
  );
  defparam \DCRbridge1/cntlGen1/G_179 .INIT = 8'h40;
  X_LUT3 \DCRbridge1/cntlGen1/G_179  (
    .ADR0(\DCRbridge1.cntlReg[3] ),
    .ADR1(\DCRbridge1.cntlReg[2] ),
    .ADR2(\DCRbridge1.cntlReg[4] ),
    .O(\DCRbridge1/cntlGen1/N_309 )
  );
  defparam \DCRbridge1/cntlGen1/G_196 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/cntlGen1/G_196  (
    .ADR0(\DCRbridge1/cntlGen1/un1_cntlGen1_3 ),
    .ADR1(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .O(\DCRbridge1/AddrFilWr )
  );
  defparam \DCRbridge1/cntlGen1/G_222 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/cntlGen1/G_222  (
    .ADR0(N_1628_2),
    .ADR1(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .ADR2(\DCRbridge1.cntlReg[15] ),
    .O(N_1628_4)
  );
  defparam \DCRbridge1/cntlGen1/G_223 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/G_223  (
    .ADR0(N_1629_1),
    .ADR1(N_1628_2),
    .O(N_1629_4)
  );
  defparam \DCRbridge1/cntlGen1/G_230 .INIT = 16'hEAEE;
  X_LUT4 \DCRbridge1/cntlGen1/G_230  (
    .ADR0(N_1628_2),
    .ADR1(\DCRbridge1.cntlGen1.N_307 ),
    .ADR2(\DCRbridge1/cntlGen1/N_309 ),
    .ADR3(\DCRbridge1.cntlReg[5] ),
    .O(\DCRbridge1.cntlGen1.N_226 )
  );
  defparam \DCRbridge1/cntlGen1/G_184 .INIT = 8'h40;
  X_LUT3 \DCRbridge1/cntlGen1/G_184  (
    .ADR0(\DCRbridge1.cntlReg[5] ),
    .ADR1(\DCRbridge1.cntlGen1.N_307 ),
    .ADR2(\DCRbridge1.cntlReg[8] ),
    .O(\DCRbridge1/cntlGen1/un1_cntlGen1_3 )
  );
  defparam \DCRbridge1/cntlGen1/G_217 .INIT = 4'h1;
  X_LUT2 \DCRbridge1/cntlGen1/G_217  (
    .ADR0(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/cntlGen1/N_346 )
  );
  defparam \DCRbridge1/cntlGen1/dataRegLSWwe_0_and2 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/cntlGen1/dataRegLSWwe_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .O(\DCRbridge1/dRegLSWwe_AF )
  );
  defparam \DCRbridge1/cntlGen1/dataRegMSWwe_0_and2 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/cntlGen1/dataRegMSWwe_0_and2  (
    .ADR0(\DCRbridge1/currentState_2 [1]),
    .ADR1(\DCRbridge1/currentState_2 [0]),
    .O(\DCRbridge1/AFcamRdDone )
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx_sx[0] .INIT = 16'hFFFE;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx_sx[0]  (
    .ADR0(\DCRbridge1/cntlGen1/Opcode_miim [1]),
    .ADR1(\DCRbridge1.cntlGen1.Req_Stats ),
    .ADR2(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx_sx [0])
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx[0] .INIT = 16'h6FF6;
  X_LUT4 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx[0]  (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx [0])
  );
  defparam \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2[0] .INIT = 8'h01;
  X_LUT3 \DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2[0]  (
    .ADR0(dcr_hostOpCode[0]),
    .ADR1(\DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx_sx [0]),
    .ADR2(\DCRbridge1/cntlGen1/dcr_hostAddr_i_0_and2_sx [0]),
    .O(\DCRbridge1.cntlGen1.N_285 )
  );
  X_ZERO \DCRbridge1/cntlGen1/busCntlMain1/GND_142  (
    .O(\DCRbridge1/cntlGen1/busCntlMain1/GND )
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/sigGenEnReg .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/busCntlMain1/sigGenEnReg  (
    .CE(\DCRbridge1/cntlGen1/busCntlMain1/sigGenEn_negReg ),
    .CLK(dcrClk),
    .I(\DCRbridge1/cntlGen1/busCntlMain1/GND ),
    .O(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .SRST(HOST_RESET_1),
    .SSET(\DCRbridge1/cntlRegWrEn ),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/sigGenEn_negReg_143 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/busCntlMain1/sigGenEn_negReg_143  (
    .CLK(dcrClk),
    .I(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .O(\DCRbridge1/cntlGen1/busCntlMain1/sigGenEn_negReg ),
    .SRST(HOST_RESET_1),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/MIIMwr_0_and2_0_and2 .INIT = 16'h8000;
  X_LUT4 \DCRbridge1/cntlGen1/busCntlMain1/MIIMwr_0_and2_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.N_313 ),
    .ADR1(N_1630_4),
    .ADR2(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .ADR3(\DCRbridge1.cntlReg[15] ),
    .O(\DCRbridge1/MIIMwr )
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/MIIMrd_0_and2_0_and2 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/cntlGen1/busCntlMain1/MIIMrd_0_and2_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.N_313 ),
    .ADR1(N_1629_1),
    .ADR2(N_1630_4),
    .O(\DCRbridge1/MIIMrd )
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/AddrFilRd_0_and2_0_and2 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/busCntlMain1/AddrFilRd_0_and2_0_and2  (
    .ADR0(N_1629_1),
    .ADR1(\DCRbridge1/cntlGen1/un1_cntlGen1_3 ),
    .O(\DCRbridge1/AddrFilRd )
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/camWr_0_and2_0_and2_1 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/busCntlMain1/camWr_0_and2_0_and2_1  (
    .ADR0(\DCRbridge1/AddrFilWr ),
    .ADR1(\DCRbridge1/cntlGen1/N_349 ),
    .O(\DCRbridge1/cntlGen1/busCntlMain1/camWr_1 )
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/camWr_0_and2_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/busCntlMain1/camWr_0_and2_0_and2  (
    .ADR0(\DCRbridge1.dataRegLSW [23]),
    .ADR1(\DCRbridge1/cntlGen1/busCntlMain1/camWr_1 ),
    .O(\DCRbridge1/cntlGen1/camWr )
  );
  defparam \DCRbridge1/cntlGen1/busCntlMain1/camRd_0_and2 .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/busCntlMain1/camRd_0_and2  (
    .ADR0(\DCRbridge1.dataRegLSW [23]),
    .ADR1(\DCRbridge1/cntlGen1/busCntlMain1/camWr_1 ),
    .O(\DCRbridge1/cntlGen1/camRd )
  );
  defparam \DCRbridge1/cntlGen1/configRWbusCntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/configRWbusCntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(G_1270_n),
    .O(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [1]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/configRWbusCntl1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/configRWbusCntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(G_1269_n),
    .O(\DCRbridge1.cntlGen1.configRWbusCntl1.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/dcrAddrEn_miim_1_i_and2 .INIT = 4'h1;
  X_LUT2 \DCRbridge1/cntlGen1/MIIMrwBusCntl1/dcrAddrEn_miim_1_i_and2  (
    .ADR0(dcr_hostOpCode[0]),
    .ADR1(\DCRbridge1/cntlGen1/Opcode_miim [1]),
    .O(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_36 )
  );
  X_ZERO \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/GND_144  (
    .O(\DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/GND )
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(G_1273_n),
    .O(dcr_hostOpCode[0]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[0] .INIT = 1'b1;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(G_1272_n),
    .O(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[0] ),
    .SSET(HOST_RESET_0),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[3] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[3]  (
    .CLK(HOST_CLK),
    .I(G_1271_n),
    .O(\DCRbridge1/cntlGen1/Opcode_miim [1]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[4]  (
    .CE(NlwRenamedSig_OI_HOST_MIIM_RDY),
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/GND ),
    .O(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[4] ),
    .SRST(HOST_RESET_0),
    .SSET(\DCRbridge1/cntlGen1/Opcode_miim [1]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[2] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState[2]  (
    .CE(NlwRenamedSig_OI_HOST_MIIM_RDY),
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/GND ),
    .O(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[2] ),
    .SRST(HOST_RESET_0),
    .SSET(dcr_hostOpCode[0]),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState_ns_and3_1[0] .INIT = 8'h02;
  X_LUT3 \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState_ns_and3_1[0]  (
    .ADR0(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.currentState[0] ),
    .ADR1(\DCRbridge1/MIIMwr ),
    .ADR2(\DCRbridge1/MIIMrd ),
    .O(\DCRbridge1.cntlGen1.MIIMrwBusCntl1.N_28 )
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState_fast[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwBusCntl1/currentState_h/currentState_fast[1]  (
    .CLK(HOST_CLK),
    .I(G_1273_n),
    .O(\DCRbridge1/currentState_iso [1]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRbusCntl1/currentState .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRbusCntl1/currentState  (
    .CLK(HOST_CLK),
    .I(G_1283_n),
    .O(\DCRbridge1.cntlGen1.Req_Stats ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_9_0_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_9_0_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1/AddrFilWr ),
    .O(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_9_0_0_and2/O )
  );
  X_BUF \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_9_0_0_and2/LUT2_L_BUF  (
    .I(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_9_0_0_and2/O ),
    .O(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/N_35 )
  );
  defparam \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_6_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_6_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1/AddrFilRd ),
    .O(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_6_0_and2/O )
  );
  X_BUF \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_6_0_and2/LUT2_L_BUF  (
    .I(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_ns_6_0_and2/O ),
    .O(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/N_36 )
  );
  defparam \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/N_36 ),
    .O(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [1]),
    .SRST(HOST_RESET_0),
    .SSET(dcr_AddrFilRd),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/N_35 ),
    .O(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .SSET(dcr_AddrFilRd),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_tr5_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFrwBusCntl1/currentState_h/currentState_tr5_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.AFrwBusCntl1.currentState_h.currentState [1]),
    .O(dcr_AddrFilRd)
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_9_0_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_9_0_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1/cntlGen1/camWr ),
    .O(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_9_0_0_and2/O )
  );
  X_BUF \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_9_0_0_and2/LUT2_L_BUF  (
    .I(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_9_0_0_and2/O ),
    .O(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/N_35 )
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_6_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_6_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1/cntlGen1/camRd ),
    .O(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_6_0_and2/O )
  );
  X_BUF \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_6_0_and2/LUT2_L_BUF  (
    .I(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_ns_6_0_and2/O ),
    .O(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/N_36 )
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/N_36 ),
    .O(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .SRST(HOST_RESET_0),
    .SSET(dcr_AFcamRd),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/N_35 ),
    .O(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .SSET(dcr_AFcamRd),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_tr5_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFcamRWbusCntl1/currentState_h/currentState_tr5_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.AFcamRWbusCntl1.currentState_h.currentState [1]),
    .O(dcr_AFcamRd)
  );
  defparam \DCRbridge1/cntlGen1/rdDrecvCntl1/MIIMwrR_0_and2_0_and2 .INIT = 8'h20;
  X_LUT3 \DCRbridge1/cntlGen1/rdDrecvCntl1/MIIMwrR_0_and2_0_and2  (
    .ADR0(\DCRbridge1/cntlGen1/MIIMwrReg ),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .ADR2(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1.cntlGen1.MIIMwrR )
  );
  defparam \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0 .INIT = 8'h80;
  X_LUT3 \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0  (
    .ADR0(\DCRbridge1/cntlGen1/un1_cntlGen1_3 ),
    .ADR1(\DCRbridge1/cntlGen1/N_349 ),
    .ADR2(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0_1217_n ),
    .O(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0/O )
  );
  X_BUF \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0/LUT3_L_BUF  (
    .I(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0/O ),
    .O(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/N_284 )
  );
  defparam \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/N_284 ),
    .O(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .SRST(HOST_RESET_0),
    .SSET(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/N_283 ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(G_1274_n),
    .O(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0_1217 .INIT = 16'h0008;
  X_LUT4 \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0_1217  (
    .ADR0(\DCRbridge1.dataRegLSW [23]),
    .ADR1(\DCRbridge1.cntlGen1.busCntlMain1.sigGenEnReg ),
    .ADR2(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .ADR3(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2_0_1217_n )
  );
  defparam \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2 .INIT = 16'hE000;
  X_LUT4 \DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/currentState_ns_8_0_0_and2_0_and2  (
    .ADR0(\DCRbridge1/cntlGen1/N_321 ),
    .ADR1(\DCRbridge1.cntlGen1.N_226 ),
    .ADR2(N_1629_1),
    .ADR3(\DCRbridge1/cntlGen1/N_346 ),
    .O(\DCRbridge1/cntlGen1/rdDrecvCntl1/currentState_h/N_283 )
  );
  defparam \DCRbridge1/cntlGen1/configRWcntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/configRWcntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(G_1276_n),
    .O(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/configRWcntl1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/configRWcntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(G_1275_n),
    .O(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/configRWcntl1/currentState_h/currentState_tr1_0_and2_0_and2 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/cntlGen1/configRWcntl1/currentState_h/currentState_tr1_0_and2_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.configRWcntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/configWrDone )
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i_145 .INIT = 16'hCEEE;
  X_LUT4 \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i_145  (
    .ADR0(\DCRbridge1.cntlGen1.StatsRcntl1.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1/dRegMSWwe_Stats ),
    .ADR2(N_1635_1),
    .ADR3(\DCRbridge1.cntlGen1.StatsRdReg ),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i/O )
  );
  X_BUF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i/LUT4_L_BUF  (
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i/O ),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i )
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[4]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/dRegLSWwe_Stats ),
    .O(\DCRbridge1/dRegMSWwe_Stats ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[3]_146 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[3]_146  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[1] ),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[3] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[2]_147 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[2]_147  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[3] ),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[2] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[1]_148 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[1]_148  (
    .CLK(HOST_CLK),
    .I(G_1277_n),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[1] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[0] .INIT = 1'b1;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/N_176_i ),
    .O(\DCRbridge1.cntlGen1.StatsRcntl1.currentState_h.currentState [0]),
    .SSET(HOST_RESET_0),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[7]_149 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[7]_149  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[6] ),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[7] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[6]_150 .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[6]_150  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[2] ),
    .O(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[6] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[5] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[5]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/StatsRcntl1/currentState_h/currentState[7] ),
    .O(\DCRbridge1/dRegLSWwe_Stats ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  X_ZERO \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/GND_151  (
    .O(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/GND )
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[2] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[2]  (
    .CLK(HOST_CLK),
    .I(G_1280_n),
    .O(\DCRbridge1.MIIMwrDone ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[0] .INIT = 1'b1;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(G_1279_n),
    .O(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState [0]),
    .SSET(HOST_RESET_0),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[4] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[4]  (
    .CLK(HOST_CLK),
    .I(G_1278_n),
    .O(dRegLSWwe_miim),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[1]  (
    .CE(NlwRenamedSig_OI_HOST_MIIM_RDY),
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/GND ),
    .O(\DCRbridge1.cntlGen1.MIIMrwCntl1.currentState_h.currentState[1] ),
    .SRST(HOST_RESET_0),
    .SSET(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/N_29 ),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[3] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState[3]  (
    .CE(NlwRenamedSig_OI_HOST_MIIM_RDY),
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/GND ),
    .O(\DCRbridge1.cntlGen1.MIIMrwCntl1.currentState_h.currentState[3] ),
    .SRST(HOST_RESET_0),
    .SSET(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/N_32 ),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState_ns_and2_0[1] .INIT = 4'h8;
  X_LUT2 \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState_ns_and2_0[1]  (
    .ADR0(\DCRbridge1.cntlGen1.MIIMrwCntl1.N_34 ),
    .ADR1(\DCRbridge1.cntlGen1.MIIMwrR ),
    .O(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/N_29 )
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState_ns_and2_0[3] .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState_ns_and2_0[3]  (
    .ADR0(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState [0]),
    .ADR1(\DCRbridge1/cntlGen1/MIIMrdReg ),
    .ADR2(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/N_32 )
  );
  defparam \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState_ns_14 .INIT = 16'hA2AA;
  X_LUT4 \DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState_ns_14  (
    .ADR0(\DCRbridge1/cntlGen1/MIIMrwCntl1/currentState_h/currentState [0]),
    .ADR1(\DCRbridge1/cntlGen1/MIIMrdReg ),
    .ADR2(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .ADR3(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .O(\DCRbridge1.cntlGen1.MIIMrwCntl1.N_34 )
  );
  defparam \DCRbridge1/cntlGen1/AddrFilRWcntl/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AddrFilRWcntl/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(G_1282_n),
    .O(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/AddrFilRWcntl/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AddrFilRWcntl/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(G_1281_n),
    .O(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \DCRbridge1/cntlGen1/AddrFilRWcntl/currentState_h/currentState_tr1_0_and2_0_and2 .INIT = 4'h2;
  X_LUT2 \DCRbridge1/cntlGen1/AddrFilRWcntl/currentState_h/currentState_tr1_0_and2_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [0]),
    .ADR1(\DCRbridge1.cntlGen1.AddrFilRWcntl.currentState_h.currentState [1]),
    .O(\DCRbridge1/AddrFilWrDone )
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2_0 .INIT = 16'h0400;
  X_LUT4 \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2_0  (
    .ADR0(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .ADR2(\DCRbridge1/currentState_2 [1]),
    .ADR3(\DCRbridge1/cntlGen1/camWrReg ),
    .O(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2_0/O )
  );
  X_BUF \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2_0/LUT4_L_BUF  (
    .I(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2_0/O ),
    .O(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_273 )
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_6_0_0_and2 .INIT = 16'h0800;
  X_LUT4 \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_6_0_0_and2  (
    .ADR0(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [1]),
    .ADR1(\DCRbridge1/cntlGen1/camRdReg ),
    .ADR2(\DCRbridge1/currentState_2 [1]),
    .ADR3(\DCRbridge1.cntlGen1.rdDrecvCntl1.currentState_h.currentState [0]),
    .O(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_6_0_0_and2/O )
  );
  X_BUF \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_6_0_0_and2/LUT4_L_BUF  (
    .I(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_6_0_0_and2/O ),
    .O(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_274 )
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState[1] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState[1]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_274 ),
    .O(\DCRbridge1/currentState_2 [1]),
    .SRST(HOST_RESET_0),
    .SSET(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_272 ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_273 ),
    .O(\DCRbridge1/currentState_2 [0]),
    .SRST(HOST_RESET_0),
    .SSET(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_272 ),
    .CE(VCC),
    .SET(GND),
    .RST(GSR)
  );
  defparam \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2 .INIT = 4'h4;
  X_LUT2 \DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/currentState_ns_9_0_0_0_and2  (
    .ADR0(\DCRbridge1/currentState_2 [1]),
    .ADR1(\DCRbridge1/currentState_2 [0]),
    .O(\DCRbridge1/cntlGen1/AFcamRWcntl1/currentState_h/N_272 )
  );
  defparam \DCRbridge1/dcrRdBypassMuxEn1/N_31_i_152 .INIT = 16'h4EEE;
  X_LUT4 \DCRbridge1/dcrRdBypassMuxEn1/N_31_i_152  (
    .ADR0(\DCRbridge1/dcrRdOutEn ),
    .ADR1(\DCRbridge1.dcrRdEn_ack ),
    .ADR2(\DCRbridge1/dcrRdEn_neg_1159_n ),
    .ADR3(\DCRbridge1/dcrReadReg ),
    .O(\DCRbridge1/dcrRdBypassMuxEn1/N_31_i/O )
  );
  X_BUF \DCRbridge1/dcrRdBypassMuxEn1/N_31_i/LUT4_L_BUF  (
    .I(\DCRbridge1/dcrRdBypassMuxEn1/N_31_i/O ),
    .O(\DCRbridge1/dcrRdBypassMuxEn1/N_31_i )
  );
  defparam \DCRbridge1/dcrRdBypassMuxEn1/dcrRdOutEn .INIT = 1'b0;
  X_SFF \DCRbridge1/dcrRdBypassMuxEn1/dcrRdOutEn  (
    .CLK(dcrClk),
    .I(\DCRbridge1/dcrRdBypassMuxEn1/N_31_i ),
    .O(\DCRbridge1/dcrRdOutEn ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/G_45 .INIT = 8'h01;
  X_LUT3 \emacRegRdSel1/G_45  (
    .ADR0(\emacRegRdSel1/currentState[4] ),
    .ADR1(\emacRegRdSel1/currentState[7] ),
    .ADR2(\emacRegRdSel1/currentState[2] ),
    .O(\emacRegRdSel1.N_104 )
  );
  defparam \emacRegRdSel1/currentState_h/N_66_i_153 .INIT = 16'h5115;
  X_LUT4 \emacRegRdSel1/currentState_h/N_66_i_153  (
    .ADR0(\emacRegRdSel1/currentState_h/currentState_ns_i_and2_0_0_1214_n ),
    .ADR1(\emacRegRdSel1.N_104 ),
    .ADR2(configRdEn),
    .ADR3(StatsRdEn),
    .O(\emacRegRdSel1/currentState_h/N_66_i/O )
  );
  X_BUF \emacRegRdSel1/currentState_h/N_66_i/LUT4_L_BUF  (
    .I(\emacRegRdSel1/currentState_h/N_66_i/O ),
    .O(\emacRegRdSel1/currentState_h/N_66_i )
  );
  X_ZERO \emacRegRdSel1/currentState_h/GND_154  (
    .O(\emacRegRdSel1/currentState_h/GND )
  );
  defparam \emacRegRdSel1/currentState_h/currentState[2] .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[2]  (
    .CLK(HOST_CLK),
    .I(G_1302_n),
    .O(\emacRegRdSel1/currentState[2] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[1]_155 .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[1]_155  (
    .CLK(HOST_CLK),
    .I(G_1301_n),
    .O(\emacRegRdSel1/currentState_h/currentState[1] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[0] .INIT = 1'b1;
  X_SFF \emacRegRdSel1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/N_66_i ),
    .O(\emacRegRdSel1.currentState[0] ),
    .SSET(HOST_RESET_0),
    .CE(VCC),
    .SET(GSR),
    .RST(GND),
    .SRST(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[10]_156 .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[10]_156  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/currentState[5] ),
    .O(\emacRegRdSel1/currentState_h/currentState[10] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[9]_157 .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[9]_157  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/currentState[10] ),
    .O(\emacRegRdSel1/currentState_h/currentState[9] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[8] .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[8]  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/currentState[9] ),
    .O(\emacRegRdSel1.currentState[8] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[7] .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[7]  (
    .CLK(HOST_CLK),
    .I(G_1300_n),
    .O(\emacRegRdSel1/currentState[7] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[5]_158 .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[5]_158  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/currentState[3] ),
    .O(\emacRegRdSel1/currentState_h/currentState[5] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[4] .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[4]  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1.currentState[8] ),
    .O(\emacRegRdSel1/currentState[4] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[3]_159 .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[3]_159  (
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/currentState[1] ),
    .O(\emacRegRdSel1/currentState_h/currentState[3] ),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  defparam \emacRegRdSel1/currentState_h/currentState[6] .INIT = 1'b0;
  X_SFF \emacRegRdSel1/currentState_h/currentState[6]  (
    .CE(NlwRenamedSig_OI_HOST_MIIM_RDY),
    .CLK(HOST_CLK),
    .I(\emacRegRdSel1/currentState_h/GND ),
    .O(\emacRegRdSel1.currentState[6] ),
    .SRST(HOST_RESET_0),
    .SSET(\emacRegRdSel1/currentState_h/N_93 ),
    .SET(GND),
    .RST(GSR)
  );
  defparam \emacRegRdSel1/currentState_h/currentState_ns_i_and2_0_0_1214 .INIT = 8'h8C;
  X_LUT3 \emacRegRdSel1/currentState_h/currentState_ns_i_and2_0_0_1214  (
    .ADR0(MIIMrdEn),
    .ADR1(\emacRegRdSel1.N_104 ),
    .ADR2(\emacRegRdSel1.currentState[0] ),
    .O(\emacRegRdSel1/currentState_h/currentState_ns_i_and2_0_0_1214_n )
  );
  defparam \emacRegRdSel1/currentState_h/currentState_ns_0_and2_0[6] .INIT = 4'h8;
  X_LUT2 \emacRegRdSel1/currentState_h/currentState_ns_0_and2_0[6]  (
    .ADR0(\emacRegRdSel1.currentState[0] ),
    .ADR1(MIIMrdEn),
    .O(\emacRegRdSel1/currentState_h/N_93 )
  );
  defparam \AFrd1/currentState_h/currentState_ns_0_and2_0[0] .INIT = 8'h02;
  X_LUT3 \AFrd1/currentState_h/currentState_ns_0_and2_0[0]  (
    .ADR0(AFcfgRdEn),
    .ADR1(\AFrd1.currentState_h.currentState [0]),
    .ADR2(DCRemacEnable),
    .O(\AFrd1/currentState_h/currentState_ns_0_and2_0[0]/O )
  );
  X_BUF \AFrd1/currentState_h/currentState_ns_0_and2_0[0]/LUT3_L_BUF  (
    .I(\AFrd1/currentState_h/currentState_ns_0_and2_0[0]/O ),
    .O(\AFrd1/currentState_h/N_37 )
  );
  defparam \AFrd1/currentState_h/currentState[0] .INIT = 1'b0;
  X_SFF \AFrd1/currentState_h/currentState[0]  (
    .CLK(HOST_CLK),
    .I(\AFrd1/currentState_h/N_37 ),
    .O(\AFrd1.currentState_h.currentState [0]),
    .SRST(HOST_RESET_0),
    .CE(VCC),
    .SET(GND),
    .RST(GSR),
    .SSET(GND)
  );
  X_ONE NlwBlock_hostInterface_VCC (
    .O(VCC)
  );
  X_ZERO NlwBlock_hostInterface_GND (
    .O(GND)
  );
/* synthesis translate_on */
endmodule

