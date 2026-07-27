TABLE OF CONTENTS
  1) Peripheral Summary
  2) Description of Generated Files
  3) Description of Used IPIC Signals
  4) Description of Top Level Generics


================================================================================
*                             1) Peripheral Summary                            *
================================================================================
Peripheral summary

  XPS project / EDK repository               : D:\Data\ppc_espw_opb_mem_controller_custom_ip
  logical library name                       : opb_lcd_controller_v1_00_a
  top name                                   : opb_lcd_controller
  version                                    : 1.00.a
  type                                       : OPB slave
  features                                   : slave attachement
                                               user s/w registers

Address Block for User Logic and IPIF Predefined Services

  User logic slave space service             : C_BASEADDR + 0x00000000
                                             : C_BASEADDR + 0x000000FF


================================================================================
*                          2) Description of Generated Files                   *
================================================================================
- HDL source file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\hdl\vhdl

  opb_lcd_controller.vhd

    This is the template file for your top level design. It configures and
    instantiates the corresponding IPIF module in the way you indicated in the
    wizard GUI and hooks it up to the user logic where the actual functionalites
    should get implemented. You are not expected to modify this template file
    except certain marked places for adding user specific generics and ports.

  user_logic.vhd

    This is the template file for your user logic module, where the actual
    functionalities should get implemented. Some sample code snippet may be
    provided for user logic s/w register read/write.


- XPS interface file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\data

  opb_lcd_controller_v2_1_0.mpd

    This Microprocessor Peripheral Description file contains information of the
    interface of your peripheral, so that other EDK tools can recognize your
    peripheral.

  opb_lcd_controller_v2_1_0.pao

    This Peripheral Analysis Order file defines the analysis order of all the HDL
    source files that are used to compile your peripheral.


- ISE project file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\devl\projnav

  opb_lcd_controller.npl

    This is the ProjNavigator project file. It sets up the needed logical
    libraries and dependent library files for you to help you develop your
    peripheral using ProjNavigator.

  opb_lcd_controller.cli

    This is the TCL command line file used to generate the .npl file.


- XST synthesis file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\devl\synthesis

  opb_lcd_controller_xst.scr

    This is the XST synthesis script file to compile your peripheral.
    Note: you may want to modify the device part option for your target.

  opb_lcd_controller_xst.prj

    This is the XST synthesis project file used by the above script file to
    compile your peripheral.


- BFM simulation project file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\devl\bfmsim

  README.txt

    This is the BFM simulation guide file.

  bfm_system.mhs

    This is the BFM simulation platform description file, read by SimGen to
    generate the BFM behavioral simulation test benches.

  bfm_system.mss

    This is an empty Microprocessor Software System file to work around XPS warning.

  bfm_sim_xps.make

    This is the custom makefile for the XPS BFM simulation project, to compile BFM
    simulation models, compile sample BFL commands and start BFM simulation.

  bfm_sim_cmd.make

    This is the makefile for command line usage purpose, to compile BFM
    simulation models, compile sample BFL commands and start BFM simulation.

  bfm_system.xmp

    This is the XPS project file for this BFM simulation project.

  scripts/run.do

    This is the ModelSim Tcl command file to load models and start simulation.

  scripts/wave.do

    This is the ModelSim wave window signal list file.

  scripts/sample.bfl

    This is the sample BFL command file to test various features in the templates.
    It must be modified together with the IP testbench for synchronization purpose.


- BFM simulation IP testbench file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\devl\bfmsim/pcores/opb_lcd_controller_tb_1_00_a

  hdl/vhdl/opb_lcd_controller_tb.vhd

    This is the peripheral IP testbench to be used in BFM or hardware simualtion.

  data/opb_lcd_controller_tb_v2_1_0.mpd

    This is Microprocessor Peripheral Description file for the peripheral IP testbench.

  data/opb_lcd_controller_tb_v2_1_0.pao

    This is Peripheral Analysis Order file for the peripheral IP testbench.


- Driver source file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\drivers\opb_lcd_controller_v1_00_a\src

  opb_lcd_controller.h

    This is the software driver header template file, which contains address offset of
    software addressable registers in your peripheral, as well as some simple register
    access macros or interrupt handler declaration.

  opb_lcd_controller.c

    This is the software driver source template file, to define all applicable driver
    functions.

  Makefile

    This is the software driver makefile to compile drivers.


- Driver interface file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\drivers\opb_lcd_controller_v1_00_a\data

  opb_lcd_controller_v2_1_0.mdd

    This is the Microprocessor Driver Definition file.

  opb_lcd_controller_v2_1_0.tcl

    This is the Microprocessor Driver Command file.


- Other misc file(s)
  D:\Data\ppc_espw_opb_mem_controller_custom_ip\pcores\opb_lcd_controller_v1_00_a\devl

  ipwiz.opt

    This is the option setting file for the wizard batch mode, which should
    generate the same result as the wizard GUI mode.

  README.txt

    This README file for your peripheral.

  ipwiz.log

    This is the log file by operating on this wizard.


================================================================================
*                         3) Description of Used IPIC Signals                  *
================================================================================
For more information (usage, timing diagrams, etc.) regarding the IPIC signals
used in the templates, please refer to the following specifications (under
%XILINX_EDK%\doc for windows or $XILINX_EDK/doc for solaris and linux):
proc_ip_ref_guide.pdf - Processor IP Reference Guide (chapter 4 IPIF)
user_core_templates_ref_guide.pdf - User Core Templates Reference Guide

Bus2IP_Clk
    This is the clock input to the user logic. All IPIC signals are synchronous 
    to this clock. It is identical to the <bus>_Clk signal that is an input to 
    the user core. In an OPB core, Bus2IP_Clk is the same as OPB_Clk, and in a 
    PLB core, it is the same as PLB_Clk. No additional buffering is provided on 
    the clock; it is passed through as is. 

Bus2IP_Reset
    Signal to reset the User Logic; asserts whenever the <bus>_Rst signal does 
    and, if the Reset block is included, whenever there is a software-programmed 
    reset. 

Bus2IP_Data
    This is the data bus from the IPIF to the user logic; it is used for both 
    master and slave transactions. It is used to access user logic registers. 

Bus2IP_BE
    The Bus2IP_BE is a bus of Byte Enable qualifiers from the IPIF to the user 
    logic. A bit in the Bus2IP_BE set to '1' indicates that the associated byte 
    lane contains valid data. For example, if Bus2IP_BE = 0011, this indicates 
    that byte lanes 2 and 3 contains valid data. 

Bus2IP_RdCE
    The Bus2IP_RdCE bus is an input to the user logic. It is Bus2IP_CE qualified 
    by a read transaction. 

Bus2IP_WrCE
    The Bus2IP_WrCE bus is an input to the user logic. It is Bus2IP_CE qualified 
    by a write transaction. 

IP2Bus_Data
    This is the data bus from the user logic to the IPIF; it is used for both 
    master and slave transactions. It is used to access user logic registers. 

IP2Bus_Ack
    The IP2Bus_Ack signal provide the read/write acknowledgement from the user 
    logic to the IPIF. For writes, it indicates the data has been taken by the 
    user logic. For reads, it indicates that valid data is available. For 
    immediate acknowledgement (such as for a register read/write), this signal 
    can be tied to '1'. Wait states can be inserted in the transaction by 
    delaying the assertion of the acknowledgement. If the IP2Bus_Ack for OPB 
    cores will be delayed more than 8 clocks, then the IP2Bus_ToutSup (timeout 
    suppress) signal must also be asserted to prevent a timeout on the host bus. 

IP2Bus_Retry
    IP2Bus_Retry is a response from the user logic to the IPIF that indicates 
    the currently requested transaction cannot be completed at this time and 
    that the requesting master should retry the operation. If the IP2Bus_Retry 
    signal will be delayed more than 8 clocks, then the IP2Bus_ToutSup (timeout 
    suppress) signal must also be asserted to prevent a timeout on the host bus. 
    Note: this signal is unused by PLB IPIF. 

IP2Bus_Error
    This signal from the user logic to the IPIF indicates an error has occurred 
    during the current transaction. It is valid when IP2Bus_Ack is asserted. 

IP2Bus_ToutSup
    The IP2Bus_ToutSup must be asserted by the user logic whenever its 
    acknowledgement or retry response will take longer than 8 clock cycles. 

IP2Bus_PostedWrInh
    This signal from the user logic to the IPIF indicates that posted writes 
    should be inhibited. Normally burst write operations are treated as posted 
    writes to improve performance, but assertion of the IP2Bus_PostedWrInh 
    signal indicates that all writes should be treated as single-beat write 
    transactions. 

================================================================================
*                     4) Description of Top Level Generics                     *
================================================================================
C_BASEADDR/C_HIGHADDR
    These two generics are used to define the memory mapped address space for
    the peripheral registers, including Reset/MIR register, Interrupt Source
    Controller registers, Read/Write FIFO control/data registers, user logic
    software accessible registers and etc., but excluding those user logic
    address ranges if ever used. When instantiation, the address space size
    determined by these two generics must be a power of 2 (e.g. 2^k =
    C_HIGHADDR - C_BASEADDR + 1), a factor of C_BASEADDR and larger than the
    minimum size as indicated in the template.

C_OPB_DWIDTH
    This is the data bus width for On-chip Peripheral Bus (OPB). It should
    always be set to 32 as of today.

C_OPB_AWIDTH
    This is the address bus width for On-chip Peripheral Bus (OPB). It should
    always be set to 32 as of today.

C_FAMILY
    This is to set the target FPGA architecture, s.t. virtex2, virtex2p, etc.

