//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.2 $
// $Date: 2004/04/20 02:19:21 $
//
//////////////////////////////////////////////////////////////////////////////
// LL_RECORD - LocalLink Recorder
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: ll_record.v
//
// Description:
//  Records LocalLink Interface to a file.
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

module LL_RECORD # (
  parameter C_DWIDTH    = 32,
  parameter C_REMWIDTH  = 2,
  parameter C_LOGFILE   = "./ll_log"
  )
  (
  input  wire [C_DWIDTH-1:0]    DATA,
  input  wire [C_REMWIDTH-1:0]  REM_N,
  input  wire                   SOF_N,
  input  wire                   SOP_N,
  input  wire                   EOP_N,
  input  wire                   EOF_N,
  input  wire                   SRC_RDY_N,
  input  wire                   DST_RDY_N,
  input  wire                   CLK,
  input  wire                   RESET
 );


integer file;

reg  wr_en_reg;
wire enable_blank;

initial
begin
  @(posedge CLK);
  while (RESET) @(posedge CLK);
  file = $fopen(C_LOGFILE);
end

//////////////////////////////////////////////////////////////////////////////
// GENERATE EOF PULSE - to start and end writing into the file
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (RESET)
    wr_en_reg <= 1'b0;
  else if (!SOF_N && !SRC_RDY_N && !DST_RDY_N)
    wr_en_reg <= 1'b1;
  else if (!EOF_N && !SRC_RDY_N && !DST_RDY_N)
    wr_en_reg <= 1'b0;
end
//////////////////////////////////////////////////////////////////////////////
// GENERATE EOF PULSE - to write a blank line between frames
//////////////////////////////////////////////////////////////////////////////
assign  enable_blank = !EOF_N && !SRC_RDY_N && !DST_RDY_N;
//////////////////////////////////////////////////////////////////////////////
// WRITE TO FILE WHEN wr_en_reg IS ASSERTED
//////////////////////////////////////////////////////////////////////////////
always @(posedge CLK)
begin
  if (!RESET)
  begin
    if ((!SOF_N && !SRC_RDY_N && !DST_RDY_N) || (wr_en_reg && !SRC_RDY_N && !DST_RDY_N))
      $fwrite(file, "%8h %b %b %b %b %b %4b\n", DATA,
                                                 SOF_N,
                                                 EOF_N,
                                                 SOP_N,
                                                 EOP_N,
                                                 SRC_RDY_N,
                                                 REM_N);
    if (enable_blank)
      begin
        $fwrite(file, "\n");
        $fflush;
      end
  end
end

endmodule
