//////////////////////////////////////////////////////////////////////////////
//
// $Revision$
// $Date$
//
//////////////////////////////////////////////////////////////////////////////
// LL_STIM - LocalLink Stimulus
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: ll_stim.v
//
// Description:
//  Generates LocalLink Traffic from files.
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

module LL_STIM #(
  parameter C_STIMFILE = "./stim/ll_stimfile_list"
)

(
  output reg  [31:0]  DATA,
  output reg  [3:0]   REM,
  output reg          SOF_N,
  output reg          SOP_N,
  output reg          EOP_N,
  output reg          EOF_N,
  output reg          SRC_RDY_N,
  input  wire         DST_RDY_N,
  output reg          TESTS_COMPLETE,
  input  wire         START_TESTS,
  input  wire         CLK,
  input  wire         RESET
);

parameter C_EOF   = 32'hFFFF_FFFF;
parameter C_NULL  = 0;

integer file;
integer command_file;
integer c;
integer r;
integer i;

reg   [3:0]   rem     [0:(1024*16)];
reg   [31:0]  data    [0:(1024*16)];
reg           sof     [0:(1024*16)];
reg           eof     [0:(1024*16)];
reg           sop     [0:(1024*16)];
reg           eop     [0:(1024*16)];
reg           src_rdy [0:(1024*16)];

reg   [3:0]   rem_t;
reg   [31:0]  data_t;
reg           sof_t;
reg           eof_t;
reg           sop_t;
reg           eop_t;
reg           src_rdy_t;

reg [8*1024:0] line;

initial
begin
  DATA      <= 'b0;
  SOF_N     <= 'b1;
  EOF_N     <= 'b1;
  SOP_N     <= 'b1;
  EOP_N     <= 'b1;
  SRC_RDY_N <= 'b1;
  REM       <= 'b0;
  i = 0;
  TESTS_COMPLETE <= 1'b0;

  @(posedge CLK);
  @(posedge CLK);
  @(posedge CLK);
  while (RESET) @(posedge CLK);

  while (~START_TESTS) @(posedge CLK);

  @(posedge CLK);

  command_file = $fopen(C_STIMFILE, "r");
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
      r = $fscanf(command_file," %s\n", line);
      GET_STIM(line);
      TX_FRAME;
    end
    c = $fgetc(command_file);
  end

  @(posedge CLK);
  @(posedge CLK);
  @(posedge CLK);

  TESTS_COMPLETE <= 1'b1;

end

task TX_FRAME;
  integer x;
begin
  @(posedge CLK);
  for (x=0; x<i ; x=x+1)
  begin
    DATA      <= data[x];
    SOF_N     <= sof[x];
    EOF_N     <= eof[x];
    SOP_N     <= sop[x];
    EOP_N     <= eop[x];
    SRC_RDY_N <= src_rdy[x];
    REM       <= rem[x];
    @(posedge CLK);
    while (DST_RDY_N) @(posedge CLK);
  end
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
    /* Check the first character for comment or empty line */
    if (c == "/" || c == "\n")
    begin
      r = $fgets(line, file);
      //$display("%s", line);
    end

    else
    begin
      // Push char back to the file then read line
      r = $ungetc(c, file);
      r = $fscanf(file," %h %b %b %b %b %b %b\n",
                  data_t,
                  sof_t,
                  eof_t,
                  sop_t,
                  eop_t,
                  src_rdy_t,
                  rem_t
                 );
      // Now assign input data to array
      data[i]     = data_t;
      sof[i]      = sof_t;
      eof[i]      = eof_t;
      sop[i]      = sop_t;
      eop[i]      = eop_t;
      src_rdy[i]  = src_rdy_t;
      rem[i]      = rem_t;
      i = i + 1;
    end
    c = $fgetc(file);
  end
end
endtask

endmodule
