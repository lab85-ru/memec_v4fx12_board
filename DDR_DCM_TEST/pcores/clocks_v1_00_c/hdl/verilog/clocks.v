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
//     (c) Copyright 2004 Xilinx, Inc.
//     All rights reserved.
//

module clocks
  (
   dcm_clk,       // I
   dcm_rst_n,     // I
   sys_clk,       // O
   sys_clk_n,     // O
   sys_clk90,     // O
   sys_clk270,    // O
   ddr_fb_clk,    // I
   ddr_fb_clk90,  // O
   ddr_fb_clk270, // O
   dcm_locked,    // O
   proc_clk,      // O	
   ps_in,         // I
   ps_incdec      // I
   
   );
  input  dcm_clk;
  input  dcm_rst_n;
  output sys_clk;
  output sys_clk_n;
  output sys_clk90;
  output sys_clk270;
  input  ddr_fb_clk;
  output ddr_fb_clk90;
  output ddr_fb_clk270;
  output dcm_locked;
  output proc_clk;
  input ps_in;
  input ps_incdec;

  wire    [3:0] por_ff;

  wire         dcm_rst = ~dcm_rst_n;
  wire         dcm1_rst;
  wire         dcm2_rst;
  wire         clk_i;
  wire         proc_clk_i;  
  wire         clk;         // clk_i after BUFG
  wire         clk90_i;
  wire         clk90;       // clk90_i after BUFG
  wire         ddrclk0_i;
  wire         ddrclk0;
  wire         ddrclk90_i;
  wire         ddrclk90;
  wire         dcm1_locked;
  wire         dcm2_locked;
  
  wire         ps_in_pulse;     // edge detect for ps_in
  wire         ps_in_pulse_q;   // edge detect for ps_in registered
  wire         ps_in_d0;        // ps_in registered
  wire         ps_in_d1;        // ps_in delayed by one clock
  wire         ps_in_d2;        // ps_in delayed by two clocks

  wire         ps_incdec_d0;        // ps_incdec registered

  /////////////////////////////////////////////////////////////////////////////
  // DCM 1 Instantiation
  /////////////////////////////////////////////////////////////////////////////

  DCM dcm1
    (
     .CLK0     (clk_i),       // O
     .CLK180   (),            // O
     .CLK270   (),            // O
     .CLK2X    (),            // O
     .CLK2X180 (),            // O
     .CLK90    (clk90_i),     // O
     .CLKDV    (),            // O
     .CLKFB    (clk),         // I
     .CLKFX    (proc_clk_i),  // O
     .CLKFX180 (),            // O
     .CLKIN    (dcm_clk),     // I
     .DSSEN    (1'b0),        // I
     .LOCKED   (dcm1_locked), // O
     .PSCLK    (1'b0),        // I
     .PSDONE   (),            // O
     .PSEN     (1'b0),        // I
     .PSINCDEC (1'b0),        // I
     .RST      (dcm1_rst),    // I
     .STATUS   ()             // O
     ) /* synthesis xc_props = "CLK_FEEDBACK=1X,CLKDV_DIVIDE=3.0,CLKFX_DIVIDE=1,CLKFX_MULTIPLY=3,CLKIN_DIVIDE_BY_2=FALSE,CLKIN_PERIOD=10,CLKOUT_PHASE_SHIFT=NONE,DESKEW_ADJUST=SYSTEM_SYNCHRONOUS,DFS_FREQUENCY_MODE=HIGH,DLL_FREQUENCY_MODE=LOW,DUTY_CYCLE_CORRECTION=TRUE,PHASE_SHIFT=0,STARTUP_WAIT=FALSE"*/;

 // synthesis attribute CLK_FEEDBACK          of dcm1 is "1X"
 // synthesis attribute CLKDV_DIVIDE          of dcm1 is "3.0"
 // synthesis attribute CLKFX_DIVIDE          of dcm1 is "1"
 // synthesis attribute CLKFX_MULTIPLY        of dcm1 is "3"
 // synthesis attribute CLKIN_DIVIDE_BY_2     of dcm1 is "FALSE"
 // synthesis attribute CLKIN_PERIOD          of dcm1 is "10"
 // synthesis attribute CLKOUT_PHASE_SHIFT    of dcm1 is "NONE"
 // synthesis attribute DESKEW_ADJUST         of dcm1 is "SYSTEM_SYNCHRONOUS"
 // synthesis attribute DFS_FREQUENCY_MODE    of dcm1 is "HIGH"
 // synthesis attribute DLL_FREQUENCY_MODE    of dcm1 is "LOW"
 // synthesis attribute DUTY_CYCLE_CORRECTION of dcm1 is "TRUE"
 // synthesis attribute PHASE_SHIFT           of dcm1 is "0"
 // synthesis attribute STARTUP_WAIT          of dcm1 is "FALSE"

   
   /* synthesis translate_off */
   defparam dcm1.CLK_FEEDBACK = "1X";
   defparam dcm1.CLKDV_DIVIDE = 3.0;
   defparam dcm1.CLKFX_DIVIDE = 1;
   defparam dcm1.CLKFX_MULTIPLY = 3;
   defparam dcm1.CLKIN_DIVIDE_BY_2 = "FALSE";
   defparam dcm1.CLKIN_PERIOD = 10;
   defparam dcm1.CLKOUT_PHASE_SHIFT = "NONE";
   defparam dcm1.DESKEW_ADJUST = "SYSTEM_SYNCHRONOUS";
   defparam dcm1.DFS_FREQUENCY_MODE = "HIGH";
   defparam dcm1.DLL_FREQUENCY_MODE = "LOW";
   defparam dcm1.DUTY_CYCLE_CORRECTION = "TRUE";
   defparam dcm1.PHASE_SHIFT = 0;
   defparam dcm1.STARTUP_WAIT = "FALSE";
   /* synthesis translate_on */
  
  /////////////////////////////////////////////////////////////////////////////
  // DCM 2 Instantiation
  /////////////////////////////////////////////////////////////////////////////

  DCM dcm2
    (
     .CLK0     (ddrclk0_i),         // O
     .CLK180   (),                  // O
     .CLK270   (),                  // O
     .CLK2X    (),                  // O
     .CLK2X180 (),                  // O
     .CLK90    (ddrclk90_i),        // O
     .CLKDV    (),                  // O
     .CLKFB    (ddrclk0),           // I
     .CLKFX    (),                  // O
     .CLKFX180 (),                  // O
     .CLKIN    (ddr_fb_clk),        // I
     .DSSEN    (1'b0),              // I
     .LOCKED   (dcm2_locked),       // O
     .PSCLK    (sys_clk),           // I 
     .PSDONE   (),                  // O
     .PSEN     (ps_in_pulse_q),     // I (registered re pulse of ps_in)
     .PSINCDEC (ps_incdec_d0),      // I (increment or decrement as directed by gpio)
     .RST      (dcm2_rst),          // I
     .STATUS   ()                   // O
     );

  // synthesis attribute DLL_FREQUENCY_MODE of dcm2 is "LOW"
  // synthesis attribute CLKOUT_PHASE_SHIFT of dcm2 is "VARIABLE"
  // synthesis attribute PHASE_SHIFT of dcm2 is "0"
  // synthesis attribute CLKIN_PERIOD of dcm2 is "10"


  /////////////////////////////////////////////////////////////////////////////
  // Global Buffers to drive clock outputs from DCM
  /////////////////////////////////////////////////////////////////////////////
  BUFG clk_bufg        (.I(clk_i),         .O(clk));
  BUFG proc_clk_bufg   (.I(proc_clk_i),    .O(proc_clk));
  BUFG clk90_bufg      (.I(clk90_i),       .O(clk90));
  BUFG ddrclk0_bufg    (.I(ddrclk0_i),     .O(ddrclk0));
  BUFG ddrclk90_bufg   (.I(ddrclk90_i),    .O(ddrclk90));


  /////////////////////////////////////////////////////////////////////////////
  // Phase Shift Logic
  /////////////////////////////////////////////////////////////////////////////

  // Create pulse signal for ps_en on DCM2
  FD dff0 (.C(sys_clk), .D(ps_in),     .Q(ps_in_d0));
  FD dff1 (.C(sys_clk), .D(ps_in_d0),  .Q(ps_in_d1));  
  FD dff2 (.C(sys_clk), .D(ps_in_d1),  .Q(ps_in_d2));
  FD dff3 (.C(sys_clk), .D(ps_in_pulse),  .Q(ps_in_pulse_q)); 

  assign ps_in_pulse = ps_in_d1 & ~ps_in_d2; 

  // Create a registered ps_incdec signal on DCM2
  FD dff4 (.C(sys_clk), .D(ps_incdec),     .Q(ps_incdec_d0));


  /////////////////////////////////////////////////////////////////////////////
  // Reset Logic
  /////////////////////////////////////////////////////////////////////////////

  // Use Free Running (Non-DCM controlled) clock to control logic to
  // generate a power-on reset pulse to the DCMs. This ensures a clean
  // startup reset pulse on the DCMs.
   FDP por_ff3 (.C(dcm_clk), .D(1'b0), .Q(por_ff[3]), .PRE(dcm_rst));
   FDP por_ff2 (.C(dcm_clk), .D(por_ff[3]), .Q(por_ff[2]), .PRE(dcm_rst));
   FDP por_ff1 (.C(dcm_clk), .D(por_ff[2]), .Q(por_ff[1]), .PRE(dcm_rst));
   FDP por_ff0 (.C(dcm_clk), .D(por_ff[1]), .Q(por_ff[0]), .PRE(dcm_rst));

   // synthesis attribute INIT of por_ff3 is "1"
   // synthesis attribute INIT of por_ff2 is "1"
   // synthesis attribute INIT of por_ff1 is "1"
   // synthesis attribute INIT of por_ff0 is "1"
   
   // synthesis translate_off
   defparam    por_ff3.INIT = 1'b1;
   defparam    por_ff2.INIT = 1'b1;
   defparam    por_ff1.INIT = 1'b1;
   defparam    por_ff0.INIT = 1'b1;
   // synthesis translate_on
   
  assign   dcm1_rst = por_ff[0];
  assign   dcm2_rst = por_ff[0] | ~dcm1_locked;

  /////////////////////////////////////////////////////////////////////////////
  // Outputs
  /////////////////////////////////////////////////////////////////////////////

  assign   dcm_locked = dcm1_locked & dcm2_locked;
  assign   sys_clk = clk;
  assign   sys_clk_n = ~clk;
  assign   sys_clk90 = clk90;
  assign   sys_clk270 = ~clk90;
  assign   ddr_fb_clk90 = ddrclk90;
  assign   ddr_fb_clk270 = ~ddrclk90;

endmodule // clocks
