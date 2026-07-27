-------------------------------------------------------------------------------
-- system.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

entity system is
  port (
    sys_clk : in std_logic;
    system_reset : in std_logic;
    lcd_data : out std_logic_vector(0 to 7);
    lcd_en : out std_logic;
    lcd_rs : out std_logic
  );
end system;

architecture STRUCTURE of system is

  attribute box_type : STRING;

  component ppc405_i_wrapper is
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

  attribute box_type of ppc405_i_wrapper: component is "black_box";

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

  component myplb_wrapper is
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
      ArbAddrVldReg : out std_logic;
      Bus_Error_Det : out std_logic
    );
  end component;

  attribute box_type of myplb_wrapper: component is "black_box";

  component myopb_wrapper is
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
      Sl_beAck : in std_logic_vector(0 to 0);
      Sl_DBus : in std_logic_vector(0 to 31);
      Sl_DBusEn : in std_logic_vector(0 to 0);
      Sl_DBusEn32_63 : in std_logic_vector(0 to 0);
      Sl_errAck : in std_logic_vector(0 to 0);
      Sl_dwAck : in std_logic_vector(0 to 0);
      Sl_fwAck : in std_logic_vector(0 to 0);
      Sl_hwAck : in std_logic_vector(0 to 0);
      Sl_retry : in std_logic_vector(0 to 0);
      Sl_toutSup : in std_logic_vector(0 to 0);
      Sl_xferAck : in std_logic_vector(0 to 0);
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

  attribute box_type of myopb_wrapper: component is "black_box";

  component myplb2opb_wrapper is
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

  attribute box_type of myplb2opb_wrapper: component is "black_box";

  component myplbbram_cntlr_wrapper is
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

  attribute box_type of myplbbram_cntlr_wrapper: component is "black_box";

  component bram_wrapper is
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

  attribute box_type of bram_wrapper: component is "black_box";

  component mylcd_wrapper is
    port (
      lcd_data : out std_logic_vector(0 to 7);
      lcd_en : out std_logic;
      lcd_rs : out std_logic;
      lcd_rw : out std_logic;
      OPB_Clk : in std_logic;
      OPB_Rst : in std_logic;
      Sl_DBus : out std_logic_vector(0 to 31);
      Sl_errAck : out std_logic;
      Sl_retry : out std_logic;
      Sl_toutSup : out std_logic;
      Sl_xferAck : out std_logic;
      OPB_ABus : in std_logic_vector(0 to 31);
      OPB_BE : in std_logic_vector(0 to 3);
      OPB_DBus : in std_logic_vector(0 to 31);
      OPB_RNW : in std_logic;
      OPB_select : in std_logic;
      OPB_seqAddr : in std_logic
    );
  end component;

  attribute box_type of mylcd_wrapper: component is "black_box";

  component BUFGP is
    port (
      I : in std_logic;
      O : out std_logic
    );
  end component;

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
  signal jtagppc_0_0_C405JTGTDO : std_logic;
  signal jtagppc_0_0_JTGC405TCK : std_logic;
  signal jtagppc_0_0_JTGC405TDI : std_logic;
  signal jtagppc_0_0_JTGC405TMS : std_logic;
  signal jtagppc_0_0_JTGC405TRSTNEG : std_logic;
  signal lcd_data_OBUF : std_logic_vector(0 to 7);
  signal lcd_en_OBUF : std_logic;
  signal lcd_rs_OBUF : std_logic;
  signal myopb_M_ABus : std_logic_vector(0 to 31);
  signal myopb_M_BE : std_logic_vector(0 to 3);
  signal myopb_M_DBus : std_logic_vector(0 to 31);
  signal myopb_M_RNW : std_logic_vector(0 to 0);
  signal myopb_M_busLock : std_logic_vector(0 to 0);
  signal myopb_M_request : std_logic_vector(0 to 0);
  signal myopb_M_select : std_logic_vector(0 to 0);
  signal myopb_M_seqAddr : std_logic_vector(0 to 0);
  signal myopb_OPB_ABus : std_logic_vector(0 to 31);
  signal myopb_OPB_BE : std_logic_vector(0 to 3);
  signal myopb_OPB_DBus : std_logic_vector(0 to 31);
  signal myopb_OPB_MGrant : std_logic_vector(0 to 0);
  signal myopb_OPB_RNW : std_logic;
  signal myopb_OPB_Rst : std_logic;
  signal myopb_OPB_errAck : std_logic;
  signal myopb_OPB_retry : std_logic;
  signal myopb_OPB_select : std_logic;
  signal myopb_OPB_seqAddr : std_logic;
  signal myopb_OPB_timeout : std_logic;
  signal myopb_OPB_xferAck : std_logic;
  signal myopb_Sl_DBus : std_logic_vector(0 to 31);
  signal myopb_Sl_errAck : std_logic_vector(0 to 0);
  signal myopb_Sl_retry : std_logic_vector(0 to 0);
  signal myopb_Sl_toutSup : std_logic_vector(0 to 0);
  signal myopb_Sl_xferAck : std_logic_vector(0 to 0);
  signal myplb_M_ABus : std_logic_vector(0 to 63);
  signal myplb_M_BE : std_logic_vector(0 to 15);
  signal myplb_M_MSize : std_logic_vector(0 to 3);
  signal myplb_M_RNW : std_logic_vector(0 to 1);
  signal myplb_M_abort : std_logic_vector(0 to 1);
  signal myplb_M_compress : std_logic_vector(0 to 1);
  signal myplb_M_guarded : std_logic_vector(0 to 1);
  signal myplb_M_lockErr : std_logic_vector(0 to 1);
  signal myplb_M_ordered : std_logic_vector(0 to 1);
  signal myplb_M_priority : std_logic_vector(0 to 3);
  signal myplb_M_rdBurst : std_logic_vector(0 to 1);
  signal myplb_M_request : std_logic_vector(0 to 1);
  signal myplb_M_size : std_logic_vector(0 to 7);
  signal myplb_M_type : std_logic_vector(0 to 5);
  signal myplb_M_wrBurst : std_logic_vector(0 to 1);
  signal myplb_M_wrDBus : std_logic_vector(0 to 127);
  signal myplb_PLB_ABus : std_logic_vector(0 to 31);
  signal myplb_PLB_BE : std_logic_vector(0 to 7);
  signal myplb_PLB_MAddrAck : std_logic_vector(0 to 1);
  signal myplb_PLB_MBusy : std_logic_vector(0 to 1);
  signal myplb_PLB_MErr : std_logic_vector(0 to 1);
  signal myplb_PLB_MRdBTerm : std_logic_vector(0 to 1);
  signal myplb_PLB_MRdDAck : std_logic_vector(0 to 1);
  signal myplb_PLB_MRdDBus : std_logic_vector(0 to 127);
  signal myplb_PLB_MRdWdAddr : std_logic_vector(0 to 7);
  signal myplb_PLB_MRearbitrate : std_logic_vector(0 to 1);
  signal myplb_PLB_MSSize : std_logic_vector(0 to 3);
  signal myplb_PLB_MSize : std_logic_vector(0 to 1);
  signal myplb_PLB_MWrBTerm : std_logic_vector(0 to 1);
  signal myplb_PLB_MWrDAck : std_logic_vector(0 to 1);
  signal myplb_PLB_PAValid : std_logic;
  signal myplb_PLB_RNW : std_logic;
  signal myplb_PLB_Rst : std_logic;
  signal myplb_PLB_SAValid : std_logic;
  signal myplb_PLB_SMBusy : std_logic_vector(0 to 1);
  signal myplb_PLB_SMErr : std_logic_vector(0 to 1);
  signal myplb_PLB_abort : std_logic;
  signal myplb_PLB_busLock : std_logic;
  signal myplb_PLB_compress : std_logic;
  signal myplb_PLB_guarded : std_logic;
  signal myplb_PLB_lockErr : std_logic;
  signal myplb_PLB_masterID : std_logic_vector(0 to 0);
  signal myplb_PLB_ordered : std_logic;
  signal myplb_PLB_pendPri : std_logic_vector(0 to 1);
  signal myplb_PLB_pendReq : std_logic;
  signal myplb_PLB_rdBurst : std_logic;
  signal myplb_PLB_rdPrim : std_logic;
  signal myplb_PLB_reqPri : std_logic_vector(0 to 1);
  signal myplb_PLB_size : std_logic_vector(0 to 3);
  signal myplb_PLB_type : std_logic_vector(0 to 2);
  signal myplb_PLB_wrBurst : std_logic;
  signal myplb_PLB_wrDBus : std_logic_vector(0 to 63);
  signal myplb_PLB_wrPrim : std_logic;
  signal myplb_Sl_MBusy : std_logic_vector(0 to 3);
  signal myplb_Sl_MErr : std_logic_vector(0 to 3);
  signal myplb_Sl_SSize : std_logic_vector(0 to 3);
  signal myplb_Sl_addrAck : std_logic_vector(0 to 1);
  signal myplb_Sl_rdBTerm : std_logic_vector(0 to 1);
  signal myplb_Sl_rdComp : std_logic_vector(0 to 1);
  signal myplb_Sl_rdDAck : std_logic_vector(0 to 1);
  signal myplb_Sl_rdDBus : std_logic_vector(0 to 127);
  signal myplb_Sl_rdWdAddr : std_logic_vector(0 to 7);
  signal myplb_Sl_rearbitrate : std_logic_vector(0 to 1);
  signal myplb_Sl_wait : std_logic_vector(0 to 1);
  signal myplb_Sl_wrBTerm : std_logic_vector(0 to 1);
  signal myplb_Sl_wrComp : std_logic_vector(0 to 1);
  signal myplb_Sl_wrDAck : std_logic_vector(0 to 1);
  signal net_gnd0 : std_logic;
  signal net_gnd1 : std_logic_vector(0 to 0);
  signal net_gnd10 : std_logic_vector(0 to 9);
  signal net_gnd2 : std_logic_vector(0 to 1);
  signal net_gnd3 : std_logic_vector(0 to 2);
  signal net_gnd32 : std_logic_vector(0 to 31);
  signal net_gnd4 : std_logic_vector(0 to 3);
  signal net_gnd64 : std_logic_vector(0 to 63);
  signal net_gnd8 : std_logic_vector(0 to 7);
  signal net_vcc0 : std_logic;
  signal net_vcc1 : std_logic_vector(0 to 0);
  signal porta_BRAM_Addr : std_logic_vector(0 to 31);
  signal porta_BRAM_Clk : std_logic;
  signal porta_BRAM_Din : std_logic_vector(0 to 63);
  signal porta_BRAM_Dout : std_logic_vector(0 to 63);
  signal porta_BRAM_EN : std_logic;
  signal porta_BRAM_Rst : std_logic;
  signal porta_BRAM_WEN : std_logic_vector(0 to 7);
  signal sys_bus_reset : std_logic_vector(0 to 0);
  signal sys_clk_BUFGP : std_logic;
  signal system_reset_IBUF : std_logic;

begin

  -- Internal assignments

  net_gnd0 <= '0';
  net_gnd1(0 to 0) <= B"0";
  net_gnd10(0 to 9) <= B"0000000000";
  net_gnd2(0 to 1) <= B"00";
  net_gnd3(0 to 2) <= B"000";
  net_gnd32(0 to 31) <= B"00000000000000000000000000000000";
  net_gnd4(0 to 3) <= B"0000";
  net_gnd64(0 to 63) <= B"0000000000000000000000000000000000000000000000000000000000000000";
  net_gnd8(0 to 7) <= B"00000000";
  net_vcc0 <= '1';
  net_vcc1(0 to 0) <= B"1";

  ppc405_i : ppc405_i_wrapper
    port map (
      C405CPMCORESLEEPREQ => open,
      C405CPMMSRCE => open,
      C405CPMMSREE => open,
      C405CPMTIMERIRQ => open,
      C405CPMTIMERRESETREQ => open,
      C405XXXMACHINECHECK => open,
      CPMC405CLOCK => sys_clk_BUFGP,
      CPMC405CORECLKINACTIVE => net_gnd0,
      CPMC405CPUCLKEN => net_vcc0,
      CPMC405JTAGCLKEN => net_vcc0,
      CPMC405TIMERCLKEN => net_vcc0,
      CPMC405TIMERTICK => net_vcc0,
      MCBCPUCLKEN => net_vcc0,
      MCBTIMEREN => net_vcc0,
      MCPPCRST => net_vcc0,
      PLBCLK => sys_clk_BUFGP,
      CPMDCRCLK => net_vcc0,
      CPMFCMCLK => net_vcc0,
      C405RSTCHIPRESETREQ => C405RSTCHIPRESETREQ,
      C405RSTCORERESETREQ => C405RSTCORERESETREQ,
      C405RSTSYSRESETREQ => C405RSTSYSRESETREQ,
      RSTC405RESETCHIP => RSTC405RESETCHIP,
      RSTC405RESETCORE => RSTC405RESETCORE,
      RSTC405RESETSYS => RSTC405RESETSYS,
      APUFCMDECODED => open,
      APUFCMDECUDI => open,
      APUFCMDECUDIVALID => open,
      APUFCMENDIAN => open,
      APUFCMFLUSH => open,
      APUFCMINSTRUCTION => open,
      APUFCMINSTRVALID => open,
      APUFCMLOADBYTEEN => open,
      APUFCMLOADDATA => open,
      APUFCMLOADDVALID => open,
      APUFCMOPERANDVALID => open,
      APUFCMRADATA => open,
      APUFCMRBDATA => open,
      APUFCMWRITEBACKOK => open,
      APUFCMXERCA => open,
      FCMAPUCR => net_gnd4,
      FCMAPUDCDCREN => net_gnd0,
      FCMAPUDCDFORCEALIGN => net_gnd0,
      FCMAPUDCDFORCEBESTEERING => net_gnd0,
      FCMAPUDCDFPUOP => net_gnd0,
      FCMAPUDCDGPRWRITE => net_gnd0,
      FCMAPUDCDLDSTBYTE => net_gnd0,
      FCMAPUDCDLDSTDW => net_gnd0,
      FCMAPUDCDLDSTHW => net_gnd0,
      FCMAPUDCDLDSTQW => net_gnd0,
      FCMAPUDCDLDSTWD => net_gnd0,
      FCMAPUDCDLOAD => net_gnd0,
      FCMAPUDCDPRIVOP => net_gnd0,
      FCMAPUDCDRAEN => net_gnd0,
      FCMAPUDCDRBEN => net_gnd0,
      FCMAPUDCDSTORE => net_gnd0,
      FCMAPUDCDTRAPBE => net_gnd0,
      FCMAPUDCDTRAPLE => net_gnd0,
      FCMAPUDCDUPDATE => net_gnd0,
      FCMAPUDCDXERCAEN => net_gnd0,
      FCMAPUDCDXEROVEN => net_gnd0,
      FCMAPUDECODEBUSY => net_gnd0,
      FCMAPUDONE => net_gnd0,
      FCMAPUEXCEPTION => net_gnd0,
      FCMAPUEXEBLOCKINGMCO => net_gnd0,
      FCMAPUEXECRFIELD => net_gnd3,
      FCMAPUEXENONBLOCKINGMCO => net_gnd0,
      FCMAPUINSTRACK => net_gnd0,
      FCMAPULOADWAIT => net_gnd0,
      FCMAPURESULT => net_gnd32,
      FCMAPURESULTVALID => net_gnd0,
      FCMAPUSLEEPNOTREADY => net_gnd0,
      FCMAPUXERCA => net_gnd0,
      FCMAPUXEROV => net_gnd0,
      C405PLBICUABUS => myplb_M_ABus(32 to 63),
      C405PLBICUBE => myplb_M_BE(8 to 15),
      C405PLBICURNW => myplb_M_RNW(1),
      C405PLBICUABORT => myplb_M_abort(1),
      C405PLBICUBUSLOCK => open,
      C405PLBICUU0ATTR => myplb_M_compress(1),
      C405PLBICUGUARDED => myplb_M_guarded(1),
      C405PLBICULOCKERR => myplb_M_lockErr(1),
      C405PLBICUMSIZE => myplb_M_MSize(2 to 3),
      C405PLBICUORDERED => myplb_M_ordered(1),
      C405PLBICUPRIORITY => myplb_M_priority(2 to 3),
      C405PLBICURDBURST => myplb_M_rdBurst(1),
      C405PLBICUREQUEST => myplb_M_request(1),
      C405PLBICUSIZE => myplb_M_size(4 to 7),
      C405PLBICUTYPE => myplb_M_type(3 to 5),
      C405PLBICUWRBURST => myplb_M_wrBurst(1),
      C405PLBICUWRDBUS => myplb_M_wrDBus(64 to 127),
      C405PLBICUCACHEABLE => open,
      PLBC405ICUADDRACK => myplb_PLB_MAddrAck(1),
      PLBC405ICUBUSY => myplb_PLB_MBusy(1),
      PLBC405ICUERR => myplb_PLB_MErr(1),
      PLBC405ICURDBTERM => myplb_PLB_MRdBTerm(1),
      PLBC405ICURDDACK => myplb_PLB_MRdDAck(1),
      PLBC405ICURDDBUS => myplb_PLB_MRdDBus(64 to 127),
      PLBC405ICURDWDADDR => myplb_PLB_MRdWdAddr(4 to 7),
      PLBC405ICUREARBITRATE => myplb_PLB_MRearbitrate(1),
      PLBC405ICUWRBTERM => myplb_PLB_MWrBTerm(1),
      PLBC405ICUWRDACK => myplb_PLB_MWrDAck(1),
      PLBC405ICUSSIZE => myplb_PLB_MSSize(2 to 3),
      PLBC405ICUSERR => myplb_PLB_SMErr(1),
      PLBC405ICUSBUSYS => myplb_PLB_SMBusy(1),
      C405PLBDCUABUS => myplb_M_ABus(0 to 31),
      C405PLBDCUBE => myplb_M_BE(0 to 7),
      C405PLBDCURNW => myplb_M_RNW(0),
      C405PLBDCUABORT => myplb_M_abort(0),
      C405PLBDCUBUSLOCK => open,
      C405PLBDCUU0ATTR => myplb_M_compress(0),
      C405PLBDCUGUARDED => myplb_M_guarded(0),
      C405PLBDCULOCKERR => myplb_M_lockErr(0),
      C405PLBDCUMSIZE => myplb_M_MSize(0 to 1),
      C405PLBDCUORDERED => myplb_M_ordered(0),
      C405PLBDCUPRIORITY => myplb_M_priority(0 to 1),
      C405PLBDCURDBURST => myplb_M_rdBurst(0),
      C405PLBDCUREQUEST => myplb_M_request(0),
      C405PLBDCUSIZE => myplb_M_size(0 to 3),
      C405PLBDCUTYPE => myplb_M_type(0 to 2),
      C405PLBDCUWRBURST => myplb_M_wrBurst(0),
      C405PLBDCUWRDBUS => myplb_M_wrDBus(0 to 63),
      C405PLBDCUCACHEABLE => open,
      C405PLBDCUWRITETHRU => open,
      PLBC405DCUADDRACK => myplb_PLB_MAddrAck(0),
      PLBC405DCUBUSY => myplb_PLB_MBusy(0),
      PLBC405DCUERR => myplb_PLB_MErr(0),
      PLBC405DCURDBTERM => myplb_PLB_MRdBTerm(0),
      PLBC405DCURDDACK => myplb_PLB_MRdDAck(0),
      PLBC405DCURDDBUS => myplb_PLB_MRdDBus(0 to 63),
      PLBC405DCURDWDADDR => myplb_PLB_MRdWdAddr(0 to 3),
      PLBC405DCUREARBITRATE => myplb_PLB_MRearbitrate(0),
      PLBC405DCUWRBTERM => myplb_PLB_MWrBTerm(0),
      PLBC405DCUWRDACK => myplb_PLB_MWrDAck(0),
      PLBC405DCUSSIZE => myplb_PLB_MSSize(0 to 1),
      PLBC405DCUSERR => myplb_PLB_SMErr(0),
      PLBC405DCUSBUSYS => myplb_PLB_SMBusy(0),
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
      Slowest_sync_clk => sys_clk_BUFGP,
      Ext_Reset_In => system_reset_IBUF,
      Aux_Reset_In => net_gnd0,
      Core_Reset_Req => C405RSTCORERESETREQ,
      Chip_Reset_Req => C405RSTCHIPRESETREQ,
      System_Reset_Req => C405RSTSYSRESETREQ,
      Dcm_locked => net_vcc0,
      Rstc405resetcore => RSTC405RESETCORE,
      Rstc405resetchip => RSTC405RESETCHIP,
      Rstc405resetsys => RSTC405RESETSYS,
      Bus_Struct_Reset => sys_bus_reset(0 to 0),
      Peripheral_Reset => open
    );

  myplb : myplb_wrapper
    port map (
      PLB_Clk => sys_clk_BUFGP,
      SYS_Rst => sys_bus_reset(0),
      PLB_Rst => myplb_PLB_Rst,
      PLB_dcrAck => open,
      PLB_dcrDBus => open,
      DCR_ABus => net_gnd10,
      DCR_DBus => net_gnd32,
      DCR_Read => net_gnd0,
      DCR_Write => net_gnd0,
      M_ABus => myplb_M_ABus,
      M_BE => myplb_M_BE,
      M_RNW => myplb_M_RNW,
      M_abort => myplb_M_abort,
      M_busLock => net_gnd2,
      M_compress => myplb_M_compress,
      M_guarded => myplb_M_guarded,
      M_lockErr => myplb_M_lockErr,
      M_MSize => myplb_M_MSize,
      M_ordered => myplb_M_ordered,
      M_priority => myplb_M_priority,
      M_rdBurst => myplb_M_rdBurst,
      M_request => myplb_M_request,
      M_size => myplb_M_size,
      M_type => myplb_M_type,
      M_wrBurst => myplb_M_wrBurst,
      M_wrDBus => myplb_M_wrDBus,
      Sl_addrAck => myplb_Sl_addrAck,
      Sl_MErr => myplb_Sl_MErr,
      Sl_MBusy => myplb_Sl_MBusy,
      Sl_rdBTerm => myplb_Sl_rdBTerm,
      Sl_rdComp => myplb_Sl_rdComp,
      Sl_rdDAck => myplb_Sl_rdDAck,
      Sl_rdDBus => myplb_Sl_rdDBus,
      Sl_rdWdAddr => myplb_Sl_rdWdAddr,
      Sl_rearbitrate => myplb_Sl_rearbitrate,
      Sl_SSize => myplb_Sl_SSize,
      Sl_wait => myplb_Sl_wait,
      Sl_wrBTerm => myplb_Sl_wrBTerm,
      Sl_wrComp => myplb_Sl_wrComp,
      Sl_wrDAck => myplb_Sl_wrDAck,
      PLB_ABus => myplb_PLB_ABus,
      PLB_BE => myplb_PLB_BE,
      PLB_MAddrAck => myplb_PLB_MAddrAck,
      PLB_MBusy => myplb_PLB_MBusy,
      PLB_MErr => myplb_PLB_MErr,
      PLB_MRdBTerm => myplb_PLB_MRdBTerm,
      PLB_MRdDAck => myplb_PLB_MRdDAck,
      PLB_MRdDBus => myplb_PLB_MRdDBus,
      PLB_MRdWdAddr => myplb_PLB_MRdWdAddr,
      PLB_MRearbitrate => myplb_PLB_MRearbitrate,
      PLB_MWrBTerm => myplb_PLB_MWrBTerm,
      PLB_MWrDAck => myplb_PLB_MWrDAck,
      PLB_MSSize => myplb_PLB_MSSize,
      PLB_PAValid => myplb_PLB_PAValid,
      PLB_RNW => myplb_PLB_RNW,
      PLB_SAValid => myplb_PLB_SAValid,
      PLB_abort => myplb_PLB_abort,
      PLB_busLock => myplb_PLB_busLock,
      PLB_compress => myplb_PLB_compress,
      PLB_guarded => myplb_PLB_guarded,
      PLB_lockErr => myplb_PLB_lockErr,
      PLB_masterID => myplb_PLB_masterID(0 to 0),
      PLB_MSize => myplb_PLB_MSize,
      PLB_ordered => myplb_PLB_ordered,
      PLB_pendPri => myplb_PLB_pendPri,
      PLB_pendReq => myplb_PLB_pendReq,
      PLB_rdBurst => myplb_PLB_rdBurst,
      PLB_rdPrim => myplb_PLB_rdPrim,
      PLB_reqPri => myplb_PLB_reqPri,
      PLB_size => myplb_PLB_size,
      PLB_type => myplb_PLB_type,
      PLB_wrBurst => myplb_PLB_wrBurst,
      PLB_wrDBus => myplb_PLB_wrDBus,
      PLB_wrPrim => myplb_PLB_wrPrim,
      PLB_SaddrAck => open,
      PLB_SMErr => myplb_PLB_SMErr,
      PLB_SMBusy => myplb_PLB_SMBusy,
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
      ArbAddrVldReg => open,
      Bus_Error_Det => open
    );

  myopb : myopb_wrapper
    port map (
      OPB_Clk => sys_clk_BUFGP,
      OPB_Rst => myopb_OPB_Rst,
      SYS_Rst => sys_bus_reset(0),
      Debug_SYS_Rst => net_gnd0,
      WDT_Rst => net_gnd0,
      M_ABus => myopb_M_ABus,
      M_BE => myopb_M_BE,
      M_beXfer => net_gnd1(0 to 0),
      M_busLock => myopb_M_busLock(0 to 0),
      M_DBus => myopb_M_DBus,
      M_DBusEn => net_gnd1(0 to 0),
      M_DBusEn32_63 => net_vcc1(0 to 0),
      M_dwXfer => net_gnd1(0 to 0),
      M_fwXfer => net_gnd1(0 to 0),
      M_hwXfer => net_gnd1(0 to 0),
      M_request => myopb_M_request(0 to 0),
      M_RNW => myopb_M_RNW(0 to 0),
      M_select => myopb_M_select(0 to 0),
      M_seqAddr => myopb_M_seqAddr(0 to 0),
      Sl_beAck => net_gnd1(0 to 0),
      Sl_DBus => myopb_Sl_DBus,
      Sl_DBusEn => net_vcc1(0 to 0),
      Sl_DBusEn32_63 => net_vcc1(0 to 0),
      Sl_errAck => myopb_Sl_errAck(0 to 0),
      Sl_dwAck => net_gnd1(0 to 0),
      Sl_fwAck => net_gnd1(0 to 0),
      Sl_hwAck => net_gnd1(0 to 0),
      Sl_retry => myopb_Sl_retry(0 to 0),
      Sl_toutSup => myopb_Sl_toutSup(0 to 0),
      Sl_xferAck => myopb_Sl_xferAck(0 to 0),
      OPB_MRequest => open,
      OPB_ABus => myopb_OPB_ABus,
      OPB_BE => myopb_OPB_BE,
      OPB_beXfer => open,
      OPB_beAck => open,
      OPB_busLock => open,
      OPB_rdDBus => open,
      OPB_wrDBus => open,
      OPB_DBus => myopb_OPB_DBus,
      OPB_errAck => myopb_OPB_errAck,
      OPB_dwAck => open,
      OPB_dwXfer => open,
      OPB_fwAck => open,
      OPB_fwXfer => open,
      OPB_hwAck => open,
      OPB_hwXfer => open,
      OPB_MGrant => myopb_OPB_MGrant(0 to 0),
      OPB_pendReq => open,
      OPB_retry => myopb_OPB_retry,
      OPB_RNW => myopb_OPB_RNW,
      OPB_select => myopb_OPB_select,
      OPB_seqAddr => myopb_OPB_seqAddr,
      OPB_timeout => myopb_OPB_timeout,
      OPB_toutSup => open,
      OPB_xferAck => myopb_OPB_xferAck
    );

  myplb2opb : myplb2opb_wrapper
    port map (
      PLB_Clk => sys_clk_BUFGP,
      OPB_Clk => sys_clk_BUFGP,
      PLB_Rst => myplb_PLB_Rst,
      OPB_Rst => myopb_OPB_Rst,
      Bus_Error_Det => open,
      BGI_Trans_Abort => open,
      BGO_dcrAck => open,
      BGO_dcrDBus => open,
      DCR_ABus => net_gnd10,
      DCR_DBus => net_gnd32,
      DCR_Read => net_gnd0,
      DCR_Write => net_gnd0,
      BGO_addrAck => myplb_Sl_addrAck(0),
      BGO_MErr => myplb_Sl_MErr(0 to 1),
      BGO_MBusy => myplb_Sl_MBusy(0 to 1),
      BGO_rdBTerm => myplb_Sl_rdBTerm(0),
      BGO_rdComp => myplb_Sl_rdComp(0),
      BGO_rdDAck => myplb_Sl_rdDAck(0),
      BGO_rdDBus => myplb_Sl_rdDBus(0 to 63),
      BGO_rdWdAddr => myplb_Sl_rdWdAddr(0 to 3),
      BGO_rearbitrate => myplb_Sl_rearbitrate(0),
      BGO_SSize => myplb_Sl_SSize(0 to 1),
      BGO_wait => myplb_Sl_wait(0),
      BGO_wrBTerm => myplb_Sl_wrBTerm(0),
      BGO_wrComp => myplb_Sl_wrComp(0),
      BGO_wrDAck => myplb_Sl_wrDAck(0),
      PLB_abort => myplb_PLB_abort,
      PLB_ABus => myplb_PLB_ABus,
      PLB_BE => myplb_PLB_BE,
      PLB_busLock => myplb_PLB_busLock,
      PLB_compress => myplb_PLB_compress,
      PLB_guarded => myplb_PLB_guarded,
      PLB_lockErr => myplb_PLB_lockErr,
      PLB_masterID => myplb_PLB_masterID(0 to 0),
      PLB_MSize => myplb_PLB_MSize,
      PLB_ordered => myplb_PLB_ordered,
      PLB_PAValid => myplb_PLB_PAValid,
      PLB_rdBurst => myplb_PLB_rdBurst,
      PLB_rdPrim => myplb_PLB_rdPrim,
      PLB_RNW => myplb_PLB_RNW,
      PLB_SAValid => myplb_PLB_SAValid,
      PLB_size => myplb_PLB_size,
      PLB_type => myplb_PLB_type,
      PLB_wrBurst => myplb_PLB_wrBurst,
      PLB_wrDBus => myplb_PLB_wrDBus,
      PLB_wrPrim => myplb_PLB_wrPrim,
      BGO_ABus => myopb_M_ABus,
      BGO_BE => myopb_M_BE,
      BGO_busLock => myopb_M_busLock(0),
      BGO_DBus => myopb_M_DBus,
      BGO_request => myopb_M_request(0),
      BGO_RNW => myopb_M_RNW(0),
      BGO_select => myopb_M_select(0),
      BGO_seqAddr => myopb_M_seqAddr(0),
      OPB_DBus => myopb_OPB_DBus,
      OPB_errAck => myopb_OPB_errAck,
      OPB_MnGrant => myopb_OPB_MGrant(0),
      OPB_retry => myopb_OPB_retry,
      OPB_timeout => myopb_OPB_timeout,
      OPB_xferAck => myopb_OPB_xferAck
    );

  myplbbram_cntlr : myplbbram_cntlr_wrapper
    port map (
      plb_clk => sys_clk_BUFGP,
      plb_rst => myplb_PLB_Rst,
      plb_abort => myplb_PLB_abort,
      plb_abus => myplb_PLB_ABus,
      plb_be => myplb_PLB_BE,
      plb_buslock => myplb_PLB_busLock,
      plb_compress => myplb_PLB_compress,
      plb_guarded => myplb_PLB_guarded,
      plb_lockerr => myplb_PLB_lockErr,
      plb_masterid => myplb_PLB_masterID(0 to 0),
      plb_msize => myplb_PLB_MSize,
      plb_ordered => myplb_PLB_ordered,
      plb_pavalid => myplb_PLB_PAValid,
      plb_rnw => myplb_PLB_RNW,
      plb_size => myplb_PLB_size,
      plb_type => myplb_PLB_type,
      sl_addrack => myplb_Sl_addrAck(1),
      sl_mbusy => myplb_Sl_MBusy(2 to 3),
      sl_merr => myplb_Sl_MErr(2 to 3),
      sl_rearbitrate => myplb_Sl_rearbitrate(1),
      sl_ssize => myplb_Sl_SSize(2 to 3),
      sl_wait => myplb_Sl_wait(1),
      plb_rdprim => myplb_PLB_rdPrim,
      plb_savalid => myplb_PLB_SAValid,
      plb_wrprim => myplb_PLB_wrPrim,
      plb_wrburst => myplb_PLB_wrBurst,
      plb_wrdbus => myplb_PLB_wrDBus,
      sl_wrbterm => myplb_Sl_wrBTerm(1),
      sl_wrcomp => myplb_Sl_wrComp(1),
      sl_wrdack => myplb_Sl_wrDAck(1),
      plb_rdburst => myplb_PLB_rdBurst,
      sl_rdbterm => myplb_Sl_rdBTerm(1),
      sl_rdcomp => myplb_Sl_rdComp(1),
      sl_rddack => myplb_Sl_rdDAck(1),
      sl_rddbus => myplb_Sl_rdDBus(64 to 127),
      sl_rdwdaddr => myplb_Sl_rdWdAddr(4 to 7),
      plb_pendreq => myplb_PLB_pendReq,
      plb_pendpri => myplb_PLB_pendPri,
      plb_reqpri => myplb_PLB_reqPri,
      bram_rst => porta_BRAM_Rst,
      bram_clk => porta_BRAM_Clk,
      bram_en => porta_BRAM_EN,
      bram_wen => porta_BRAM_WEN,
      bram_addr => porta_BRAM_Addr,
      bram_din => porta_BRAM_Din,
      bram_dout => porta_BRAM_Dout
    );

  bram : bram_wrapper
    port map (
      BRAM_Rst_A => porta_BRAM_Rst,
      BRAM_Clk_A => porta_BRAM_Clk,
      BRAM_EN_A => porta_BRAM_EN,
      BRAM_WEN_A => porta_BRAM_WEN,
      BRAM_Addr_A => porta_BRAM_Addr,
      BRAM_Din_A => porta_BRAM_Din,
      BRAM_Dout_A => porta_BRAM_Dout,
      BRAM_Rst_B => net_gnd0,
      BRAM_Clk_B => net_gnd0,
      BRAM_EN_B => net_gnd0,
      BRAM_WEN_B => net_gnd8,
      BRAM_Addr_B => net_gnd32,
      BRAM_Din_B => open,
      BRAM_Dout_B => net_gnd64
    );

  mylcd : mylcd_wrapper
    port map (
      lcd_data => lcd_data_OBUF,
      lcd_en => lcd_en_OBUF,
      lcd_rs => lcd_rs_OBUF,
      lcd_rw => open,
      OPB_Clk => sys_clk_BUFGP,
      OPB_Rst => myopb_OPB_Rst,
      Sl_DBus => myopb_Sl_DBus,
      Sl_errAck => myopb_Sl_errAck(0),
      Sl_retry => myopb_Sl_retry(0),
      Sl_toutSup => myopb_Sl_toutSup(0),
      Sl_xferAck => myopb_Sl_xferAck(0),
      OPB_ABus => myopb_OPB_ABus,
      OPB_BE => myopb_OPB_BE,
      OPB_DBus => myopb_OPB_DBus,
      OPB_RNW => myopb_OPB_RNW,
      OPB_select => myopb_OPB_select,
      OPB_seqAddr => myopb_OPB_seqAddr
    );

  bufgp_0 : BUFGP
    port map (
      I => sys_clk,
      O => sys_clk_BUFGP
    );

  ibuf_1 : IBUF
    port map (
      I => system_reset,
      O => system_reset_IBUF
    );

  obuf_2 : OBUF
    port map (
      I => lcd_data_OBUF(0),
      O => lcd_data(0)
    );

  obuf_3 : OBUF
    port map (
      I => lcd_data_OBUF(1),
      O => lcd_data(1)
    );

  obuf_4 : OBUF
    port map (
      I => lcd_data_OBUF(2),
      O => lcd_data(2)
    );

  obuf_5 : OBUF
    port map (
      I => lcd_data_OBUF(3),
      O => lcd_data(3)
    );

  obuf_6 : OBUF
    port map (
      I => lcd_data_OBUF(4),
      O => lcd_data(4)
    );

  obuf_7 : OBUF
    port map (
      I => lcd_data_OBUF(5),
      O => lcd_data(5)
    );

  obuf_8 : OBUF
    port map (
      I => lcd_data_OBUF(6),
      O => lcd_data(6)
    );

  obuf_9 : OBUF
    port map (
      I => lcd_data_OBUF(7),
      O => lcd_data(7)
    );

  obuf_10 : OBUF
    port map (
      I => lcd_en_OBUF,
      O => lcd_en
    );

  obuf_11 : OBUF
    port map (
      I => lcd_rs_OBUF,
      O => lcd_rs
    );

end architecture STRUCTURE;

