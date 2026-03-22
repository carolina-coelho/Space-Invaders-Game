library ieee;
use ieee.std_logic_1164.all;

entity keyBoardReader is
port(
--Input port
	LIN : in std_logic_vector(3 downto 0);
	kack: in std_logic;
	clk : in std_logic; 
	reset:in std_logic;
--Output
	COL : out std_logic_vector (2 downto 0);
	DVal: out std_logic;
	D   : out std_logic_vector(3 downto 0)
	);
end keyBoardReader;



architecture structural of keyBoardReader is



component keyDecode is
Port(
--Input Ports
	kack:   in std_logic;
	inBoard:in std_logic_vector(3 downto 0);
	clk   : in std_logic;
	reset: in std_logic;
--Output Ports
	kVal:     out  std_logic;
	k:        out std_logic_vector(3 downto 0);
   outBoard: out std_logic_vector (2 downto 0)
	);
end component;

component ringBuffer is
Port(
--Input ports
	D  : in std_logic_vector (3 downto 0);
	DAV: in std_logic;
	CTS: in std_logic;
	clk: in std_logic;
	reset:in std_logic;
--Output ports
	Q   : out std_logic_vector (3 downto 0);
	Wreg: out std_logic;
	DAC : out std_logic
	);
end component;

component outputBuffer is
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
end component;






signal sKVal, sDAC, sOBfree, sWreg: std_logic;
signal sK, sQ   : std_logic_vector (3 downto 0);


begin
U1: keyDecode    port map (kack => sDAC, inBoard => LIN, clk => clk, kVal=> sKVal,k => sK, outBoard=> COL, reset=>reset );
U2: ringBuffer   port map (D=>sK, DAV=>sKVal, CTS=>sOBfree, clk=>clk, reset=>reset, Q=>sQ, Wreg=>sWreg, DAC=>sDAC);
U3: outputBuffer port map (D=>sQ, load=>sWreg, ACK=>kack, clk=>clk, reset=>reset, Q=>D, OBfree=>sOBfree, Dval=>DVal);



end structural;


