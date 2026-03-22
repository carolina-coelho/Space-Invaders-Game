library IEEE;
use IEEE.std_logic_1164.all;

entity outputBuffer_TB is
end entity;

architecture outputBuffer of outputBuffer_TB is

component outputBuffer 
port(
--Input ports
	D   : in std_logic_vector (3 downto 0);
	load: in std_logic;
	ACK : in std_logic;
	clk :  in std_logic;
	reset: in std_logic;
--Output ports
	Q     : out std_logic_vector (3 downto 0);
	OBfree: out std_logic;
	Dval  : out std_logic
	);
end component;

-- UUT signals

signal load_TB,ACK_TB, reset_TB, clk_TB, OBfree_TB, Dval_TB: std_logic;
signal D_TB, Q_TB : std_logic_vector (3 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

	UUT: outputBuffer port map(
						  D     => D_TB,
						  load  => load_TB,
						  ACK   => ACK_TB,
						  clk   => clk_TB,
					     reset => reset_TB,
						  Q     => Q_TB,
						  OBfree=> OBfree_TB,
						  Dval  => Dval_TB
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

		  D_TB     <= "0000";
		  load_TB  <= '0'	;
		  ACK_TB   <= '0' ; 
		  reset_TB <= '1';
        wait for CLK_PERIOD;
		  reset_TB    <='0'; 
        wait for CLK_PERIOD;
		  
		  D_TB     <= "0001";
		  load_TB  <= '1'	;
		  ACK_TB   <= '0' ;
        wait for CLK_PERIOD;
		  
		  D_TB     <= "0001";
		  load_TB  <= '1'	;
		  ACK_TB   <= '1' ;
        wait for CLK_PERIOD;
		  ACK_TB   <= '0' ;
        wait for CLK_PERIOD;
		  
		  D_TB     <= "0001";
		  load_TB  <= '1'	;
		  ACK_TB   <= '1' ;
        wait for CLK_PERIOD;
		  ACK_TB   <= '1' ;
        wait for CLK_PERIOD;
		 
		  
		  wait;
     
end process;
end architecture;