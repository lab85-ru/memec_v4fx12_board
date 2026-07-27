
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

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/DAC1 P160 Analog"

entity waveform_generator_w_transposed_w_analog_dac1_p160_analog is
  port (
    ce_2_sg: in std_logic;
    ce_sg: in std_logic;
    clk_2_sg: in std_logic;
    clk_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    p160_dac1_clk: out std_logic;
    p160_dac1_clk_180: out std_logic;
    p160_dac1_data: out std_logic_vector(11 downto 0);
    p160_dac1_pd: out std_logic;
    p160_dac1_refselect: out std_logic
  );
end waveform_generator_w_transposed_w_analog_dac1_p160_analog;

architecture structural of waveform_generator_w_transposed_w_analog_dac1_p160_analog is
  component waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper
    port (
      ce_in: in std_logic;
      ce_in_2x: in std_logic;
      clk_in: in std_logic;
      clk_in_2x: in std_logic;
      data_in_2s_complement: in std_logic_vector(11 downto 0);
      data_in_2s_complement_2x: in std_logic_vector(11 downto 0);
      dac_clk: out std_logic;
      dac_clk2: out std_logic;
      db: out std_logic_vector(11 downto 0);
      pd: out std_logic;
      refselect: out std_logic
    );
  end component;
  attribute syn_noprune: boolean;
  attribute dont_touch: boolean;
  attribute syn_noprune of waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper: component is true;
  attribute dont_touch of waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper: component is true;
  signal \.ce_2_sg\: std_logic;
  signal \.ce_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.clk_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \black_box.dac_clk\: std_logic;
  signal \black_box.dac_clk2\: std_logic;
  signal \black_box.db\: std_logic_vector(11 downto 0);
  signal \black_box.pd\: std_logic;
  signal \black_box.refselect\: std_logic;
  signal \up_sample.q\: std_logic_vector(11 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.ce_sg\ <= ce_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.clk_sg\ <= clk_sg;
  \.in1\ <= in1;
  p160_dac1_clk <= \black_box.dac_clk\;
  p160_dac1_clk_180 <= \black_box.dac_clk2\;
  p160_dac1_data <= \black_box.db\;
  p160_dac1_pd <= \black_box.pd\;
  p160_dac1_refselect <= \black_box.refselect\;

  black_box: waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper
    port map (
      ce_in => \.ce_2_sg\,
      ce_in_2x => \.ce_sg\,
      clk_in => \.clk_2_sg\,
      clk_in_2x => \.clk_sg\,
      data_in_2s_complement => \.in1\,
      data_in_2s_complement_2x => \up_sample.q\,
      dac_clk => \black_box.dac_clk\,
      dac_clk2 => \black_box.dac_clk2\,
      db => \black_box.db\,
      pd => \black_box.pd\,
      refselect => \black_box.refselect\
    );
  up_sample: entity work.xlusamp
    generic map (
      d_width => 12,
      d_arith => xlSigned,
      d_bin_pt => 11,
      q_width => 12,
      q_arith => xlSigned,
      q_bin_pt => 11,
      copy_samples => 1
    )
    port map (
      d => \.in1\,
      dest_ce => '0',
      dest_clk => '0',
      dest_clr => '0',
      src_ce => '0',
      src_clk => '0',
      src_clr => '0',
      q => \up_sample.q\
    );
end structural;
