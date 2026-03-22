library ieee;
use ieee.std_logic_1164.all;

entity SLCDC is
Port(
--Input ports
	SS   : in std_logic;
	SCLK : in std_logic;
	SDX  : in std_logic;
	reset: in std_logic;
	clk  : in std_logic;
--Output port
	WrL : out std_logic;
	Dout: out std_logic_vector(8 downto 0)
);
end SLCDC;

architecture structural of SLCDC is 

component Serial_Receiver is
Port(
--Input Ports
	SDX   : in std_logic;
	SCLK  : in std_logic;
	SS    : in std_logic;
	accept: in std_logic;
	reset : in std_logic;
	clk   : in std_logic;
--Output Ports
	D    : out std_logic_vector(8 downto 0);
	DXval: out std_logic
	);
end component;

component LCD_dispatcher is
port(
--Input ports
    Dval   : in std_logic;
    Din    : in std_logic_vector (8 downto 0);
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    Wrl    : out std_logic;
    Dout   : out std_logic_vector (8 downto 0);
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


signal sAccept: std_logic;
signal sD     : std_logic_vector (8 downto 0);
signal sDXval : std_logic;
signal sSCLK  : std_logic;
signal sSS    : std_logic;
signal sSDX   : std_logic;

begin
Flip_Flop0: FFD port map (CLK =>clk, RESET=>reset, SET=>'0', D=>SCLK, EN=>'1', Q=>sSCLK );
Flip_Flop1: FFD port map (CLK =>clk, RESET=>reset, SET=>'0', D=>SDX, EN=>'1', Q=>sSDX );
Flip_Flop2: FFD port map (CLK =>clk, RESET=>reset, SET=>'0', D=>SS, EN=>'1', Q=>sSS );
U1: 		  Serial_Receiver port map (SDX =>sSDX, SCLK=> sSCLK, SS=> sSS, accept=> sAccept, reset=> reset, D => sD, DXval=>sDXval, clk=>clk);
U2: 		  LCD_dispatcher  port map (Dval =>sDXval, Din=> sD, clk=> clk, reset=> reset, Wrl=> WrL, Dout=>Dout, done=>sAccept);

end structural;
