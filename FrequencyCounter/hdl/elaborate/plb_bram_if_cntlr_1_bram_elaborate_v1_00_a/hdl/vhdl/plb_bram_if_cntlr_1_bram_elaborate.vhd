-------------------------------------------------------------------------------
-- plb_bram_if_cntlr_1_bram_elaborate.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

entity plb_bram_if_cntlr_1_bram_elaborate is
  generic (
    C_MEMSIZE : integer;
    C_PORT_DWIDTH : integer;
    C_PORT_AWIDTH : integer;
    C_NUM_WE : integer;
    C_FAMILY : string
    );
  port (
    BRAM_Rst_A : in std_logic;
    BRAM_Clk_A : in std_logic;
    BRAM_EN_A : in std_logic;
    BRAM_WEN_A : in std_logic_vector(0 to C_NUM_WE-1);
    BRAM_Addr_A : in std_logic_vector(0 to C_PORT_AWIDTH-1);
    BRAM_Din_A : out std_logic_vector(0 to C_PORT_DWIDTH-1);
    BRAM_Dout_A : in std_logic_vector(0 to C_PORT_DWIDTH-1);
    BRAM_Rst_B : in std_logic;
    BRAM_Clk_B : in std_logic;
    BRAM_EN_B : in std_logic;
    BRAM_WEN_B : in std_logic_vector(0 to C_NUM_WE-1);
    BRAM_Addr_B : in std_logic_vector(0 to C_PORT_AWIDTH-1);
    BRAM_Din_B : out std_logic_vector(0 to C_PORT_DWIDTH-1);
    BRAM_Dout_B : in std_logic_vector(0 to C_PORT_DWIDTH-1)
  );
end plb_bram_if_cntlr_1_bram_elaborate;

architecture STRUCTURE of plb_bram_if_cntlr_1_bram_elaborate is

  attribute WRITE_MODE_A : string;
  attribute WRITE_MODE_B : string;
  attribute READ_WIDTH_A : integer;
  attribute READ_WIDTH_B : integer;
  attribute WRITE_WIDTH_A : integer;
  attribute WRITE_WIDTH_B : integer;
  attribute RAM_EXTENSION_A : string;
  attribute RAM_EXTENSION_B : string;

  component RAMB16 is
    generic (
      WRITE_MODE_A : string;
      WRITE_MODE_B : string;
      READ_WIDTH_A : integer;
      READ_WIDTH_B : integer;
      WRITE_WIDTH_A : integer;
      WRITE_WIDTH_B : integer;
      RAM_EXTENSION_A : string;
      RAM_EXTENSION_B : string
    );
    port (
      ADDRA : in std_logic_vector(14 downto 0);
      CASCADEINA : in std_logic;
      CASCADEOUTA : out std_logic;
      CLKA : in std_logic;
      DIA : in std_logic_vector(31 downto 0);
      DIPA : in std_logic_vector(3 downto 0);
      DOA : out std_logic_vector(31 downto 0);
      DOPA : out std_logic_vector(3 downto 0);
      ENA : in std_logic;
      REGCEA : in std_logic;
      SSRA : in std_logic;
      WEA : in std_logic_vector(3 downto 0);
      ADDRB : in std_logic_vector(14 downto 0);
      CASCADEINB : in std_logic;
      CASCADEOUTB : out std_logic;
      CLKB : in std_logic;
      DIB : in std_logic_vector(31 downto 0);
      DIPB : in std_logic_vector(3 downto 0);
      DOB : out std_logic_vector(31 downto 0);
      DOPB : out std_logic_vector(3 downto 0);
      ENB : in std_logic;
      REGCEB : in std_logic;
      SSRB : in std_logic;
      WEB : in std_logic_vector(3 downto 0)
    );
  end component;

  attribute WRITE_MODE_A of RAMB16: component is "WRITE_FIRST";
  attribute WRITE_MODE_B of RAMB16: component is "WRITE_FIRST";
  attribute READ_WIDTH_A of RAMB16: component is 9;
  attribute READ_WIDTH_B of RAMB16: component is 9;
  attribute WRITE_WIDTH_A of RAMB16: component is 9;
  attribute WRITE_WIDTH_B of RAMB16: component is 9;
  attribute RAM_EXTENSION_A of RAMB16: component is "NONE";
  attribute RAM_EXTENSION_B of RAMB16: component is "NONE";

  -- Internal signals

  signal net_gnd0 : std_logic;
  signal net_gnd4 : std_logic_vector(3 downto 0);
  signal net_vcc0 : std_logic;
  signal pgassign1 : std_logic_vector(14 downto 0);
  signal pgassign10 : std_logic_vector(31 downto 0);
  signal pgassign11 : std_logic_vector(31 downto 0);
  signal pgassign12 : std_logic_vector(3 downto 0);
  signal pgassign13 : std_logic_vector(14 downto 0);
  signal pgassign14 : std_logic_vector(31 downto 0);
  signal pgassign15 : std_logic_vector(31 downto 0);
  signal pgassign16 : std_logic_vector(3 downto 0);
  signal pgassign17 : std_logic_vector(14 downto 0);
  signal pgassign18 : std_logic_vector(31 downto 0);
  signal pgassign19 : std_logic_vector(31 downto 0);
  signal pgassign2 : std_logic_vector(31 downto 0);
  signal pgassign20 : std_logic_vector(3 downto 0);
  signal pgassign21 : std_logic_vector(14 downto 0);
  signal pgassign22 : std_logic_vector(31 downto 0);
  signal pgassign23 : std_logic_vector(31 downto 0);
  signal pgassign24 : std_logic_vector(3 downto 0);
  signal pgassign25 : std_logic_vector(14 downto 0);
  signal pgassign26 : std_logic_vector(31 downto 0);
  signal pgassign27 : std_logic_vector(31 downto 0);
  signal pgassign28 : std_logic_vector(3 downto 0);
  signal pgassign29 : std_logic_vector(14 downto 0);
  signal pgassign3 : std_logic_vector(31 downto 0);
  signal pgassign30 : std_logic_vector(31 downto 0);
  signal pgassign31 : std_logic_vector(31 downto 0);
  signal pgassign32 : std_logic_vector(3 downto 0);
  signal pgassign33 : std_logic_vector(14 downto 0);
  signal pgassign34 : std_logic_vector(31 downto 0);
  signal pgassign35 : std_logic_vector(31 downto 0);
  signal pgassign36 : std_logic_vector(3 downto 0);
  signal pgassign37 : std_logic_vector(14 downto 0);
  signal pgassign38 : std_logic_vector(31 downto 0);
  signal pgassign39 : std_logic_vector(31 downto 0);
  signal pgassign4 : std_logic_vector(3 downto 0);
  signal pgassign40 : std_logic_vector(3 downto 0);
  signal pgassign41 : std_logic_vector(14 downto 0);
  signal pgassign42 : std_logic_vector(31 downto 0);
  signal pgassign43 : std_logic_vector(31 downto 0);
  signal pgassign44 : std_logic_vector(3 downto 0);
  signal pgassign45 : std_logic_vector(14 downto 0);
  signal pgassign46 : std_logic_vector(31 downto 0);
  signal pgassign47 : std_logic_vector(31 downto 0);
  signal pgassign48 : std_logic_vector(3 downto 0);
  signal pgassign49 : std_logic_vector(14 downto 0);
  signal pgassign5 : std_logic_vector(14 downto 0);
  signal pgassign50 : std_logic_vector(31 downto 0);
  signal pgassign51 : std_logic_vector(31 downto 0);
  signal pgassign52 : std_logic_vector(3 downto 0);
  signal pgassign53 : std_logic_vector(14 downto 0);
  signal pgassign54 : std_logic_vector(31 downto 0);
  signal pgassign55 : std_logic_vector(31 downto 0);
  signal pgassign56 : std_logic_vector(3 downto 0);
  signal pgassign57 : std_logic_vector(14 downto 0);
  signal pgassign58 : std_logic_vector(31 downto 0);
  signal pgassign59 : std_logic_vector(31 downto 0);
  signal pgassign6 : std_logic_vector(31 downto 0);
  signal pgassign60 : std_logic_vector(3 downto 0);
  signal pgassign61 : std_logic_vector(14 downto 0);
  signal pgassign62 : std_logic_vector(31 downto 0);
  signal pgassign63 : std_logic_vector(31 downto 0);
  signal pgassign64 : std_logic_vector(3 downto 0);
  signal pgassign65 : std_logic_vector(0 downto 0);
  signal pgassign66 : std_logic_vector(2 downto 0);
  signal pgassign67 : std_logic_vector(23 downto 0);
  signal pgassign7 : std_logic_vector(31 downto 0);
  signal pgassign8 : std_logic_vector(3 downto 0);
  signal pgassign9 : std_logic_vector(14 downto 0);

begin

  -- Internal assignments

  pgassign65(0 downto 0) <= B"1";
  pgassign66(2 downto 0) <= B"000";
  pgassign67(23 downto 0) <= B"000000000000000000000000";
  pgassign1(14 downto 14) <= B"1";
  pgassign1(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign1(2 downto 0) <= B"000";
  pgassign2(31 downto 8) <= B"000000000000000000000000";
  pgassign2(7 downto 0) <= BRAM_Dout_A(0 to 7);
  BRAM_Din_A(0 to 7) <= pgassign3(7 downto 0);
  pgassign4(3 downto 3) <= BRAM_WEN_A(0 to 0);
  pgassign4(2 downto 2) <= BRAM_WEN_A(0 to 0);
  pgassign4(1 downto 1) <= BRAM_WEN_A(0 to 0);
  pgassign4(0 downto 0) <= BRAM_WEN_A(0 to 0);
  pgassign5(14 downto 14) <= B"1";
  pgassign5(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign5(2 downto 0) <= B"000";
  pgassign6(31 downto 8) <= B"000000000000000000000000";
  pgassign6(7 downto 0) <= BRAM_Dout_B(0 to 7);
  BRAM_Din_B(0 to 7) <= pgassign7(7 downto 0);
  pgassign8(3 downto 3) <= BRAM_WEN_B(0 to 0);
  pgassign8(2 downto 2) <= BRAM_WEN_B(0 to 0);
  pgassign8(1 downto 1) <= BRAM_WEN_B(0 to 0);
  pgassign8(0 downto 0) <= BRAM_WEN_B(0 to 0);
  pgassign9(14 downto 14) <= B"1";
  pgassign9(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign9(2 downto 0) <= B"000";
  pgassign10(31 downto 8) <= B"000000000000000000000000";
  pgassign10(7 downto 0) <= BRAM_Dout_A(8 to 15);
  BRAM_Din_A(8 to 15) <= pgassign11(7 downto 0);
  pgassign12(3 downto 3) <= BRAM_WEN_A(1 to 1);
  pgassign12(2 downto 2) <= BRAM_WEN_A(1 to 1);
  pgassign12(1 downto 1) <= BRAM_WEN_A(1 to 1);
  pgassign12(0 downto 0) <= BRAM_WEN_A(1 to 1);
  pgassign13(14 downto 14) <= B"1";
  pgassign13(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign13(2 downto 0) <= B"000";
  pgassign14(31 downto 8) <= B"000000000000000000000000";
  pgassign14(7 downto 0) <= BRAM_Dout_B(8 to 15);
  BRAM_Din_B(8 to 15) <= pgassign15(7 downto 0);
  pgassign16(3 downto 3) <= BRAM_WEN_B(1 to 1);
  pgassign16(2 downto 2) <= BRAM_WEN_B(1 to 1);
  pgassign16(1 downto 1) <= BRAM_WEN_B(1 to 1);
  pgassign16(0 downto 0) <= BRAM_WEN_B(1 to 1);
  pgassign17(14 downto 14) <= B"1";
  pgassign17(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign17(2 downto 0) <= B"000";
  pgassign18(31 downto 8) <= B"000000000000000000000000";
  pgassign18(7 downto 0) <= BRAM_Dout_A(16 to 23);
  BRAM_Din_A(16 to 23) <= pgassign19(7 downto 0);
  pgassign20(3 downto 3) <= BRAM_WEN_A(2 to 2);
  pgassign20(2 downto 2) <= BRAM_WEN_A(2 to 2);
  pgassign20(1 downto 1) <= BRAM_WEN_A(2 to 2);
  pgassign20(0 downto 0) <= BRAM_WEN_A(2 to 2);
  pgassign21(14 downto 14) <= B"1";
  pgassign21(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign21(2 downto 0) <= B"000";
  pgassign22(31 downto 8) <= B"000000000000000000000000";
  pgassign22(7 downto 0) <= BRAM_Dout_B(16 to 23);
  BRAM_Din_B(16 to 23) <= pgassign23(7 downto 0);
  pgassign24(3 downto 3) <= BRAM_WEN_B(2 to 2);
  pgassign24(2 downto 2) <= BRAM_WEN_B(2 to 2);
  pgassign24(1 downto 1) <= BRAM_WEN_B(2 to 2);
  pgassign24(0 downto 0) <= BRAM_WEN_B(2 to 2);
  pgassign25(14 downto 14) <= B"1";
  pgassign25(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign25(2 downto 0) <= B"000";
  pgassign26(31 downto 8) <= B"000000000000000000000000";
  pgassign26(7 downto 0) <= BRAM_Dout_A(24 to 31);
  BRAM_Din_A(24 to 31) <= pgassign27(7 downto 0);
  pgassign28(3 downto 3) <= BRAM_WEN_A(3 to 3);
  pgassign28(2 downto 2) <= BRAM_WEN_A(3 to 3);
  pgassign28(1 downto 1) <= BRAM_WEN_A(3 to 3);
  pgassign28(0 downto 0) <= BRAM_WEN_A(3 to 3);
  pgassign29(14 downto 14) <= B"1";
  pgassign29(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign29(2 downto 0) <= B"000";
  pgassign30(31 downto 8) <= B"000000000000000000000000";
  pgassign30(7 downto 0) <= BRAM_Dout_B(24 to 31);
  BRAM_Din_B(24 to 31) <= pgassign31(7 downto 0);
  pgassign32(3 downto 3) <= BRAM_WEN_B(3 to 3);
  pgassign32(2 downto 2) <= BRAM_WEN_B(3 to 3);
  pgassign32(1 downto 1) <= BRAM_WEN_B(3 to 3);
  pgassign32(0 downto 0) <= BRAM_WEN_B(3 to 3);
  pgassign33(14 downto 14) <= B"1";
  pgassign33(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign33(2 downto 0) <= B"000";
  pgassign34(31 downto 8) <= B"000000000000000000000000";
  pgassign34(7 downto 0) <= BRAM_Dout_A(32 to 39);
  BRAM_Din_A(32 to 39) <= pgassign35(7 downto 0);
  pgassign36(3 downto 3) <= BRAM_WEN_A(4 to 4);
  pgassign36(2 downto 2) <= BRAM_WEN_A(4 to 4);
  pgassign36(1 downto 1) <= BRAM_WEN_A(4 to 4);
  pgassign36(0 downto 0) <= BRAM_WEN_A(4 to 4);
  pgassign37(14 downto 14) <= B"1";
  pgassign37(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign37(2 downto 0) <= B"000";
  pgassign38(31 downto 8) <= B"000000000000000000000000";
  pgassign38(7 downto 0) <= BRAM_Dout_B(32 to 39);
  BRAM_Din_B(32 to 39) <= pgassign39(7 downto 0);
  pgassign40(3 downto 3) <= BRAM_WEN_B(4 to 4);
  pgassign40(2 downto 2) <= BRAM_WEN_B(4 to 4);
  pgassign40(1 downto 1) <= BRAM_WEN_B(4 to 4);
  pgassign40(0 downto 0) <= BRAM_WEN_B(4 to 4);
  pgassign41(14 downto 14) <= B"1";
  pgassign41(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign41(2 downto 0) <= B"000";
  pgassign42(31 downto 8) <= B"000000000000000000000000";
  pgassign42(7 downto 0) <= BRAM_Dout_A(40 to 47);
  BRAM_Din_A(40 to 47) <= pgassign43(7 downto 0);
  pgassign44(3 downto 3) <= BRAM_WEN_A(5 to 5);
  pgassign44(2 downto 2) <= BRAM_WEN_A(5 to 5);
  pgassign44(1 downto 1) <= BRAM_WEN_A(5 to 5);
  pgassign44(0 downto 0) <= BRAM_WEN_A(5 to 5);
  pgassign45(14 downto 14) <= B"1";
  pgassign45(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign45(2 downto 0) <= B"000";
  pgassign46(31 downto 8) <= B"000000000000000000000000";
  pgassign46(7 downto 0) <= BRAM_Dout_B(40 to 47);
  BRAM_Din_B(40 to 47) <= pgassign47(7 downto 0);
  pgassign48(3 downto 3) <= BRAM_WEN_B(5 to 5);
  pgassign48(2 downto 2) <= BRAM_WEN_B(5 to 5);
  pgassign48(1 downto 1) <= BRAM_WEN_B(5 to 5);
  pgassign48(0 downto 0) <= BRAM_WEN_B(5 to 5);
  pgassign49(14 downto 14) <= B"1";
  pgassign49(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign49(2 downto 0) <= B"000";
  pgassign50(31 downto 8) <= B"000000000000000000000000";
  pgassign50(7 downto 0) <= BRAM_Dout_A(48 to 55);
  BRAM_Din_A(48 to 55) <= pgassign51(7 downto 0);
  pgassign52(3 downto 3) <= BRAM_WEN_A(6 to 6);
  pgassign52(2 downto 2) <= BRAM_WEN_A(6 to 6);
  pgassign52(1 downto 1) <= BRAM_WEN_A(6 to 6);
  pgassign52(0 downto 0) <= BRAM_WEN_A(6 to 6);
  pgassign53(14 downto 14) <= B"1";
  pgassign53(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign53(2 downto 0) <= B"000";
  pgassign54(31 downto 8) <= B"000000000000000000000000";
  pgassign54(7 downto 0) <= BRAM_Dout_B(48 to 55);
  BRAM_Din_B(48 to 55) <= pgassign55(7 downto 0);
  pgassign56(3 downto 3) <= BRAM_WEN_B(6 to 6);
  pgassign56(2 downto 2) <= BRAM_WEN_B(6 to 6);
  pgassign56(1 downto 1) <= BRAM_WEN_B(6 to 6);
  pgassign56(0 downto 0) <= BRAM_WEN_B(6 to 6);
  pgassign57(14 downto 14) <= B"1";
  pgassign57(13 downto 3) <= BRAM_Addr_A(18 to 28);
  pgassign57(2 downto 0) <= B"000";
  pgassign58(31 downto 8) <= B"000000000000000000000000";
  pgassign58(7 downto 0) <= BRAM_Dout_A(56 to 63);
  BRAM_Din_A(56 to 63) <= pgassign59(7 downto 0);
  pgassign60(3 downto 3) <= BRAM_WEN_A(7 to 7);
  pgassign60(2 downto 2) <= BRAM_WEN_A(7 to 7);
  pgassign60(1 downto 1) <= BRAM_WEN_A(7 to 7);
  pgassign60(0 downto 0) <= BRAM_WEN_A(7 to 7);
  pgassign61(14 downto 14) <= B"1";
  pgassign61(13 downto 3) <= BRAM_Addr_B(18 to 28);
  pgassign61(2 downto 0) <= B"000";
  pgassign62(31 downto 8) <= B"000000000000000000000000";
  pgassign62(7 downto 0) <= BRAM_Dout_B(56 to 63);
  BRAM_Din_B(56 to 63) <= pgassign63(7 downto 0);
  pgassign64(3 downto 3) <= BRAM_WEN_B(7 to 7);
  pgassign64(2 downto 2) <= BRAM_WEN_B(7 to 7);
  pgassign64(1 downto 1) <= BRAM_WEN_B(7 to 7);
  pgassign64(0 downto 0) <= BRAM_WEN_B(7 to 7);
  net_gnd0 <= '0';
  net_gnd4(3 downto 0) <= B"0000";
  net_vcc0 <= '1';

  ramb16_0 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign1,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign2,
      DIPA => net_gnd4,
      DOA => pgassign3,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign4,
      ADDRB => pgassign5,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign6,
      DIPB => net_gnd4,
      DOB => pgassign7,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign8
    );

  ramb16_1 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign9,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign10,
      DIPA => net_gnd4,
      DOA => pgassign11,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign12,
      ADDRB => pgassign13,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign14,
      DIPB => net_gnd4,
      DOB => pgassign15,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign16
    );

  ramb16_2 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign17,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign18,
      DIPA => net_gnd4,
      DOA => pgassign19,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign20,
      ADDRB => pgassign21,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign22,
      DIPB => net_gnd4,
      DOB => pgassign23,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign24
    );

  ramb16_3 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign25,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign26,
      DIPA => net_gnd4,
      DOA => pgassign27,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign28,
      ADDRB => pgassign29,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign30,
      DIPB => net_gnd4,
      DOB => pgassign31,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign32
    );

  ramb16_4 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign33,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign34,
      DIPA => net_gnd4,
      DOA => pgassign35,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign36,
      ADDRB => pgassign37,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign38,
      DIPB => net_gnd4,
      DOB => pgassign39,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign40
    );

  ramb16_5 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign41,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign42,
      DIPA => net_gnd4,
      DOA => pgassign43,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign44,
      ADDRB => pgassign45,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign46,
      DIPB => net_gnd4,
      DOB => pgassign47,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign48
    );

  ramb16_6 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign49,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign50,
      DIPA => net_gnd4,
      DOA => pgassign51,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign52,
      ADDRB => pgassign53,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign54,
      DIPB => net_gnd4,
      DOB => pgassign55,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign56
    );

  ramb16_7 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign57,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => pgassign58,
      DIPA => net_gnd4,
      DOA => pgassign59,
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign60,
      ADDRB => pgassign61,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => pgassign62,
      DIPB => net_gnd4,
      DOB => pgassign63,
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign64
    );

end architecture STRUCTURE;

