library ieee;
use ieee.std_logic_1164.all;

entity outputBuffer is
port(
--Input ports
	D   : in std_logic_vector (3 downto 0);
	load: in std_logic;
	ACK : in std_logic;
	clk :  in std_logic;
	reset: in std_logic;
--Output ports
	Q     : out std_logic_vector (3 downto 0);
	OBfree: out std_logic;
	Dval  : out std_logic
	);
end outputBuffer;

architecture structural of outputBuffer is 
component BufferControl is
port(
--Input ports
	load: in std_logic;
	ACK : in std_logic;
	clk : in std_logic;
	RESET:in std_logic;
--Output ports
	Wreg  : out std_logic;
	OBfree: out std_logic;
	Dval  : out std_logic
	);
end component;

component outputRegister is
port(
--Input port 
	D    : in std_logic_vector (3 downto 0);
	Wreg : in std_logic;
	reset: in std_logic;
--Output port
	Q  : out std_logic_vector (3 downto 0)
	);
end component;

signal sWreg: std_logic;

begin

U1: BufferControl  port map (load=>load, ACK=>ACK, clk=>clk, reset=> reset, Wreg=>sWreg, OBfree=>OBfree, Dval=> Dval);
U2: outputRegister port map (D=>D, Wreg=> sWreg, reset=> reset, Q=> Q);


end structural;