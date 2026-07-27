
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
use IEEE.std_logic_arith.all;
use work.conv_pkg.all;
entity waveform_generator_w_transposed_w_analog_mult is
  generic (
    core_name0: string := "";
    a_width: integer := 4;
    a_bin_pt: integer := 2;
    a_arith: integer := xlSigned;
    b_width: integer := 4;
    b_bin_pt: integer := 1;
    b_arith: integer := xlSigned;
    p_width: integer := 8;
    p_bin_pt: integer := 2;
    p_arith: integer := xlSigned;
    rst_width: integer := 1;
    rst_bin_pt: integer := 0;
    rst_arith: integer := xlUnsigned;
    en_width: integer := 1;
    en_bin_pt: integer := 0;
    en_arith: integer := xlUnsigned;
    latency: integer := 1;
    quantization: integer := xlTruncate;
    overflow: integer := xlWrap;
    extra_registers: integer := 0;
    c_a_width: integer := 7;
    c_b_width: integer := 7;
    c_type: integer := 0;
    c_a_type: integer := 0;
    c_b_type: integer := 0;
    c_pipelined: integer := 1;
    bram_addr_width: integer := 8;
    c_baat: integer := 4;
    c_mult_type: integer := 0;
    c_use_luts: integer := 1;
    c_has_q: integer := 1;
    c_has_nd: integer := 0;
    c_has_o: integer := 0;
    c_has_ce: integer := 1;
    oversample: integer := 1;
    multsign: integer := xlSigned;
    c_enable_rlocs: integer := 1;
    c_reg_inputs: integer := 0;
    c_output_hold: integer := 0;
    c_output_width: integer := 16
  );
  port (
    a: in std_logic_vector(a_width - 1 downto 0);
    b: in std_logic_vector(b_width - 1 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    core_ce: in std_logic := '0';
    core_clr: in std_logic := '0';
    core_clk: in std_logic := '0';
    rst: in std_logic_vector(rst_width - 1 downto 0);
    en: in std_logic_vector(en_width - 1 downto 0);
    p: out std_logic_vector(p_width - 1 downto 0)
  );
end waveform_generator_w_transposed_w_analog_mult;
architecture behavior of waveform_generator_w_transposed_w_analog_mult is
  component synth_reg
    generic (
      width: integer := 16;
      latency: integer := 5
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;
  component multiplier_spartan3_7_0_5939b28e5fa10f32
    port (
      b: in std_logic_vector(c_b_width - 1 downto 0);
      o: out std_logic_vector(c_output_width - 1 downto 0);
      clk: in std_logic;
      ce: in std_logic;
      sclr: in std_logic;
      a: in std_logic_vector(c_a_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of multiplier_spartan3_7_0_5939b28e5fa10f32:
    component is true;
  attribute fpga_dont_touch of multiplier_spartan3_7_0_5939b28e5fa10f32:
    component is "true";
  attribute box_type of multiplier_spartan3_7_0_5939b28e5fa10f32:
    component  is "black_box";
  signal tmp_a: std_logic_vector(c_a_width - 1 downto 0);
  signal conv_a: std_logic_vector(c_a_width - 1 downto 0);
  signal tmp_b: std_logic_vector(c_b_width - 1 downto 0);
  signal conv_b: std_logic_vector(c_b_width - 1 downto 0);
  signal tmp_p: std_logic_vector(c_output_width - 1 downto 0);
  signal conv_p: std_logic_vector(p_width - 1 downto 0);
  -- synopsys translate_off
  signal real_a, real_b, real_p: real;
  -- synopsys translate_on
  signal rfd: std_logic;
  signal rdy: std_logic;
  signal nd: std_logic;
  signal internal_ce: std_logic;
  signal internal_clr: std_logic;
  signal internal_core_ce: std_logic;
begin
-- synopsys translate_off
-- synopsys translate_on
  internal_ce <= ce and en(0);
  internal_core_ce <= core_ce and en(0);
  internal_clr <= (clr or rst(0)) and ce;
  nd <= internal_ce;
  input_process:  process (a,b)
  begin
    tmp_a <= zero_ext(a, c_a_width);
    tmp_b <= zero_ext(b, c_b_width);
  end process;
  output_process: process (tmp_p)
  begin
    conv_p <= convert_type(tmp_p, c_output_width, a_bin_pt+b_bin_pt, multsign,
                           p_width, p_bin_pt, p_arith, quantization, overflow);
  end process;
  comp0: if (not simulating and
             (core_name0 = "multiplier_spartan3_7_0_5939b28e5fa10f32")) generate
    core_instance0: multiplier_spartan3_7_0_5939b28e5fa10f32
      port map (
        a => tmp_a,
        clk => clk,
        ce => internal_ce,
        sclr => internal_clr,
        o => tmp_p,
        b => tmp_b
      );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "multiplier_spartan3_7_0_5939b28e5fa10f32")) generate
    core_instance1: entity XilinxCoreLib.mult_gen_v7_0(behavioral)
      generic map (
        c_v2_speed => 1,
        c_baat => c_baat,
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_mult_type => c_mult_type,
        c_b_type => c_b_type,
        c_use_luts => c_use_luts,
        c_b_width => c_b_width,
        c_stack_adders => 1,
        c_has_rfd => c_has_nd,
        c_has_q => c_has_q,
        c_has_load_done => 0,
        c_has_o => c_has_o,
        c_has_a_signed => 0,
        c_has_b => 1,
        c_has_sclr => c_has_q,
        c_mem_init_prefix => "mem",
        c_b_value => "1",
        c_has_loadb => 0,
        c_mem_type => 0,
        c_out_width => c_output_width,
        c_a_width =>c_a_width,
        c_b_constant => 0,
        c_reg_a_b_inputs => c_reg_inputs,
        c_has_nd => c_has_nd,
        c_output_hold => c_output_hold,
        c_has_ce => c_has_ce,
        c_has_swapb => 0,
        c_has_aclr => 0,
        c_sqm_type => 0,
        c_pipeline => c_pipelined,
        bram_addr_width => bram_addr_width,
        c_enable_rlocs => c_enable_rlocs,
        c_has_rdy => c_has_nd
      )
      port map (
        a => tmp_a,
        clk => clk,
        ce => internal_ce,
        sclr => internal_clr,
        o => tmp_p,
        b => tmp_b
      );
  end generate;
-- synopsys translate_on
  latency_gt_0: if (extra_registers > 0) generate
    reg: synth_reg
      generic map (
        width => p_width,
        latency => extra_registers
      )
      port map (
        i => conv_p,
        ce => internal_ce,
        clr => internal_clr,
        clk => clk,
        o => p
      );
  end generate;
  latency_eq_0: if (latency = 0) or (extra_registers = 0) generate
    p <= conv_p;
  end generate;
end architecture behavior;
