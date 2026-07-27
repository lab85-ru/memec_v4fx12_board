//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.3 $
// $Date: 2004/10/27 06:16:02 $
//
//////////////////////////////////////////////////////////////////////////////
// GMII_STIM - GMII Stimulus
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: gmii_stim.v
//
// Description:
//  Generates GMII traffic from files.  This module acts as a GMII Transmitter.
//  It was designed to be attached to a GMII Receive Interface.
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
`timescale 1 ns / 1 ps

module GMII_STIM #(
  parameter STIMFILE = "./stim/gmii_stimfile_list"
)

(
  output reg  [7:0]   GMII_RXD,       // receive data
  output reg          GMII_RX_DV,     // reveice data valid
  output reg          GMII_RX_ER,     // unused
  output reg          GMII_RX_CLK,    // receive clock
  output reg          TESTS_COMPLETE, // indicates tests completed
  input  wire         START_TESTS,    // indicates tests should start
  input  wire         RESET           // reset
);

parameter C_EOF   = 32'hFFFF_FFFF;
parameter C_NULL  = 0;

integer file;
integer command_file;
integer c;
integer r;
integer i;

reg   [7:0]       gmii_rxd_stim     [0:(1024*16)];
reg   [8*1024:0]  line;

reg   [7:0]       gmii_rxd_stim_t;

initial GMII_RX_CLK = 0;
always #4 GMII_RX_CLK = ~GMII_RX_CLK;

initial
begin
  GMII_RXD    <= 8'h00;
  GMII_RX_DV  <= 1'b0;
  GMII_RX_ER  <= 1'b0;
  TESTS_COMPLETE <= 1'b0;

  i = 0;

  @(posedge GMII_RX_CLK);
  @(posedge GMII_RX_CLK);
  @(posedge GMII_RX_CLK);
  while (RESET) @(posedge GMII_RX_CLK);

  while (~START_TESTS) @(posedge GMII_RX_CLK);

  @(posedge GMII_RX_CLK);

  command_file = $fopen(STIMFILE, "r");
  if (command_file == C_NULL)
    $finish;

  c = $fgetc(command_file);
  while (c != C_EOF)
  begin
    /* Check the first character for comment or empty line */
    if (c == "/" || c == "\n")
    begin
      r = $fgets(line, command_file);
    end

    else
    begin
      // Push char back to the file then read line
      r = $ungetc(c, command_file);
      r = $fscanf(command_file,"%s\n", line);
      GET_STIM(line);
      TX_FRAME;
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
      @(posedge GMII_RX_CLK);
    end
    c = $fgetc(command_file);
  end

  @(posedge GMII_RX_CLK);
  @(posedge GMII_RX_CLK);
  @(posedge GMII_RX_CLK);

  TESTS_COMPLETE <= 1'b1;

end

task TX_FRAME;
  integer x;
begin
  @(posedge GMII_RX_CLK);
  for (x=0; x<i ; x=x+1)
  begin
    @(posedge GMII_RX_CLK);
    GMII_RXD    <= gmii_rxd_stim[x];
    GMII_RX_DV  <= 1'b1;
  end
  @(posedge GMII_RX_CLK);
  GMII_RX_DV <= 1'b0;
end
endtask

task GET_STIM;
  input [8*255:0] stim_file;
begin
  file = $fopen(stim_file, "r");
  if (file == C_NULL)
    $finish;

  c = $fgetc(file);
  i = 0;
  while (c != C_EOF)
  begin
    // Check first character for comment or empty line
    if (c == "/" || c == "\n")
    begin
      r = $fgets(line, file);
    end

    else
    begin
      // Push char back to the file then read line
      r = $ungetc(c, file);
      r = $fscanf(file,"%h\n", gmii_rxd_stim_t);
      gmii_rxd_stim[i] = gmii_rxd_stim_t;
      i = i + 1;
    end
    c = $fgetc(file);
  end
end
endtask

endmodule
