library ieee;
use ieee.std_logic_1164.all;

entity Key_Control is
port(
--Input ports
    Kack   : in std_logic;
    Kpress : in std_logic;
    clk    : in std_logic;
    reset  : in std_logic;
--Output ports
    Kval   : out std_logic;
    Kscan  : out std_logic
    );
end Key_Control;



architecture behavioral of Key_Control is


type STATE_TYPE is (STATE_SCAN, STATE_WARNNING, STATE_VALIDATION);

signal CurrentState, NextState : STATE_TYPE;

begin 

--Flip-Flop's
CurrentState <= STATE_SCAN when RESET = '1' else NextState when rising_edge(clk);

--Generate Next State
GenerateNextState:
process (CurrentState,Kack, Kpress)
    begin 
    case CurrentState is
      when STATE_SCAN  => if (Kpress = '1' ) then 
                                                NextState <= STATE_WARNNING;
                                            else 
                                                NextState <= STATE_SCAN;
                                            end if;

      when STATE_WARNNING=> if (Kack = '1') then
																NextState <= STATE_VALIDATION;
															else 
                                                NextState <= STATE_WARNNING;
                                            end if;
	   when STATE_VALIDATION=> if (Kack = '0' and Kpress = '0'  ) then
																NextState <= STATE_SCAN;
															else 
                                                NextState <= STATE_VALIDATION;
                                            end if;
														  
	end case;
end process;

--Generate outputs
Kscan	<= '1' when (CurrentState = STATE_SCAN and Kpress = '0') 
						else '0';

Kval	<= '1' when (CurrentState = STATE_WARNNING )
						else '0';
						
						
end behavioral;						
					
