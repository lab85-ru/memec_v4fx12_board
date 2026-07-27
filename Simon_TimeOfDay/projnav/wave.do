onerror {resume}
quietly WaveActivateNextPane {} 0
quietly virtual signal -install /testbench { /testbench/gpio_in(29 to 31)} PushButtons
quietly virtual signal -install /testbench { /testbench/gpio_out(16 to 19)} LEDs
quietly virtual signal -install /testbench {/testbench/gpio_out(20)  } Sound001
quietly virtual signal -install /testbench { /testbench/gpio_out(22 to 31)} LCD
quietly virtual signal -install /testbench { /testbench/gpio_out(22 to 23)} LCD_Control
quietly virtual signal -install /testbench { /testbench/gpio_out(24 to 31)} LCD_Data
add wave -noupdate -divider {LCD, LED, and PB Signals}
add wave -noupdate -format Literal /testbench/PushButtons
add wave -noupdate -format Literal /testbench/LEDs
add wave -noupdate -format Logic /testbench/Sound001
add wave -noupdate -format Literal -radix hexadecimal /testbench/LCD
add wave -noupdate -format Literal /testbench/LCD_Control
add wave -noupdate -format Literal -radix ascii /testbench/LCD_Data
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {16081745 ps} 0}
WaveRestoreZoom {0 ps} {186505973 ps}
configure wave -namecolwidth 212
configure wave -valuecolwidth 38
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
