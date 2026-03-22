library IEEE;
use IEEE.std_logic_1164.all;

entity BufferControl_TB is
end entity;

architecture BufferControl of BufferControl_TB is
component BufferControl

port(
--Input ports
	load: in std_logic;
	ACK : in std_logic;
	clk : in std_logic;
	RESET:in std_logic;
--Output ports
	Wreg  : out std_logic;
	OBfree: out std_logic;
	Dval  : out std_logic
	);
end component;

-- UUT signals

signal load_TB, ACK_TB, clk_TB, RESET_TB, Wreg_TB, OBfree_TB, Dval_TB: std_logic;

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: BufferControl port map(    
                    load    => load_TB,
						  ACK     => ACK_TB,
					     clk     => clk_TB,
                    RESET   => RESET_TB , 
					     Wreg    => Wreg_TB,
					     OBfree  => OBfree_TB,
						  Dval    => Dval_TB
					     );
						  
clk_gen : process
begin
    clk_TB <= '0';
    wait for MCLk_HALF_PERIOD;
    clk_TB <= '1';
    wait for MCLk_HALF_PERIOD;
end process;		
					
					
stimulus: process 


begin

--Reset_Buffer_Control
		  load_TB  <= '0';
		  ACK_TB   <= '0';
		  RESET_TB <= '1' ;
        wait for CLK_PERIOD;  
		  RESET_TB <= '0';
		  wait for CLK_PERIOD;
		  
--Estado_Start		  
		  load_TB  <= '0';
        wait for CLK_PERIOD;  
		  
--Estado_Cofirmações  
		  load_TB  <= '1';	
        wait for CLK_PERIOD; --STATE_wreg (Wreg==1)
		  wait for CLK_PERIOD; --STATE_Dval (Dval==1)
		  ACK_TB   <= '0';
        wait for CLK_PERIOD; --STATE_Dval (Dval==1)
		  ACK_TB   <= '1';	
        wait for CLK_PERIOD; --STATE_Validation
		  ACK_TB   <= '0';
		  wait for CLK_PERIOD; --STATE_Validation	
		  ACK_TB   <= '1';
		  wait for CLK_PERIOD; --STATE_Start
		 
--Estado_Seguido
		  load_TB   <= '1';
		  wait for CLK_PERIOD; --STATE_wreg (Wreg==1)
		  wait for CLK_PERIOD; --STATE_Dval (Dval==1)
		  ACK_TB   <= '1';	
        wait for CLK_PERIOD; --STATE_Validation 
		  ACK_TB   <= '1';	
		  wait for CLK_PERIOD; --STATE_Start
		  
    wait;
     
end process;
end architecture;
 