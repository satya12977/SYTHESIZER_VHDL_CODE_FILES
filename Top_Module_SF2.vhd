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

entity TOP_MODULE_SF2 is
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
end TOP_MODULE_SF2;




architecture Behavioral of TOP_MODULE_SF2 is

COMPONENT jig_trm_serialport_SF2
PORT(
        Clk_100MHz 			        : IN  std_logic;
        rxd_pc       	            : IN  std_logic;         
        txd_pc           	        : OUT std_logic;
        XO_EN_DIS 			        : OUT std_logic;
        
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


  COMPONENT clk_wiz_0
        PORT (
            reset   : in STD_LOGIC;
            clk_in1 : in STD_LOGIC;
            clk_out1: out STD_LOGIC
        );
    END COMPONENT;


signal txd_pc_sig : std_logic;
signal clk_wiz_clk_out  : std_logic;

begin


	Inst_jig_trm_serialport_SF2: jig_trm_serialport_SF2 PORT MAP(
		Clk_100MHz 					=> Clk_100MHz,
		rxd_pc         			    => rxd_pc,
		txd_pc             			=> txd_pc_sig,
		XO_EN_DIS 					=> open,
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
        led_ctrls                   => led_ctrls             					                  
	);
	        
--  U1: clk_wiz_0
--        PORT MAP (
--            reset    => '0',       -- active high reset for clk wizard
--            clk_in1  => clk_19_2_MHz,
--            clk_out1 => clk_100MHz
--        );
  	
        txd_pc                      <= txd_pc_sig;
end Behavioral;

