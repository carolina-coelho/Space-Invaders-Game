library IEEE;
use IEEE.std_logic_1164.all;

entity MUX4_1_tb is
end entity;

architecture MUX4_1_tb_arch of MUX4_1_tb is

component MUX4_1
port
	(
		A : in std_logic ;
		B : in std_logic ;
		C : in std_logic ;
		D : in std_logic ;
		S1 : in std_logic ;
		S0 : in std_logic ;
		Y : out std_logic
		);
end component;

-- UUT signals

signal A_TB, B_TB, C_TB, D_TB, S1_TB, S0_TB, Y_TB : std_logic;


constant CLK_PERIOD : time := 20 ns;

begin

	
	UUT: MUX4_1 port map(	
				A		=> A_TB,
				B	 	=> B_TB, 
				C 		=> C_TB, 
				D 		=> D_TB, 
				S1		=> S1_TB, 
				S0 	=> S0_TB, 
				Y 		=> Y_TB);
	
stimulus: process 
begin

	S0_TB <= '0';	
	S1_TB <= '0';
	A_TB  <= '0' ;
	B_TB  <= '0' ;
	C_TB  <= '0' ;
	D_TB  <= '0' ;
	wait for CLK_PERIOD;
	A_TB  <= '1' ;
	wait for CLK_PERIOD;

	
	S0_TB <= '1';	
	S1_TB <= '0';
	A_TB  <= '0' ;
	B_TB  <= '0' ;
	C_TB  <= '0' ;
	D_TB  <= '0' ;
	wait for CLK_PERIOD;
	B_TB  <= '1' ;
	wait for CLK_PERIOD;

	S0_TB <= '0';	
	S1_TB <= '1';
	A_TB  <= '0' ;
	B_TB  <= '0' ;
	C_TB  <= '0' ;
	D_TB  <= '0' ;
	wait for CLK_PERIOD;
	C_TB  <= '1' ;
	wait for CLK_PERIOD;
	
	S0_TB <= '1';	
	S1_TB <= '1';
	A_TB  <= '0' ;
	B_TB  <= '0' ;
	C_TB  <= '0' ;
	D_TB  <= '0' ;
	wait for CLK_PERIOD;
	D_TB  <= '1' ;
	wait for CLK_PERIOD;

	wait;
	
		
		
end process;

end architecture;







