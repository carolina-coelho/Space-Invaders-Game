library ieee;
use ieee.std_logic_1164.all;

entity Ring_Buffer_Control_TB is
end entity;

architecture Ring_Buffer_Control of Ring_Buffer_Control_TB is

component Ring_Buffer_Control
port(
--Input ports
  DAV   : in std_logic;
  CTS   : in std_logic;
  full  : in std_logic;
  empty : in std_logic;
  reset : in std_logic;
  clk   : in std_logic;
--Output port
  Wr    : out std_logic;
  selPG : out std_logic;
  Wreg  : out std_logic;
  DAC   : out std_logic;
  incPut: out std_logic;
  incGet: out std_logic
  );
end component;

-- UUT signals

signal DAV_TB, CTS_TB, full_TB, empty_TB, reset_TB, clk_TB, Wr_TB, selPG_TB, Wreg_TB, DAC_TB, incPut_TB, incGet_TB: std_logic;

constant MCLk_HALF_PERIOD: time := 10 ns;
constant CLK_PERIOD : time := 20 ns;

begin

	UUT: Ring_Buffer_Control port map(
						  DAV      => DAV_TB,
						  CTS     => CTS_TB,
					     full    => full_TB,
                    empty   => empty_TB , 
					     reset   => reset_TB,
						  clk     => clk_TB,
						  Wr      => Wr_TB,
						  selPG   => selPG_TB,
						  Wreg    => Wreg_TB,
						  DAC     => DAC_TB,
						  incPut  => incPut_TB,
						  incGet  => incGet_TB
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
        -- Reset
        DAV_TB     <= '0';
        CTS_TB     <= '0';
        full_TB    <= '0';
        empty_TB   <= '0';
        reset_TB   <= '1';
        wait for CLK_PERIOD;
        reset_TB   <= '0';
        wait for CLK_PERIOD;
        
        -- Test 1: Write when buffer is not full
        DAV_TB     <= '1';
        full_TB    <= '0';
        wait for CLK_PERIOD*5;
        
        -- Test 2: Continue to write
        DAV_TB     <= '1';
        wait for CLK_PERIOD*5;
        
        -- Test 3: Buffer is not full, continue writing
        DAV_TB     <= '1';
        full_TB    <= '0';
        wait for CLK_PERIOD*5;
        
        -- Test 4: Buffer is full, cannot write
        DAV_TB     <= '1';
        full_TB    <= '1';
        CTS_TB     <= '0';
        wait for CLK_PERIOD*5;
        
        -- Test 5: Buffer is full but CTS is high and not empty
        DAV_TB     <= '1';
        full_TB    <= '1';
        CTS_TB     <= '1';
        empty_TB   <= '0';
        wait for CLK_PERIOD*5;
        
        -- Test 6: Buffer is full, CTS is high, and empty
        DAV_TB     <= '1';
        full_TB    <= '1';
        CTS_TB     <= '1';
        empty_TB   <= '1';
        wait for CLK_PERIOD*5;
        
        -- Test 7: No write, no CTS
        DAV_TB     <= '0';
        CTS_TB     <= '0';
        wait for CLK_PERIOD*5;
        
        -- Test 8: No write, CTS is high, and empty
        DAV_TB     <= '0';
        CTS_TB     <= '1';
        empty_TB   <= '1';
        wait for CLK_PERIOD*5;
        
        -- Test 9: No write, CTS is high, and not empty
        DAV_TB     <= '0';
        CTS_TB     <= '1';
        empty_TB   <= '0';
        wait for CLK_PERIOD*5;
        
        -- End of test
        wait;
    end process;
end architecture;