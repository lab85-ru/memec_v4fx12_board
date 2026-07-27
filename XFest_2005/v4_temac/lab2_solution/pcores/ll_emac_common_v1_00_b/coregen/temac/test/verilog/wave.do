view structure																												
view signals																												
view wave																										     
																															     
onerror {resume}																											     
quietly WaveActivateNextPane {} 0																							     
add wave -noupdate -divider {System Signals}
add wave -noupdate -format Logic /testbench/reset
add wave -noupdate -format Logic /testbench/gtx_clk
add wave -noupdate -divider {Tx Client Interface}
add wave -noupdate -format Logic /testbench/dut/tx_clk_int
add wave -noupdate -format Logic /testbench/dut/tx_ack_int
add wave -noupdate -format Logic -hex /testbench/dut/tx_data_valid_int
add wave -noupdate -format Literal -hex /testbench/dut/tx_data_int
add wave -noupdate -format Literal -hex /testbench/tx_ifg_delay
add wave -noupdate -divider {Tx Statistics Vector}
add wave -noupdate -format Literal -binary /testbench/tx_statistics_vector
add wave -noupdate -format Logic /testbench/tx_statistics_valid
add wave -noupdate -divider {Rx Client Interface}
add wave -noupdate -format Logic /testbench/dut/rx_clk_int
add wave -noupdate -format Logic /testbench/dut/rx_data_valid_int
add wave -noupdate -format Literal -hex /testbench/dut/rx_data_int
add wave -noupdate -format Logic /testbench/dut/rx_good_frame_int
add wave -noupdate -format Logic /testbench/dut/rx_bad_frame_int
add wave -noupdate -divider {Rx Statistics Vector}
add wave -noupdate -format Literal -binary /testbench/rx_statistics_vector
add wave -noupdate -format Logic /testbench/rx_statistics_valid
add wave -noupdate -divider {Flow Control}
add wave -noupdate -format Literal -hex /testbench/pause_val
add wave -noupdate -format Logic /testbench/pause_req
add wave -noupdate -divider {Tx GMII/MII Interface}
add wave -noupdate -format Logic /testbench/gmii_tx_clk
add wave -noupdate -format Logic /testbench/gmii_tx_en
add wave -noupdate -format Logic /testbench/gmii_tx_er
add wave -noupdate -format Literal -hex /testbench/gmii_txd
add wave -noupdate -divider {Rx GMII/MII Interface}
add wave -noupdate -format Logic /testbench/gmii_rx_clk
add wave -noupdate -format Logic /testbench/gmii_rx_dv
add wave -noupdate -format Logic /testbench/gmii_rx_er
add wave -noupdate -format Literal -hex /testbench/gmii_rxd
add wave -noupdate -divider {MDIO Interface}
add wave -noupdate -format Logic /testbench/mdc
add wave -noupdate -format Logic /testbench/mdio_in
add wave -noupdate -format Logic /testbench/mdio_out
add wave -noupdate -format Logic /testbench/mdio_tri
add wave -noupdate -divider {Management Interface}
add wave -noupdate -format Logic /testbench/host_clk
add wave -noupdate -format Literal -binary /testbench/host_opcode
add wave -noupdate -format Literal -hex /testbench/host_addr
add wave -noupdate -format Literal -hex /testbench/host_wr_data
add wave -noupdate -format Literal -hex /testbench/host_rd_data
add wave -noupdate -format Logic /testbench/host_miim_sel
add wave -noupdate -format Logic /testbench/host_req
add wave -noupdate -format Logic /testbench/host_miim_rdy
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
WaveRestoreZoom {0 ps} {4310754 ps}
