library ieee;
use ieee.std_logic_1164.all;

entity outputRegister is
port(
--Input port 
	D    : in std_logic_vector (3 downto 0);
	Wreg : in std_logic;
	reset: in std_logic;
--Output port
	Q  : out std_logic_vector (3 downto 0)
	);
end outputRegister;


architecture structural of outputRegister is 
component FFD is

	port(
		CLK : in std_logic;
		RESET : in STD_LOGIC;
		SET : in std_logic;
		D : IN STD_LOGIC;
		EN : IN STD_LOGIC;
		Q : out std_logic
		);
	
end component; 

begin

F3 : FFD port map (D => D(3), RESET => reset, SET => '0', CLK => Wreg,  Q => Q(3), EN => '1');
F2 : FFD port map (D => D(2), RESET => reset, SET => '0', CLK => Wreg, Q => Q(2), EN => '1');
F1 : FFD port map (D => D(1), RESET => reset, SET => '0', CLK => Wreg, Q => Q(1), EN => '1');
F0 : FFD port map (D => D(0), RESET => reset, SET => '0', CLK => Wreg, Q => Q(0), EN => '1');

end structural;