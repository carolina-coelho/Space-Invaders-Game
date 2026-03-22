library ieee;
use ieee.std_logic_1164.all;

entity COUNTER_MAC is
Port(
--Input Ports
	DnU   : in std_logic;
	CE    : in std_logic; 
	CLK   : in std_logic;
	reset : in std_logic;
--Output Ports
	Q     : out std_logic_vector (3 downto 0)
	);
end COUNTER_MAC;	

architecture structural of COUNTER_MAC is 

component ADDERSubtractor is
port (
--Input Port
    A : in std_logic_vector (3 downto 0);
    B : in std_logic_vector (3 downto 0);
    CBi  : in std_logic;
    OPau : in std_logic;
--Output Port
    R :  out std_logic_vector (3 downto 0);
    Co : out std_logic;
    B3 : out std_logic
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

SIGNAL sAdderOut: std_logic_vector (3 downto 0);
SIGNAL sQ:        std_logic_vector (3 downto 0);

begin
U1: ADDERSubtractor  port map (b=> sQ , A(0)=> CE, A(3 downto 1)=> "000",  CBi=>'0', OPau=> DnU, R=>sAdderOut);
U2: REG              port map (Y=> sAdderOut  , CLK => CLK     , reset => reset   , Q=> sQ   );
Q <= sQ;

end structural;