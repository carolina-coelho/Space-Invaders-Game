library IEEE;
use IEEE.std_logic_1164.all;

entity outputRegister_TB is
end entity;

architecture outputRegister of outputRegister_TB is

component outputRegister 
port(
--Input port 
	D    : in std_logic_vector (3 downto 0);
	clk  : in std_logic;
	reset: in std_logic;
--Output port
	Q  : out std_logic_vector (3 downto 0)
	);
end component;

-- UUT signals

signal reset_TB, clk_TB: std_logic;
signal D_TB, Q_TB : std_logic_vector (3 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

	UUT: outputRegister port map(
						  D     => D_TB,
						  clk   => clk_TB,
					     reset => reset_TB,
						  Q     => Q_TB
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

		  reset_TB <= '1';
		  D_TB     <= "0000";		   
        wait for CLK_PERIOD;
		  reset_TB    <='0'; 
        wait for CLK_PERIOD;

		  D_TB     <= "0001";
        wait for CLK_PERIOD;

		  
		  D_TB     <= "0010";
        wait for CLK_PERIOD;
		  
		  D_TB     <= "0100";        wait for CLK_PERIOD;

		  
		  D_TB     <= "1000";
        wait for CLK_PERIOD;
		  
 wait;
     
end process;
end architecture;