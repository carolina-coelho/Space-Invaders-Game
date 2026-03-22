LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity decoder IS
PORT (    
    S0: in std_logic;        
    S1 : in std_logic;
    out0 : out std_logic;
    out1 : out std_logic;
    out2: out std_logic;
    out3: out std_logic;
    E: in std_logic

);        
END decoder;

architecture structural of decoder is
BEGIN

out0 <= not(not S0 and not S1) and E;

out1 <= not(S0 and not S1) and E;

out2 <= not(not S0 and S1) and E;

out3 <= not(S0 and S1) and E;


end structural;