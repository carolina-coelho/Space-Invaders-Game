library ieee;
use ieee.std_logic_1164.all;

entity Score_dispatcher is
Port(
--Input ports
    Dval   : in std_logic;
    Din    : in std_logic_vector (6 downto 0);
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    WrD    : out std_logic;
    Dout   : out std_logic_vector (6 downto 0);
	 done   : out std_logic
    );
end Score_dispatcher;

architecture behavioral of Score_dispatcher is

type STATE_TYPE is (STATE_START, STATE_RECIVE, STATE_NOTIFICATION);

signal CurrentState, NextState : STATE_TYPE;

begin 

--Flip-Flop's
CurrentState <= STATE_START when RESET = '1' else NextState when rising_edge(clk);

--Generate Next State
GenerateNextState:
process (CurrentState, Dval)
    begin 
    case CurrentState is
      when STATE_START        => if (Dval = '1') then 
                                                   NextState <= STATE_RECIVE;
                                                 else 
                                                   NextState <= STATE_START;
                                                 end if;

      when STATE_RECIVE       => NextState <= STATE_NOTIFICATION;
		
															  
	   when STATE_NOTIFICATION => if (Dval = '0') then
																	NextState <= STATE_START;
																 else 
																   NextState <= STATE_NOTIFICATION;
																end if;
														  
	end case;
end process;

--Generate outputs

WrD	<= '1' when CurrentState = STATE_RECIVE else '0';

done	<= '1' when CurrentState = STATE_NOTIFICATION else '0';

Dout  <=  Din ;

						
end behavioral;			
