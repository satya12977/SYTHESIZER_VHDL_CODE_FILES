----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    11:01:21 02/13/2018 
-- Design Name: 
-- Module Name:    clock_divide - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity reset_gen is
generic (POWER_ON_COUNT: INTEGER := 10000);
port
	 (
	  enable				 : in     std_logic;
	  CLK_IN           : in     std_logic;
	  RST_OUT          : out    std_logic
	 );
end reset_gen;

architecture Behavioral of reset_gen is

signal count:integer:=0;
signal enable_d:std_logic:='0';
signal enable_d_d:std_logic:='0';
signal enable_latch:std_logic:='0';
begin


process(CLK_IN)
begin
if rising_edge(CLK_IN) then
	enable_d<=enable;
	enable_d_d<=enable_d;

	if enable_latch='1' then
		if (count<POWER_ON_COUNT) then
			count<=count+1;
			RST_OUT<='0';
		else
			RST_OUT<='1';
			enable_latch<='0';
		end if;
	else
		if enable_d_d='0' and enable_d='1' then
			enable_latch<='1';
			count<=0;
		else
			RST_OUT<='1';
		end if;
	end if;

end if;

end process;



end Behavioral;

