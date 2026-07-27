//-----------------------------------------------------------------------------
// Copyright (c) 1999-2002 Xilinx Inc.  All rights reserved.
//-----------------------------------------------------------------------------
// Title      : ILA Pro Core Xilinx XST Usage Example
// Project    : ChipScope
//-----------------------------------------------------------------------------
// File       : ila.v
// Company    : Xilinx Inc.
// Created    : 2002/03/27
//-----------------------------------------------------------------------------
// Description: Example of how to instantiate the ILA Pro core in a Verilog 
//              design for use with the Xilinx XST synthesis tool.
//-----------------------------------------------------------------------------


//-------------------------------------------------------------------
//
//  ILA Pro core module declaration
//
//-------------------------------------------------------------------
module ila
  (
    control,
    clk,
    trig0
  );
  input [35:0] control;
  input clk;
  input [13:0] trig0;
endmodule



