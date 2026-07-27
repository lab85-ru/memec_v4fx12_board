-------------------------------------------------------------------------------- 
-- Quixilica Floating-Point Co-Processor (QxFPU)
-- Task: Wrapper for FPU netlist
--
-- Development Authority:
-- Real-Time Embedded Systems Group
-- QinetiQ ltd
-- St. Andrews Road, Malvern
-- Worcestershire, WR14 3PS. UK
--
-- (c) Copyright QinetiQ ltd 2003
--
--------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
use STD.STANDARD.ALL;

-- synthesis translate_off
LIBRARY UNISIM;
USE UNISIM.VCOMPONENTS.ALL;
-- synthesis translate_on

LIBRARY apu_fpu_v1_00_a;
USE apu_fpu_v1_00_a.ALL;

LIBRARY common_v1_00_a;
USE common_v1_00_a.family.all;


entity apu_fpu is
  GENERIC (
    C_FAMILY 			: string := "virtex4";
    C_FPU_TYPE 	: string := "full";
    C_PRECISION : string := "single"
    );
  port (
		  FCB_CLK     : in std_logic;		 
		  FCB_CLKD2   : in std_logic;
    FCB_RST     : in std_logic;
    APUFCMDECODED      : in std_logic;
    APUFCMDECUDI       : in std_logic_vector(0 to 2);
    APUFCMDECUDIVALID  : in std_logic;
    APUFCMENDIAN       : in std_logic;
    APUFCMFLUSH        : in std_logic;
    APUFCMINSTRUCTION  : in std_logic_vector(0 to 31);
    APUFCMINSTRVALID   : in std_logic;
    APUFCMLOADBYTEEN   : in std_logic_vector(0 to 3);
    APUFCMLOADDATA     : in std_logic_vector(0 to 31);
    APUFCMLOADDVALID   : in std_logic;
    APUFCMOPERANDVALID : in std_logic;
    APUFCMRADATA       : in std_logic_vector(0 to 31);
    APUFCMRBDATA       : in std_logic_vector(0 to 31);
    APUFCMWRITEBACKOK  : in std_logic;
    APUFCMXERCA        : in std_logic;
    FCMAPUCR                 : out std_logic_vector(0 to 3);
    FCMAPUDCDCREN            : out std_logic;
    FCMAPUDCDFORCEALIGN      : out std_logic;
    FCMAPUDCDFORCEBESTEERING : out std_logic;
    FCMAPUDCDFPUOP           : out std_logic;
    FCMAPUDCDGPRWRITE        : out std_logic;
    FCMAPUDCDLDSTBYTE        : out std_logic;
    FCMAPUDCDLDSTDW          : out std_logic;
    FCMAPUDCDLDSTHW          : out std_logic;
    FCMAPUDCDLDSTQW          : out std_logic;
    FCMAPUDCDLDSTWD          : out std_logic;
    FCMAPUDCDLOAD            : out std_logic;
    FCMAPUDCDPRIVOP          : out std_logic;
    FCMAPUDCDRAEN            : out std_logic;
    FCMAPUDCDRBEN            : out std_logic;
    FCMAPUDCDSTORE           : out std_logic;
    FCMAPUDCDTRAPBE          : out std_logic;
    FCMAPUDCDTRAPLE          : out std_logic;
    FCMAPUDCDUPDATE          : out std_logic;
    FCMAPUDCDXERCAEN         : out std_logic;
    FCMAPUDCDXEROVEN         : out std_logic;
    FCMAPUDECODEBUSY         : out std_logic;
    FCMAPUDONE               : out std_logic;
    FCMAPUEXCEPTION          : out std_logic;
    FCMAPUEXEBLOCKINGMCO     : out std_logic;
    FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
    FCMAPUEXENONBLOCKINGMCO  : out std_logic;
    FCMAPUINSTRACK           : out std_logic;
    FCMAPULOADWAIT           : out std_logic;
    FCMAPURESULT             : out std_logic_vector(0 to 31);
    FCMAPURESULTVALID        : out std_logic;
    FCMAPUSLEEPNOTREADY      : out std_logic;
    FCMAPUXERCA              : out std_logic;
    FCMAPUXEROV              : out std_logic);
end apu_fpu;

-- **********************************************************************
-- *            ARCHITECTURES
-- **********************************************************************
architecture wrap of apu_fpu is

  ATTRIBUTE box_type : STRING;
  
  component apu_fpu_18b_lite is
    port (
      FCB_CLK                      : in std_logic;		 
      FCB_CLKD2                    : in std_logic;
      FCB_RST                  : in std_logic;
      APUFCMDECODED            : in std_logic;
      APUFCMDECUDI             : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID        : in std_logic;
      APUFCMENDIAN             : in std_logic;
      APUFCMFLUSH              : in std_logic;
      APUFCMINSTRUCTION        : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID         : in std_logic;
      APUFCMLOADBYTEEN         : in std_logic_vector(0 to 3);
      APUFCMLOADDATA           : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID         : in std_logic;
      APUFCMOPERANDVALID       : in std_logic;
      APUFCMRADATA             : in std_logic_vector(0 to 31);
      APUFCMRBDATA             : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK        : in std_logic;
      APUFCMXERCA              : in std_logic;
      FCMAPUCR                 : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN            : out std_logic;
      FCMAPUDCDFORCEALIGN      : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP           : out std_logic;
      FCMAPUDCDGPRWRITE        : out std_logic;
      FCMAPUDCDLDSTBYTE        : out std_logic;
      FCMAPUDCDLDSTDW          : out std_logic;
      FCMAPUDCDLDSTHW          : out std_logic;
      FCMAPUDCDLDSTQW          : out std_logic;
      FCMAPUDCDLDSTWD          : out std_logic;
      FCMAPUDCDLOAD            : out std_logic;
      FCMAPUDCDPRIVOP          : out std_logic;
      FCMAPUDCDRAEN            : out std_logic;
      FCMAPUDCDRBEN            : out std_logic;
      FCMAPUDCDSTORE           : out std_logic;
      FCMAPUDCDTRAPBE          : out std_logic;
      FCMAPUDCDTRAPLE          : out std_logic;
      FCMAPUDCDUPDATE          : out std_logic;
      FCMAPUDCDXERCAEN         : out std_logic;
      FCMAPUDCDXEROVEN         : out std_logic;
      FCMAPUDECODEBUSY         : out std_logic;
      FCMAPUDONE               : out std_logic;
      FCMAPUEXCEPTION          : out std_logic;
      FCMAPUEXEBLOCKINGMCO     : out std_logic;
      FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO  : out std_logic;
      FCMAPUINSTRACK           : out std_logic;
      FCMAPULOADWAIT           : out std_logic;
      FCMAPURESULT             : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID        : out std_logic;
      FCMAPUSLEEPNOTREADY      : out std_logic;
      FCMAPUXERCA              : out std_logic;
      FCMAPUXEROV              : out std_logic);
  end component;

  ATTRIBUTE box_type OF apu_fpu_18b_lite : COMPONENT IS "black_box";

  component apu_fpu_18b_full is
    port (
      FCB_CLK                      : in std_logic;		 
      FCB_CLKD2                    : in std_logic;
      FCB_RST                  : in std_logic;
      APUFCMDECODED            : in std_logic;
      APUFCMDECUDI             : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID        : in std_logic;
      APUFCMENDIAN             : in std_logic;
      APUFCMFLUSH              : in std_logic;
      APUFCMINSTRUCTION        : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID         : in std_logic;
      APUFCMLOADBYTEEN         : in std_logic_vector(0 to 3);
      APUFCMLOADDATA           : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID         : in std_logic;
      APUFCMOPERANDVALID       : in std_logic;
      APUFCMRADATA             : in std_logic_vector(0 to 31);
      APUFCMRBDATA             : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK        : in std_logic;
      APUFCMXERCA              : in std_logic;
      FCMAPUCR                 : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN            : out std_logic;
      FCMAPUDCDFORCEALIGN      : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP           : out std_logic;
      FCMAPUDCDGPRWRITE        : out std_logic;
      FCMAPUDCDLDSTBYTE        : out std_logic;
      FCMAPUDCDLDSTDW          : out std_logic;
      FCMAPUDCDLDSTHW          : out std_logic;
      FCMAPUDCDLDSTQW          : out std_logic;
      FCMAPUDCDLDSTWD          : out std_logic;
      FCMAPUDCDLOAD            : out std_logic;
      FCMAPUDCDPRIVOP          : out std_logic;
      FCMAPUDCDRAEN            : out std_logic;
      FCMAPUDCDRBEN            : out std_logic;
      FCMAPUDCDSTORE           : out std_logic;
      FCMAPUDCDTRAPBE          : out std_logic;
      FCMAPUDCDTRAPLE          : out std_logic;
      FCMAPUDCDUPDATE          : out std_logic;
      FCMAPUDCDXERCAEN         : out std_logic;
      FCMAPUDCDXEROVEN         : out std_logic;
      FCMAPUDECODEBUSY         : out std_logic;
      FCMAPUDONE               : out std_logic;
      FCMAPUEXCEPTION          : out std_logic;
      FCMAPUEXEBLOCKINGMCO     : out std_logic;
      FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO  : out std_logic;
      FCMAPUINSTRACK           : out std_logic;
      FCMAPULOADWAIT           : out std_logic;
      FCMAPURESULT             : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID        : out std_logic;
      FCMAPUSLEEPNOTREADY      : out std_logic;
      FCMAPUXERCA              : out std_logic;
      FCMAPUXEROV              : out std_logic);
  end component;

  ATTRIBUTE box_type OF apu_fpu_18b_full : COMPONENT IS "black_box";

  component apu_fpu_sp_lite is
    port (
      FCB_CLK                      : in std_logic;		 
      FCB_CLKD2                    : in std_logic;
      FCB_RST                  : in std_logic;
      APUFCMDECODED            : in std_logic;
      APUFCMDECUDI             : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID        : in std_logic;
      APUFCMENDIAN             : in std_logic;
      APUFCMFLUSH              : in std_logic;
      APUFCMINSTRUCTION        : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID         : in std_logic;
      APUFCMLOADBYTEEN         : in std_logic_vector(0 to 3);
      APUFCMLOADDATA           : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID         : in std_logic;
      APUFCMOPERANDVALID       : in std_logic;
      APUFCMRADATA             : in std_logic_vector(0 to 31);
      APUFCMRBDATA             : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK        : in std_logic;
      APUFCMXERCA              : in std_logic;
      FCMAPUCR                 : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN            : out std_logic;
      FCMAPUDCDFORCEALIGN      : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP           : out std_logic;
      FCMAPUDCDGPRWRITE        : out std_logic;
      FCMAPUDCDLDSTBYTE        : out std_logic;
      FCMAPUDCDLDSTDW          : out std_logic;
      FCMAPUDCDLDSTHW          : out std_logic;
      FCMAPUDCDLDSTQW          : out std_logic;
      FCMAPUDCDLDSTWD          : out std_logic;
      FCMAPUDCDLOAD            : out std_logic;
      FCMAPUDCDPRIVOP          : out std_logic;
      FCMAPUDCDRAEN            : out std_logic;
      FCMAPUDCDRBEN            : out std_logic;
      FCMAPUDCDSTORE           : out std_logic;
      FCMAPUDCDTRAPBE          : out std_logic;
      FCMAPUDCDTRAPLE          : out std_logic;
      FCMAPUDCDUPDATE          : out std_logic;
      FCMAPUDCDXERCAEN         : out std_logic;
      FCMAPUDCDXEROVEN         : out std_logic;
      FCMAPUDECODEBUSY         : out std_logic;
      FCMAPUDONE               : out std_logic;
      FCMAPUEXCEPTION          : out std_logic;
      FCMAPUEXEBLOCKINGMCO     : out std_logic;
      FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO  : out std_logic;
      FCMAPUINSTRACK           : out std_logic;
      FCMAPULOADWAIT           : out std_logic;
      FCMAPURESULT             : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID        : out std_logic;
      FCMAPUSLEEPNOTREADY      : out std_logic;
      FCMAPUXERCA              : out std_logic;
      FCMAPUXEROV              : out std_logic);
  end component;

  ATTRIBUTE box_type OF apu_fpu_sp_lite : COMPONENT IS "black_box";

  component apu_fpu_sp_full is
    port (
      FCB_CLK                      : in std_logic;		 
      FCB_CLKD2                    : in std_logic;
      FCB_RST                  : in std_logic;
      APUFCMDECODED            : in std_logic;
      APUFCMDECUDI             : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID        : in std_logic;
      APUFCMENDIAN             : in std_logic;
      APUFCMFLUSH              : in std_logic;
      APUFCMINSTRUCTION        : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID         : in std_logic;
      APUFCMLOADBYTEEN         : in std_logic_vector(0 to 3);
      APUFCMLOADDATA           : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID         : in std_logic;
      APUFCMOPERANDVALID       : in std_logic;
      APUFCMRADATA             : in std_logic_vector(0 to 31);
      APUFCMRBDATA             : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK        : in std_logic;
      APUFCMXERCA              : in std_logic;
      FCMAPUCR                 : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN            : out std_logic;
      FCMAPUDCDFORCEALIGN      : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP           : out std_logic;
      FCMAPUDCDGPRWRITE        : out std_logic;
      FCMAPUDCDLDSTBYTE        : out std_logic;
      FCMAPUDCDLDSTDW          : out std_logic;
      FCMAPUDCDLDSTHW          : out std_logic;
      FCMAPUDCDLDSTQW          : out std_logic;
      FCMAPUDCDLDSTWD          : out std_logic;
      FCMAPUDCDLOAD            : out std_logic;
      FCMAPUDCDPRIVOP          : out std_logic;
      FCMAPUDCDRAEN            : out std_logic;
      FCMAPUDCDRBEN            : out std_logic;
      FCMAPUDCDSTORE           : out std_logic;
      FCMAPUDCDTRAPBE          : out std_logic;
      FCMAPUDCDTRAPLE          : out std_logic;
      FCMAPUDCDUPDATE          : out std_logic;
      FCMAPUDCDXERCAEN         : out std_logic;
      FCMAPUDCDXEROVEN         : out std_logic;
      FCMAPUDECODEBUSY         : out std_logic;
      FCMAPUDONE               : out std_logic;
      FCMAPUEXCEPTION          : out std_logic;
      FCMAPUEXEBLOCKINGMCO     : out std_logic;
      FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO  : out std_logic;
      FCMAPUINSTRACK           : out std_logic;
      FCMAPULOADWAIT           : out std_logic;
      FCMAPURESULT             : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID        : out std_logic;
      FCMAPUSLEEPNOTREADY      : out std_logic;
      FCMAPUXERCA              : out std_logic;
      FCMAPUXEROV              : out std_logic);
  end component;

  ATTRIBUTE box_type OF apu_fpu_sp_full : COMPONENT IS "black_box";

  component apu_fpu_dp_lite is
    port (
      FCB_CLK                      : in std_logic;		 
      FCB_CLKD2                    : in std_logic;
      FCB_RST                  : in std_logic;
      APUFCMDECODED            : in std_logic;
      APUFCMDECUDI             : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID        : in std_logic;
      APUFCMENDIAN             : in std_logic;
      APUFCMFLUSH              : in std_logic;
      APUFCMINSTRUCTION        : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID         : in std_logic;
      APUFCMLOADBYTEEN         : in std_logic_vector(0 to 3);
      APUFCMLOADDATA           : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID         : in std_logic;
      APUFCMOPERANDVALID       : in std_logic;
      APUFCMRADATA             : in std_logic_vector(0 to 31);
      APUFCMRBDATA             : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK        : in std_logic;
      APUFCMXERCA              : in std_logic;
      FCMAPUCR                 : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN            : out std_logic;
      FCMAPUDCDFORCEALIGN      : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP           : out std_logic;
      FCMAPUDCDGPRWRITE        : out std_logic;
      FCMAPUDCDLDSTBYTE        : out std_logic;
      FCMAPUDCDLDSTDW          : out std_logic;
      FCMAPUDCDLDSTHW          : out std_logic;
      FCMAPUDCDLDSTQW          : out std_logic;
      FCMAPUDCDLDSTWD          : out std_logic;
      FCMAPUDCDLOAD            : out std_logic;
      FCMAPUDCDPRIVOP          : out std_logic;
      FCMAPUDCDRAEN            : out std_logic;
      FCMAPUDCDRBEN            : out std_logic;
      FCMAPUDCDSTORE           : out std_logic;
      FCMAPUDCDTRAPBE          : out std_logic;
      FCMAPUDCDTRAPLE          : out std_logic;
      FCMAPUDCDUPDATE          : out std_logic;
      FCMAPUDCDXERCAEN         : out std_logic;
      FCMAPUDCDXEROVEN         : out std_logic;
      FCMAPUDECODEBUSY         : out std_logic;
      FCMAPUDONE               : out std_logic;
      FCMAPUEXCEPTION          : out std_logic;
      FCMAPUEXEBLOCKINGMCO     : out std_logic;
      FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO  : out std_logic;
      FCMAPUINSTRACK           : out std_logic;
      FCMAPULOADWAIT           : out std_logic;
      FCMAPURESULT             : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID        : out std_logic;
      FCMAPUSLEEPNOTREADY      : out std_logic;
      FCMAPUXERCA              : out std_logic;
      FCMAPUXEROV              : out std_logic);
  end component;

  ATTRIBUTE box_type OF apu_fpu_dp_lite : COMPONENT IS "black_box";

  component apu_fpu_dp_full is
    port (
      FCB_CLK                      : in std_logic;		 
      FCB_CLKD2                    : in std_logic;
      FCB_RST                  : in std_logic;
      APUFCMDECODED            : in std_logic;
      APUFCMDECUDI             : in std_logic_vector(0 to 2);
      APUFCMDECUDIVALID        : in std_logic;
      APUFCMENDIAN             : in std_logic;
      APUFCMFLUSH              : in std_logic;
      APUFCMINSTRUCTION        : in std_logic_vector(0 to 31);
      APUFCMINSTRVALID         : in std_logic;
      APUFCMLOADBYTEEN         : in std_logic_vector(0 to 3);
      APUFCMLOADDATA           : in std_logic_vector(0 to 31);
      APUFCMLOADDVALID         : in std_logic;
      APUFCMOPERANDVALID       : in std_logic;
      APUFCMRADATA             : in std_logic_vector(0 to 31);
      APUFCMRBDATA             : in std_logic_vector(0 to 31);
      APUFCMWRITEBACKOK        : in std_logic;
      APUFCMXERCA              : in std_logic;
      FCMAPUCR                 : out std_logic_vector(0 to 3);
      FCMAPUDCDCREN            : out std_logic;
      FCMAPUDCDFORCEALIGN      : out std_logic;
      FCMAPUDCDFORCEBESTEERING : out std_logic;
      FCMAPUDCDFPUOP           : out std_logic;
      FCMAPUDCDGPRWRITE        : out std_logic;
      FCMAPUDCDLDSTBYTE        : out std_logic;
      FCMAPUDCDLDSTDW          : out std_logic;
      FCMAPUDCDLDSTHW          : out std_logic;
      FCMAPUDCDLDSTQW          : out std_logic;
      FCMAPUDCDLDSTWD          : out std_logic;
      FCMAPUDCDLOAD            : out std_logic;
      FCMAPUDCDPRIVOP          : out std_logic;
      FCMAPUDCDRAEN            : out std_logic;
      FCMAPUDCDRBEN            : out std_logic;
      FCMAPUDCDSTORE           : out std_logic;
      FCMAPUDCDTRAPBE          : out std_logic;
      FCMAPUDCDTRAPLE          : out std_logic;
      FCMAPUDCDUPDATE          : out std_logic;
      FCMAPUDCDXERCAEN         : out std_logic;
      FCMAPUDCDXEROVEN         : out std_logic;
      FCMAPUDECODEBUSY         : out std_logic;
      FCMAPUDONE               : out std_logic;
      FCMAPUEXCEPTION          : out std_logic;
      FCMAPUEXEBLOCKINGMCO     : out std_logic;
      FCMAPUEXECRFIELD         : out std_logic_vector(0 to 2);
      FCMAPUEXENONBLOCKINGMCO  : out std_logic;
      FCMAPUINSTRACK           : out std_logic;
      FCMAPULOADWAIT           : out std_logic;
      FCMAPURESULT             : out std_logic_vector(0 to 31);
      FCMAPURESULTVALID        : out std_logic;
      FCMAPUSLEEPNOTREADY      : out std_logic;
      FCMAPUXERCA              : out std_logic;
      FCMAPUXEROV              : out std_logic);
  end component;

  ATTRIBUTE box_type OF apu_fpu_dp_full : COMPONENT IS "black_box";

  
begin  -- struct
  

  gen_apu_fpu_18b_lite:	if (equalIgnoreCase(C_FPU_TYPE,"lite") AND equalIgnoreCase(C_FAMILY,"virtex4") and equalIgnoreCase(C_PRECISION,"18bit")) generate
    
  netlist: apu_fpu_18b_lite
    port map (
			   FCB_CLK                       => FCB_CLK,	 
			   FCB_CLKD2                     => FCB_CLKD2,
      FCB_RST                   => FCB_RST,
      APUFCMDECODED             => APUFCMDECODED,
      APUFCMDECUDI              => APUFCMDECUDI,
      APUFCMDECUDIVALID         => APUFCMDECUDIVALID,
      APUFCMENDIAN              => APUFCMENDIAN,
      APUFCMFLUSH               => APUFCMFLUSH,
      APUFCMINSTRUCTION         => APUFCMINSTRUCTION,
      APUFCMINSTRVALID          => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN          => APUFCMLOADBYTEEN,
      APUFCMLOADDATA            => APUFCMLOADDATA,
      APUFCMLOADDVALID          => APUFCMLOADDVALID,
      APUFCMOPERANDVALID        => APUFCMOPERANDVALID,
      APUFCMRADATA              => APUFCMRADATA,
      APUFCMRBDATA              => APUFCMRBDATA,
      APUFCMWRITEBACKOK         => APUFCMWRITEBACKOK,
      APUFCMXERCA               => APUFCMXERCA,
      FCMAPUCR                  => FCMAPUCR,
      FCMAPUDCDCREN             => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN       => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING  => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP            => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE         => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE         => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW           => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW           => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW           => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD           => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD             => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP           => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN             => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN             => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE            => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE           => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE           => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE           => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN          => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN          => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY          => FCMAPUDECODEBUSY,
      FCMAPUDONE                => FCMAPUDONE,
      FCMAPUEXCEPTION           => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO      => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD          => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO   => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK            => FCMAPUINSTRACK,
      FCMAPULOADWAIT            => FCMAPULOADWAIT,
      FCMAPURESULT              => FCMAPURESULT,
      FCMAPURESULTVALID         => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY       => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA               => FCMAPUXERCA,
      FCMAPUXEROV               => FCMAPUXEROV);

  end generate;


  gen_apu_fpu_18b_full:	if (equalIgnoreCase(C_FPU_TYPE,"full") AND equalIgnoreCase(C_FAMILY,"virtex4") and equalIgnoreCase(C_PRECISION,"18bit")) generate
    
  netlist: apu_fpu_18b_full
    port map (
			   FCB_CLK                       => FCB_CLK,	 
			   FCB_CLKD2                     => FCB_CLKD2,
      FCB_RST                   => FCB_RST,
      APUFCMDECODED             => APUFCMDECODED,
      APUFCMDECUDI              => APUFCMDECUDI,
      APUFCMDECUDIVALID         => APUFCMDECUDIVALID,
      APUFCMENDIAN              => APUFCMENDIAN,
      APUFCMFLUSH               => APUFCMFLUSH,
      APUFCMINSTRUCTION         => APUFCMINSTRUCTION,
      APUFCMINSTRVALID          => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN          => APUFCMLOADBYTEEN,
      APUFCMLOADDATA            => APUFCMLOADDATA,
      APUFCMLOADDVALID          => APUFCMLOADDVALID,
      APUFCMOPERANDVALID        => APUFCMOPERANDVALID,
      APUFCMRADATA              => APUFCMRADATA,
      APUFCMRBDATA              => APUFCMRBDATA,
      APUFCMWRITEBACKOK         => APUFCMWRITEBACKOK,
      APUFCMXERCA               => APUFCMXERCA,
      FCMAPUCR                  => FCMAPUCR,
      FCMAPUDCDCREN             => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN       => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING  => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP            => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE         => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE         => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW           => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW           => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW           => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD           => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD             => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP           => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN             => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN             => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE            => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE           => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE           => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE           => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN          => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN          => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY          => FCMAPUDECODEBUSY,
      FCMAPUDONE                => FCMAPUDONE,
      FCMAPUEXCEPTION           => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO      => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD          => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO   => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK            => FCMAPUINSTRACK,
      FCMAPULOADWAIT            => FCMAPULOADWAIT,
      FCMAPURESULT              => FCMAPURESULT,
      FCMAPURESULTVALID         => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY       => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA               => FCMAPUXERCA,
      FCMAPUXEROV               => FCMAPUXEROV);

  end generate;


  gen_apu_fpu_sp_lite:	if (equalIgnoreCase(C_FPU_TYPE,"lite") AND equalIgnoreCase(C_FAMILY,"virtex4") and equalIgnoreCase(C_PRECISION,"single")) generate
    
  netlist: apu_fpu_sp_lite
    port map (
			   FCB_CLK                       => FCB_CLK,	 
			   FCB_CLKD2                     => FCB_CLKD2,
      FCB_RST                   => FCB_RST,
      APUFCMDECODED             => APUFCMDECODED,
      APUFCMDECUDI              => APUFCMDECUDI,
      APUFCMDECUDIVALID         => APUFCMDECUDIVALID,
      APUFCMENDIAN              => APUFCMENDIAN,
      APUFCMFLUSH               => APUFCMFLUSH,
      APUFCMINSTRUCTION         => APUFCMINSTRUCTION,
      APUFCMINSTRVALID          => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN          => APUFCMLOADBYTEEN,
      APUFCMLOADDATA            => APUFCMLOADDATA,
      APUFCMLOADDVALID          => APUFCMLOADDVALID,
      APUFCMOPERANDVALID        => APUFCMOPERANDVALID,
      APUFCMRADATA              => APUFCMRADATA,
      APUFCMRBDATA              => APUFCMRBDATA,
      APUFCMWRITEBACKOK         => APUFCMWRITEBACKOK,
      APUFCMXERCA               => APUFCMXERCA,
      FCMAPUCR                  => FCMAPUCR,
      FCMAPUDCDCREN             => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN       => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING  => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP            => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE         => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE         => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW           => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW           => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW           => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD           => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD             => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP           => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN             => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN             => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE            => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE           => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE           => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE           => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN          => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN          => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY          => FCMAPUDECODEBUSY,
      FCMAPUDONE                => FCMAPUDONE,
      FCMAPUEXCEPTION           => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO      => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD          => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO   => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK            => FCMAPUINSTRACK,
      FCMAPULOADWAIT            => FCMAPULOADWAIT,
      FCMAPURESULT              => FCMAPURESULT,
      FCMAPURESULTVALID         => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY       => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA               => FCMAPUXERCA,
      FCMAPUXEROV               => FCMAPUXEROV);

  end generate;

  gen_apu_fpu_sp_full:	if (equalIgnoreCase(C_FPU_TYPE,"full") AND equalIgnoreCase(C_FAMILY,"virtex4") and equalIgnoreCase(C_PRECISION,"single")) generate
    
  netlist: apu_fpu_sp_full
    port map (
			   FCB_CLK                       => FCB_CLK,	 
			   FCB_CLKD2                     => FCB_CLKD2,
      FCB_RST                   => FCB_RST,
      APUFCMDECODED             => APUFCMDECODED,
      APUFCMDECUDI              => APUFCMDECUDI,
      APUFCMDECUDIVALID         => APUFCMDECUDIVALID,
      APUFCMENDIAN              => APUFCMENDIAN,
      APUFCMFLUSH               => APUFCMFLUSH,
      APUFCMINSTRUCTION         => APUFCMINSTRUCTION,
      APUFCMINSTRVALID          => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN          => APUFCMLOADBYTEEN,
      APUFCMLOADDATA            => APUFCMLOADDATA,
      APUFCMLOADDVALID          => APUFCMLOADDVALID,
      APUFCMOPERANDVALID        => APUFCMOPERANDVALID,
      APUFCMRADATA              => APUFCMRADATA,
      APUFCMRBDATA              => APUFCMRBDATA,
      APUFCMWRITEBACKOK         => APUFCMWRITEBACKOK,
      APUFCMXERCA               => APUFCMXERCA,
      FCMAPUCR                  => FCMAPUCR,
      FCMAPUDCDCREN             => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN       => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING  => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP            => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE         => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE         => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW           => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW           => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW           => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD           => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD             => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP           => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN             => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN             => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE            => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE           => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE           => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE           => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN          => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN          => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY          => FCMAPUDECODEBUSY,
      FCMAPUDONE                => FCMAPUDONE,
      FCMAPUEXCEPTION           => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO      => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD          => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO   => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK            => FCMAPUINSTRACK,
      FCMAPULOADWAIT            => FCMAPULOADWAIT,
      FCMAPURESULT              => FCMAPURESULT,
      FCMAPURESULTVALID         => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY       => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA               => FCMAPUXERCA,
      FCMAPUXEROV               => FCMAPUXEROV);

  end generate;


  gen_apu_fpu_dp_lite:	if (equalIgnoreCase(C_FPU_TYPE,"lite") AND equalIgnoreCase(C_FAMILY,"virtex4") and equalIgnoreCase(C_PRECISION,"double")) generate
    
  netlist: apu_fpu_dp_lite
    port map (
			   FCB_CLK                       => FCB_CLK,	 
			   FCB_CLKD2                     => FCB_CLKD2,
      FCB_RST                   => FCB_RST,
      APUFCMDECODED             => APUFCMDECODED,
      APUFCMDECUDI              => APUFCMDECUDI,
      APUFCMDECUDIVALID         => APUFCMDECUDIVALID,
      APUFCMENDIAN              => APUFCMENDIAN,
      APUFCMFLUSH               => APUFCMFLUSH,
      APUFCMINSTRUCTION         => APUFCMINSTRUCTION,
      APUFCMINSTRVALID          => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN          => APUFCMLOADBYTEEN,
      APUFCMLOADDATA            => APUFCMLOADDATA,
      APUFCMLOADDVALID          => APUFCMLOADDVALID,
      APUFCMOPERANDVALID        => APUFCMOPERANDVALID,
      APUFCMRADATA              => APUFCMRADATA,
      APUFCMRBDATA              => APUFCMRBDATA,
      APUFCMWRITEBACKOK         => APUFCMWRITEBACKOK,
      APUFCMXERCA               => APUFCMXERCA,
      FCMAPUCR                  => FCMAPUCR,
      FCMAPUDCDCREN             => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN       => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING  => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP            => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE         => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE         => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW           => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW           => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW           => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD           => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD             => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP           => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN             => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN             => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE            => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE           => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE           => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE           => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN          => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN          => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY          => FCMAPUDECODEBUSY,
      FCMAPUDONE                => FCMAPUDONE,
      FCMAPUEXCEPTION           => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO      => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD          => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO   => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK            => FCMAPUINSTRACK,
      FCMAPULOADWAIT            => FCMAPULOADWAIT,
      FCMAPURESULT              => FCMAPURESULT,
      FCMAPURESULTVALID         => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY       => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA               => FCMAPUXERCA,
      FCMAPUXEROV               => FCMAPUXEROV);

  end generate;

  gen_apu_fpu_dp_full:	if (equalIgnoreCase(C_FPU_TYPE,"full") AND equalIgnoreCase(C_FAMILY,"virtex4") and equalIgnoreCase(C_PRECISION,"double")) generate
    
  netlist: apu_fpu_dp_full
    port map (
			   FCB_CLK                       => FCB_CLK,	 
			   FCB_CLKD2                 => FCB_CLKD2,
      FCB_RST                   => FCB_RST,
      APUFCMDECODED             => APUFCMDECODED,
      APUFCMDECUDI              => APUFCMDECUDI,
      APUFCMDECUDIVALID         => APUFCMDECUDIVALID,
      APUFCMENDIAN              => APUFCMENDIAN,
      APUFCMFLUSH               => APUFCMFLUSH,
      APUFCMINSTRUCTION         => APUFCMINSTRUCTION,
      APUFCMINSTRVALID          => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN          => APUFCMLOADBYTEEN,
      APUFCMLOADDATA            => APUFCMLOADDATA,
      APUFCMLOADDVALID          => APUFCMLOADDVALID,
      APUFCMOPERANDVALID        => APUFCMOPERANDVALID,
      APUFCMRADATA              => APUFCMRADATA,
      APUFCMRBDATA              => APUFCMRBDATA,
      APUFCMWRITEBACKOK         => APUFCMWRITEBACKOK,
      APUFCMXERCA               => APUFCMXERCA,
      FCMAPUCR                  => FCMAPUCR,
      FCMAPUDCDCREN             => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN       => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING  => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP            => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE         => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE         => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW           => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW           => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW           => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD           => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD             => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP           => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN             => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN             => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE            => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE           => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE           => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE           => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN          => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN          => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY          => FCMAPUDECODEBUSY,
      FCMAPUDONE                => FCMAPUDONE,
      FCMAPUEXCEPTION           => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO      => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD          => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO   => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK            => FCMAPUINSTRACK,
      FCMAPULOADWAIT            => FCMAPULOADWAIT,
      FCMAPURESULT              => FCMAPURESULT,
      FCMAPURESULTVALID         => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY       => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA               => FCMAPUXERCA,
      FCMAPUXEROV               => FCMAPUXEROV);

  end generate;
  
end wrap;
-- **********************************************************************
-- *            CONFIGURATIONS
-- **********************************************************************

-- **********************************************************************
-- *            THE END
-- **********************************************************************
