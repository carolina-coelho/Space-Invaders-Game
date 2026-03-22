library ieee;
use ieee.std_logic_1164.all;

entity SSC is
Port(
--Input ports
	SS   : in std_logic;
	SCLK : in std_logic;
	SDX  : in std_logic;
	reset: in std_logic;
	clk  : in std_logic;
--Output port
	WrD : out std_logic;
	Dout: out std_logic_vector(6 downto 0)
);
end SSc;

architecture structural of SSC is 

component Serial_ReceiverSSC is
Port(
--Input Ports
	SDX   : in std_logic;
	SCLK  : in std_logic;
	SS    : in std_logic;
	accept: in std_logic;
	reset : in std_logic;
	clk   : in std_logic;
--Output Ports
	D    : out std_logic_vector(6 downto 0);
	DXval: out std_logic
	);
end component;

component Score_dispatcher is
port(
--Input ports
    Dval   : in std_logic;
    Din    : in std_logic_vector (6 downto 0);
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    WrD    : out std_logic;
    Dout   : out std_logic_vector (6 downto 0);
	 done   : out std_logic
    );
end component;

component FFD is
port(	CLK : in std_logic;
		RESET : in STD_LOGIC;
		SET : in std_logic;
		D : IN STD_LOGIC;
		EN : IN STD_LOGIC;
		Q : out std_logic
		);
end component;

SIGNAL sDone : std_logic;
SIGNAL sD    : std_logic_vector (6 downto 0);
SIGNAL sDXVal: std_logic;
signal sSCLK  : std_logic;
signal sSS    : std_logic;
signal sSDX   : std_logic;

begin 
Flip_Flop0: FFD port map (CLK =>clk, RESET=>reset, SET=>'0', D=>SCLK, EN=>'1', Q=>sSCLK );
Flip_Flop1: FFD port map (CLK =>clk, RESET=>reset, SET=>'0', D=>SDX, EN=>'1', Q=>sSDX );
Flip_Flop2: FFD port map (CLK =>clk, RESET=>reset, SET=>'0', D=>SS, EN=>'1', Q=>sSS );
U1: Serial_ReceiverSSC  port map (SDX=>sSDX, SCLK=>sSCLK, SS=>sSS, accept=>sDone, reset=>reset, clk=>clk, D=>sD, DXval=>sDXVal);
U2: Score_dispatcher port map (Dval=>sDXVal, Din=>sD,clk=>clk, reset=> reset, WrD => WrD, Dout=>Dout, done=> sDone);

end structural;