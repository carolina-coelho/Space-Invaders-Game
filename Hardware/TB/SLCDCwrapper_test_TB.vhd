library IEEE;
use IEEE.std_logic_1164.all;

entity SLCDCwrapper_test_TB is
end entity;

architecture SLCDCwrapper_test of SLCDCwrapper_test_TB is

component SLCDCwrapper_test is
	port(
--Input Ports
	inputPortT  : in std_logic_vector (7 DOWNTO 0);
	resetT      : in std_logic;
	CLK         : in std_logic;
	acceptT     : in std_logic;
--Output Ports
	DXvalT      : out std_logic;
	DT          : out std_logic_vector (8 downto 0)
	);
end component;
	
	
-- UUT signals
signal resetT_TB, CLK_TB, acceptT_TB, DXvalT_TB : std_logic;
signal DT_TB : std_logic_vector (8 downto 0);
signal inputPortT_TB  : std_logic_vector (7 downto 0);
	
constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;
	
begin	

	UTT: SLCDCwrapper_test port map(
		inputPortT  => inputPortT_TB,
		resetT      => resetT_TB,
		CLK         => CLK_TB,
		acceptT     => acceptT_TB,
		DXvalT      => DXvalT_TB,
		DT          => DT_TB
		);
		
	clk_gen : process


begin
    CLK_TB <= '0';
    wait for MCLk_HALF_PERIOD;
    CLK_TB <= '1';
    wait for MCLk_HALF_PERIOD;
end process;	
				
stimulus: process 
begin

	inputPortT_TB <= "000000000";
	acceptT_TB    <= '0';	
	resetT_TB     <= '0';
	wait for CLK_PERIOD;
	resetT_TB     <= '1';
	wait for CLK_PERIOD;
	
	inputPortT_TB <= "100000000";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;
	
	
	inputPortT_TB <= "110000000";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;
	
	
	inputPortT_TB <= "111000000";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;
	
	inputPortT_TB <= "111100000";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;

	inputPortT_TB <= "111110000";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;
	
	inputPortT_TB <= "111111000";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;

	inputPortT_TB <= "111111100";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;	

	inputPortT_TB <= "111111110";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;	
	
	inputPortT_TB <= "111111111";
	acceptT_TB    <= '0';	
	wait for CLK_PERIOD;	
	
wait;
		
end process;

end architecture;				
