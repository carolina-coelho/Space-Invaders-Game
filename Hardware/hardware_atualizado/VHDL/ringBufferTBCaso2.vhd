library ieee;
use ieee.std_logic_1164.all;

entity ringBuffer_TBCaso2 is
end entity;

architecture ringBuffer of ringBuffer_TBCaso2 is

component ringBuffer is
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
end component;



-- UUT signals

signal D_TB, Q_TB: std_logic_vector (3 downto 0);
signal DAV_TB, CTS_TB, clk_TB, reset_TB, Wreg_TB, DAC_TB: std_logic;

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

UUT: ringBuffer port map(  
							 --Input ports
                       D   => D_TB,
                      DAV  => DAV_TB, 
                      CTS  => CTS_TB,
                      clk  => clk_TB,
                      reset=> reset_TB,
							 --Output ports
                      Q    => Q_TB,
							 Wreg => Wreg_TB,
							 DAC  => DAC_TB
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
 -- Reset no ringBuffer
    D_TB     <= "0000"; 
    DAV_TB   <= '0';
    CTS_TB   <= '0';
	 reset_TB <= '1';
    wait for CLK_PERIOD;
	 reset_TB    <='0'; 
    wait for CLK_PERIOD;
	 
--Escrita_Confirmação/1
	 D_TB     <="1111";
    DAV_TB   <= '1';
    wait for CLK_PERIOD;--estado Select Write
	 wait for CLK_PERIOD;--estado enable write
	 wait for CLK_PERIOD;--estado write
	 wait for CLK_PERIOD;--estado data accept
	 DAV_TB   <='1';
	 wait for CLK_PERIOD;--estado data accept
	 DAV_TB   <='0';
	 wait for CLK_PERIOD;--estado start
	 
--leitura_Confirma se retorna a empty
	 DAV_TB  <= '0';
	 CTS_TB   <= '1';
	 wait for CLK_PERIOD;--estado enable read
	 CTS_TB <= '0';
	 wait for CLK_PERIOD;--estado read
	 wait for CLK_PERIOD;--estado start

 
	 wait;
     
end process;

end architecture;