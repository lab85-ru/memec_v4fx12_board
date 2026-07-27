////////////////////////////////////////////////////////////////////////////////
// Module: UltraController 4-I-Side Block RAM, 4-D-Side Block RAM
////////////////////////////////////////////////////////////////////////////////
//
//     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
//     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
//     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
//     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
//     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
//     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
//     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
//     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
//     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
//     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
//     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//     FOR A PARTICULAR PURPOSE.
//     
//     (c) Copyright 2002 Xilinx, Inc.
//     All rights reserved.
// 
//----------------------------------------------------------------------------
//----------------------------------------------------------------------------
// Filename:     uc_4i_4d.v
// 
// Description:    
// Module instantiates an UltraController for Demonstration
//
// Design Notes:
//   
//-----------------------------------------------------------------------------
//-----------------------------------------------------------------------------
// Author:	APD/SEG	
// History:     2003.08.26 - initial release
// 
//
//-----------------------------------------------------------------------------

module UltraController_Demo (
			     sys_clk, 
			     nsys_rst, 
			     gpio_out,
				sig_in
			     );
input  	       sys_clk;
input 	       nsys_rst; 
input 		  sig_in;
wire   [0:31] gpio_in;  // 3 inputs for Push Buttons
output 	[0:31] gpio_out; // 15 outputs for LCD and LEDs

////////////////////////////////////////////////////////////////////////////////
// Internal signals
////////////////////////////////////////////////////////////////////////////////


//Instantiating BUFGP on Input Clock
wire  uc_sys_clk;
BUFGP U1 (.I(sys_clk), .O(uc_sys_clk));

////////////////////////////////////////////////////////////////////////////////
// Instantiate the UltraController Core
////////////////////////////////////////////////////////////////////////////////
system uc_4i_4d ( 
		  .sys_rst          (~nsys_rst),       // I - Active High reset
		  .sys_clk          (uc_sys_clk ),           // I
		  .gpio_out         (gpio_out),              // O
		  .gpio_in          (gpio_in)                // I
		  );

////////////////////////////////////////////////////////////////////////////////
// Instantiate the Frequency Counter
////////////////////////////////////////////////////////////////////////////////

freq_if freq_unit(	.clk_100MHz	(uc_sys_clk), 
				.sig_in		(sig_in), 
				.freq_data	(gpio_in), 
				.ppc_ctl		(gpio_out)
				);

   
/* -----\/----- EXCLUDED -----\/-----
////////////////////////////////////////////////////////////////////////////////
//  ChipScope Pro Instantiation
////////////////////////////////////////////////////////////////////////////////

wire [35:0] control0;
icon icon
    (
      .control0(control0)
    );

ila ila(
      .control(control0),
      .clk(uc_sys_clk),
      .trig0({gpio_out[22:31], gpio_out[17:20]})
    );
 -----/\----- EXCLUDED -----/\----- */


endmodule
