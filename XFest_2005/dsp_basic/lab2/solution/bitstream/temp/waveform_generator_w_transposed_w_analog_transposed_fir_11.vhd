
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

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11"

entity waveform_generator_w_transposed_w_analog_transposed_fir_11 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    out2: out std_logic_vector(11 downto 0)
  );
end waveform_generator_w_transposed_w_analog_transposed_fir_11;

architecture structural of waveform_generator_w_transposed_w_analog_transposed_fir_11 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \constant.dout\: std_logic_vector(1 downto 0);
  signal \convert.dout\: std_logic_vector(11 downto 0);
  signal \subsystem.out1\: std_logic_vector(11 downto 0);
  signal \subsystem.out2\: std_logic_vector(24 downto 0);
  signal \subsystem1.out1\: std_logic_vector(11 downto 0);
  signal \subsystem1.out2\: std_logic_vector(25 downto 0);
  signal \subsystem10.out1\: std_logic_vector(11 downto 0);
  signal \subsystem10.out2\: std_logic_vector(33 downto 0);
  signal \subsystem2.out1\: std_logic_vector(11 downto 0);
  signal \subsystem2.out2\: std_logic_vector(26 downto 0);
  signal \subsystem3.out1\: std_logic_vector(11 downto 0);
  signal \subsystem3.out2\: std_logic_vector(27 downto 0);
  signal \subsystem4.out1\: std_logic_vector(11 downto 0);
  signal \subsystem4.out2\: std_logic_vector(28 downto 0);
  signal \subsystem5.out1\: std_logic_vector(11 downto 0);
  signal \subsystem5.out2\: std_logic_vector(29 downto 0);
  signal \subsystem6.out1\: std_logic_vector(11 downto 0);
  signal \subsystem6.out2\: std_logic_vector(30 downto 0);
  signal \subsystem7.out1\: std_logic_vector(11 downto 0);
  signal \subsystem7.out2\: std_logic_vector(31 downto 0);
  signal \subsystem8.out1\: std_logic_vector(11 downto 0);
  signal \subsystem8.out2\: std_logic_vector(32 downto 0);
  signal \subsystem9.out2\: std_logic_vector(34 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  out2 <= \convert.dout\;

  constant_x_0: entity work.xlconstant
    generic map (
      dout_width => 2,
      dout_arith => xlSigned,
      dout_bin_pt => 1,
      const_val => b"00"
    )
    port map (
      dout => \constant.dout\
    );
  convert: entity work.xlconvert
    generic map (
      din_width => 35,
      din_arith => xlSigned,
      din_bin_pt => 22,
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      bool_conversion => 0,
      latency => 0,
      overflow => xlSaturate,
      quantization => xlTruncate
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \subsystem9.out2\,
      dout => \convert.dout\
    );
  subsystem: entity work.waveform_generator_w_transposed_w_analog_subsystem
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \.in1\,
      in2 => \constant.dout\,
      out1 => \subsystem.out1\,
      out2 => \subsystem.out2\
    );
  subsystem1: entity work.waveform_generator_w_transposed_w_analog_subsystem1
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem.out1\,
      in2 => \subsystem.out2\,
      out1 => \subsystem1.out1\,
      out2 => \subsystem1.out2\
    );
  subsystem10: entity work.waveform_generator_w_transposed_w_analog_subsystem10
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem8.out1\,
      in2 => \subsystem8.out2\,
      out1 => \subsystem10.out1\,
      out2 => \subsystem10.out2\
    );
  subsystem2: entity work.waveform_generator_w_transposed_w_analog_subsystem2
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem1.out1\,
      in2 => \subsystem1.out2\,
      out1 => \subsystem2.out1\,
      out2 => \subsystem2.out2\
    );
  subsystem3: entity work.waveform_generator_w_transposed_w_analog_subsystem3
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem2.out1\,
      in2 => \subsystem2.out2\,
      out1 => \subsystem3.out1\,
      out2 => \subsystem3.out2\
    );
  subsystem4: entity work.waveform_generator_w_transposed_w_analog_subsystem4
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem3.out1\,
      in2 => \subsystem3.out2\,
      out1 => \subsystem4.out1\,
      out2 => \subsystem4.out2\
    );
  subsystem5: entity work.waveform_generator_w_transposed_w_analog_subsystem5
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem4.out1\,
      in2 => \subsystem4.out2\,
      out1 => \subsystem5.out1\,
      out2 => \subsystem5.out2\
    );
  subsystem6: entity work.waveform_generator_w_transposed_w_analog_subsystem6
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem5.out1\,
      in2 => \subsystem5.out2\,
      out1 => \subsystem6.out1\,
      out2 => \subsystem6.out2\
    );
  subsystem7: entity work.waveform_generator_w_transposed_w_analog_subsystem7
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem6.out1\,
      in2 => \subsystem6.out2\,
      out1 => \subsystem7.out1\,
      out2 => \subsystem7.out2\
    );
  subsystem8: entity work.waveform_generator_w_transposed_w_analog_subsystem8
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem7.out1\,
      in2 => \subsystem7.out2\,
      out1 => \subsystem8.out1\,
      out2 => \subsystem8.out2\
    );
  subsystem9: entity work.waveform_generator_w_transposed_w_analog_subsystem9
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem10.out1\,
      in2 => \subsystem10.out2\,
      out2 => \subsystem9.out2\
    );
end structural;
