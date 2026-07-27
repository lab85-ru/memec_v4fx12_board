//----------------------------------------------------------------------
// $Revision: 1.2.2.10 $
//----------------------------------------------------------------------
// Title      : FIFO for client side loopback design example
// Project    : Tri-Mode Ethernet MAC
//----------------------------------------------------------------------
// File       : fifo.v
// Author     : Xilinx Inc.
//----------------------------------------------------------------------
// Description: This is the fifo for the client loopback design example
//              of the tri-mode Ethernet MAC core
//
//              The FIFO is created from Block RAM and is of size 2048
//              words of 9-bits per word.
//
//              Frame data received from the Address Swapping Module is
//              written into the FIFO on the rx_clk; both registered
//              versions of rx_data[7:0] and rx_data_valid are stored.
//              
//              The rx_good_frame and rx_bad_frame signals are used to          
//              qualify the frame.  A frame for which rx_bad_frame was 
//              asserted will cause the FIFO write address pointer to be
//              reset to the base address of that frame.  In this way 
//              the bad frame will be overwritten with the next received
//              frame and is therefore dropped from the FIFO.
//
//              When there is at least one complete frame in the FIFO,
//              the MAC transmitter client interface will be driven to 
//              request frame transmission by placing the first byte of
//              the frame onto tx_data[7:0] and by asserting 
//              tx_data_valid.  The MAC will later respond by asserting 
//              tx_ack.  At this point the remaining frame data is read 
//              out of the FIFO in a continuous burst. Data is read out
//              of the FIFO on the tx_clk.   



module fifo
  (
    reset,
    tx_reset,
    rx_reset,
    tx_data,
    tx_data_valid,
    tx_underrun,
    tx_ack,
    tx_clk,
    rx_data,
    rx_data_valid,
    rx_good_frame,
    rx_bad_frame,
    rx_clk,
    overflow,
    tx_collision,
    tx_retransmit
);

  input        reset;
  input        tx_reset;
  input        rx_reset;
  output [7:0] tx_data;
  output       tx_data_valid;
  output       tx_underrun;
  input        tx_ack;
  input        tx_clk;
  input  [7:0] rx_data;
  input        rx_data_valid;
  input        rx_good_frame;
  input        rx_bad_frame;
  input        rx_clk;
  output       overflow;
  input        tx_collision;
  input        tx_retransmit;

  reg [7:0]   rx_data_reg;
  reg         rx_data_valid_reg;
  reg         rx_good_frame_reg;
  reg         rx_bad_frame_reg;
  reg         rx_data_valid_reg_reg;
  wire        rx_addr_enable;

  wire [10:0] rx_addr;
  wire [10:0] tx_addr;
  reg  [10:0] start_addr;
  reg  [10:0] rx_addr_int;
  reg  [10:0] tx_addr_int;
  reg  [10:0] tx_addr_gray;
  reg  [10:0] rx_tx_addr_gray;
  reg  [10:0] rx_tx_addr_bin;
  reg  [10:0] tx_addr_reg;
  reg  [10:0] rx_addr_reg;

  reg  [7:0]  tx_data_pipe [0:1];
  reg         tx_data_valid_pipe [0:1];
  reg         tx_addr_enable_reg;
  wire        tx_addr_enable;
  reg         queue;
  reg         frame_in_progress;
  
  wire        frame_in_fifo;
  reg         frame_in_fifo_held;
  reg         frame_received_toggle;
  reg         frame_transmitted;
  reg   [2:0] tx_frame_received_toggle;
  reg         tx_frame_received;
  reg   [7:0] frame_count;

  reg  overflow_int;
  reg  overflow_int_held;
  wire full_pulse;
  reg  full_reg;

  reg  [10:0] tx_start_addr;
  wire not_frame_in_progress;
  reg  col_no_retransmit;
  reg  [10:0] rx_start_addr;
  reg  [10:0] rx_start_addr_gray;
  reg  [10:0] rx_start_addr_bin;
  reg  tx_retransmit_reg;
  reg  tx_retransmit_reg_reg;
  reg  tx_collision_reg;
  reg  [10:0] rx_start_addr_bin_reg;
  reg  [10:0] tx_start_addr_reg;
  reg  same_cycle;
  reg  ret_queue;
  reg  ret_queue_reg;
  wire queue_for_retransmit;


  wire [0:0]  rx_dv_dv;
  wire [0:0]  tx_dv_dv;
  wire        rx_mem_enable;
  wire        tx_mem_enable;
  wire [7:0]  tx_data_int;

  // ASYNC_REG attributes added to simulate actual behaviour under
  // asynchronous operating conditions.
  // synthesis attribute ASYNC_REG of rx_tx_addr_gray is "TRUE";
  // synthesis attribute ASYNC_REG of tx_frame_received_toggle is "TRUE";

  //----------------------------------------------------------------------
  //-- The write enable for the memory is asserted when the data_valid_reg 
  //-- or data_valid_reg_reg are high. This will enable the data to be 
  //-- stored along with 1 extra 'empty' byte to 
  //-- delineate between the frames.
  //----------------------------------------------------------------------
  assign rx_mem_enable = rx_data_valid_reg | rx_data_valid_reg_reg;
  
  //----------------------------------------------------------------------
  //-- The read enable is asserted when the FIFO contains 
  //-- at least one frame of data.
  //---------------------------------------------------------------------- 
  assign tx_mem_enable = frame_in_fifo | frame_in_fifo_held;
    
  assign rx_dv_dv[0]       = rx_data_valid_reg;
  assign tx_data_valid_int = tx_dv_dv[0];


  assign tx_data        = tx_data_pipe[0];
  assign tx_data_valid  = tx_data_valid_pipe[0] & frame_in_fifo_held & ~col_no_retransmit;
  assign overflow       = overflow_int_held;
  
  //----------------------------------------------------------------------
  //-- tx_underrun is driven if we want to corrupt a frame. This is 
  //-- tied low as we do not want to do this in the FIFO.
  //----------------------------------------------------------------------
  assign tx_underrun    = 1'b0;
    
  //----------------------------------------------------------------------
  //-- When the acknowledge is received from the MAC the address is
  //-- incremented. This ensures that the data is output correctly
  //----------------------------------------------------------------------  
  assign tx_addr        = tx_addr_int + tx_ack; 
  
  //----------------------------------------------------------------------
  //-- The transmitter address counter is enabled when there is a frame 
  //-- in the FIFO, the data_valid output from the block memory is high, 
  //-- there is an acknowledge or an acknowledge has been received for the 
  //-- current frame or when the it is necessary to 'queue' the data up. 
  //-- This may be necessary to get the first byte of the frame at the 
  //-- output of the circuit, ready for an acknowledge signal from the MAC.
  //---------------------------------------------------------------------- 
  assign tx_addr_enable = (((tx_ack | frame_in_progress) & 
                            ((tx_data_valid_int & (frame_in_fifo | tx_data_valid_pipe[0])) 
                               & frame_in_fifo_held))) | queue | queue_for_retransmit;
  
  //----------------------------------------------------------------------
  //-- The receiver address counter is enabled when the data_valid or 
  //-- the registered data_valid is high. This will enable the frame data 
  //-- and 1 extra empty byte to be stored.
  //----------------------------------------------------------------------
  assign rx_addr_enable = rx_data_valid | rx_data_valid_reg;
  assign rx_addr        = rx_addr_int;
                               
  assign frame_in_fifo  = (frame_count === 8'h00 ? 1'b0 : 1'b1);
  assign full_pulse     = (((rx_tx_addr_bin - rx_addr_reg < 11'd16)
                               && (rx_tx_addr_bin - rx_addr_reg > 11'd1)) ? 1'b1 : 1'b0);

  assign queue_for_retransmit  = ret_queue | (ret_queue_reg & ~(tx_data_valid_int));
  assign not_frame_in_progress = ~(frame_in_progress); 

  //--------------------------------------------------------------------
  //-- Register the input signals from the receiver side of the MAC.
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset	== 1'b1)
    begin
      rx_data_reg           <= 8'h00;
      rx_data_valid_reg     <= 1'b0;
      rx_good_frame_reg     <= 1'b0;
      rx_bad_frame_reg      <= 1'b0;
      rx_data_valid_reg_reg <= 1'b0;
    end
    else
    begin
      rx_data_reg           <= rx_data;
      rx_data_valid_reg     <= rx_data_valid;
      rx_good_frame_reg     <= rx_good_frame;
      rx_bad_frame_reg      <= rx_bad_frame;
      rx_data_valid_reg_reg <= rx_data_valid_reg;
    end
  end


  //--------------------------------------------------------------------
  //-- Now write the registered data and data_valid signals into the 
  //-- memory on the rx clock. Starting and stopping the address will  
  //-- control the flow of data into the memory.
  //--------------------------------------------------------------------
  RAMB16_S9_S9 ramgen
    (.WEA(rx_mem_enable),
     .ENA(1'b1),
     .SSRA(reset),
     .CLKA(rx_clk),
     .ADDRA(rx_addr),
     .DIA(rx_data_reg),
     .DIPA(rx_dv_dv),
     .WEB(1'b0),
     .ENB(tx_mem_enable),
     .SSRB(reset),
     .CLKB(tx_clk),
     .ADDRB(tx_addr),
     .DIB(8'h00),
     .DIPB(1'b0),
     .DOA(),
     .DOPA(),
     .DOB(tx_data_int),
     .DOPB(tx_dv_dv));


  //--------------------------------------------------------------------
  //-- Register the output of the block ram to improve timing.
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1) 
    begin
      tx_data_pipe[1] <= 8'h00;
      tx_data_pipe[0] <= 8'h00;
    end
    else
    begin
      tx_data_pipe[1] <= tx_data_pipe[0];
      if (tx_ack == 1'b1 || tx_addr_enable_reg == 1'b1)
        tx_data_pipe[0] <= tx_data_int;
    end
  end

  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1 || tx_data_valid_int == 1'b0)
    begin
      tx_data_valid_pipe[1] <= 1'b0;
      tx_data_valid_pipe[0] <= 1'b0;
    end
    else
    begin
      tx_data_valid_pipe[1] <= tx_data_valid_pipe[0] & frame_in_fifo_held;
      tx_data_valid_pipe[0] <= tx_data_valid_int & frame_in_fifo_held;
    end
  end
  
  //--------------------------------------------------------------------
  //-- We need to drop bad frames. Therefore we have to keep a note of  
  //-- the address in the fifo that the first byte of data has been  
  //-- written to. This means that in the event of a bad frame occuring  
  //-- we can go back to its' first byte and write over it with the next  
  //-- frame. By looking at the rx_data_valid signal we can see when the  
  //-- gap between the frames is and go back to this address when a bad 
  //-- frame indicator is sent.
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      start_addr <= 10'h000;
    else if (rx_good_frame_reg == 1'b1 && overflow_int_held == 1'b0)
      start_addr <= rx_addr;
  end
  
  //--------------------------------------------------------------------
  //-- Now do the rx_addr generation. We want to count up when 
  //-- rx_data_valid is high. We also want one cycle where data valid is 
  //-- low to seperate the frames. So we'll count up when data_valid or 
  //-- data_valid_reg is high.
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      rx_addr_int <= 10'h000;
    else if (overflow_int == 1'b1 || rx_bad_frame_reg == 1'b1)
      rx_addr_int <= start_addr;
    else if (rx_addr_enable == 1'b1)
      rx_addr_int <= rx_addr + 1;
  end
  
  //--------------------------------------------------------------------
  //-- A signal that indicates that there has been a frame received
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      frame_received_toggle <= 1'b0;
    else if (rx_good_frame_reg == 1'b1 && overflow_int_held == 1'b0)
      frame_received_toggle <= !frame_received_toggle;
  end
  
  //--------------------------------------------------------------------
  //-- Now on to the tx side.
  //-- tx_addr will count up when there is a data to be transmitted
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      tx_addr_int <= 10'h001;
    else if (tx_collision_reg == 1'b1 && tx_retransmit_reg == 1'b1)
      tx_addr_int <= tx_start_addr + not_frame_in_progress;
    else if (tx_addr_enable == 1'b1)
      tx_addr_int <= tx_addr + 1;
  end
  
  //--------------------------------------------------------------------
  //-- Register the enable for use on the output register.
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      tx_addr_enable_reg <= 1'b0;
    else
      tx_addr_enable_reg <= tx_addr_enable;
  end
  
  //--------------------------------------------------------------------
  //-- A signal that indicates that there has been a frame transmitted
  //-------------------------------------------------------------------- 
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      frame_transmitted <= 1'b0;
    else
      frame_transmitted <= tx_ack;
  end
  
  //--------------------------------------------------------------------
  //-- In order to gauge whether there is a frame in the fifo we have to 
  //-- generate a counter that holds the number of frames that are  
  //-- present.  If a frame is received then we increment this, if one  
  //-- is transmitted then we decrement it. The tx_frame_received_toggle 
  //-- signal is the frame_received_toggle signal re-clocked onto 
  //-- tx_clk. The tx_frame_received signal is asserted for 1 cycle when 
  //-- an edge is detected on tx_frame_received_toggle.
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      tx_frame_received_toggle <= 3'b000;
      tx_frame_received <= 1'b0;
    end
    else
    begin
      tx_frame_received           <= tx_frame_received_toggle[2] ^ tx_frame_received_toggle[1];
      tx_frame_received_toggle[2] <= tx_frame_received_toggle[1];
      tx_frame_received_toggle[1] <= tx_frame_received_toggle[0];
      tx_frame_received_toggle[0] <= frame_received_toggle;      
    end
  end

  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      frame_count <= 8'h00;
    else if (frame_transmitted == 1'b1 && tx_frame_received == 1'b0)
      frame_count <= frame_count - 1;
    else if ((frame_transmitted == 1'b0 && tx_frame_received == 1'b1 && 
             tx_retransmit_reg == 1'b0) ||
               (tx_retransmit_reg == 1'b1 && tx_frame_received == 1'b0))
          frame_count <= frame_count + 1;
    else if (tx_retransmit_reg == 1'b1 && tx_frame_received == 1'b1)
          frame_count <= frame_count + 2;
  end

  //--------------------------------------------------------------------
  //-- We want to count up through the frame data after we have received  
  //-- an ack back from the MAC. When data_valid goes low then we stop.
  //-- If frame_in_fifo_held is low then the signal is de-asserted to 
  //-- prevent an underrun.
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1 || tx_data_valid_pipe[0] == 1'b0 || frame_in_fifo_held == 1'b0)
      frame_in_progress <= 1'b0;
    else if (tx_ack == 1'b1)
      frame_in_progress <= 1'b1;
  end

  //--------------------------------------------------------------------
  //-- Hold the frame_in_fifo signal until the frame has actually been 
  //-- transmitted. This will be used to gate the data_valid output.
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      frame_in_fifo_held <= 1'b0;
    else if ((frame_in_progress == 1'b1 && tx_data_valid_pipe[0] == 1'b0)
             || frame_in_fifo == 1'b1)
      frame_in_fifo_held <= frame_in_fifo;
  end

  //--------------------------------------------------------------------
  //-- At the start of each frame we need to clock the first byte of  
  //-- data from the memory as we have to change this as soon as ack is 
  //-- received. 
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      queue <= 1'b0;
    else
      queue <= frame_in_fifo & !(frame_in_fifo_held) & !(queue_for_retransmit);
  end

  //-----------------------------------------------------------------------------
  //-- If a retransmit comes in we may also have to queue up the data.
  //-----------------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      ret_queue     <= 1'b0;
      ret_queue_reg <= 1'b0;
    end
    else
    begin
      ret_queue     <= (tx_retransmit_reg & ~(frame_in_progress))
                         | (tx_retransmit_reg_reg &
                           (~(frame_in_progress) | ~(tx_data_valid_pipe[0]) | 
                             ~(frame_in_fifo_held) | ~(tx_addr_enable))
                             & ~(ret_queue));
      ret_queue_reg <= ret_queue;
    end
  end

  //--------------------------------------------------------------------
  //-- We have to calculate the occupancy of the fifo as we need to drop  
  //-- frames when it is about to overflow. This will be calculated on  
  //-- the rx clock and so we need to get the tx_addr into the rx clock  
  //-- domain. To do this we first convert the tx_addr to gray codes as 
  //-- this helps to counter problems with the 2 addresses being on 
  //-- different clock domains. This gray code representation of the  
  //-- tx_addr is then clocked onto the rx_clk and converted back to 
  //-- binary.  The binary version can then be compared to to the 
  //-- rx_addr on the rx_clk.
  //--------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      tx_addr_gray <= 10'h001;
    end
    else
    begin
      tx_addr_gray[0]  <= tx_addr_reg[1]  ^ tx_addr_reg[0];
      tx_addr_gray[1]  <= tx_addr_reg[2]  ^ tx_addr_reg[1];
      tx_addr_gray[2]  <= tx_addr_reg[3]  ^ tx_addr_reg[2];
      tx_addr_gray[3]  <= tx_addr_reg[4]  ^ tx_addr_reg[3];
      tx_addr_gray[4]  <= tx_addr_reg[5]  ^ tx_addr_reg[4];
      tx_addr_gray[5]  <= tx_addr_reg[6]  ^ tx_addr_reg[5];
      tx_addr_gray[6]  <= tx_addr_reg[7]  ^ tx_addr_reg[6];
      tx_addr_gray[7]  <= tx_addr_reg[8]  ^ tx_addr_reg[7];
      tx_addr_gray[8]  <= tx_addr_reg[9]  ^ tx_addr_reg[8];
      tx_addr_gray[9]  <= tx_addr_reg[10] ^ tx_addr_reg[9];
      tx_addr_gray[10] <= tx_addr_reg[10];
    end      
  end
  
  // Clock this onto the rx_clk.
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      rx_tx_addr_gray <= 10'h000;
    else
      rx_tx_addr_gray <= tx_addr_gray;
  end
  
  // Convert this back to binary.
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
    begin
      rx_tx_addr_bin <= 10'h000;
    end
    else
    begin
      rx_tx_addr_bin[0]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6] ^ rx_tx_addr_gray[5]
                            ^ rx_tx_addr_gray[4] ^ rx_tx_addr_gray[3]
                            ^ rx_tx_addr_gray[2] ^ rx_tx_addr_gray[1]
                            ^ rx_tx_addr_gray[0];
      rx_tx_addr_bin[1]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6] ^ rx_tx_addr_gray[5]
                            ^ rx_tx_addr_gray[4] ^ rx_tx_addr_gray[3]
                            ^ rx_tx_addr_gray[2] ^ rx_tx_addr_gray[1];
      rx_tx_addr_bin[2]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6] ^ rx_tx_addr_gray[5]
                            ^ rx_tx_addr_gray[4] ^ rx_tx_addr_gray[3]
                            ^ rx_tx_addr_gray[2];
      rx_tx_addr_bin[3]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6] ^ rx_tx_addr_gray[5]
                            ^ rx_tx_addr_gray[4] ^ rx_tx_addr_gray[3];
      rx_tx_addr_bin[4]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6] ^ rx_tx_addr_gray[5]
                            ^ rx_tx_addr_gray[4];
      rx_tx_addr_bin[5]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6] ^ rx_tx_addr_gray[5];
      rx_tx_addr_bin[6]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7]    
                            ^ rx_tx_addr_gray[6];
      rx_tx_addr_bin[7]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8] ^ rx_tx_addr_gray[7];
      rx_tx_addr_bin[8]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9] 
                            ^ rx_tx_addr_gray[8];
      rx_tx_addr_bin[9]  <= rx_tx_addr_gray[10] ^ rx_tx_addr_gray[9];
      rx_tx_addr_bin[10] <= rx_tx_addr_gray[10];     
    end
  end

  // Register the full_pulse signal for timing purposes.
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      full_reg <= 1'b0;
    else
      full_reg <= full_pulse;
  end

  //--------------------------------------------------------------------
  //-- Set overflow to 1 when the almost full pulse goes high. Wait  
  //-- until the rx input is quiet before setting it low again.
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      overflow_int <= 1'b0;
    else if (full_pulse == 1'b1)
      overflow_int <= 1'b1;
    else if (rx_data_valid_reg == 1'b0)
      overflow_int <= 1'b0;
  end

  //--------------------------------------------------------------------
  //-- Hold this signal until the good/bad indicator that signals the 
  //-- end of the frame arrives.
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1) 
      overflow_int_held <= 1'b0;
    else if (full_pulse == 1'b1)
      overflow_int_held <= 1'b1;
    else if (rx_good_frame_reg == 1'b1 || rx_bad_frame_reg == 1'b1)
      overflow_int_held <= 1'b0;
  end

  //--------------------------------------------------------------------
  //-- Register the rx and tx addresses on their respective clocks.  
  //-- These are then input to the overflow processes above. This is to  
  //-- help with timing in the slower (Virtex, Spartan2E) parts. Not  
  //-- really neccessary in the virtex2 or virtex2p implementations.
  //--------------------------------------------------------------------
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
      rx_addr_reg <= 10'h000;
    else
      rx_addr_reg <= rx_addr;
  end

  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      tx_addr_reg <= 10'h001;
    else
      tx_addr_reg <= tx_addr_int;
  end
  
  //-----------------------------------------------------------------------------
  //-- TX Half Duplex Collision handling circuit. On retransmit the circuit 
  //-- should go back to the start of the current frame and count up the 
  //-- frame counter. If a collision signal is seen without a retransmit 
  //-- then the circuit should drop the current frame.
  //-----------------------------------------------------------------------------
  //-- Store the tx_address at the start of a frame transmission.
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      tx_start_addr        <= 11'h001;
    else if (tx_ack == 1'b1)
      tx_start_addr        <= tx_addr - 3;
  end

  //-- If the collision is asserted without retransmit then we kill the rest
  //-- of the frame
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      col_no_retransmit <= 1'b0;
    end
    else
    begin
      if (tx_collision_reg == 1'b1 && tx_retransmit_reg == 1'b0 && frame_in_progress == 1'b1
           && tx_data_valid_pipe[0] == 1'b1)
        col_no_retransmit <= 1'b1;
      else if (tx_data_valid_pipe[0] == 1'b0 || frame_in_fifo_held == 1'b0)
        col_no_retransmit <= 1'b0;
    end
  end

  //-----------------------------------------------------------------------------
  //-- If the retransmit takes the write pointer below the read pointer then 
  //-- this is pretty disasterous. Reclock start_addr onto the tx_clk domain 
  //-- so that we can check that the tx_start_addr is below it before we 
  //-- try to retransmit the frame. If not then the frame has to be dropped.
  //-----------------------------------------------------------------------------
  //-- Convert start_addr to gray codes.
  always @(posedge rx_clk)
  begin
    if (rx_reset == 1'b1)
    begin
      rx_start_addr <= 11'h000;
    end
    else
    begin
      rx_start_addr[10] <= rx_addr_reg[10];
      rx_start_addr[9]  <= rx_addr_reg[10] ^ rx_addr_reg[9];
      rx_start_addr[8]  <= rx_addr_reg[9]  ^ rx_addr_reg[8];
      rx_start_addr[7]  <= rx_addr_reg[8]  ^ rx_addr_reg[7];
      rx_start_addr[6]  <= rx_addr_reg[7]  ^ rx_addr_reg[6];
      rx_start_addr[5]  <= rx_addr_reg[6]  ^ rx_addr_reg[5];
      rx_start_addr[4]  <= rx_addr_reg[5]  ^ rx_addr_reg[4];
      rx_start_addr[3]  <= rx_addr_reg[4]  ^ rx_addr_reg[3];
      rx_start_addr[2]  <= rx_addr_reg[3]  ^ rx_addr_reg[2];
      rx_start_addr[1]  <= rx_addr_reg[2]  ^ rx_addr_reg[1];
      rx_start_addr[0]  <= rx_addr_reg[1]  ^ rx_addr_reg[0];
    end
  end

  //-- Clock this onto the tx_clk.
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      rx_start_addr_gray <= 11'h000;
    else
      rx_start_addr_gray <= rx_start_addr;
  end

  //-- Convert this back to binary.
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      rx_start_addr_bin <= 11'h000;
    end
    else
    begin
      rx_start_addr_bin[10] <= rx_start_addr_gray[10];
      rx_start_addr_bin[9]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9];
      rx_start_addr_bin[8]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8];
      rx_start_addr_bin[7]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7];
      rx_start_addr_bin[6]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6];
      rx_start_addr_bin[5]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6] ^ rx_start_addr_gray[5];
      rx_start_addr_bin[4]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6] ^ rx_start_addr_gray[5]
                        ^ rx_start_addr_gray[4];       
      rx_start_addr_bin[3]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6] ^ rx_start_addr_gray[5]
                        ^ rx_start_addr_gray[4] ^ rx_start_addr_gray[3];
      rx_start_addr_bin[2]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6] ^ rx_start_addr_gray[5]
                        ^ rx_start_addr_gray[4] ^ rx_start_addr_gray[3] 
                        ^ rx_start_addr_gray[2];
      rx_start_addr_bin[1]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6] ^ rx_start_addr_gray[5]
                        ^ rx_start_addr_gray[4] ^ rx_start_addr_gray[3] 
                        ^ rx_start_addr_gray[2] ^ rx_start_addr_gray[1];
      rx_start_addr_bin[0]  <= rx_start_addr_gray[10] ^ rx_start_addr_gray[9] 
                        ^ rx_start_addr_gray[8] ^ rx_start_addr_gray[7] 
                        ^ rx_start_addr_gray[6] ^ rx_start_addr_gray[5]
                        ^ rx_start_addr_gray[4] ^ rx_start_addr_gray[3] 
                        ^ rx_start_addr_gray[2] ^ rx_start_addr_gray[1] 
                        ^ rx_start_addr_gray[0];
    end
  end

  //---------------------------------------------------------------------------
  //-- Generate the tx_retransmit_reg signal that is used to count back to 
  //-- the start of the frame.
  //---------------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      tx_retransmit_reg     <= 1'b0;
      tx_retransmit_reg_reg <= 1'b0;
    end
    else if ((tx_start_addr > (rx_start_addr_bin+4'd8)) || same_cycle == 1'b1)
    begin
      tx_retransmit_reg     <= tx_retransmit;
      tx_retransmit_reg_reg <= tx_retransmit_reg;
    end
    else
    begin
      tx_retransmit_reg     <= 1'b0;
      tx_retransmit_reg_reg <= 1'b0;
    end
  end

  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      tx_collision_reg <= 1'b0;
    else
      tx_collision_reg <= tx_collision;
  end

  //-----------------------------------------------------------------------------
  //-- If the rx counter has cycled round one more time than the tx then we need 
  //-- to pay attention to the write pointer going below the read pointer.
  //-----------------------------------------------------------------------------
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
    begin
      same_cycle <= 1'b1;
    end
    else
    begin
      if ((rx_start_addr_bin_reg < tx_addr_reg)	&& frame_in_fifo == 1'b1)
        same_cycle <= 1'b0;
      else if (rx_start_addr_bin_reg >= tx_addr_reg)
        same_cycle <= 1'b1;
    end
  end
  
  always @(posedge tx_clk)
  begin
    if (tx_reset == 1'b1)
      rx_start_addr_bin_reg <= 11'h000;
    else
      rx_start_addr_bin_reg <= rx_start_addr_bin;
  end      
     
endmodule 

