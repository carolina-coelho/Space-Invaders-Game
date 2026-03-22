library IEEE;
use IEEE.std_logic_1164.all;

entity decoder_TB is
end entity;

architecture decoder of decoder_TB is

component decoder
PORT (    
    S0: in std_logic;        
    S1 : in std_logic;
    out0 : out std_logic;
    out1 : out std_logic;
    out2: out std_logic;
    out3: out std_logic;
    E: in std_logic    

);    
end component;

-- UUT signals

signal S0_TB, S1_TB, out0_TB, out1_TB, out2_TB, out3_TB, E_TB : std_logic;


constant CLK_PERIOD : time := 20 ns;

begin

    
    UUT: decoder port map(    
                S0        => S0_TB,
                S1         => S1_TB, 
                out0     => out0_TB, 
                out1     => out1_TB, 
                out2    => out2_TB, 
                out3    => out3_TB, 
                E     => E_TB);
                
    
stimulus: process 
begin
    S0_TB <= '0';    
    S1_TB <= '0';
    --out0_TB  <= '0' ;
    --out1_TB  <= '0' ;
    --out2_TB  <= '0' ;
    --out3_TB  <= '0' ;
    E_TB  <= '1' ;
    wait for CLK_PERIOD;
    --out3_TB  <= '1' ; 
    --out2_TB  <= '1' ;
    --out1_TB  <= '1' ;
    wait for CLK_PERIOD;
    
    
    S0_TB <= '1';    
    S1_TB <= '0';
    --out0_TB  <= '0' ;
    --out1_TB  <= '0' ;
    --out2_TB  <= '0' ;
    --out3_TB  <= '0' ;
    E_TB  <= '1' ;
    wait for CLK_PERIOD;
    --out3_TB  <= '1' ; 
    --out2_TB  <= '1' ;
    --out0_TB  <= '1' ; 
    wait for CLK_PERIOD;
    
    S0_TB <= '0';    
    S1_TB <= '1';
    --out0_TB  <= '0' ;
    --out1_TB  <= '0' ;
    --out2_TB  <= '0' ;
    --out3_TB  <= '0' ;
    E_TB  <= '1' ;
    wait for CLK_PERIOD;
    --out3_TB  <= '1' ; 
    --out1_TB  <= '1' ;
    --out0_TB  <= '1' ;
    wait for CLK_PERIOD;
    
    S0_TB <= '1';    
    S1_TB <= '1';
    --out0_TB  <= '0' ;
    --out1_TB  <= '0' ;
    --out2_TB  <= '0' ;
    --out3_TB  <= '0' ;
    E_TB  <= '1' ;
    wait for CLK_PERIOD;
    --out2_TB  <= '1' ; 
    --out1_TB  <= '1' ;
    --out0_TB  <= '1' ; 
    wait for CLK_PERIOD;
    
    

    wait;
    
        
        
end process;

end architecture;