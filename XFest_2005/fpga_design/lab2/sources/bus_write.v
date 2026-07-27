`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:    15:47:24 03/30/05
// Design Name:    
// Module Name:    bus_write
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
module bus_write(clk, dbus, abus, select, rnw, xferack, my_register);
    input clk;
    input [7:0] dbus;
    input [3:0] abus;
    input select;
    input rnw;
    output xferack;
    output [7:0] my_register;

    parameter MY_ADDR = 4'h8;  // Bus address of example register

    reg [7:0] my_register;
    reg xferack;

always@(posedge clk)
begin
if (select)
		begin
		if (!rnw)
			begin

			case	(abus)

				MY_ADDR	:	begin
							if (!xferack)

								begin
								my_register <= dbus;
								xferack <= 1'b1;
								end

								else	xferack <= 1'b0;
							end	
					
				default	:	xferack <= 1'b0;

			endcase

			end

		else	xferack <= 1'b0;

		end
	else	xferack <= 1'b0;

end
endmodule

