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
module top(OPBClk, OPB_DBus, OPB_ABus, OPB_select, OPB_RNW, Sln_DBus, Sln_xferAck);
    input OPBClk;
    input [7:0] OPB_DBus;
    input [3:0] OPB_ABus;
    input OPB_select;
    input OPB_RNW;
    output [7:0] Sln_DBus;
    output Sln_xferAck;

    parameter MY_ADDR = 4'h1; // Bus address of example register

    wire xfer_read;
    wire xfer_write;
    wire [7:0] my_register;

    assign Sln_xferAck = !(xfer_read | xfer_write);

    bus_read #(MY_ADDR) read_blk (.clk(OPBClk), .abus(OPB_ABus), .select(!OPB_select), .rnw(OPB_RNW), .sl_bus(Sln_DBus), .xferack(xfer_read), .my_register(my_register));

    bus_write #(MY_ADDR) write_blk (.clk(OPBClk), .dbus(OPB_DBus), .abus(OPB_ABus), .select(!OPB_select), .rnw(OPB_RNW), .xferack(xfer_write), .my_register(my_register));


endmodule
