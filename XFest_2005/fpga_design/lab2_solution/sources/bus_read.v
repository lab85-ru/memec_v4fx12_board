`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:    15:46:11 03/30/05
// Design Name:    
// Module Name:    bus_read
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
module bus_read(clk, abus, select, rnw, sl_bus, xferack, my_register);
    input clk;
    input [3:0] abus;
    input select;
    input rnw;
    output [7:0] sl_bus;
    output xferack;
    input [7:0] my_register;

    parameter MY_ADDR = 4'h1;	// Bus address of example register

    reg [7:0] sl_bus;
    reg xferack;

	always@(posedge clk)
	begin
		if (select)
			begin
			if (rnw)
				begin

				case (abus)

				MY_ADDR	:	begin
							if (!xferack)
								begin
								sl_bus <= my_register;
								xferack <= 1'b1;
								end
							else
								begin
								sl_bus <= 8'h00;
								xferack <= 1'b0;
								end
							end

				default	:	begin
							sl_bus <= 8'h00;
							xferack <= 1'b0;
							end

			endcase

			end
		else
			begin
			sl_bus <= 8'h00;
			xferack <= 1'b0;
			end
		end
	else
		begin
		sl_bus <= 8'h00;
		xferack <= 1'b0;
		end

end



endmodule
