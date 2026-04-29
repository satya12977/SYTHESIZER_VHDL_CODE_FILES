----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:05:00 01/04/2012 
-- Design Name: 
-- Module Name:    data_analysis - Behavioral 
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
library work;
use work.types.ALL;
 

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
library UNISIM;
use UNISIM.VComponents.all;

entity data_analysis_SF2 is
    Port ( 
				clk_50MHz			: in  STD_LOGIC;
				fwd_data			: in  STD_LOGIC_VECTOR(7 downto 0);
				rst 				: in  STD_LOGIC;
				rx_busy 			: in  STD_LOGIC;
				CLK_uart_tx			: in  std_logic;
				txd_pc				: out std_logic;
				PLL_SEL 		    : OUT std_logic_vector(3 downto 0);
                SPI_MISO_LMX 		: IN std_logic_vector(3 downto 0);          
                SPI_SCLK_LMX 		: OUT std_logic_vector(3 downto 0);
                SPI_MOSI_LMX 		: OUT std_logic_vector(3 downto 0);
                SPI_CSB_LMX 		: OUT std_logic_vector(3 downto 0);

                SF2_LD_M      				: in std_logic;				                
                SF2_LD_R      				: in std_logic;	

                
                MFM_SW_1_M_18			    : out std_logic;	
                MFM_SW_2_M_18			    : out std_logic;
                Att1_ctrl1_M_18             : out std_logic;
                Att1_ctrl2_M_18             : out std_logic;
                Att1_ctrl3_M_18             : out std_logic;
                Att1_ctrl4_M_18             : out std_logic;
                SW_CTRL_M_18_30             : out std_logic;                
                SFB_SW_M_18_29_29_40        : out std_logic;
                SF2_Ref_INT_EXT_M           : out std_logic;
                
                MFM_SW_1_R_18               : out std_logic;
                MFM_SW_2_R_18               : out std_logic;            	
                Att1_ctrl1_R_18			    : out std_logic;	
                Att1_ctrl2_R_18			    : out std_logic;	
                Att1_ctrl3_R_18			    : out std_logic;	
                Att1_ctrl4_R_18			    : out std_logic;	
                SW_CTRL_R_18_30 			: out std_logic;	
                SFB_SW_R_18_29_29_40		: out std_logic;
                SF2_Ref_INT_EXT_R           : out std_logic;
                sw_ctrls                    : in std_logic;              	
                led_ctrls                   : out std_logic                	                  

			 );
end data_analysis_SF2;

architecture Behavioral of data_analysis_SF2 is
type fifo1 is array (67 downto 0) of std_logic_vector (7 downto 0);
type fifo2 is array (114 downto 0) of std_logic_vector (23 downto 0);
type fifo_4_x_100 is array (3 downto 0) of std_logic_vector (99 downto 0);
type fifo_4_x_8 is array (3 downto 0) of std_logic_vector (7 downto 0);

signal data_store					:fifo1;


signal lmx_data_store0	:fifo2;
signal lmx_data_store1	:fifo2;
signal lmx_data_store2	:fifo2;
signal lmx_data_store3	:fifo2;


constant lmx_data_store0_40_INT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C00A3",X"2B0000",X"2A0000",X"290000",X"280000",X"2703E8",X"260000",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5001",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");

constant lmx_data_store1_40_INT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C00A3",X"2B0000",X"2A0000",X"290000",X"280000",X"2703E8",X"260000",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5004",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");

constant lmx_data_store2_40_INT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B0800",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C00A3",X"2B0000",X"2A0000",X"290000",X"280000",X"27FFFF",X"26FFFF",X"258304",X"2400B4",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5005",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");

constant lmx_data_store3_40_INT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C00A3",X"2B0000",X"2A0000",X"290000",X"280000",X"2703E8",X"260000",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5001",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");



constant lmx_data_store0_40_EXT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C1FA3",X"2B0000",X"2A0000",X"290000",X"280000",X"2703E8",X"260000",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5001",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");

constant lmx_data_store1_40_EXT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C1FA3",X"2B0000",X"2A0000",X"290000",X"280000",X"2703E8",X"260000",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5004",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");

constant lmx_data_store2_40_EXT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C1FA3",X"2B0000",X"2A0000",X"290000",X"280000",X"27FFFF",X"26FFFF",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5004",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");

constant lmx_data_store3_40_EXT	:fifo2:= 
(X"72026F",X"710000",X"700000",X"6F0000",X"6E0000",X"6D0000",X"6C00F1",X"6B0000",X"6A0007",X"694440",X"680000",X"670000",X"660000",X"650000",X"640000",X"630000",X"620000",X"610000",X"600000",X"5F0000",X"5E0000",X"5D0000",X"5C0000",X"5B0000",X"5A0000",X"590000",X"580000",X"570000",X"560000",X"550000",X"540000",X"530000",X"520000",X"510000",X"500000",X"4F0000",X"4E0064",X"4D0000",X"4C000C",X"4B08C0",X"4A0000",X"49003F",X"480001",X"470080",X"46C350",X"450000",X"4403E8",X"430000",X"4201F4",X"410000",X"401388",X"3F0000",X"3E0322",X"3D00A8",X"3C09C4",X"3B0001",X"3A8001",X"390020",X"380000",X"370000",X"360000",X"350000",X"340420",X"330080",X"320000",X"314180",X"300300",X"2F0300",X"2E07FD",X"2DC8DF",X"2C00A3",X"2B0000",X"2A0000",X"290000",X"280000",X"2703E8",X"260000",X"258304",X"2400E1",X"230004",X"220000",X"211E21",X"200393",X"1F43EC",X"1E318C",X"1D318C",X"1C0488",X"1B0002",X"1A0DB0",X"190624",X"18071A",X"17007C",X"160001",X"150401",X"14D048",X"1327B7",X"120064",X"11012C",X"100080",X"0F064F",X"0E1E70",X"0D4000",X"0C5001",X"0B0018",X"0A10D8",X"090604",X"082000",X"0700B2",X"067802",X"0503E8",X"040E43",X"030642",X"020500",X"010808",X"00201C");



signal lmx_calc_data_store			:fifo1;


type FIFO_7X24  is array (000 to 006) of std_logic_vector (023 downto 000);
type FIFO_004X7X24  is array (000 to 003) of FIFO_7X24;

--fm01
constant lmx_data_store0_GUI_M_40_INT_FM01 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"13277D",X"1000FA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_INT_FM01 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132778",X"1000AA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);
constant lmx_data_store0_GUI_M_40_EXT_FM01 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"13277D",X"1000FA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_EXT_FM01 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132778",X"1000AA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);

--FM02

constant lmx_data_store0_GUI_M_40_INT_FM02 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132777",X"1000AA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_INT_FM02 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132782",X"10011D",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"13270F",X"1000BA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132732",X"1000B5",X"086800"), -- 14000
(X"2C05A3",X"2B0000",X"240177",X"14FC48",X"13273F",X"1000F4",X"086800") -- 15000
);
constant lmx_data_store0_GUI_M_40_EXT_FM02 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132777",X"1000AA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_EXT_FM02 : FIFO_004X7X24 := 
(
 (X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132782",X"10011D",X"086800"), -- 9000
 (X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"13270F",X"1000BA",X"086800"), -- 10000
 (X"2C04A3",X"2B0000",X"24015E",X"14F448",X"132732",X"1000B5",X"086800"), -- 14000
 (X"2C05A3",X"2B0000",X"240177",X"14FC48",X"13273F",X"1000F4",X"086800") -- 15000
 );

--FM03

constant lmx_data_store0_GUI_M_40_INT_FM03 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132771",X"10012B",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132704",X"1000C6",X"086800"), -- 10000
(X"2C0AA3",X"2B0000",X"24015E",X"14F448",X"132718",X"1000B0",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132726",X"1000F2",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_INT_FM03 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"13276E",X"100124",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132703",X"1000C3",X"086800"), -- 10000
(X"2C0AA3",X"2B0000",X"24015E",X"14F448",X"132717",X"100000",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132725",X"1000EE",X"086800") -- 15000
);
constant lmx_data_store0_GUI_M_40_EXT_FM03 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132771",X"10012B",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132704",X"1000C6",X"086800"), -- 10000
(X"2C0AA3",X"2B0000",X"24015E",X"14F448",X"132718",X"1000B0",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132726",X"1000F2",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_EXT_FM03 : FIFO_004X7X24 := 
(
 (X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"13276E",X"100124",X"086800"), -- 9000
 (X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132703",X"1000C3",X"086800"), -- 10000
 (X"2C0AA3",X"2B0000",X"24015E",X"14F448",X"132717",X"100000",X"086800"), -- 14000
 (X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132725",X"1000EE",X"086800") -- 15000
 );

--FM04

constant lmx_data_store0_GUI_M_40_INT_FM04 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132785",X"10011F",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"13270F",X"1000C0",X"086800"), -- 10000
(X"2C1FA3",X"2B0000",X"24015E",X"14F448",X"13272C",X"1000B8",X"086800"), -- 14000
(X"2C05A3",X"2B0000",X"240177",X"14FC48",X"13273B",X"1000F6",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_INT_FM04 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132778",X"1000AA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C1FA3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);
constant lmx_data_store0_GUI_M_40_EXT_FM04 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132785",X"10011F",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"13270F",X"1000C0",X"086800"), -- 10000
(X"2C1FA3",X"2B0000",X"24015E",X"14F448",X"13272C",X"1000B8",X"086800"), -- 14000
(X"2C05A3",X"2B0000",X"240177",X"14FC48",X"13273B",X"1000F6",X"086800") -- 15000
);
constant lmx_data_store0_GUI_R_40_EXT_FM04 : FIFO_004X7X24 := 
(
(X"2C00A3",X"2B0000",X"2400E1",X"14D448",X"132778",X"1000AA",X"086800"), -- 9000
(X"2C06A3",X"2B0000",X"2400FA",X"14D448",X"132708",X"1000AA",X"086800"), -- 10000
(X"2C1FA3",X"2B0000",X"24015E",X"14F448",X"132722",X"1000AA",X"086800"), -- 14000
(X"2C0CA3",X"2B0000",X"240177",X"14FC48",X"132731",X"1000AA",X"086800") -- 15000
);

--R43	0x2B0000
--R42	0x2A0000
--R39	0x27DA80
--R38	0x26FD51
--R36	0x240104
--R34	0x220000 
 
--R43	0x2B0000
--R42	0x2A0000
--R39	0x27DA80
--R38	0x26FD51
--R36	0x240118
--R34	0x220000




signal counter                                      : integer range 0 to 63;
signal latch_count                                  : integer;
signal clear                                        : std_logic;
signal start_tx_spi                                 : std_logic;

signal uart_trigger                                 : std_logic;
signal data_tx                                      : fifo;
signal NO_OF_BYTES_TX                               : std_logic_vector(7 downto 0);
signal MSB_FIRST_LSB_FIRST_BAR_BYTE                 : std_logic;
signal MSB_FIRST_LSB_FIRST_BAR_BIT                  : std_logic;
signal uart_tx                                      : std_logic;

signal rx_busy_d                                    :  std_logic;
signal rx_busy_d_d                                  :  std_logic;
signal uart_busy                                    :  std_logic;
signal uart_busy_d                                  :  std_logic;
signal uart_busy_d_d                                :  std_logic;

signal SPI_CLK 										:  std_logic;
signal SPI_CLK_offset 								:  std_logic;
signal SPI_CLK_LMX_GEN 								:  std_logic;


signal SPI_Trigger_LMX 								:  std_logic_vector(3 downto 0);
signal SPI_R_W_BAR_LMX  							:  std_logic_vector(3 downto 0);
signal SPI_data_tx_LMX 								:  fifo_4_x_100;
signal SPI_data_rx_LMX  							:  fifo_4_x_100;
signal SPI_NO_OF_BITS_TX_LMX  					    :  fifo_4_x_8;
signal SPI_NO_OF_BITS_RX_LMX  					    :  fifo_4_x_8;
signal SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX  	    :  std_logic_vector(3 downto 0);

signal SPI_BUSY_LMX									:  std_logic_vector(3 downto 0);
signal SPI_BUSY_LMX_D 								:  std_logic_vector(3 downto 0);
signal SPI_BUSY_LMX_D_D 							:  std_logic_vector(3 downto 0);

signal power_on_count 								:  integer;
signal reg_count 									:  integer;
signal reg_reg_delay_count 						    :  integer;


signal lmx_reg_count 								:  integer;
signal lmx_byte_count 								:  integer;
signal lmx_reg_delay_count 						    :  integer;
signal dont_clear		 							:  std_logic;


signal Frequency 									:  integer;

signal DIVISION_FACTOR_LMX		 					:  std_logic_vector(31 downto 0);


signal lmx_calc_count		 						:  integer;

signal lmx_reg_count_THR		 					:  integer;
signal lmx_reg_delay_count_THR		 			    :  integer;

signal UART_TIME_OUT_COUNT                          : INTEGER;

signal FM_SEL_latched                       : std_logic_vector(1 downto 0);
signal FM_SEL_latched_1                     : std_logic_vector(1 downto 0);


CONSTANT UART_TIME_OUT_COUNT_THR                    : INTEGER:=100000;

COMPONENT clock_divide ---- clock divider inst comp
generic (DIVISION_FACTOR: INTEGER);
PORT(
	RST : IN std_logic;
	CLK_IN : IN std_logic;          
	CLK_OUT : OUT std_logic
	);
END COMPONENT;

COMPONENT clock_divide1 ---- clock divider inst comp
generic (DIVISION_FACTOR: INTEGER := 40;
			PHASE_SHIFT1:INTEGER:= 0;
			PHASE_SHIFT2:INTEGER:= 1
			);
port
	 (
	  RST            	 : in     std_logic;
	  CLK_IN           : in     std_logic;
	  CLK_OUT1         : out    std_logic;
	  CLK_OUT2         : out    std_logic
	 );
END COMPONENT;


COMPONENT clock_divide2 ---- clock divider inst comp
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
END COMPONENT;




COMPONENT i2c_master_standard_template
port
(
	SCLK				:INOUT 	STD_LOGIC;
	SDA				    :INOUT 	STD_LOGIC;
	COMMAND_TRIGGER     :IN STD_LOGIC;
	OPCODE			    :IN STD_LOGIC_VECTOR(2 DOWNTO 0);
	RESET				:IN STD_LOGIC; 
	MASTER_CLK		    :IN STD_LOGIC;
	R_OR_WR_BAR		:IN STD_LOGIC;
	MASTER_ACK		:IN STD_LOGIC;
	SLAVE_ADDRESS	:IN STD_LOGIC_VECTOR(6 DOWNTO 0);
	BYTE_WRITE		:IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	BYTE_READ		:OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	BUSY		    :OUT STD_LOGIC 
);
END COMPONENT;


COMPONENT uart_tx_test
PORT(
		rst										:	in 	std_logic;
		main_clk	  								:	in  	std_logic;
		clk_tx									:	in 	std_logic;
		trigger									:	in 	std_logic;
		data_tx									:	in		fifo;
		NO_OF_BYTES_TX 						:	in		std_logic_vector(7 downto 0);
		MSB_FIRST_LSB_FIRST_BAR_BYTE		:	in		std_logic;
		MSB_FIRST_LSB_FIRST_BAR_BIT		:	in		std_logic;
		uart_tx									:	out 	std_logic;
		uart_busy								:  out	std_logic
	);
END COMPONENT;	



	COMPONENT SPI_Master_Template
	generic 
		 (
			SPI_CS_ACTIVE_STATE	:STD_LOGIC:= '0';
			CPOL						:STD_LOGIC:= '0';
			CPHA						:STD_LOGIC:= '0'
		 );
	PORT(
				RESET 									: IN std_logic;
				MAIN_CLK 								: IN std_logic;
				SPI_CLK 									: IN std_logic;
				SPI_CLK_offset 						: IN std_logic;
				SPI_Trigger 							: IN std_logic;
				SPI_R_W_BAR 							: IN std_logic;
				SPI_data_tx 							: IN std_logic_vector(99 downto 0);
				SPI_data_rx 							: OUT std_logic_vector(99 downto 0);
				SPI_NO_OF_BITS_TX 					: IN std_logic_vector(7 downto 0);
				SPI_NO_OF_BITS_RX 					: IN std_logic_vector(7 downto 0);
				SPI_MSB_FIRST_LSB_FIRST_BAR_BIT 	: IN std_logic;
				SPI_MISO 								: IN std_logic;          
				SPI_SCLK 								: OUT std_logic;
				SPI_MOSI 								: OUT std_logic;
				SPI_CS 									: OUT std_logic;
				SPI_LE 									: OUT std_logic;
				SPI_BUSY 								: OUT std_logic
		);
	END COMPONENT;


 
begin



P0:process(clk_50MHz,rx_busy,rst)
begin
		if rst='0' then
				counter<=0;
				data_store(0)<=(others=>'0');
				data_store(1)<=(others=>'0');
				data_store(2)<=(others=>'0');
				data_store(3)<=(others=>'0');
				data_store(4)<=(others=>'0');
				data_store(5)<=(others=>'0');
				data_store(6)<=(others=>'0');
				data_store(7)<=(others=>'0');
				data_store(8)<=(others=>'0');
				rx_busy_d<='0';
				rx_busy_d_d<='0';
		elsif rising_edge(clk_50MHz) then
			rx_busy_d<=rx_busy;
			rx_busy_d_d<=rx_busy_d;		
			if (rx_busy_d_d='1' and rx_busy_d='0') then
					data_store(counter)<=fwd_data;
					counter<=counter+1;
			else
				if clear='1' then
					counter<=0;
					data_store(0)<=(others=>'0');
					data_store(1)<=(others=>'0');
					data_store(2)<=(others=>'0');
					data_store(3)<=(others=>'0');
					data_store(4)<=(others=>'0');
					data_store(5)<=(others=>'0');
					data_store(6)<=(others=>'0');
					data_store(7)<=(others=>'0');
					data_store(8)<=(others=>'0');			
				end if;
			end if;	
		end if;
end process P0;




P1:Process(clk_50MHz,rst)
begin

	if rst='0' then
			start_tx_spi								<=	'0';

			uart_trigger 							    <= '0';
			uart_busy_d 								<= '0';
			uart_busy_d_d 								<= '0';
			data_tx 									<= (others=>(others=>'0'));
			NO_OF_BYTES_TX 								<= (others=>'0');
			MSB_FIRST_LSB_FIRST_BAR_BYTE 				<= '0';
			MSB_FIRST_LSB_FIRST_BAR_BIT 				<= '0';
				
			
			SPI_Trigger_LMX 							<= (others=>'0');
			SPI_R_W_BAR_LMX 							<= (others=>'0');
			SPI_data_tx_LMX 							<= (others=>(others=>'0'));
			SPI_NO_OF_BITS_TX_LMX 						<= (others=>(others=>'0'));
			SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX 	    <= (others=>'0');          			
			SPI_BUSY_LMX_D 								<= (others=>'0');          			
			SPI_BUSY_LMX_D_D 							<= (others=>'0'); 						
			PLL_SEL           							<= (others=>'0'); 						
			
			
			power_on_count								<= 0;--500002;
			reg_count									<= 0;
			reg_reg_delay_count							<= 0;
			
			lmx_reg_count								<= 0;
			lmx_byte_count								<= 0;
			lmx_reg_delay_count							<= 0;
			lmx_calc_count								<= 0;
			dont_clear									<= '0';
			clear									    <= '0';
						
			
--			Frequency									<= conv_std_logic_vector(9000,16);			
			DIVISION_FACTOR_LMX							<= conv_std_logic_vector(100,32);			
			lmx_reg_count_THR							<= 6;
			lmx_reg_delay_count_THR						<= 1000;

            MFM_SW_1_M_18			                    <='0';
            MFM_SW_2_M_18			                    <='0';
            Att1_ctrl1_M_18                             <='0';
            Att1_ctrl2_M_18                             <='0';
            Att1_ctrl3_M_18                             <='0';
            Att1_ctrl4_M_18                             <='0';
            SW_CTRL_M_18_30                             <='0';                
            SFB_SW_M_18_29_29_40                        <='0';
            SF2_Ref_INT_EXT_M                           <=sw_ctrls;
                                                        
            MFM_SW_1_R_18                               <='0';
            MFM_SW_2_R_18                               <='0';            	
            Att1_ctrl1_R_18			                    <='0';	
            Att1_ctrl2_R_18			                    <='0';	
            Att1_ctrl3_R_18			                    <='0';	
            Att1_ctrl4_R_18			                    <='0';	
            SW_CTRL_R_18_30 			                <='0';	
            SFB_SW_R_18_29_29_40		                <='0';
            SF2_Ref_INT_EXT_R                           <=sw_ctrls;
						
			UART_TIME_OUT_COUNT                         <= 0;
			
	elsif rising_edge(clk_50MHz) then
			

			SPI_BUSY_LMX_D		<=	SPI_BUSY_LMX;	
			SPI_BUSY_LMX_D_D	<=	SPI_BUSY_LMX_D;						
			
			
			uart_busy_d 	    <= uart_busy;
			uart_busy_d_d 	    <= uart_busy_d;		

			if sw_ctrls='1' then
                lmx_data_store0  <=  lmx_data_store0_40_INT;
                lmx_data_store1  <=  lmx_data_store1_40_INT;
                lmx_data_store2  <=  lmx_data_store2_40_INT;
                lmx_data_store3  <=  lmx_data_store3_40_INT;
			elsif sw_ctrls='0'  then
                lmx_data_store0  <=  lmx_data_store0_40_EXT;
                lmx_data_store1  <=  lmx_data_store1_40_EXT;
                lmx_data_store2  <=  lmx_data_store2_40_EXT;
                lmx_data_store3  <=  lmx_data_store3_40_EXT;
            else
                lmx_data_store0  <=  lmx_data_store0_40_INT;
                lmx_data_store1  <=  lmx_data_store1_40_INT;
                lmx_data_store2  <=  lmx_data_store2_40_INT;
                lmx_data_store3  <=  lmx_data_store3_40_INT;
            end if;	
            

			if power_on_count<=5000000 then
				power_on_count<=power_on_count+1;

			elsif power_on_count=5000001 then

				if reg_count<=114 then				
					if (SPI_BUSY_LMX_D_D="1111" and SPI_BUSY_LMX_D="0000") then
						reg_count			<=	reg_count+1;
					elsif (SPI_BUSY_LMX_D_D="0000" and SPI_BUSY_LMX_D="1111") then
						SPI_Trigger_LMX 	<= "0000";
						reg_reg_delay_count<=0;						
					elsif SPI_BUSY_LMX="0000" then
						if reg_reg_delay_count<=10000 then
							reg_reg_delay_count<=reg_reg_delay_count+1;
						else
							SPI_Trigger_LMX 						<= "1111";
							SPI_R_W_BAR_LMX 						<= "0000";
							
							SPI_data_tx_LMX(0)(7 downto 0) 			<= lmx_data_store0(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(0)(15 downto 8) 		<= lmx_data_store0(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(0)(23 downto 16) 		<= lmx_data_store0(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);

							SPI_data_tx_LMX(1)(7 downto 0) 			<= lmx_data_store1(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(1)(15 downto 8) 		<= lmx_data_store1(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(1)(23 downto 16) 		<= lmx_data_store1(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(1) 				<= conv_std_logic_vector(24,8);

							SPI_data_tx_LMX(2)(7 downto 0) 			<= lmx_data_store2(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(2)(15 downto 8) 		<= lmx_data_store2(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(2)(23 downto 16) 		<= lmx_data_store2(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(2) 				<= conv_std_logic_vector(24,8);

							SPI_data_tx_LMX(3)(7 downto 0) 			<= lmx_data_store3(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(3)(15 downto 8) 		<= lmx_data_store3(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(3)(23 downto 16) 		<= lmx_data_store3(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(3) 				<= conv_std_logic_vector(24,8);
														
							SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111"; 								
						end if;
												
					end if;												
				else
					reg_count			<=	0;
					power_on_count		<=	power_on_count+1;					
				end if;
				
				PLL_SEL<="0010";

			elsif power_on_count=5000002 then

				if reg_count<=114 then				
					if (SPI_BUSY_LMX_D_D="1111" and SPI_BUSY_LMX_D="0000") then
						reg_count			<=	reg_count+1;
					elsif (SPI_BUSY_LMX_D_D="0000" and SPI_BUSY_LMX_D="1111") then
						SPI_Trigger_LMX 	<= "0000";
						reg_reg_delay_count<=0;						
					elsif SPI_BUSY_LMX="0000" then
						if reg_reg_delay_count<=10000 then
							reg_reg_delay_count<=reg_reg_delay_count+1;
						else
							SPI_Trigger_LMX 						<= "1111";
							SPI_R_W_BAR_LMX 						<= "0000";
							
							SPI_data_tx_LMX(0)(7 downto 0) 			<= lmx_data_store0(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(0)(15 downto 8) 		<= lmx_data_store0(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(0)(23 downto 16) 		<= lmx_data_store0(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);

							SPI_data_tx_LMX(1)(7 downto 0) 			<= lmx_data_store1(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(1)(15 downto 8) 		<= lmx_data_store1(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(1)(23 downto 16) 		<= lmx_data_store1(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(1) 				<= conv_std_logic_vector(24,8);

							SPI_data_tx_LMX(2)(7 downto 0) 			<= lmx_data_store2(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(2)(15 downto 8) 		<= lmx_data_store2(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(2)(23 downto 16) 		<= lmx_data_store2(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(2) 				<= conv_std_logic_vector(24,8);

							SPI_data_tx_LMX(3)(7 downto 0) 			<= lmx_data_store3(114-reg_count)(23 downto 16);
							SPI_data_tx_LMX(3)(15 downto 8) 		<= lmx_data_store3(114-reg_count)(15 downto 8);
							SPI_data_tx_LMX(3)(23 downto 16) 		<= lmx_data_store3(114-reg_count)(7 downto 0);
							SPI_NO_OF_BITS_TX_LMX(3) 				<= conv_std_logic_vector(24,8);
														
							SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111"; 								
						end if;
												
					end if;												
				else
					reg_count			<=	0;
					power_on_count		<=	power_on_count+1;					
				end if;
				
	           PLL_SEL<="0001";
	           
			else

				if clear ='0' then										
						case data_store(0) is
																				
						when X"14"=> 
											if counter=6 then
											    PLL_SEL<="0001";								
                                                if SPI_BUSY_LMX="0000" then
                                                    if SPI_Trigger_LMX="0000" then
                                                        SPI_Trigger_LMX 						<= "0001";
                                                        SPI_R_W_BAR_LMX 						<= "0000";
                                                        SPI_data_tx_LMX(0)(7 downto 0) 			<= data_store(2)(7 DOWNTO 0);
                                                        SPI_data_tx_LMX(0)(15 downto 8) 	    <= data_store(3)(7 downto 0);
                                                        SPI_data_tx_LMX(0)(23 downto 16) 		<= data_store(4)(7 DOWNTO 0);
                                                        SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);
                                                        SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111";
                                                        dont_clear								<= '0';
                                                    end if;
                                                end if;														

											ELSIF counter>6 then
												clear<='1';
											end if;		
											
						when X"15"=> 
											if counter=6 then								
                                                if SPI_BUSY_LMX="0000" then
                                                    PLL_SEL<="0001";
                                                    if SPI_Trigger_LMX="0000" then
                                                        SPI_Trigger_LMX 						<= "0001";
                                                        SPI_R_W_BAR_LMX 						<= "0001";
                                                        SPI_data_tx_LMX(0)(7 downto 0) 			<= '1'&data_store(2)(6 DOWNTO 0);
                                                        SPI_data_tx_LMX(0)(15 downto 8) 	    <= X"00";
                                                        SPI_data_tx_LMX(0)(23 downto 16) 		<= X"00";
                                                        SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);
                                                        --SPI_NO_OF_BITS_RX_LMX(0) 				<= conv_std_logic_vector(16,8);
                                                        SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111";
                                                        dont_clear								<= '1';
                                                    end if;
                                                end if;	
                                                
                                                data_tx(0) <= X"17";
												data_tx(1) <= X"06";
												data_tx(2) <= data_store(2);
												data_tx(3) <= SPI_data_rx_LMX(0)(14 downto 8)&SPI_data_rx_LMX(0)(23);
												data_tx(4) <= SPI_data_rx_LMX(0)(22 downto 16)&SPI_data_rx_LMX(0)(31);
												data_tx(5) <= X"00";
												
												NO_OF_BYTES_TX<=conv_std_logic_vector(6,8);									
												if (SPI_BUSY_LMX_D_D(0)='1' and SPI_BUSY_LMX_D(0)='0') then
													clear<='1';
													SPI_Trigger_LMX <= "0000";
													if uart_busy='0' then
														uart_trigger <= '1';
													end if;
												end if;													

											ELSIF counter>6 then
												clear<='1';
											end if;															
						when X"16"=> 
											if counter=6 then
											    PLL_SEL<="0010";								
                                                if SPI_BUSY_LMX="0000" then
                                                    if SPI_Trigger_LMX="0000" then
                                                        SPI_Trigger_LMX 						<= "0001";
                                                        SPI_R_W_BAR_LMX 						<= "0000";
                                                        SPI_data_tx_LMX(0)(7 downto 0) 			<= data_store(2)(7 DOWNTO 0);
                                                        SPI_data_tx_LMX(0)(15 downto 8) 	    <= data_store(3)(7 downto 0);
                                                        SPI_data_tx_LMX(0)(23 downto 16) 		<= data_store(4)(7 DOWNTO 0);
                                                        SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);
                                                        SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111";
                                                        dont_clear								<= '0';
                                                    end if;
                                                end if;														

											ELSIF counter>6 then
												clear<='1';
											end if;		
											
						when X"17"=> 
											if counter=6 then								
                                                if SPI_BUSY_LMX="0000" then
                                                    PLL_SEL<="0010";
                                                    if SPI_Trigger_LMX="0000" then
                                                        SPI_Trigger_LMX 						<= "0001";
                                                        SPI_R_W_BAR_LMX 						<= "0001";
                                                        SPI_data_tx_LMX(0)(7 downto 0) 			<= '1'&data_store(2)(6 DOWNTO 0);
                                                        SPI_data_tx_LMX(0)(15 downto 8) 	    <= X"00";
                                                        SPI_data_tx_LMX(0)(23 downto 16) 		<= X"00";
                                                        SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);
                                                        --SPI_NO_OF_BITS_RX_LMX(0) 				<= conv_std_logic_vector(16,8);
                                                        SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111";
                                                        dont_clear								<= '1';
                                                    end if;
                                                end if;	
                                                
                                                data_tx(0) <= X"17";
												data_tx(1) <= X"06";
												data_tx(2) <= data_store(2);
												data_tx(3) <= SPI_data_rx_LMX(0)(14 downto 8)&SPI_data_rx_LMX(0)(23);
												data_tx(4) <= SPI_data_rx_LMX(0)(22 downto 16)&SPI_data_rx_LMX(0)(31);
												data_tx(5) <= X"00";
												
												NO_OF_BYTES_TX<=conv_std_logic_vector(6,8);									
												if (SPI_BUSY_LMX_D_D(0)='1' and SPI_BUSY_LMX_D(0)='0') then
													clear<='1';
													SPI_Trigger_LMX <= "0000";
													if uart_busy='0' then
														uart_trigger <= '1';
													end if;
												end if;													

											ELSIF counter>6 then
												clear<='1';
											end if;		

						when X"18"=> 
											if counter=7 then												                  	
			
                                                MFM_SW_1_M_18			    <=data_store(2)(7);
                                                MFM_SW_2_M_18			    <=data_store(2)(6);
                                                Att1_ctrl1_M_18             <=data_store(2)(5);
                                                Att1_ctrl2_M_18             <=data_store(2)(4);
                                                Att1_ctrl3_M_18             <=data_store(2)(3);
                                                Att1_ctrl4_M_18             <=data_store(2)(2);
                                                SW_CTRL_M_18_30             <=data_store(2)(1);                
                                                SFB_SW_M_18_29_29_40        <=data_store(2)(0);
                                                SF2_Ref_INT_EXT_M           <=data_store(3)(7);
                                                                            
                                                MFM_SW_1_R_18               <=data_store(3)(6);
                                                MFM_SW_2_R_18               <=data_store(3)(5);            	
                                                Att1_ctrl1_R_18			    <=data_store(3)(4);	
                                                Att1_ctrl2_R_18			    <=data_store(3)(3);	
                                                Att1_ctrl3_R_18			    <=data_store(3)(2);	
                                                Att1_ctrl4_R_18			    <=data_store(3)(1);	
                                                SW_CTRL_R_18_30 			<=data_store(3)(0);	
                                                SFB_SW_R_18_29_29_40		<=data_store(4)(7);
                                                SF2_Ref_INT_EXT_R           <=data_store(4)(6);
											    												    								
                                                clear<='1';													

											ELSIF counter>7 then
												clear<='1';
											end if;	

						when X"62"=> 
											if counter=5 then
											
											    PLL_SEL<="0001";
											
												if lmx_calc_count<=lmx_reg_delay_count_THR then
													Frequency	<=	conv_integer(data_store(2)(7 DOWNTO 0)&data_store(3)(7 DOWNTO 0));
--													FM_SEL_latched <= data_store(4)(1 downto 0);
													
													lmx_calc_count <= lmx_calc_count+1;
												else
													if lmx_reg_count<=lmx_reg_count_THR then
													
														if SPI_BUSY_LMX="0000" then
															if SPI_Trigger_LMX="0000" then
																if lmx_reg_delay_count<=lmx_reg_delay_count_THR then
																	lmx_reg_delay_count<=lmx_reg_delay_count+1;
																else
																	lmx_reg_delay_count						<=	0;
																	SPI_Trigger_LMX 						<= "0001";
																	lmx_reg_count							<= lmx_reg_count+1;

																	SPI_R_W_BAR_LMX 						<= "0000";
																	
--																	if lmx_reg_count=4 then
--																		if sw_ctrls(0)='1' and sw_ctrls(1)='1' then
--                                                                            SPI_data_tx_LMX(3)(7 downto 0) 		<= X"0C";
--                                                                            SPI_data_tx_LMX(3)(15 downto 8) 	<= X"50";
--                                                                            SPI_data_tx_LMX(3)(23 downto 16) 	<= X"01";
--                                                                        elsif sw_ctrls(0)='0' and sw_ctrls(1)='0' then
--                                                                            SPI_data_tx_LMX(3)(7 downto 0) 		<= X"0C";
--                                                                            SPI_data_tx_LMX(3)(15 downto 8) 	<= X"50";
--                                                                            SPI_data_tx_LMX(3)(23 downto 16) 	<= X"04";
--                                                                        else
--                                                                            SPI_data_tx_LMX(3)(7 downto 0) 		<= X"0C";
--                                                                            SPI_data_tx_LMX(3)(15 downto 8) 	<= X"50";
--                                                                            SPI_data_tx_LMX(3)(23 downto 16) 	<= X"05";
--                                                                        end if;
--                                                                    else
																	                                                                         
--                                                                    end if;
                                                                       CASE data_store(4)(1 downto 0) IS
																            --FM01                        
                                                                              when "00" =>                        
                                                                       
--                                                                                  if sw_ctrls='1'  then
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_INT_FM01(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_INT_FM01(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_INT_FM01(Frequency)(lmx_reg_count)(7 downto 0); 
--																					elsif sw_ctrls='0' then
--																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_EXT_FM01(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_EXT_FM01(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_EXT_FM01(Frequency)(lmx_reg_count)(7 downto 0);
--																					else
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(7 downto 0); 
--																					end if;                        
--                                                                              --FM02                        
                                                                              when "01" =>                        
                                                                       
--                                                                                  if sw_ctrls='1'  then
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_INT_FM02(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_INT_FM02(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_INT_FM02(Frequency)(lmx_reg_count)(7 downto 0); 
--																					elsif sw_ctrls='0' then
--																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_EXT_FM02(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_EXT_FM02(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_EXT_FM02(Frequency)(lmx_reg_count)(7 downto 0);
--																					else
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(7 downto 0); 
--																					end if;                        
--                                                                              --FM03                        
                                                                              when "10" =>                        
                                                                       
--                                                                                  if sw_ctrls='1'  then
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_INT_FM03(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_INT_FM03(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_INT_FM03(Frequency)(lmx_reg_count)(7 downto 0); 
--																					elsif sw_ctrls='0' then
--																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_EXT_FM03(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_EXT_FM03(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_EXT_FM03(Frequency)(lmx_reg_count)(7 downto 0);
--																					else
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(7 downto 0); 
--																					end if;                        
                                                                              --FM04                        
                                                                              when "11" =>                        
                                                                       
                                                                                  if sw_ctrls='1'  then
																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
																					elsif sw_ctrls='0' then
																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_EXT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_EXT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_EXT_FM04(Frequency)(lmx_reg_count)(7 downto 0);
																					else
																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
																					end if;                        
                                                                       
                                                                          end case;
	
			                                                             -- if sw_ctrls='1'  then
                                                                            -- SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																	        -- SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																	        -- SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
			                                                             -- elsif sw_ctrls='0' then
                                                                             -- SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_EXT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																	        -- SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_EXT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																	        -- SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_EXT_FM04(Frequency)(lmx_reg_count)(7 downto 0);
                                                                         -- else
                                                                            -- SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																	        -- SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																	        -- SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_M_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
                                                                         -- end if;					
 


																	
																	
																	SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);
																	SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111";
																	dont_clear								<= '1';
																	lmx_byte_count							<=	lmx_byte_count+3;
																end if;
															end if;
														end if;														
													else
														dont_clear									<=	'0';
														lmx_calc_count								<=	 0;
													end if;			
												end if;
											ELSIF counter>5 then
												clear<='1';
											end if;																		

						when X"63"=> 
											if counter=5 then
											
											    PLL_SEL<="0010";
											
												if lmx_calc_count<=lmx_reg_delay_count_THR then
													Frequency	<=	conv_integer(data_store(2)(7 DOWNTO 0)&data_store(3)(7 DOWNTO 0));
--													FM_SEL_latched_1 <= data_store(4)(1 downto 0);
													lmx_calc_count <= lmx_calc_count+1;
												else
													if lmx_reg_count<=lmx_reg_count_THR then
													
														if SPI_BUSY_LMX="0000" then
															if SPI_Trigger_LMX="0000" then
																if lmx_reg_delay_count<=lmx_reg_delay_count_THR then
																	lmx_reg_delay_count<=lmx_reg_delay_count+1;
																else
																	lmx_reg_delay_count						<=	0;
																	SPI_Trigger_LMX 						<= "0001";
																	lmx_reg_count							<= lmx_reg_count+1;

																	SPI_R_W_BAR_LMX 						<= "0000";
																	
																	
																	
--																	if lmx_reg_count=4 then
--																		if sw_ctrls(0)='1' and sw_ctrls(1)='1' then
--                                                                            SPI_data_tx_LMX(3)(7 downto 0) 		<= X"0C";
--                                                                            SPI_data_tx_LMX(3)(15 downto 8) 	<= X"50";
--                                                                            SPI_data_tx_LMX(3)(23 downto 16) 	<= X"05";
--                                                                        elsif sw_ctrls(0)='0' and sw_ctrls(1)='0' then
--                                                                            SPI_data_tx_LMX(3)(7 downto 0) 		<= X"0C";
--                                                                            SPI_data_tx_LMX(3)(15 downto 8) 	<= X"50";
--                                                                            SPI_data_tx_LMX(3)(23 downto 16) 	<= X"04";
--                                                                        else
--                                                                            SPI_data_tx_LMX(3)(7 downto 0) 		<= X"0C";
--                                                                            SPI_data_tx_LMX(3)(15 downto 8) 	<= X"50";
--                                                                            SPI_data_tx_LMX(3)(23 downto 16) 	<= X"05";
--                                                                        end if;
--                                                                    else
																	                                                                      
--                                                                    end if;

																case data_store(4)(1 downto 0) is                        
                                                                          --FM01                        
                                                                              when "00" =>                        
                                                                       
--                                                                                  if sw_ctrls='1'  then
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(7 downto 0); 
--																					elsif sw_ctrls='0' then
--																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_EXT_FM01(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_EXT_FM01(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_EXT_FM01(Frequency)(lmx_reg_count)(7 downto 0);
--																					else
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM01(Frequency)(lmx_reg_count)(7 downto 0); 
--																					end if;                        
--                                                                              --FM02                        
                                                                              when "01" =>                        
                                                                       
--                                                                                  if sw_ctrls='1'  then
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(7 downto 0); 
--																					elsif sw_ctrls='0' then
--																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_EXT_FM02(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_EXT_FM02(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_EXT_FM02(Frequency)(lmx_reg_count)(7 downto 0);
--																					else
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM02(Frequency)(lmx_reg_count)(7 downto 0); 
--																					end if;                        
--                                                                              --FM03                        
                                                                              when "10" =>                        
                                                                       
--                                                                                  if sw_ctrls='1'  then
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(7 downto 0); 
--																					elsif sw_ctrls='0' then
--																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_EXT_FM03(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_EXT_FM03(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_EXT_FM03(Frequency)(lmx_reg_count)(7 downto 0);
--																					else
--																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(23 downto 16);
--																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(15 downto 8);
--																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM03(Frequency)(lmx_reg_count)(7 downto 0); 
--																					end if;                        
                                                                              --FM04                        
                                                                              when "11" =>                        
                                                                       
                                                                                  if sw_ctrls='1'  then
																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
																					elsif sw_ctrls='0' then
																						SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_EXT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_EXT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_EXT_FM04(Frequency)(lmx_reg_count)(7 downto 0);
																					else
																					   SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
																					   SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
																					   SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
																					end if;                        
                                                                       
                                                                          end case; 

--																	 if sw_ctrls='1' then
--                                                                            SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
--																	        SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
--																	        SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0); 
--			                                                             elsif sw_ctrls='0' then
--                                                                           SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_EXT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
--																	        SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_EXT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
--																	        SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_EXT_FM04(Frequency)(lmx_reg_count)(7 downto 0);
--                                                                         else
--                                                                             SPI_data_tx_LMX(0)(7 downto 0) 		<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(23 downto 16);
--																	        SPI_data_tx_LMX(0)(15 downto 8) 	    <= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(15 downto 8);
--																	        SPI_data_tx_LMX(0)(23 downto 16) 	<= lmx_data_store0_GUI_R_40_INT_FM04(Frequency)(lmx_reg_count)(7 downto 0);
--                                                                         end if;					
 
																	
																	SPI_NO_OF_BITS_TX_LMX(0) 				<= conv_std_logic_vector(24,8);
																	SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX     <= "1111";
																	dont_clear								<= '1';
																	lmx_byte_count							<=	lmx_byte_count+3;
																end if;
															end if;
														end if;														
													else
														dont_clear									<=	'0';
														lmx_calc_count								<=	 0;
													end if;			
												end if;
											ELSIF counter>5 then
												clear<='1';
											end if;	

						when X"72"=> 
											if counter=4 then
                                                data_tx(0) <= X"72";
												data_tx(1) <= X"04";
												data_tx(2) <= "0000000"&SF2_LD_M;
												data_tx(3) <= X"00";												
												NO_OF_BYTES_TX<=conv_std_logic_vector(4,8);
												clear<='1';
												if uart_busy='0' then
												    uart_trigger <= '1';
												end if;												

											ELSIF counter>4 then
												clear<='1';
											end if;
						when X"73"=> 
											if counter=4 then
                                                data_tx(0) <= X"73";
												data_tx(1) <= X"04";
												data_tx(2) <= "0000000"&SF2_LD_R;
												data_tx(3) <= X"00";												
												NO_OF_BYTES_TX<=conv_std_logic_vector(4,8);
												clear<='1';
												if uart_busy='0' then
												    uart_trigger <= '1';
												end if;												

											ELSIF counter>4 then
												clear<='1';
											end if;
																								
						when others	  =>  start_tx_spi<='0';
						end case;	
				end if;
				
				if (SPI_BUSY_LMX_D_D="0001" and SPI_BUSY_LMX_D="0000") then
					if dont_clear='0' then 
						clear<='1';
						lmx_reg_count		<=	0;
						lmx_byte_count		<=	0;
					end if;
					SPI_Trigger_LMX <= (others=>'0');
				end if;										
				
			end if;

			if clear='1' and counter=0 then
				clear<='0';
			end if;

            IF (clear='1') THEN
                UART_TIME_OUT_COUNT         <=  0;
            ELSE 
                IF(counter=0) THEN
                    UART_TIME_OUT_COUNT         <=  0;
                ELSE
                    IF UART_TIME_OUT_COUNT<UART_TIME_OUT_COUNT_THR THEN
                        UART_TIME_OUT_COUNT     <=  UART_TIME_OUT_COUNT+1;
                    ELSE
                        clear       <= '1';
                        UART_TIME_OUT_COUNT     <=  0; 
                    END IF;
                END IF;
            END IF;	
			
			
			if (uart_busy_d_d='1' and uart_busy_d='0') then
				clear<='1';
				uart_trigger <= '0';
				SPI_Trigger_LMX <= (others=>'0');
			end if;	
			
			
end if;
end process;







U5_1: clock_divide2 
generic map(
				PHASE_SHIFT1	                    => (0),
				PHASE_SHIFT2	                    => (1)
			)
PORT MAP(
	RST 								            => 	rst,
	CLK_IN 								            => 	clk_50MHz,
	CLK_OUT1 							            => 	SPI_CLK_LMX_GEN,
	CLK_OUT2 							            => 	open,
	DIVISION_FACTOR						            =>	DIVISION_FACTOR_LMX
);



U5_2: uart_tx_test PORT MAP(
	rst 								            => 	rst,
	main_clk							            =>	clk_50MHz,
	clk_tx 								            => 	CLK_uart_tx,
	trigger 							            => 	uart_trigger,
	data_tx 							            => 	data_tx,
	NO_OF_BYTES_TX 						            => 	NO_OF_BYTES_TX,
	MSB_FIRST_LSB_FIRST_BAR_BYTE		            => 	MSB_FIRST_LSB_FIRST_BAR_BYTE,
	MSB_FIRST_LSB_FIRST_BAR_BIT		                => 	MSB_FIRST_LSB_FIRST_BAR_BIT,
	uart_tx 							            => 	txd_pc,
	uart_busy							            =>	uart_busy
);	

		
			
			
	
			
			
G_GENERATE_FOR1: FOR I IN 0 TO (3) GENERATE
U5_4: SPI_Master_Template
generic map
			(
			SPI_CS_ACTIVE_STATE						=> 	'0',
			CPOL									=> 	'1',
			CPHA									=> 	'1'	
			) 
PORT MAP(
			RESET 									=> 	rst,
			MAIN_CLK 								=> 	clk_50MHz,
			SPI_CLK 								=> 	SPI_CLK_LMX_GEN,
			SPI_CLK_offset 							=> 	SPI_CLK_LMX_GEN,			
			SPI_Trigger 							=> 	SPI_Trigger_LMX(I),
			SPI_R_W_BAR 							=> 	SPI_R_W_BAR_LMX(I),
			SPI_data_tx 							=> 	SPI_data_tx_LMX(I),
			SPI_data_rx								=> 	SPI_data_rx_LMX(I),
			SPI_NO_OF_BITS_TX			 			=> 	SPI_NO_OF_BITS_TX_LMX(I),
			SPI_NO_OF_BITS_RX 						=> 	SPI_NO_OF_BITS_RX_LMX(I),
			SPI_MSB_FIRST_LSB_FIRST_BAR_BIT			=> 	SPI_MSB_FIRST_LSB_FIRST_BAR_BIT_LMX(I),
			SPI_SCLK 								=> 	SPI_SCLK_LMX(I),
			SPI_MISO		 						=> 	SPI_MISO_LMX(I),
			SPI_CS 									=> 	SPI_CSB_LMX(I),
			SPI_MOSI 								=> 	SPI_MOSI_LMX(I),
			SPI_LE									=>	open,
			SPI_BUSY			 					=> 	SPI_BUSY_LMX(I)
			);	
END GENERATE G_GENERATE_FOR1;

			
led_ctrls<=sw_ctrls;		

end Behavioral;