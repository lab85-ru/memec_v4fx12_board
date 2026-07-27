
------------------------------------------------------------------------
-- $Revision: 1.2.2.2 $ $Date: 2004/08/11 10:42:17 $
-- Title      : Address Swapping Module
-- Project    : Tri-Mode Ethernet MAC
------------------------------------------------------------------------
-- File       : address_swap_module.vhd
-- Author     : Xilinx
------------------------------------------------------------------------
-- Description: - Takes in frame from the client side GMAC reciever.
--              - Swaps the source address with destination address.
--              - Outputs the modified frame.
--              - rx_data_valid, rx_good_frame, rx_bad_frame are delayed
--                by an equal number of clock cycles as rx_data.
--              - The module consists of a six stage shift register and 
--                multiplexer to select data either from the shift 
--                register output or directly from the data input.  The 
--                destination address is loaded into the shift register 
--                and held whilst the source address is selected 
--                directly from the input.  Once the source address has 
--                been output, data is taken from the shift register.
------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity address_swap_module is
   
   port (
      rx_clk            : in  std_logic;  -- Input CLK from TRIMAC Reciever
      reset             : in  std_logic;  -- Synchronous reset signal
      rx_data_in        : in  std_logic_vector(7 downto 0); -- Input data
      rx_data_valid_in  : in  std_logic;  -- Input data valid signal
      rx_good_frame_in  : in  std_logic;  -- Input good frame signal
      rx_bad_frame_in   : in  std_logic;  -- Input bad frame signal
      rx_data_out       : out std_logic_vector(7 downto 0); -- Modified
                                                            -- output data
      rx_data_valid_out : out std_logic;  -- Output data valid signal
      rx_good_frame_out : out std_logic;  -- Output good frame signal
      rx_bad_frame_out  : out std_logic   -- Output bad frame signal
      );

end address_swap_module;

architecture arch1 of address_swap_module is

   --Signal declarations
   signal sel_delay_path : std_logic;   -- controls mux in Process data_out_mux
   signal enable_data_sr : std_logic;   -- clock enable for data shift register
   signal valid_sr4      : std_logic;   -- data_valid after 5 cycle delay
   signal data_sr5       : std_logic_vector(7 downto 0);  -- data after 6 cycle delay
   signal mux_out        : std_logic_vector(7 downto 0);  -- data to output register
   
   
   --fsm type and signals
   type state_type is (wait_sf,
                       bypass_sa1,
                       bypass_sa2,
                       bypass_sa3,
                       bypass_sa4,
                       bypass_sa5,
                       bypass_sa6,
                       pass_rof);

   signal control_fsm_state : state_type;  -- holds state of control fsm

   --6 stage shift register type and signals
   type   sr6by8 is array (0 to 5) of std_logic_vector(7 downto 0);
   signal data_sr_content : sr6by8;  -- holds contents of data sr

   --7 stage shift register type and signals
   type   sr7by1 is array (0 to 6) of std_logic;
   signal good_sr_content : sr7by1;   -- holds contents of good frame sr
   signal bad_sr_content  : sr7by1;   -- holds contents of bad frame sr
   signal valid_sr_content : sr7by1;  -- holds contents of data valid sr

   
begin  -- arch1
   ----------------------------------------------------------------------------
   --Process data_sr_p
   --A six stage shift register to hold six bytes of incoming data.
   --Clock enable signal enable_data_sr allows destination address to be stored
   --in shift register while the source address is being transmitted.
   ----------------------------------------------------------------------------
   data_sr_p : process(rx_clk)
   begin
      if rising_edge(rx_clk) then
         if enable_data_sr = '1' then
             data_sr_content <= rx_data_in & data_sr_content (0 to 4);
         end if;
      end if;
   end process;  -- data_sr_p
   data_sr5 <= data_sr_content(5);
   

   ----------------------------------------------------------------------------
   --Process data_out_mux_p
   --Selects data_out from the data shift register or from data_in, allowing
   --destination address to be bypassed
   ----------------------------------------------------------------------------
   data_out_mux_p : process(rx_data_in, data_sr5, sel_delay_path)
   begin
      if sel_delay_path = '1' then
         mux_out <= rx_data_in;
      else
         mux_out <= data_sr5;
      end if;
   end process;  -- data_out_mux_p


   ----------------------------------------------------------------------------
   --Process data_out_reg_p
   --Registers data output from output mux
   ----------------------------------------------------------------------------
   data_out_reg_p : process(rx_clk)
   begin
      if rising_edge(rx_clk) then
         rx_data_out <= mux_out;
      end if;
   end process;  -- data_out_reg_p


   ----------------------------------------------------------------------------
   --Process data_valid_sr_p
   --Delays data_valid signal by seven clock cycles.  Output from the fifth
   --register gives the control signal valid_sr4.
   ----------------------------------------------------------------------------
   data_valid_sr_p : process(rx_clk)
   begin
      if rising_edge(rx_clk) then
         valid_sr_content <= rx_data_valid_in & valid_sr_content(0 to 5);
      end if;
   end process;  -- data_valid_sr_p
   valid_sr4 <= valid_sr_content(4);
   rx_data_valid_out <= valid_sr_content(6);


   ----------------------------------------------------------------------------
   --Process data_good_sr_p
   --Delays data_good_frame by 7 clock cycles
   ----------------------------------------------------------------------------
   data_good_sr_p : process(rx_clk)
   begin
      if rising_edge(rx_clk) then
         good_sr_content <= rx_good_frame_in & good_sr_content(0 to 5);
      end if;          
   end process;  -- data_good_sr_p
   rx_good_frame_out <= good_sr_content(6);
   

   ----------------------------------------------------------------------------
   --Process data_bad_sr_p
   --Delays data_bad_frame by 7 clock cycles
   ----------------------------------------------------------------------------
   data_bad_sr_p : process(rx_clk)
   begin
      if rising_edge(rx_clk) then
         bad_sr_content <= rx_bad_frame_in & bad_sr_content(0 to 5);
      end if;
   end process;  -- data_bad_sr_p
   rx_bad_frame_out <= bad_sr_content(6);
   

   ----------------------------------------------------------------------------
   --Process control_fsm_sync_p
   --Synchronous update of next state of control_fsm
   ----------------------------------------------------------------------------
   control_fsm_sync_p : process(rx_clk)
   begin
      if rising_edge(rx_clk) then
         if reset = '1' then
            control_fsm_state <= wait_sf;
         else
            case control_fsm_state is
               when wait_sf =>
                  if valid_sr4 = '1' then
                     control_fsm_state <= bypass_sa1;
                  else
                     control_fsm_state <= wait_sf;
                  end if;

               when bypass_sa1 =>
                  if valid_sr4 ='1' then
                     control_fsm_state <= bypass_sa2;
                  else
                     control_fsm_state <= wait_sf;
                  end if;

               when bypass_sa2 =>
                  if valid_sr4 ='1' then
                     control_fsm_state <= bypass_sa3;
                  else
                     control_fsm_state <= wait_sf;
                  end if;
                  
               when bypass_sa3 =>
                  if valid_sr4 ='1' then
                     control_fsm_state <= bypass_sa4;
                  else
                     control_fsm_state <= wait_sf;
                  end if;
                  
               when bypass_sa4 =>
                  if valid_sr4 ='1' then
                     control_fsm_state <= bypass_sa5;
                  else
                     control_fsm_state <= wait_sf;
                  end if;
                  
               when bypass_sa5 =>
                  if valid_sr4 ='1' then
                     control_fsm_state <= bypass_sa6;
                  else
                     control_fsm_state <= wait_sf;
                  end if;
                  
               when bypass_sa6 =>
                  if valid_sr4 ='1' then
                     control_fsm_state <= pass_rof;
                  else
                     control_fsm_state <= wait_sf;
                  end if;
                  
               when pass_rof =>
                   if valid_sr4 ='1' then
                     control_fsm_state <= pass_rof;
                  else
                     control_fsm_state <= wait_sf;
                  end if;

               when others =>
                  control_fsm_state <= wait_sf;

               end case;
           end if;
      end if;
   end process;  -- control_fsm_sync_p


   ----------------------------------------------------------------------------
   --Process control_fsm_comb_p
   --Determines control signals from control_fsm state
   ----------------------------------------------------------------------------
   control_fsm_comb_p : process(control_fsm_state)
   begin
      case control_fsm_state is
         when wait_sf    => 
            sel_delay_path <= '0';  -- output data from data shift register
            enable_data_sr <= '1';  -- enable data to be loaded into shift register

         when bypass_sa1 => 
            sel_delay_path <= '1';  -- output data directly from input
            enable_data_sr <= '0';  -- hold current data in shift register

         when bypass_sa2 => 
            sel_delay_path <= '1';  -- output data directly from input
            enable_data_sr <= '0';  -- hold current data in shift register

         when bypass_sa3 => 
            sel_delay_path <= '1';  -- output data directly from input
            enable_data_sr <= '0';  -- hold current data in shift register

         when bypass_sa4 => 
            sel_delay_path <= '1';  -- output data directly from input
            enable_data_sr <= '0';  -- hold current data in shift register

         when bypass_sa5 => 
            sel_delay_path <= '1';  -- output data directly from input
            enable_data_sr <= '0';  -- hold current data in shift register

         when bypass_sa6 => 
            sel_delay_path <= '1';  -- output data directly from input
            enable_data_sr <= '0';  -- hold current data in shift register

         when pass_rof   => 
            sel_delay_path <= '0';  -- output data from data shift register
            enable_data_sr <= '1';  -- enable data to be loaded into shift register

         when others     => 
            sel_delay_path <= '0';
            enable_data_sr <= '1';

      end case;
   end process;  -- control_fsm_comb_p

   
end arch1;  --arch1

