setMode -bs
setCable -port auto
identify
identifyMPM
setAttribute -position 2 -attr configFileName -value "asic4.bit"
program -p 2 -v 
