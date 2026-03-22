library IEEE;
use IEEE.std_logic_1164.all;

entity REGISTER_TB is
end entity;

architecture REG of REGISTER_TB is

component REG
PORT (    
	Y    : in std_logic_vector (3 downto 0);
	reset: in std_logic;
	CLK  : in std_logic;
	Q  : out std_logic_vector (3 downto 0)
);    
end component;

-- UUT signals

signal reset_TB, CLK_TB: std_logic;
signal Y_TB, Q_TB : std_logic_vector (3 downto 0);


constant CLK_PERIOD : time := 20 ns;

begin

    
    UUT: REG port map(    
                Y        => Y_TB,
                reset    => reset_TB, 
                CLK     => CLK_TB, 
                Q     => Q_TB
					 );
                
    
stimulus: process 

begin
    -- Reset no register
    reset_TB <= '1';
    CLK_TB <= '0';
    Y_TB <= "0000";
    wait for CLK_PERIOD;
    reset_TB <= '0';
    wait for CLK_PERIOD;

    -- Carrego a data no register
    Y_TB <= "1010";
    CLK_TB <= '1';
    wait for CLK_PERIOD;
    CLK_TB <= '0';
    wait for CLK_PERIOD;

    -- Carrego a data no register
    Y_TB <= "0110";
    CLK_TB <= '1';
    wait for CLK_PERIOD;
    CLK_TB <= '0';
    wait for CLK_PERIOD;

    -- Reset no register
    reset_TB <= '1';
    wait for CLK_PERIOD;
    reset_TB <= '0';
    wait for CLK_PERIOD;


    wait;
	 
end process;

end architecture;