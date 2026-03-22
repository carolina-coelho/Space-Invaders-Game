library ieee;
use ieee.std_logic_1164.all;

entity COUNTER is
Port(
--Input Ports
	PL    : in std_logic;
	CE    : in std_logic; --clear
	SCLK  : in std_logic;
	DataIn: in std_logic_vector (3 downto 0);
	reset : in std_logic;
--Output Ports
	TC    : out std_logic; --terminal count
	Q     : out std_logic_vector (3 downto 0)
	);
end COUNTER;	

architecture structural of COUNTER is 

component adder4bits is
port(
--Input ports
  A: in std_logic_vector (3 downto 0);
  B: in std_logic_vector (3 downto 0);
  Ci: in std_logic;
--Output port
  S : out std_logic_vector (3 downto 0);
  Co: out std_logic
  );
end component;

component MUX2_1_4bit is
Port(
	--Input ports
	A : in std_logic_vector (3 downto 0);
	B : in std_logic_vector (3 downto 0);
	S : in std_logic;
	--Output ports
	Y : out std_logic_vector (3 downto 0)
);
end component;

component REG is
Port(
--Input Ports
	Y    : in std_logic_vector (3 downto 0);
	reset: in std_logic;
	CLK  : in std_logic;
--Output Ports
	Q  : out std_logic_vector (3 downto 0)
	);
end component;

SIGNAL sADDER: std_logic_vector (3 downto 0);
SIGNAL sMUX  : std_logic_vector (3 downto 0);
SIGNAL sQ    : std_logic_vector (3 downto 0);
SIGNAL sPL   : std_logic;

begin
U1: adder4bits  port map (A => sQ         ,B(3 downto 1) => "000", B(0) => CE, S=> sADDER, Ci => '0');
U2: MUX2_1_4bit port map (A => sADDER, B => DataIn, S => PL, Y => sMUX  );
U3: REG         port map (Y=> sMUX  , CLK => SCLK     , reset => reset   , Q =>  sQ   );
Q  <= sQ;
TC <=sPL;

end structural;