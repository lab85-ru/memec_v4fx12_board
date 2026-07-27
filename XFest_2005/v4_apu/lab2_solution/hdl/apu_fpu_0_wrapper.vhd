-------------------------------------------------------------------------------
-- apu_fpu_0_wrapper.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

library common_v1_00_a;
use common_v1_00_a.all;

library apu_fpu_v1_00_a;
use apu_fpu_v1_00_a.all;

entity apu_fpu_0_wrapper is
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
  attribute x_core_info : STRING;
  attribute x_core_info of apu_fpu_0_wrapper: entity is "apu_fpu_v1_00_a";

end apu_fpu_0_wrapper;

architecture STRUCTURE of apu_fpu_0_wrapper is

  component apu_fpu is
    generic (
      C_FAMILY : string;
      C_FPU_TYPE : string;
      C_PRECISION : string
    );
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

begin

  apu_fpu_0 : apu_fpu
    generic map (
      C_FAMILY => "virtex4",
      C_FPU_TYPE => "full",
      C_PRECISION => "single"
    )
    port map (
      FCB_CLK => FCB_CLK,
      FCB_CLKD2 => FCB_CLKD2,
      FCB_RST => FCB_RST,
      APUFCMDECODED => APUFCMDECODED,
      APUFCMDECUDI => APUFCMDECUDI,
      APUFCMDECUDIVALID => APUFCMDECUDIVALID,
      APUFCMENDIAN => APUFCMENDIAN,
      APUFCMFLUSH => APUFCMFLUSH,
      APUFCMINSTRUCTION => APUFCMINSTRUCTION,
      APUFCMINSTRVALID => APUFCMINSTRVALID,
      APUFCMLOADBYTEEN => APUFCMLOADBYTEEN,
      APUFCMLOADDATA => APUFCMLOADDATA,
      APUFCMLOADDVALID => APUFCMLOADDVALID,
      APUFCMOPERANDVALID => APUFCMOPERANDVALID,
      APUFCMRADATA => APUFCMRADATA,
      APUFCMRBDATA => APUFCMRBDATA,
      APUFCMWRITEBACKOK => APUFCMWRITEBACKOK,
      APUFCMXERCA => APUFCMXERCA,
      FCMAPUCR => FCMAPUCR,
      FCMAPUDCDCREN => FCMAPUDCDCREN,
      FCMAPUDCDFORCEALIGN => FCMAPUDCDFORCEALIGN,
      FCMAPUDCDFORCEBESTEERING => FCMAPUDCDFORCEBESTEERING,
      FCMAPUDCDFPUOP => FCMAPUDCDFPUOP,
      FCMAPUDCDGPRWRITE => FCMAPUDCDGPRWRITE,
      FCMAPUDCDLDSTBYTE => FCMAPUDCDLDSTBYTE,
      FCMAPUDCDLDSTDW => FCMAPUDCDLDSTDW,
      FCMAPUDCDLDSTHW => FCMAPUDCDLDSTHW,
      FCMAPUDCDLDSTQW => FCMAPUDCDLDSTQW,
      FCMAPUDCDLDSTWD => FCMAPUDCDLDSTWD,
      FCMAPUDCDLOAD => FCMAPUDCDLOAD,
      FCMAPUDCDPRIVOP => FCMAPUDCDPRIVOP,
      FCMAPUDCDRAEN => FCMAPUDCDRAEN,
      FCMAPUDCDRBEN => FCMAPUDCDRBEN,
      FCMAPUDCDSTORE => FCMAPUDCDSTORE,
      FCMAPUDCDTRAPBE => FCMAPUDCDTRAPBE,
      FCMAPUDCDTRAPLE => FCMAPUDCDTRAPLE,
      FCMAPUDCDUPDATE => FCMAPUDCDUPDATE,
      FCMAPUDCDXERCAEN => FCMAPUDCDXERCAEN,
      FCMAPUDCDXEROVEN => FCMAPUDCDXEROVEN,
      FCMAPUDECODEBUSY => FCMAPUDECODEBUSY,
      FCMAPUDONE => FCMAPUDONE,
      FCMAPUEXCEPTION => FCMAPUEXCEPTION,
      FCMAPUEXEBLOCKINGMCO => FCMAPUEXEBLOCKINGMCO,
      FCMAPUEXECRFIELD => FCMAPUEXECRFIELD,
      FCMAPUEXENONBLOCKINGMCO => FCMAPUEXENONBLOCKINGMCO,
      FCMAPUINSTRACK => FCMAPUINSTRACK,
      FCMAPULOADWAIT => FCMAPULOADWAIT,
      FCMAPURESULT => FCMAPURESULT,
      FCMAPURESULTVALID => FCMAPURESULTVALID,
      FCMAPUSLEEPNOTREADY => FCMAPUSLEEPNOTREADY,
      FCMAPUXERCA => FCMAPUXERCA,
      FCMAPUXEROV => FCMAPUXEROV
    );

end architecture STRUCTURE;

