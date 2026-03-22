library ieee;
use ieee.std_logic_1164.all;

entity BufferControl is
port(
--Input ports
	load: in std_logic;
	ACK : in std_logic;
	clk : in std_logic;
	RESET:in std_logic;
--Output ports
	Wreg  : out std_logic;
	OBfree: out std_logic;
	Dval  : out std_logic
	);
end BufferControl;

architecture behavioral of BufferControl is

type STATE_TYPE is (STATE_Start, STATE_wreg, STATE_Dval, STATE_Validation);

signal CurrentState, NextState : STATE_TYPE;

begin 

--Flip-Flop's
CurrentState <= STATE_START when RESET = '1' else NextState when rising_edge(clk);

--Generate Next State
GenerateNextState:
process (CurrentState,load, ACK)
    begin 
    case CurrentState is
	 
     when STATE_Start     => if (load = '1') then
																NextState <= STATE_wreg;
															else 
                                                NextState <= STATE_Start;
                                             end if;
															
	when STATE_wreg => NextState <= STATE_Dval;
	
	when STATE_Dval => if(ACK = '1') then
													NextState <= STATE_Validation;
													else
													NextState <= STATE_Dval;
													end if;
													
													
	 
	when STATE_Validation => if(ACK = '0') then
													NextState <= STATE_Start;
													else
													NextState <= STATE_Validation;
	 
	 end if; 
	  

														  
end case;
end process;

--Generate outputs

Dval <= '1' when ( CurrentState = STATE_Dval ) 
					
				    else '0';


OBfree	<= '1' when ( CurrentState = STATE_Start ) 
					
				    else '0';
					 
Wreg     <= '1' when ( CurrentState = STATE_Wreg )
					
					 else '0';
						
						
end behavioral;						
					
