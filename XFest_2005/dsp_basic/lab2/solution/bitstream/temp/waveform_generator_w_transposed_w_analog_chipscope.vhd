library IEEE;
use IEEE.std_logic_1164.all;
use work.conv_pkg.all;
entity waveform_generator_w_transposed_w_analog_chipscope is
    port (
          trig0    : in std_logic_vector (12-1 downto 0);

          data0    : in std_logic_vector (12-1 downto 0);
          data1    : in std_logic_vector (12-1 downto 0);

          ce       : in std_logic;
          clr      : in std_logic;
          clk      : in std_logic);
end waveform_generator_w_transposed_w_analog_chipscope;
-- synopsys translate_off
architecture behavior of waveform_generator_w_transposed_w_analog_chipscope is
begin
end  behavior;
-- synopsys translate_on
