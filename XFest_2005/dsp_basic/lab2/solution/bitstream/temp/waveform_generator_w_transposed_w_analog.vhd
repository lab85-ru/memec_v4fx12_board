
-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.conv_pkg.all;
use work.clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog"

entity waveform_generator_w_transposed_w_analog is
  port (
    ce_2_sg: in std_logic;
    ce_sg: in std_logic;
    clk_2_sg: in std_logic;
    clk_sg: in std_logic;
    p160_adc1_data: in std_logic_vector(11 downto 0);
    p160_adc1_clk: out std_logic;
    p160_adc1_fssel: out std_logic;
    p160_adc1_oen: out std_logic;
    p160_adc1_refsel: out std_logic;
    p160_dac1_clk: out std_logic;
    p160_dac1_clk_180: out std_logic;
    p160_dac1_data: out std_logic_vector(11 downto 0);
    p160_dac1_pd: out std_logic;
    p160_dac1_refselect: out std_logic
  );
end waveform_generator_w_transposed_w_analog;

architecture structural of waveform_generator_w_transposed_w_analog is
  component waveform_generator_w_transposed_w_analog_chipscope
    port (
      ce: in std_logic;
      clk: in std_logic;
      clr: in std_logic;
      data0: in std_logic_vector(11 downto 0);
      data1: in std_logic_vector(11 downto 0);
      trig0: in std_logic_vector(11 downto 0)
    );
  end component;
  attribute syn_noprune: boolean;
  attribute dont_touch: boolean;
  attribute syn_noprune of waveform_generator_w_transposed_w_analog_chipscope: component is true;
  attribute dont_touch of waveform_generator_w_transposed_w_analog_chipscope: component is true;
  signal \.ce_2_sg\: std_logic;
  signal \.ce_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.clk_sg\: std_logic;
  signal \.p160_adc1_data\: std_logic_vector(11 downto 0);
  signal \adc1_p160_analog1.digital\: std_logic_vector(11 downto 0);
  signal \adc1_p160_analog1.p160_adc1_clk\: std_logic;
  signal \adc1_p160_analog1.p160_adc1_fssel\: std_logic;
  signal \adc1_p160_analog1.p160_adc1_oen\: std_logic;
  signal \adc1_p160_analog1.p160_adc1_refsel\: std_logic;
  signal \arbitrary_waveform_gen.out1\: std_logic_vector(11 downto 0);
  signal \dac1_p160_analog.p160_dac1_clk\: std_logic;
  signal \dac1_p160_analog.p160_dac1_clk_180\: std_logic;
  signal \dac1_p160_analog.p160_dac1_data\: std_logic_vector(11 downto 0);
  signal \dac1_p160_analog.p160_dac1_pd\: std_logic;
  signal \dac1_p160_analog.p160_dac1_refselect\: std_logic;
  signal \transposed_fir_11.out2\: std_logic_vector(11 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.ce_sg\ <= ce_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.clk_sg\ <= clk_sg;
  \.p160_adc1_data\ <= p160_adc1_data;
  p160_adc1_clk <= \adc1_p160_analog1.p160_adc1_clk\;
  p160_adc1_fssel <= \adc1_p160_analog1.p160_adc1_fssel\;
  p160_adc1_oen <= \adc1_p160_analog1.p160_adc1_oen\;
  p160_adc1_refsel <= \adc1_p160_analog1.p160_adc1_refsel\;
  p160_dac1_clk <= \dac1_p160_analog.p160_dac1_clk\;
  p160_dac1_clk_180 <= \dac1_p160_analog.p160_dac1_clk_180\;
  p160_dac1_data <= \dac1_p160_analog.p160_dac1_data\;
  p160_dac1_pd <= \dac1_p160_analog.p160_dac1_pd\;
  p160_dac1_refselect <= \dac1_p160_analog.p160_dac1_refselect\;

  adc1_p160_analog1: entity work.waveform_generator_w_transposed_w_analog_adc1_p160_analog1
    port map (
      ce_2_sg => \.ce_2_sg\,
      ce_sg => \.ce_sg\,
      clk_2_sg => \.clk_2_sg\,
      clk_sg => \.clk_sg\,
      p160_adc1_data => \.p160_adc1_data\,
      digital => \adc1_p160_analog1.digital\,
      p160_adc1_clk => \adc1_p160_analog1.p160_adc1_clk\,
      p160_adc1_fssel => \adc1_p160_analog1.p160_adc1_fssel\,
      p160_adc1_oen => \adc1_p160_analog1.p160_adc1_oen\,
      p160_adc1_refsel => \adc1_p160_analog1.p160_adc1_refsel\
    );
  arbitrary_waveform_gen: entity work.waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      out1 => \arbitrary_waveform_gen.out1\
    );
  chipscope: waveform_generator_w_transposed_w_analog_chipscope
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      data0 => \arbitrary_waveform_gen.out1\,
      data1 => \adc1_p160_analog1.digital\,
      trig0 => \transposed_fir_11.out2\
    );
  dac1_p160_analog: entity work.waveform_generator_w_transposed_w_analog_dac1_p160_analog
    port map (
      ce_2_sg => \.ce_2_sg\,
      ce_sg => \.ce_sg\,
      clk_2_sg => \.clk_2_sg\,
      clk_sg => \.clk_sg\,
      in1 => \transposed_fir_11.out2\,
      p160_dac1_clk => \dac1_p160_analog.p160_dac1_clk\,
      p160_dac1_clk_180 => \dac1_p160_analog.p160_dac1_clk_180\,
      p160_dac1_data => \dac1_p160_analog.p160_dac1_data\,
      p160_dac1_pd => \dac1_p160_analog.p160_dac1_pd\,
      p160_dac1_refselect => \dac1_p160_analog.p160_dac1_refselect\
    );
  transposed_fir_11: entity work.waveform_generator_w_transposed_w_analog_transposed_fir_11
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \arbitrary_waveform_gen.out1\,
      out2 => \transposed_fir_11.out2\
    );
end structural;
