library IEEE;
use IEEE.std_logic_1164.all;

entity Parity_Check_TB is
end entity;


architecture Parity_Check of Parity_Check_TB is

component Parity_Check
Port(
--Input Ports
	data  : in std_logic;	
	CLK   : in std_logic;
	init  : in std_logic;
--Output Ports
	error : out std_logic
	);

end component;

-- UUT signals

signal data_TB, CLK_TB,init_TB, error_TB  : std_logic;

constant CLK_PERIOD : time := 20 ns;
constant MCLk_HALF_PERIOD: time := 10 ns;


begin

    
    UUT: Parity_Check port map(  
							data => data_TB,
							CLK  => CLK_TB,
							init => init_TB,
							error => error_TB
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
   
    data_TB    <= '0'; 
    init_TB    <= '0';
    wait for CLK_PERIOD;
	 
    data_TB    <= '1'; 
    init_TB    <= '0';
    wait for CLK_PERIOD;

    data_TB    <= '0'; 
    init_TB    <= '1';	 
    wait for CLK_PERIOD;
	 
	 data_TB    <= '1'; 
    init_TB    <= '1';
    wait for CLK_PERIOD;   

    wait;
     
end process;

end architecture;
