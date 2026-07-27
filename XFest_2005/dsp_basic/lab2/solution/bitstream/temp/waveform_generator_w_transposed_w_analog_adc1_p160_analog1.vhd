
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

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/ADC1 P160 Analog1"

entity waveform_generator_w_transposed_w_analog_adc1_p160_analog1 is
  port (
    ce_2_sg: in std_logic;
    ce_sg: in std_logic;
    clk_2_sg: in std_logic;
    clk_sg: in std_logic;
    p160_adc1_data: in std_logic_vector(11 downto 0);
    digital: out std_logic_vector(11 downto 0);
    p160_adc1_clk: out std_logic;
    p160_adc1_fssel: out std_logic;
    p160_adc1_oen: out std_logic;
    p160_adc1_refsel: out std_logic
  );
end waveform_generator_w_transposed_w_analog_adc1_p160_analog1;

architecture structural of waveform_generator_w_transposed_w_analog_adc1_p160_analog1 is
  signal \.ce_2_sg\: std_logic;
  signal \.ce_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.clk_sg\: std_logic;
  signal \.p160_adc1_data\: std_logic_vector(11 downto 0);
  signal \concat.dout\: std_logic_vector(11 downto 0);
  signal \constant1.dout\: std_logic_vector(0 downto 0);
  signal \constant2.dout\: std_logic_vector(0 downto 0);
  signal \constant4.dout\: std_logic_vector(0 downto 0);
  signal \convert.dout\: std_logic_vector(0 downto 0);
  signal \inverter.dout\: std_logic_vector(0 downto 0);
  signal \inverter1.dout\: std_logic_vector(0 downto 0);
  signal \lsbits.dout\: std_logic_vector(10 downto 0);
  signal \msbit.dout\: std_logic_vector(0 downto 0);
  signal \register.q\: std_logic_vector(11 downto 0);
  signal \register1.q\: std_logic_vector(0 downto 0);
  signal \reinterpret.dout\: std_logic_vector(11 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_5.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_6.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_7.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_8.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_9.dout\: std_logic_vector(0 downto 0);
  signal \v2sl.dout\: std_logic;
  signal \v2sl_0.dout\: std_logic;
  signal \v2sl_1.dout\: std_logic;
  signal \v2sl_2.dout\: std_logic;
  signal \v2sl_3.dout\: std_logic;
  signal \v2sl_4.dout\: std_logic;
  signal \v2sl_5.dout\: std_logic;
  signal \v2sl_6.dout\: std_logic;

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.ce_sg\ <= ce_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.clk_sg\ <= clk_sg;
  \.p160_adc1_data\ <= p160_adc1_data;
  digital <= \reinterpret.dout\;
  p160_adc1_clk <= \v2sl_2.dout\;
  p160_adc1_fssel <= \v2sl_1.dout\;
  p160_adc1_oen <= \v2sl_0.dout\;
  p160_adc1_refsel <= \v2sl.dout\;

  concat: entity work.waveform_generator_w_transposed_w_analog_concat
    generic map (
      din0_width => 1,
      din0_arith => xlUnsigned,
      din0_bin_pt => 0,
      din1_width => 11,
      din1_arith => xlUnsigned,
      din1_bin_pt => 0,
      dout_width => 12,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din0 => \sl2v.dout\,
      din1 => \lsbits.dout\,
      dout => \concat.dout\
    );
  constant1: entity work.xlconstant
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"0"
    )
    port map (
      dout => \constant1.dout\
    );
  constant2: entity work.xlconstant
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"0"
    )
    port map (
      dout => \constant2.dout\
    );
  constant4: entity work.xlconstant
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"0"
    )
    port map (
      dout => \constant4.dout\
    );
  convert: entity work.xlconvert
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      bool_conversion => 0,
      latency => 0,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \sl2v_0.dout\,
      dout => \convert.dout\
    );
  inverter: entity work.xlinv
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      latency => 0
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \sl2v_1.dout\,
      en => \sl2v_2.dout\,
      dout => \inverter.dout\
    );
  inverter1: entity work.xlinv
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      latency => 0
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \sl2v_3.dout\,
      en => \sl2v_4.dout\,
      dout => \inverter1.dout\
    );
  lsbits: entity work.xlslice
    generic map (
      din_width => 12,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 11,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      new_lsb => 0,
      new_msb => 10
    )
    port map (
      din => \register.q\,
      dout => \lsbits.dout\
    );
  msbit: entity work.xlslice
    generic map (
      din_width => 12,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      new_lsb => 11,
      new_msb => 11
    )
    port map (
      din => \register.q\,
      dout => \msbit.dout\
    );
  register1: entity work.xlregister
    generic map (
      d_width => 1,
      d_arith => xlUnsigned,
      d_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 1,
      q_arith => xlUnsigned,
      q_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0"
    )
    port map (
      ce => \.ce_sg\,
      clk => \.clk_sg\,
      clr => '0',
      d => \sl2v_7.dout\,
      en => \sl2v_8.dout\,
      rst => \sl2v_9.dout\,
      q => \register1.q\
    );
  register_x_0: entity work.xlregister
    generic map (
      d_width => 12,
      d_arith => xlUnsigned,
      d_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 12,
      q_arith => xlUnsigned,
      q_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \.p160_adc1_data\,
      en => \sl2v_5.dout\,
      rst => \sl2v_6.dout\,
      q => \register.q\
    );
  reinterpret: entity work.xlcast
    generic map (
      din_width => 12,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 12
    )
    port map (
      din => \concat.dout\,
      dout => \reinterpret.dout\
    );
  sl2v: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_3.dout\,
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_4.dout\,
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_6.dout\,
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_5.dout\,
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_4.dout\
    );
  sl2v_5: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_5.dout\
    );
  sl2v_6: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_6.dout\
    );
  sl2v_7: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_2.dout\,
      dout => \sl2v_7.dout\
    );
  sl2v_8: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_8.dout\
    );
  sl2v_9: entity work.xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_9.dout\
    );
  v2sl: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \constant1.dout\,
      dout => \v2sl.dout\
    );
  v2sl_0: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \constant2.dout\,
      dout => \v2sl_0.dout\
    );
  v2sl_1: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \constant4.dout\,
      dout => \v2sl_1.dout\
    );
  v2sl_2: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \convert.dout\,
      dout => \v2sl_2.dout\
    );
  v2sl_3: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \inverter.dout\,
      dout => \v2sl_3.dout\
    );
  v2sl_4: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \inverter1.dout\,
      dout => \v2sl_4.dout\
    );
  v2sl_5: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \register1.q\,
      dout => \v2sl_5.dout\
    );
  v2sl_6: entity work.xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \msbit.dout\,
      dout => \v2sl_6.dout\
    );
end structural;
