##############################################################################
#
# $Revision$
# $Date$
#
##############################################################################
# Makefile - LocalLink Tri-mode EMAC Peripheral Standalone Simulation Makefile
##############################################################################
#
# $xilinx_legal_disclaimer
#
##############################################################################
# Filename: Makefile
#
# Description:
#  Helps compile and run simulation.
#
##############################################################################
# Structure:
#
#
##############################################################################
# Author:      CJB
# History:
#
##############################################################################

MODELSIM_EXEC = modelsim -v 6.0

help:
	@echo ""
	@echo "*** Warning: SmartModel/SWIFT required.  See Answer Record 14019 at "
	@echo "             http://support.xilinx.com"
	@echo ""
	@echo "make compile   : Compiles ll_gmac_periph and simulation source"
	@echo "make func_sim  : Launch vsim and load simulation"
	@echo "make clean     : Remove all auto-generated files"
	@echo ""

.PHONY: help compile func_sim

compile: 
	@rm -rf work

ifndef XILINX
	$(error XILINX environment variable not set)
endif

	$(MODELSIM_EXEC) vsim -c -l compile.log < compile.do

func_sim: compile
	@echo ""
	@echo "*** Warning: SmartModel/SWIFT required.  See Answer Record 14019 at "
	@echo "             http://support.xilinx.com"
	@echo ""

ifndef LMC_HOME
	$(error LMC_HOME environment variable not set. See Answer Record 14019)
endif

	$(MODELSIM_EXEC) vsim testbench glbl

clean:
	@rm -rf *log work transcript vsim.*

