library IEEE;
use IEEE.std_logic_1164.all;

entity Serial_Control_TB is
end entity;

architecture Serial_Control of Serial_Control_TB is
component Serial_Control

port(
--Input ports
  SS: in std_logic;
  accept: in std_logic;
  pflag: in std_logic;
  dflag: in std_logic;
  RXerror: in std_logic;
  reset: in std_logic;
  clk: in std_logic;
--Output port
  WR: out std_logic;
  init : out std_logic;
  DXval : out std_logic
  );
end component;

-- UUT signals

signal SS_TB, accept_TB, pflag_TB, dflag_TB, RXerror_TB, reset_TB, clk_TB, WR_TB, init_TB, DXval_TB: std_logic;

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;


begin

	UUT: Serial_Control port map(    
                    SS      => SS_TB,
						  accept  => accept_TB,
					     pflag   => pflag_TB,
                    dflag   => dflag_TB , 
					     RXerror => RXerror_TB,
					     reset   => reset_TB,
						  clk     => clk_TB,
						  WR      => WR_TB,
						  init    => init_TB,
						  DXval   => DXval_TB						  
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

        -- Reset no SERIAL_CO
		  SS_TB       <= '0';
		  accept_TB   <= '0';
		  pflag_TB    <= '0';
		  dflag_TB    <= '0';
		  RXerror_TB  <= '0';
		  reset_TB    <='1'; 
        wait for CLK_PERIOD;
		  reset_TB    <='0'; 
        wait for CLK_PERIOD;

		  
        --State_Start
		  SS_TB        <= '0';
        wait for CLK_PERIOD;
		 
		  --State_Confirmação
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Data
		  dflag_TB    <= '0';
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Data
		  dflag_TB       <= '1';
		  wait for CLK_PERIOD; --State_Start
		  
		  
		  --State_Confirmação
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Data
		  dflag_TB    <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '0';
		  pflag_TB    <= '0';
		  wait for CLK_PERIOD; --State_Start		  
		  
		  --State_Confirmação
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Data
		  dflag_TB    <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '0';
		  pflag_TB    <= '1';
		  RXerror_TB  <= '1';
		  wait for CLK_PERIOD; --State_Start
		  
		  --State_Confirmação
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Data
		  dflag_TB    <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '0';
		  pflag_TB    <= '1';
		  RXerror_TB  <= '0';
		  wait for CLK_PERIOD; --State_Done
		  accept_TB   <= '0';	  
		  wait for CLK_PERIOD; --State_Done
		  accept_TB   <= '1';	  
		  wait for CLK_PERIOD; --State_Protocol
		  accept_TB   <= '1';	  
		  wait for CLK_PERIOD; --State_Protocol
		  accept_TB   <= '0';	  
		  wait for CLK_PERIOD; --State_Start

		  --State_direto
		  SS_TB       <= '1';
		  wait for CLK_PERIOD; --State_Data
		  dflag_TB    <= '1';
		  wait for CLK_PERIOD; --State_Final_Trama
		  SS_TB       <= '0';
		  pflag_TB    <= '1';
		  RXerror_TB  <= '0';
		  wait for CLK_PERIOD; --State_Done
		  accept_TB   <= '1';	  
		  wait for CLK_PERIOD; --State_Protocol
		  accept_TB   <= '0';	  
		  wait for CLK_PERIOD; --State_Start		  
		  

	  
		  
    wait;
     
end process;
end architecture;
