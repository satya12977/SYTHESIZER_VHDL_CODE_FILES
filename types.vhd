library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
package types is
type fifo is array (99 downto 0) of std_logic_vector (7 downto 0);
end types;