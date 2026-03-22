library IEEE;
use IEEE.std_logic_1164.all;

entity SLCDCtest_TB is
end entity;

architecture SLCDCtest of SLCDCtest_TB is

component SLCDCtest is
	port(
--Input Ports
	LCDset  : in std_logic;	
	SCLK   : in std_logic;
	SDX  : in std_logic;
	reset: in std_logic;
	accept: in std_logic;
--Output Ports
	DXval : out std_logic;
	D : out std_logic_vector (8 downto 0)
	);
	end component;
	
	
	-- UUT signals
	signal LCDset_TB, SCLK_TB, SDX_TB, reset_TB, accept_TB, DXval_TB : std_logic;
	signal D_TB : std_logic_vector (8 downto 0);
	
	constant MCLk_HALF_PERIOD: time := 10 ns;
	constant CLK_PERIOD : time := 20 ns;
	
begin	

	UTT: SLCDCtest port map(
		LCDset  => LCDset_TB,
		SCLK    => SCLK_TB,
		SDX     => SDX_TB,
		reset   => reset_TB,
		accept  => accept_TB,
		DXval   => DXval_TB,
		D       => D_TB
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

	LCDset_TB <= '0';
	SDX_TB    <= '0';
	accept_TB <= '0';	
	reset_TB  <= '0';
	wait for CLK_PERIOD;
	reset_TB  <= '1';
	wait for CLK_PERIOD;
	
	LCDset_TB <= '0';
	SDX_TB    <= '1';
	accept_TB <= '0';	
	wait for CLK_PERIOD;
	
	LCDset_TB <= '0';
	SDX_TB    <= '1';
	accept_TB <= '1';	
	wait for CLK_PERIOD;
	
	LCDset_TB <= '1';
	SDX_TB    <= '1';
	accept_TB <= '1';	
	wait for CLK_PERIOD;

	

wait;
		
end process;

end architecture;				
