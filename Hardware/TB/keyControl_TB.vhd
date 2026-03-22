library IEEE;
use IEEE.std_logic_1164.all;

entity keyControl_TB is
end entity;

architecture Key_Control of keyControl_TB is
component Key_Control

port(
--Input ports
    Kack   : in std_logic;
    Kpress : in std_logic;
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    Kval   : out std_logic;
    Kscan  : out std_logic
    );
end component;

-- UUT signals

signal Kack_TB, Kpress_TB, clk_TB, rst_TB, Kval_TB, Kscan_TB : std_logic;

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: Key_Control port map(    
                    Kack    => Kack_TB,
						  Kpress  => Kpress_TB,
					     clk     => clk_TB,
                    reset   => rst_TB , 
					     Kval    => Kval_TB,
					     Kscan   => Kscan_TB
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
-- Test case 1: Reset activated
        rst_TB <= '1' ;
		  Kpress_TB <= '0';
		  Kack_TB <= '0';
        wait for CLK_PERIOD;  

-- Test case 2: Release reset, no key press or acknowledgment
        rst_TB <= '0';
		  Kpress_TB <= '1';
		  Kack_TB <= '1';
        wait for CLK_PERIOD;	

-- Test case 3: Key pressed
        Kpress_TB <= '1';
        wait for CLK_PERIOD;	

-- Test case 4: Acknowledgment received
        Kack_TB <= '1';
         wait for CLK_PERIOD;  

-- Test case 5: Key released
        Kpress_TB <= '0';
        wait for CLK_PERIOD;
		  
 -- Test case 6: Warning state
        Kack_TB <= '0';
        wait for CLK_PERIOD;
		  
		  
    wait;
     
end process;
end architecture;
