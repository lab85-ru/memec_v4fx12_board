-------------------------------------------------------------------------------
-- system.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

entity system is
  port (
    fpga_0_RS232_RX_pin : in std_logic;
    fpga_0_RS232_TX_pin : out std_logic;
    fpga_0_RS232_req_to_send_pin : out std_logic;
    fpga_0_LEDs_4Bit_GPIO_d_out_pin : out std_logic_vector(0 to 3);
    fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin : out std_logic_vector(0 to 9);
    sys_clk_pin : in std_logic;
    sys_rst_pin : in std_logic
  );
end system;

architecture STRUCTURE of system is

  attribute box_type : STRING;

  component ppc405_0_wrapper is
    port (
      C405CPMCORESLEEPREQ : out std_logic;
      C405CPMMSRCE : out std_logic;
      C405CPMMSREE : out std_logic;
      C405CPMTIMERIRQ : out std_logic;
      C405CPMTIMERRESETREQ : out std_logic;
      C405XXXMACHINECHECK : out std_logic;
      CPMC405CLOCK : in std_logic;
      CPMC405CORECLKINACTIVE : in std_logic;
      CPMC405CPUCLKEN : in std_logic;
      CPMC405JTAGCLKEN : in std_logic;
      CPMC405TIMERCLKEN : in std_logic;
      CPMC405TIMERTICK : in std_logic;
      MCBCPUCLKEN : in std_logic;
      MCBTIMEREN : in std_logic;
      MCPPCRST : in std_logic;
      PLBCLK : in std_logic;
      CPMDCRCLK : in std_logic;
      CPMFCMCLK : in std_logic;
      C405RSTCHIPRESETREQ : out std_logic;
      C405RSTCORERESETREQ : out std_logic;
      C405RSTSYSRESETREQ : out std_logic;
      RSTC405RESETCHIP : in std_logic;
      RSTC405RESETCORE : in std_logic;
      RSTC405RESETSYS : in std_logic;
      APUFCMDECODED : out std_logic;
      APUFCMDECUDI : out std_logic_vector(0 to 2);
      APUFCMDECUDIVALID : out std_logic;
      APUFCMENDIAN : out std_logic;
      APUFCMFLUSH : out std_logic;
      APUFCMINSTRUCTION : out std_logic_vector(0 to 31);
      APUFCMINSTRVALID : out std_logic;
      APUFCMLOADBYTEEN : out std_logic_vector(0 to 3);
      APUFCMLOADDATA : out std_logic_vector(0 to 31);
      APUFCMLOADDVALID : out std_logic;
      APUFCMOPERANDVALID : out std_logic;
      APUFCMRADATA : out std_logic_vector(0 to 31);
      APUFCMRBDATA : out std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK : out std_logic;
      APUFCMXERCA : out std_logic;
      FCMAPUCR : in std_logic_vector(0 to 3);
      FCMAPUDCDCREN : in std_logic;
      FCMAPUDCDFORCEALIGN : in std_logic;
      FCMAPUDCDFORCEBESTEERING : in std_logic;
      FCMAPUDCDFPUOP : in std_logic;
      FCMAPUDCDGPRWRITE : in std_logic;
      FCMAPUDCDLDSTBYTE : in std_logic;
      FCMAPUDCDLDSTDW : in std_logic;
      FCMAPUDCDLDSTHW : in std_logic;
      FCMAPUDCDLDSTQW : in std_logic;
      FCMAPUDCDLDSTWD : in std_logic;
      FCMAPUDCDLOAD : in std_logic;
      FCMAPUDCDPRIVOP : in std_logic;
      FCMAPUDCDRAEN : in std_logic;
      FCMAPUDCDRBEN : in std_logic;
      FCMAPUDCDSTORE : in std_logic;
      FCMAPUDCDTRAPBE : in std_logic;
      FCMAPUDCDTRAPLE : in std_logic;
      FCMAPUDCDUPDATE : in std_logic;
      FCMAPUDCDXERCAEN : in std_logic;
      FCMAPUDCDXEROVEN : in std_logic;
      FCMAPUDECODEBUSY : in std_logic;
      FCMAPUDONE : in std_logic;
      FCMAPUEXCEPTION : in std_logic;
      FCMAPUEXEBLOCKINGMCO : in std_logic;
      FCMAPUEXECRFIELD : in std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO : in std_logic;
      FCMAPUINSTRACK : in std_logic;
      FCMAPULOADWAIT : in std_logic;
      FCMAPURESULT : in std_logic_vector(0 to 31);
      FCMAPURESULTVALID : in std_logic;
      FCMAPUSLEEPNOTREADY : in std_logic;
      FCMAPUXERCA : in std_logic;
      FCMAPUXEROV : in std_logic;
      C405PLBICUABUS : out std_logic_vector(0 to 31);
      C405PLBICUBE : out std_logic_vector(0 to 7);
      C405PLBICURNW : out std_logic;
      C405PLBICUABORT : out std_logic;
      C405PLBICUBUSLOCK : out std_logic;
      C405PLBICUU0ATTR : out std_logic;
      C405PLBICUGUARDED : out std_logic;
      C405PLBICULOCKERR : out std_logic;
      C405PLBICUMSIZE : out std_logic_vector(0 to 1);
      C405PLBICUORDERED : out std_logic;
      C405PLBICUPRIORITY : out std_logic_vector(0 to 1);
      C405PLBICURDBURST : out std_logic;
      C405PLBICUREQUEST : out std_logic;
      C405PLBICUSIZE : out std_logic_vector(0 to 3);
      C405PLBICUTYPE : out std_logic_vector(0 to 2);
      C405PLBICUWRBURST : out std_logic;
      C405PLBICUWRDBUS : out std_logic_vector(0 to 63);
      C405PLBICUCACHEABLE : out std_logic;
      PLBC405ICUADDRACK : in std_logic;
      PLBC405ICUBUSY : in std_logic;
      PLBC405ICUERR : in std_logic;
      PLBC405ICURDBTERM : in std_logic;
      PLBC405ICURDDACK : in std_logic;
      PLBC405ICURDDBUS : in std_logic_vector(0 to 63);
      PLBC405ICURDWDADDR : in std_logic_vector(0 to 3);
      PLBC405ICUREARBITRATE : in std_logic;
      PLBC405ICUWRBTERM : in std_logic;
      PLBC405ICUWRDACK : in std_logic;
      PLBC405ICUSSIZE : in std_logic_vector(0 to 1);
      PLBC405ICUSERR : in std_logic;
      PLBC405ICUSBUSYS : in std_logic;
      C405PLBDCUABUS : out std_logic_vector(0 to 31);
      C405PLBDCUBE : out std_logic_vector(0 to 7);
      C405PLBDCURNW : out std_logic;
      C405PLBDCUABORT : out std_logic;
      C405PLBDCUBUSLOCK : out std_logic;
      C405PLBDCUU0ATTR : out std_logic;
      C405PLBDCUGUARDED : out std_logic;
      C405PLBDCULOCKERR : out std_logic;
      C405PLBDCUMSIZE : out std_logic_vector(0 to 1);
      C405PLBDCUORDERED : out std_logic;
      C405PLBDCUPRIORITY : out std_logic_vector(0 to 1);
      C405PLBDCURDBURST : out std_logic;
      C405PLBDCUREQUEST : out std_logic;
      C405PLBDCUSIZE : out std_logic_vector(0 to 3);
      C405PLBDCUTYPE : out std_logic_vector(0 to 2);
      C405PLBDCUWRBURST : out std_logic;
      C405PLBDCUWRDBUS : out std_logic_vector(0 to 63);
      C405PLBDCUCACHEABLE : out std_logic;
      C405PLBDCUWRITETHRU : out std_logic;
      PLBC405DCUADDRACK : in std_logic;
      PLBC405DCUBUSY : in std_logic;
      PLBC405DCUERR : in std_logic;
      PLBC405DCURDBTERM : in std_logic;
      PLBC405DCURDDACK : in std_logic;
      PLBC405DCURDDBUS : in std_logic_vector(0 to 63);
      PLBC405DCURDWDADDR : in std_logic_vector(0 to 3);
      PLBC405DCUREARBITRATE : in std_logic;
      PLBC405DCUWRBTERM : in std_logic;
      PLBC405DCUWRDACK : in std_logic;
      PLBC405DCUSSIZE : in std_logic_vector(0 to 1);
      PLBC405DCUSERR : in std_logic;
      PLBC405DCUSBUSYS : in std_logic;
      BRAMDSOCMCLK : in std_logic;
      BRAMDSOCMRDDBUS : in std_logic_vector(0 to 31);
      DSARCVALUE : in std_logic_vector(0 to 7);
      DSCNTLVALUE : in std_logic_vector(0 to 7);
      DSOCMBRAMABUS : out std_logic_vector(8 to 29);
      DSOCMBRAMBYTEWRITE : out std_logic_vector(0 to 3);
      DSOCMBRAMEN : out std_logic;
      DSOCMBRAMWRDBUS : out std_logic_vector(0 to 31);
      DSOCMBUSY : out std_logic;
      DSOCMRDADDRVALID : out std_logic;
      DSOCMWRADDRVALID : out std_logic;
      DSOCMRWCOMPLETE : in std_logic;
      BRAMISOCMCLK : in std_logic;
      BRAMISOCMRDDBUS : in std_logic_vector(0 to 63);
      BRAMISOCMDCRRDDBUS : in std_logic_vector(0 to 31);
      ISARCVALUE : in std_logic_vector(0 to 7);
      ISCNTLVALUE : in std_logic_vector(0 to 7);
      ISOCMBRAMEN : out std_logic;
      ISOCMBRAMEVENWRITEEN : out std_logic;
      ISOCMBRAMODDWRITEEN : out std_logic;
      ISOCMBRAMRDABUS : out std_logic_vector(8 to 28);
      ISOCMBRAMWRABUS : out std_logic_vector(8 to 28);
      ISOCMBRAMWRDBUS : out std_logic_vector(0 to 31);
      ISOCMDCRBRAMEVENEN : out std_logic;
      ISOCMDCRBRAMODDEN : out std_logic;
      ISOCMDCRBRAMRDSELECT : out std_logic;
      DCREMACABUS : out std_logic_vector(8 to 9);
      DCREMACCLK : out std_logic;
      DCREMACDBUS : out std_logic_vector(0 to 31);
      DCREMACENABLER : out std_logic;
      DCREMACREAD : out std_logic;
      DCREMACWRITE : out std_logic;
      EMACDCRACK : in std_logic;
      EMACDCRDBUS : in std_logic_vector(0 to 31);
      EXTDCRABUS : out std_logic_vector(0 to 9);
      EXTDCRDBUSOUT : out std_logic_vector(0 to 31);
      EXTDCRREAD : out std_logic;
      EXTDCRWRITE : out std_logic;
      EXTDCRACK : in std_logic;
      EXTDCRDBUSIN : in std_logic_vector(0 to 31);
      EICC405CRITINPUTIRQ : in std_logic;
      EICC405EXTINPUTIRQ : in std_logic;
      C405JTGCAPTUREDR : out std_logic;
      C405JTGEXTEST : out std_logic;
      C405JTGPGMOUT : out std_logic;
      C405JTGSHIFTDR : out std_logic;
      C405JTGTDO : out std_logic;
      C405JTGTDOEN : out std_logic;
      C405JTGUPDATEDR : out std_logic;
      MCBJTAGEN : in std_logic;
      JTGC405BNDSCANTDO : in std_logic;
      JTGC405TCK : in std_logic;
      JTGC405TDI : in std_logic;
      JTGC405TMS : in std_logic;
      JTGC405TRSTNEG : in std_logic;
      C405DBGMSRWE : out std_logic;
      C405DBGSTOPACK : out std_logic;
      C405DBGWBCOMPLETE : out std_logic;
      C405DBGWBFULL : out std_logic;
      C405DBGWBIAR : out std_logic_vector(0 to 29);
      DBGC405DEBUGHALT : in std_logic;
      DBGC405EXTBUSHOLDACK : in std_logic;
      DBGC405UNCONDDEBUGEVENT : in std_logic;
      C405DBGLOADDATAONAPUDBUS : out std_logic;
      C405TRCCYCLE : out std_logic;
      C405TRCEVENEXECUTIONSTATUS : out std_logic_vector(0 to 1);
      C405TRCODDEXECUTIONSTATUS : out std_logic_vector(0 to 1);
      C405TRCTRACESTATUS : out std_logic_vector(0 to 3);
      C405TRCTRIGGEREVENTOUT : out std_logic;
      C405TRCTRIGGEREVENTTYPE : out std_logic_vector(0 to 10);
      TRCC405TRACEDISABLE : in std_logic;
      TRCC405TRIGGEREVENTIN : in std_logic
    );
  end component;

  attribute box_type of ppc405_0_wrapper: component is "black_box";

  component jtagppc_0_wrapper is
    port (
      TRSTNEG : in std_logic;
      HALTNEG0 : in std_logic;
      DBGC405DEBUGHALT0 : out std_logic;
      HALTNEG1 : in std_logic;
      DBGC405DEBUGHALT1 : out std_logic;
      C405JTGTDO0 : in std_logic;
      C405JTGTDOEN0 : in std_logic;
      JTGC405TCK0 : out std_logic;
      JTGC405TDI0 : out std_logic;
      JTGC405TMS0 : out std_logic;
      JTGC405TRSTNEG0 : out std_logic;
      C405JTGTDO1 : in std_logic;
      C405JTGTDOEN1 : in std_logic;
      JTGC405TCK1 : out std_logic;
      JTGC405TDI1 : out std_logic;
      JTGC405TMS1 : out std_logic;
      JTGC405TRSTNEG1 : out std_logic
    );
  end component;

  attribute box_type of jtagppc_0_wrapper: component is "black_box";

  component reset_block_wrapper is
    port (
      Slowest_sync_clk : in std_logic;
      Ext_Reset_In : in std_logic;
      Aux_Reset_In : in std_logic;
      Core_Reset_Req : in std_logic;
      Chip_Reset_Req : in std_logic;
      System_Reset_Req : in std_logic;
      Dcm_locked : in std_logic;
      Rstc405resetcore : out std_logic;
      Rstc405resetchip : out std_logic;
      Rstc405resetsys : out std_logic;
      Bus_Struct_Reset : out std_logic_vector(0 to 0);
      Peripheral_Reset : out std_logic_vector(0 to 0)
    );
  end component;

  attribute box_type of reset_block_wrapper: component is "black_box";

  component plb_wrapper is
    port (
      PLB_Clk : in std_logic;
      SYS_Rst : in std_logic;
      PLB_Rst : out std_logic;
      PLB_dcrAck : out std_logic;
      PLB_dcrDBus : out std_logic_vector(0 to 31);
      DCR_ABus : in std_logic_vector(0 to 9);
      DCR_DBus : in std_logic_vector(0 to 31);
      DCR_Read : in std_logic;
      DCR_Write : in std_logic;
      M_ABus : in std_logic_vector(0 to 63);
      M_BE : in std_logic_vector(0 to 15);
      M_RNW : in std_logic_vector(0 to 1);
      M_abort : in std_logic_vector(0 to 1);
      M_busLock : in std_logic_vector(0 to 1);
      M_compress : in std_logic_vector(0 to 1);
      M_guarded : in std_logic_vector(0 to 1);
      M_lockErr : in std_logic_vector(0 to 1);
      M_MSize : in std_logic_vector(0 to 3);
      M_ordered : in std_logic_vector(0 to 1);
      M_priority : in std_logic_vector(0 to 3);
      M_rdBurst : in std_logic_vector(0 to 1);
      M_request : in std_logic_vector(0 to 1);
      M_size : in std_logic_vector(0 to 7);
      M_type : in std_logic_vector(0 to 5);
      M_wrBurst : in std_logic_vector(0 to 1);
      M_wrDBus : in std_logic_vector(0 to 127);
      Sl_addrAck : in std_logic_vector(0 to 1);
      Sl_MErr : in std_logic_vector(0 to 3);
      Sl_MBusy : in std_logic_vector(0 to 3);
      Sl_rdBTerm : in std_logic_vector(0 to 1);
      Sl_rdComp : in std_logic_vector(0 to 1);
      Sl_rdDAck : in std_logic_vector(0 to 1);
      Sl_rdDBus : in std_logic_vector(0 to 127);
      Sl_rdWdAddr : in std_logic_vector(0 to 7);
      Sl_rearbitrate : in std_logic_vector(0 to 1);
      Sl_SSize : in std_logic_vector(0 to 3);
      Sl_wait : in std_logic_vector(0 to 1);
      Sl_wrBTerm : in std_logic_vector(0 to 1);
      Sl_wrComp : in std_logic_vector(0 to 1);
      Sl_wrDAck : in std_logic_vector(0 to 1);
      PLB_ABus : out std_logic_vector(0 to 31);
      PLB_BE : out std_logic_vector(0 to 7);
      PLB_MAddrAck : out std_logic_vector(0 to 1);
      PLB_MBusy : out std_logic_vector(0 to 1);
      PLB_MErr : out std_logic_vector(0 to 1);
      PLB_MRdBTerm : out std_logic_vector(0 to 1);
      PLB_MRdDAck : out std_logic_vector(0 to 1);
      PLB_MRdDBus : out std_logic_vector(0 to 127);
      PLB_MRdWdAddr : out std_logic_vector(0 to 7);
      PLB_MRearbitrate : out std_logic_vector(0 to 1);
      PLB_MWrBTerm : out std_logic_vector(0 to 1);
      PLB_MWrDAck : out std_logic_vector(0 to 1);
      PLB_MSSize : out std_logic_vector(0 to 3);
      PLB_PAValid : out std_logic;
      PLB_RNW : out std_logic;
      PLB_SAValid : out std_logic;
      PLB_abort : out std_logic;
      PLB_busLock : out std_logic;
      PLB_compress : out std_logic;
      PLB_guarded : out std_logic;
      PLB_lockErr : out std_logic;
      PLB_masterID : out std_logic_vector(0 to 0);
      PLB_MSize : out std_logic_vector(0 to 1);
      PLB_ordered : out std_logic;
      PLB_pendPri : out std_logic_vector(0 to 1);
      PLB_pendReq : out std_logic;
      PLB_rdBurst : out std_logic;
      PLB_rdPrim : out std_logic;
      PLB_reqPri : out std_logic_vector(0 to 1);
      PLB_size : out std_logic_vector(0 to 3);
      PLB_type : out std_logic_vector(0 to 2);
      PLB_wrBurst : out std_logic;
      PLB_wrDBus : out std_logic_vector(0 to 63);
      PLB_wrPrim : out std_logic;
      PLB_SaddrAck : out std_logic;
      PLB_SMErr : out std_logic_vector(0 to 1);
      PLB_SMBusy : out std_logic_vector(0 to 1);
      PLB_SrdBTerm : out std_logic;
      PLB_SrdComp : out std_logic;
      PLB_SrdDAck : out std_logic;
      PLB_SrdDBus : out std_logic_vector(0 to 63);
      PLB_SrdWdAddr : out std_logic_vector(0 to 3);
      PLB_Srearbitrate : out std_logic;
      PLB_Sssize : out std_logic_vector(0 to 1);
      PLB_Swait : out std_logic;
      PLB_SwrBTerm : out std_logic;
      PLB_SwrComp : out std_logic;
      PLB_SwrDAck : out std_logic;
      PLB2OPB_rearb : in std_logic_vector(0 to 1);
      ArbAddrVldReg : out std_logic;
      Bus_Error_Det : out std_logic
    );
  end component;

  attribute box_type of plb_wrapper: component is "black_box";

  component opb_wrapper is
    port (
      OPB_Clk : in std_logic;
      OPB_Rst : out std_logic;
      SYS_Rst : in std_logic;
      Debug_SYS_Rst : in std_logic;
      WDT_Rst : in std_logic;
      M_ABus : in std_logic_vector(0 to 31);
      M_BE : in std_logic_vector(0 to 3);
      M_beXfer : in std_logic_vector(0 to 0);
      M_busLock : in std_logic_vector(0 to 0);
      M_DBus : in std_logic_vector(0 to 31);
      M_DBusEn : in std_logic_vector(0 to 0);
      M_DBusEn32_63 : in std_logic_vector(0 to 0);
      M_dwXfer : in std_logic_vector(0 to 0);
      M_fwXfer : in std_logic_vector(0 to 0);
      M_hwXfer : in std_logic_vector(0 to 0);
      M_request : in std_logic_vector(0 to 0);
      M_RNW : in std_logic_vector(0 to 0);
      M_select : in std_logic_vector(0 to 0);
      M_seqAddr : in std_logic_vector(0 to 0);
      Sl_beAck : in std_logic_vector(0 to 2);
      Sl_DBus : in std_logic_vector(0 to 95);
      Sl_DBusEn : in std_logic_vector(0 to 2);
      Sl_DBusEn32_63 : in std_logic_vector(0 to 2);
      Sl_errAck : in std_logic_vector(0 to 2);
      Sl_dwAck : in std_logic_vector(0 to 2);
      Sl_fwAck : in std_logic_vector(0 to 2);
      Sl_hwAck : in std_logic_vector(0 to 2);
      Sl_retry : in std_logic_vector(0 to 2);
      Sl_toutSup : in std_logic_vector(0 to 2);
      Sl_xferAck : in std_logic_vector(0 to 2);
      OPB_MRequest : out std_logic_vector(0 to 0);
      OPB_ABus : out std_logic_vector(0 to 31);
      OPB_BE : out std_logic_vector(0 to 3);
      OPB_beXfer : out std_logic;
      OPB_beAck : out std_logic;
      OPB_busLock : out std_logic;
      OPB_rdDBus : out std_logic_vector(0 to 31);
      OPB_wrDBus : out std_logic_vector(0 to 31);
      OPB_DBus : out std_logic_vector(0 to 31);
      OPB_errAck : out std_logic;
      OPB_dwAck : out std_logic;
      OPB_dwXfer : out std_logic;
      OPB_fwAck : out std_logic;
      OPB_fwXfer : out std_logic;
      OPB_hwAck : out std_logic;
      OPB_hwXfer : out std_logic;
      OPB_MGrant : out std_logic_vector(0 to 0);
      OPB_pendReq : out std_logic_vector(0 to 0);
      OPB_retry : out std_logic;
      OPB_RNW : out std_logic;
      OPB_select : out std_logic;
      OPB_seqAddr : out std_logic;
      OPB_timeout : out std_logic;
      OPB_toutSup : out std_logic;
      OPB_xferAck : out std_logic
    );
  end component;

  attribute box_type of opb_wrapper: component is "black_box";

  component plb2opb_wrapper is
    port (
      PLB_Clk : in std_logic;
      OPB_Clk : in std_logic;
      PLB_Rst : in std_logic;
      OPB_Rst : in std_logic;
      Bus_Error_Det : out std_logic;
      BGI_Trans_Abort : out std_logic;
      BGO_dcrAck : out std_logic;
      BGO_dcrDBus : out std_logic_vector(0 to 31);
      DCR_ABus : in std_logic_vector(0 to 9);
      DCR_DBus : in std_logic_vector(0 to 31);
      DCR_Read : in std_logic;
      DCR_Write : in std_logic;
      BGO_addrAck : out std_logic;
      BGO_MErr : out std_logic_vector(0 to 1);
      BGO_MBusy : out std_logic_vector(0 to 1);
      BGO_rdBTerm : out std_logic;
      BGO_rdComp : out std_logic;
      BGO_rdDAck : out std_logic;
      BGO_rdDBus : out std_logic_vector(0 to 63);
      BGO_rdWdAddr : out std_logic_vector(0 to 3);
      BGO_rearbitrate : out std_logic;
      BGO_SSize : out std_logic_vector(0 to 1);
      BGO_wait : out std_logic;
      BGO_wrBTerm : out std_logic;
      BGO_wrComp : out std_logic;
      BGO_wrDAck : out std_logic;
      PLB_abort : in std_logic;
      PLB_ABus : in std_logic_vector(0 to 31);
      PLB_BE : in std_logic_vector(0 to 7);
      PLB_busLock : in std_logic;
      PLB_compress : in std_logic;
      PLB_guarded : in std_logic;
      PLB_lockErr : in std_logic;
      PLB_masterID : in std_logic_vector(0 to 0);
      PLB_MSize : in std_logic_vector(0 to 1);
      PLB_ordered : in std_logic;
      PLB_PAValid : in std_logic;
      PLB_rdBurst : in std_logic;
      PLB_rdPrim : in std_logic;
      PLB_RNW : in std_logic;
      PLB_SAValid : in std_logic;
      PLB_size : in std_logic_vector(0 to 3);
      PLB_type : in std_logic_vector(0 to 2);
      PLB_wrBurst : in std_logic;
      PLB_wrDBus : in std_logic_vector(0 to 63);
      PLB_wrPrim : in std_logic;
      PLB2OPB_rearb : out std_logic;
      BGO_ABus : out std_logic_vector(0 to 31);
      BGO_BE : out std_logic_vector(0 to 3);
      BGO_busLock : out std_logic;
      BGO_DBus : out std_logic_vector(0 to 31);
      BGO_request : out std_logic;
      BGO_RNW : out std_logic;
      BGO_select : out std_logic;
      BGO_seqAddr : out std_logic;
      OPB_DBus : in std_logic_vector(0 to 31);
      OPB_errAck : in std_logic;
      OPB_MnGrant : in std_logic;
      OPB_retry : in std_logic;
      OPB_timeout : in std_logic;
      OPB_xferAck : in std_logic
    );
  end component;

  attribute box_type of plb2opb_wrapper: component is "black_box";

  component rs232_wrapper is
    port (
      OPB_Clk : in std_logic;
      OPB_Rst : in std_logic;
      Interrupt : out std_logic;
      OPB_ABus : in std_logic_vector(0 to 31);
      OPB_BE : in std_logic_vector(0 to 3);
      OPB_RNW : in std_logic;
      OPB_select : in std_logic;
      OPB_seqAddr : in std_logic;
      OPB_DBus : in std_logic_vector(0 to 31);
      UART_DBus : out std_logic_vector(0 to 31);
      UART_errAck : out std_logic;
      UART_retry : out std_logic;
      UART_toutSup : out std_logic;
      UART_xferAck : out std_logic;
      RX : in std_logic;
      TX : out std_logic
    );
  end component;

  attribute box_type of rs232_wrapper: component is "black_box";

  component leds_4bit_wrapper is
    port (
      OPB_ABus : in std_logic_vector(0 to 31);
      OPB_BE : in std_logic_vector(0 to 3);
      OPB_Clk : in std_logic;
      OPB_DBus : in std_logic_vector(0 to 31);
      OPB_RNW : in std_logic;
      OPB_Rst : in std_logic;
      OPB_select : in std_logic;
      OPB_seqAddr : in std_logic;
      Sln_DBus : out std_logic_vector(0 to 31);
      Sln_errAck : out std_logic;
      Sln_retry : out std_logic;
      Sln_toutSup : out std_logic;
      Sln_xferAck : out std_logic;
      IP2INTC_Irpt : out std_logic;
      GPIO_in : in std_logic_vector(0 to 3);
      GPIO_d_out : out std_logic_vector(0 to 3);
      GPIO_t_out : out std_logic_vector(0 to 3);
      GPIO2_in : in std_logic_vector(0 to 3);
      GPIO2_d_out : out std_logic_vector(0 to 3);
      GPIO2_t_out : out std_logic_vector(0 to 3);
      GPIO_IO_I : in std_logic_vector(0 to 3);
      GPIO_IO_O : out std_logic_vector(0 to 3);
      GPIO_IO_T : out std_logic_vector(0 to 3);
      GPIO2_IO_I : in std_logic_vector(0 to 3);
      GPIO2_IO_O : out std_logic_vector(0 to 3);
      GPIO2_IO_T : out std_logic_vector(0 to 3)
    );
  end component;

  attribute box_type of leds_4bit_wrapper: component is "black_box";

  component lcd_10bit_gpio_wrapper is
    port (
      OPB_ABus : in std_logic_vector(0 to 31);
      OPB_BE : in std_logic_vector(0 to 3);
      OPB_Clk : in std_logic;
      OPB_DBus : in std_logic_vector(0 to 31);
      OPB_RNW : in std_logic;
      OPB_Rst : in std_logic;
      OPB_select : in std_logic;
      OPB_seqAddr : in std_logic;
      Sln_DBus : out std_logic_vector(0 to 31);
      Sln_errAck : out std_logic;
      Sln_retry : out std_logic;
      Sln_toutSup : out std_logic;
      Sln_xferAck : out std_logic;
      IP2INTC_Irpt : out std_logic;
      GPIO_in : in std_logic_vector(0 to 9);
      GPIO_d_out : out std_logic_vector(0 to 9);
      GPIO_t_out : out std_logic_vector(0 to 9);
      GPIO2_in : in std_logic_vector(0 to 9);
      GPIO2_d_out : out std_logic_vector(0 to 9);
      GPIO2_t_out : out std_logic_vector(0 to 9);
      GPIO_IO_I : in std_logic_vector(0 to 9);
      GPIO_IO_O : out std_logic_vector(0 to 9);
      GPIO_IO_T : out std_logic_vector(0 to 9);
      GPIO2_IO_I : in std_logic_vector(0 to 9);
      GPIO2_IO_O : out std_logic_vector(0 to 9);
      GPIO2_IO_T : out std_logic_vector(0 to 9)
    );
  end component;

  attribute box_type of lcd_10bit_gpio_wrapper: component is "black_box";

  component plb_bram_if_cntlr_1_wrapper is
    port (
      plb_clk : in std_logic;
      plb_rst : in std_logic;
      plb_abort : in std_logic;
      plb_abus : in std_logic_vector(0 to 31);
      plb_be : in std_logic_vector(0 to 7);
      plb_buslock : in std_logic;
      plb_compress : in std_logic;
      plb_guarded : in std_logic;
      plb_lockerr : in std_logic;
      plb_masterid : in std_logic_vector(0 to 0);
      plb_msize : in std_logic_vector(0 to 1);
      plb_ordered : in std_logic;
      plb_pavalid : in std_logic;
      plb_rnw : in std_logic;
      plb_size : in std_logic_vector(0 to 3);
      plb_type : in std_logic_vector(0 to 2);
      sl_addrack : out std_logic;
      sl_mbusy : out std_logic_vector(0 to 1);
      sl_merr : out std_logic_vector(0 to 1);
      sl_rearbitrate : out std_logic;
      sl_ssize : out std_logic_vector(0 to 1);
      sl_wait : out std_logic;
      plb_rdprim : in std_logic;
      plb_savalid : in std_logic;
      plb_wrprim : in std_logic;
      plb_wrburst : in std_logic;
      plb_wrdbus : in std_logic_vector(0 to 63);
      sl_wrbterm : out std_logic;
      sl_wrcomp : out std_logic;
      sl_wrdack : out std_logic;
      plb_rdburst : in std_logic;
      sl_rdbterm : out std_logic;
      sl_rdcomp : out std_logic;
      sl_rddack : out std_logic;
      sl_rddbus : out std_logic_vector(0 to 63);
      sl_rdwdaddr : out std_logic_vector(0 to 3);
      plb_pendreq : in std_logic;
      plb_pendpri : in std_logic_vector(0 to 1);
      plb_reqpri : in std_logic_vector(0 to 1);
      bram_rst : out std_logic;
      bram_clk : out std_logic;
      bram_en : out std_logic;
      bram_wen : out std_logic_vector(0 to 7);
      bram_addr : out std_logic_vector(0 to 31);
      bram_din : in std_logic_vector(0 to 63);
      bram_dout : out std_logic_vector(0 to 63)
    );
  end component;

  attribute box_type of plb_bram_if_cntlr_1_wrapper: component is "black_box";

  component plb_bram_if_cntlr_1_bram_wrapper is
    port (
      BRAM_Rst_A : in std_logic;
      BRAM_Clk_A : in std_logic;
      BRAM_EN_A : in std_logic;
      BRAM_WEN_A : in std_logic_vector(0 to 7);
      BRAM_Addr_A : in std_logic_vector(0 to 31);
      BRAM_Din_A : out std_logic_vector(0 to 63);
      BRAM_Dout_A : in std_logic_vector(0 to 63);
      BRAM_Rst_B : in std_logic;
      BRAM_Clk_B : in std_logic;
      BRAM_EN_B : in std_logic;
      BRAM_WEN_B : in std_logic_vector(0 to 7);
      BRAM_Addr_B : in std_logic_vector(0 to 31);
      BRAM_Din_B : out std_logic_vector(0 to 63);
      BRAM_Dout_B : in std_logic_vector(0 to 63)
    );
  end component;

  attribute box_type of plb_bram_if_cntlr_1_bram_wrapper: component is "black_box";

  component dcm_0_wrapper is
    port (
      RST : in std_logic;
      CLKIN : in std_logic;
      CLKFB : in std_logic;
      PSEN : in std_logic;
      PSINCDEC : in std_logic;
      PSCLK : in std_logic;
      DSSEN : in std_logic;
      CLK0 : out std_logic;
      CLK90 : out std_logic;
      CLK180 : out std_logic;
      CLK270 : out std_logic;
      CLKDV : out std_logic;
      CLK2X : out std_logic;
      CLK2X180 : out std_logic;
      CLKFX : out std_logic;
      CLKFX180 : out std_logic;
      STATUS : out std_logic_vector(7 downto 0);
      LOCKED : out std_logic;
      PSDONE : out std_logic
    );
  end component;

  attribute box_type of dcm_0_wrapper: component is "black_box";

  component apu_fpu_0_wrapper is
    port (
      FCB_CLK : in std_logic;
      FCB_CLKD2 : in std_logic;
      FCB_RST : in std_logic;
      APUFCMDECODED : in std_logic;
      APUFCMDECUDI : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID : in std_logic;
      APUFCMENDIAN : in std_logic;
      APUFCMFLUSH : in std_logic;
      APUFCMINSTRUCTION : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID : in std_logic;
      APUFCMLOADBYTEEN : in std_logic_vector(0 to 3);
      APUFCMLOADDATA : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID : in std_logic;
      APUFCMOPERANDVALID : in std_logic;
      APUFCMRADATA : in std_logic_vector(0 to 31);
      APUFCMRBDATA : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK : in std_logic;
      APUFCMXERCA : in std_logic;
      FCMAPUCR : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN : out std_logic;
      FCMAPUDCDFORCEALIGN : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP : out std_logic;
      FCMAPUDCDGPRWRITE : out std_logic;
      FCMAPUDCDLDSTBYTE : out std_logic;
      FCMAPUDCDLDSTDW : out std_logic;
      FCMAPUDCDLDSTHW : out std_logic;
      FCMAPUDCDLDSTQW : out std_logic;
      FCMAPUDCDLDSTWD : out std_logic;
      FCMAPUDCDLOAD : out std_logic;
      FCMAPUDCDPRIVOP : out std_logic;
      FCMAPUDCDRAEN : out std_logic;
      FCMAPUDCDRBEN : out std_logic;
      FCMAPUDCDSTORE : out std_logic;
      FCMAPUDCDTRAPBE : out std_logic;
      FCMAPUDCDTRAPLE : out std_logic;
      FCMAPUDCDUPDATE : out std_logic;
      FCMAPUDCDXERCAEN : out std_logic;
      FCMAPUDCDXEROVEN : out std_logic;
      FCMAPUDECODEBUSY : out std_logic;
      FCMAPUDONE : out std_logic;
      FCMAPUEXCEPTION : out std_logic;
      FCMAPUEXEBLOCKINGMCO : out std_logic;
      FCMAPUEXECRFIELD : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO : out std_logic;
      FCMAPUINSTRACK : out std_logic;
      FCMAPULOADWAIT : out std_logic;
      FCMAPURESULT : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID : out std_logic;
      FCMAPUSLEEPNOTREADY : out std_logic;
      FCMAPUXERCA : out std_logic;
      FCMAPUXEROV : out std_logic
    );
  end component;

  attribute box_type of apu_fpu_0_wrapper: component is "black_box";

  component fcb_v10_0_wrapper is
    port (
      FCB_CLK : in std_logic;
      SYS_RST : in std_logic;
      FCB_RST : out std_logic;
      M_DECODED : in std_logic_vector(0 to 0);
      M_DECUDI : in std_logic_vector(0 to 2);
      M_DECUDIVALID : in std_logic_vector(0 to 0);
      M_ENDIAN : in std_logic_vector(0 to 0);
      M_FLUSH : in std_logic_vector(0 to 0);
      M_INSTRUCTION : in std_logic_vector(0 to 31);
      M_INSTRVALID : in std_logic_vector(0 to 0);
      M_LOADBYTEEN : in std_logic_vector(0 to 3);
      M_LOADDATA : in std_logic_vector(0 to 31);
      M_LOADDVALID : in std_logic_vector(0 to 0);
      M_OPERANDVALID : in std_logic_vector(0 to 0);
      M_RADATA : in std_logic_vector(0 to 31);
      M_RBDATA : in std_logic_vector(0 to 31);
      M_WRITEBACKOK : in std_logic_vector(0 to 0);
      M_XERCA : in std_logic_vector(0 to 0);
      FCB_CR : out std_logic_vector(0 to 3);
      FCB_DCDCREN : out std_logic;
      FCB_DCDFORCEALIGN : out std_logic;
      FCB_DCDFORCEBESTEERING : out std_logic;
      FCB_DCDFPUOP : out std_logic;
      FCB_DCDGPRWRITE : out std_logic;
      FCB_DCDLDSTBYTE : out std_logic;
      FCB_DCDLDSTDW : out std_logic;
      FCB_DCDLDSTHW : out std_logic;
      FCB_DCDLDSTQW : out std_logic;
      FCB_DCDLDSTWD : out std_logic;
      FCB_DCDLOAD : out std_logic;
      FCB_DCDPRIVOP : out std_logic;
      FCB_DCDRAEN : out std_logic;
      FCB_DCDRBEN : out std_logic;
      FCB_DCDSTORE : out std_logic;
      FCB_DCDTRAPBE : out std_logic;
      FCB_DCDTRAPLE : out std_logic;
      FCB_DCDUPDATE : out std_logic;
      FCB_DCDXERCAEN : out std_logic;
      FCB_DCDXEROVEN : out std_logic;
      FCB_DECODEBUSY : out std_logic;
      FCB_DONE : out std_logic;
      FCB_EXCEPTION : out std_logic;
      FCB_EXEBLOCKINGMCO : out std_logic;
      FCB_EXECRFIELD : out std_logic_vector(0 to 2);
      FCB_EXENONBLOCKINGMCO : out std_logic;
      FCB_INSTRACK : out std_logic;
      FCB_LOADWAIT : out std_logic;
      FCB_RESULT : out std_logic_vector(0 to 31);
      FCB_RESULTVALID : out std_logic;
      FCB_SLEEPNOTREADY : out std_logic;
      FCB_FCM_XERCA : out std_logic;
      FCB_XEROV : out std_logic;
      FCB_DECODED : out std_logic;
      FCB_DECUDI : out std_logic_vector(0 to 2);
      FCB_DECUDIVALID : out std_logic;
      FCB_ENDIAN : out std_logic;
      FCB_FLUSH : out std_logic;
      FCB_INSTRUCTION : out std_logic_vector(0 to 31);
      FCB_INSTRVALID : out std_logic;
      FCB_LOADBYTEEN : out std_logic_vector(0 to 3);
      FCB_LOADDATA : out std_logic_vector(0 to 31);
      FCB_LOADDVALID : out std_logic;
      FCB_OPERANDVALID : out std_logic;
      FCB_RADATA : out std_logic_vector(0 to 31);
      FCB_RBDATA : out std_logic_vector(0 to 31);
      FCB_WRITEBACKOK : out std_logic;
      FCB_APU_XERCA : out std_logic;
      FCB_ABORTDECODE : out std_logic;
      Sl_CR : in std_logic_vector(0 to 3);
      Sl_DCDCREN : in std_logic_vector(0 to 0);
      Sl_DCDFORCEALIGN : in std_logic_vector(0 to 0);
      Sl_DCDFORCEBESTEERING : in std_logic_vector(0 to 0);
      Sl_DCDFPUOP : in std_logic_vector(0 to 0);
      Sl_DCDGPRWRITE : in std_logic_vector(0 to 0);
      Sl_DCDLDSTBYTE : in std_logic_vector(0 to 0);
      Sl_DCDLDSTDW : in std_logic_vector(0 to 0);
      Sl_DCDLDSTHW : in std_logic_vector(0 to 0);
      Sl_DCDLDSTQW : in std_logic_vector(0 to 0);
      Sl_DCDLDSTWD : in std_logic_vector(0 to 0);
      Sl_DCDLOAD : in std_logic_vector(0 to 0);
      Sl_DCDPRIVOP : in std_logic_vector(0 to 0);
      Sl_DCDRAEN : in std_logic_vector(0 to 0);
      Sl_DCDRBEN : in std_logic_vector(0 to 0);
      Sl_DCDSTORE : in std_logic_vector(0 to 0);
      Sl_DCDTRAPBE : in std_logic_vector(0 to 0);
      Sl_DCDTRAPLE : in std_logic_vector(0 to 0);
      Sl_DCDUPDATE : in std_logic_vector(0 to 0);
      Sl_DCDXERCAEN : in std_logic_vector(0 to 0);
      Sl_DCDXEROVEN : in std_logic_vector(0 to 0);
      Sl_DECODEBUSY : in std_logic_vector(0 to 0);
      Sl_DONE : in std_logic_vector(0 to 0);
      Sl_EXCEPTION : in std_logic_vector(0 to 0);
      Sl_EXEBLOCKINGMCO : in std_logic_vector(0 to 0);
      Sl_EXECRFIELD : in std_logic_vector(0 to 2);
      Sl_EXENONBLOCKINGMCO : in std_logic_vector(0 to 0);
      Sl_INSTRACK : in std_logic_vector(0 to 0);
      Sl_LOADWAIT : in std_logic_vector(0 to 0);
      Sl_RESULT : in std_logic_vector(0 to 31);
      Sl_RESULTVALID : in std_logic_vector(0 to 0);
      Sl_SLEEPNOTREADY : in std_logic_vector(0 to 0);
      Sl_XERCA : in std_logic_vector(0 to 0);
      Sl_XEROV : in std_logic_vector(0 to 0)
    );
  end component;

  attribute box_type of fcb_v10_0_wrapper: component is "black_box";

  component IBUF is
    port (
      I : in std_logic;
      O : out std_logic
    );
  end component;

  component OBUF is
    port (
      I : in std_logic;
      O : out std_logic
    );
  end component;

  -- Internal signals

  signal C405RSTCHIPRESETREQ : std_logic;
  signal C405RSTCORERESETREQ : std_logic;
  signal C405RSTSYSRESETREQ : std_logic;
  signal RSTC405RESETCHIP : std_logic;
  signal RSTC405RESETCORE : std_logic;
  signal RSTC405RESETSYS : std_logic;
  signal dcm_0_FB : std_logic;
  signal dcm_0_lock : std_logic;
  signal dcm_clk_s : std_logic;
  signal fcb_v10_0_APUFCMDECODED : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMDECUDI : std_logic_vector(0 to 2);
  signal fcb_v10_0_APUFCMDECUDIVALID : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMENDIAN : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMFLUSH : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMINSTRUCTION : std_logic_vector(0 to 31);
  signal fcb_v10_0_APUFCMINSTRVALID : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMLOADBYTEEN : std_logic_vector(0 to 3);
  signal fcb_v10_0_APUFCMLOADDATA : std_logic_vector(0 to 31);
  signal fcb_v10_0_APUFCMLOADDVALID : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMOPERANDVALID : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMRADATA : std_logic_vector(0 to 31);
  signal fcb_v10_0_APUFCMRBDATA : std_logic_vector(0 to 31);
  signal fcb_v10_0_APUFCMWRITEBACKOK : std_logic_vector(0 to 0);
  signal fcb_v10_0_APUFCMXERCA : std_logic_vector(0 to 0);
  signal fcb_v10_0_FCB_DECODED : std_logic;
  signal fcb_v10_0_FCB_DECUDI : std_logic_vector(0 to 2);
  signal fcb_v10_0_FCB_DECUDIVALID : std_logic;
  signal fcb_v10_0_FCB_ENDIAN : std_logic;
  signal fcb_v10_0_FCB_FLUSH : std_logic;
  signal fcb_v10_0_FCB_INSTRUCTION : std_logic_vector(0 to 31);
  signal fcb_v10_0_FCB_INSTRVALID : std_logic;
  signal fcb_v10_0_FCB_LOADBYTEEN : std_logic_vector(0 to 3);
  signal fcb_v10_0_FCB_LOADDATA : std_logic_vector(0 to 31);
  signal fcb_v10_0_FCB_LOADDVALID : std_logic;
  signal fcb_v10_0_FCB_OPERANDVALID : std_logic;
  signal fcb_v10_0_FCB_RADATA : std_logic_vector(0 to 31);
  signal fcb_v10_0_FCB_RBDATA : std_logic_vector(0 to 31);
  signal fcb_v10_0_FCB_RST : std_logic;
  signal fcb_v10_0_FCB_WRITEBACKOK : std_logic;
  signal fcb_v10_0_FCB_XERCA : std_logic;
  signal fcb_v10_0_FCMAPUCR : std_logic_vector(0 to 3);
  signal fcb_v10_0_FCMAPUDCDCREN : std_logic;
  signal fcb_v10_0_FCMAPUDCDFORCEALIGN : std_logic;
  signal fcb_v10_0_FCMAPUDCDFORCEBESTEERING : std_logic;
  signal fcb_v10_0_FCMAPUDCDFPUOP : std_logic;
  signal fcb_v10_0_FCMAPUDCDGPRWRITE : std_logic;
  signal fcb_v10_0_FCMAPUDCDLDSTBYTE : std_logic;
  signal fcb_v10_0_FCMAPUDCDLDSTDW : std_logic;
  signal fcb_v10_0_FCMAPUDCDLDSTHW : std_logic;
  signal fcb_v10_0_FCMAPUDCDLDSTQW : std_logic;
  signal fcb_v10_0_FCMAPUDCDLDSTWD : std_logic;
  signal fcb_v10_0_FCMAPUDCDLOAD : std_logic;
  signal fcb_v10_0_FCMAPUDCDPRIVOP : std_logic;
  signal fcb_v10_0_FCMAPUDCDRAEN : std_logic;
  signal fcb_v10_0_FCMAPUDCDRBEN : std_logic;
  signal fcb_v10_0_FCMAPUDCDSTORE : std_logic;
  signal fcb_v10_0_FCMAPUDCDTRAPBE : std_logic;
  signal fcb_v10_0_FCMAPUDCDTRAPLE : std_logic;
  signal fcb_v10_0_FCMAPUDCDUPDATE : std_logic;
  signal fcb_v10_0_FCMAPUDCDXERCAEN : std_logic;
  signal fcb_v10_0_FCMAPUDCDXEROVEN : std_logic;
  signal fcb_v10_0_FCMAPUDECODEBUSY : std_logic;
  signal fcb_v10_0_FCMAPUDONE : std_logic;
  signal fcb_v10_0_FCMAPUEXCEPTION : std_logic;
  signal fcb_v10_0_FCMAPUEXEBLOCKINGMCO : std_logic;
  signal fcb_v10_0_FCMAPUEXECRFIELD : std_logic_vector(0 to 2);
  signal fcb_v10_0_FCMAPUEXENONBLOCKINGMCO : std_logic;
  signal fcb_v10_0_FCMAPUINSTRACK : std_logic;
  signal fcb_v10_0_FCMAPULOADWAIT : std_logic;
  signal fcb_v10_0_FCMAPURESULT : std_logic_vector(0 to 31);
  signal fcb_v10_0_FCMAPURESULTVALID : std_logic;
  signal fcb_v10_0_FCMAPUSLEEPNOTREADY : std_logic;
  signal fcb_v10_0_FCMAPUXERCA : std_logic;
  signal fcb_v10_0_FCMAPUXEROV : std_logic;
  signal fcb_v10_0_Sl_CR : std_logic_vector(0 to 3);
  signal fcb_v10_0_Sl_DCDCREN : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDFORCEALIGN : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDFORCEBESTEERING : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDFPUOP : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDGPRWRITE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDLDSTBYTE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDLDSTDW : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDLDSTHW : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDLDSTQW : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDLDSTWD : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDLOAD : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDPRIVOP : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDRAEN : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDRBEN : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDSTORE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDTRAPBE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDTRAPLE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDUPDATE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDXERCAEN : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DCDXEROVEN : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DECODEBUSY : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_DONE : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_EXCEPTION : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_EXEBLOCKINGMCO : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_EXECRFIELD : std_logic_vector(0 to 2);
  signal fcb_v10_0_Sl_EXENONBLOCKINGMCO : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_INSTRACK : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_LOADWAIT : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_RESULT : std_logic_vector(0 to 31);
  signal fcb_v10_0_Sl_RESULTVALID : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_SLEEPNOTREADY : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_XERCA : std_logic_vector(0 to 0);
  signal fcb_v10_0_Sl_XEROV : std_logic_vector(0 to 0);
  signal fpga_0_LCD_10Bit_GPIO_GPIO_d_out : std_logic_vector(0 to 9);
  signal fpga_0_LEDs_4Bit_GPIO_d_out : std_logic_vector(0 to 3);
  signal fpga_0_RS232_RX : std_logic;
  signal fpga_0_RS232_TX : std_logic;
  signal jtagppc_0_0_C405JTGTDO : std_logic;
  signal jtagppc_0_0_JTGC405TCK : std_logic;
  signal jtagppc_0_0_JTGC405TDI : std_logic;
  signal jtagppc_0_0_JTGC405TMS : std_logic;
  signal jtagppc_0_0_JTGC405TRSTNEG : std_logic;
  signal net_gnd0 : std_logic;
  signal net_gnd1 : std_logic_vector(0 to 0);
  signal net_gnd10 : std_logic_vector(0 to 9);
  signal net_gnd3 : std_logic_vector(0 to 2);
  signal net_gnd32 : std_logic_vector(0 to 31);
  signal net_gnd4 : std_logic_vector(0 to 3);
  signal net_gnd64 : std_logic_vector(0 to 63);
  signal net_gnd8 : std_logic_vector(0 to 7);
  signal net_vcc0 : std_logic;
  signal net_vcc1 : std_logic_vector(0 to 0);
  signal net_vcc3 : std_logic_vector(0 to 2);
  signal opb_M_ABus : std_logic_vector(0 to 31);
  signal opb_M_BE : std_logic_vector(0 to 3);
  signal opb_M_DBus : std_logic_vector(0 to 31);
  signal opb_M_RNW : std_logic_vector(0 to 0);
  signal opb_M_busLock : std_logic_vector(0 to 0);
  signal opb_M_request : std_logic_vector(0 to 0);
  signal opb_M_select : std_logic_vector(0 to 0);
  signal opb_M_seqAddr : std_logic_vector(0 to 0);
  signal opb_OPB_ABus : std_logic_vector(0 to 31);
  signal opb_OPB_BE : std_logic_vector(0 to 3);
  signal opb_OPB_DBus : std_logic_vector(0 to 31);
  signal opb_OPB_MGrant : std_logic_vector(0 to 0);
  signal opb_OPB_RNW : std_logic;
  signal opb_OPB_Rst : std_logic;
  signal opb_OPB_errAck : std_logic;
  signal opb_OPB_retry : std_logic;
  signal opb_OPB_select : std_logic;
  signal opb_OPB_seqAddr : std_logic;
  signal opb_OPB_timeout : std_logic;
  signal opb_OPB_xferAck : std_logic;
  signal opb_Sl_DBus : std_logic_vector(0 to 95);
  signal opb_Sl_errAck : std_logic_vector(0 to 2);
  signal opb_Sl_retry : std_logic_vector(0 to 2);
  signal opb_Sl_toutSup : std_logic_vector(0 to 2);
  signal opb_Sl_xferAck : std_logic_vector(0 to 2);
  signal plb_M_ABus : std_logic_vector(0 to 63);
  signal plb_M_BE : std_logic_vector(0 to 15);
  signal plb_M_MSize : std_logic_vector(0 to 3);
  signal plb_M_RNW : std_logic_vector(0 to 1);
  signal plb_M_abort : std_logic_vector(0 to 1);
  signal plb_M_busLock : std_logic_vector(0 to 1);
  signal plb_M_compress : std_logic_vector(0 to 1);
  signal plb_M_guarded : std_logic_vector(0 to 1);
  signal plb_M_lockErr : std_logic_vector(0 to 1);
  signal plb_M_ordered : std_logic_vector(0 to 1);
  signal plb_M_priority : std_logic_vector(0 to 3);
  signal plb_M_rdBurst : std_logic_vector(0 to 1);
  signal plb_M_request : std_logic_vector(0 to 1);
  signal plb_M_size : std_logic_vector(0 to 7);
  signal plb_M_type : std_logic_vector(0 to 5);
  signal plb_M_wrBurst : std_logic_vector(0 to 1);
  signal plb_M_wrDBus : std_logic_vector(0 to 127);
  signal plb_PLB2OPB_rearb : std_logic_vector(0 to 1);
  signal plb_PLB_ABus : std_logic_vector(0 to 31);
  signal plb_PLB_BE : std_logic_vector(0 to 7);
  signal plb_PLB_MAddrAck : std_logic_vector(0 to 1);
  signal plb_PLB_MBusy : std_logic_vector(0 to 1);
  signal plb_PLB_MErr : std_logic_vector(0 to 1);
  signal plb_PLB_MRdBTerm : std_logic_vector(0 to 1);
  signal plb_PLB_MRdDAck : std_logic_vector(0 to 1);
  signal plb_PLB_MRdDBus : std_logic_vector(0 to 127);
  signal plb_PLB_MRdWdAddr : std_logic_vector(0 to 7);
  signal plb_PLB_MRearbitrate : std_logic_vector(0 to 1);
  signal plb_PLB_MSSize : std_logic_vector(0 to 3);
  signal plb_PLB_MSize : std_logic_vector(0 to 1);
  signal plb_PLB_MWrBTerm : std_logic_vector(0 to 1);
  signal plb_PLB_MWrDAck : std_logic_vector(0 to 1);
  signal plb_PLB_PAValid : std_logic;
  signal plb_PLB_RNW : std_logic;
  signal plb_PLB_Rst : std_logic;
  signal plb_PLB_SAValid : std_logic;
  signal plb_PLB_SMBusy : std_logic_vector(0 to 1);
  signal plb_PLB_SMErr : std_logic_vector(0 to 1);
  signal plb_PLB_abort : std_logic;
  signal plb_PLB_busLock : std_logic;
  signal plb_PLB_compress : std_logic;
  signal plb_PLB_guarded : std_logic;
  signal plb_PLB_lockErr : std_logic;
  signal plb_PLB_masterID : std_logic_vector(0 to 0);
  signal plb_PLB_ordered : std_logic;
  signal plb_PLB_pendPri : std_logic_vector(0 to 1);
  signal plb_PLB_pendReq : std_logic;
  signal plb_PLB_rdBurst : std_logic;
  signal plb_PLB_rdPrim : std_logic;
  signal plb_PLB_reqPri : std_logic_vector(0 to 1);
  signal plb_PLB_size : std_logic_vector(0 to 3);
  signal plb_PLB_type : std_logic_vector(0 to 2);
  signal plb_PLB_wrBurst : std_logic;
  signal plb_PLB_wrDBus : std_logic_vector(0 to 63);
  signal plb_PLB_wrPrim : std_logic;
  signal plb_Sl_MBusy : std_logic_vector(0 to 3);
  signal plb_Sl_MErr : std_logic_vector(0 to 3);
  signal plb_Sl_SSize : std_logic_vector(0 to 3);
  signal plb_Sl_addrAck : std_logic_vector(0 to 1);
  signal plb_Sl_rdBTerm : std_logic_vector(0 to 1);
  signal plb_Sl_rdComp : std_logic_vector(0 to 1);
  signal plb_Sl_rdDAck : std_logic_vector(0 to 1);
  signal plb_Sl_rdDBus : std_logic_vector(0 to 127);
  signal plb_Sl_rdWdAddr : std_logic_vector(0 to 7);
  signal plb_Sl_rearbitrate : std_logic_vector(0 to 1);
  signal plb_Sl_wait : std_logic_vector(0 to 1);
  signal plb_Sl_wrBTerm : std_logic_vector(0 to 1);
  signal plb_Sl_wrComp : std_logic_vector(0 to 1);
  signal plb_Sl_wrDAck : std_logic_vector(0 to 1);
  signal plb_bram_if_cntlr_1_port_BRAM_Addr : std_logic_vector(0 to 31);
  signal plb_bram_if_cntlr_1_port_BRAM_Clk : std_logic;
  signal plb_bram_if_cntlr_1_port_BRAM_Din : std_logic_vector(0 to 63);
  signal plb_bram_if_cntlr_1_port_BRAM_Dout : std_logic_vector(0 to 63);
  signal plb_bram_if_cntlr_1_port_BRAM_EN : std_logic;
  signal plb_bram_if_cntlr_1_port_BRAM_Rst : std_logic;
  signal plb_bram_if_cntlr_1_port_BRAM_WEN : std_logic_vector(0 to 7);
  signal proc_clk_s : std_logic;
  signal sys_bus_reset : std_logic_vector(0 to 0);
  signal sys_clk_s : std_logic;
  signal sys_rst_s : std_logic;

begin

  -- Internal assignments

  plb_PLB2OPB_rearb(1 to 1) <= B"0";
  net_gnd0 <= '0';
  net_gnd1(0 to 0) <= B"0";
  net_gnd10(0 to 9) <= B"0000000000";
  net_gnd3(0 to 2) <= B"000";
  net_gnd32(0 to 31) <= B"00000000000000000000000000000000";
  net_gnd4(0 to 3) <= B"0000";
  net_gnd64(0 to 63) <= B"0000000000000000000000000000000000000000000000000000000000000000";
  net_gnd8(0 to 7) <= B"00000000";
  net_vcc0 <= '1';
  net_vcc1(0 to 0) <= B"1";
  net_vcc3(0 to 2) <= B"111";

  ppc405_0 : ppc405_0_wrapper
    port map (
      C405CPMCORESLEEPREQ => open,
      C405CPMMSRCE => open,
      C405CPMMSREE => open,
      C405CPMTIMERIRQ => open,
      C405CPMTIMERRESETREQ => open,
      C405XXXMACHINECHECK => open,
      CPMC405CLOCK => proc_clk_s,
      CPMC405CORECLKINACTIVE => net_gnd0,
      CPMC405CPUCLKEN => net_vcc0,
      CPMC405JTAGCLKEN => net_vcc0,
      CPMC405TIMERCLKEN => net_vcc0,
      CPMC405TIMERTICK => net_vcc0,
      MCBCPUCLKEN => net_vcc0,
      MCBTIMEREN => net_vcc0,
      MCPPCRST => net_vcc0,
      PLBCLK => sys_clk_s,
      CPMDCRCLK => net_vcc0,
      CPMFCMCLK => proc_clk_s,
      C405RSTCHIPRESETREQ => C405RSTCHIPRESETREQ,
      C405RSTCORERESETREQ => C405RSTCORERESETREQ,
      C405RSTSYSRESETREQ => C405RSTSYSRESETREQ,
      RSTC405RESETCHIP => RSTC405RESETCHIP,
      RSTC405RESETCORE => RSTC405RESETCORE,
      RSTC405RESETSYS => RSTC405RESETSYS,
      APUFCMDECODED => fcb_v10_0_APUFCMDECODED(0),
      APUFCMDECUDI => fcb_v10_0_APUFCMDECUDI,
      APUFCMDECUDIVALID => fcb_v10_0_APUFCMDECUDIVALID(0),
      APUFCMENDIAN => fcb_v10_0_APUFCMENDIAN(0),
      APUFCMFLUSH => fcb_v10_0_APUFCMFLUSH(0),
      APUFCMINSTRUCTION => fcb_v10_0_APUFCMINSTRUCTION,
      APUFCMINSTRVALID => fcb_v10_0_APUFCMINSTRVALID(0),
      APUFCMLOADBYTEEN => fcb_v10_0_APUFCMLOADBYTEEN,
      APUFCMLOADDATA => fcb_v10_0_APUFCMLOADDATA,
      APUFCMLOADDVALID => fcb_v10_0_APUFCMLOADDVALID(0),
      APUFCMOPERANDVALID => fcb_v10_0_APUFCMOPERANDVALID(0),
      APUFCMRADATA => fcb_v10_0_APUFCMRADATA,
      APUFCMRBDATA => fcb_v10_0_APUFCMRBDATA,
      APUFCMWRITEBACKOK => fcb_v10_0_APUFCMWRITEBACKOK(0),
      APUFCMXERCA => fcb_v10_0_APUFCMXERCA(0),
      FCMAPUCR => fcb_v10_0_FCMAPUCR,
      FCMAPUDCDCREN => fcb_v10_0_FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN => fcb_v10_0_FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING => fcb_v10_0_FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP => fcb_v10_0_FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE => fcb_v10_0_FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE => fcb_v10_0_FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW => fcb_v10_0_FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW => fcb_v10_0_FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW => fcb_v10_0_FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD => fcb_v10_0_FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD => fcb_v10_0_FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP => fcb_v10_0_FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN => fcb_v10_0_FCMAPUDCDRAEN,
      FCMAPUDCDRBEN => fcb_v10_0_FCMAPUDCDRBEN,
      FCMAPUDCDSTORE => fcb_v10_0_FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE => fcb_v10_0_FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE => fcb_v10_0_FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE => fcb_v10_0_FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN => fcb_v10_0_FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN => fcb_v10_0_FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY => fcb_v10_0_FCMAPUDECODEBUSY,
      FCMAPUDONE => fcb_v10_0_FCMAPUDONE,
      FCMAPUEXCEPTION => fcb_v10_0_FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO => fcb_v10_0_FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD => fcb_v10_0_FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO => fcb_v10_0_FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK => fcb_v10_0_FCMAPUINSTRACK,
      FCMAPULOADWAIT => fcb_v10_0_FCMAPULOADWAIT,
      FCMAPURESULT => fcb_v10_0_FCMAPURESULT,
      FCMAPURESULTVALID => fcb_v10_0_FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY => fcb_v10_0_FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA => fcb_v10_0_FCMAPUXERCA,
      FCMAPUXEROV => fcb_v10_0_FCMAPUXEROV,
      C405PLBICUABUS => plb_M_ABus(32 to 63),
      C405PLBICUBE => plb_M_BE(8 to 15),
      C405PLBICURNW => plb_M_RNW(1),
      C405PLBICUABORT => plb_M_abort(1),
      C405PLBICUBUSLOCK => plb_M_busLock(1),
      C405PLBICUU0ATTR => plb_M_compress(1),
      C405PLBICUGUARDED => plb_M_guarded(1),
      C405PLBICULOCKERR => plb_M_lockErr(1),
      C405PLBICUMSIZE => plb_M_MSize(2 to 3),
      C405PLBICUORDERED => plb_M_ordered(1),
      C405PLBICUPRIORITY => plb_M_priority(2 to 3),
      C405PLBICURDBURST => plb_M_rdBurst(1),
      C405PLBICUREQUEST => plb_M_request(1),
      C405PLBICUSIZE => plb_M_size(4 to 7),
      C405PLBICUTYPE => plb_M_type(3 to 5),
      C405PLBICUWRBURST => plb_M_wrBurst(1),
      C405PLBICUWRDBUS => plb_M_wrDBus(64 to 127),
      C405PLBICUCACHEABLE => open,
      PLBC405ICUADDRACK => plb_PLB_MAddrAck(1),
      PLBC405ICUBUSY => plb_PLB_MBusy(1),
      PLBC405ICUERR => plb_PLB_MErr(1),
      PLBC405ICURDBTERM => plb_PLB_MRdBTerm(1),
      PLBC405ICURDDACK => plb_PLB_MRdDAck(1),
      PLBC405ICURDDBUS => plb_PLB_MRdDBus(64 to 127),
      PLBC405ICURDWDADDR => plb_PLB_MRdWdAddr(4 to 7),
      PLBC405ICUREARBITRATE => plb_PLB_MRearbitrate(1),
      PLBC405ICUWRBTERM => plb_PLB_MWrBTerm(1),
      PLBC405ICUWRDACK => plb_PLB_MWrDAck(1),
      PLBC405ICUSSIZE => plb_PLB_MSSize(2 to 3),
      PLBC405ICUSERR => plb_PLB_SMErr(1),
      PLBC405ICUSBUSYS => plb_PLB_SMBusy(1),
      C405PLBDCUABUS => plb_M_ABus(0 to 31),
      C405PLBDCUBE => plb_M_BE(0 to 7),
      C405PLBDCURNW => plb_M_RNW(0),
      C405PLBDCUABORT => plb_M_abort(0),
      C405PLBDCUBUSLOCK => plb_M_busLock(0),
      C405PLBDCUU0ATTR => plb_M_compress(0),
      C405PLBDCUGUARDED => plb_M_guarded(0),
      C405PLBDCULOCKERR => plb_M_lockErr(0),
      C405PLBDCUMSIZE => plb_M_MSize(0 to 1),
      C405PLBDCUORDERED => plb_M_ordered(0),
      C405PLBDCUPRIORITY => plb_M_priority(0 to 1),
      C405PLBDCURDBURST => plb_M_rdBurst(0),
      C405PLBDCUREQUEST => plb_M_request(0),
      C405PLBDCUSIZE => plb_M_size(0 to 3),
      C405PLBDCUTYPE => plb_M_type(0 to 2),
      C405PLBDCUWRBURST => plb_M_wrBurst(0),
      C405PLBDCUWRDBUS => plb_M_wrDBus(0 to 63),
      C405PLBDCUCACHEABLE => open,
      C405PLBDCUWRITETHRU => open,
      PLBC405DCUADDRACK => plb_PLB_MAddrAck(0),
      PLBC405DCUBUSY => plb_PLB_MBusy(0),
      PLBC405DCUERR => plb_PLB_MErr(0),
      PLBC405DCURDBTERM => plb_PLB_MRdBTerm(0),
      PLBC405DCURDDACK => plb_PLB_MRdDAck(0),
      PLBC405DCURDDBUS => plb_PLB_MRdDBus(0 to 63),
      PLBC405DCURDWDADDR => plb_PLB_MRdWdAddr(0 to 3),
      PLBC405DCUREARBITRATE => plb_PLB_MRearbitrate(0),
      PLBC405DCUWRBTERM => plb_PLB_MWrBTerm(0),
      PLBC405DCUWRDACK => plb_PLB_MWrDAck(0),
      PLBC405DCUSSIZE => plb_PLB_MSSize(0 to 1),
      PLBC405DCUSERR => plb_PLB_SMErr(0),
      PLBC405DCUSBUSYS => plb_PLB_SMBusy(0),
      BRAMDSOCMCLK => net_vcc0,
      BRAMDSOCMRDDBUS => net_gnd32,
      DSARCVALUE => net_gnd8,
      DSCNTLVALUE => net_gnd8,
      DSOCMBRAMABUS => open,
      DSOCMBRAMBYTEWRITE => open,
      DSOCMBRAMEN => open,
      DSOCMBRAMWRDBUS => open,
      DSOCMBUSY => open,
      DSOCMRDADDRVALID => open,
      DSOCMWRADDRVALID => open,
      DSOCMRWCOMPLETE => net_gnd0,
      BRAMISOCMCLK => net_vcc0,
      BRAMISOCMRDDBUS => net_gnd64,
      BRAMISOCMDCRRDDBUS => net_gnd32,
      ISARCVALUE => net_gnd8,
      ISCNTLVALUE => net_gnd8,
      ISOCMBRAMEN => open,
      ISOCMBRAMEVENWRITEEN => open,
      ISOCMBRAMODDWRITEEN => open,
      ISOCMBRAMRDABUS => open,
      ISOCMBRAMWRABUS => open,
      ISOCMBRAMWRDBUS => open,
      ISOCMDCRBRAMEVENEN => open,
      ISOCMDCRBRAMODDEN => open,
      ISOCMDCRBRAMRDSELECT => open,
      DCREMACABUS => open,
      DCREMACCLK => open,
      DCREMACDBUS => open,
      DCREMACENABLER => open,
      DCREMACREAD => open,
      DCREMACWRITE => open,
      EMACDCRACK => net_gnd0,
      EMACDCRDBUS => net_gnd32,
      EXTDCRABUS => open,
      EXTDCRDBUSOUT => open,
      EXTDCRREAD => open,
      EXTDCRWRITE => open,
      EXTDCRACK => net_gnd0,
      EXTDCRDBUSIN => net_gnd32,
      EICC405CRITINPUTIRQ => net_gnd0,
      EICC405EXTINPUTIRQ => net_gnd0,
      C405JTGCAPTUREDR => open,
      C405JTGEXTEST => open,
      C405JTGPGMOUT => open,
      C405JTGSHIFTDR => open,
      C405JTGTDO => jtagppc_0_0_C405JTGTDO,
      C405JTGTDOEN => open,
      C405JTGUPDATEDR => open,
      MCBJTAGEN => net_vcc0,
      JTGC405BNDSCANTDO => net_gnd0,
      JTGC405TCK => jtagppc_0_0_JTGC405TCK,
      JTGC405TDI => jtagppc_0_0_JTGC405TDI,
      JTGC405TMS => jtagppc_0_0_JTGC405TMS,
      JTGC405TRSTNEG => jtagppc_0_0_JTGC405TRSTNEG,
      C405DBGMSRWE => open,
      C405DBGSTOPACK => open,
      C405DBGWBCOMPLETE => open,
      C405DBGWBFULL => open,
      C405DBGWBIAR => open,
      DBGC405DEBUGHALT => net_gnd0,
      DBGC405EXTBUSHOLDACK => net_gnd0,
      DBGC405UNCONDDEBUGEVENT => net_gnd0,
      C405DBGLOADDATAONAPUDBUS => open,
      C405TRCCYCLE => open,
      C405TRCEVENEXECUTIONSTATUS => open,
      C405TRCODDEXECUTIONSTATUS => open,
      C405TRCTRACESTATUS => open,
      C405TRCTRIGGEREVENTOUT => open,
      C405TRCTRIGGEREVENTTYPE => open,
      TRCC405TRACEDISABLE => net_gnd0,
      TRCC405TRIGGEREVENTIN => net_gnd0
    );

  jtagppc_0 : jtagppc_0_wrapper
    port map (
      TRSTNEG => net_vcc0,
      HALTNEG0 => net_vcc0,
      DBGC405DEBUGHALT0 => open,
      HALTNEG1 => net_vcc0,
      DBGC405DEBUGHALT1 => open,
      C405JTGTDO0 => jtagppc_0_0_C405JTGTDO,
      C405JTGTDOEN0 => net_gnd0,
      JTGC405TCK0 => jtagppc_0_0_JTGC405TCK,
      JTGC405TDI0 => jtagppc_0_0_JTGC405TDI,
      JTGC405TMS0 => jtagppc_0_0_JTGC405TMS,
      JTGC405TRSTNEG0 => jtagppc_0_0_JTGC405TRSTNEG,
      C405JTGTDO1 => net_gnd0,
      C405JTGTDOEN1 => net_gnd0,
      JTGC405TCK1 => open,
      JTGC405TDI1 => open,
      JTGC405TMS1 => open,
      JTGC405TRSTNEG1 => open
    );

  reset_block : reset_block_wrapper
    port map (
      Slowest_sync_clk => sys_clk_s,
      Ext_Reset_In => sys_rst_s,
      Aux_Reset_In => net_gnd0,
      Core_Reset_Req => C405RSTCORERESETREQ,
      Chip_Reset_Req => C405RSTCHIPRESETREQ,
      System_Reset_Req => C405RSTSYSRESETREQ,
      Dcm_locked => dcm_0_lock,
      Rstc405resetcore => RSTC405RESETCORE,
      Rstc405resetchip => RSTC405RESETCHIP,
      Rstc405resetsys => RSTC405RESETSYS,
      Bus_Struct_Reset => sys_bus_reset(0 to 0),
      Peripheral_Reset => open
    );

  plb : plb_wrapper
    port map (
      PLB_Clk => sys_clk_s,
      SYS_Rst => sys_bus_reset(0),
      PLB_Rst => plb_PLB_Rst,
      PLB_dcrAck => open,
      PLB_dcrDBus => open,
      DCR_ABus => net_gnd10,
      DCR_DBus => net_gnd32,
      DCR_Read => net_gnd0,
      DCR_Write => net_gnd0,
      M_ABus => plb_M_ABus,
      M_BE => plb_M_BE,
      M_RNW => plb_M_RNW,
      M_abort => plb_M_abort,
      M_busLock => plb_M_busLock,
      M_compress => plb_M_compress,
      M_guarded => plb_M_guarded,
      M_lockErr => plb_M_lockErr,
      M_MSize => plb_M_MSize,
      M_ordered => plb_M_ordered,
      M_priority => plb_M_priority,
      M_rdBurst => plb_M_rdBurst,
      M_request => plb_M_request,
      M_size => plb_M_size,
      M_type => plb_M_type,
      M_wrBurst => plb_M_wrBurst,
      M_wrDBus => plb_M_wrDBus,
      Sl_addrAck => plb_Sl_addrAck,
      Sl_MErr => plb_Sl_MErr,
      Sl_MBusy => plb_Sl_MBusy,
      Sl_rdBTerm => plb_Sl_rdBTerm,
      Sl_rdComp => plb_Sl_rdComp,
      Sl_rdDAck => plb_Sl_rdDAck,
      Sl_rdDBus => plb_Sl_rdDBus,
      Sl_rdWdAddr => plb_Sl_rdWdAddr,
      Sl_rearbitrate => plb_Sl_rearbitrate,
      Sl_SSize => plb_Sl_SSize,
      Sl_wait => plb_Sl_wait,
      Sl_wrBTerm => plb_Sl_wrBTerm,
      Sl_wrComp => plb_Sl_wrComp,
      Sl_wrDAck => plb_Sl_wrDAck,
      PLB_ABus => plb_PLB_ABus,
      PLB_BE => plb_PLB_BE,
      PLB_MAddrAck => plb_PLB_MAddrAck,
      PLB_MBusy => plb_PLB_MBusy,
      PLB_MErr => plb_PLB_MErr,
      PLB_MRdBTerm => plb_PLB_MRdBTerm,
      PLB_MRdDAck => plb_PLB_MRdDAck,
      PLB_MRdDBus => plb_PLB_MRdDBus,
      PLB_MRdWdAddr => plb_PLB_MRdWdAddr,
      PLB_MRearbitrate => plb_PLB_MRearbitrate,
      PLB_MWrBTerm => plb_PLB_MWrBTerm,
      PLB_MWrDAck => plb_PLB_MWrDAck,
      PLB_MSSize => plb_PLB_MSSize,
      PLB_PAValid => plb_PLB_PAValid,
      PLB_RNW => plb_PLB_RNW,
      PLB_SAValid => plb_PLB_SAValid,
      PLB_abort => plb_PLB_abort,
      PLB_busLock => plb_PLB_busLock,
      PLB_compress => plb_PLB_compress,
      PLB_guarded => plb_PLB_guarded,
      PLB_lockErr => plb_PLB_lockErr,
      PLB_masterID => plb_PLB_masterID(0 to 0),
      PLB_MSize => plb_PLB_MSize,
      PLB_ordered => plb_PLB_ordered,
      PLB_pendPri => plb_PLB_pendPri,
      PLB_pendReq => plb_PLB_pendReq,
      PLB_rdBurst => plb_PLB_rdBurst,
      PLB_rdPrim => plb_PLB_rdPrim,
      PLB_reqPri => plb_PLB_reqPri,
      PLB_size => plb_PLB_size,
      PLB_type => plb_PLB_type,
      PLB_wrBurst => plb_PLB_wrBurst,
      PLB_wrDBus => plb_PLB_wrDBus,
      PLB_wrPrim => plb_PLB_wrPrim,
      PLB_SaddrAck => open,
      PLB_SMErr => plb_PLB_SMErr,
      PLB_SMBusy => plb_PLB_SMBusy,
      PLB_SrdBTerm => open,
      PLB_SrdComp => open,
      PLB_SrdDAck => open,
      PLB_SrdDBus => open,
      PLB_SrdWdAddr => open,
      PLB_Srearbitrate => open,
      PLB_Sssize => open,
      PLB_Swait => open,
      PLB_SwrBTerm => open,
      PLB_SwrComp => open,
      PLB_SwrDAck => open,
      PLB2OPB_rearb => plb_PLB2OPB_rearb,
      ArbAddrVldReg => open,
      Bus_Error_Det => open
    );

  opb : opb_wrapper
    port map (
      OPB_Clk => sys_clk_s,
      OPB_Rst => opb_OPB_Rst,
      SYS_Rst => sys_bus_reset(0),
      Debug_SYS_Rst => net_gnd0,
      WDT_Rst => net_gnd0,
      M_ABus => opb_M_ABus,
      M_BE => opb_M_BE,
      M_beXfer => net_gnd1(0 to 0),
      M_busLock => opb_M_busLock(0 to 0),
      M_DBus => opb_M_DBus,
      M_DBusEn => net_gnd1(0 to 0),
      M_DBusEn32_63 => net_vcc1(0 to 0),
      M_dwXfer => net_gnd1(0 to 0),
      M_fwXfer => net_gnd1(0 to 0),
      M_hwXfer => net_gnd1(0 to 0),
      M_request => opb_M_request(0 to 0),
      M_RNW => opb_M_RNW(0 to 0),
      M_select => opb_M_select(0 to 0),
      M_seqAddr => opb_M_seqAddr(0 to 0),
      Sl_beAck => net_gnd3,
      Sl_DBus => opb_Sl_DBus,
      Sl_DBusEn => net_vcc3,
      Sl_DBusEn32_63 => net_vcc3,
      Sl_errAck => opb_Sl_errAck,
      Sl_dwAck => net_gnd3,
      Sl_fwAck => net_gnd3,
      Sl_hwAck => net_gnd3,
      Sl_retry => opb_Sl_retry,
      Sl_toutSup => opb_Sl_toutSup,
      Sl_xferAck => opb_Sl_xferAck,
      OPB_MRequest => open,
      OPB_ABus => opb_OPB_ABus,
      OPB_BE => opb_OPB_BE,
      OPB_beXfer => open,
      OPB_beAck => open,
      OPB_busLock => open,
      OPB_rdDBus => open,
      OPB_wrDBus => open,
      OPB_DBus => opb_OPB_DBus,
      OPB_errAck => opb_OPB_errAck,
      OPB_dwAck => open,
      OPB_dwXfer => open,
      OPB_fwAck => open,
      OPB_fwXfer => open,
      OPB_hwAck => open,
      OPB_hwXfer => open,
      OPB_MGrant => opb_OPB_MGrant(0 to 0),
      OPB_pendReq => open,
      OPB_retry => opb_OPB_retry,
      OPB_RNW => opb_OPB_RNW,
      OPB_select => opb_OPB_select,
      OPB_seqAddr => opb_OPB_seqAddr,
      OPB_timeout => opb_OPB_timeout,
      OPB_toutSup => open,
      OPB_xferAck => opb_OPB_xferAck
    );

  plb2opb : plb2opb_wrapper
    port map (
      PLB_Clk => sys_clk_s,
      OPB_Clk => sys_clk_s,
      PLB_Rst => plb_PLB_Rst,
      OPB_Rst => opb_OPB_Rst,
      Bus_Error_Det => open,
      BGI_Trans_Abort => open,
      BGO_dcrAck => open,
      BGO_dcrDBus => open,
      DCR_ABus => net_gnd10,
      DCR_DBus => net_gnd32,
      DCR_Read => net_gnd0,
      DCR_Write => net_gnd0,
      BGO_addrAck => plb_Sl_addrAck(0),
      BGO_MErr => plb_Sl_MErr(0 to 1),
      BGO_MBusy => plb_Sl_MBusy(0 to 1),
      BGO_rdBTerm => plb_Sl_rdBTerm(0),
      BGO_rdComp => plb_Sl_rdComp(0),
      BGO_rdDAck => plb_Sl_rdDAck(0),
      BGO_rdDBus => plb_Sl_rdDBus(0 to 63),
      BGO_rdWdAddr => plb_Sl_rdWdAddr(0 to 3),
      BGO_rearbitrate => plb_Sl_rearbitrate(0),
      BGO_SSize => plb_Sl_SSize(0 to 1),
      BGO_wait => plb_Sl_wait(0),
      BGO_wrBTerm => plb_Sl_wrBTerm(0),
      BGO_wrComp => plb_Sl_wrComp(0),
      BGO_wrDAck => plb_Sl_wrDAck(0),
      PLB_abort => plb_PLB_abort,
      PLB_ABus => plb_PLB_ABus,
      PLB_BE => plb_PLB_BE,
      PLB_busLock => plb_PLB_busLock,
      PLB_compress => plb_PLB_compress,
      PLB_guarded => plb_PLB_guarded,
      PLB_lockErr => plb_PLB_lockErr,
      PLB_masterID => plb_PLB_masterID(0 to 0),
      PLB_MSize => plb_PLB_MSize,
      PLB_ordered => plb_PLB_ordered,
      PLB_PAValid => plb_PLB_PAValid,
      PLB_rdBurst => plb_PLB_rdBurst,
      PLB_rdPrim => plb_PLB_rdPrim,
      PLB_RNW => plb_PLB_RNW,
      PLB_SAValid => plb_PLB_SAValid,
      PLB_size => plb_PLB_size,
      PLB_type => plb_PLB_type,
      PLB_wrBurst => plb_PLB_wrBurst,
      PLB_wrDBus => plb_PLB_wrDBus,
      PLB_wrPrim => plb_PLB_wrPrim,
      PLB2OPB_rearb => plb_PLB2OPB_rearb(0),
      BGO_ABus => opb_M_ABus,
      BGO_BE => opb_M_BE,
      BGO_busLock => opb_M_busLock(0),
      BGO_DBus => opb_M_DBus,
      BGO_request => opb_M_request(0),
      BGO_RNW => opb_M_RNW(0),
      BGO_select => opb_M_select(0),
      BGO_seqAddr => opb_M_seqAddr(0),
      OPB_DBus => opb_OPB_DBus,
      OPB_errAck => opb_OPB_errAck,
      OPB_MnGrant => opb_OPB_MGrant(0),
      OPB_retry => opb_OPB_retry,
      OPB_timeout => opb_OPB_timeout,
      OPB_xferAck => opb_OPB_xferAck
    );

  rs232 : rs232_wrapper
    port map (
      OPB_Clk => sys_clk_s,
      OPB_Rst => opb_OPB_Rst,
      Interrupt => open,
      OPB_ABus => opb_OPB_ABus,
      OPB_BE => opb_OPB_BE,
      OPB_RNW => opb_OPB_RNW,
      OPB_select => opb_OPB_select,
      OPB_seqAddr => opb_OPB_seqAddr,
      OPB_DBus => opb_OPB_DBus,
      UART_DBus => opb_Sl_DBus(0 to 31),
      UART_errAck => opb_Sl_errAck(0),
      UART_retry => opb_Sl_retry(0),
      UART_toutSup => opb_Sl_toutSup(0),
      UART_xferAck => opb_Sl_xferAck(0),
      RX => fpga_0_RS232_RX,
      TX => fpga_0_RS232_TX
    );

  leds_4bit : leds_4bit_wrapper
    port map (
      OPB_ABus => opb_OPB_ABus,
      OPB_BE => opb_OPB_BE,
      OPB_Clk => sys_clk_s,
      OPB_DBus => opb_OPB_DBus,
      OPB_RNW => opb_OPB_RNW,
      OPB_Rst => opb_OPB_Rst,
      OPB_select => opb_OPB_select,
      OPB_seqAddr => opb_OPB_seqAddr,
      Sln_DBus => opb_Sl_DBus(32 to 63),
      Sln_errAck => opb_Sl_errAck(1),
      Sln_retry => opb_Sl_retry(1),
      Sln_toutSup => opb_Sl_toutSup(1),
      Sln_xferAck => opb_Sl_xferAck(1),
      IP2INTC_Irpt => open,
      GPIO_in => net_gnd4,
      GPIO_d_out => fpga_0_LEDs_4Bit_GPIO_d_out,
      GPIO_t_out => open,
      GPIO2_in => net_gnd4,
      GPIO2_d_out => open,
      GPIO2_t_out => open,
      GPIO_IO_I => net_gnd4,
      GPIO_IO_O => open,
      GPIO_IO_T => open,
      GPIO2_IO_I => net_gnd4,
      GPIO2_IO_O => open,
      GPIO2_IO_T => open
    );

  lcd_10bit_gpio : lcd_10bit_gpio_wrapper
    port map (
      OPB_ABus => opb_OPB_ABus,
      OPB_BE => opb_OPB_BE,
      OPB_Clk => sys_clk_s,
      OPB_DBus => opb_OPB_DBus,
      OPB_RNW => opb_OPB_RNW,
      OPB_Rst => opb_OPB_Rst,
      OPB_select => opb_OPB_select,
      OPB_seqAddr => opb_OPB_seqAddr,
      Sln_DBus => opb_Sl_DBus(64 to 95),
      Sln_errAck => opb_Sl_errAck(2),
      Sln_retry => opb_Sl_retry(2),
      Sln_toutSup => opb_Sl_toutSup(2),
      Sln_xferAck => opb_Sl_xferAck(2),
      IP2INTC_Irpt => open,
      GPIO_in => net_gnd10,
      GPIO_d_out => fpga_0_LCD_10Bit_GPIO_GPIO_d_out,
      GPIO_t_out => open,
      GPIO2_in => net_gnd10,
      GPIO2_d_out => open,
      GPIO2_t_out => open,
      GPIO_IO_I => net_gnd10,
      GPIO_IO_O => open,
      GPIO_IO_T => open,
      GPIO2_IO_I => net_gnd10,
      GPIO2_IO_O => open,
      GPIO2_IO_T => open
    );

  plb_bram_if_cntlr_1 : plb_bram_if_cntlr_1_wrapper
    port map (
      plb_clk => sys_clk_s,
      plb_rst => plb_PLB_Rst,
      plb_abort => plb_PLB_abort,
      plb_abus => plb_PLB_ABus,
      plb_be => plb_PLB_BE,
      plb_buslock => plb_PLB_busLock,
      plb_compress => plb_PLB_compress,
      plb_guarded => plb_PLB_guarded,
      plb_lockerr => plb_PLB_lockErr,
      plb_masterid => plb_PLB_masterID(0 to 0),
      plb_msize => plb_PLB_MSize,
      plb_ordered => plb_PLB_ordered,
      plb_pavalid => plb_PLB_PAValid,
      plb_rnw => plb_PLB_RNW,
      plb_size => plb_PLB_size,
      plb_type => plb_PLB_type,
      sl_addrack => plb_Sl_addrAck(1),
      sl_mbusy => plb_Sl_MBusy(2 to 3),
      sl_merr => plb_Sl_MErr(2 to 3),
      sl_rearbitrate => plb_Sl_rearbitrate(1),
      sl_ssize => plb_Sl_SSize(2 to 3),
      sl_wait => plb_Sl_wait(1),
      plb_rdprim => plb_PLB_rdPrim,
      plb_savalid => plb_PLB_SAValid,
      plb_wrprim => plb_PLB_wrPrim,
      plb_wrburst => plb_PLB_wrBurst,
      plb_wrdbus => plb_PLB_wrDBus,
      sl_wrbterm => plb_Sl_wrBTerm(1),
      sl_wrcomp => plb_Sl_wrComp(1),
      sl_wrdack => plb_Sl_wrDAck(1),
      plb_rdburst => plb_PLB_rdBurst,
      sl_rdbterm => plb_Sl_rdBTerm(1),
      sl_rdcomp => plb_Sl_rdComp(1),
      sl_rddack => plb_Sl_rdDAck(1),
      sl_rddbus => plb_Sl_rdDBus(64 to 127),
      sl_rdwdaddr => plb_Sl_rdWdAddr(4 to 7),
      plb_pendreq => plb_PLB_pendReq,
      plb_pendpri => plb_PLB_pendPri,
      plb_reqpri => plb_PLB_reqPri,
      bram_rst => plb_bram_if_cntlr_1_port_BRAM_Rst,
      bram_clk => plb_bram_if_cntlr_1_port_BRAM_Clk,
      bram_en => plb_bram_if_cntlr_1_port_BRAM_EN,
      bram_wen => plb_bram_if_cntlr_1_port_BRAM_WEN,
      bram_addr => plb_bram_if_cntlr_1_port_BRAM_Addr,
      bram_din => plb_bram_if_cntlr_1_port_BRAM_Din,
      bram_dout => plb_bram_if_cntlr_1_port_BRAM_Dout
    );

  plb_bram_if_cntlr_1_bram : plb_bram_if_cntlr_1_bram_wrapper
    port map (
      BRAM_Rst_A => plb_bram_if_cntlr_1_port_BRAM_Rst,
      BRAM_Clk_A => plb_bram_if_cntlr_1_port_BRAM_Clk,
      BRAM_EN_A => plb_bram_if_cntlr_1_port_BRAM_EN,
      BRAM_WEN_A => plb_bram_if_cntlr_1_port_BRAM_WEN,
      BRAM_Addr_A => plb_bram_if_cntlr_1_port_BRAM_Addr,
      BRAM_Din_A => plb_bram_if_cntlr_1_port_BRAM_Din,
      BRAM_Dout_A => plb_bram_if_cntlr_1_port_BRAM_Dout,
      BRAM_Rst_B => net_gnd0,
      BRAM_Clk_B => net_gnd0,
      BRAM_EN_B => net_gnd0,
      BRAM_WEN_B => net_gnd8,
      BRAM_Addr_B => net_gnd32,
      BRAM_Din_B => open,
      BRAM_Dout_B => net_gnd64
    );

  dcm_0 : dcm_0_wrapper
    port map (
      RST => net_gnd0,
      CLKIN => dcm_clk_s,
      CLKFB => dcm_0_FB,
      PSEN => net_gnd0,
      PSINCDEC => net_gnd0,
      PSCLK => net_gnd0,
      DSSEN => net_gnd0,
      CLK0 => dcm_0_FB,
      CLK90 => open,
      CLK180 => open,
      CLK270 => open,
      CLKDV => sys_clk_s,
      CLK2X => proc_clk_s,
      CLK2X180 => open,
      CLKFX => open,
      CLKFX180 => open,
      STATUS => open,
      LOCKED => dcm_0_lock,
      PSDONE => open
    );

  apu_fpu_0 : apu_fpu_0_wrapper
    port map (
      FCB_CLK => proc_clk_s,
      FCB_CLKD2 => dcm_0_FB,
      FCB_RST => fcb_v10_0_FCB_RST,
      APUFCMDECODED => fcb_v10_0_FCB_DECODED,
      APUFCMDECUDI => fcb_v10_0_FCB_DECUDI,
      APUFCMDECUDIVALID => fcb_v10_0_FCB_DECUDIVALID,
      APUFCMENDIAN => fcb_v10_0_FCB_ENDIAN,
      APUFCMFLUSH => fcb_v10_0_FCB_FLUSH,
      APUFCMINSTRUCTION => fcb_v10_0_FCB_INSTRUCTION,
      APUFCMINSTRVALID => fcb_v10_0_FCB_INSTRVALID,
      APUFCMLOADBYTEEN => fcb_v10_0_FCB_LOADBYTEEN,
      APUFCMLOADDATA => fcb_v10_0_FCB_LOADDATA,
      APUFCMLOADDVALID => fcb_v10_0_FCB_LOADDVALID,
      APUFCMOPERANDVALID => fcb_v10_0_FCB_OPERANDVALID,
      APUFCMRADATA => fcb_v10_0_FCB_RADATA,
      APUFCMRBDATA => fcb_v10_0_FCB_RBDATA,
      APUFCMWRITEBACKOK => fcb_v10_0_FCB_WRITEBACKOK,
      APUFCMXERCA => fcb_v10_0_FCB_XERCA,
      FCMAPUCR => fcb_v10_0_Sl_CR,
      FCMAPUDCDCREN => fcb_v10_0_Sl_DCDCREN(0),
      FCMAPUDCDFORCEALIGN => fcb_v10_0_Sl_DCDFORCEALIGN(0),
      FCMAPUDCDFORCEBESTEERING => fcb_v10_0_Sl_DCDFORCEBESTEERING(0),
      FCMAPUDCDFPUOP => fcb_v10_0_Sl_DCDFPUOP(0),
      FCMAPUDCDGPRWRITE => fcb_v10_0_Sl_DCDGPRWRITE(0),
      FCMAPUDCDLDSTBYTE => fcb_v10_0_Sl_DCDLDSTBYTE(0),
      FCMAPUDCDLDSTDW => fcb_v10_0_Sl_DCDLDSTDW(0),
      FCMAPUDCDLDSTHW => fcb_v10_0_Sl_DCDLDSTHW(0),
      FCMAPUDCDLDSTQW => fcb_v10_0_Sl_DCDLDSTQW(0),
      FCMAPUDCDLDSTWD => fcb_v10_0_Sl_DCDLDSTWD(0),
      FCMAPUDCDLOAD => fcb_v10_0_Sl_DCDLOAD(0),
      FCMAPUDCDPRIVOP => fcb_v10_0_Sl_DCDPRIVOP(0),
      FCMAPUDCDRAEN => fcb_v10_0_Sl_DCDRAEN(0),
      FCMAPUDCDRBEN => fcb_v10_0_Sl_DCDRBEN(0),
      FCMAPUDCDSTORE => fcb_v10_0_Sl_DCDSTORE(0),
      FCMAPUDCDTRAPBE => fcb_v10_0_Sl_DCDTRAPBE(0),
      FCMAPUDCDTRAPLE => fcb_v10_0_Sl_DCDTRAPLE(0),
      FCMAPUDCDUPDATE => fcb_v10_0_Sl_DCDUPDATE(0),
      FCMAPUDCDXERCAEN => fcb_v10_0_Sl_DCDXERCAEN(0),
      FCMAPUDCDXEROVEN => fcb_v10_0_Sl_DCDXEROVEN(0),
      FCMAPUDECODEBUSY => fcb_v10_0_Sl_DECODEBUSY(0),
      FCMAPUDONE => fcb_v10_0_Sl_DONE(0),
      FCMAPUEXCEPTION => fcb_v10_0_Sl_EXCEPTION(0),
      FCMAPUEXEBLOCKINGMCO => fcb_v10_0_Sl_EXEBLOCKINGMCO(0),
      FCMAPUEXECRFIELD => fcb_v10_0_Sl_EXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO => fcb_v10_0_Sl_EXENONBLOCKINGMCO(0),
      FCMAPUINSTRACK => fcb_v10_0_Sl_INSTRACK(0),
      FCMAPULOADWAIT => fcb_v10_0_Sl_LOADWAIT(0),
      FCMAPURESULT => fcb_v10_0_Sl_RESULT,
      FCMAPURESULTVALID => fcb_v10_0_Sl_RESULTVALID(0),
      FCMAPUSLEEPNOTREADY => fcb_v10_0_Sl_SLEEPNOTREADY(0),
      FCMAPUXERCA => fcb_v10_0_Sl_XERCA(0),
      FCMAPUXEROV => fcb_v10_0_Sl_XEROV(0)
    );

  fcb_v10_0 : fcb_v10_0_wrapper
    port map (
      FCB_CLK => proc_clk_s,
      SYS_RST => sys_bus_reset(0),
      FCB_RST => fcb_v10_0_FCB_RST,
      M_DECODED => fcb_v10_0_APUFCMDECODED(0 to 0),
      M_DECUDI => fcb_v10_0_APUFCMDECUDI,
      M_DECUDIVALID => fcb_v10_0_APUFCMDECUDIVALID(0 to 0),
      M_ENDIAN => fcb_v10_0_APUFCMENDIAN(0 to 0),
      M_FLUSH => fcb_v10_0_APUFCMFLUSH(0 to 0),
      M_INSTRUCTION => fcb_v10_0_APUFCMINSTRUCTION,
      M_INSTRVALID => fcb_v10_0_APUFCMINSTRVALID(0 to 0),
      M_LOADBYTEEN => fcb_v10_0_APUFCMLOADBYTEEN,
      M_LOADDATA => fcb_v10_0_APUFCMLOADDATA,
      M_LOADDVALID => fcb_v10_0_APUFCMLOADDVALID(0 to 0),
      M_OPERANDVALID => fcb_v10_0_APUFCMOPERANDVALID(0 to 0),
      M_RADATA => fcb_v10_0_APUFCMRADATA,
      M_RBDATA => fcb_v10_0_APUFCMRBDATA,
      M_WRITEBACKOK => fcb_v10_0_APUFCMWRITEBACKOK(0 to 0),
      M_XERCA => fcb_v10_0_APUFCMXERCA(0 to 0),
      FCB_CR => fcb_v10_0_FCMAPUCR,
      FCB_DCDCREN => fcb_v10_0_FCMAPUDCDCREN,
      FCB_DCDFORCEALIGN => fcb_v10_0_FCMAPUDCDFORCEALIGN,
      FCB_DCDFORCEBESTEERING => fcb_v10_0_FCMAPUDCDFORCEBESTEERING,
      FCB_DCDFPUOP => fcb_v10_0_FCMAPUDCDFPUOP,
      FCB_DCDGPRWRITE => fcb_v10_0_FCMAPUDCDGPRWRITE,
      FCB_DCDLDSTBYTE => fcb_v10_0_FCMAPUDCDLDSTBYTE,
      FCB_DCDLDSTDW => fcb_v10_0_FCMAPUDCDLDSTDW,
      FCB_DCDLDSTHW => fcb_v10_0_FCMAPUDCDLDSTHW,
      FCB_DCDLDSTQW => fcb_v10_0_FCMAPUDCDLDSTQW,
      FCB_DCDLDSTWD => fcb_v10_0_FCMAPUDCDLDSTWD,
      FCB_DCDLOAD => fcb_v10_0_FCMAPUDCDLOAD,
      FCB_DCDPRIVOP => fcb_v10_0_FCMAPUDCDPRIVOP,
      FCB_DCDRAEN => fcb_v10_0_FCMAPUDCDRAEN,
      FCB_DCDRBEN => fcb_v10_0_FCMAPUDCDRBEN,
      FCB_DCDSTORE => fcb_v10_0_FCMAPUDCDSTORE,
      FCB_DCDTRAPBE => fcb_v10_0_FCMAPUDCDTRAPBE,
      FCB_DCDTRAPLE => fcb_v10_0_FCMAPUDCDTRAPLE,
      FCB_DCDUPDATE => fcb_v10_0_FCMAPUDCDUPDATE,
      FCB_DCDXERCAEN => fcb_v10_0_FCMAPUDCDXERCAEN,
      FCB_DCDXEROVEN => fcb_v10_0_FCMAPUDCDXEROVEN,
      FCB_DECODEBUSY => fcb_v10_0_FCMAPUDECODEBUSY,
      FCB_DONE => fcb_v10_0_FCMAPUDONE,
      FCB_EXCEPTION => fcb_v10_0_FCMAPUEXCEPTION,
      FCB_EXEBLOCKINGMCO => fcb_v10_0_FCMAPUEXEBLOCKINGMCO,
      FCB_EXECRFIELD => fcb_v10_0_FCMAPUEXECRFIELD,
      FCB_EXENONBLOCKINGMCO => fcb_v10_0_FCMAPUEXENONBLOCKINGMCO,
      FCB_INSTRACK => fcb_v10_0_FCMAPUINSTRACK,
      FCB_LOADWAIT => fcb_v10_0_FCMAPULOADWAIT,
      FCB_RESULT => fcb_v10_0_FCMAPURESULT,
      FCB_RESULTVALID => fcb_v10_0_FCMAPURESULTVALID,
      FCB_SLEEPNOTREADY => fcb_v10_0_FCMAPUSLEEPNOTREADY,
      FCB_FCM_XERCA => fcb_v10_0_FCMAPUXERCA,
      FCB_XEROV => fcb_v10_0_FCMAPUXEROV,
      FCB_DECODED => fcb_v10_0_FCB_DECODED,
      FCB_DECUDI => fcb_v10_0_FCB_DECUDI,
      FCB_DECUDIVALID => fcb_v10_0_FCB_DECUDIVALID,
      FCB_ENDIAN => fcb_v10_0_FCB_ENDIAN,
      FCB_FLUSH => fcb_v10_0_FCB_FLUSH,
      FCB_INSTRUCTION => fcb_v10_0_FCB_INSTRUCTION,
      FCB_INSTRVALID => fcb_v10_0_FCB_INSTRVALID,
      FCB_LOADBYTEEN => fcb_v10_0_FCB_LOADBYTEEN,
      FCB_LOADDATA => fcb_v10_0_FCB_LOADDATA,
      FCB_LOADDVALID => fcb_v10_0_FCB_LOADDVALID,
      FCB_OPERANDVALID => fcb_v10_0_FCB_OPERANDVALID,
      FCB_RADATA => fcb_v10_0_FCB_RADATA,
      FCB_RBDATA => fcb_v10_0_FCB_RBDATA,
      FCB_WRITEBACKOK => fcb_v10_0_FCB_WRITEBACKOK,
      FCB_APU_XERCA => fcb_v10_0_FCB_XERCA,
      FCB_ABORTDECODE => open,
      Sl_CR => fcb_v10_0_Sl_CR,
      Sl_DCDCREN => fcb_v10_0_Sl_DCDCREN(0 to 0),
      Sl_DCDFORCEALIGN => fcb_v10_0_Sl_DCDFORCEALIGN(0 to 0),
      Sl_DCDFORCEBESTEERING => fcb_v10_0_Sl_DCDFORCEBESTEERING(0 to 0),
      Sl_DCDFPUOP => fcb_v10_0_Sl_DCDFPUOP(0 to 0),
      Sl_DCDGPRWRITE => fcb_v10_0_Sl_DCDGPRWRITE(0 to 0),
      Sl_DCDLDSTBYTE => fcb_v10_0_Sl_DCDLDSTBYTE(0 to 0),
      Sl_DCDLDSTDW => fcb_v10_0_Sl_DCDLDSTDW(0 to 0),
      Sl_DCDLDSTHW => fcb_v10_0_Sl_DCDLDSTHW(0 to 0),
      Sl_DCDLDSTQW => fcb_v10_0_Sl_DCDLDSTQW(0 to 0),
      Sl_DCDLDSTWD => fcb_v10_0_Sl_DCDLDSTWD(0 to 0),
      Sl_DCDLOAD => fcb_v10_0_Sl_DCDLOAD(0 to 0),
      Sl_DCDPRIVOP => fcb_v10_0_Sl_DCDPRIVOP(0 to 0),
      Sl_DCDRAEN => fcb_v10_0_Sl_DCDRAEN(0 to 0),
      Sl_DCDRBEN => fcb_v10_0_Sl_DCDRBEN(0 to 0),
      Sl_DCDSTORE => fcb_v10_0_Sl_DCDSTORE(0 to 0),
      Sl_DCDTRAPBE => fcb_v10_0_Sl_DCDTRAPBE(0 to 0),
      Sl_DCDTRAPLE => fcb_v10_0_Sl_DCDTRAPLE(0 to 0),
      Sl_DCDUPDATE => fcb_v10_0_Sl_DCDUPDATE(0 to 0),
      Sl_DCDXERCAEN => fcb_v10_0_Sl_DCDXERCAEN(0 to 0),
      Sl_DCDXEROVEN => fcb_v10_0_Sl_DCDXEROVEN(0 to 0),
      Sl_DECODEBUSY => fcb_v10_0_Sl_DECODEBUSY(0 to 0),
      Sl_DONE => fcb_v10_0_Sl_DONE(0 to 0),
      Sl_EXCEPTION => fcb_v10_0_Sl_EXCEPTION(0 to 0),
      Sl_EXEBLOCKINGMCO => fcb_v10_0_Sl_EXEBLOCKINGMCO(0 to 0),
      Sl_EXECRFIELD => fcb_v10_0_Sl_EXECRFIELD,
      Sl_EXENONBLOCKINGMCO => fcb_v10_0_Sl_EXENONBLOCKINGMCO(0 to 0),
      Sl_INSTRACK => fcb_v10_0_Sl_INSTRACK(0 to 0),
      Sl_LOADWAIT => fcb_v10_0_Sl_LOADWAIT(0 to 0),
      Sl_RESULT => fcb_v10_0_Sl_RESULT,
      Sl_RESULTVALID => fcb_v10_0_Sl_RESULTVALID(0 to 0),
      Sl_SLEEPNOTREADY => fcb_v10_0_Sl_SLEEPNOTREADY(0 to 0),
      Sl_XERCA => fcb_v10_0_Sl_XERCA(0 to 0),
      Sl_XEROV => fcb_v10_0_Sl_XEROV(0 to 0)
    );

  ibuf_0 : IBUF
    port map (
      I => fpga_0_RS232_RX_pin,
      O => fpga_0_RS232_RX
    );

  obuf_1 : OBUF
    port map (
      I => fpga_0_RS232_TX,
      O => fpga_0_RS232_TX_pin
    );

  obuf_2 : OBUF
    port map (
      I => net_gnd0,
      O => fpga_0_RS232_req_to_send_pin
    );

  obuf_3 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out(0),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(0)
    );

  obuf_4 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out(1),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(1)
    );

  obuf_5 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out(2),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(2)
    );

  obuf_6 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out(3),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(3)
    );

  obuf_7 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(0),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(0)
    );

  obuf_8 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(1),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(1)
    );

  obuf_9 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(2),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(2)
    );

  obuf_10 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(3),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(3)
    );

  obuf_11 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(4),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(4)
    );

  obuf_12 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(5),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(5)
    );

  obuf_13 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(6),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(6)
    );

  obuf_14 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(7),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(7)
    );

  obuf_15 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(8),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(8)
    );

  obuf_16 : OBUF
    port map (
      I => fpga_0_LCD_10Bit_GPIO_GPIO_d_out(9),
      O => fpga_0_LCD_10Bit_GPIO_GPIO_d_out_pin(9)
    );

  ibuf_17 : IBUF
    port map (
      I => sys_clk_pin,
      O => dcm_clk_s
    );

  ibuf_18 : IBUF
    port map (
      I => sys_rst_pin,
      O => sys_rst_s
    );

end architecture STRUCTURE;

