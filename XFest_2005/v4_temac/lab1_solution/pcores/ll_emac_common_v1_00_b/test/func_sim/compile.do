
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
      ../../../ll_gemac_v1_00_b/test/hdl/verilog/ll_stim.v \
      ../../../ll_gemac_v1_00_b/test/hdl/verilog/ll_record.v \
      ../../hdl/verilog/ll_dst_if.v \
      ../hdl/verilog/tb_ll_dst_if.v
