//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:34 $
//
//////////////////////////////////////////////////////////////////////////////
// SHIFTER - Generic One-Hot Shifter
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: shifter.v
//
// Description:
//  This module implements a generic one-hot barrel shifter.  The module
//  shifts from left to right 1 bit when enabled. The bits that fall off
//  the right side are wrapped around to the left. The shift operation is
//  captured in an internal register, and is presented on DOUT 1 clock cycle
//  following EN.
//
//  NOTE: The output bits are reversed so the shifter shits from
//        lower number bits to higher number bits.  This makes it look like
//        the shifter is shifting from left to right.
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
`timescale 1 ns/1 ps

module SHIFTER #(
  parameter C_DWIDTH  = 8
)
(
  output reg  [C_DWIDTH-1:0]     S,      // Shift Register Output
  input  wire                    EN,     // Shift enable
  input  wire                    CLK,    // Clock
  input  wire                    RESET   // Sync Reset
);

reg [C_DWIDTH-1:0] barrel_shifter_next;
reg [C_DWIDTH-1:0] barrel_shifter;

//////////////////////////////////////////////////////////////////////////////
// Barrel Shifter Register
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
    barrel_shifter <= {1'b1, {C_DWIDTH-1{1'b0}}};
  else if (EN)
  begin
    barrel_shifter <= barrel_shifter_next;
  end
end

//////////////////////////////////////////////////////////////////////////////
// Barrel Shifter Muxes
//////////////////////////////////////////////////////////////////////////////
always @*
begin : SHIFTER_LOGIC
   integer i;

   // synthesis loop_limit 200
   for(i=0 ; i<C_DWIDTH ; i=i+1)
   begin
      barrel_shifter_next[i] <= barrel_shifter[ (i + 1) % C_DWIDTH ];
   end
end

//////////////////////////////////////////////////////////////////////////////
// Assign internal Barrel Shifter Register to S (swap bits)
//////////////////////////////////////////////////////////////////////////////
always @*
begin : OUTPUT_GEN
  integer j;

  for (j=0 ; j<C_DWIDTH ; j=j+1)
  begin
    S[j] <= barrel_shifter[C_DWIDTH - 1 - j];
  end
end

endmodule
