library ieee;
use ieee.std_logic_1164.all;

entity MUX2_1_4bit is 
Port(
	--Input ports
	A : in std_logic_vector (3 downto 0);
	B : in std_logic_vector (3 downto 0);
	S : in std_logic;
	--Output ports
	Y : out std_logic_vector (3 downto 0)
);
end MUX2_1_4bit;

architecture structure of MUX2_1_4bit is


begin 

Y(0)<= (B(0) and S) or (not S and A(0));
Y(1)<= (B(1) and S) or (not S  and A(1));
Y(2)<= (B(2) and S) or (not S and A(2));
Y(3)<= (B(3) and S) or (not S and A(3));

end structure;
	

	
