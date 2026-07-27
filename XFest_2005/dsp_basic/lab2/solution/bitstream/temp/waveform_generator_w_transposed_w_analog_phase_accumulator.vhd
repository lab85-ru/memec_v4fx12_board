
-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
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
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
-- synopsys translate_off
library XilinxCoreLib;
-- synopsys translate_on
use IEEE.std_logic_1164.all;
use work.conv_pkg.all;
entity waveform_generator_w_transposed_w_analog_phase_accumulator is
  generic (
    core_name0: string := "";
    b_width: integer := 8;
    b_bin_pt: integer := 2;
    b_arith: integer := xlUnsigned;
    q_width: integer := 18;
    q_bin_pt: integer := 4;
    q_arith: integer := xlSigned;
    en_arith: integer := xlUnsigned;
    en_bin_pt: integer := 0;
    en_width: integer := 1;
    rst_arith: integer := xlUnsigned;
    rst_bin_pt: integer := 0;
    rst_width: integer := 1;
    c_b_width: integer := 8;
    c_b_type: integer := 1;
    c_out_width: integer := 16;
    c_add_mode: integer := 0;
    c_scale: integer := 0;
    c_high_bit: integer := 15;
    c_saturate: integer := 1;
    c_has_sclr: integer := 1;
    c_has_bypass: integer := 0;
    c_enable_rlocs: integer := 1;
    latency: integer := 1
  );
  port (
    b: in std_logic_vector(b_width - 1 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    en: in std_logic_vector(en_width - 1 downto 0);
    rst: in std_logic_vector(rst_width - 1 downto 0);
    q: out std_logic_vector(q_width - 1 downto 0)
  );
end waveform_generator_w_transposed_w_analog_phase_accumulator;
architecture behavior of waveform_generator_w_transposed_w_analog_phase_accumulator is
  -- synopsys translate_off
  signal real_b, real_q : real;
   -- synopsys translate_on
  signal internal_ce : std_logic;
  signal sclr : std_logic;
  component accumulator_spartan3_7_0_2c941b68774eb9ea
    port (
      b: in std_logic_vector(b_width - 1 downto 0);
      q: out std_logic_vector(c_out_width - 1 downto 0);
      clk: in std_logic;
      ce: in std_logic;
      sclr: in std_logic
    );
  end component;
  attribute syn_black_box of accumulator_spartan3_7_0_2c941b68774eb9ea:
    component is true;
  attribute fpga_dont_touch of accumulator_spartan3_7_0_2c941b68774eb9ea:
    component is "true";
  attribute box_type of accumulator_spartan3_7_0_2c941b68774eb9ea:
    component  is "black_box";
-- synopsys translate_off
  constant zeroVec: std_logic_vector(c_out_width - 1 downto 0) :=
    (others => '0');
  constant zeroStr : string(1 to c_out_width) :=
    std_logic_vector_to_bin_string(zeroVec);
-- synopsys translate_on
begin
  internal_ce <= ce and en(0);
  sclr <= (clr or rst(0)) and ce;
  comp0: if (not simulating and
             (core_name0 = "accumulator_spartan3_7_0_2c941b68774eb9ea")) generate
    core_instance0: accumulator_spartan3_7_0_2c941b68774eb9ea
      port map (
        b => b,
        clk => clk,
        ce => internal_ce,
        sclr => sclr,
        q => q
      );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "accumulator_spartan3_7_0_2c941b68774eb9ea")) generate
    core_instance1: entity XilinxCoreLib.c_accum_v7_0(behavioral)
      generic map (
        c_sinit_val => zeroStr,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => 0,
        c_scale => c_scale,
        c_has_sinit => 0,
        c_has_c_in => 0,
        c_has_b_out => 0,
        c_ainit_val => zeroStr,
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => 0,
        c_bypass_enable => 0,
        c_has_ovfl => 0,
        c_has_s => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_has_q_c_out => 0,
        c_pipe_stages => 0,
        c_b_value => "0000",
        c_out_width => c_out_width,
        c_has_q_b_out => 0,
        c_has_b_in => 0,
        c_b_constant => 0,
        c_has_ce => 1,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_saturate => c_saturate,
        c_has_bypass => c_has_bypass,
        c_has_aclr => 0,
        c_high_bit => c_high_bit,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        b => b,
        clk => clk,
        ce => internal_ce,
        sclr => sclr,
        q => q
      );
  end generate;
-- synopsys translate_on
end  behavior;
