onerror {resume}
quietly WaveActivateNextPane {} 0
quietly virtual function -install /testbench -env /testbench { (/testbench/gpio_in[29] & /testbench/gpio_in[30] & /testbench/gpio_in[31])} PushButtons
quietly virtual signal -install /testbench { /testbench/gpio_out[16:19]} LEDs
quietly virtual signal -install /testbench {/testbench/gpio_out[20]  } Sound001
quietly virtual signal -install /testbench { /testbench/gpio_out[22:31]} LCD
quietly virtual signal -install /testbench { /testbench/gpio_out[22:23]} LCD_Control
quietly virtual signal -install /testbench { /testbench/gpio_out[24:31]} LCD_Data
add wave -noupdate -divider {New Divider}
add wave -noupdate -format Literal /testbench/PushButtons
add wave -noupdate -format Literal /testbench/LEDs
add wave -noupdate -format Logic /testbench/Sound001
add wave -noupdate -format Literal -radix hexadecimal /testbench/LCD
add wave -noupdate -format Literal /testbench/LCD_Control
add wave -noupdate -format Literal -radix ascii /testbench/LCD_Data
add wave -noupdate -divider {New Divider}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/ADDRA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/DIA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_1\/DIA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_2\/DIA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_3\/DIA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/DOA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_1\/DOA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_2\/DOA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_3\/DOA}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/ENA}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/CLKA}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/WEA}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/SSRA}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/DOB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_1\/DOB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_2\/DOB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_3\/DOB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/ADDRB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/DIB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_1\/DIB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_2\/DIB}
add wave -noupdate -format Literal -radix hexadecimal {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_3\/DIB}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/ENB}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/CLKB}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/WEB}
add wave -noupdate -format Logic {/testbench/uut/uc_4i_4d/\dsocm_bram/bram_block_0_i/ramb16_s9_s9_0\/SSRB}
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {16081745 ps}
WaveRestoreZoom {0 ps} {65201275 ps}
configure wave -namecolwidth 149
configure wave -valuecolwidth 101
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
