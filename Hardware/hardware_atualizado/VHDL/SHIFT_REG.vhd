LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity SHIFT_REG is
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
end SHIFT_REG;

architecture structural of SHIFT_REG is
component FFD is
    port 	
	(	CLK : in std_logic;
		RESET : in STD_LOGIC;
		SET : in std_logic;
		D : IN STD_LOGIC;
		EN : IN STD_LOGIC;
		Q : out std_logic
		);
end component;

signal sF8: std_logic ; --saida do FFD 8
signal sF7: std_logic ; --saida do FFD 7
signal sF6: std_logic ; --saida do FFD 6
signal sF5: std_logic ; --saida do FFD 5

signal sF4: std_logic ; --saida do FFD 4
signal sF3: std_logic ; --saida do FFD 3
signal sF2: std_logic ; --saida do FFD 2
signal sF1: std_logic ; --saida do FFD 1

signal sF0: std_logic ; --saida do FFD 0



begin

U0 : FFD port map (D => data, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF8);
U1 : FFD port map (D => sF8, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF7);
U2 : FFD port map (D => sF7, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF6);
U3 : FFD port map (D => sF6, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF5);
U4 : FFD port map (D => sF5, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF4);
U5 : FFD port map (D => sF4, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF3);
U6 : FFD port map (D => sF3, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF2);
U7 : FFD port map (D => sF2, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF1);
U8 : FFD port map (D => sF1, CLK => SCLK, RESET => Reset, SET => '0' , EN => enableShift, Q => sF0);
D(8) <=sF8;
D(7) <=sF7;
D(6) <=sF6;
D(5) <=sF5;
D(4) <=sF4;
D(3) <=sF3;
D(2) <=sF2;
D(1) <=sF1;
D(0) <=sF0;



end structural;




		