vlib work
vmap work work
vcom -explicit -work work routed.vhd
vcom -93 -explicit -work work demo_tb.vhd
 
vsim -t ps -sdfmax /DUT=routed.sdf work.testbench
do wave.do
run -all
