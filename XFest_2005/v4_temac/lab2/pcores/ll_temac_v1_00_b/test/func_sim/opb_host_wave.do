onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/OPB_ABus
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/OPB_BE
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/OPB_Clk
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/OPB_DBus
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/OPB_RNW
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/OPB_Rst
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/OPB_select
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/OPB_seqAddr
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/Sl_DBus
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/Sl_errAck
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/Sl_retry
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/Sl_toutSup
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/Sl_xferAck
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/SYS_CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/RESET
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostmiimrdy
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostmiimsel
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostreq
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostclk
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostwrdata
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostaddr
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostrddata
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/trimac_core/hostopcode
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/C_OPB_AWIDTH
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/C_OPB_DWIDTH
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/C_BASEADDR
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/C_HIGHADDR
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/C_AB
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_ABus
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_BE
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_Clk
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_DBus
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_RNW
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_Rst
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_select
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/OPB_seqAddr
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/Sl_DBus
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/Sl_errAck
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/Sl_retry
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/Sl_toutSup
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/Sl_xferAck
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_CLK
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_ADDR
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_OPCODE
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_WR_DATA
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_RD_DATA
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_MIIM_SEL
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_REQ
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_MIIM_RDY
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/HOST_EMAC1_SEL
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/CORE_RESET
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/host_cs
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/host_cs_1
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/host_cs_2
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/opb_ABus_reg
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/opb_DBus_reg
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/opb_RNW_reg
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/xferAck
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/xferAck_int
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/Sl_DBus_int
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/timer
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/config_read
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/config_write
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/stats_read_lsw
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/stats_read_msw
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/mdio_read
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/mdio_write
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/stats_msw_cache
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/cam_read
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/cam_read_lsw
add wave -noupdate -format Logic -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/cam_read_msw
add wave -noupdate -format Literal -radix hexadecimal /testbench/gmac_periph_i/opb_host_i/cam_msw_cache
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {319946 ps} 0}
WaveRestoreZoom {186391 ps} {465976 ps}
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
