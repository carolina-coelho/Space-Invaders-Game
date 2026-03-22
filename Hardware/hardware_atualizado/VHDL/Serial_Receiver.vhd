library ieee;
use ieee.std_logic_1164.all;

entity Serial_Receiver is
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
end Serial_Receiver;

architecture structural of Serial_Receiver is 
component Serial_Control is
port(
--Input ports
  SS     : in std_logic;
  accept : in std_logic;
  pflag  : in std_logic;
  dflag  : in std_logic;
  RXerror: in std_logic;
  reset  : in std_logic;
  clk    : in std_logic;
--Output port
  WR     : out std_logic;
  init   : out std_logic;
  DXval  : out std_logic
  );
end component;

component Parity_Check is
Port(
--Input Ports
	data  : in std_logic;	
	CLK   : in std_logic;
	init  : in std_logic;
--Output Ports
	error : out std_logic
	);
end component;

component SHIFT_REG is
port
    (
	 --in
	 data: in std_logic;	
	 SCLK: in std_logic;
	 enableShift: in std_logic;
	 Reset: in std_logic;
	 --out
	 D: out std_logic_vector (8 downto 0)
	 );
end component;

component COUNTER is
Port(
--Input Ports
	PL    : in std_logic;
	CE    : in std_logic;
	SCLK  : in std_logic;
	DataIn: in std_logic_vector (3 downto 0);
	reset : in std_logic;
--Output Ports
	TC    : out std_logic;
	Q     : out std_logic_vector (3 downto 0)
	);
end component; 

component EQUAL is
Port(
--Input Ports
    TV : in std_logic_vector (3 downto 0);
    Q: in std_logic_vector (3 downto 0);
--Output Ports
    TC: out std_logic
    );
end component;


SIGNAL spflag  : std_logic;
SIGNAL sdflag  : std_logic;
SIGNAL sRXerror: std_logic;
SIGNAL sWR     : std_logic;
SIGNAL sInit   : std_logic; 
SIGNAL sQ      : std_logic_vector (3 downto 0);

begin

U1: Serial_Control port map (SS => SS, accept => accept, pflag =>spflag,dflag => sdflag, RXerror=> sRXerror, reset=> reset, clk => clk, WR => sWR, init=> sInit,DXval=> DXval);
U2: Parity_Check   port map (data=>SDX, CLK  => SCLK, init=> sInit, error => sRXerror);
U3: SHIFT_REG      port map (data=>SDX, SCLK=> SCLK, enableShift=> sWR, Reset=> reset, D=> D );
U4: COUNTER        port map (PL=>'0', CE=>'1', SCLK=> SCLK, DataIn=>"0000", reset=>sInit, Q=>sQ);
EQUAL_9 : EQUAL    port map (TV=>"1001",Q=>sQ, TC=>sdflag);
EQUAL_10: EQUAL    port map (TV=>"1010",Q=>sQ, TC=>spflag);




end structural;
