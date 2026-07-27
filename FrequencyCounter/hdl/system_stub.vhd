-------------------------------------------------------------------------------
-- system_stub.vhd
-------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

entity system_stub is
  port (
    fpga_0_RS232_RX_pin : in std_logic;
    fpga_0_RS232_TX_pin : out std_logic;
    fpga_0_RS232_req_to_send_pin : out std_logic;
    fpga_0_LEDs_4Bit_GPIO_d_out_pin : out std_logic_vector(0 to 4);
    fpga_0_Push_Buttons_3Bit_GPIO_in_pin : in std_logic_vector(0 to 2);
    sys_clk_pin : in std_logic;
    sys_rst_pin : in std_logic;
    lcd_array_pin : out std_logic_vector(0 to 9);
    gpio_in : in std_logic_vector(0 to 31);
    gpio_out : out std_logic_vector(0 to 31)
  );
end system_stub;

architecture STRUCTURE of system_stub is

  component system is
    port (
      fpga_0_RS232_RX_pin : in std_logic;
      fpga_0_RS232_TX_pin : out std_logic;
      fpga_0_RS232_req_to_send_pin : out std_logic;
      fpga_0_LEDs_4Bit_GPIO_d_out_pin : out std_logic_vector(0 to 4);
      fpga_0_Push_Buttons_3Bit_GPIO_in_pin : in std_logic_vector(0 to 2);
      sys_clk_pin : in std_logic;
      sys_rst_pin : in std_logic;
      lcd_array_pin : out std_logic_vector(0 to 9);
      gpio_in : in std_logic_vector(0 to 31);
      gpio_out : out std_logic_vector(0 to 31)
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

  signal fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF : std_logic_vector(0 to 4);
  signal fpga_0_Push_Buttons_3Bit_GPIO_in_pin_IBUF : std_logic_vector(0 to 2);
  signal fpga_0_RS232_RX_pin_IBUF : std_logic;
  signal fpga_0_RS232_TX_pin_OBUF : std_logic;
  signal fpga_0_RS232_req_to_send_pin_OBUF : std_logic;
  signal gpio_in_IBUF : std_logic_vector(0 to 31);
  signal gpio_out_OBUF : std_logic_vector(0 to 31);
  signal lcd_array_pin_OBUF : std_logic_vector(0 to 9);
  signal sys_clk_pin_IBUF : std_logic;
  signal sys_rst_pin_IBUF : std_logic;

begin

  system_i : system
    port map (
      fpga_0_RS232_RX_pin => fpga_0_RS232_RX_pin_IBUF,
      fpga_0_RS232_TX_pin => fpga_0_RS232_TX_pin_OBUF,
      fpga_0_RS232_req_to_send_pin => fpga_0_RS232_req_to_send_pin_OBUF,
      fpga_0_LEDs_4Bit_GPIO_d_out_pin => fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF,
      fpga_0_Push_Buttons_3Bit_GPIO_in_pin => fpga_0_Push_Buttons_3Bit_GPIO_in_pin_IBUF,
      sys_clk_pin => sys_clk_pin_IBUF,
      sys_rst_pin => sys_rst_pin_IBUF,
      lcd_array_pin => lcd_array_pin_OBUF,
      gpio_in => gpio_in_IBUF,
      gpio_out => gpio_out_OBUF
    );

  ibuf_0 : IBUF
    port map (
      I => fpga_0_RS232_RX_pin,
      O => fpga_0_RS232_RX_pin_IBUF
    );

  obuf_1 : OBUF
    port map (
      I => fpga_0_RS232_TX_pin_OBUF,
      O => fpga_0_RS232_TX_pin
    );

  obuf_2 : OBUF
    port map (
      I => fpga_0_RS232_req_to_send_pin_OBUF,
      O => fpga_0_RS232_req_to_send_pin
    );

  obuf_3 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF(0),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(0)
    );

  obuf_4 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF(1),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(1)
    );

  obuf_5 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF(2),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(2)
    );

  obuf_6 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF(3),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(3)
    );

  obuf_7 : OBUF
    port map (
      I => fpga_0_LEDs_4Bit_GPIO_d_out_pin_OBUF(4),
      O => fpga_0_LEDs_4Bit_GPIO_d_out_pin(4)
    );

  ibuf_8 : IBUF
    port map (
      I => fpga_0_Push_Buttons_3Bit_GPIO_in_pin(0),
      O => fpga_0_Push_Buttons_3Bit_GPIO_in_pin_IBUF(0)
    );

  ibuf_9 : IBUF
    port map (
      I => fpga_0_Push_Buttons_3Bit_GPIO_in_pin(1),
      O => fpga_0_Push_Buttons_3Bit_GPIO_in_pin_IBUF(1)
    );

  ibuf_10 : IBUF
    port map (
      I => fpga_0_Push_Buttons_3Bit_GPIO_in_pin(2),
      O => fpga_0_Push_Buttons_3Bit_GPIO_in_pin_IBUF(2)
    );

  ibuf_11 : IBUF
    port map (
      I => sys_clk_pin,
      O => sys_clk_pin_IBUF
    );

  ibuf_12 : IBUF
    port map (
      I => sys_rst_pin,
      O => sys_rst_pin_IBUF
    );

  obuf_13 : OBUF
    port map (
      I => lcd_array_pin_OBUF(0),
      O => lcd_array_pin(0)
    );

  obuf_14 : OBUF
    port map (
      I => lcd_array_pin_OBUF(1),
      O => lcd_array_pin(1)
    );

  obuf_15 : OBUF
    port map (
      I => lcd_array_pin_OBUF(2),
      O => lcd_array_pin(2)
    );

  obuf_16 : OBUF
    port map (
      I => lcd_array_pin_OBUF(3),
      O => lcd_array_pin(3)
    );

  obuf_17 : OBUF
    port map (
      I => lcd_array_pin_OBUF(4),
      O => lcd_array_pin(4)
    );

  obuf_18 : OBUF
    port map (
      I => lcd_array_pin_OBUF(5),
      O => lcd_array_pin(5)
    );

  obuf_19 : OBUF
    port map (
      I => lcd_array_pin_OBUF(6),
      O => lcd_array_pin(6)
    );

  obuf_20 : OBUF
    port map (
      I => lcd_array_pin_OBUF(7),
      O => lcd_array_pin(7)
    );

  obuf_21 : OBUF
    port map (
      I => lcd_array_pin_OBUF(8),
      O => lcd_array_pin(8)
    );

  obuf_22 : OBUF
    port map (
      I => lcd_array_pin_OBUF(9),
      O => lcd_array_pin(9)
    );

  ibuf_23 : IBUF
    port map (
      I => gpio_in(0),
      O => gpio_in_IBUF(0)
    );

  ibuf_24 : IBUF
    port map (
      I => gpio_in(1),
      O => gpio_in_IBUF(1)
    );

  ibuf_25 : IBUF
    port map (
      I => gpio_in(2),
      O => gpio_in_IBUF(2)
    );

  ibuf_26 : IBUF
    port map (
      I => gpio_in(3),
      O => gpio_in_IBUF(3)
    );

  ibuf_27 : IBUF
    port map (
      I => gpio_in(4),
      O => gpio_in_IBUF(4)
    );

  ibuf_28 : IBUF
    port map (
      I => gpio_in(5),
      O => gpio_in_IBUF(5)
    );

  ibuf_29 : IBUF
    port map (
      I => gpio_in(6),
      O => gpio_in_IBUF(6)
    );

  ibuf_30 : IBUF
    port map (
      I => gpio_in(7),
      O => gpio_in_IBUF(7)
    );

  ibuf_31 : IBUF
    port map (
      I => gpio_in(8),
      O => gpio_in_IBUF(8)
    );

  ibuf_32 : IBUF
    port map (
      I => gpio_in(9),
      O => gpio_in_IBUF(9)
    );

  ibuf_33 : IBUF
    port map (
      I => gpio_in(10),
      O => gpio_in_IBUF(10)
    );

  ibuf_34 : IBUF
    port map (
      I => gpio_in(11),
      O => gpio_in_IBUF(11)
    );

  ibuf_35 : IBUF
    port map (
      I => gpio_in(12),
      O => gpio_in_IBUF(12)
    );

  ibuf_36 : IBUF
    port map (
      I => gpio_in(13),
      O => gpio_in_IBUF(13)
    );

  ibuf_37 : IBUF
    port map (
      I => gpio_in(14),
      O => gpio_in_IBUF(14)
    );

  ibuf_38 : IBUF
    port map (
      I => gpio_in(15),
      O => gpio_in_IBUF(15)
    );

  ibuf_39 : IBUF
    port map (
      I => gpio_in(16),
      O => gpio_in_IBUF(16)
    );

  ibuf_40 : IBUF
    port map (
      I => gpio_in(17),
      O => gpio_in_IBUF(17)
    );

  ibuf_41 : IBUF
    port map (
      I => gpio_in(18),
      O => gpio_in_IBUF(18)
    );

  ibuf_42 : IBUF
    port map (
      I => gpio_in(19),
      O => gpio_in_IBUF(19)
    );

  ibuf_43 : IBUF
    port map (
      I => gpio_in(20),
      O => gpio_in_IBUF(20)
    );

  ibuf_44 : IBUF
    port map (
      I => gpio_in(21),
      O => gpio_in_IBUF(21)
    );

  ibuf_45 : IBUF
    port map (
      I => gpio_in(22),
      O => gpio_in_IBUF(22)
    );

  ibuf_46 : IBUF
    port map (
      I => gpio_in(23),
      O => gpio_in_IBUF(23)
    );

  ibuf_47 : IBUF
    port map (
      I => gpio_in(24),
      O => gpio_in_IBUF(24)
    );

  ibuf_48 : IBUF
    port map (
      I => gpio_in(25),
      O => gpio_in_IBUF(25)
    );

  ibuf_49 : IBUF
    port map (
      I => gpio_in(26),
      O => gpio_in_IBUF(26)
    );

  ibuf_50 : IBUF
    port map (
      I => gpio_in(27),
      O => gpio_in_IBUF(27)
    );

  ibuf_51 : IBUF
    port map (
      I => gpio_in(28),
      O => gpio_in_IBUF(28)
    );

  ibuf_52 : IBUF
    port map (
      I => gpio_in(29),
      O => gpio_in_IBUF(29)
    );

  ibuf_53 : IBUF
    port map (
      I => gpio_in(30),
      O => gpio_in_IBUF(30)
    );

  ibuf_54 : IBUF
    port map (
      I => gpio_in(31),
      O => gpio_in_IBUF(31)
    );

  obuf_55 : OBUF
    port map (
      I => gpio_out_OBUF(0),
      O => gpio_out(0)
    );

  obuf_56 : OBUF
    port map (
      I => gpio_out_OBUF(1),
      O => gpio_out(1)
    );

  obuf_57 : OBUF
    port map (
      I => gpio_out_OBUF(2),
      O => gpio_out(2)
    );

  obuf_58 : OBUF
    port map (
      I => gpio_out_OBUF(3),
      O => gpio_out(3)
    );

  obuf_59 : OBUF
    port map (
      I => gpio_out_OBUF(4),
      O => gpio_out(4)
    );

  obuf_60 : OBUF
    port map (
      I => gpio_out_OBUF(5),
      O => gpio_out(5)
    );

  obuf_61 : OBUF
    port map (
      I => gpio_out_OBUF(6),
      O => gpio_out(6)
    );

  obuf_62 : OBUF
    port map (
      I => gpio_out_OBUF(7),
      O => gpio_out(7)
    );

  obuf_63 : OBUF
    port map (
      I => gpio_out_OBUF(8),
      O => gpio_out(8)
    );

  obuf_64 : OBUF
    port map (
      I => gpio_out_OBUF(9),
      O => gpio_out(9)
    );

  obuf_65 : OBUF
    port map (
      I => gpio_out_OBUF(10),
      O => gpio_out(10)
    );

  obuf_66 : OBUF
    port map (
      I => gpio_out_OBUF(11),
      O => gpio_out(11)
    );

  obuf_67 : OBUF
    port map (
      I => gpio_out_OBUF(12),
      O => gpio_out(12)
    );

  obuf_68 : OBUF
    port map (
      I => gpio_out_OBUF(13),
      O => gpio_out(13)
    );

  obuf_69 : OBUF
    port map (
      I => gpio_out_OBUF(14),
      O => gpio_out(14)
    );

  obuf_70 : OBUF
    port map (
      I => gpio_out_OBUF(15),
      O => gpio_out(15)
    );

  obuf_71 : OBUF
    port map (
      I => gpio_out_OBUF(16),
      O => gpio_out(16)
    );

  obuf_72 : OBUF
    port map (
      I => gpio_out_OBUF(17),
      O => gpio_out(17)
    );

  obuf_73 : OBUF
    port map (
      I => gpio_out_OBUF(18),
      O => gpio_out(18)
    );

  obuf_74 : OBUF
    port map (
      I => gpio_out_OBUF(19),
      O => gpio_out(19)
    );

  obuf_75 : OBUF
    port map (
      I => gpio_out_OBUF(20),
      O => gpio_out(20)
    );

  obuf_76 : OBUF
    port map (
      I => gpio_out_OBUF(21),
      O => gpio_out(21)
    );

  obuf_77 : OBUF
    port map (
      I => gpio_out_OBUF(22),
      O => gpio_out(22)
    );

  obuf_78 : OBUF
    port map (
      I => gpio_out_OBUF(23),
      O => gpio_out(23)
    );

  obuf_79 : OBUF
    port map (
      I => gpio_out_OBUF(24),
      O => gpio_out(24)
    );

  obuf_80 : OBUF
    port map (
      I => gpio_out_OBUF(25),
      O => gpio_out(25)
    );

  obuf_81 : OBUF
    port map (
      I => gpio_out_OBUF(26),
      O => gpio_out(26)
    );

  obuf_82 : OBUF
    port map (
      I => gpio_out_OBUF(27),
      O => gpio_out(27)
    );

  obuf_83 : OBUF
    port map (
      I => gpio_out_OBUF(28),
      O => gpio_out(28)
    );

  obuf_84 : OBUF
    port map (
      I => gpio_out_OBUF(29),
      O => gpio_out(29)
    );

  obuf_85 : OBUF
    port map (
      I => gpio_out_OBUF(30),
      O => gpio_out(30)
    );

  obuf_86 : OBUF
    port map (
      I => gpio_out_OBUF(31),
      O => gpio_out(31)
    );

end architecture STRUCTURE;

