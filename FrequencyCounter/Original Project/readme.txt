UltraController Reference Design 4x4
Date: 2003.10.21

Quick Start Guide 

Building and Downloading the Reference Design

Assumptions
***********
1. ISE is installed - Xilinx 6.1i ISE (Service Pack 2) (G.25)
2. EDK 6.1 (G.12)is installed.
3. The UltraController module is at the toplevel of heirarchy.
4. Target hardware is Memec Design (Insight) Virtex-II Pro 2VP4-6FG456 
   Development Board.
5. Parallel Cable IV is installed and connected to the Development Board.
6. Basic familiarity with Windows and ISE.

Memec Development Board Configuration
*************************************
1. The following jumpers should be set:
     a. JP 26		Jumper installed near JP26 Label
     b. JP 14,19	No jumpers
     c. JP 17		Disable position
     d. JP 12		M1 installed (only)
     e. Remaining	Set per factory delivered condition
2. System ACE (if installed)
     a. JP 1		2.5V position
     b. no other jumpers installed
3. P160 Comm Module - Revision 2 (if installed)
     a. JP 8		Installed
     b. No other jumpers installed
4. Connect the Parallel Cable IV to the "TST JTAG" connector on the 
   System ACE module if the module is installed.  Else connect the 
   Parallel Cable IV to the "Parallel IV" cable port on the Development Board.



ISE Black Box Instantiation of UltraController
**********************************************
The UltraController Module is a pre-engineered black box ready for use with ISE.

Table 1. shows example designs with an UltraController instantiated at the
toplevel of heirarchy. 

Table 1. UltraController Design Variants

             -------------------------------------------------------
            |    Single PPC405         |      Dual PPC405           |
            |   XC2VP4 & XC2VP7        |   XC2VP20 - XC2VP100       |
 -----------|--------------------------|----------------------------|
|    4x4    |                          |                            |
|  8KB IOCM | uc_4i_4d_1ppc_vlog.zip   |  uc_4i_4d_2ppc_vlog.zip    |
|  8KB DOCM | uc_4i_4d_1ppc_vhdl.zip   |  uc_4i_4d_2ppc_vhdl.zip    |
|-----------|--------------------------|----------------------------|
|    8x8    |    	               |                            |
| 16KB IOCM | uc_8i_8d_1ppc_vlog.zip   |  uc_8i_8d_2ppc_vlog.zip    |
| 16KB DOCM | uc_8i_8d_1ppc_vhdl.zip   |  uc_8i_8d_2ppc_vhdl.zip    |
 -------------------------------------------------------------------


1. Install Reference Design into Target Directory
     a. Unzip the UltraController reference design zip file 
        into your target directory of choice. 
        NOTE: "your design file path" is pushed down one directory level
2. Implement the design with ISE
     a. Start ISE
     b. Open the design by selecting:
        File->Open Project->("your design file path")/projnav/PPC_Lite.npl
     c. If not already highlighted, select the top source file: 
        UltraController_Demo( uc_4i_4d(.v/.vhd) or uc_8i_8d(.v/.vhd) ) in 
        the Sources in Project Window.
     d. Build the bitstream file for download by double clicking:
        "Configure Device (iMPACT)" under "Generate Programming File" 
        in the "Processes for Current Source" window.
3. Download and Run the Design
     a. After the last step above, the iMPACT window will appear.
        Select "Configure Devices" and click "Next"
        Select "Boundary-Scan Mode" and click "Next"
        Select "Automatically connect to cable and ..." and click Finish
     b. After Assign New Configuration File window appears:
        Click "Cancel" up to three times to skip over the System ACE 
        (if present), and the two XC18V0x proms that may be in the scan path.
     c. When the Virtex-II Pro part (xc2vp...) is highlighted in green:
        Select the "Look in:" drop-down window and browse to:
        ("your design file path")/projnav
     d. Select "ultracontroller_demo.bit" and click "Open"
     e. Click OK on the next screen.
     f. Right-click on the "xc2vp..." icon and select "Program".  Click OK.
     g. View results on Development Board LCD screen: "UltraController" 

Note: The delivered ISE Black Box was created in EDK as follows: 
   1. Tools -> Compile Program Sources
   2. Tools -> Generate Netlist
   3. The above steps produce the following files:
      Netlists
         ..\implementation\*.ngc
      Wrappers
         ..\hdl\*.(v/vhd)
      PPC405 SW executable 
         ..\ppc405_1\code\executable.elf 


EDK Software only Update
************************
1. Modify Code
     a. In XPS under the "System" tab (on the left side) click on "ppc405_1" 
        if the tree is not already expanded.  Click on "Sources" if the tree is 
        not already expanded.  Double click on "sw/simon.c" to open the source 
        code file.
     b. Search  for the following line of C code:
        strcpy (line1, "UltraController");
        Change the text to your name with a maximum of 16 characters.  There 
        is no error checking-do not exceed 16 characters.
        strcpy (line1, "Your name here");
     c. Select: File->Save

2. Rebuild EDK software ELF
     a. Generate the design library and Compile the source code by selecting:
        Tools->Compile Program Sources

3. Reimplement in ISE
     a. Build the bitstream file for download by double clicking:
        "Generate PROM, ACE, or JTAG File" under "Generate Programming File" 
        in the "Processes for Current Source" window. Note: The new ELF file
        created in the previous step will be automatically loaded by ISE.

4. Download and run new design
     a. Click in white area in the iMPACT window to deselect JTAG chain
     b. Right click and select "Initialize chain"
     c. After Assign New Configuration File window appears:
        Click "Cancel" up to three times to skip over the System ACE 
        (if present), and the two XC18V0x proms that may be in the scan path.
     d. When the Virtex-II Pro part (xc2vp...) is highlighted in green:
        Select the "Look in:" drop-down window and browse to:
        ("your design file path")/projnav
     e. Select "ultracontroller.bit" and click "Open"
     f. Click OK on the next screen.
     g. Right-click on the "xc2vp..." icon in the "Sources in Project" window 
        and select "Program".  Click OK.
     h. View results on Development Board LCD screen: "Your name here" 