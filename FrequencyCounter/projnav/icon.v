//-----------------------------------------------------------------------------
// Copyright (c) 1999-2002 Xilinx Inc.  All rights reserved.
//-----------------------------------------------------------------------------
// Title      : ICON Pro Core Xilinx XST Usage Example
// Project    : ChipScope
//-----------------------------------------------------------------------------
// File       : icon_xst_example.v
// Company    : Xilinx Inc.
// Created    : 2002/03/27
//-----------------------------------------------------------------------------
// Description: Example of how to instantiate the ICON Pro core in a Verilog 
//              design for use with the Xilinx XST synthesis tool.
//-----------------------------------------------------------------------------


//-------------------------------------------------------------------
//
//  ICON Pro core module declaration
//
//-------------------------------------------------------------------
module icon 
  (
      control0
  );
  output [35:0] control0;
endmodule
