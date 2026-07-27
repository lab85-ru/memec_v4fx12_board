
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
entity waveform_generator_w_transposed_w_analog_waveform_storage_rom is
  generic (
    core_name0: string := "";
    latency: integer := 1;
    c_sinit_value: string := "0000";
                -- synopsys translate_off
    c_mem_init_file: string := "null.mif";
                -- synopsys translate_on
                c_has_sinit: integer := 0;
    uid: integer := 0;
    c_width: integer := 12;
    c_address_width: integer := 4;
    c_depth: integer := 4;
    c_pipe_stages: integer := 0
  );
  port (
    addr: in std_logic_vector(c_address_width - 1 downto 0);
    en: in std_logic_vector(0 downto 0);
    rst: in std_logic_vector(0 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    data: out std_logic_vector(c_width - 1 downto 0)
  );
end waveform_generator_w_transposed_w_analog_waveform_storage_rom;
architecture behavior of waveform_generator_w_transposed_w_analog_waveform_storage_rom is
  component synth_reg
    generic (
      width: integer;
      latency: integer
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;
  signal core_addr: std_logic_vector(c_address_width - 1 downto 0);
  signal core_data_out: std_logic_vector(c_width - 1 downto 0);
  signal core_ce, sinit: std_logic;
  component single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95
    port (
                              addr: in std_logic_vector(c_address_width - 1 downto 0);
      clk: in std_logic;
      en: in std_logic;
      dout: out std_logic_vector(c_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95:
    component is true;
  attribute fpga_dont_touch of single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95:
    component is "true";
  attribute box_type of single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95:
    component  is "black_box";
begin
  core_addr <= addr;
  core_ce <= ce and en(0);
        assign_sinit: if (c_has_sinit = 1) generate
        begin
                sinit <= (rst(0) or clr) and core_ce;
        end generate;
  comp0: if (not simulating and
             (core_name0 = "single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95")) generate
    core_instance0: single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95
      port map (
        addr => core_addr,
        clk => clk,
        en => core_ce,
        dout => core_data_out
                        );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95")) generate
    core_instance1: entity XilinxCoreLib.blkmemsp_v6_1(behavioral)
      generic map (
        c_has_en => 1,
        c_has_din => 0,
        c_has_limit_data_pitch => 0,
        c_has_sinit => c_has_sinit,
        c_limit_data_pitch => 8,
        c_width => c_width,
        c_sinit_value => c_sinit_value,
        c_addr_width => c_address_width,
        c_has_rfd => 0,
        c_has_we => 0,
        c_depth => c_depth,
        c_write_mode => 0,
        c_pipe_stages => c_pipe_stages,
        c_has_nd => 0,
        c_default_data => "0000",
        c_has_default_data => 0,
        c_mem_init_file => c_mem_init_file,
        c_reg_inputs => 0,
        c_enable_rlocs => 0,
        c_has_rdy => 0
      )
      port map (
        addr => core_addr,
        clk => clk,
        en => core_ce,
        dout => core_data_out
      );
  end generate;
-- synopsys translate_on
  latency_test: if (latency > 1) generate
    reg: synth_reg
      generic map (
        width => c_width,
        latency => latency - 1
      )
      port map (
        i => core_data_out,
        ce => core_ce,
        clr => clr,
        clk => clk,
        o => data
      );
  end generate;
  latency_1: if (latency <= 1) generate
    data <= core_data_out;
  end generate;
end  behavior;
