library IEEE;
use IEEE.std_logic_1164.all;

entity spaceInvaders2_TB is
end entity;

architecture spaceInvaders2 of spaceInvaders2_TB is
component spaceInvaders1
Port(
--Input port
	LIN: in std_logic_vector(3 downto 0);
	clk: in std_logic;
	reset: in std_logic;
	set: in std_logic;
--Output port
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
end component;


-- UUT signals

signal clk_TB, E_TB, RS_TB, reset_TB, set_TB: std_logic;
signal LIN_TB : std_logic_vector (3 downto 0);
signal COL_TB : std_logic_vector (2 downto 0);
signal HEX0_TB,HEX1_TB,HEX2_TB,HEX3_TB,HEX4_TB,HEX5_TB,D_TB: std_logic_vector (7 downto 0);

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: spaceInvaders2 port map(
						  --Input ports
                    LIN  => LIN_TB,
						  clk  => clk_TB,
						  reset=> reset_TB,
						  set  => set_TB,
						  --Output ports
					     COL  => COL_TB,
                    E    => E_TB, 
					     RS   => RS_TB,
					     HEX0 => HEX0_TB,
						  HEX1 => HEX1_TB,
						  HEX2 => HEX2_TB,
						  HEX3 => HEX3_TB,
						  HEX4 => HEX4_TB,
						  HEX5 => HEX5_TB,
						  D    => D_TB
					     );
						  
clk_gen : process

begin
    clk_TB <= '0';
    wait for MCLk_HALF_PERIOD;
    clk_TB <= '1';
    wait for MCLk_HALF_PERIOD;
end process;		
					
					
stimulus: process 


begin
		--Reset ao componente
		  LIN_TB  => "0001";
		  reset_TB=>	'1'; 
        wait for CLK_PERIOD;
		  reset_TB=>   '0';
		  wait for CLK_PERIOD;
		  
		  LIN_TB  => "0001";
        wait for CLK_PERIOD;

		  --Set ao componente
		  LIN_TB  => "0001";
        set_TB  =>  '1';
        wait for CLK_PERIOD;
		  set_TB  =>  '0';
		  wait for CLK_PERIOD;

		  LIN_TB  => "0001";
        wait for CLK_PERIOD;	
		  
		  LIN_TB  => "0111";
        wait for CLK_PERIOD;	
		  
		  LIN_TB  => "0111";
        wait for CLK_PERIOD;	
		  
		  
    wait;
     
end process;
end architecture;
