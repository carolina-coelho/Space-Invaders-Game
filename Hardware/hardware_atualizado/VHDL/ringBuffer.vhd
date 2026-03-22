library ieee;
use ieee.std_logic_1164.all;

entity ringBuffer is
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
end ringBuffer;





architecture structural of ringBuffer is

component Ring_Buffer_Control is
port(
--Input ports
  DAV   : in std_logic;
  CTS   : in std_logic;
  full  : in std_logic;
  empty : in std_logic;
  reset : in std_logic;
  clk   : in std_logic;
--Output port
  Wr    : out std_logic;
  selPG : out std_logic;
  Wreg  : out std_logic;
  DAC   : out std_logic;
  incPut: out std_logic;
  incGet: out std_logic
  );
end component;

component MAC is
Port(
--Input Ports
	putget  : in std_logic;
	incPut  : in std_logic;
	incGet  : in std_logic;
	reset   : in std_logic;
	clk     : in std_logic;
--Output Ports
	full    : out std_logic;
	empty   : out std_logic;
	A       : out std_logic_vector(2 downto 0)      
	);
end component;

component RAM is
	generic(
		ADDRESS_WIDTH : natural := 3;
		DATA_WIDTH : natural := 4
	);
	port(
		address : in std_logic_vector(ADDRESS_WIDTH - 1 downto 0);
		wr: in std_logic;
		din: in std_logic_vector(DATA_WIDTH - 1 downto 0);
		dout: out std_logic_vector(DATA_WIDTH - 1 downto 0)
	);
end component;





signal sFull, sEmpty, sWr, sSelPG, sIncPut, sIncGet: std_logic;
signal sA: std_logic_vector (2 downto 0);

begin
U1: Ring_Buffer_Control port map (DAV=>DAV, CTS=>CTS, full=>sFull, empty=>sEmpty, clk=>clk, reset=>reset, Wr=>sWr, selPG=>sSelPG, incPut=>sIncPut, incGet=>sIncGet, Wreg=>Wreg, DAC=>DAC);
U2: MAC                 port map (putget=>sSelPG, incPut=>sIncPut, incGet=>sIncGet, clk=>clk, reset=>reset, full=>sFull, empty=>sEmpty, A=>sA);
U3: RAM                 port map (din=>D, wr=>sWr, address=>sA, dout=>Q);

end structural;