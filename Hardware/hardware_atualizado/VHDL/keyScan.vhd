library ieee;
use ieee.std_logic_1164.all;

entity keyScan is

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
	end keyScan;
	
architecture structural of keyScan is  

	component counterUp is
	Port(
--Input Ports
	CE : in std_logic;
	CLK  : in std_logic;
	DataIn: in std_logic_vector (3 downto 0);
	reset: in std_logic;
--Output Ports
	Q  : out std_logic_vector (3 downto 0)
	);
	end component;	
	
	
	component decoder is
	
	PORT (    
    S0: in std_logic;        
    S1 : in std_logic;
    out0 : out std_logic;
    out1 : out std_logic;
    out2: out std_logic;
    out3: out std_logic;
    E: in std_logic

);        

end component;


 component MUX4_1 is 
 
  port
		(
		A : in std_logic ;
		B : in std_logic ;
		C : in std_logic ;
		D : in std_logic ;
		S1 : in std_logic ;
		S0 : in std_logic ;
		Y : out std_logic
		);
end component;

signal outCont: std_logic_vector (3 downto 0);

begin
U1: counterUp  port map (CE => kScan, Q => outCont, CLK => clk, reset => reset, DataIn => "0000");
U2:  decoder   port map (S1 => outCont(3), S0 => outCont(2), out0 => outDec(0), out1 => outDec(1), out2 => outDec(2), E=> '1'); 
U3:  MUX4_1    port map (A => inMux(0) , B => inMux(1) , C=> inMux(2), D=> inMux(3), S1 => outCont(1) ,S0=> outCont(0) ,Y=> kPress);
k <= outCont ;

end structural;







