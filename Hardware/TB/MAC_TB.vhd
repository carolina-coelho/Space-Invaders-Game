library IEEE;
use IEEE.std_logic_1164.all;

entity MAC_TB is
end entity;

architecture MAC of MAC_TB is

component MAC is
    port(
--Input Ports
	putget  : in std_logic;
	incPut  : in std_logic;
	incGet  : in std_logic;
	reset   : in std_logic;
	clk     : in std_logic;
--Output Ports
	full    : out std_logic;
	empty   : out std_logic;
	A       : out std_logic_vector(2 downto 0)      
	);
end component;

-- UUT signals
signal putget_TB, incPut_TB, incGet_TB, reset_TB,  clk_TB, full_TB, empty_TB : std_logic;
signal A_TB : std_logic_vector(2 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

UTT: MAC port map(

				putget   => putget_TB,
				incPut   => incPut_TB,
				incGet   => incGet_TB,
				reset    => reset_TB,
				clk      => clk_TB,
				full     => full_TB,
				empty    => empty_TB,
				A        => A_TB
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

	-- Reset no MAC_TB
	putget_TB <='0' ;
	incPut_TB <='0' ;
	incGet_TB <='0' ;
	reset_TB    <='1'; 
   wait for CLK_PERIOD;
	reset_TB    <='0'; 
   wait for CLK_PERIOD;
	
	putget_TB <='0' ;
	incPut_TB <='0' ;
	incGet_TB <='0' ;
	wait for CLK_PERIOD;
	
	putget_TB <='0' ;
	incPut_TB <='0' ;
	incGet_TB <='1' ;
	wait for CLK_PERIOD;
		

	putget_TB <='0' ;
	incPut_TB <='1' ;
	incGet_TB <='0' ;
	wait for CLK_PERIOD;

	
	putget_TB <='0' ;
	incPut_TB <='1' ;
	incGet_TB <='1' ;
	wait for CLK_PERIOD;	

	
	putget_TB <='1' ;
	incPut_TB <='0' ;
	incGet_TB <='0' ;
	wait for CLK_PERIOD;

	putget_TB <='1' ;
	incPut_TB <='0' ;
	incGet_TB <='1' ;
	wait for CLK_PERIOD;	
	
	putget_TB <='1' ;
	incPut_TB <='1' ;
	incGet_TB <='0' ;
	wait for CLK_PERIOD;	
	
	putget_TB <='1' ;
	incPut_TB <='1' ;
	incGet_TB <='1' ;
	wait for CLK_PERIOD;	
	
wait;
	
		
		
end process;

end architecture;