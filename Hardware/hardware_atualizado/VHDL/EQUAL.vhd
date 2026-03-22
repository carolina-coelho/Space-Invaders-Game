LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity EQUAL is
    port
    (
    TV : in std_logic_vector (3 downto 0);
    Q: in std_logic_vector (3 downto 0);
    TC: out std_logic
    );
end EQUAL;

architecture structural of EQUAL is
begin

TC<= (Q(0) xnor TV(0)) and (Q(1) xnor TV(1)) and (Q(2) xnor TV(2)) and (Q(3) xnor TV(3));

end structural;