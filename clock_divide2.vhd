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

entity clock_divide2 is
generic (
			PHASE_SHIFT1:INTEGER:= 0;
			PHASE_SHIFT2:INTEGER:= 1
			);
port
	 (
	  RST            	 : in     std_logic;
	  CLK_IN           : in     std_logic;
	  CLK_OUT1         : out    std_logic;
	  CLK_OUT2         : out    std_logic;
	  DIVISION_FACTOR  : in     std_logic_vector(31 downto 0)	  
	 );
end clock_divide2;

architecture Behavioral of clock_divide2 is

signal DIVISION_FACTOR_STD_LOGIC_VECTOR:std_logic_vector(31 downto 0);
signal DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_2:std_logic_vector(31 downto 0);
signal DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_4:std_logic_vector(31 downto 0);
signal DIVISION_FACTOR_BY_2:integer;
signal DIVISION_FACTOR_BY_4:integer;
signal count1:integer;
signal count2:integer;

begin


DIVISION_FACTOR_STD_LOGIC_VECTOR<=(DIVISION_FACTOR);

DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_2<='0'&DIVISION_FACTOR_STD_LOGIC_VECTOR(31 downto 1);  --right shift by 1
DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_4<="00"&DIVISION_FACTOR_STD_LOGIC_VECTOR(31 downto 2);  --right shift by 2

DIVISION_FACTOR_BY_2<=conv_integer(DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_2);
DIVISION_FACTOR_BY_4<=conv_integer(DIVISION_FACTOR_STD_LOGIC_VECTOR_BY_4);

process(RST,CLK_IN)
begin
	if rst='0' then
		count1<=0;
		count2<=0;
		CLK_OUT1<='0';
	elsif rising_edge(CLK_IN) then
	if PHASE_SHIFT1=0 then
		if (count1=DIVISION_FACTOR_BY_2-1) then
				count1<=count1+1;
				CLK_OUT1<='1';
		elsif (count1=DIVISION_FACTOR-1) then
				count1<=0;
				CLK_OUT1<='0';
		else
				count1<=count1+1;				
		end if;
	elsif PHASE_SHIFT1=1 then
		if (count1>=0 and count1<=DIVISION_FACTOR_BY_4-1) then
				count1<=count1+1;
				CLK_OUT1<='0';
		elsif (count1>=DIVISION_FACTOR_BY_4 and count1<=DIVISION_FACTOR_BY_2-1) then
				count1<=count1+1;
				CLK_OUT1<='1';
		elsif (count1>=DIVISION_FACTOR_BY_2 and count1<=DIVISION_FACTOR_BY_4+DIVISION_FACTOR_BY_2-1) then
				count1<=count1+1;
				CLK_OUT1<='0';
		elsif (count1>=DIVISION_FACTOR_BY_4+DIVISION_FACTOR_BY_2 and count1<DIVISION_FACTOR-1) then
				count1<=count1+1;
				CLK_OUT1<='0';
		else
				count1<=0;
				CLK_OUT1<='0';				
		end if;	
	elsif PHASE_SHIFT1=2 then
	else
	end if;


	if PHASE_SHIFT2=0 then
		if (count2=DIVISION_FACTOR_BY_2-1) then
				count2<=count2+1;
				CLK_OUT2<='1';
		elsif (count2=DIVISION_FACTOR-1) then
				count2<=0;
				CLK_OUT2<='0';
		else
				count2<=count2+1;				
		end if;
	elsif PHASE_SHIFT2=1 then
		if (count2>=0 and count2<=DIVISION_FACTOR_BY_4-1) then
				count2<=count2+1;
				CLK_OUT2<='1';
		elsif (count2>=DIVISION_FACTOR_BY_4 and count2<=DIVISION_FACTOR_BY_2-1) then
				count2<=count2+1;
				CLK_OUT2<='0';
		elsif (count2>=DIVISION_FACTOR_BY_2 and count2<=DIVISION_FACTOR_BY_4+DIVISION_FACTOR_BY_2-1) then
				count2<=count2+1;
				CLK_OUT2<='0';
		elsif (count2>=DIVISION_FACTOR_BY_4+DIVISION_FACTOR_BY_2 and count2<DIVISION_FACTOR-1) then
				count2<=count2+1;
				CLK_OUT2<='0';
		else
				count2<=0;
				CLK_OUT2<='0';				
		end if;	
	elsif PHASE_SHIFT2=2 then
	else
	end if;



	end if;

end process;



end Behavioral;

