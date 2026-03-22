library IEEE;
use IEEE.std_logic_1164.all;

entity keyBoardReader_TB is
end entity;

architecture keyBoardReader of keyBoardReader_TB is
component keyBoardReader
port(
--Input port
	LIN : in std_logic_vector(3 downto 0);
	kack: in std_logic;
	clk : in std_logic; 
	reset:in std_logic;
--Output
	COL : out std_logic_vector (2 downto 0);
	DVal: out std_logic;
	D   : out std_logic_vector(3 downto 0)
	);
end component;

-- UUT signals

signal kack_TB, clk_TB, DVal_TB, reset_TB : std_logic;
signal LIN_TB, D_TB : std_logic_vector (3 downto 0);
signal COL_TB : std_logic_vector (2 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: keyBoardReader port map(    
                    LIN    => LIN_TB,
						  reset => reset_TB,
						  kack  => kack_TB,
					     clk     => clk_TB,
                    COL   => COL_TB, 
					     DVal    => DVal_TB,
					     D   => D_TB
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
-- RESET_Key_Board_Reader		 
        LIN_TB <= "1111" ;
		  kack_TB <= '0';
		  reset_TB <= '1';
        wait for CLK_PERIOD;
		  reset_TB <= '0';
		  wait for CLK_PERIOD;

-- ENTREGA_1		  
        LIN_TB <= "1101" ;
		  kack_TB <= '0';
        wait for CLK_PERIOD*15; 

		
--ATIVAR o sQ
	     LIN_TB <= "1111" ;
		  kack_TB <= '1';
        wait for CLK_PERIOD*25;
		  
-- ENTREGA_1		  
        LIN_TB <= "0101" ;
		  kack_TB <= '0';
        wait for CLK_PERIOD*15;
		  
--ATIVAR o sQ
	     LIN_TB <= "1111" ;
		  kack_TB <= '1';
        wait for CLK_PERIOD*25; 		  
		
    wait;
     
end process;
end architecture;
