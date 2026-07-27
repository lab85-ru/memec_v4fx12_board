//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.2 $
// $Date: 2004/04/20 02:19:19 $
//
//////////////////////////////////////////////////////////////////////////////
// GMII_RECORD - GMII Recorder
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: gmii_record.v
//
// Description:
//  Records GMII traffic into a file.  This module acts as a GMII Receiver.
//  It was designed to be attached to a GMII Transmit Interface.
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

module GMII_RECORD #(
  parameter LOGFILE = "./gmii_log"
)

(
  output wire         GMII_COL,     // unused
  output wire         GMII_CRS,     // unused
  input  wire [7:0]   GMII_TXD,     // transmit data
  input  wire         GMII_TX_EN,   // transmit enable
  input  wire         GMII_TX_ER,   // transmit error
  input  wire         GMII_TX_CLK,  // transmit clock
  input  wire         RESET         // sync reset
);

integer file;

reg  tx_en_reg;
wire eof;

initial
begin
  @(posedge GMII_TX_CLK);
  while (RESET) @(posedge GMII_TX_CLK);
  file = $fopen(LOGFILE);
end

//////////////////////////////////////////////////////////////////////////////
// GENERATE EOF PULSE - used to write a blank line between frames
//////////////////////////////////////////////////////////////////////////////
always @(posedge GMII_TX_CLK)
begin
  if (RESET)
    tx_en_reg <= 1'b0;
  else
    tx_en_reg <= GMII_TX_EN;
end
assign eof = tx_en_reg & ~GMII_TX_EN;

//////////////////////////////////////////////////////////////////////////////
// WRITE TO FILE WHEN GMII_TX_EN IS ASSERTED
//////////////////////////////////////////////////////////////////////////////
always @(posedge GMII_TX_CLK)
begin
  if (!RESET)
  begin
    if (GMII_TX_EN)
      $fwrite(file, "%2x\n", GMII_TXD);
    else if (eof)
    begin
      $fwrite(file, "\n");
      $fflush;
    end
  end
end

endmodule
