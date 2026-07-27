
-- -----------------------------------------------------------------
-- System Generator version 6.3.p04 vhdl source file.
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
-- Any modifications that are made to source code are done at the user’s
-- sole risk and will be unsupported.
-- 
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
-- -----------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.conv_pkg.all;
use work.clock_pkg.all;

entity waveform_generator_w_transposed_w_analog_dcm_wrapper is 
  port (
    clk: in std_logic;
    p160_adc1_data: in std_logic_vector(11 downto 0);
    rst: in std_logic;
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
end waveform_generator_w_transposed_w_analog_dcm_wrapper;

architecture structural of waveform_generator_w_transposed_w_analog_dcm_wrapper is
  component waveform_generator_w_transposed_w_analog_clk_wrapper
    port (
      ce: in std_logic := '1';
      clk: in std_logic;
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
  end component;
  component xlclockgenerator
    generic (
      ensure_clks_stable: boolean := false
    );
    port (
      clk: in std_logic;
      rst: in std_logic;
      clk0: out std_logic
    );
  end component;

  signal \.p160_adc1_data\: std_logic_vector(11 downto 0);
  signal clk_0: std_logic;
  signal clk_src: std_logic;
  signal rst_x_0: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_clk\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_fssel\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_oen\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_refsel\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_clk\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_clk_180\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_data\: std_logic_vector(11 downto 0);
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_pd\: std_logic;
  signal \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_refselect\: std_logic;

begin
  clk_src <= clk;
  \.p160_adc1_data\ <= p160_adc1_data;
  rst_x_0 <= rst;
  p160_adc1_clk <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_clk\;
  p160_adc1_fssel <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_fssel\;
  p160_adc1_oen <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_oen\;
  p160_adc1_refsel <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_refsel\;
  p160_dac1_clk <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_clk\;
  p160_dac1_clk_180 <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_clk_180\;
  p160_dac1_data <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_data\;
  p160_dac1_pd <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_pd\;
  p160_dac1_refselect <= \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_refselect\;

  waveform_generator_w_transposed_w_analog_clock_generator: xlclockgenerator
    generic map (
      ensure_clks_stable => false
    )
    port map (
      clk => clk_src,
      rst => rst_x_0,
      clk0 => clk_0
    );
  waveform_generator_w_transposed_w_analog_clock_wrapper: waveform_generator_w_transposed_w_analog_clk_wrapper
    port map (
      clk => clk_0,
      p160_adc1_data => \.p160_adc1_data\,
      p160_adc1_clk => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_clk\,
      p160_adc1_fssel => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_fssel\,
      p160_adc1_oen => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_oen\,
      p160_adc1_refsel => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_adc1_refsel\,
      p160_dac1_clk => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_clk\,
      p160_dac1_clk_180 => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_clk_180\,
      p160_dac1_data => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_data\,
      p160_dac1_pd => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_pd\,
      p160_dac1_refselect => \waveform_generator_w_transposed_w_analog_clock_wrapper.p160_dac1_refselect\
    );
end structural;
