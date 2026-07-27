//-- Title      : Clock generator 
//-- Project    : 
//-------------------------------------------------------------------------------
//-- File       : Johnson_cntr.v
//-- Author     : Xilinx
//-------------------------------------------------------------------------------
//-- Description:
//-- If trimode, input GTX_CLK is always 125MHz.
//-- The clocks for running the core and GMII/MII interface are generated
//-- from the 125Mhz and selected by register bits.
//-- Johnson coutner generates CLK/5 and CLK/10 from CLK and are used
//-- when the EMAC core is running at either 10Mbps or 100Mbps.
//-- CLK/5 is used by GMII/MII interface
//-- CLK/10 is used by EMAC core. 
//-- 

module johnson_cntr
  ( reset,
    clk,
    clk_div10,
    clk_div5
    );

  input  reset;
  input  clk;
  output clk_div10;
  output clk_div5;

  reg  reg1_out;
  reg  reg2_out;
  reg  reg3_out;
  reg  reg3_falling_out;
  reg  reg4_out;
  reg  reg5_out;
  wire reg5_out_inv;
  
  always @(posedge clk or posedge reset)
  begin
    if (reset == 1'b1)
      reg1_out    <= 1'b0;
    else
      reg1_out    <= reg5_out_inv;
  end

  always @(posedge clk or posedge reset)
  begin
    if (reset == 1'b1)
      reg2_out    <= 1'b0;
    else
      reg2_out    <= reg1_out;
  end

  always @(posedge clk or posedge reset)
  begin
    if (reset == 1'b1)
      reg3_out    <= 1'b0;
    else
      reg3_out    <= reg2_out;
  end

  always @(negedge clk or posedge reset)
  begin
    if (reset == 1'b1)
      reg3_falling_out    <= 1'b0;
    else
      reg3_falling_out    <= reg3_out;
  end

  always @(posedge clk or posedge reset)
  begin
    if (reset == 1'b1)
      reg4_out    <= 1'b0;
    else
      reg4_out    <= reg3_out;
  end

  always @(posedge clk or posedge reset)
  begin
    if (reset == 1'b1)
      reg5_out    <= 1'b0;
    else
      reg5_out    <= reg4_out;
  end

  assign reg5_out_inv = ~(reg5_out);

  assign clk_div5     = reg1_out ^ reg3_falling_out;        
  assign clk_div10    = reg3_out;

endmodule




