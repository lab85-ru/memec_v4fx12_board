------------------------------------------------------------------------------
--
-- BFM simulation Guide
--
------------------------------------------------------------------------------


Requirements
------------------------------------------------------------------------------
- ISE 6.2 or later
- EDK 6.2.2 or later
- EDK BFM package installed
- ISE simulation libraries compiled
- EDK simulation libraries compiled


BFM Simulation Command Flow
------------------------------------------------------------------------------
1. Open any command/shell window and go to this bfmsim directory.

2. Type command 'make -f bfm_sim_cmd.make sim' (without the single quotes)
   to start BFM simulation.


BFM Simulation XPS Flow
------------------------------------------------------------------------------

1. Open this bfm_system.xmp project in XPS.

2. Click Options -> Project Options ... to open up the Project Options
   dialog and specify the following options:

   - Device and Repository -
     * select the Architecture, Device Size, Package and Grade you desired
       in the Target Device group.
     * no other changes is necessary.

   - Hierarchy and Flow -
     * accept all defaults, no change.

   - HDL and Simulation -
     * select the simulator you desired in the Simulator Compile Script group.
     * specify EDK Library and Xilinx Library pathes in the Simulation Libraries
       Path group if they are blank.
     * make sure VHDL is selected in the HDL group.
     * make sure Behavioral is selected in the Simulation Models group.

3. Click Tools -> Sim Model Generation in XPS to generate the BFM
   simulation platform that wizard created for you.

4. Click on custom button 1 to start BFM simulation.


