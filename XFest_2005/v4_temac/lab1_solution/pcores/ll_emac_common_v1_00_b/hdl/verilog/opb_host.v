///////////////////////////////////////////////////////////////////////////////
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:33 $
// Title      : OPB -> Host Bridge
// Project    : 1 Gigabit Ethernet MAC Hardware Verification
///////////////////////////////////////////////////////////////////////////////
// File       : opb_host.vhd
// Author     : Gareth Edwards <gareth.edwards@xilinx.com>
// Company    : Xilinx Inc.
///////////////////////////////////////////////////////////////////////////////
// Description: This is a sliver of logic designed to sit between the generic
// host interface of the 1 Gigabit Ethernet MAC and FIFO combination and the
// OPB bus used by the PowerPC and Microblaze processors.
///////////////////////////////////////////////////////////////////////////////
// Usage:
//
//
///////////////////////////////////////////////////////////////////////////////
// Copyright (c) Xilinx Inc., 2002, 2003, 2004
///////////////////////////////////////////////////////////////////////////////
// Modified the code on 4/15/04 to include CAM access for the Address Filter
// block on the Whitney MAC.  This code is not complete yet.  In order to read
// from the CAM registers through the OPB, a write has to be issued to 0x38c
// EMAC config register with a READ mask, and then the data coming from the
// host interface has to be stored so that the next OPB reads can read the data.
// Two OPB reads are needed since the CAM read returns MSW and LSW.
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ns/1 ps
// synthesis translate_off
`uselib lib=unisims_ver lib=simprims_ver
// synthesis translate_on

module opb_host #(
  parameter                     C_OPB_AWIDTH = 32,
  parameter                     C_OPB_DWIDTH = 32,
  parameter [0:C_OPB_AWIDTH-1]  C_BASEADDR   = 32'h0000_0000,
  parameter [0:C_OPB_AWIDTH-1]  C_HIGHADDR   = 32'h0001_FFFF
)

(
  // OPB signals
  input   [0:C_OPB_AWIDTH-1]  OPB_ABus,
  input   [0:3]               OPB_BE,
  input                       OPB_Clk,
  input   [0:C_OPB_DWIDTH-1]  OPB_DBus,
  input                       OPB_RNW,
  input                       OPB_Rst,
  input                       OPB_select,
  input                       OPB_seqAddr,

  output  [0:C_OPB_DWIDTH-1]  Sl_DBus,
  output                      Sl_errAck,
  output                      Sl_retry,
  output                      Sl_toutSup,
  output                      Sl_xferAck,

  // Host Interface signals
  output                      HOST_CLK,
  output  [9:0]               HOST_ADDR,
  output  [1:0]               HOST_OPCODE,
  output  [31:0]              HOST_WR_DATA,
  input   [31:0]              HOST_RD_DATA,
  output                      HOST_MIIM_SEL,
  output                      HOST_REQ,
  input                       HOST_MIIM_RDY,
  output                      HOST_EMAC1_SEL,
  output                      PERIPH_RESET,
  output                      PHY_RESET
);

  parameter C_AB = (16);

  wire                          reset_peripheral;
  wire                          reset_phy;
  wire                          host_cs;      // Core select
  wire                          host_cs_1;    // delayed by 1 clock
  wire                          host_cs_2;    // delayed by 2 clocks
  wire  [0:C_OPB_AWIDTH - 1]    opb_ABus_reg;
  wire  [0:C_OPB_DWIDTH - 1]    opb_DBus_reg;
  wire                          opb_RNW_reg;
  wire                          xferAck;
  wire                          xferAck_int;
  wire  [0:C_OPB_DWIDTH - 1]    Sl_DBus_int;
  reg   [2:0]                   timer;
  wire                          config_read;
  wire                          config_write;
  wire                          stats_read_lsw;
  wire                          stats_read_msw;
  wire                          mdio_read;
  wire                          mdio_write;
  reg   [31:0]                  stats_msw_cache;
  reg                           cam_read;
  wire                          cam_read_lsw;
  wire                          cam_read_msw;
  reg   [31:0]                  cam_msw_cache;

  /////////////////////////////////////////////////////////////////////////////
  // Handling the OPB bus interface
  /////////////////////////////////////////////////////////////////////////////

  assign host_cs = (OPB_ABus[0:C_AB-1] == C_BASEADDR[0:C_AB-1]) & OPB_select;

  // Get simple assignments done first
  assign HOST_CLK   = OPB_Clk ;
  assign PERIPH_RESET = reset_peripheral;
  assign PHY_RESET = reset_phy;
  assign Sl_errAck  = 1'b0 ;
  assign Sl_retry   = 1'b0 ;
  assign Sl_toutSup = 1'b1 ;
  assign Sl_xferAck = xferAck ;

  FDR host_cs_1_dff (.Q(host_cs_1), .C(OPB_Clk), .D(host_cs), .R(xferAck));
  FDR host_cs_2_dff (.Q(host_cs_2), .C(OPB_Clk), .D(host_cs_1), .R(xferAck));

  genvar i;
  generate
    for (i = 0; i <= C_OPB_DWIDTH - 1; i = i + 1)
    begin : G_RDDBUS_FF
      // Register OPB outputs
      FDRE rddbus_ff (  .Q(Sl_DBus[i]), .C(OPB_Clk), .CE(xferAck_int),
                        .D(Sl_DBus_int[i]), .R(xferAck) );
    end
  endgenerate

  FDC xferAck_reg (.Q(xferAck), .C(OPB_Clk), .D(xferAck_int), .CLR(OPB_Rst));

  generate
    for (i = 0; i <= C_OPB_AWIDTH - 1; i = i + 1)
    begin : G_ABUS_REG
      // Register OPB input signals
      FDR abus_ff ( .Q(opb_ABus_reg[i]), .C(OPB_Clk),
                    .D(OPB_ABus[i]), .R(OPB_Rst) );
    end
  endgenerate

  generate
    for (i = 0; i <= C_OPB_DWIDTH - 1; i = i + 1)
    begin : G_WRDBUS_REG
      FDR wrdbus_ff ( .Q(opb_DBus_reg[i]), .C(OPB_Clk),
                      .D(OPB_DBus[i]), .R(OPB_Rst) );
    end
  endgenerate

  FDR rnw_ff (.Q(opb_RNW_reg), .C(OPB_Clk), .D(OPB_RNW), .R(OPB_Rst));

  /////////////////////////////////////////////////////////////////////////////
  // Decode the type of transaction
  /////////////////////////////////////////////////////////////////////////////

  /* not mdio, configuration space */
  assign config_read =
          ~opb_ABus_reg[17] &
          opb_ABus_reg[20] &
          opb_RNW_reg &
          host_cs_1;

  /* not mdio, configuration space */
  assign config_write =
          ~opb_ABus_reg[17] &
          opb_ABus_reg[20] &
          ~opb_RNW_reg &
          host_cs_1;

  /* not mdio, stats, lsw */
  assign stats_read_lsw =
          ~opb_ABus_reg[17] &
          ~opb_ABus_reg[20] &
          ~opb_ABus_reg[21] &
          opb_RNW_reg &
          host_cs_1;

  /* not mdio, stats, msw */
  assign stats_read_msw =
          ~opb_ABus_reg[17] &
          ~opb_ABus_reg[20] &
          opb_ABus_reg[21] &
          opb_RNW_reg &
          host_cs_1;

  assign mdio_read =
          opb_ABus_reg[17] &
          opb_RNW_reg &
          host_cs_1;

  assign mdio_write =
          opb_ABus_reg[17] &
          ~opb_RNW_reg &
          host_cs_1;

  /* any read or write to this address will reset the peripheral logic */
  assign reset_peripheral = opb_ABus_reg[16] & ~opb_ABus_reg[31] & host_cs_1;

  /* any read or write to this address will reset the PHY */
  assign reset_phy = opb_ABus_reg[16] &  opb_ABus_reg[31] & host_cs_1;

  // Recognize a CAM read access when the HOST_ADDR is 0x38c
  // and when the mask in the HOST_WR_DATA is 0x00800000
  // This might not be the best way to implement this signal,
  // but due to time constraint, we are only interested in
  // functionality
  assign cam_read_lsw =
          opb_ABus_reg[20] &
          opb_ABus_reg[21] &
          opb_ABus_reg[22] &
         ~opb_ABus_reg[23] &
         ~opb_ABus_reg[24] &
         ~opb_ABus_reg[25] &
          opb_ABus_reg[26] &
          opb_ABus_reg[27] &
         ~opb_ABus_reg[28] &
         ~opb_ABus_reg[29] &
          opb_DBus_reg[9]  &
          host_cs_1;

  assign cam_read_msw =
          opb_ABus_reg[20]  &
          opb_ABus_reg[21]  &
          opb_ABus_reg[22]  &
         ~opb_ABus_reg[23]  &
         ~opb_ABus_reg[24]  &
          opb_ABus_reg[25]  &
          opb_ABus_reg[26]  &
          opb_ABus_reg[27]  &
         ~opb_ABus_reg[28]  &
         ~opb_ABus_reg[29]  &
          opb_DBus_reg[9]   &
          host_cs_1;

  // Generate a delayed version of the config_write signal when a
  // CAM read is being done.  This is because there is the CAM LSW
  // and the CAM MSW read in two clock cycles.
  always @(posedge OPB_Clk)
  begin : P_CAM_READ
    if (OPB_Rst)
      cam_read <= 1'b0 ;
    else if (cam_read_lsw)
      cam_read <= config_write ;
  end

  // Store the CAM MSW for the next OPB read transaction
  always @(posedge OPB_Clk)
  begin : P_CACHE_CAM
    if (OPB_Rst == 1'b1) // synchronous reset (active high)
      cam_msw_cache <= {32{1'b0}} ;
    else if (cam_read_lsw & (timer == 3'b010) )
      cam_msw_cache <= HOST_RD_DATA ;
  end

  always @(posedge OPB_Clk)
  begin : P_TIMER
    if (OPB_Rst | ~host_cs_1)
      timer <= {3{1'b0}} ;
    else
     timer <= timer + 1 ;
  end

  always @(posedge OPB_Clk)
  begin : P_CACHE_STATS
    if (OPB_Rst)
      stats_msw_cache <= {32{1'b0}} ;
    else if (stats_read_lsw & (timer == 3'b111) )
      stats_msw_cache <= HOST_RD_DATA ;
  end

  /////////////////////////////////////////////////////////////////////////////
  // HOST-side connections
  /////////////////////////////////////////////////////////////////////////////
  assign HOST_ADDR = (host_cs_1) ? opb_ABus_reg[20:29] : {10{1'b0}} ;

  assign HOST_OPCODE[0] = (host_cs_1) ? opb_ABus_reg[19] : 1'b0 ;

  assign HOST_OPCODE[1] =
          (config_write) ? 1'b0 : (mdio_write) ? opb_ABus_reg[18] : 1'b1 ;

  assign HOST_WR_DATA = opb_DBus_reg ;

  assign HOST_MIIM_SEL = mdio_read | mdio_write ;

  assign HOST_REQ = (stats_read_lsw & ~host_cs_2) ? 1'b1 :
                      ((mdio_read | mdio_write) & ~host_cs_2) ? 1'b1 : 1'b0 ;

  // Add HOST_EMAC1_SEL for dual EMAC design by ML 04/03/2004
  assign HOST_EMAC1_SEL = (host_cs_1) ? opb_ABus_reg[16] : 1'b0 ;

  /////////////////////////////////////////////////////////////////////////////
  // Construct the OPB data bus outputs
  /////////////////////////////////////////////////////////////////////////////
  assign Sl_DBus_int =
    (config_read | mdio_read | stats_read_lsw) ? HOST_RD_DATA :
      (stats_read_msw) ? stats_msw_cache :
        (cam_read_lsw) ? HOST_RD_DATA :
          (cam_read_msw) ? cam_msw_cache : {C_OPB_DWIDTH{1'b0}} ;

  assign xferAck_int =
    ((reset_phy | reset_peripheral) & ~xferAck) |
    (config_read & (timer == 3'b001)) |
    (config_write & ~xferAck ) |
    (stats_read_lsw & (timer == 3'b110)) |
    (stats_read_msw & ~xferAck) |
    (cam_read_lsw & (timer == 3'b001)) |
    (cam_read_msw & ~xferAck) |
    ((mdio_read | mdio_write) & host_cs_2 & HOST_MIIM_RDY & ~xferAck);

endmodule
