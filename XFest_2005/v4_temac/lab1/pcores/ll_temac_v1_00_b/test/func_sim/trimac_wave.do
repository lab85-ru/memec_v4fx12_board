onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RX_DATA
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RX_DATA_VALID
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RXF_DATA
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RXF_DATA_VALID
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RXF_SOF
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RXF_REM_ENC
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/DATA_EOF
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/CSUM_DATA
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/CSUM_EN
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/RESET
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/capture_en_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/capture_en
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/rx_data_valid_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/rxf_data_valid_ns
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/data_byte_counter
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/data_byte_counter_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/csum_valid_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/csum_data_valid
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_capture_i/done_at_full_word
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_DATA
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_DATA_VALID
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_GOOD_FRAME
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_BAD_FRAME
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_STATISTICS_VECTOR
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_STATISTICS_VALID
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_DATA
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_SOF
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_REM_ENC
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_EOF
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_WREN
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_ALMOST_FULL
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RXF_FULL
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/CSUM
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/GOOD_FRAME
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/BAD_FRAME
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/FLOW_CONTROL_FRAME
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/VLAN_FRAME
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/FCS_ERROR
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/TRUNCATED
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/STAT_WREN
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/STAT_FULL
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/RESET
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/data_eof
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/csum_data
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/csum_en
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/stat_vector_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/stat_vld
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rxf_almost_full_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rxf_full_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/stat_full_r
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/state
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/next_state
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_valid_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_valid_negedge
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_data_valid_posedge
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/ns_truncated
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rxf_data_valid
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/csum_vld
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/rx_gmac_periph_i/rx_gmac_if_i/rx_csum16_reset
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GTX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_COL
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_CRS
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/GMII_TXD
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_TX_EN
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_TX_ER
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_TX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/MII_TX_CLK
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/GMII_RXD
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_RX_DV
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_RX_ER
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/GMII_RX_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostmiimrdy
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/rxcoreclk
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/phyemacrxdv
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/phyemacrxer
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclienttxretransmit
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacphymclkout
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/reset
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclientrxgoodframe
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclientrxdvld
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostmiimsel
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/phyemacmdin
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacphytxen
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacphytxer
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/phyemaccol
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/corehassgmii
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/clientemacpausereq
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostreq
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/phyemaccrs
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclientrxbadframe
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclienttxcollision
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/rxgmiimiiclk
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/txgmiimiiclk
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclientrxstatsvld
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/speedis100
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclienttxstatsvld
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacphymdout
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/speedis10100
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/clientemactxdvld
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/txcoreclk
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclienttxack
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/clientemactxunderrun
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacphymdtri
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostclk
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclientrxd
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/clientemactxifgdelay
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclientrxstats
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostwrdata
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacclienttxstats
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/clientemacpauseval
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostaddr
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/emacphytxd
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/clientemactxd
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/phyemacrxd
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostrddata
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/tieemacunicastaddr
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostopcode
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {135631 ps} 0}
WaveRestoreZoom {0 ps} {1512806 ps}
configure wave -namecolwidth 357
configure wave -valuecolwidth 87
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
