-------------------------------------------------------
-- Design Name : uart 
-- File Name   : uart.vhd
-- Function    : Simple UART

-------------------------------------------------------
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY UART_RX_MODULE IS
GENERIC (OVER_SAMPLING_FACTOR: INTEGER := 50);
PORT 
(
    RESET       :IN  STD_LOGIC;       
    RXCLK       :IN  STD_LOGIC;
    ULD_RX_DATA :IN  STD_LOGIC;
    RX_DATA     :OUT STD_LOGIC_VECTOR (7 DOWNTO 0);
    RX_ENABLE   :IN  STD_LOGIC;
    RX_IN       :IN  STD_LOGIC;
    RX_BUSY1	:OUT STD_LOGIC 
);
END UART_RX_MODULE;

ARCHITECTURE BEHAVIORAL OF UART_RX_MODULE IS
    -- INTERNAL VARIABLES
	
    SIGNAL RX_REG         :STD_LOGIC_VECTOR (7 DOWNTO 0);
    SIGNAL RX_SAMPLE_CNT  :STD_LOGIC_VECTOR (9 DOWNTO 0);
    SIGNAL RX_CNT         :STD_LOGIC_VECTOR (3 DOWNTO 0);   
    SIGNAL RX_D2          :STD_LOGIC;
    SIGNAL RX_BUSY        :STD_LOGIC;

    SIGNAL OVER_SAMPLING_FACTOR_STD_LOGIC_VECTOR:STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL OVER_SAMPLING_FACTOR_STD_LOGIC_VECTOR_BY_2:STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL OVER_SAMPLING_FACTOR_BY_2:INTEGER; 
	

BEGIN

OVER_SAMPLING_FACTOR_STD_LOGIC_VECTOR<=CONV_STD_LOGIC_VECTOR(OVER_SAMPLING_FACTOR,32);
OVER_SAMPLING_FACTOR_STD_LOGIC_VECTOR_BY_2<='0'&OVER_SAMPLING_FACTOR_STD_LOGIC_VECTOR(31 DOWNTO 1);  --RIGHT SHIFT BY 1
OVER_SAMPLING_FACTOR_BY_2<=CONV_INTEGER(OVER_SAMPLING_FACTOR_STD_LOGIC_VECTOR_BY_2);


-- UART RX LOGIC
PROCESS (RXCLK, RESET) BEGIN
    IF (RESET = '0') THEN
        RX_REG        <= (OTHERS=>'0');
        RX_DATA       <= (OTHERS=>'0');
        RX_SAMPLE_CNT <= (OTHERS=>'0');
        RX_CNT        <= (OTHERS=>'0');
        RX_D2         <= '1';
        RX_BUSY       <= '0';
        RX_BUSY1       <= '0';
    ELSIF (RISING_EDGE(RXCLK)) THEN
        -- SYNCHRONIZE THE ASYNCH SIGNAL
        RX_D2 <= RX_IN;
        
        -- RECEIVE DATA ONLY WHEN RX IS ENABLED
        IF (RX_ENABLE = '1') THEN
            -- START OF FRAME DETECTED, PROCEED WITH REST OF DATA
            IF (RX_BUSY = '1') THEN
                -- LOGIC TO SAMPLE AT MIDDLE OF DATA
                IF RX_SAMPLE_CNT<=(OVER_SAMPLING_FACTOR_BY_2-2) THEN
                    RX_SAMPLE_CNT <= RX_SAMPLE_CNT + 1;
                ELSIF (RX_SAMPLE_CNT = (OVER_SAMPLING_FACTOR_BY_2-1)) THEN
                    RX_SAMPLE_CNT <= RX_SAMPLE_CNT + 1;
                    
                    IF (RX_CNT = 0) THEN
                        IF (RX_D2 = '1') THEN 
                            RX_BUSY <= '0';
                        END IF;
                        RX_CNT <= RX_CNT + 1;
                    -- START STORING THE RX DATA
                    ELSIF (RX_CNT > 0 AND RX_CNT < 9) THEN
                        RX_REG(CONV_INTEGER(RX_CNT) - 1) <= RX_D2; 
                        RX_CNT <= RX_CNT + 1;
                    ELSIF (RX_CNT = 9) THEN
                        RX_BUSY <= '0';
                        -- ULOAD THE RX DATA
                        IF (ULD_RX_DATA = '1') THEN
                            RX_DATA  <= RX_REG;
                        END IF;
                        RX_CNT <= RX_CNT + 1;
                    -- CHECK IF END OF FRAME RECEIVED CORRECTLY           
                    END IF;
					 
                ELSIF RX_SAMPLE_CNT<=(OVER_SAMPLING_FACTOR-1) THEN
                    RX_SAMPLE_CNT <= RX_SAMPLE_CNT + 1;
                ELSE
                    RX_SAMPLE_CNT <= "0000000000";
                END IF;
            ELSE
                -- CHECK IF JUST RECEIVED START OF FRAME
                IF (RX_D2 = '0') THEN
                    RX_BUSY       <= '1';						  
                    RX_SAMPLE_CNT <= "0000000001";
                    RX_CNT        <= X"0";
                END IF; 
            END IF;
        ELSE
            RX_BUSY <= '0';
        END IF;
        
        RX_BUSY1<=RX_BUSY;
        

        
    END IF;
END PROCESS;

    
  
END ARCHITECTURE;
