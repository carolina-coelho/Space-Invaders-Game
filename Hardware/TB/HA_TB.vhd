library IEEE;
use IEEE.std_logic_1164.all;

entity HA_TB is

end entity;


architecture HA of HA_TB is



component HA

PORT (
		A: in std_logic;
		B: in std_logic;
		S: out std_logic;
		Co: out std_logic
		);    
end component;


-- UUT signals


signal A_TB, B_TB, S_TB, Co_TB : std_logic;


constant CLK_PERIOD : time := 20 ns;


begin

    
    UUT: HA port map( 
						A => A_TB,
						B => B_TB,
						S => S_TB,
						Co => Co_TB
						);
						
						
stimulus: process 
begin

	A_TB <= '0'; 
	B_TB <= '0'; 
	
	wait for CLK_PERIOD;
	
	wait for CLK_PERIOD;
	
	A_TB <= '1'; 
	B_TB <= '0'; 
	
	wait for CLK_PERIOD;
	
	wait for CLK_PERIOD;
	A_TB <= '0'; 
	B_TB <= '1'; 
	
	wait for CLK_PERIOD;
	
	wait for CLK_PERIOD;
	A_TB <= '1'; 
	B_TB <= '1'; 
	
	wait for CLK_PERIOD;
	
	wait for CLK_PERIOD;
	
	wait;
    
        
        
end process;

end architecture;
	