///////////////////////////////////////////////////////////////////////////////
//
//    File Name:  ll_ipif.v
//      Version:  1.0
//         Date:  08/15/03
//        Model:  LocalLink IPIF Module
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

module ll_ipif (
  // IPIF Signals
  Bus2IP_Addr,     // I  [0:31]
  Bus2IP_BE,       // I  [0:3]
  Bus2IP_Clk,      // I
  Bus2IP_Data,     // I  [0:31]
  Bus2IP_RdReq,    // I
  Bus2IP_Reset,    // I
  Bus2IP_SRAM_CE,  // I
  Bus2IP_WrReq,    // I
  IP2Bus_Data,     // O  [0:31]
  IP2Bus_Error,    // O
  IP2Bus_RdAck,    // O
  IP2Bus_Retry,    // O
  IP2Bus_ToutSup,  // O
  IP2Bus_WrAck,    // O
  // LocalLink Interface Signals
  // Transmit 
  ll_tx_data,        // O  [0:31]
  ll_tx_rem,         // O  [0:3]
  ll_tx_sof_n,       // O
  ll_tx_eof_n,       // O
  ll_tx_sop_n,       // O
  ll_tx_eop_n,       // O
  ll_tx_src_rdy_n,   // O
  ll_tx_dst_rdy_n,   // I
  // Receive
  ll_rx_data,        // I  [0:31]
  ll_rx_rem,         // I  [0:3]
  ll_rx_sof_n,       // I
  ll_rx_eof_n,       // I
  ll_rx_sop_n,       // I
  ll_rx_eop_n,       // I
  ll_rx_src_rdy_n,   // I
  ll_rx_dst_rdy_n    // O
  );


///////////////////////////////////////////////////////////////////////////////
// Port Declarations
///////////////////////////////////////////////////////////////////////////////

  // IPIF Signals
  input  [0:31] Bus2IP_Addr;    
  input  [0:3]  Bus2IP_BE;      
  input         Bus2IP_Clk;     
  input  [0:31] Bus2IP_Data;    
  input         Bus2IP_RdReq;   
  input         Bus2IP_Reset;   
  input         Bus2IP_SRAM_CE; 
  input         Bus2IP_WrReq;   
  output [0:31] IP2Bus_Data;    
  output        IP2Bus_Error;   
  output        IP2Bus_RdAck;   
  output        IP2Bus_Retry;   
  output        IP2Bus_ToutSup; //supression on = 1
  output        IP2Bus_WrAck;   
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

  reg          IP2Bus_RdAck;
  reg          IP2Bus_WrAck;
  reg [0:31]   IP2Bus_Data;

  reg [3:0]    state;
  reg [3:0]    next_state;
  reg          ll_tx_src_rdy_n;
  reg          ll_tx_data_reg_ce;
  reg [31:0]   ll_tx_data_reg;   
  reg          ll_rx_dst_rdy_n;
  reg          ll_rx_data_reg_ce;
  reg [31:0]   ll_rx_data_reg;

///////////////////////////////////////////////////////////////////////////////
// Parameter Declarations
///////////////////////////////////////////////////////////////////////////////

   
///////////////////////////////////////////////////////////////////////////////
// Main Body of Code
///////////////////////////////////////////////////////////////////////////////

`define s0        4'b0000
`define s1        4'b0001
`define s2        4'b0010
`define s3        4'b0011
`define s4        4'b0100

   assign IP2Bus_Error      = 1'b0;
   assign IP2Bus_Retry      = 1'b0;
   assign IP2Bus_ToutSup    = 1'b1;  //supression on = 1

// Next State register
always @(posedge Bus2IP_Clk)
   if (Bus2IP_Reset) begin
     state <= `s0;
   end
   else begin
     state <= next_state;
   end

// ll_tx_data storage register
always @(posedge Bus2IP_Clk)
   if (Bus2IP_Reset) begin
     ll_tx_data_reg <= 32'b0;
   end
   else begin
     if (ll_tx_data_reg_ce) begin
       ll_tx_data_reg <= Bus2IP_Data;
     end
   end

// ll_rx_data storage register
always @(posedge Bus2IP_Clk)
   if (Bus2IP_Reset) begin
     ll_rx_data_reg <= 32'b0;
   end
   else begin
     if (ll_rx_data_reg_ce) begin
       ll_rx_data_reg <= ll_rx_data;
     end
   end   

// Connect to external interface
// pmh Chris used different values; dummy is ll_{t,r}x_src_rdy
// assign {ll_tx_eop, ll_tx_sop, ll_tx_eof, ll_tx_sof, ll_tx_rem} = 
//  Bus2IP_Data[24:31];
wire dummy;
assign {ll_tx_sof_n, ll_tx_eof_n, ll_tx_sop_n, ll_tx_eop_n, dummy, 
  ll_tx_rem} = Bus2IP_Data[23:31];
assign ll_tx_data = ll_tx_data_reg;

always @(state or Bus2IP_RdReq or Bus2IP_WrReq or Bus2IP_Addr[26:28] or 
  ll_tx_dst_rdy_n or ll_rx_data_reg or ll_rx_rem or ll_rx_sof_n or 
  ll_rx_eof_n or ll_rx_sop_n or ll_rx_eop_n or ll_rx_src_rdy_n)
begin

   IP2Bus_RdAck <= 1'b0;
   IP2Bus_WrAck <= 1'b0;
   ll_tx_data_reg_ce <= 1'b0;
   ll_rx_data_reg_ce <= 1'b0;
   ll_tx_src_rdy_n <= 1'b1;
   ll_rx_dst_rdy_n <= 1'b1;
   IP2Bus_Data <= 32'b0;
  
case (state)

`s0 : begin
   // Save ll_tx_data
   if (Bus2IP_WrReq & Bus2IP_Addr[26:28]==3'b000) begin
      IP2Bus_WrAck <= 1'b1;
      ll_tx_data_reg_ce <= 1'b1;
      next_state <= `s0;
   end
   // Toggle tx_src_rdy; the data bus contains the qualifiers
   // The LL data is the data registered in the above register
   else if (Bus2IP_WrReq & Bus2IP_Addr[26:28]==3'b001) begin
      IP2Bus_WrAck <= 1'b1;
      ll_tx_src_rdy_n <= 1'b0;
      next_state <= `s0;
      end
   // Check if transmit can accept more data
   else if (Bus2IP_RdReq & Bus2IP_Addr[26:28]==3'b010) begin
      IP2Bus_RdAck <= 1'b1;
      IP2Bus_Data <= {31'b0, ll_tx_dst_rdy_n};
      next_state <= `s0;
      end
   // Read ll_rx_data
   else if (Bus2IP_RdReq & Bus2IP_Addr[26:28]==3'b100) begin
      IP2Bus_RdAck <= 1'b1;
      IP2Bus_Data <= ll_rx_data_reg;
      next_state <= `s0;  
      end
   // Read Receive Qualifiers 
   else if (Bus2IP_RdReq & Bus2IP_Addr[26:28]==3'b101) begin
      IP2Bus_RdAck <= 1'b1;
      // pmh Chris used different values;
      // IP2Bus_Data <= {23'b0, ll_rx_src_rdy, ll_rx_eop, ll_rx_sop, 
      //   ll_rx_eof, ll_rx_sof, ll_rx_rem};
      IP2Bus_Data <= {23'b0, ll_rx_sof_n, ll_rx_eof_n, ll_rx_sop_n, 
        ll_rx_eop_n, ll_rx_src_rdy_n, ll_rx_rem};
      ll_rx_data_reg_ce <= 1'b1;
      ll_rx_dst_rdy_n <= 1'b0;
      next_state <= `s0;
      end
   // Ensure all reads complete
   else if (Bus2IP_RdReq) begin
      IP2Bus_RdAck <= 1'b1;
      next_state <= `s0;
      end
   // Ensure all writes complete
   else if (Bus2IP_WrReq) begin
      IP2Bus_WrAck <= 1'b1;
      next_state <= `s0;
      end      
   else begin
      next_state <= `s0;
      end

   end // case: `s0

default : begin
   next_state <= `s0;
  end // case: default

endcase // case(state)
   
end

endmodule //  ll_ipif

