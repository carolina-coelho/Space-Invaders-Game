library IEEE;
use IEEE.std_logic_1164.all;

entity SLCDC_TB is
end entity;

architecture SLCDC of SLCDC_TB is

component SLCDC is
Port(
--Input ports
	SS   : in std_logic;
	SCLK : in std_logic;
	SDX  : in std_logic;
	reset: in std_logic;
	clk  : in std_logic;
--Output port
	WrL : out std_logic;
	Dout: out std_logic_vector(8 downto 0)
);
end component;

-- UUT signals
signal SS_TB, SCLK_TB, SDX_TB, reset_TB,  WrL_TB, clk_TB : std_logic;
signal Dout_TB: std_logic_vector(8 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

UTT: SLCDC port map(

				SS   => SS_TB,
				SCLK    => SCLK_TB,
				SDX    => SDX_TB,
				reset  => reset_TB,
				WrL    => WrL_TB,
				Dout   => Dout_TB,
				clk    => clk_TB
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
-- Reset no LCD_dispatcher
	SS_TB <= '0';
	SDX_TB <= '0';
	reset_TB    <='1'; 
	SCLK_TB <= '0';
   wait for CLK_PERIOD;
	reset_TB    <='0'; 
   wait for CLK_PERIOD;
		

	SS_TB <= '0';
	SDX_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;

	
	SS_TB <= '0';
	SDX_TB <= '0';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;	

	
	SS_TB <= '0';--só ativa no fim da trama / ultimo bit
	SDX_TB <='1';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;	
	
	SS_TB <= '0';
	SDX_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;

	SS_TB <= '0';
	SDX_TB <= '0';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;
	
	SS_TB <= '0';
	SDX_TB <= '0';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;
	
	SS_TB <= '0';
	SDX_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;
	
	SS_TB <= '0';
	SDX_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;
	
	SS_TB <= '1';
	SDX_TB <= '0';
	wait for CLK_PERIOD;
	SCLK_TB <= '1';
	wait for CLK_PERIOD;
	SCLK_TB <= '0';
	wait for CLK_PERIOD;
	



wait;
	
		
		
end process;

end architecture;
