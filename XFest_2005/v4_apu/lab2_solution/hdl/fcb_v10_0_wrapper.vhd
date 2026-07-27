-------------------------------------------------------------------------------
-- fcb_v10_0_wrapper.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

library fcb_v10_v1_00_a;
use fcb_v10_v1_00_a.all;

entity fcb_v10_0_wrapper is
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
  attribute x_core_info : STRING;
  attribute x_core_info of fcb_v10_0_wrapper: entity is "fcb_v10_v1_00_a";

end fcb_v10_0_wrapper;

architecture STRUCTURE of fcb_v10_0_wrapper is

  component fcb_v10 is
    generic (
      C_FCB_NUM_MASTERS : INTEGER;
      C_FCB_NUM_SLAVES : INTEGER;
      C_DATA_WIDTH : INTEGER;
      C_EXT_RESET_HIGH : INTEGER
    );
    port (
      FCB_CLK : in std_logic;
      SYS_RST : in std_logic;
      FCB_RST : out std_logic;
      M_DECODED : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_DECUDI : in std_logic_vector(0 to ((3*C_FCB_NUM_MASTERS)-1));
      M_DECUDIVALID : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_ENDIAN : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_FLUSH : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_INSTRUCTION : in std_logic_vector(0 to ((C_DATA_WIDTH*C_FCB_NUM_MASTERS)-1));
      M_INSTRVALID : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_LOADBYTEEN : in std_logic_vector(0 to ((C_DATA_WIDTH/8*C_FCB_NUM_MASTERS)-1));
      M_LOADDATA : in std_logic_vector(0 to ((C_DATA_WIDTH*C_FCB_NUM_MASTERS)-1));
      M_LOADDVALID : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_OPERANDVALID : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_RADATA : in std_logic_vector(0 to ((C_DATA_WIDTH*C_FCB_NUM_MASTERS)-1));
      M_RBDATA : in std_logic_vector(0 to ((C_DATA_WIDTH*C_FCB_NUM_MASTERS)-1));
      M_WRITEBACKOK : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
      M_XERCA : in std_logic_vector(0 to (C_FCB_NUM_MASTERS-1));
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
      FCB_RESULT : out std_logic_vector(0 to C_DATA_WIDTH-1);
      FCB_RESULTVALID : out std_logic;
      FCB_SLEEPNOTREADY : out std_logic;
      FCB_FCM_XERCA : out std_logic;
      FCB_XEROV : out std_logic;
      FCB_DECODED : out std_logic;
      FCB_DECUDI : out std_logic_vector(0 to 2);
      FCB_DECUDIVALID : out std_logic;
      FCB_ENDIAN : out std_logic;
      FCB_FLUSH : out std_logic;
      FCB_INSTRUCTION : out std_logic_vector(0 to C_DATA_WIDTH-1);
      FCB_INSTRVALID : out std_logic;
      FCB_LOADBYTEEN : out std_logic_vector(0 to C_DATA_WIDTH/8-1);
      FCB_LOADDATA : out std_logic_vector(0 to C_DATA_WIDTH-1);
      FCB_LOADDVALID : out std_logic;
      FCB_OPERANDVALID : out std_logic;
      FCB_RADATA : out std_logic_vector(0 to C_DATA_WIDTH-1);
      FCB_RBDATA : out std_logic_vector(0 to C_DATA_WIDTH-1);
      FCB_WRITEBACKOK : out std_logic;
      FCB_APU_XERCA : out std_logic;
      FCB_ABORTDECODE : out std_logic;
      Sl_CR : in std_logic_vector(0 to ((4*C_FCB_NUM_SLAVES)-1));
      Sl_DCDCREN : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDFORCEALIGN : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDFORCEBESTEERING : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDFPUOP : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDGPRWRITE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDLDSTBYTE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDLDSTDW : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDLDSTHW : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDLDSTQW : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDLDSTWD : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDLOAD : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDPRIVOP : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDRAEN : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDRBEN : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDSTORE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDTRAPBE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDTRAPLE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDUPDATE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDXERCAEN : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DCDXEROVEN : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DECODEBUSY : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_DONE : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_EXCEPTION : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_EXEBLOCKINGMCO : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_EXECRFIELD : in std_logic_vector(0 to ((3*C_FCB_NUM_SLAVES)-1));
      Sl_EXENONBLOCKINGMCO : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_INSTRACK : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_LOADWAIT : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_RESULT : in std_logic_vector(0 to ((C_DATA_WIDTH*C_FCB_NUM_SLAVES)-1));
      Sl_RESULTVALID : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_SLEEPNOTREADY : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_XERCA : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1));
      Sl_XEROV : in std_logic_vector(0 to (C_FCB_NUM_SLAVES-1))
    );
  end component;

begin

  fcb_v10_0 : fcb_v10
    generic map (
      C_FCB_NUM_MASTERS => 1,
      C_FCB_NUM_SLAVES => 1,
      C_DATA_WIDTH => 32,
      C_EXT_RESET_HIGH => 1
    )
    port map (
      FCB_CLK => FCB_CLK,
      SYS_RST => SYS_RST,
      FCB_RST => FCB_RST,
      M_DECODED => M_DECODED,
      M_DECUDI => M_DECUDI,
      M_DECUDIVALID => M_DECUDIVALID,
      M_ENDIAN => M_ENDIAN,
      M_FLUSH => M_FLUSH,
      M_INSTRUCTION => M_INSTRUCTION,
      M_INSTRVALID => M_INSTRVALID,
      M_LOADBYTEEN => M_LOADBYTEEN,
      M_LOADDATA => M_LOADDATA,
      M_LOADDVALID => M_LOADDVALID,
      M_OPERANDVALID => M_OPERANDVALID,
      M_RADATA => M_RADATA,
      M_RBDATA => M_RBDATA,
      M_WRITEBACKOK => M_WRITEBACKOK,
      M_XERCA => M_XERCA,
      FCB_CR => FCB_CR,
      FCB_DCDCREN => FCB_DCDCREN,
      FCB_DCDFORCEALIGN => FCB_DCDFORCEALIGN,
      FCB_DCDFORCEBESTEERING => FCB_DCDFORCEBESTEERING,
      FCB_DCDFPUOP => FCB_DCDFPUOP,
      FCB_DCDGPRWRITE => FCB_DCDGPRWRITE,
      FCB_DCDLDSTBYTE => FCB_DCDLDSTBYTE,
      FCB_DCDLDSTDW => FCB_DCDLDSTDW,
      FCB_DCDLDSTHW => FCB_DCDLDSTHW,
      FCB_DCDLDSTQW => FCB_DCDLDSTQW,
      FCB_DCDLDSTWD => FCB_DCDLDSTWD,
      FCB_DCDLOAD => FCB_DCDLOAD,
      FCB_DCDPRIVOP => FCB_DCDPRIVOP,
      FCB_DCDRAEN => FCB_DCDRAEN,
      FCB_DCDRBEN => FCB_DCDRBEN,
      FCB_DCDSTORE => FCB_DCDSTORE,
      FCB_DCDTRAPBE => FCB_DCDTRAPBE,
      FCB_DCDTRAPLE => FCB_DCDTRAPLE,
      FCB_DCDUPDATE => FCB_DCDUPDATE,
      FCB_DCDXERCAEN => FCB_DCDXERCAEN,
      FCB_DCDXEROVEN => FCB_DCDXEROVEN,
      FCB_DECODEBUSY => FCB_DECODEBUSY,
      FCB_DONE => FCB_DONE,
      FCB_EXCEPTION => FCB_EXCEPTION,
      FCB_EXEBLOCKINGMCO => FCB_EXEBLOCKINGMCO,
      FCB_EXECRFIELD => FCB_EXECRFIELD,
      FCB_EXENONBLOCKINGMCO => FCB_EXENONBLOCKINGMCO,
      FCB_INSTRACK => FCB_INSTRACK,
      FCB_LOADWAIT => FCB_LOADWAIT,
      FCB_RESULT => FCB_RESULT,
      FCB_RESULTVALID => FCB_RESULTVALID,
      FCB_SLEEPNOTREADY => FCB_SLEEPNOTREADY,
      FCB_FCM_XERCA => FCB_FCM_XERCA,
      FCB_XEROV => FCB_XEROV,
      FCB_DECODED => FCB_DECODED,
      FCB_DECUDI => FCB_DECUDI,
      FCB_DECUDIVALID => FCB_DECUDIVALID,
      FCB_ENDIAN => FCB_ENDIAN,
      FCB_FLUSH => FCB_FLUSH,
      FCB_INSTRUCTION => FCB_INSTRUCTION,
      FCB_INSTRVALID => FCB_INSTRVALID,
      FCB_LOADBYTEEN => FCB_LOADBYTEEN,
      FCB_LOADDATA => FCB_LOADDATA,
      FCB_LOADDVALID => FCB_LOADDVALID,
      FCB_OPERANDVALID => FCB_OPERANDVALID,
      FCB_RADATA => FCB_RADATA,
      FCB_RBDATA => FCB_RBDATA,
      FCB_WRITEBACKOK => FCB_WRITEBACKOK,
      FCB_APU_XERCA => FCB_APU_XERCA,
      FCB_ABORTDECODE => FCB_ABORTDECODE,
      Sl_CR => Sl_CR,
      Sl_DCDCREN => Sl_DCDCREN,
      Sl_DCDFORCEALIGN => Sl_DCDFORCEALIGN,
      Sl_DCDFORCEBESTEERING => Sl_DCDFORCEBESTEERING,
      Sl_DCDFPUOP => Sl_DCDFPUOP,
      Sl_DCDGPRWRITE => Sl_DCDGPRWRITE,
      Sl_DCDLDSTBYTE => Sl_DCDLDSTBYTE,
      Sl_DCDLDSTDW => Sl_DCDLDSTDW,
      Sl_DCDLDSTHW => Sl_DCDLDSTHW,
      Sl_DCDLDSTQW => Sl_DCDLDSTQW,
      Sl_DCDLDSTWD => Sl_DCDLDSTWD,
      Sl_DCDLOAD => Sl_DCDLOAD,
      Sl_DCDPRIVOP => Sl_DCDPRIVOP,
      Sl_DCDRAEN => Sl_DCDRAEN,
      Sl_DCDRBEN => Sl_DCDRBEN,
      Sl_DCDSTORE => Sl_DCDSTORE,
      Sl_DCDTRAPBE => Sl_DCDTRAPBE,
      Sl_DCDTRAPLE => Sl_DCDTRAPLE,
      Sl_DCDUPDATE => Sl_DCDUPDATE,
      Sl_DCDXERCAEN => Sl_DCDXERCAEN,
      Sl_DCDXEROVEN => Sl_DCDXEROVEN,
      Sl_DECODEBUSY => Sl_DECODEBUSY,
      Sl_DONE => Sl_DONE,
      Sl_EXCEPTION => Sl_EXCEPTION,
      Sl_EXEBLOCKINGMCO => Sl_EXEBLOCKINGMCO,
      Sl_EXECRFIELD => Sl_EXECRFIELD,
      Sl_EXENONBLOCKINGMCO => Sl_EXENONBLOCKINGMCO,
      Sl_INSTRACK => Sl_INSTRACK,
      Sl_LOADWAIT => Sl_LOADWAIT,
      Sl_RESULT => Sl_RESULT,
      Sl_RESULTVALID => Sl_RESULTVALID,
      Sl_SLEEPNOTREADY => Sl_SLEEPNOTREADY,
      Sl_XERCA => Sl_XERCA,
      Sl_XEROV => Sl_XEROV
    );

end architecture STRUCTURE;

