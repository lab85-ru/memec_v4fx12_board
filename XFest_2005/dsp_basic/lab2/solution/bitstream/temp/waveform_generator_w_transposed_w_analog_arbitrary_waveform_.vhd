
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

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Arbitrary_Waveform_Gen"

entity waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    out1: out std_logic_vector(11 downto 0)
  );
end waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen;

architecture structural of waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \phase_accumulator.out1\: std_logic_vector(7 downto 0);
  signal \phase_increment.dout\: std_logic_vector(5 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \waveform_storage_rom.data\: std_logic_vector(11 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  out1 <= \waveform_storage_rom.data\;

  phase_accumulator: entity work.waveform_generator_w_transposed_w_analog_phase_accumulator_x_0
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \phase_increment.dout\,
      out1 => \phase_accumulator.out1\
    );
  phase_increment: entity work.xlconstant
    generic map (
      dout_width => 6,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"000001"
    )
    port map (
      dout => \phase_increment.dout\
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
  waveform_storage_rom: entity work.waveform_generator_w_transposed_w_analog_waveform_storage_rom
    generic map (
-- synopsys translate_off
      c_mem_init_file => "waveform_generator_w_transposed_w_analog_Arbitrary_Waveform_Gen_Waveform_storage_ROM.mif",
-- synopsys translate_on
      core_name0 => "single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95",
      c_address_width => 8,
      c_depth => 200,
      c_has_sinit => 0,
      c_pipe_stages => 0,
      c_sinit_value => "0",
      c_width => 12,
      latency => 1
    )
    port map (
      addr => \phase_accumulator.out1\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      data => \waveform_storage_rom.data\
    );
end structural;
