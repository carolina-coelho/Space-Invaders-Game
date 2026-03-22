library IEEE;
use IEEE.std_logic_1164.all;

entity keyScan_TB is
end entity;

architecture keyScan of keyScan_TB is

component keyScan
PORT (
--Input Ports
	kScan : in std_logic;
	inMux : in std_logic_vector(3 downto 0);
	clk: in std_logic;
--Output Ports
	outDec  : out std_logic_vector (2 downto 0);
	kPress: out std_logic;
	k: out std_logic_vector(3 downto 0)
	);
end component;

-- UUT signals

signal kScan_TB, clk_TB: std_logic;
signal inMux_TB : std_logic_vector (3 downto 0);
signal outDec_TB: std_logic_vector (2 downto 0);
signal kPress_TB: std_logic;
signal k_TB     : std_logic_vector (3 downto 0);


constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

	UUT: keyScan port map(    
                kScan    => kScan_TB,
					 clk      => clk_TB,
                inMux    => inMux_TB, 
					 outDec   => outDec_TB,
					 kPress   => kPress_TB,
                k        => k_TB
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

    kScan_TB <= '0';
	 inMux_TB <= "0000"; 
    wait for CLK_PERIOD;
	 
	 kScan_TB <= '0';
	 inMux_TB <= "0001"; 
    wait for CLK_PERIOD;

	 
	 kScan_TB <= '1';
	 inMux_TB <= "0010"; 
	 wait for CLK_PERIOD;

	 
	 kScan_TB <= '1';
	 inMux_TB <= "0011"; 
    wait for CLK_PERIOD;            

	 
	wait;
     
end process;
end architecture;