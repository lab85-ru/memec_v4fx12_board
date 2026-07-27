//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:33 $
//
//////////////////////////////////////////////////////////////////////////////
// PERIPH_DCR_IF - Peripheral DCR Interface
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: periph_dcr_if.v
//
// Description:
//  C_DCR_BASE_ADDR + 0 : XGP_CONTROL
//  C_DCR_BASE_ADDR + 1 : XGP_STATUS
//  C_DCR_BASE_ADDR + 2 : XGP_RX_TRUNCATED_CNT
//  C_DCR_BASE_ADDR + 3 : unused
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

///////////////////////////////////////////////////////////////////////////////
// Module Declaration
///////////////////////////////////////////////////////////////////////////////
`timescale 1 ns/1 ps

module PERIPH_DCR_IF #(
  parameter C_DCR_BASE_ADDR = 10'b00_0000_0000
)

(
  // DCR Interface
  input                 DCR_READ,                 // I
  input                 DCR_WRITE,                // I
  output  reg           DCR_ACK,                  // O
  output        [0:31]  DCR_RD_DBUS,              // O [0:31]
  input         [0:31]  DCR_WR_DBUS,              // I [0:31]
  input         [0:9]   DCR_ABUS,                 // I [0:9]

  // Peripheral Register Interface
  output  reg   [0:31]  XGP_CONTROL,              // O [0:31]
  input         [0:31]  XGP_STATUS,               // I [0:31]
  output  reg           XGP_STATUS_WE,            // O
  input         [0:31]  XGP_RX_TRUNCATED_CNT,     // I [0:31]
  output  reg           XGP_RX_TRUNCATED_CNT_WE,  // O
  output        [0:31]  DCR_WR_DATA,              // O [0:31]

  input                 CLK,                      // I
  input                 RESET                     // I
);

///////////////////////////////////////////////////////////////////////////////
// Signal Declaration
///////////////////////////////////////////////////////////////////////////////
wire        base_hit;
wire [0:9]  dcr_base_addr;
wire [9:0]  dcr_base_addr_xst_bug;

reg         dcr_read_q;
reg         dcr_read_qq;
reg         dcr_write_q;
reg         dcr_write_qq;
reg         read_data_sel;
reg         rd_strobe;
reg         wr_strobe;

reg  [0:9]  dcr_abus_q;
reg  [0:31] read_data_q;
reg  [0:31] dcr_wr_dbus_q;

///////////////////////////////////////////////////////////////////////////////
// DCR Register Interface
///////////////////////////////////////////////////////////////////////////////

assign dcr_base_addr_xst_bug = C_DCR_BASE_ADDR;

assign dcr_base_addr = {
  dcr_base_addr_xst_bug[9], dcr_base_addr_xst_bug[8],
  dcr_base_addr_xst_bug[7], dcr_base_addr_xst_bug[6],
  dcr_base_addr_xst_bug[5], dcr_base_addr_xst_bug[4],
  dcr_base_addr_xst_bug[3], dcr_base_addr_xst_bug[2],
  dcr_base_addr_xst_bug[1], dcr_base_addr_xst_bug[0]
};

assign base_hit  = ( dcr_abus_q[0:7] == dcr_base_addr[0:7] );

// Register All Inputs from CPU
always @(posedge CLK)
begin
  dcr_read_q    <= DCR_READ;
  dcr_read_qq   <= dcr_read_q;
  dcr_write_q   <= DCR_WRITE;
  dcr_write_qq  <= dcr_write_q;
  dcr_abus_q    <= DCR_ABUS;
end

// Capture DCR_RD_DBUS on rising edge of dcr_read_q
always @(posedge CLK)
  if ( ~dcr_write_qq & dcr_write_q )  dcr_wr_dbus_q <= DCR_WR_DBUS;

// Read Strobe
always @*
  rd_strobe <= (~dcr_read_qq & dcr_read_q) & base_hit;

// Write Strobe
always @(posedge CLK)
  wr_strobe <= (~dcr_write_qq & dcr_write_q) & base_hit;

// Generate DCR_ACK
always @(posedge CLK)
  DCR_ACK  <= ((~dcr_read_qq & dcr_read_q) | (~dcr_write_qq & dcr_write_q))
              & base_hit;

// Write Data Path Logic
always @(posedge CLK)
begin
  if (RESET) begin
    XGP_CONTROL <= 31'h0;
    XGP_STATUS_WE <= 1'b0;
    XGP_RX_TRUNCATED_CNT_WE <= 1'b0;
  end
  else if (wr_strobe) begin
    case (dcr_abus_q[8:9])
      2'b00: begin
        XGP_CONTROL <= dcr_wr_dbus_q;
        XGP_STATUS_WE <= 1'b0;
        XGP_RX_TRUNCATED_CNT_WE <= 1'b0;
      end
      2'b01: begin
        XGP_STATUS_WE <= 1'b1;
        XGP_RX_TRUNCATED_CNT_WE <= 1'b0;
      end
      2'b10: begin
        XGP_STATUS_WE <= 1'b0;
        XGP_RX_TRUNCATED_CNT_WE <= 1'b1;
      end
      default: begin
        XGP_STATUS_WE <= 1'b0;
        XGP_RX_TRUNCATED_CNT_WE <= 1'b0;
      end
    endcase
  end
  else begin
    XGP_STATUS_WE <= 1'b0;
    XGP_RX_TRUNCATED_CNT_WE <= 1'b0;
  end
end

// Read Data Path Logic
always @(posedge CLK)
begin
  if (rd_strobe)
  begin
    case (dcr_abus_q[8:9])
      2'b00:    read_data_q <= XGP_CONTROL;
      2'b01:    read_data_q <= XGP_STATUS;
      2'b10:    read_data_q <= XGP_RX_TRUNCATED_CNT;
      default:  read_data_q <= 32'h0;
    endcase
  end
end

// Generate Read Data Select (select read_data_q when 1)
always @(posedge CLK)
  read_data_sel <= dcr_read_q & base_hit;

assign DCR_WR_DATA = dcr_wr_dbus_q;
assign DCR_RD_DBUS = (read_data_sel) ? read_data_q : DCR_WR_DBUS;

endmodule
