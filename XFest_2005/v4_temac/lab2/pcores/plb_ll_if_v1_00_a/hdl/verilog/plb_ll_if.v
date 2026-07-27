///////////////////////////////////////////////////////////////////////////////
//
//    File Name:  plb_ll_if.v
//      Version:  1.0
//         Date:  08/15/03
//        Model:  PLB LocalLink Module
//                This module instantiates an PLB based Slave SRAM IPIF and
//                an IPIF based LocalLink module to build an PLB connected 
//                LocalLink device
//
//      Company:  Xilinx, Inc.
//  Contributor:  Systems Engineering Group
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
//                (c) Copyright 2003 Xilinx, Inc.
//                All rights reserved.
//
///////////////////////////////////////////////////////////////////////////////


///////////////////////////////////////////////////////////////////////////////
// Module Declaration
///////////////////////////////////////////////////////////////////////////////

module plb_ll_if (
  PLB_Clk,
  PLB_Rst,
// PLB Slave Interface
  // Transfer Qualifiers Signals
  // Inputs
  PLB_PAValid,
  PLB_busLock,
  PLB_masterID,
  PLB_RNW,
  PLB_BE,
  PLB_size,
  PLB_type,
  PLB_MSize,
  PLB_compress,
  PLB_guarded,
  PLB_ordered,
  PLB_lockErr,
  PLB_abort,
  PLB_ABus,
  // Outputs
  Sl_addrAck,
  Sl_wait,
  Sl_SSize,
  Sl_rearbitrate,
  Sl_MBusy,
  Sl_MErr,
  // Adress Pipelining Signals
  // Inputs
  PLB_SAValid,
  PLB_rdPrim,
  PLB_wrPrim,
  // Write Data Bus Signals
  // Inputs
  PLB_wrDBus,
  PLB_wrBurst,
  // Outputs
  Sl_wrDAck,
  Sl_wrComp,
  Sl_wrBTerm,
  // Read Data Bus Signals
  // Inputs
  PLB_rdBurst,
  // Outputs
  Sl_rdDBus,
  Sl_rdWdAddr,
  Sl_rdDAck,
  Sl_rdComp,
  Sl_rdBTerm,
  PLB_pendPri,
  PLB_pendReq,
  PLB_reqPri,
  // LocalLink Interface Signals
  // Transmit 
  ll_tx_data,          // O  [0:31]
  ll_tx_rem,           // O  [0:3]
  ll_tx_sof_n,         // O
  ll_tx_eof_n,         // O
  ll_tx_sop_n,         // O
  ll_tx_eop_n,         // O
  ll_tx_src_rdy_n,     // O
  ll_tx_dst_rdy_n,     // I
  // Receive
  ll_rx_data,          // I  [0:31]
  ll_rx_rem,           // I  [0:3]
  ll_rx_sof_n,         // I
  ll_rx_eof_n,         // I
  ll_rx_sop_n,         // I
  ll_rx_eop_n,         // I
  ll_rx_src_rdy_n,     // I
  ll_rx_dst_rdy_n      // O
  );  

  parameter C_NUM_MASTERS = 2;
  parameter C_BASEADDR = 32'ha0100000;
  parameter C_HIGHADDR = 32'ha01000ff;
  parameter C_PLB_DWIDTH = 64;
  parameter C_PLB_AWIDTH = 32;
  parameter C_PLB_MID_WIDTH = 1;
  
///////////////////////////////////////////////////////////////////////////////
// Port Declarations
///////////////////////////////////////////////////////////////////////////////

  input         PLB_Clk;
  input         PLB_Rst;
// PLB Slave Interface
  // Transfer Qualifiers Signals
  input         PLB_PAValid;
  input         PLB_busLock;
  input  [0:C_PLB_MID_WIDTH-1]  PLB_masterID;
  input         PLB_RNW;
  input  [0:7]  PLB_BE;
  input  [0:3]  PLB_size;
  input  [0:2]  PLB_type;
  input  [0:1]  PLB_MSize;
  input         PLB_compress;
  input         PLB_guarded;
  input         PLB_ordered;
  input         PLB_lockErr;
  input         PLB_abort;
  input  [0:31] PLB_ABus;
  output        Sl_addrAck;
  output        Sl_wait;
  output [0:1]  Sl_SSize;
  output        Sl_rearbitrate;
  output [0:C_NUM_MASTERS-1] Sl_MBusy;
  output [0:C_NUM_MASTERS-1] Sl_MErr;
  // Adress Pipelining Signals
  input         PLB_SAValid;
  input         PLB_rdPrim;
  input         PLB_wrPrim;
  // Write Data Bus Signals
  input  [0:63] PLB_wrDBus;
  input         PLB_wrBurst;
  output        Sl_wrDAck;
  output        Sl_wrComp;
  output        Sl_wrBTerm;
  // Read Data Bus Signals
  input         PLB_rdBurst;
  output [0:63] Sl_rdDBus;
  output [0:3]  Sl_rdWdAddr;
  output        Sl_rdDAck;
  output        Sl_rdComp;
  output        Sl_rdBTerm;
  input [0:1]   PLB_pendPri;
  input         PLB_pendReq;
  input [0:1]   PLB_reqPri;
  // LocalLink Interface Signals
  // Transmit 
  output [0:31] ll_tx_data;
  output [0:3]  ll_tx_rem;
  output        ll_tx_sof_n;
  output        ll_tx_eof_n;
  output        ll_tx_sop_n;
  output        ll_tx_eop_n;
  output        ll_tx_src_rdy_n;
  input         ll_tx_dst_rdy_n;
  // Receive
  input  [0:31] ll_rx_data;
  input  [0:3]  ll_rx_rem;
  input         ll_rx_sof_n;
  input         ll_rx_eof_n;
  input         ll_rx_sop_n;
  input         ll_rx_eop_n;
  input         ll_rx_src_rdy_n;
  output        ll_rx_dst_rdy_n;
   
///////////////////////////////////////////////////////////////////////////////
// Signal Declarations
///////////////////////////////////////////////////////////////////////////////

  wire   [0:31] Bus2IP_Addr;
  wire   [0:3]  Bus2IP_BE;
  wire          Bus2IP_Clk;
  wire   [0:31] Bus2IP_Data;
  wire          Bus2IP_RdReq;
  wire          Bus2IP_Reset;
  wire          Bus2IP_SRAM_CE;
  wire          Bus2IP_WrReq;
  wire   [0:31] IP2Bus_Data;
  wire          IP2Bus_Error;
  wire          IP2Bus_RdAck;
  wire          IP2Bus_Retry;
  wire          IP2Bus_ToutSup;
  wire          IP2Bus_WrAck;


   
///////////////////////////////////////////////////////////////////////////////
// Parameter Declarations
///////////////////////////////////////////////////////////////////////////////

  parameter C_LSB_ADDR      = 25;

///////////////////////////////////////////////////////////////////////////////
// Module Instantiations
///////////////////////////////////////////////////////////////////////////////

plb_ipif_slv_sram #(C_LSB_ADDR, C_BASEADDR) IPIF(
  .SYS_plbClk(PLB_Clk),
  .SYS_plbReset(PLB_Rst),
// PLB Slave Interface
  // Transfer Qualifiers Signals
  // Inputs
  .PLB_PAValid(PLB_PAValid),
  .PLB_busLock(PLB_busLock),
  .PLB_masterID({3'b0,PLB_masterID}),
  .PLB_RNW(PLB_RNW),
  .PLB_BE(PLB_BE),
  .PLB_size(PLB_size),
  .PLB_type(PLB_type),
  .PLB_MSize(PLB_MSize),
  .PLB_compress(1'b0),
  .PLB_guarded(PLB_guarded),
  .PLB_ordered(1'b0),
  .PLB_lockErr(PLB_lockErr),
  .PLB_abort(PLB_abort),
  .PLB_ABus(PLB_ABus),
  // Outputs
  .Sl_addrAck(Sl_addrAck),
  .Sl_wait(Sl_wait),
  .Sl_SSize(Sl_SSize),
  .Sl_rearbitrate(Sl_rearbitrate),
  .Sl_MBusy(Sl_MBusy[0:C_NUM_MASTERS-1]),
  .Sl_MErr(Sl_MErr[0:C_NUM_MASTERS-1]),
  // Adress Pipelining Signals
  // Inputs
  .PLB_SAValid(PLB_SAValid),
  .PLB_rdPrim(PLB_rdPrim),
  .PLB_wrPrim(PLB_wrPrim),
  // Write Data Bus Signals
  // Inputs
  .PLB_wrDBus(PLB_wrDBus),
  .PLB_wrBurst(PLB_wrBurst),
  // Outputs
  .Sl_wrDAck(Sl_wrDAck),
  .Sl_wrComp(Sl_wrComp),
  .Sl_wrBTerm(Sl_wrBTerm),
  // Read Data Bus Signals
  // Inputs
  .PLB_rdBurst(PLB_rdBurst),
  // Outputs
  .Sl_rdDBus(Sl_rdDBus),
  .Sl_rdWdAddr(Sl_rdWdAddr),
  .Sl_rdDAck(Sl_rdDAck),
  .Sl_rdComp(Sl_rdComp),
  .Sl_rdBTerm(Sl_rdBTerm),
  // Ouput to IP Signals
  .Bus2IP_Clk(Bus2IP_Clk),
  .Bus2IP_Reset(Bus2IP_Reset),
  .Bus2IP_Addr(Bus2IP_Addr),
  .Bus2IP_BE(Bus2IP_BE),
  .Bus2IP_Data(Bus2IP_Data),
  .Bus2IP_RdReq(Bus2IP_RdReq),
  .Bus2IP_SRAM_CE(Bus2IP_SRAM_CE),
  .Bus2IP_WrReq(Bus2IP_WrReq),
  // Input from IP Signals
  .IP2Bus_Data(IP2Bus_Data),
  .IP2Bus_Error(IP2Bus_Error),
  .IP2Bus_RdAck(IP2Bus_RdAck),
  .IP2Bus_Retry(IP2Bus_Retry),
  .IP2Bus_ToutSup(IP2Bus_ToutSup),
  .IP2Bus_WrAck(IP2Bus_WrAck)
  );

ll_ipif ll_ipif (
  .Bus2IP_Addr    (Bus2IP_Addr),    // I  [0:31]
  .Bus2IP_BE      (Bus2IP_BE),      // I  [0:3]
  .Bus2IP_Clk     (Bus2IP_Clk),     // I
  .Bus2IP_Data    (Bus2IP_Data),    // I  [0:31]
  .Bus2IP_RdReq   (Bus2IP_RdReq),   // I
  .Bus2IP_Reset   (Bus2IP_Reset),   // I
  .Bus2IP_SRAM_CE (Bus2IP_SRAM_CE), // I
  .Bus2IP_WrReq   (Bus2IP_WrReq),   // I
  .IP2Bus_Data    (IP2Bus_Data),    // O  [0:31]
  .IP2Bus_Error   (IP2Bus_Error),   // O
  .IP2Bus_RdAck   (IP2Bus_RdAck),   // O
  .IP2Bus_Retry   (IP2Bus_Retry),   // O
  .IP2Bus_ToutSup (IP2Bus_ToutSup), // O
  .IP2Bus_WrAck   (IP2Bus_WrAck),   // O
  // Transmit LocalLink Signals
  .ll_tx_data     (ll_tx_data),        // O   [0:31]
  .ll_tx_rem      (ll_tx_rem),         // O   [0:3]
  .ll_tx_sof_n     (ll_tx_sof_n),      // O
  .ll_tx_eof_n     (ll_tx_eof_n),      // O
  .ll_tx_sop_n     (ll_tx_sop_n),      // O
  .ll_tx_eop_n     (ll_tx_eop_n),      // O
  .ll_tx_src_rdy_n (ll_tx_src_rdy_n),  // O
  .ll_tx_dst_rdy_n (ll_tx_dst_rdy_n),  // I
  // Receive LocalLink Signals
  .ll_rx_data     (ll_rx_data),       // I   [0:31]
  .ll_rx_rem      (ll_rx_rem),        // I   [0:3]
  .ll_rx_sof_n     (ll_rx_sof_n),     // I
  .ll_rx_eof_n     (ll_rx_eof_n),     // I
  .ll_rx_sop_n     (ll_rx_sop_n),     // I
  .ll_rx_eop_n     (ll_rx_eop_n),     // I
  .ll_rx_src_rdy_n (ll_rx_src_rdy_n), // I
  .ll_rx_dst_rdy_n (ll_rx_dst_rdy_n)  // O
  );

endmodule
