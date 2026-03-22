library IEEE;
use IEEE.std_logic_1164.all;

entity COUNTER_TB is
end entity;

architecture COUNTER of COUNTER_TB is

component COUNTER is
	port(
--Input Ports
	PL    : in std_logic;
	CE    : in std_logic;
	SCLK  : in std_logic;
	DataIn: in std_logic_vector (3 downto 0);
	reset : in std_logic;
--Output Ports
	TC    : out std_logic;
	Q     : out std_logic_vector (3 downto 0)
);
end component;
	
	
-- UUT signals
signal PL_TB, CE_TB, SCLK_TB, TC_TB, reset_TB : std_logic;
signal DataIn_TB, Q_TB : std_logic_vector (3 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;
	
begin	

UTT: COUNTER port map(
		PL      => PL_TB,
		CE      => CE_TB,
		SCLK    => SCLK_TB,
		DataIn  => DataIn_TB,
		reset   => reset_TB,
		TC      => TC_TB,
		Q       => Q_TB
	);
		
clk_gen : process


begin
    SCLK_TB <= '0';
    wait for MCLk_HALF_PERIOD;
    SCLK_TB <= '1';
    wait for MCLk_HALF_PERIOD;
end process;	
				
stimulus: process 
begin

	DataIn_TB <= "0000";
	PL_TB     <= '0';
	CE_TB     <= '0';
	reset_TB  <= '0';
	wait for CLK_PERIOD;
	reset_TB  <= '1';
	wait for CLK_PERIOD;
	
	
	DataIn_TB <= "0001";
	PL_TB     <= '0';
	CE_TB     <= '1';
	wait for CLK_PERIOD;
	
	
	DataIn_TB <= "0010";
	PL_TB     <= '1';
	CE_TB     <= '0';
	wait for CLK_PERIOD;
	
	
	DataIn_TB <= "0011";
	PL_TB     <= '1';
	CE_TB     <= '1';
	wait for CLK_PERIOD;
	
	
	

wait;
		
end process;

end architecture;				
