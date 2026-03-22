library ieee;
use ieee.std_logic_1164.all;

entity spaceInvaders2 is
Port(
--Input port
	LIN:  in std_logic_vector(3 downto 0);
	clk:  in std_logic;
	reset:in std_logic;
	set:  in std_logic;
	coin: in std_logic;
	manutencao: in std_logic;
--Output port
	accept : out std_logic;
	COL: out std_logic_vector (2 downto 0);
	E  : out std_logic;
	RS : out std_logic;
	D     : out std_logic_vector(7 downto 0);
	HEX0	: out std_logic_vector(7 downto 0);
   HEX1	: out std_logic_vector(7 downto 0);
	HEX2	: out std_logic_vector(7 downto 0);
	HEX3	: out std_logic_vector(7 downto 0);
	HEX4	: out std_logic_vector(7 downto 0);
	HEX5	: out std_logic_vector(7 downto 0)
	);
end spaceInvaders2;



architecture structural of spaceInvaders2 is

component keyBoardReader is
port(
--Input port
	LIN : in std_logic_vector(3 downto 0);
	kack: in std_logic;
	clk : in std_logic; 
--Output
	COL : out std_logic_vector (2 downto 0);
	DVal: out std_logic;
	D   : out std_logic_vector(3 downto 0);
	reset:in std_logic
	);
end component;


component UsbPort is
	PORT
	(
		inputPort:    IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
		outputPort :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0)
	);
end component;


component SLCDC is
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
end component;

component SSC is
Port(
--Input ports
	SS   : in std_logic;
	SCLK : in std_logic;
	SDX  : in std_logic;
	reset: in std_logic;
	clk  : in std_logic;
--Output port
	 WrD    : out std_logic;
    Dout   : out std_logic_vector (6 downto 0)
	);
end component;

component scoreDisplay is
port(	
--Input ports
		set	: in std_logic;
		cmd	: in std_logic_vector(2 downto 0);
		data	: in std_logic_vector(3 downto 0);
--Output port
		HEX0	: out std_logic_vector(7 downto 0);
		HEX1	: out std_logic_vector(7 downto 0);
		HEX2	: out std_logic_vector(7 downto 0);
		HEX3	: out std_logic_vector(7 downto 0);
		HEX4	: out std_logic_vector(7 downto 0);
		HEX5	: out std_logic_vector(7 downto 0)
		);
		
end component;



signal sDval, sLCDSel, sSCsel , sSClk, sSDx, sWrD, sKack: std_logic;
signal sD   : std_logic_vector (3 downto 0);
signal sDout: std_logic_vector (6 downto 0);
signal sCmd : std_logic_vector (2 downto 0);
signal sData: std_logic_vector (3 downto 0);
signal sNothing: std_logic;
signal sNothing2 : std_logic;

begin 
U1: keyBoardReader port map (LIN=>LIN, kack=>sKack, clk=>clk, COL=>COL, DVal=>sDval, D=>sD,reset=>reset);
U2: UsbPort        port map (inputPort(6)=>coin, inputPort(7)=>manutencao,inputPort(4)=>sDval, inputPort(3 downto 0)=>sD, inputPort(5)=> '0', outputPort(0)=> sLCDSel, outputPort(1)=>sSCsel, outputPort(4)=>sSClk, outputPort(3)=> sSDx, outputPort(7)=>sKack, outputPort (5)=> sNothing, outputPort (6)=> accept, outputPort(2) => sNothing2);
U3: SLCDC          port map (SS=>sLCDSel, SCLK=>sSClk, SDX=>sSDx, reset=>reset, clk=>clk, WrL=> E, Dout(0)=>RS, Dout(8 downto 1)=>D);
U4: SSC            port map (SS=>sSCsel, SCLK=>sSClk, SDX=>sSDx,  clk=>clk, reset=>reset, WrD=>sWrD, Dout(2 downto 0)=>sCmd, Dout(6 downto 3)=>sData);
U5: scoreDisplay   port map (set=>sWrD , cmd=>sCmd, data=>sData, HEX0=>HEX0, HEX1=>HEX1, HEX2=>HEX2, HEX3=>HEX3, HEX4=>HEX4, HEX5=>HEX5);

end structural;
