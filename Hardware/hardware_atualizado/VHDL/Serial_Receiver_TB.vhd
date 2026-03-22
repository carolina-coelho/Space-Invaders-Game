library ieee;
use ieee.std_logic_1164.all;

entity Serial_Receiver_TB is
end entity;

architecture Serial_Receiver of Serial_Receiver_TB is


component Serial_Receiver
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
end component;

-- UUT signals

signal SDX_TB, SCLK_TB, SS_TB, accept_TB, reset_TB, DXval_TB,clk_TB: std_logic;
signal D_TB: std_logic_vector(8 downto 0);

constant CLK_PERIOD : time := 20 ns;
constant MCLk_HALF_PERIOD: time := 10 ns;

begin

    
    UUT: Serial_Receiver port map(  
							SDX    => SDX_TB,
							SCLK   => SCLK_TB,
							SS     => SS_TB,
							accept => accept_TB,
							reset  => reset_TB,
							clk    => clk_TB, 
							D      => D_TB,
							DXval  => DXval_TB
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
  
    --Reset_Serial_Receiver 
    SDX_TB   <= '0'; 
    SS_TB    <= '1';
	 accept_TB<= '0';
	 reset_TB <= '1';
    wait for CLK_PERIOD;
	 reset_TB <= '0';
	 SCLK_TB  <= '0';
    wait for CLK_PERIOD; 

	 --Primeiro bit
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Segundo bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Terceiro bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Quarto bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Quinto bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Sexta bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Sétimo bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Oitavo bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD; 
	 
	 --Nono bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD;
	 
	 --Decimo bit	 
	 SS_TB    <= '0';
    wait for CLK_PERIOD;
	 SDX_TB   <= '0';
    wait for CLK_PERIOD;	 
	 SCLK_TB  <= '1';
    wait for CLK_PERIOD; 	 
    SCLK_TB  <= '0';
    wait for CLK_PERIOD;
	 
	 
	 SS_TB    <= '1';
	 wait for CLK_PERIOD;
	 

    wait;
     
end process;

end architecture;

