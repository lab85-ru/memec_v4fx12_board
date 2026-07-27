
#Begin clock constraint
define_clock -name {b:TX_EMAC_PERIPH|TX_CLK} -period 2.468 -clockgroup Autoconstr_clkgroup_1 -rise 0.000 -fall 1.234 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {b:TX_EMAC_PERIPH|SYS_CLK} -period 4.417 -clockgroup Autoconstr_clkgroup_0 -rise 0.000 -fall 2.209 -route 0.000 
#End clock constraint
