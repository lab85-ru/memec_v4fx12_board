
# Determine platform (only Solaris and Windows NT supported)
if { $tcl_platform(os) == "SunOS" } then {
    set platform_dir "sol"
} else {
    set platform_dir "nt"
}

vlib work
vmap simprims_ver work
vmap unisims_ver work

vlog -work work +libext+.vmd+.v \
      -y \$XILINX/verilog/src/XilinxCoreLib \
      -y \$XILINX/verilog/src/unisims \
      -y \$XILINX/verilog/src/simprims \
      \$XILINX/verilog/src/glbl.v \
      \$XILINX/smartmodel/${platform_dir}/wrappers/mtiverilog/GT_SWIFT.v \
      \$XILINX/smartmodel/${platform_dir}/wrappers/mtiverilog/GT_SWIFT_BIT.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/csum16.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/shifter.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/ll_src_if.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/rx_fifo.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/rx_status_fifo.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/rx_data_capture.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/rx_dmac_if.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/rx_emac_if.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/rx_emac_periph.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_fifo.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_csum_fifo.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/ll_dst_if.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_csum_control.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_csum_gen.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_descriptor_capture.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_dmac_if.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_ctrl.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_emac_if.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/tx_emac_periph.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/opb_host.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/hostInterface.v \
      ../../../ll_emac_common_v1_00_b/hdl/verilog/periph_dcr_if.v \
      ../../hdl/verilog/clk_half.v \
      ../../hdl/verilog/tx_clk_gen.v \
      ../../hdl/verilog/rx_clk_gen.v \
      ../../hdl/verilog/clk_gen.v \
      ../../hdl/verilog/trimac.v \
      ../../hdl/verilog/ll_temac.v \
      ../hdl/verilog/gmii_record.v \
      ../hdl/verilog/ll_stim.v \
      ../hdl/verilog/ll_record.v \
      ../hdl/verilog/gmii_stim.v \
      ../hdl/verilog/pcspma.v \
      ../hdl/verilog/tb_ll_temac.v
