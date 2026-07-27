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
    fpga_0_LEDs_4Bit_GPIO_d_out_pin : out std_logic_vector(0 to 3);
    fpga_0_Push_Buttons_3Bit_GPIO_in_pin : in std_logic_vector(0 to 2);
    fpga_0_DIP_Switches_8Bit_GPIO_in_pin : in std_logic_vector(0 to 7);
    fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin : out std_logic_vector(0 to 12);
    fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin : out std_logic_vector(0 to 1);
    fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin : out std_logic;
    fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin : out std_logic_vector(0 to 1);
    fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin : inout std_logic_vector(0 to 1);
    fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin : inout std_logic_vector(0 to 15);
    fpga_0_Ethernet_MAC_PHY_tx_er_pin : out std_logic;
    fpga_0_Ethernet_MAC_PHY_tx_clk_pin : in std_logic;
    fpga_0_Ethernet_MAC_PHY_rx_clk_pin : in std_logic;
    fpga_0_Ethernet_MAC_PHY_crs_pin : in std_logic;
    fpga_0_Ethernet_MAC_PHY_dv_pin : in std_logic;
    fpga_0_Ethernet_MAC_PHY_rx_data_pin : in std_logic_vector(3 downto 0);
    fpga_0_Ethernet_MAC_PHY_col_pin : in std_logic;
    fpga_0_Ethernet_MAC_PHY_rx_er_pin : in std_logic;
    fpga_0_Ethernet_MAC_PHY_tx_en_pin : out std_logic;
    fpga_0_Ethernet_MAC_PHY_tx_data_pin : out std_logic_vector(3 downto 0);
    fpga_0_Ethernet_MAC_PHY_Mii_clk_pin : inout std_logic;
    fpga_0_Ethernet_MAC_PHY_rst_n_pin : out std_logic;
    fpga_0_Ethernet_MAC_PHY_Mii_data_pin : inout std_logic;
    fpga_0_DDR_CLK_FB : in std_logic;
    sys_clk_pin : in std_logic;
    sys_rst_pin : in std_logic
  );
end system_stub;

architecture STRUCTURE of system_stub is

  component system is
    port (
      fpga_0_RS232_RX_pin : in std_logic;
      fpga_0_RS232_TX_pin : out std_logic;
      fpga_0_RS232_req_to_send_pin : out std_logic;
      fpga_0_LEDs_4Bit_GPIO_d_out_pin : out std_logic_vector(0 to 3);
      fpga_0_Push_Buttons_3Bit_GPIO_in_pin : in std_logic_vector(0 to 2);
      fpga_0_DIP_Switches_8Bit_GPIO_in_pin : in std_logic_vector(0 to 7);
      fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin : out std_logic_vector(0 to 12);
      fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin : out std_logic_vector(0 to 1);
      fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin : out std_logic;
      fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin : out std_logic_vector(0 to 1);
      fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin : inout std_logic_vector(0 to 1);
      fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin : inout std_logic_vector(0 to 15);
      fpga_0_Ethernet_MAC_PHY_tx_er_pin : out std_logic;
      fpga_0_Ethernet_MAC_PHY_tx_clk_pin : in std_logic;
      fpga_0_Ethernet_MAC_PHY_rx_clk_pin : in std_logic;
      fpga_0_Ethernet_MAC_PHY_crs_pin : in std_logic;
      fpga_0_Ethernet_MAC_PHY_dv_pin : in std_logic;
      fpga_0_Ethernet_MAC_PHY_rx_data_pin : in std_logic_vector(3 downto 0);
      fpga_0_Ethernet_MAC_PHY_col_pin : in std_logic;
      fpga_0_Ethernet_MAC_PHY_rx_er_pin : in std_logic;
      fpga_0_Ethernet_MAC_PHY_tx_en_pin : out std_logic;
      fpga_0_Ethernet_MAC_PHY_tx_data_pin : out std_logic_vector(3 downto 0);
      fpga_0_Ethernet_MAC_PHY_Mii_clk_pin : inout std_logic;
      fpga_0_Ethernet_MAC_PHY_rst_n_pin : out std_logic;
      fpga_0_Ethernet_MAC_PHY_Mii_data_pin : inout std_logic;
      fpga_0_DDR_CLK_FB : in std_logic;
      sys_clk_pin : in std_logic;
      sys_rst_pin : in std_logic
    );
  end component;

begin

  system_i : system
    port map (
      fpga_0_RS232_RX_pin => fpga_0_RS232_RX_pin,
      fpga_0_RS232_TX_pin => fpga_0_RS232_TX_pin,
      fpga_0_RS232_req_to_send_pin => fpga_0_RS232_req_to_send_pin,
      fpga_0_LEDs_4Bit_GPIO_d_out_pin => fpga_0_LEDs_4Bit_GPIO_d_out_pin,
      fpga_0_Push_Buttons_3Bit_GPIO_in_pin => fpga_0_Push_Buttons_3Bit_GPIO_in_pin,
      fpga_0_DIP_Switches_8Bit_GPIO_in_pin => fpga_0_DIP_Switches_8Bit_GPIO_in_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_Clk_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_Clkn_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_Addr_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_BankAddr_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_CASn_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_CKE_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_CSn_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_RASn_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_WEn_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_DM_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_DQS_pin,
      fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin => fpga_0_DDR_SDRAM_32Mx16_DDR_DQ_pin,
      fpga_0_Ethernet_MAC_PHY_tx_er_pin => fpga_0_Ethernet_MAC_PHY_tx_er_pin,
      fpga_0_Ethernet_MAC_PHY_tx_clk_pin => fpga_0_Ethernet_MAC_PHY_tx_clk_pin,
      fpga_0_Ethernet_MAC_PHY_rx_clk_pin => fpga_0_Ethernet_MAC_PHY_rx_clk_pin,
      fpga_0_Ethernet_MAC_PHY_crs_pin => fpga_0_Ethernet_MAC_PHY_crs_pin,
      fpga_0_Ethernet_MAC_PHY_dv_pin => fpga_0_Ethernet_MAC_PHY_dv_pin,
      fpga_0_Ethernet_MAC_PHY_rx_data_pin => fpga_0_Ethernet_MAC_PHY_rx_data_pin,
      fpga_0_Ethernet_MAC_PHY_col_pin => fpga_0_Ethernet_MAC_PHY_col_pin,
      fpga_0_Ethernet_MAC_PHY_rx_er_pin => fpga_0_Ethernet_MAC_PHY_rx_er_pin,
      fpga_0_Ethernet_MAC_PHY_tx_en_pin => fpga_0_Ethernet_MAC_PHY_tx_en_pin,
      fpga_0_Ethernet_MAC_PHY_tx_data_pin => fpga_0_Ethernet_MAC_PHY_tx_data_pin,
      fpga_0_Ethernet_MAC_PHY_Mii_clk_pin => fpga_0_Ethernet_MAC_PHY_Mii_clk_pin,
      fpga_0_Ethernet_MAC_PHY_rst_n_pin => fpga_0_Ethernet_MAC_PHY_rst_n_pin,
      fpga_0_Ethernet_MAC_PHY_Mii_data_pin => fpga_0_Ethernet_MAC_PHY_Mii_data_pin,
      fpga_0_DDR_CLK_FB => fpga_0_DDR_CLK_FB,
      sys_clk_pin => sys_clk_pin,
      sys_rst_pin => sys_rst_pin
    );

end architecture STRUCTURE;

