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

entity clock_divide is
generic (DIVISION_FACTOR: INTEGER := 40);
port
	 (
	  RST            	 : in     std_logic;
	  CLK_IN           : in     std_logic;
	  CLK_OUT          : out    std_logic

	 );
end clock_divide;

architecture Behavioral of clock_divide is

signal DIVISION_FACTOR_STD_LOGIC_VECTOR:std_logic_vector(31 downto 0);
signal DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_2:std_logic_vector(31 downto 0);
signal DIVISION_FACTOR_BY_2:integer;
signal count:integer;

begin


DIVISION_FACTOR_STD_LOGIC_VECTOR<=conv_std_logic_vector(DIVISION_FACTOR,32);

DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_2<='0'&DIVISION_FACTOR_STD_LOGIC_VECTOR(31 downto 1);  --right shift by 1

DIVISION_FACTOR_BY_2<=conv_integer(DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_2);


process(RST,CLK_IN)
begin
	if rst='0' then
		count<=0;
		CLK_OUT<='0';
	elsif rising_edge(CLK_IN) then
		if (count=DIVISION_FACTOR_BY_2-1) then
				count<=count+1;
				CLK_OUT<='1';
		elsif (count=DIVISION_FACTOR-1) then
				count<=0;
				CLK_OUT<='0';
		else
				count<=count+1;				
		end if;

	end if;

end process;



end Behavioral;

