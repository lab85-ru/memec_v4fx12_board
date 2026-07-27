onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /testbench/sys_clk
add wave -noupdate -format Logic -radix hexadecimal /testbench/gtx_clk
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmii_tx_clk
add wave -noupdate -format Logic -radix hexadecimal /testbench/refclk
add wave -noupdate -format Logic -radix hexadecimal /testbench/reset
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmii_stim_complete
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmii_stim_en
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_stim_complete
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_stim_en
add wave -noupdate -format Logic -radix hexadecimal /testbench/all_done
add wave -noupdate -format Logic -radix hexadecimal /testbench/pcs_done
add wave -noupdate -format Logic -radix hexadecimal /testbench/rx_ll_done
add wave -noupdate -format Literal -radix hexadecimal /testbench/rx_ll_counter
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/TX_DATA
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/TX_REM
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TX_SRC_RDY_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TX_DST_RDY_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TX_SOF_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TX_SOP_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TX_EOP_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TX_EOF_N
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/RX_DATA
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/RX_REM
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RX_SRC_RDY_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RX_DST_RDY_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RX_SOF_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RX_SOP_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RX_EOP_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RX_EOF_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/REFCLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/REFCLK2
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/BREFCLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/BREFCLK2
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/REFCLKSEL
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/USERCLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/USERCLK2
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/DCM_LOCKED
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TXP
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/TXN
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RXP
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RXN
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GTX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_COL
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_CRS
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/GMII_TXD
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_TX_EN
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_TX_ER
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_TX_CLK
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/GMII_RXD
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_RX_DV
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_RX_ER
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/GMII_RX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/DCR_READ
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/DCR_WRITE
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/DCR_ACK
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/DCR_RD_DBUS
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/DCR_WR_DBUS
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/DCR_ABUS
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/SYS_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/RESET
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/tx_data_i
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/tx_ifg_delay_i
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/pause_val_i
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/tx_statistics_vector_i
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/rx_data_i
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/rx_statistics_vector_i
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/dcr_wr_data
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/dcr_rd_dbus_0
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/dcr_rd_dbus_1
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/dcr_ack_0
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/dcr_ack_1
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/host_opcode
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/host_addr
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/host_wr_data
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/host_rd_data
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/xgp_rx_stats
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/xgp_rx_stats_we
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_temac_i/dcr_base_addr
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_data_valid_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_ack_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_underrun_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_collision_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_retransmit_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/pause_req_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_statistics_valid_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/tx_clk_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/rx_data_valid_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/rx_good_frame_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/rx_bad_frame_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/rx_statistics_valid_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/rx_clk_i
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/host_miim_sel
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/host_req
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_temac_i/host_miim_rdy
TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 337
configure wave -valuecolwidth 112
configure wave -justifyvalue left
configure wave -signalnamewidth 2
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
