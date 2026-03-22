library ieee;
use ieee.std_logic_1164.all;

entity Serial_Control is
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
end Serial_Control;



architecture behavioral of Serial_Control is


type STATE_TYPE is (STATE_Start, STATE_Data, STATE_FinalTrama, STATE_Done, STATE_Protocol);

signal CurrentState, NextState : STATE_TYPE;

begin 

--Flip-Flop's
CurrentState <= STATE_Start when RESET = '1' else NextState when rising_edge(clk);

--Generate Next State
GenerateNextState:
process (CurrentState, SS, accept, pflag, dflag, RXerror)
    begin 
    case CurrentState is
      when STATE_Start        => if (SS = '0')      then 
                                                       NextState <= STATE_Data;
                                                    else 
                                                       NextState <= STATE_Start;
                                                    end if;

      when STATE_Data         => if (dflag = '1')   then
																       NextState <= STATE_FinalTrama;
														          elsif (dflag = '0' and SS = '1') then
                                                       NextState <= STATE_Start;																										 
														          elsif (dflag = '0' and SS = '0') then
															          NextState <= STATE_Data;
                                                    end if;
														  
	   when STATE_FinalTrama   => if (SS = '0')      then
															          NextState <= STATE_FinalTrama;
														          elsif (SS = '1' and pflag = '0') then
                                                       NextState <= STATE_Start;																	 
														          elsif (SS = '1' and pflag = '1' and RXerror = '1') then
															          NextState <= STATE_Start;														     
																	 elsif (SS = '1' and pflag = '1' and RXerror = '0') then
																		 NextState <= STATE_Done;
														          end if;	
      
		when STATE_Done         => if (accept = '1')  then
															          NextState <= STATE_Protocol;
														          else 
                                                       NextState <= STATE_Done;
														          end if; 
														
		when STATE_Protocol     => if (accept = '0')  then
															          NextState <= STATE_Start;
														          else 
                                                       NextState <= STATE_Protocol;
														          end if; 		
		
	end case;
end process;

--Generate outputs

init	<= '1' when (CurrentState = STATE_Start) else '0';

WR	   <= '1' when (CurrentState = STATE_Data)  else '0';

DXval <= '1' when (CurrentState = STATE_Done)  else '0';


						
end behavioral;	