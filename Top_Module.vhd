----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    08:58:59 10/16/2020 
-- Design Name: 
-- Module Name:    Final_Top_Module - Behavioral 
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

LIBRARY WORK;
USE WORK.TYPES_PACKAGE.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
library UNISIM;
use UNISIM.VComponents.all;

entity TOP_MODULE is
	PORT(

            clk_19_2_MHz               : in STD_LOGIC;
            rxd_pc 						: IN  std_logic;          
            txd_pc 						: OUT std_logic;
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
            
--            UART_TX_SF2                 : out std_logic;  	
--            UART_RX_SF2                 : in  std_logic;
            
--            UART_TX_RECEIVER            : out std_logic;  	
--            UART_RX_RECEIVER            : in  std_logic;
            sw_ctrls                    : in std_logic;              	
            led_ctrls                   : out std_logic;


            SF2_CS_R      				: out std_logic;				                
            SF2_CS_M      				: out std_logic;				                			                
            SF2_SCK_M       			: out std_logic;                
            SF2_SCK_R       			: out std_logic;                
            SF2_SDI_M       			: out std_logic;			    	
            SF2_SDI_R       			: out std_logic;			    	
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
            
            Rx_CS_9_25_M  				: out std_logic;				                
            Rx_CS_4_00_M  				: out std_logic;				                			                
            Rx_CS_1_160_M  				: out std_logic;				                			                
            Rx_CS_9_15_M  				: out std_logic;				                			                
            Rx_SCK_M       				: out std_logic;                
            Rx_SDI_M       				: out std_logic;			    	
            Rx_LD_9_25_M  				: in std_logic;				                
            Rx_LD_4_00_M  				: in std_logic;	
            Rx_LD_1_160_M  				: in std_logic;	
            Rx_LD_9_15_M  				: in std_logic;	
            
            Rx_CS_9_25_R  				: out std_logic;				                
            Rx_CS_4_00_R  				: out std_logic;				                			                
            Rx_CS_1_160_R  				: out std_logic;				                			                
            Rx_CS_9_15_R  				: out std_logic;				                			                
            Rx_SCK_R       				: out std_logic;                
            Rx_SDI_R       				: out std_logic;			    	
            Rx_LD_9_25_R  				: in std_logic;				                
            Rx_LD_4_00_R  				: in std_logic;	
            Rx_LD_1_160_R  				: in std_logic;	
            Rx_LD_9_15_R  				: in std_logic;            	
            
            IF_Att2_ctrl1_M_1GHz           :   out std_logic;
            IF_Att2_ctrl2_M_1GHz           :   out std_logic;
            IF_Att2_ctrl3_M_1GHz           :   out std_logic;
            IF_Att2_ctrl4_M_1GHz           :   out std_logic;
            IF_Att3_ctrl1_M_160MHz         :   out std_logic;
            IF_Att3_ctrl2_M_160MHz         :   out std_logic;
            IF_Att3_ctrl3_M_160MHz         :   out std_logic;
            IF_Att3_ctrl4_M_160MHz         :   out std_logic;
            Rx_50MHzRef_INT_EXT_M          :   out std_logic;
            
            SW_TTL1_R_0_5_2_2_6_GHz        :   out std_logic;
            SW_TTL2_R_0_5_6_6_18_GHz       :   out std_logic;
            SW_TTL3_R_1GHz_160_MHz         :   out std_logic;
            
            IFSP4T_SW1_TTL4_R              :   out std_logic;
            IFSP4T_SW2_TTL5_R              :   out std_logic;
            
            SFB_DNC_TTL6_R_6_18_GHz        :   out std_logic;
            
            IF_Att1_ctrl1_R_3GHz           :   out std_logic;
            IF_Att1_ctrl2_R_3GHz           :   out std_logic;
            IF_Att1_ctrl3_R_3GHz           :   out std_logic;
            IF_Att1_ctrl4_R_3GHz           :   out std_logic;
            IF_Att2_ctrl1_R_1GHz           :   out std_logic;
            IF_Att2_ctrl2_R_1GHz           :   out std_logic;
            IF_Att2_ctrl3_R_1GHz           :   out std_logic;
            IF_Att2_ctrl4_R_1GHz           :   out std_logic;
            IF_Att3_ctrl1_R_160MHz         :   out std_logic;
            IF_Att3_ctrl2_R_160MHz         :   out std_logic;
            IF_Att3_ctrl3_R_160MHz         :   out std_logic;
            IF_Att3_ctrl4_R_160MHz         :   out std_logic;
            
            Rx_50MHzRef_INT_EXT_R          :   out std_logic;

            SW_TTL1_M_0_5_2_2_6GHz         :   out std_logic;
            SW_TTL2_M_0_5_6_6_18GHz        :   out std_logic;
            SW_TTL3_M_1GHz_160MHz          :   out std_logic;
            IFSP4T_SW1_TTL4_M              :   out std_logic;
            IFSP4T_SW2_TTL5_M              :   out std_logic;
            SFB_DNC_TTL6_M_6_18GHz         :   out std_logic;
            IF_Att1_ctrl1_M_3GHz           :   out std_logic;
            IF_Att1_ctrl2_M_3GHz           :   out std_logic;
            IF_Att1_ctrl3_M_3GHz           :   out std_logic;
            IF_Att1_ctrl4_M_3GHz           :   out std_logic                          
                          	
		);
end TOP_MODULE;

 




architecture Behavioral of TOP_MODULE is

COMPONENT TOP_MODULE_SF2
	PORT(
            clk_100MHz                  : in STD_LOGIC;
            rxd_pc 						: IN  std_logic;          
            txd_pc 						: OUT std_logic;
            
            SF2_CS_R      				: out std_logic;				                
            SF2_CS_M      				: out std_logic;				                			                
            SF2_SCK_M       			: out std_logic;                
            SF2_SCK_R       			: out std_logic;                
            SF2_SDI_M       			: out std_logic;			    	
            SF2_SDI_R       			: out std_logic;			    	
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
END COMPONENT;	

COMPONENT TOP_MODULE_Rx
	PORT(
            clk_100MHz                  : in STD_LOGIC;
            rxd_pc 						: IN  std_logic;          
            txd_pc 						: OUT std_logic;
            
            Rx_CS_9_25_M  				: out std_logic;				                
            Rx_CS_4_00_M  				: out std_logic;				                			                
            Rx_CS_1_160_M  				: out std_logic;				                			                
            Rx_CS_9_15_M  				: out std_logic;				                			                
            Rx_SCK_M       				: out std_logic;                
            Rx_SDI_M       				: out std_logic;			    	
            Rx_LD_9_25_M  				: in std_logic;				                
            Rx_LD_4_00_M  				: in std_logic;	
            Rx_LD_1_160_M  				: in std_logic;	
            Rx_LD_9_15_M  				: in std_logic;	
            
            Rx_CS_9_25_R  				: out std_logic;				                
            Rx_CS_4_00_R  				: out std_logic;				                			                
            Rx_CS_1_160_R  				: out std_logic;				                			                
            Rx_CS_9_15_R  				: out std_logic;				                			                
            Rx_SCK_R       				: out std_logic;                
            Rx_SDI_R       				: out std_logic;			    	
            Rx_LD_9_25_R  				: in std_logic;				                
            Rx_LD_4_00_R  				: in std_logic;	
            Rx_LD_1_160_R  				: in std_logic;	
            Rx_LD_9_15_R  				: in std_logic;            	
            
            IF_Att2_ctrl1_M_1GHz           :   out std_logic;
            IF_Att2_ctrl2_M_1GHz           :   out std_logic;
            IF_Att2_ctrl3_M_1GHz           :   out std_logic;
            IF_Att2_ctrl4_M_1GHz           :   out std_logic;
            IF_Att3_ctrl1_M_160MHz         :   out std_logic;
            IF_Att3_ctrl2_M_160MHz         :   out std_logic;
            IF_Att3_ctrl3_M_160MHz         :   out std_logic;
            IF_Att3_ctrl4_M_160MHz         :   out std_logic;
            Rx_50MHzRef_INT_EXT_M          :   out std_logic;
            
            SW_TTL1_R_0_5_2_2_6_GHz        :   out std_logic;
            SW_TTL2_R_0_5_6_6_18_GHz       :   out std_logic;
            SW_TTL3_R_1GHz_160_MHz         :   out std_logic;
            
            IFSP4T_SW1_TTL4_R              :   out std_logic;
            IFSP4T_SW2_TTL5_R              :   out std_logic;
            
            SFB_DNC_TTL6_R_6_18_GHz        :   out std_logic;
            
            IF_Att1_ctrl1_R_3GHz           :   out std_logic;
            IF_Att1_ctrl2_R_3GHz           :   out std_logic;
            IF_Att1_ctrl3_R_3GHz           :   out std_logic;
            IF_Att1_ctrl4_R_3GHz           :   out std_logic;
            IF_Att2_ctrl1_R_1GHz           :   out std_logic;
            IF_Att2_ctrl2_R_1GHz           :   out std_logic;
            IF_Att2_ctrl3_R_1GHz           :   out std_logic;
            IF_Att2_ctrl4_R_1GHz           :   out std_logic;
            IF_Att3_ctrl1_R_160MHz         :   out std_logic;
            IF_Att3_ctrl2_R_160MHz         :   out std_logic;
            IF_Att3_ctrl3_R_160MHz         :   out std_logic;
            IF_Att3_ctrl4_R_160MHz         :   out std_logic;
            
            Rx_50MHzRef_INT_EXT_R          :   out std_logic;

            SW_TTL1_M_0_5_2_2_6GHz         :   out std_logic;
            SW_TTL2_M_0_5_6_6_18GHz        :   out std_logic;
            SW_TTL3_M_1GHz_160MHz          :   out std_logic;
            IFSP4T_SW1_TTL4_M              :   out std_logic;
            IFSP4T_SW2_TTL5_M              :   out std_logic;
            SFB_DNC_TTL6_M_6_18GHz         :   out std_logic;
            IF_Att1_ctrl1_M_3GHz           :   out std_logic;
            IF_Att1_ctrl2_M_3GHz           :   out std_logic;
            IF_Att1_ctrl3_M_3GHz           :   out std_logic;
            IF_Att1_ctrl4_M_3GHz           :   out std_logic;
            sw_ctrls                       :   in std_logic;              	
            led_ctrls                      :   out std_logic                      	
		);
END COMPONENT;	



COMPONENT jig_trm_serialport
PORT(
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
END COMPONENT;	

  COMPONENT clk_wiz_0
        PORT (
            reset   : in STD_LOGIC;
            clk_in1 : in STD_LOGIC;
            clk_out1: out STD_LOGIC
        );
    END COMPONENT;


signal txd_pc_SF1 : std_logic;
signal txd_pc_SF2 : std_logic;
signal txd_pc_Rx  : std_logic;
signal clk_wiz_clk_out  : std_logic;
signal clk_100MHz :  STD_LOGIC;
 
begin

Inst_TOP_MODULE_SF2: TOP_MODULE_SF2 PORT MAP(
            clk_100MHz                => clk_100MHz,
            rxd_pc         			    => rxd_pc,
            txd_pc             			=> txd_pc_SF2,
            SF2_CS_R  				    => SF2_CS_R,				                
            SF2_CS_M  				    => SF2_CS_M,				                			                
            SF2_SCK_M       			=> SF2_SCK_M,               
            SF2_SCK_R       			=> SF2_SCK_R,			    	
            SF2_SDI_M  				    => SF2_SDI_M,				                
            SF2_SDI_R  				    => SF2_SDI_R,
            SF2_LD_M			        => SF2_LD_M,	
            SF2_LD_R			        => SF2_LD_R,
            
            
            MFM_SW_1_M_18               => MFM_SW_1_M_18,
            MFM_SW_2_M_18               => MFM_SW_2_M_18,
            Att1_ctrl1_M_18             => Att1_ctrl1_M_18,
            Att1_ctrl2_M_18             => Att1_ctrl2_M_18,
            Att1_ctrl3_M_18             => Att1_ctrl3_M_18,
            Att1_ctrl4_M_18             => Att1_ctrl4_M_18,
            SW_CTRL_M_18_30             => SW_CTRL_M_18_30,
            SFB_SW_M_18_29_29_40        => SFB_SW_M_18_29_29_40,
            SF2_Ref_INT_EXT_M           => SF2_Ref_INT_EXT_M,       
                
            MFM_SW_1_R_18			    => MFM_SW_1_R_18,	
            MFM_SW_2_R_18			    => MFM_SW_2_R_18,		
            Att1_ctrl1_R_18			    => Att1_ctrl1_R_18,	
            Att1_ctrl2_R_18			    => Att1_ctrl2_R_18,	
            Att1_ctrl3_R_18			    => Att1_ctrl3_R_18,	
            Att1_ctrl4_R_18			    => Att1_ctrl4_R_18,	
            SW_CTRL_R_18_30			    => SW_CTRL_R_18_30,	
            SFB_SW_R_18_29_29_40		=> SFB_SW_R_18_29_29_40,
            SF2_Ref_INT_EXT_R			=> SF2_Ref_INT_EXT_R,
            sw_ctrls                    => sw_ctrls,              	
            led_ctrls                   => open   
);

Inst_TOP_MODULE_Rx: TOP_MODULE_Rx PORT MAP(
		clk_100MHz 				=> clk_100MHz,
		rxd_pc         			    => rxd_pc,
		txd_pc             			=> txd_pc_Rx,

        Rx_CS_9_25_M  				=> Rx_CS_9_25_M,				                
        Rx_CS_4_00_M  				=> Rx_CS_4_00_M,				                			                
        Rx_CS_1_160_M  				=> Rx_CS_1_160_M,				                			                
        Rx_CS_9_15_M  				=> Rx_CS_9_15_M,				                			                
        Rx_SCK_M       				=> Rx_SCK_M,                
        Rx_SDI_M       				=> Rx_SDI_M,			    	
        Rx_LD_9_25_M  				=> Rx_LD_9_25_M,			                
        Rx_LD_4_00_M  				=> Rx_LD_4_00_M,	
        Rx_LD_1_160_M  				=> Rx_LD_1_160_M,	
        Rx_LD_9_15_M  				=> Rx_LD_9_15_M,	
        
        Rx_CS_9_25_R  				=> Rx_CS_9_25_R,				                
        Rx_CS_4_00_R  				=> Rx_CS_4_00_R,				                			                
        Rx_CS_1_160_R  				=> Rx_CS_1_160_R,				                			                
        Rx_CS_9_15_R  				=> Rx_CS_9_15_R,				                			                
        Rx_SCK_R       				=> Rx_SCK_R,                
        Rx_SDI_R       				=> Rx_SDI_R,			    	
        Rx_LD_9_25_R  				=> Rx_LD_9_25_R,				                
        Rx_LD_4_00_R  				=> Rx_LD_4_00_R,	
        Rx_LD_1_160_R  				=> Rx_LD_1_160_R,	
        Rx_LD_9_15_R  				=> Rx_LD_9_15_R,            	
        
        IF_Att2_ctrl1_M_1GHz           => IF_Att2_ctrl1_M_1GHz,
        IF_Att2_ctrl2_M_1GHz           => IF_Att2_ctrl2_M_1GHz,
        IF_Att2_ctrl3_M_1GHz           => IF_Att2_ctrl3_M_1GHz,
        IF_Att2_ctrl4_M_1GHz           => IF_Att2_ctrl4_M_1GHz,
        IF_Att3_ctrl1_M_160MHz         => IF_Att3_ctrl1_M_160MHz,
        IF_Att3_ctrl2_M_160MHz         => IF_Att3_ctrl2_M_160MHz,
        IF_Att3_ctrl3_M_160MHz         => IF_Att3_ctrl3_M_160MHz,
        IF_Att3_ctrl4_M_160MHz         => IF_Att3_ctrl4_M_160MHz,
        Rx_50MHzRef_INT_EXT_M          => Rx_50MHzRef_INT_EXT_M,
        
        SW_TTL1_R_0_5_2_2_6_GHz        => SW_TTL1_R_0_5_2_2_6_GHz,
        SW_TTL2_R_0_5_6_6_18_GHz       => SW_TTL2_R_0_5_6_6_18_GHz,
        SW_TTL3_R_1GHz_160_MHz         => SW_TTL3_R_1GHz_160_MHz,
        
        IFSP4T_SW1_TTL4_R              => IFSP4T_SW1_TTL4_R,
        IFSP4T_SW2_TTL5_R              => IFSP4T_SW2_TTL5_R,
        
        SFB_DNC_TTL6_R_6_18_GHz        => SFB_DNC_TTL6_R_6_18_GHz,
        
        IF_Att1_ctrl1_R_3GHz           => IF_Att1_ctrl1_R_3GHz,
        IF_Att1_ctrl2_R_3GHz           => IF_Att1_ctrl2_R_3GHz,
        IF_Att1_ctrl3_R_3GHz           => IF_Att1_ctrl3_R_3GHz,
        IF_Att1_ctrl4_R_3GHz           => IF_Att1_ctrl4_R_3GHz,
        IF_Att2_ctrl1_R_1GHz           => IF_Att2_ctrl1_R_1GHz,
        IF_Att2_ctrl2_R_1GHz           => IF_Att2_ctrl2_R_1GHz,
        IF_Att2_ctrl3_R_1GHz           => IF_Att2_ctrl3_R_1GHz,
        IF_Att2_ctrl4_R_1GHz           => IF_Att2_ctrl4_R_1GHz,
        IF_Att3_ctrl1_R_160MHz         => IF_Att3_ctrl1_R_160MHz,
        IF_Att3_ctrl2_R_160MHz         => IF_Att3_ctrl2_R_160MHz,
        IF_Att3_ctrl3_R_160MHz         => IF_Att3_ctrl3_R_160MHz,
        IF_Att3_ctrl4_R_160MHz         => IF_Att3_ctrl4_R_160MHz,
        
        Rx_50MHzRef_INT_EXT_R          => Rx_50MHzRef_INT_EXT_R,

        SW_TTL1_M_0_5_2_2_6GHz         => SW_TTL1_M_0_5_2_2_6GHz,
        SW_TTL2_M_0_5_6_6_18GHz        => SW_TTL2_M_0_5_6_6_18GHz,
        SW_TTL3_M_1GHz_160MHz          => SW_TTL3_M_1GHz_160MHz,
        IFSP4T_SW1_TTL4_M              => IFSP4T_SW1_TTL4_M,
        IFSP4T_SW2_TTL5_M              => IFSP4T_SW2_TTL5_M,
        SFB_DNC_TTL6_M_6_18GHz         => SFB_DNC_TTL6_M_6_18GHz,
        IF_Att1_ctrl1_M_3GHz           => IF_Att1_ctrl1_M_3GHz,
        IF_Att1_ctrl2_M_3GHz           => IF_Att1_ctrl2_M_3GHz,
        IF_Att1_ctrl3_M_3GHz           => IF_Att1_ctrl3_M_3GHz,
        IF_Att1_ctrl4_M_3GHz           => IF_Att1_ctrl4_M_3GHz,
        sw_ctrls                       => sw_ctrls,              	
        led_ctrls                      => open   	
);

	Inst_jig_trm_serialport: jig_trm_serialport PORT MAP(
		Clk_100MHz 					=> Clk_100MHz,
		rxd_pc         			    => rxd_pc,
		txd_pc             			=> txd_pc_SF1,
		XO_EN_DIS 					=> open,
        SF1_CS_4_34  				=> SF1_CS_4_34,				                
        SF1_CS_4_65_5  				=> SF1_CS_4_65_5,				                			                
        SF1_SCK       				=> SF1_SCK,               
        SF1_SDI       				=> SF1_SDI,			    	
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
        
   U1: clk_wiz_0
        PORT MAP (
            reset    => '0',       -- active high reset for clk wizard
            clk_in1  => clk_19_2_MHz,
            clk_out1 => clk_100MHz
        );
  	
        txd_pc                      <= txd_pc_SF1 and txd_pc_SF2 and txd_pc_Rx;
        
        
end Behavioral;

