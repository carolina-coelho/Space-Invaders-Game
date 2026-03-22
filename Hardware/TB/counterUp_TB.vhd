library IEEE;
use IEEE.std_logic_1164.all;

entity counterUp_TB is
end entity;

architecture counterUp of counterUp_TB is

component counterUp
PORT (
--Input Ports
    CE : in std_logic;
    CLK  : in std_logic;
    DataIn: in std_logic_vector (3 downto 0);
     reset: in std_logic;
--Output Ports
    Q  : out std_logic_vector (3 downto 0)
    );  
end component;

-- UUT signals

signal CE_TB, CLK_TB, reset_TB : std_logic;
signal Q_TB, DataIn_TB : std_logic_vector (3 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

    
    UUT: counterUp port map(    
                CE      => CE_TB,
                CLK        => CLK_TB, 
                     DataIn    => DataIn_TB,
                     reset    => reset_TB,
                Q         => Q_TB
                     );
                
clk_gen : process

begin
    CLK_TB <= '0';
    wait for MCLk_HALF_PERIOD;
    CLK_TB <= '1';
    wait for mclk_half_period;
end process;
    
stimulus: process 

begin
   
    CE_TB         <= '1'; 
     DataIn_TB    <="0000";
     reset_TB <= '1';
    wait for CLK_PERIOD;
     reset_TB <= '0';
    wait for CLK_PERIOD;
     
    CE_TB         <= '0'; 
     DataIn_TB    <="0001";
    wait for CLK_PERIOD;
    CE_TB         <= '1'; 
     wait for CLK_PERIOD;
    
     
    CE_TB         <= '0';
     DataIn_TB    <="0010";
    wait for CLK_PERIOD;
    CE_TB         <= '1';
    wait for CLK_PERIOD;
     
     reset_TB <= '1';
    wait for CLK_PERIOD;
    reset_TB <= '0';
    wait for CLK_PERIOD;

    
    wait;
     
end process;

end architecture;