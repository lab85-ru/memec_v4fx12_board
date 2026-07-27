// UltraController Interface Module
module freq_if(clk_100MHz, sig_in, freq_data, ppc_ctl);
	input	clk_100MHz;
	input	sig_in;
	input 	[0:31] ppc_ctl;
	output	[0:31] freq_data;

	wire [0:31] event_ctr;
	wire [0:31] period_ctr;

	// instantiate the frequency counter module
	freq_ctr uc_ctr(ppc_ctl[0],ctr_done,clk_100MHz,sig_in,event_ctr,period_ctr);

	// return the event counter if the selector bit (ppc_ctl[1]) is one
	// else return the period counter
	// force the counter done into the high order bit of the period counter
	assign freq_data = (ppc_ctl[1]) ?  (event_ctr) : ((ctr_done << 31) | period_ctr);
	endmodule // module

// Frequency Counter Module
	// counter start is the high order bit of the interface
module freq_ctr(ctr_start,ctr_done,clk_100MHz,sig_in,event_ctr,period_ctr);

// How many 100MHz periods to be counted for
// default is 100,000,000 100MHz pulses or 1 seconds
parameter PER_CNT = 100000000;	

	 input ctr_start;
    output ctr_done;
    input clk_100MHz;
    input sig_in;
    output [0:31] event_ctr;
    output [0:31] period_ctr;
	
	reg [0:31] event_ctr;
	reg [0:31] period_ctr;
	reg ctr_done;

	// variables
	reg event_run, per_done;

	// period counter
	always @ (posedge clk_100MHz)
	begin
		if (~ctr_start)						// if not counter start from PPC clear flags
		begin
			period_ctr <= 0;
			per_done <= 0;
			ctr_done <= 0;
			end
		else
			if (period_ctr == (PER_CNT-1))	// count 100MHz pulses
				per_done <= 1;					// if done then set done flag
			if (event_run)			// start counting after first event has transitioned
				period_ctr <= period_ctr + 1; 	// increment period counter
		if (per_done && ~event_run)			// if counting and event counter has finished then set flag
			ctr_done <=1;
		end

	// event counter
	always @ (posedge sig_in or negedge ctr_start)
	begin
		if (ctr_start && per_done)		// if period timer complete and event counter has transitioned, clear run flag
			event_run <=0;
		if (ctr_start && ~per_done)		// only count event when enabled by PPC and not done
		begin
			event_ctr <= event_ctr + 1;
			event_run <= 1;
			end
 	   if (~ctr_start)					// if no counter start then reset event counter
		begin
			event_ctr <= 0;
			event_run <=0;
			end
		end
	endmodule
