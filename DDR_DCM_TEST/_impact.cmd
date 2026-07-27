setMode -bs
setCable -port auto
identify
identifyMPM
setAttribute -position 2 -attr configFileName -value "implementation/download.bit"
program -p 2 
quit
