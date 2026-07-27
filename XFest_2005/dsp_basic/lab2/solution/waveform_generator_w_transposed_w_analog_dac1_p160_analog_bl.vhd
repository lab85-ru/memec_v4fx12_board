
-------------------------------------------------------------------
-- System Generator VHDL source file.
-- Copyright (c) 2003 Xilinx, Inc.  All rights reserved.
-- Reproduction or reuse, in any form, without the explicit written
-- consent of Xilinx, Inc., is strictly prohibited.
-------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper is
  port (
    DATA_IN_2s_complement: in std_logic_vector(11 downto 0);
    DATA_IN_2s_complement_2x: in std_logic_vector(11 downto 0);
    clk_in: in std_logic;
    ce_in: in std_logic;
    clk_in_2x: in std_logic;
    ce_in_2x: in std_logic;
    PD: out std_logic;
    REFSELECT: out std_logic;
    DB: out std_logic_vector(11 downto 0);
    DAC_CLK: out std_logic;
    DAC_CLK2: out std_logic
  );
end waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper;

architecture structural of waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper is
  component DAC902_P160
    port (
      DATA_IN_2s_complement: in std_logic_vector(11 downto 0);
      DATA_IN_2s_complement_2x: in std_logic_vector(11 downto 0);
      clk_in: in std_logic;
      ce_in: in std_logic;
      clk_in_2x: in std_logic;
      ce_in_2x: in std_logic;
      PD: out std_logic;
      REFSELECT: out std_logic;
      DB: out std_logic_vector(11 downto 0);
      DAC_CLK: out std_logic;
      DAC_CLK2: out std_logic
    );
  end component;

  attribute syn_noprune: boolean;
  attribute dont_touch: boolean;
  attribute syn_noprune of DAC902_P160: component is true;
  attribute dont_touch of DAC902_P160: component is true;

  signal DATA_IN_2s_complement_net: std_logic_vector(11 downto 0);
  signal DATA_IN_2s_complement_2x_net: std_logic_vector(11 downto 0);
  signal clk_in_net: std_logic;
  signal ce_in_net: std_logic;
  signal clk_in_2x_net: std_logic;
  signal ce_in_2x_net: std_logic;
  signal PD_net: std_logic;
  signal REFSELECT_net: std_logic;
  signal DB_net: std_logic_vector(11 downto 0);
  signal DAC_CLK_net: std_logic;
  signal DAC_CLK2_net: std_logic;

begin
  DATA_IN_2s_complement_net <= DATA_IN_2s_complement;
  DATA_IN_2s_complement_2x_net <= DATA_IN_2s_complement_2x;
  clk_in_net <= clk_in;
  ce_in_net <= ce_in;
  clk_in_2x_net <= clk_in_2x;
  ce_in_2x_net <= ce_in_2x;
  PD <= PD_net;
  REFSELECT <= REFSELECT_net;
  DB <= DB_net;
  DAC_CLK <= DAC_CLK_net;
  DAC_CLK2 <= DAC_CLK2_net;
  DAC902_P160_0: DAC902_P160
    port map (
      DATA_IN_2s_complement => DATA_IN_2s_complement_net,
      DATA_IN_2s_complement_2x => DATA_IN_2s_complement_2x_net,
      clk_in => clk_in_net,
      ce_in => ce_in_net,
      clk_in_2x => clk_in_2x_net,
      ce_in_2x => ce_in_2x_net,
      PD => PD_net,
      REFSELECT => REFSELECT_net,
      DB => DB_net,
      DAC_CLK => DAC_CLK_net,
      DAC_CLK2 => DAC_CLK2_net
    );
end structural;
