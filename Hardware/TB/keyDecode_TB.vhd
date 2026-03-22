library IEEE;
use IEEE.std_logic_1164.all;

entity keyDecode_TB is
end entity;

architecture keyDecode of keyDecode_TB is

component keyDecode
PORT (
--Input Ports
    kack: in std_logic;
    inBoard: in std_logic_vector(3 downto 0);
    clk   : in std_logic;
	 reset: in std_logic;
--Output Ports
    kVal: out std_logic;
    k:    out std_logic_vector(3 downto 0);
    outBoard: out std_logic_vector (2 downto 0)
    );  
end component;

-- UUT signals

signal kack_TB, clk_TB, kVal_TB, reset_TB  : std_logic;
signal inBoard_TB, k_TB : std_logic_vector (3 downto 0);
signal outBoard_TB : std_logic_vector (2 downto 0);


constant CLK_PERIOD : time := 20 ns;

begin

    
    UUT: keyDecode port map(    
                kack           => kack_TB,
                inBoard       => inBoard_TB, 
                clk         => clk_TB,
					 reset=> reset_TB,
                     kVal            => kVal_TB,
                     k                => k_TB,
                     outBoard    => outBoard_TB
                     );
                
    
stimulus: process 

begin
   
	reset_TB <= '1';
    kack_TB     <= '0'; 
     inBoard_TB <= "0000";
    clk_TB       <= '0';
    wait for CLK_PERIOD;
	 reset_TB <= '0';
	 wait for CLK_PERIOD;
     
    kack_TB     <= '1'; 
     inBoard_TB <= "0001";
    clk_TB       <= '1';
    wait for CLK_PERIOD;
     clk_TB       <= '0';
     wait for CLK_PERIOD;
     
     kack_TB     <= '0'; 
     inBoard_TB <= "0010";
    clk_TB       <= '1';
    wait for CLK_PERIOD;
     clk_TB       <= '0';
     wait for CLK_PERIOD;
    
     
    kack_TB     <= '1'; 
     inBoard_TB <= "0011";
    clk_TB       <= '1';
    wait for CLK_PERIOD;
     clk_TB       <= '0';
     wait for CLK_PERIOD;
        

    wait;
     
end process;

end architecture;