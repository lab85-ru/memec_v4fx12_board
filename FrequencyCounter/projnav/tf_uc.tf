`timescale 1 ns / 1 ps
 
module testbench();

// DATE:     Fri Jul 11 20:32:12 2003 
// TITLE:    
// MODULE:   UltraController
// DESIGN:   UltraController
// FILENAME: UC_4i_4d
// PROJECT:  ppc_lite
// VERSION:  Version


// Inputs
    reg sys_clk;
    reg nsys_rst;
    reg [0:31] gpio_in;


// Outputs
    wire [0:31] gpio_out;


// Bidirs


// Instantiate the UUT
    UltraController_Demo uut (
        .sys_clk(sys_clk), 
        .nsys_rst(nsys_rst), 
        .gpio_in(gpio_in), 
        .gpio_out(gpio_out)
        );


// Initialize Inputs

     reg GSR; 
     assign glbl.GSR = GSR; 
     reg GTS; 
     assign glbl.GTS = GTS;        

	   initial

		begin 
           GSR = 1; GTS = 1; 
           #100 GSR = 0; GTS = 0; 
        end 

        initial 
		  begin
            sys_clk = 0;
            nsys_rst = 0;
            gpio_in = 0;
				#205 nsys_rst = 1;
  
				//#100000 $stop;
				end
	
	always
		#2.857 sys_clk <= ~sys_clk;
		//#3.6 sys_clk <= ~sys_clk;


endmodule

