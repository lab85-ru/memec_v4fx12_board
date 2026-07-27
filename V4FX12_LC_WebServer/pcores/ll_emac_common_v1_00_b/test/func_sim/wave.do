onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/HEADER_VLD
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/PAYLOAD_VLD
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/FOOTER_VLD
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/HEADER_STATE
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/PAYLOAD_STATE
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/FOOTER_STATE
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_dst_if_REG/DOUT
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_dst_if_REG/DATA_REM_ENC
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_dst_if_REG/DATA_REM
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/DATA_SOF
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/DATA_EOF
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_dst_if_REG/DIN
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_dst_if_REG/data_r
add wave -noupdate -format Literal -radix hexadecimal /testbench/ll_dst_if_REG/REM
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/SOF_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/sof_n_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/SOP_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/sop_n_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/EOP_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/eop_n_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/EOF_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/eof_n_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/SRC_RDY_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/src_rdy_n_r
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/DST_RDY_N
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/CLK
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/RESET
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/header_envelope
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/payload_envelope
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/footer_envelope
add wave -noupdate -format Logic -radix hexadecimal /testbench/ll_dst_if_REG/DATA_RDY
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {53340694 ps} 0}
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
update
WaveRestoreZoom {236944 ps} {1113014 ps}
