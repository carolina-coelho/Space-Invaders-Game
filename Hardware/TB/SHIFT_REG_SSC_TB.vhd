library IEEE;
use IEEE.std_logic_1164.all;

entity SHIFT_REG_SSC_TB is
end entity;

architecture SHIFT_REG_SSC of SHIFT_REG_SSC_TB is
component SHIFT_REG_SSC

port(
	 --in
	 data: in std_logic;	
	 SCLK: in std_logic;
	 enableShift: in std_logic;
	 Reset: in std_logic;
	 --out
	 D: out std_logic_vector (6 downto 0)
	 );
end component;

-- UUT signals

signal data_TB, SCLK_TB, enableShift_TB, Reset_TB: std_logic;
signal D_TB: std_logic_vector (6 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: SHIFT_REG_SSC port map(    
                    data         => data_TB,
						  SCLK         => SCLK_TB,
					     enableShift  => enableShift_TB,
                    Reset        => Reset_TB , 
					     D            => D_TB					  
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

        -- Reset no SERIAL_CO
		  data_TB         <= '0';
		  enableShift_TB  <= '0';
		  Reset_TB        <= '1'; 
        wait for CLK_PERIOD;
		  Reset_TB        <= '0'; 
        wait for CLK_PERIOD;


		  data_TB         <= '1';
		  enableShift_TB  <= '0';
        wait for CLK_PERIOD; 
		  
		  
		  data_TB         <= '0';
		  enableShift_TB  <= '1';
        wait for CLK_PERIOD;
		  
		  
		  data_TB         <= '1';
		  enableShift_TB  <= '1';
        wait for CLK_PERIOD;
		  

	  
		  
    wait;
     
end process;
end architecture;
