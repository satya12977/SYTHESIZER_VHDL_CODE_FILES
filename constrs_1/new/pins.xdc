set_property -dict {PACKAGE_PIN W20 IOSTANDARD LVCMOS33} [get_ports rxd_pc]
set_property -dict {PACKAGE_PIN W19 IOSTANDARD LVCMOS33} [get_ports txd_pc]

## Clock signal
set_property -dict { PACKAGE_PIN U20    IOSTANDARD LVCMOS33 } [get_ports { clk_19_2_MHz }]; #IO_L12P_T1_MRCC_35 Sch=gclk[100]
create_clock -add -name sys_clk_pin -period 58.20 -waveform {0 5} [get_ports { clk_19_2_MHz }];


set_property -dict { PACKAGE_PIN Y17   IOSTANDARD LVCMOS33 } [get_ports {  MFM_SW_1_0_15}]; #IO_0_13                 
set_property -dict { PACKAGE_PIN Y16   IOSTANDARD LVCMOS33 } [get_ports {  MFM_SW_2_0_15 }]; #IO_L1P_T0_13             
set_property -dict { PACKAGE_PIN AA16  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl1_0_15 }]; #O_L1N_T0_13            
set_property -dict { PACKAGE_PIN AB16  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl2_0_15 }]; #IO_L2P_T0_13             
set_property -dict { PACKAGE_PIN AB17  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl3_0_15 }]; #IO_L2N_T0_13        
set_property -dict { PACKAGE_PIN AA13  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl4_0_15 }]; #IO_L3P_T0_DQS_13     
set_property -dict { PACKAGE_PIN AB13  IOSTANDARD LVCMOS33 } [get_ports { Att2_ctrl1_0_15 }]; #IO_L3N_T0_DQS_13     
set_property -dict { PACKAGE_PIN AA15  IOSTANDARD LVCMOS33 } [get_ports { Att2_ctrl2_0_15 }]; #IO_L4P_T0_13                
set_property -dict { PACKAGE_PIN AB15  IOSTANDARD LVCMOS33 } [get_ports { Att2_ctrl3_0_15 }]; #IO_L4N_T0_13       
set_property -dict { PACKAGE_PIN Y13   IOSTANDARD LVCMOS33 } [get_ports { Att2_ctrl4_0_15 }]; #IO_L5P_T0_13       
set_property -dict { PACKAGE_PIN AA14  IOSTANDARD LVCMOS33 } [get_ports {SF1_50MHzRef_INT_EXT }]; #IO_L5N_T0_13  

set_property -dict { PACKAGE_PIN W14   IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_1_0_5}]; #IO_L6P_T0_13          
set_property -dict { PACKAGE_PIN Y14   IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_2_0_5 }]; #IO_L6N_T0_VREF_13         
set_property -dict { PACKAGE_PIN AB11  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl1_0_5 }]; #IO_L7P_T1_13       
set_property -dict { PACKAGE_PIN AB12  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl2_0_5 }]; #IO_L7N_T1_13          
set_property -dict { PACKAGE_PIN AA9   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl3_0_5 }]; #IO_L8P_T1_13          
set_property -dict { PACKAGE_PIN AB10  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl4_0_5  }]; #IO_L8N_T1_13     

set_property -dict { PACKAGE_PIN AA10  IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_1_2_0  }]; #IO_L9P_T1_DQS_13         
set_property -dict { PACKAGE_PIN AA11  IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_2_2_0  }]; #IO_L9N_T1_DQS_13             
set_property -dict { PACKAGE_PIN V10   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl1_2_0  }]; #IO_L10P_T1_13       
set_property -dict { PACKAGE_PIN W10   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl2_2_0  }]; #IO_L10N_T1_13            
set_property -dict { PACKAGE_PIN Y11   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl3_2_0  }]; #IO_L11P_T1_SRCC_13          
set_property -dict { PACKAGE_PIN Y12   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl4_2_0 }]; #IO_L11N_T1_SRCC_13           

set_property -dict { PACKAGE_PIN W11   IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_1_6_0  }]; #O_L12P_T1_MRCC_13 
set_property -dict { PACKAGE_PIN W12   IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_2_6_0 }]; #IO_L12N_T1_MRCC_13 	    
set_property -dict { PACKAGE_PIN V13   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl1_6_0 }]; #IO_L13P_T1_MRCC_13		
set_property -dict { PACKAGE_PIN V14   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl2_6_0 }]; #IO_L13N_T2_MRCC_13 		
set_property -dict { PACKAGE_PIN U15   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl3_6_0 }]; #IO_L14P_T2_MRCC_13 		 			    
set_property -dict { PACKAGE_PIN V15   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl4_6_0 }]; #O_L14N_T2_SRCC_13  		 			    

set_property -dict { PACKAGE_PIN T14   IOSTANDARD LVCMOS33 } [get_ports { SF1_SCK }]; #IO_L15P_T2_DQS_13     
set_property -dict { PACKAGE_PIN T15   IOSTANDARD LVCMOS33 } [get_ports { SF1_SDI }]; #IO_L15N_T2_DQS_13          
set_property -dict { PACKAGE_PIN W15   IOSTANDARD LVCMOS33 } [get_ports { SF1_CS_4_34 }]; #IO_L16P_T2_13       
set_property -dict { PACKAGE_PIN W16   IOSTANDARD LVCMOS33 } [get_ports { SF1_CS_4_65_5 }]; #IO_L16N_T2_13  

set_property -dict { PACKAGE_PIN T16   IOSTANDARD LVCMOS33 } [get_ports { SF1_LD_4_65_5 }]; #IO_L17P_T2_13 		
set_property -dict { PACKAGE_PIN U16   IOSTANDARD LVCMOS33 } [get_ports { SF1_LD_4_34 }]; #IO_L17N_T2_13 			

#set_property -dict { PACKAGE_PIN E15   IOSTANDARD LVCMOS33 } [get_ports { UART_TX_SF2 }]; #IO_L11P_T1_SRCC_15     
#set_property -dict { PACKAGE_PIN D15   IOSTANDARD LVCMOS33 } [get_ports { UART_RX_SF2 }]; #IO_L12P_T1_MRCC_15     

#set_property -dict { PACKAGE_PIN J17   IOSTANDARD LVCMOS33 } [get_ports { UART_TX_RECEIVER }]; #IO_L23P_T3_FOE_B_15 
#set_property -dict { PACKAGE_PIN K15   IOSTANDARD LVCMOS33 } [get_ports { UART_RX_RECEIVER }]; #IO_L24P_T3_RS1_15 


## Switches
set_property -dict { PACKAGE_PIN M15    IOSTANDARD LVCMOS33 } [get_ports { sw_ctrls }]; #IO_L12N_T1_MRCC_16 
#set_property -dict { PACKAGE_PIN C11   IOSTANDARD LVCMOS33 } [get_ports { sw_ctrls[1] }]; #IO_L13P_T2_MRCC_16 
#set_property -dict { PACKAGE_PIN C10   IOSTANDARD LVCMOS33 } [get_ports { sw_ctrls[2] }]; #IO_L13N_T2_MRCC_16 
#set_property -dict { PACKAGE_PIN A10   IOSTANDARD LVCMOS33 } [get_ports { sw_ctrls[3] }]; #IO_L14P_T2_SRCC_16 

### LEDs
set_property -dict { PACKAGE_PIN H5    IOSTANDARD LVCMOS33 } [get_ports { led_ctrls}]; #IO_L24N_T3_35 
#set_property -dict { PACKAGE_PIN J5    IOSTANDARD LVCMOS33 } [get_ports { led_ctrls[1] }]; #IO_25_35 Sch=led[5]
#set_property -dict { PACKAGE_PIN T9    IOSTANDARD LVCMOS33 } [get_ports { led_ctrls[2] }]; #IO_L24P_T3_A01_D17_14 
#set_property -dict { PACKAGE_PIN T10   IOSTANDARD LVCMOS33 } [get_ports { led_ctrls[3] }]; #IO_L24N_T3_A00_D16_14 


set_property -dict { PACKAGE_PIN P20   IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_1_M_18 }]; #IO_0_15                  Sch=ja[1]
set_property -dict { PACKAGE_PIN M17   IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_2_M_18 }]; #IO_L4P_T0_15             Sch=ja[2]
set_property -dict { PACKAGE_PIN T21   IOSTANDARD LVCMOS33 } [get_ports { SF2_Ref_INT_EXT_M}]; #IO_L4N_T0_15            Sch=ja[3]
set_property -dict { PACKAGE_PIN U21   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl1_M_18 }]; #IO_L6P_T0_15           Sch=ja[4]
set_property -dict { PACKAGE_PIN P19   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl2_M_18 }]; #IO_L6N_T0_VREF_15       Sch=ja[7]
set_property -dict { PACKAGE_PIN R19   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl3_M_18 }]; #IO_L10P_T1_AD11P_15    Sch=ja[8]
set_property -dict { PACKAGE_PIN T20   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl4_M_18 }]; #IO_L10N_T1_AD11N_15     Sch=ja[9]
set_property -dict { PACKAGE_PIN W21   IOSTANDARD LVCMOS33 } [get_ports { SW_CTRL_M_18_30}]; #IO_25_15              Sch=ja[10]

set_property -dict { PACKAGE_PIN W22   IOSTANDARD LVCMOS33 } [get_ports { SFB_SW_M_18_29_29_40 }]; #IO_L11N_T1_SRCC_35  Sch=jd[1]
set_property -dict { PACKAGE_PIN AA20  IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_1_R_18 }]; #IO_L12N_T1_MRCC_35       Sch=jd[2]
set_property -dict { PACKAGE_PIN AA21  IOSTANDARD LVCMOS33 } [get_ports { MFM_SW_2_R_18 }]; #IO_L13P_T2_MRCC_35       Sch=jd[3]
set_property -dict { PACKAGE_PIN Y21   IOSTANDARD LVCMOS33 } [get_ports { SF2_Ref_INT_EXT_R }]; #IO_L13N_T2_MRCC_35     Sch=jd[4]
set_property -dict { PACKAGE_PIN Y22   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl1_R_18 }]; #IO_L14P_T2_SRCC_35     Sch=jd[7]
set_property -dict { PACKAGE_PIN AB21  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl2_R_18 }]; #IO_L14N_T2_SRCC_35     Sch=jd[8]
set_property -dict { PACKAGE_PIN AB22  IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl3_R_18 }]; #IO_L15P_T2_DQS_35      Sch=jd[9]
set_property -dict { PACKAGE_PIN V20   IOSTANDARD LVCMOS33 } [get_ports { Att1_ctrl4_R_18}]; #IO_L15N_T2_DQS_35      Sch=jd[10]

set_property -dict { PACKAGE_PIN Y18   IOSTANDARD LVCMOS33 } [get_ports { SW_CTRL_R_18_30}]; #IO_L16P_T2_CSI_B_14     Sch=ck_io[0]
set_property -dict { PACKAGE_PIN Y19   IOSTANDARD LVCMOS33 } [get_ports { SFB_SW_R_18_29_29_40 }]; #IO_L18P_T2_A12_D28_14 Sch=ck_io[1]

set_property -dict { PACKAGE_PIN V19   IOSTANDARD LVCMOS33 } [get_ports { SF2_SCK_M }]; #IO_L20P_T3_A08_D24_14          Sch=jc_p[1]
set_property -dict { PACKAGE_PIN AA19  IOSTANDARD LVCMOS33 } [get_ports { SF2_SDI_M}]; #IO_L21P_T3_DQS_14               Sch=jc_p[2]
set_property -dict { PACKAGE_PIN AB20  IOSTANDARD LVCMOS33 } [get_ports { SF2_CS_M }]; #IO_L22P_T3_A05_D21_14           Sch=jc_p[3]

set_property -dict { PACKAGE_PIN V17   IOSTANDARD LVCMOS33 } [get_ports { SF2_SCK_R }]; #IO_L23P_T3_A03_D19_14          Sch=jc_p[4]
set_property -dict { PACKAGE_PIN W17   IOSTANDARD LVCMOS33 } [get_ports { SF2_SDI_R }]; #IO_L19N_T3_A09_D25_VREF_14 	Sch=ck_io[26]
set_property -dict { PACKAGE_PIN AA18  IOSTANDARD LVCMOS33 } [get_ports { SF2_CS_R }]; #IO_L16N_T2_A15_D31_14 		Sch=ck_io[27]

set_property -dict { PACKAGE_PIN AB18  IOSTANDARD LVCMOS33 } [get_ports { SF2_LD_M }]; #IO_L6N_T0_D08_VREF_14 		Sch=ck_io[28]
set_property -dict { PACKAGE_PIN U17   IOSTANDARD LVCMOS33 } [get_ports { SF2_LD_R }]; #IO_25_14 		 	Sch=ck_io[29]



##--RECEIVER PINS----

##--3.3V--output----

##--MAIN---
set_property -dict { PACKAGE_PIN K18   IOSTANDARD LVCMOS33 } [get_ports { Rx_SCK_M  }]; #IO_L12N_T1_MRCC_14          	 Sch=ck_io[12]
set_property -dict { PACKAGE_PIN K19   IOSTANDARD LVCMOS33 } [get_ports { Rx_SDI_M  }]; #IO_L12P_T1_MRCC_14           		Sch=ck_io[13]
set_property -dict { PACKAGE_PIN L20   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_9_25_M  }]; #IO_L19N_T3_A09_D25_VREF_14 	Sch=ck_io[26]
set_property -dict { PACKAGE_PIN N22   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_9_15_M  }]; #IO_L16N_T2_A15_D31_14 		Sch=ck_io[27]
set_property -dict { PACKAGE_PIN M22   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_4_00_M  }]; #IO_L6N_T0_D08_VREF_14 		Sch=ck_io[28]
set_property -dict { PACKAGE_PIN M18   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_1_160_M }]; #IO_25_14 		 			Sch=ck_io[29]



set_property -dict { PACKAGE_PIN K14   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_9_15_M  }]; #IO_L8P_T1_D11_14 			Sch=ck_io[36]
set_property -dict { PACKAGE_PIN M13   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_9_25_M }]; #IO_L17P_T2_A14_D30_14 		Sch=ck_io[37]
set_property -dict { PACKAGE_PIN L13   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_4_00_M }]; #IO_L7N_T1_D10_14 			Sch=ck_io[38]
set_property -dict { PACKAGE_PIN K17   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_1_160_M }]; #IO_L7P_T1_D09_14 			Sch=ck_io[39]


##--REDUNDANT-----

set_property -dict { PACKAGE_PIN L18   IOSTANDARD LVCMOS33 } [get_ports { Rx_SCK_R }]; #IO_0_14  		 			Sch=ck_io[30]
set_property -dict { PACKAGE_PIN N18   IOSTANDARD LVCMOS33 } [get_ports { Rx_SDI_R }]; #IO_L5N_T0_D07_14 			Sch=ck_io[31]
set_property -dict { PACKAGE_PIN N19   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_9_25_R }]; #IO_L13N_T2_MRCC_14 			Sch=ck_io[32]
set_property -dict { PACKAGE_PIN N20   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_9_15_R }]; #IO_L13P_T2_MRCC_14 			Sch=ck_io[33]
set_property -dict { PACKAGE_PIN M20   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_4_00_R }]; #IO_L15P_T2_DQS_RDWR_B_14 	Sch=ck_io[34]
set_property -dict { PACKAGE_PIN K13   IOSTANDARD LVCMOS33 } [get_ports { Rx_CS_1_160_R }]; #IO_L11N_T1_SRCC_14 			Sch=ck_io[35]

set_property -dict { PACKAGE_PIN J17   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_9_15_R  }]; #IO_L9N_T1_DQS_D13_14 		Sch=ck_io[40]
set_property -dict { PACKAGE_PIN L14   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_9_25_R }]; #IO_L9P_T1_DQS_14 			Sch=ck_io[41]
set_property -dict { PACKAGE_PIN L15   IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_4_00_R }]; #IO_0_35           		Sch=ck_a[0]		ChipKit pin=A0
set_property -dict { PACKAGE_PIN L16    IOSTANDARD LVCMOS33 } [get_ports { Rx_LD_1_160_R }]; #IO_L4P_T0_35      		Sch=ck_a[1]		ChipKit pin=A1

##--5v--//

##---MAIN-----

set_property -dict { PACKAGE_PIN U18   IOSTANDARD LVCMOS33 } [get_ports { SW_TTL1_M_0_5_2_2_6GHz }]; #IO_L6N_T0_VREF_35 		Sch=ck_a[4]		ChipKit pin=A4
set_property -dict { PACKAGE_PIN P14   IOSTANDARD LVCMOS33 } [get_ports { SW_TTL2_M_0_5_6_6_18GHz }];#IO_L11P_T1_SRCC_35		Sch=ck_a[5]		ChipKit pin=A5
set_property -dict { PACKAGE_PIN R14   IOSTANDARD LVCMOS33 } [get_ports { SW_TTL3_M_1GHz_160MHz }]; #IO_L23P_T3_FOE_B_15                      Sch=jb_p[3]

set_property -dict { PACKAGE_PIN R18   IOSTANDARD LVCMOS33 } [get_ports { IFSP4T_SW1_TTL4_M  }]; #IO_L24P_T3_RS1_15 			Sch=jb_p[4]
set_property -dict { PACKAGE_PIN T18   IOSTANDARD LVCMOS33 } [get_ports { IFSP4T_SW2_TTL5_M  }]; #IO_L20P_T3_A08_D24_14 		Sch=jc_p[1]
set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports { SFB_DNC_TTL6_M_6_18GHz  }]; #IO_L21P_T3_DQS_14 					Sch=jc_p[2]

set_property -dict { PACKAGE_PIN P17   IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl1_M_3GHz }]; #IO_L22P_T3_A05_D21_14 				Sch=jc_p[3]
set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl2_M_3GHz }]; #IO_L23P_T3_A03_D19_14 				Sch=jc_p[4]
set_property -dict { PACKAGE_PIN R16   IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl3_M_3GHz }]; #IO_L4N_T0_35      		Sch=ck_a[2]		ChipKit pin=A2
set_property -dict { PACKAGE_PIN N13    IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl4_M_3GHz }]; #IO_L6P_T0_35      		Sch=ck_a[3]		ChipKit pin=A3

set_property -dict { PACKAGE_PIN N14   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl1_M_1GHz }]; #IO_0_15 Sch=ja[1]
set_property -dict { PACKAGE_PIN P16   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl2_M_1GHz }]; #IO_L4P_T0_15 		Sch=ja[2]
set_property -dict { PACKAGE_PIN R17   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl3_M_1GHz }]; #IO_L4N_T0_15 		Sch=ja[3]
set_property -dict { PACKAGE_PIN N15   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl4_M_1GHz }]; #IO_L6P_T0_15	 	Sch=ja[4]

set_property -dict { PACKAGE_PIN H13   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl1_M_160MHz }]; #IO_L6N_T0_VREF_15		 Sch=ja[7]
set_property -dict { PACKAGE_PIN G13   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl2_M_160MHz }]; #IO_L10P_T1_AD11P_15 	Sch=ja[8]
set_property -dict { PACKAGE_PIN G15   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl3_M_160MHz }]; #IO_L10N_T1_AD11N_15 	Sch=ja[9]
set_property -dict { PACKAGE_PIN G16   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl4_M_160MHz }]; #IO_25_15 Sch=ja[10]

set_property -dict { PACKAGE_PIN J14    IOSTANDARD LVCMOS33 } [get_ports { Rx_50MHzRef_INT_EXT_M  }]; #IO_L11N_T1_SRCC_35 		Sch=jd[1]



##--REDUNDANT------

set_property -dict { PACKAGE_PIN H14    IOSTANDARD LVCMOS33 } [get_ports { SW_TTL1_R_0_5_2_2_6_GHz }]; #IO_L12N_T1_MRCC_35 	Sch=jd[2]
set_property -dict { PACKAGE_PIN G17    IOSTANDARD LVCMOS33 } [get_ports { SW_TTL2_R_0_5_6_6_18_GHz }]; #IO_L13P_T2_MRCC_35	 Sch=jd[3]
set_property -dict { PACKAGE_PIN G18    IOSTANDARD LVCMOS33 } [get_ports { SW_TTL3_R_1GHz_160_MHz  }]; #IO_L13N_T2_MRCC_35 	Sch=jd[4]

set_property -dict { PACKAGE_PIN J15    IOSTANDARD LVCMOS33 } [get_ports { IFSP4T_SW1_TTL4_R }]; #IO_L14P_T2_SRCC_35 		Sch=jd[7]
set_property -dict { PACKAGE_PIN H15    IOSTANDARD LVCMOS33 } [get_ports { IFSP4T_SW2_TTL5_R }]; #IO_L14N_T2_SRCC_35 		Sch=jd[8]
set_property -dict { PACKAGE_PIN H17    IOSTANDARD LVCMOS33 } [get_ports { SFB_DNC_TTL6_R_6_18_GHz }]; #IO_L15P_T2_DQS_35 	Sch=jd[9]
	
set_property -dict { PACKAGE_PIN H18    IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl1_R_3GHz }]; #IO_L15N_T2_DQS_35 		Sch=jd[10]
set_property -dict { PACKAGE_PIN J22   IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl2_R_3GHz  }]; #IO_L16P_T2_CSI_B_14          Sch=ck_io[0]
set_property -dict { PACKAGE_PIN H22   IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl3_R_3GHz  }]; #IO_L18P_T2_A12_D28_14        Sch=ck_io[1]
set_property -dict { PACKAGE_PIN H20   IOSTANDARD LVCMOS33 } [get_ports { IF_Att1_ctrl4_R_3GHz  }]; #IO_L8N_T1_D12_14             Sch=ck_io[2]

set_property -dict { PACKAGE_PIN G20   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl1_R_1GHz   }]; #IO_L19P_T3_A10_D26_14        Sch=ck_io[3]
set_property -dict { PACKAGE_PIN K21   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl2_R_1GHz  }]; #IO_L5P_T0_D06_14             Sch=ck_io[4]
set_property -dict { PACKAGE_PIN K22   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl3_R_1GHz  }]; #IO_L14P_T2_SRCC_14           Sch=ck_io[5]
set_property -dict { PACKAGE_PIN M21   IOSTANDARD LVCMOS33 } [get_ports { IF_Att2_ctrl4_R_1GHz  }]; #IO_L14N_T2_SRCC_14           Sch=ck_io[6]

set_property -dict { PACKAGE_PIN L21   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl1_R_160MHz }]; #IO_L15N_T2_DQS_DOUT_CSO_B_14 Sch=ck_io[7]
set_property -dict { PACKAGE_PIN J20   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl2_R_160MHz }]; #IO_L11P_T1_SRCC_14           Sch=ck_io[8]
set_property -dict { PACKAGE_PIN J21   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl3_R_160MHz }]; #IO_L10P_T1_D14_14            Sch=ck_io[9]
set_property -dict { PACKAGE_PIN J19   IOSTANDARD LVCMOS33 } [get_ports { IF_Att3_ctrl4_R_160MHz }]; #IO_L18N_T2_A11_D27_14        Sch=ck_io[10]

set_property -dict { PACKAGE_PIN H19   IOSTANDARD LVCMOS33 } [get_ports { Rx_50MHzRef_INT_EXT_R  }]; #IO_L17N_T2_A13_D29_14        Sch=ck_io[11]


set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design] ;# or higher if supported
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 1 [current_design] ;# enables Quad-SPI
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]