library ieee;
use ieee.std_logic_1164.all;

entity keyDecode is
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
end keyDecode;

architecture structural of keyDecode is 

component CLKDIV
generic(div: natural := 10);
port(
			clk_in: in std_logic;
			clk_out: out std_logic
		 
		 );
end component;

component keyScan is
Port(
--Input Ports
	kScan : in std_logic;
	inMux : in std_logic_vector(3 downto 0);
	clk: in std_logic;
	reset: in std_logic;
--Output Ports
	outDec  : out std_logic_vector (2 downto 0);
	kPress: out std_logic;
	k: out std_logic_vector(3 downto 0)
	);
end component;

component Key_Control is
port(
--Input ports
    Kack   : in std_logic;
    Kpress : in std_logic;
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    Kval   : out std_logic;
    Kscan  : out std_logic
    );
end component;

SIGNAL sKpress: std_logic;
SIGNAL skscan: std_logic;
signal ClockOut : std_logic;


begin

U1: Key_Control port map (Kack => kack , kPress => sKpress ,clk => ClockOut,Kval => kVal, Kscan => skscan, reset=> reset );
U2: keyScan     port map (kScan => skscan, inMux => inBoard, clk => ClockOut, outDec => outBoard, kPress => sKpress, k => k , reset=> reset );
U4: CLKDIV generic map(5000) port map (clk_in => clk, clk_out => ClockOut);

end structural;