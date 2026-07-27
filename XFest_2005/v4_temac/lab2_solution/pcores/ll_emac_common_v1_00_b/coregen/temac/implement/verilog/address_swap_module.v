//-----------------------------------------------------------------------
// $Revision: 1.2.2.1 $ $Date: 2004/08/02 13:07:47 $
// Title      : Address Swapping Module
// Project    : Tri-Mode Ethernet MAC
//----------------------------------------------------------------------
// File       : address_swap_module.v
// Author     : Xilinx
//----------------------------------------------------------------------
// Description: - Takes in frame from the client side Tri-Mode MAC reciever.
//              - Swaps the source address with destination address.
//              - Outputs the modified frame.
//              - rx_data_valid, rx_good_frame, rx_bad_frame are delayed
//                by an equal number of clock cycles as rx_data.
//              - The module consists of a six stage shift register and 
//                multiplexer to select data either from the shift 
//                register output or directly from the data input.  The 
//                destination address is loaded into the shift register 
//                and held whilst the source address is selected 
//                directly from the input.  Once the source address has 
//                been output, data is taken from the shift register.
//----------------------------------------------------------------------



//fsm type and signals
`define wait_sf    3'd0  // awaiting start of frame
`define bypass_sa1 3'd1  // bypassing first byte of source address
`define bypass_sa2 3'd2  // bypassing second byte of source address
`define bypass_sa3 3'd3  // bypassing third byte of source address
`define bypass_sa4 3'd4  // bypassing fourth byte of source address
`define bypass_sa5 3'd5  // bypassing fifth byte of source address
`define bypass_sa6 3'd6  // bypassing sixth byte of source address
`define pass_rof   3'd7  // transmitting remainder of data in frame


module address_swap_module (
  
      rx_clk,            // Input CLK from TRIMAC Reciever
      reset,             // Synchronous reset signal
      rx_data_in,        // Input data
      rx_data_valid_in,  // Input data valid signal
      rx_good_frame_in,  // Input good frame signal
      rx_bad_frame_in,   // Input bad frame signal
      rx_data_out,       // Modified output data
      rx_data_valid_out, // Output data valid signal
      rx_good_frame_out, // Output good frame signal
      rx_bad_frame_out   // Output bad frame signal
      );

//Port declarations
   input        rx_clk;
   input        reset;
   input [7:0]  rx_data_in;
   input        rx_data_valid_in;
   input        rx_good_frame_in;
   input        rx_bad_frame_in;
   output [7:0] rx_data_out;
   reg    [7:0] rx_data_out;
   output 	rx_data_valid_out;
  // reg 	  rx_data_valid_out;
   output 	rx_good_frame_out;
  // reg 	  rx_good_frame_out;
   output 	rx_bad_frame_out;
  // reg 	  rx_bad_frame_out;
   

   //Signal declarations
   reg sel_delay_path;   //controls mux in Process data_out_mux
   reg enable_data_sr;   // clock enable for data shift register
   wire valid_sr4;       // data_valid after 5 cycle delay
   wire [7:0] data_sr5;  // data after 6 cycle delay
   reg [7:0] mux_out;    // data to output register
   
   //state machine state variable
   reg [2:0]  control_fsm_state;  // holds state of control fsm
   
   //6 stage shift register type and signals
   reg [7:0]  data_sr_content[0:5];  // holds contents of data sr
  

   //7 stage shift register type and signals
   reg 	      good_sr_content[0:6];  // holds contents of good frame sr
   reg 	      bad_sr_content[0:6];   // holds contents of bad frame sr
   reg 	      valid_sr_content[0:6]; // holds contents of data valid sr
   
   integer    i;  // index for sr processes
   
   //--------------------------------------------------------------------------
   //Process data_sr_p
   //A six stage shift register to hold six bytes of incoming data.
   //Clock enable signal enable_data_sr allows destination address to be stored
   //in shift register when in bypass mode.
   //--------------------------------------------------------------------------
   always @(posedge rx_clk)
   begin
      if (enable_data_sr == 1'b1)
	 begin
	    for(i=5; i >0; i=i-1)
               data_sr_content[i] = data_sr_content [i-1];
	       data_sr_content[0] = rx_data_in;
	 end
   end   // data_sr_p
   assign data_sr5 = data_sr_content[5];
   

   //--------------------------------------------------------------------------
   //Process data_out_mux_p
   //Selects data_out from the data shift register or from data_in, allowing
   //destination address to be bypassed
   //--------------------------------------------------------------------------
   always @(rx_data_in, data_sr5, sel_delay_path)
   begin
      if (sel_delay_path == 1'b1)
         mux_out = rx_data_in;
      else
         mux_out = data_sr5;
    
   end  //  data_out_mux_p


   //--------------------------------------------------------------------------
   //Process data_out_reg_p
   //Registers data output from output mux
   //--------------------------------------------------------------------------
   always @(posedge rx_clk)
   begin
      rx_data_out = mux_out;
   end  // data_out_reg_p


   //------------------------------------------------------------------------
   //Process data_valid_sr_p
   //Delays data_valid signal by seven clock cycles.  Output from the fifth
   //register gives the control signal valid_sr4.
   //--------------------------------------------------------------------------
   always @(posedge rx_clk)
     begin
	for(i=6; i>0; i=i-1)
           valid_sr_content[i] = valid_sr_content[i-1];
	   valid_sr_content[0] = rx_data_valid_in;
   end  // data_valid_sr_p 
   assign valid_sr4 = valid_sr_content[4];
   assign rx_data_valid_out = valid_sr_content[6];


   //--------------------------------------------------------------------------
   //Process data_good_sr_p
   //Delays data_good_frame by 7 clock cycles
   //--------------------------------------------------------------------------
   always @(posedge rx_clk)
   begin
      for(i=6; i>0; i=i-1)
         good_sr_content[i] = good_sr_content[i-1];
         good_sr_content[0] = rx_good_frame_in;
   end   // data_good_sr_p
   assign rx_good_frame_out = good_sr_content[6];
   

   //--------------------------------------------------------------------------
   //Process data_bad_sr_p
   //Delays data_bad_frame by 7 clock cycles
   //--------------------------------------------------------------------------
   always @(posedge rx_clk)
     begin
	for(i=6; i>0; i=i-1)
           bad_sr_content[i] = bad_sr_content[i-1];
	   bad_sr_content[0] = rx_bad_frame_in;
   end // data_bad_sr_p
   assign rx_bad_frame_out = bad_sr_content[6];
   

   //--------------------------------------------------------------------------
   //Process control_fsm_sync_p
   //Synchronous update of next state of control_fsm
   //--------------------------------------------------------------------------
   always @(posedge rx_clk)
   begin
      if (reset == 1)
            control_fsm_state = `wait_sf;
      else
         case(control_fsm_state)
              `wait_sf :     if (valid_sr4 == 1'b1)
                             control_fsm_state = `bypass_sa1;  // Start of frame detected
                             else
                             control_fsm_state = `wait_sf;     // Continue to wait for sof
     
               `bypass_sa1 : if (valid_sr4 == 1'b1)
                             control_fsm_state = `bypass_sa2;  // Pass next byte of source address
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame
 
               `bypass_sa2 : if (valid_sr4 == 1'b1)
                             control_fsm_state = `bypass_sa3;  // Pass next byte of source address
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame
                  
               `bypass_sa3 : if (valid_sr4 == 1'b1)
                             control_fsm_state = `bypass_sa4;  // Pass next byte of source address
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame
                  
               `bypass_sa4 : if (valid_sr4 == 1'b1)
                             control_fsm_state = `bypass_sa5;  // Pass next byte of source address
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame
                  
               `bypass_sa5 : if (valid_sr4 == 1'b1)
                             control_fsm_state = `bypass_sa6;  // Pass next byte of source address
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame
                  
               `bypass_sa6 : if (valid_sr4 == 1'b1)
                             control_fsm_state = `pass_rof;    // Output remaining data in frame   
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame  
                  
               `pass_rof :   if (valid_sr4 == 1'b1)
                             control_fsm_state = `pass_rof;    // Output remaining data in frame   
                             else
                             control_fsm_state = `wait_sf;     // Frame ended, wait for next frame   
           default :         control_fsm_state = `wait_sf;   
	   
           endcase
   end // control_fsm_sync_p


   //--------------------------------------------------------------------------
   //Process control_fsm_comb_p
   //Determines control signals from control_fsm state
   //--------------------------------------------------------------------------
   always @(control_fsm_state)
   begin
   case (control_fsm_state)
         `wait_sf    : begin
                       sel_delay_path = 1'b0;  // output data from data shift register
                       enable_data_sr = 1'b1;  // enable data to be loaded into shift register
	               end
         `bypass_sa1 : begin
                       sel_delay_path = 1'b1;  // output data directly from input
                       enable_data_sr = 1'b0;  // hold current data in shift register
	               end
         `bypass_sa2 : begin
                       sel_delay_path = 1'b1;  // output data directly from input
                       enable_data_sr = 1'b0;  // hold current data in shift register
	               end
         `bypass_sa3 : begin
                       sel_delay_path = 1'b1;  // output data directly from input
                       enable_data_sr = 1'b0;  // hold current data in shift register
	               end
         `bypass_sa4 : begin
                       sel_delay_path = 1'b1;  // output data directly from input
                       enable_data_sr = 1'b0;  // hold current data in shift register
	               end
         `bypass_sa5 : begin
                       sel_delay_path = 1'b1;  // output data directly from input
                       enable_data_sr = 1'b0;  // hold current data in shift register
	               end
         `bypass_sa6 : begin 
                       sel_delay_path = 1'b1;  // output data directly from input
                       enable_data_sr = 1'b0;  // hold current data in shift register
	               end
         `pass_rof   : begin
                       sel_delay_path = 1'b0;  // output data from data shift register
                       enable_data_sr = 1'b1;  // enable data to be loaded into shift register
	               end
          default    : begin
                       sel_delay_path = 1'b0;
                       enable_data_sr = 1'b1;
	               end
      endcase
   end   // control_fsm_comb_p

   
endmodule






