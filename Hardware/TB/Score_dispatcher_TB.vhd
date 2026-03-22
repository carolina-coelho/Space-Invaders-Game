library IEEE;
use IEEE.std_logic_1164.all;

entity Score_dispatcher_TB is
end entity;

architecture Score_dispatcher of Score_dispatcher_TB is
component Score_dispatcher

port(
--Input ports
    Dval   : in std_logic;
    Din    : in std_logic_vector (6 downto 0);
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    WrD    : out std_logic;
    Dout   : out std_logic_vector (6 downto 0);
	 done   : out std_logic
    );
end component;

-- UUT signals

signal Dval_TB, clk_TB, reset_TB, WrD_TB, done_TB: std_logic;
signal Din_TB, Dout_TB: std_logic_vector (6 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: Score_dispatcher port map(    
                    Dval    => Dval_TB,
						  Din     => Din_TB,
					     clk     => clk_TB,
                    reset   => reset_TB , 
					     WrD     => WrD_TB,
					     Dout    => Dout_TB,
						  done    => done_TB					  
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

        -- Reset no SERIAL_CO
		  Dval_TB     <= '0';
		  Din_TB      <= "0000000";
		  reset_TB    <= '1'; 
        wait for CLK_PERIOD;
		  reset_TB    <= '0'; 
        wait for CLK_PERIOD;


		  Dval_TB     <= '1';
		  Din_TB      <= "0000000";
        wait for CLK_PERIOD; 
		  
		  
		  Dval_TB     <= '1';
		  Din_TB      <= "1010010";
        wait for CLK_PERIOD;
		  
		  
		  Dval_TB     <= '0';
		  Din_TB      <= "1010010";
        wait for CLK_PERIOD;
		  
		  
		  Dval_TB     <= '1';
		  Din_TB      <= "1111111";
        wait for CLK_PERIOD;
		  
		  Dval_TB     <= '0';
		  Din_TB      <= "1111111";
        wait for CLK_PERIOD;
		 
	  
		  
    wait;
     
end process;
end architecture;
