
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

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Arbitrary_Waveform_Gen/Phase Accumulator"

entity waveform_generator_w_transposed_w_analog_phase_accumulator_x_0 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(5 downto 0);
    out1: out std_logic_vector(7 downto 0)
  );
end waveform_generator_w_transposed_w_analog_phase_accumulator_x_0;

architecture structural of waveform_generator_w_transposed_w_analog_phase_accumulator_x_0 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(5 downto 0);
  signal \constant.dout\: std_logic_vector(7 downto 0);
  signal \phase_accumulator.q\: std_logic_vector(7 downto 0);
  signal \relational.dout\: std_logic_vector(0 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \v2sl.dout\: std_logic;

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  out1 <= \phase_accumulator.q\;

  constant_x_0: entity work.xlconstant
    generic map (
      dout_width => 8,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"11000110"
    )
    port map (
      dout => \constant.dout\
    );
  phase_accumulator: entity work.waveform_generator_w_transposed_w_analog_phase_accumulator
    generic map (
      b_width => 6,
      b_arith => xlUnsigned,
      b_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 8,
      q_arith => xlUnsigned,
      q_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "accumulator_spartan3_7_0_2c941b68774eb9ea",
      c_add_mode => 0,
      c_b_type => 1,
      c_b_width => 6,
      c_enable_rlocs => 0,
      c_has_bypass => 0,
      c_has_sclr => 1,
      c_high_bit => 7,
      c_out_width => 8,
      c_saturate => 0,
      c_scale => 0,
      latency => 1
    )
    port map (
      b => \.in1\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      q => \phase_accumulator.q\
    );
  relational: entity work.xlrelational
    generic map (
      a_width => 8,
      a_arith => xlUnsigned,
      a_bin_pt => 0,
      b_width => 8,
      b_arith => xlUnsigned,
      b_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      full_arith => xlUnsigned,
      full_bin_pt => 0,
      full_width => 9,
      latency => 1,
      operator_type => 0
    )
    port map (
      a => \constant.dout\,
      b => \phase_accumulator.q\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      en => \sl2v_1.dout\,
      dout => \relational.dout\
    );
  sl2v: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl.dout\,
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  v2sl: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \relational.dout\,
      dout => \v2sl.dout\
    );
end structural;
