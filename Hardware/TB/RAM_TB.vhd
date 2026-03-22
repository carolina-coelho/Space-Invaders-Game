library ieee;
use ieee.std_logic_1164.all;

entity RAM_TB is
end entity;

architecture RAM of RAM_TB is

component RAM
port(
--Input ports
	Din: in std_logic_vector (3 downto 0);
	wr : in std_logic;
	A  : in std_logic_vector (2 downto 0);
	clk  : in std_logic;
	reset:in std_logic;
--Output ports
	Q  :out std_logic_vector (3 downto 0)
	);
end component;

-- UUT signals
signal Din_TB, Q_TB: std_logic_vector (3 downto 0);
signal wr_TB : std_logic;
signal A_TB  : std_logic_vector (2 downto 0);
signal clk_TB, reset_TB: std_logic;

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

	UUT: RAM     port map(    
                Din    => Din_TB,
					 clk    => clk_TB,
                wr     => wr_TB, 
					 A      => A_TB,
					 reset  => reset_TB,
                Q      => Q_TB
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


    Din_TB  <= "0000";
	 wr_TB   <= '0'; 
	 A_TB    <= "000";
	 reset_TB<= '1';
    wait for CLK_PERIOD;
	 reset_TB<= '0';
	 wait for CLK_PERIOD;
	 
	 Din_TB  <= "0000";
	 wr_TB   <= '1'; 
	 A_TB    <= "000";
    wait for CLK_PERIOD;
	 
	 Din_TB  <= "0001";
	 wr_TB   <= '1'; 
	 A_TB    <= "001";
    wait for CLK_PERIOD;
	 
	 Din_TB  <= "0010";
	 wr_TB   <= '0'; 
	 A_TB    <= "010";
    wait for CLK_PERIOD;

	 Din_TB  <= "0010";
	 wr_TB   <= '1'; 
	 A_TB    <= "010";
    wait for CLK_PERIOD;	 
	  
	wait;
     
end process;
end architecture;
