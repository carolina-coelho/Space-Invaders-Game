library ieee;
use ieee.std_logic_1164.all;

entity MAC is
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
end MAC;

architecture structural of MAC is 
component counterUp is
port(
--Input Ports
	CE : in std_logic;
	CLK  : in std_logic;
	DataIn: in std_logic_vector (3 downto 0);
	reset: in std_logic;
--Output Ports
	Q  : out std_logic_vector (3 downto 0)
	);
end component;


component OR_LABb is
 PORT(A, B: IN STD_LOGIC;
 R1 : OUT STD_LOGIC);
end component;

component COUNTER_MAC is
port(
--Input Ports
	DnU     : in std_logic;
	CE    : in std_logic; 
	CLK  : in std_logic;
	reset : in std_logic;
--Output Ports
	Q     : out std_logic_vector (3 downto 0)
	);
end component;


component MUX2_1_3bit is
port(
	--Input ports
	A : in std_logic_vector (2 downto 0);
	B : in std_logic_vector (2 downto 0);
	S : in std_logic;
	--Output ports
	Y : out std_logic_vector (2 downto 0)
);
end component;

component EQUAL is
port(
    TV : in std_logic_vector (3 downto 0);
    Q: in std_logic_vector (3 downto 0);
    TC: out std_logic
);
end component;
 

SIGNAL sQ0       		  : std_logic_vector (2 downto 0);
SIGNAL sQ1        	  : std_logic_vector (2 downto 0);
SIGNAL sQ2     		  : std_logic_vector (3 downto 0);
SIGNAL sY_MUX3			  : std_logic_vector (2 downto 0);
SIGNAL sCECounter      : std_logic;
SIGNAL sEmpty 			  : std_logic;
SIGNAL sFull   		  : std_logic;
SIGNAL nothing         : std_logic_vector (3 downto 0);
SIGNAL nott            : std_logic;
SIGNAL sIncPutOrIncGet : std_logic;


begin

sIncPutOrIncGet <= (incPut or incGet);

COUNTER_0    : counterUp    port map ( CE => incPut, CLK => clk, DataIn => nothing, reset => reset, Q(2 downto 0) => sQ0, Q(3) => nott );
COUNTER_1    : counterUp    port map ( CE => incGet, CLK => clk, DataIn => nothing, reset => reset, Q(2 downto 0) => sQ1, Q(3) => nott );
OR_COUNTER   : OR_LABb      port map ( A => incGet, B=> incPut, R1=> sCECounter );
COUNTER_2    : COUNTER_MAC  port map ( DnU => incGet, CE => sCECounter, CLK => clk, reset => reset, Q => sQ2 );
MUX_0        : MUX2_1_3bit  port map ( A =>sQ1 , B => sQ0, S => putget, Y => sY_MUX3 );
EQUAL_0      : EQUAL        port map ( TV => "0000", Q => sQ2 , TC => sEmpty );
EQUAL_1      : EQUAL        port map ( TV => "1000", Q => sQ2 , TC => sFull );
empty <= sEmpty;
full  <= sFull;
A     <= sY_MUX3;

end structural;