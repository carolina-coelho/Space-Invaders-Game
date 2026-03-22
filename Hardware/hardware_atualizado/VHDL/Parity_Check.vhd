library ieee;
use ieee.std_logic_1164.all;

entity Parity_Check is
Port(
--Input Ports
	data  : in std_logic;	
	CLK   : in std_logic;
	init  : in std_logic;
--Output Ports
	error : out std_logic
	);
end Parity_Check;

architecture structural of Parity_Check is 
component adder4bits is
port(
--Input ports
  A: in  std_logic_vector (3 downto 0);
  B: in  std_logic_vector (3 downto 0);
  Ci:in  std_logic;
--Output port
  S : out std_logic_vector (3 downto 0);
  Co: out std_logic
  );
end component;

component REG is
port(
--Input Ports
	Y    : in  std_logic_vector (3 downto 0);
	reset: in std_logic;
	CLK  : in std_logic;
--Output Ports
	Q  : out  std_logic_vector (3 downto 0)
	);
end component;




signal sS     :  std_logic_vector (3 downto 0);
signal sOutReg:  std_logic_vector (3 downto 0);


begin

U1: adder4bits  port map (A =>sOutReg, B(3 downto 1)=>"000", B(0)=>data, Ci=>'0', S=>sS , Co=> open);
U2: REG         port map (Y =>sS, reset=>init , CLK => CLK  , Q=>sOutReg);
error<= sOutReg(0);

end structural;