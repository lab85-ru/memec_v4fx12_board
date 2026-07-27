`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:    15:25:47 03/30/05
// Design Name:    
// Module Name:    top
// Project Name:   
// Target Device:  
// Tool versions:  
// Description:
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////
module top(OPBClk_p, OPB_DBus, OPB_ABus, OPB_select, /* OPB_RNW,*/ Sln_DBus, Sln_xferAck,
		 reset_n, locked_n);
    input OPBClk_p;
    input [7:0] OPB_DBus;
    input [3:0] OPB_ABus;
    input OPB_select;
//    input OPB_RNW;
    output [7:0] Sln_DBus;
    output Sln_xferAck;
    input reset_n;
    output locked_n;

    parameter MY_ADDR = 4'h1; // Bus address of example register

    wire xfer_read;
    wire xfer_write;
    wire [7:0] my_register;

    wire OPBClk;
    wire locked;

    assign locked_n = !locked;

    assign Sln_xferAck = !(xfer_read | xfer_write);

    // Instantiate the module
    clock_module test (
    .CLKIN_IN(OPBClk_p), 
    .RST_IN(!reset_n), 
    .CLKIN_IBUFG_OUT(), 
    .CLK0_OUT(OPBClk), 
    .LOCKED_OUT(locked)
    );

    bus_read #(MY_ADDR) read_blk (.clk(OPBClk), .abus(OPB_ABus), .select(!OPB_select), .rnw(1'b1), .sl_bus(Sln_DBus), .xferack(xfer_read), .my_register(my_register));

    bus_write #(MY_ADDR) write_blk (.clk(OPBClk), .dbus(OPB_DBus), .abus(OPB_ABus), .select(!OPB_select), .rnw(1'b0), .xferack(xfer_write), .my_register(my_register));


endmodule
