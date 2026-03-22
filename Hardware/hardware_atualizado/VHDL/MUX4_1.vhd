LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity MUX4_1 is
 port
	(
		A : in std_logic ;
		B : in std_logic ;
		C : in std_logic ;
		D : in std_logic ;
		S1 : in std_logic ;
		S0 : in std_logic ;
		Y : out std_logic
		);
end MUX4_1;

architecture structural of MUX4_1 is
BEGIN

Y<= NOT ((D AND S0 AND S1) OR (C AND NOT S0 AND S1) OR (B AND S0 AND NOT S1) OR (A AND NOT S0 AND NOT S1));

end structural;

