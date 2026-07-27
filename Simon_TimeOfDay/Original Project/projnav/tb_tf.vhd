
library IEEE;
library WORK;
library SIMPRIM;
use IEEE.STD_LOGIC_1164.ALL;
use WORK.ALL;
use SIMPRIM.VCOMPONENTS.ALL;
use SIMPRIM.VPACKAGE.ALL;

entity testbench is
end testbench;

architecture TBX_ARCH of testbench is
  
-- ********** CONSTANT DECLARATIONS *************
	constant HALFCLKPERIOD	: 	time	:= 2.857 nS;
	constant MAX_SIM_TIME   : 	time	:= 100 uS;
-- *********** COMPONENT DECLARATIONS ***********

        component ultracontroller_demo
    port (
      sys_clk : in STD_LOGIC := 'X';
      nsys_rst : in STD_LOGIC := 'X';
      gpio_in : in STD_LOGIC_VECTOR ( 0 to 31 );
      gpio_out : out STD_LOGIC_VECTOR ( 0 to 31 )
    );
  end component;

  signal sys_clk : STD_LOGIC;
  signal nsys_rst : STD_LOGIC;
  signal gpio_in : STD_LOGIC_VECTOR ( 0 to 31 );
  signal gpio_out : STD_LOGIC_VECTOR ( 0 to 31 );

  begin
    UUT : ultracontroller_demo
      port map (
        sys_clk => sys_clk,
        nsys_rst => nsys_rst,
        gpio_in(0) => gpio_in(0),
        gpio_in(1) => gpio_in(1),
        gpio_in(2) => gpio_in(2),
        gpio_in(3) => gpio_in(3),
        gpio_in(4) => gpio_in(4),
        gpio_in(5) => gpio_in(5),
        gpio_in(6) => gpio_in(6),
        gpio_in(7) => gpio_in(7),
        gpio_in(8) => gpio_in(8),
        gpio_in(9) => gpio_in(9),
        gpio_in(10) => gpio_in(10),
        gpio_in(11) => gpio_in(11),
        gpio_in(12) => gpio_in(12),
        gpio_in(13) => gpio_in(13),
        gpio_in(14) => gpio_in(14),
        gpio_in(15) => gpio_in(15),
        gpio_in(16) => gpio_in(16),
        gpio_in(17) => gpio_in(17),
        gpio_in(18) => gpio_in(18),
        gpio_in(19) => gpio_in(19),
        gpio_in(20) => gpio_in(20),
        gpio_in(21) => gpio_in(21),
        gpio_in(22) => gpio_in(22),
        gpio_in(23) => gpio_in(23),
        gpio_in(24) => gpio_in(24),
        gpio_in(25) => gpio_in(25),
        gpio_in(26) => gpio_in(26),
        gpio_in(27) => gpio_in(27),
        gpio_in(28) => gpio_in(28),
        gpio_in(29) => gpio_in(29),
        gpio_in(30) => gpio_in(30),
        gpio_in(31) => gpio_in(31),
        gpio_out(0) => gpio_out(0),
        gpio_out(1) => gpio_out(1),
        gpio_out(2) => gpio_out(2),
        gpio_out(3) => gpio_out(3),
        gpio_out(4) => gpio_out(4),
        gpio_out(5) => gpio_out(5),
        gpio_out(6) => gpio_out(6),
        gpio_out(7) => gpio_out(7),
        gpio_out(8) => gpio_out(8),
        gpio_out(9) => gpio_out(9),
        gpio_out(10) => gpio_out(10),
        gpio_out(11) => gpio_out(11),
        gpio_out(12) => gpio_out(12),
        gpio_out(13) => gpio_out(13),
        gpio_out(14) => gpio_out(14),
        gpio_out(15) => gpio_out(15),
        gpio_out(16) => gpio_out(16),
        gpio_out(17) => gpio_out(17),
        gpio_out(18) => gpio_out(18),
        gpio_out(19) => gpio_out(19),
        gpio_out(20) => gpio_out(20),
        gpio_out(21) => gpio_out(21),
        gpio_out(22) => gpio_out(22),
        gpio_out(23) => gpio_out(23),
        gpio_out(24) => gpio_out(24),
        gpio_out(25) => gpio_out(25),
        gpio_out(26) => gpio_out(26),
        gpio_out(27) => gpio_out(27),
        gpio_out(28) => gpio_out(28),
        gpio_out(29) => gpio_out(29),
        gpio_out(30) => gpio_out(30),
        gpio_out(31) => gpio_out(31)
      );

    -- User: Put your stimulus here.

	gen_gpio_in:process
	begin
	gpio_in <= x"00000000";
			wait;
	end process gen_gpio_in;


	gen_nsys_rst:process
	begin
		nsys_rst <= '0';
      wait for 205 nS;
	   nsys_rst <= '1';
		wait;
	end process gen_nsys_rst;

	gen_sys_clk:process
	begin
		loop
			sys_clk <= '1';
			wait for HALFCLKPERIOD;
			sys_clk <= '0';
			wait for HALFCLKPERIOD;
		end loop;
	end process gen_sys_clk;

----------------------------------------------------------------------------
-- Always End at MAX_SIM_TIME
----------------------------------------------------------------------------
   process begin
      wait for MAX_SIM_TIME;
      assert false
      report "MAX_SIM_TIME reached.  Simulation Halted."
      severity failure;
   end process;
end TBX_ARCH;

configuration TBX_CFG_ultracontroller_demo_TBX_ARCH of testbench is
  for TBX_ARCH
  end for;
end TBX_CFG_ultracontroller_demo_TBX_ARCH;
