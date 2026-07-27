-------------------------------------------------------------------------------
-- isocm_bram_elaborate.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

entity isocm_bram_elaborate is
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
end isocm_bram_elaborate;

architecture STRUCTURE of isocm_bram_elaborate is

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
  attribute READ_WIDTH_A of RAMB16: component is 36;
  attribute READ_WIDTH_B of RAMB16: component is 36;
  attribute WRITE_WIDTH_A of RAMB16: component is 36;
  attribute WRITE_WIDTH_B of RAMB16: component is 36;
  attribute RAM_EXTENSION_A of RAMB16: component is "NONE";
  attribute RAM_EXTENSION_B of RAMB16: component is "NONE";

  -- Internal signals

  signal net_gnd0 : std_logic;
  signal net_gnd4 : std_logic_vector(3 downto 0);
  signal net_vcc0 : std_logic;
  signal pgassign1 : std_logic_vector(14 downto 0);
  signal pgassign10 : std_logic_vector(4 downto 0);
  signal pgassign2 : std_logic_vector(3 downto 0);
  signal pgassign3 : std_logic_vector(14 downto 0);
  signal pgassign4 : std_logic_vector(3 downto 0);
  signal pgassign5 : std_logic_vector(14 downto 0);
  signal pgassign6 : std_logic_vector(3 downto 0);
  signal pgassign7 : std_logic_vector(14 downto 0);
  signal pgassign8 : std_logic_vector(3 downto 0);
  signal pgassign9 : std_logic_vector(0 downto 0);

begin

  -- Internal assignments

  pgassign9(0 downto 0) <= B"1";
  pgassign10(4 downto 0) <= B"00000";
  pgassign1(14 downto 14) <= B"1";
  pgassign1(13 downto 5) <= BRAM_Addr_A(20 to 28);
  pgassign1(4 downto 0) <= B"00000";
  pgassign2(3 downto 3) <= BRAM_WEN_A(0 to 0);
  pgassign2(2 downto 2) <= BRAM_WEN_A(0 to 0);
  pgassign2(1 downto 1) <= BRAM_WEN_A(0 to 0);
  pgassign2(0 downto 0) <= BRAM_WEN_A(0 to 0);
  pgassign3(14 downto 14) <= B"1";
  pgassign3(13 downto 5) <= BRAM_Addr_B(20 to 28);
  pgassign3(4 downto 0) <= B"00000";
  pgassign4(3 downto 3) <= BRAM_WEN_B(0 to 0);
  pgassign4(2 downto 2) <= BRAM_WEN_B(0 to 0);
  pgassign4(1 downto 1) <= BRAM_WEN_B(0 to 0);
  pgassign4(0 downto 0) <= BRAM_WEN_B(0 to 0);
  pgassign5(14 downto 14) <= B"1";
  pgassign5(13 downto 5) <= BRAM_Addr_A(20 to 28);
  pgassign5(4 downto 0) <= B"00000";
  pgassign6(3 downto 3) <= BRAM_WEN_A(1 to 1);
  pgassign6(2 downto 2) <= BRAM_WEN_A(1 to 1);
  pgassign6(1 downto 1) <= BRAM_WEN_A(1 to 1);
  pgassign6(0 downto 0) <= BRAM_WEN_A(1 to 1);
  pgassign7(14 downto 14) <= B"1";
  pgassign7(13 downto 5) <= BRAM_Addr_B(20 to 28);
  pgassign7(4 downto 0) <= B"00000";
  pgassign8(3 downto 3) <= BRAM_WEN_B(1 to 1);
  pgassign8(2 downto 2) <= BRAM_WEN_B(1 to 1);
  pgassign8(1 downto 1) <= BRAM_WEN_B(1 to 1);
  pgassign8(0 downto 0) <= BRAM_WEN_B(1 to 1);
  net_gnd0 <= '0';
  net_gnd4(3 downto 0) <= B"0000";
  net_vcc0 <= '1';

  ramb16_0 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 36,
      READ_WIDTH_B => 36,
      WRITE_WIDTH_A => 36,
      WRITE_WIDTH_B => 36,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign1,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => BRAM_Dout_A(0 to 31),
      DIPA => net_gnd4,
      DOA => BRAM_Din_A(0 to 31),
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign2,
      ADDRB => pgassign3,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => BRAM_Dout_B(0 to 31),
      DIPB => net_gnd4,
      DOB => BRAM_Din_B(0 to 31),
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign4
    );

  ramb16_1 : RAMB16
    generic map (
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      READ_WIDTH_A => 36,
      READ_WIDTH_B => 36,
      WRITE_WIDTH_A => 36,
      WRITE_WIDTH_B => 36,
      RAM_EXTENSION_A => "NONE",
      RAM_EXTENSION_B => "NONE"
    )
    port map (
      ADDRA => pgassign5,
      CASCADEINA => net_gnd0,
      CASCADEOUTA => open,
      CLKA => BRAM_Clk_A,
      DIA => BRAM_Dout_A(32 to 63),
      DIPA => net_gnd4,
      DOA => BRAM_Din_A(32 to 63),
      DOPA => open,
      ENA => BRAM_EN_A,
      REGCEA => net_vcc0,
      SSRA => BRAM_Rst_A,
      WEA => pgassign6,
      ADDRB => pgassign7,
      CASCADEINB => net_gnd0,
      CASCADEOUTB => open,
      CLKB => BRAM_Clk_B,
      DIB => BRAM_Dout_B(32 to 63),
      DIPB => net_gnd4,
      DOB => BRAM_Din_B(32 to 63),
      DOPB => open,
      ENB => BRAM_EN_B,
      REGCEB => net_vcc0,
      SSRB => BRAM_Rst_B,
      WEB => pgassign8
    );

end architecture STRUCTURE;

