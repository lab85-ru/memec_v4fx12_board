setMode -bscan
setCable -p auto
identify
assignfile -p 1 -file memec_prom.mcs
program -p 1 -e -v
quit
