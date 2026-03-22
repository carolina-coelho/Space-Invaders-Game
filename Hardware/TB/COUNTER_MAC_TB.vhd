library IEEE;
use IEEE.std_logic_1164.all;

entity COUNTER_MAC_TB is
end entity;

architecture COUNTER_MAC of COUNTER_MAC_TB is

component COUNTER_MAC is
port(
--Input Ports
	D     : in std_logic_vector (3 downto 0);
	CE    : in std_logic; 
	CLK   : in std_logic;
	reset : in std_logic;
--Output Ports
	Q     : out std_logic_vector (3 downto 0)
	);
end component;

-- UUT signals
signal CE_TB, CLK_TB, reset_TB : std_logic;
signal D_TB, Q_TB : std_logic_vector(3 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

UTT: COUNTER_MAC port map(

				D     => D_TB,
				CE    => CE_TB,
				CLK   => CLK_TB,
				reset => reset_TB,
				Q     => Q_TB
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

	-- Reset no COUNTER_MAC
	D_TB  <= "0000" ;
	CE_TB <= '0' ;
	reset_TB    <='0'; 
   wait for CLK_PERIOD;
	
	reset_TB    <='1'; 
   wait for CLK_PERIOD;
	reset_TB <= '0';
   wait for CLK_PERIOD;
	
	
   -- Enable count
   CE_TB <= '1';
   for i in 0 to 15 loop
       wait for CLK_PERIOD;
   end loop;
   -- Disable count
   CE_TB <= '0';
   wait for CLK_PERIOD;


   D_TB <= "1010";
   wait for CLK_PERIOD;
   D_TB <= "0101";
   wait for CLK_PERIOD;

   -- Enable count 
   CE_TB <= '1';
   for i in 0 to 15 loop
       wait for CLK_PERIOD;
   end loop;

 
wait;
end process;

end architecture;
		


	
