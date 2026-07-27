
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

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem10"

entity waveform_generator_w_transposed_w_analog_subsystem10 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(32 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(33 downto 0)
  );
end waveform_generator_w_transposed_w_analog_subsystem10;

architecture structural of waveform_generator_w_transposed_w_analog_subsystem10 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(32 downto 0);
  signal \addsub.s\: std_logic_vector(33 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(33 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 33,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 34,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_6aefb676aff84104",
      c_a_type => 0,
      c_a_width => 34,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 34,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 34,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 34,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000100011000"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.xlregister
    generic map (
      d_width => 34,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 34,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0000000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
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
      din => '0',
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
  sl2v_2: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;
