library ieee;
use ieee.std_logic_1164.all;

entity REG is
Port(
--Input Ports
	Y    : in std_logic_vector (3 downto 0);
	reset: in std_logic;
	CLK  : in std_logic;
--Output Ports
	Q  : out std_logic_vector (3 downto 0)
	);
end REG;

architecture structural of REG is 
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

F3 : FFD port map (D => Y(3), RESET => reset, SET => '0', CLK=> CLK,  Q => Q(3), EN => '1');
F2 : FFD port map (D => Y(2), RESET => reset, SET => '0', CLK => CLK, Q => Q(2), EN => '1');
F1 : FFD port map (D => Y(1), RESET => reset, SET => '0', CLK => CLK, Q => Q(1), EN => '1');
F0 : FFD port map (D => Y(0), RESET => reset, SET => '0', CLK => CLK, Q => Q(0), EN => '1');

end structural;

