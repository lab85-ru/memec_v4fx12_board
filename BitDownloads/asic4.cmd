setMode -bscan
setCable -p auto
identify
assignfile -p 2 -file asic4.bit
program -p 2
quit
