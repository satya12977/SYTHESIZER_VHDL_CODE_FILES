----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:59:36 01/04/2012 
-- Design Name: 
-- Module Name:    jig_channel_amplifier - Behavioral 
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
library UNISIM;
use UNISIM.VComponents.all; 

entity jig_trm_serialport is
    Port 
			( 
                Clk_100MHz 			        : IN  std_logic;
                rxd_pc       	            : IN  std_logic;         
                txd_pc           	        : OUT std_logic;
                XO_EN_DIS 			        : OUT std_logic;               
                SF1_CS_4_34  				: out std_logic;				                
                SF1_CS_4_65_5  				: out std_logic;				                			                
                SF1_SCK       				: out std_logic;                
                SF1_SDI       				: out std_logic;			    	
                SF1_LD_4_65_5  				: in std_logic;				                
                SF1_LD_4_34  				: in std_logic;	
                MFM_SW_1_0_15			    : out std_logic;	
                MFM_SW_2_0_15			    : out std_logic;
                Att1_ctrl1_0_15             : out std_logic;
                Att1_ctrl2_0_15             : out std_logic;
                Att1_ctrl3_0_15             : out std_logic;
                Att1_ctrl4_0_15             : out std_logic;
                Att2_ctrl1_0_15             : out std_logic;
                Att2_ctrl2_0_15             : out std_logic;
                Att2_ctrl3_0_15             : out std_logic;
                Att2_ctrl4_0_15             : out std_logic;
                SF1_50MHzRef_INT_EXT        : out std_logic;
                    
                MFM_SW_1_0_5			    : out std_logic;	
                MFM_SW_2_0_5			    : out std_logic;	
                Att1_ctrl1_0_5			    : out std_logic;	
                Att1_ctrl2_0_5			    : out std_logic;	
                Att1_ctrl3_0_5			    : out std_logic;	
                Att1_ctrl4_0_5			    : out std_logic;	
                MFM_SW_1_2_0			    : out std_logic;	
                MFM_SW_2_2_0			    : out std_logic;	
                Att1_ctrl1_2_0			    : out std_logic;	
                Att1_ctrl2_2_0			    : out std_logic;	
                Att1_ctrl3_2_0			    : out std_logic;	
                Att1_ctrl4_2_0			    : out std_logic;	
                MFM_SW_1_6_0			    : out std_logic;	
                MFM_SW_2_6_0			    : out std_logic;	
                Att1_ctrl1_6_0			    : out std_logic;	
                Att1_ctrl2_6_0			    : out std_logic;	
                Att1_ctrl3_6_0			    : out std_logic;	
                Att1_ctrl4_6_0			    : out std_logic;
                sw_ctrls                    : in std_logic;              	
                led_ctrls                   : out std_logic              	 		                            				
			);
end jig_trm_serialport;

architecture Behavioral of jig_trm_serialport is
COMPONENT UART_RX_MODULE
GENERIC
(
				OVER_SAMPLING_FACTOR	:			INTEGER := 50
);
PORT 
(
				RESET					:	IN		STD_LOGIC;
				RXCLK					:	IN		STD_LOGIC;
				ULD_RX_DATA				:	IN		STD_LOGIC;
				RX_DATA					:	OUT		STD_LOGIC_VECTOR(7 DOWNTO 0);
				RX_ENABLE				:	IN		STD_LOGIC;
				RX_IN					:	IN		STD_LOGIC;
				RX_BUSY1				:	OUT		STD_LOGIC 
);
END COMPONENT;

component dcm_cascade
port
 (-- Clock in ports
  CLK_IN1           : in     std_logic;
  -- Clock out ports
  CLK_OUT1          : out    std_logic;
  CLK_OUT2          : out    std_logic;
  CLK_OUT3          : out    std_logic;
  CLK_OUT4          : out    std_logic;
  -- Status and control signals
  RESET             : in     std_logic;
  LOCKED            : out    std_logic
 );
end component;
	



component data_analysis is
    Port ( 
				clk_50MHz			 : in  STD_LOGIC;
				fwd_data			 : in  STD_LOGIC_VECTOR(7 downto 0);
				rst 				 : in  STD_LOGIC;
				rx_busy 			 : in  STD_LOGIC;
				CLK_uart_tx			 : in  std_logic;
				txd_pc				 : out std_logic;
                PLL_SEL 		     : OUT std_logic_vector(3 downto 0);          
                SPI_MISO_LMX 		 : IN std_logic_vector(3 downto 0);          
                SPI_SCLK_LMX 		 : OUT std_logic_vector(3 downto 0);
                SPI_MOSI_LMX 		 : OUT std_logic_vector(3 downto 0);
                SPI_CSB_LMX 		 : OUT std_logic_vector(3 downto 0);

                SF1_LD_4_65_5  				: in std_logic;				                
                SF1_LD_4_34  				: in std_logic;
                
                MFM_SW_1_0_15			    : out std_logic;	
                MFM_SW_2_0_15			    : out std_logic;
                Att1_ctrl1_0_15             : out std_logic;
                Att1_ctrl2_0_15             : out std_logic;
                Att1_ctrl3_0_15             : out std_logic;
                Att1_ctrl4_0_15             : out std_logic;
                Att2_ctrl1_0_15             : out std_logic;
                Att2_ctrl2_0_15             : out std_logic;
                Att2_ctrl3_0_15             : out std_logic;
                Att2_ctrl4_0_15             : out std_logic;
                SF1_50MHzRef_INT_EXT        : out std_logic;
                    
                MFM_SW_1_0_5			    : out std_logic;	
                MFM_SW_2_0_5			    : out std_logic;	
                Att1_ctrl1_0_5			    : out std_logic;	
                Att1_ctrl2_0_5			    : out std_logic;	
                Att1_ctrl3_0_5			    : out std_logic;	
                Att1_ctrl4_0_5			    : out std_logic;	
                MFM_SW_1_2_0			    : out std_logic;	
                MFM_SW_2_2_0			    : out std_logic;	
                Att1_ctrl1_2_0			    : out std_logic;	
                Att1_ctrl2_2_0			    : out std_logic;	
                Att1_ctrl3_2_0			    : out std_logic;	
                Att1_ctrl4_2_0			    : out std_logic;	
                MFM_SW_1_6_0			    : out std_logic;	
                MFM_SW_2_6_0			    : out std_logic;	
                Att1_ctrl1_6_0			    : out std_logic;	
                Att1_ctrl2_6_0			    : out std_logic;	
                Att1_ctrl3_6_0			    : out std_logic;	
                Att1_ctrl4_6_0			    : out std_logic;
                sw_ctrls                    : in std_logic;              	
                led_ctrls                   : out std_logic                                  		                                                  		
			 );
end component;


COMPONENT reset_gen
generic (POWER_ON_COUNT: INTEGER);
PORT(
	enable  : in  std_logic;
	CLK_IN  : IN  std_logic;          
	RST_OUT : OUT std_logic
	);
END COMPONENT;


COMPONENT clock_divide ---- clock divider inst comp
generic (DIVISION_FACTOR: INTEGER);
PORT(
    RST : IN std_logic;
    CLK_IN : IN std_logic;          
    CLK_OUT : OUT std_logic
    );
END COMPONENT;

COMPONENT clock_divide1 is
generic (DIVISION_FACTOR: INTEGER := 40;
            PHASE_SHIFT:INTEGER:= 1);
port
     (
      RST              : in     std_logic;
      CLK_IN           : in     std_logic;
      CLK_OUT          : out    std_logic

     );
end COMPONENT;


	
	signal rx_busy1 			:std_logic;
	signal CLK100MHZ_dcm		:std_logic;	
	signal fwd_data 			:std_logic_vector(7 downto 0);
	signal CLK115K2			    :std_logic;			
	signal CLK1MHz			    :std_logic;			
	
	signal rst_int			 	:std_logic;
	signal rst				 	:std_logic;
	
    signal PLL_SEL       		:std_logic_vector(3 downto 0);          
    signal SPI_MISO_LMX 		:std_logic_vector(3 downto 0);          
    signal SPI_SCLK_LMX 		:std_logic_vector(3 downto 0);
    signal SPI_MOSI_LMX 		:std_logic_vector(3 downto 0);
    signal SPI_CSB_LMX 		    :std_logic_vector(3 downto 0);	
	
begin

	rst <= rst_int;

	XO_EN_DIS <= '1';


		 
	CLK100MHZ_dcm <= CLK_100MHZ;	 
		 
	U2: reset_gen 
	generic map(POWER_ON_COUNT => (100000))
	PORT MAP(
		enable 	=> '1',
		CLK_IN 	=> CLK100MHZ_dcm,
		RST_OUT => RST_INT
	);		 

	U3_1: clock_divide 
	generic map(DIVISION_FACTOR => (868))
	PORT MAP(
		RST 	=> rst,
		CLK_IN 	=> CLK100MHZ_dcm,
		CLK_OUT => CLK115K2
	);
		
	U3_2: clock_divide 
	generic map(DIVISION_FACTOR => (100))
	PORT MAP(
		RST 	=> rst,
		CLK_IN 	=> CLK100MHZ_dcm,
		CLK_OUT => CLK1MHz
	);			

U4					   :		UART_RX_MODULE
GENERIC MAP 
(
				OVER_SAMPLING_FACTOR	=>	868
)
PORT MAP
(
				RESET					=>	rst,
				RXCLK					=>	CLK100MHZ_dcm,
				ULD_RX_DATA				=>	'1',
				RX_DATA					=>	fwd_data,
				RX_ENABLE				=>	'1',
				RX_IN					=>	rxd_pc,
				RX_BUSY1				=>	rx_busy1 
);

--	u5: data_analysis port map
--   (	
--		clk_100MHz 					=> CLK100MHZ_dcm,
--		fwd_data 					=> fwd_data,
--		rst 						=> rst,
--		rx_busy 					=> rx_busy1,
--		CLK_uart_tx 				=> CLK115K2,
--		CLK_spi_tx 				    => CLK1MHz,
--	    SPI_UPDATE				    => SPI_UPDATE,                
--		SPI_CSB_CLKO  				=> SPI_CSB_CLKO,                                   
--		SPI_CLK_IN  				=> SPI_CLK_IN,                                   
--		SPI_DATA_IO  				=> SPI_DATA_IO, 	                  
--		SPI_DATA_O  				=> SPI_DATA_O,                                  
--		txd_pc  				    => txd_pc                                  
--	);
	
		u5: data_analysis port map
   (	
		clk_50MHz 					=> CLK100MHZ_dcm,
		fwd_data 					=> fwd_data,
		rst 						=> rst,
		rx_busy 					=> rx_busy1,
		CLK_uart_tx 				=> CLK115K2,
		txd_pc 						=> txd_pc,
		PLL_SEL                     => PLL_SEL,
		SPI_MISO_LMX 				=> SPI_MISO_LMX,          
		SPI_SCLK_LMX 				=> SPI_SCLK_LMX,
		SPI_MOSI_LMX 				=> SPI_MOSI_LMX,
		SPI_CSB_LMX 				=> SPI_CSB_LMX,
        SF1_LD_4_65_5  				=> SF1_LD_4_65_5,				                
        SF1_LD_4_34  				=> SF1_LD_4_34,	
        MFM_SW_1_0_15			    => MFM_SW_1_0_15,	
        MFM_SW_2_0_15			    => MFM_SW_2_0_15,
        Att1_ctrl1_0_15             => Att1_ctrl1_0_15,
        Att1_ctrl2_0_15             => Att1_ctrl2_0_15,
        Att1_ctrl3_0_15             => Att1_ctrl3_0_15,
        Att1_ctrl4_0_15             => Att1_ctrl4_0_15,
        Att2_ctrl1_0_15             => Att2_ctrl1_0_15,
        Att2_ctrl2_0_15             => Att2_ctrl2_0_15,
        Att2_ctrl3_0_15             => Att2_ctrl3_0_15,
        Att2_ctrl4_0_15             => Att2_ctrl4_0_15,
        SF1_50MHzRef_INT_EXT        => SF1_50MHzRef_INT_EXT,       
        	
        MFM_SW_1_0_5			    => MFM_SW_1_0_5,	
        MFM_SW_2_0_5			    => MFM_SW_2_0_5,	
        Att1_ctrl1_0_5			    => Att1_ctrl1_0_5,	
        Att1_ctrl2_0_5			    => Att1_ctrl2_0_5,	
        Att1_ctrl3_0_5			    => Att1_ctrl3_0_5,	
        Att1_ctrl4_0_5			    => Att1_ctrl4_0_5,	
        MFM_SW_1_2_0			    => MFM_SW_1_2_0,	
        MFM_SW_2_2_0			    => MFM_SW_2_2_0,	
        Att1_ctrl1_2_0			    => Att1_ctrl1_2_0,	
        Att1_ctrl2_2_0			    => Att1_ctrl2_2_0,	
        Att1_ctrl3_2_0			    => Att1_ctrl3_2_0,	
        Att1_ctrl4_2_0			    => Att1_ctrl4_2_0,	
        MFM_SW_1_6_0			    => MFM_SW_1_6_0,	
        MFM_SW_2_6_0			    => MFM_SW_2_6_0,	
        Att1_ctrl1_6_0			    => Att1_ctrl1_6_0,	
        Att1_ctrl2_6_0			    => Att1_ctrl2_6_0,	
        Att1_ctrl3_6_0			    => Att1_ctrl3_6_0,	
        Att1_ctrl4_6_0			    => Att1_ctrl4_6_0,
        sw_ctrls                    => sw_ctrls,              	
        led_ctrls                   => led_ctrls          		
	);	

        SF1_CS_4_65_5 <= SPI_CSB_LMX(0) when PLL_SEL="0001" else
                       '1';
        SF1_CS_4_34   <= SPI_CSB_LMX(1) when PLL_SEL="0010" else
                       '1';                                                                             
		SF1_SCK     <= SPI_SCLK_LMX(0) when PLL_SEL="0001" else
		               SPI_SCLK_LMX(1) when PLL_SEL="0010" else
                       '0';            
		SF1_SDI     <= SPI_MOSI_LMX(0) when PLL_SEL="0001" else
		               SPI_MOSI_LMX(1) when PLL_SEL="0010" else
                       '0';                          
                       	                  
		SPI_MISO_LMX(0)             <= SF1_LD_4_65_5; 
		SPI_MISO_LMX(1)             <= SF1_LD_4_34; 
		

 		
	
	
end Behavioral;