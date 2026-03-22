library ieee;
use ieee.std_logic_1164.all;

entity Ring_Buffer_Control is
    port(
        -- Input ports
        DAV   : in std_logic;
        CTS   : in std_logic;
        full  : in std_logic;
        empty : in std_logic;
        reset : in std_logic;
        clk   : in std_logic;
        -- Output ports
        Wr    : out std_logic;
        selPG : out std_logic;
        Wreg  : out std_logic;
        DAC   : out std_logic;
        incPut: out std_logic;
        incGet: out std_logic
    );
end Ring_Buffer_Control;

architecture behavioral of Ring_Buffer_Control is

type STATE_TYPE is (STATE_Start, STATE_Select_Write, STATE_Enable_Write, STATE_Write, STATE_Data_Accept, STATE_Enable_Read, STATE_Read);

signal CurrentState, NextState : STATE_TYPE;

begin

-- Flip-Flop's
process (clk, reset)
begin
    if reset = '1' then
        CurrentState <= STATE_Start;
    elsif rising_edge(clk) then
        CurrentState <= NextState;
    end if;
end process;

  -- Generate Next State
  GenerateNextState: process (CurrentState, DAV, full, empty, CTS)
 begin
    -- Default assignment
    NextState <= CurrentState;
    case CurrentState is
        when STATE_Start =>
            if DAV = '1' and full = '0' then
                NextState <= STATE_Select_Write;
            elsif DAV = '0' and CTS = '1' and empty = '0' then
                NextState <= STATE_Enable_Read;
            elsif DAV = '1' and full = '1' and CTS = '0' then
                NextState <= STATE_Start;
            elsif DAV = '1' and full = '1' and CTS = '1' and empty = '1' then
                NextState <= STATE_Start;
            elsif DAV = '1' and full = '1' and CTS = '1' and empty = '0' then
                NextState <= STATE_Enable_Read;
            end if;
        when STATE_Select_Write =>
            NextState <= STATE_Enable_Write;
        when STATE_Enable_Write =>
            NextState <= STATE_Write;
        when STATE_Write =>
            NextState <= STATE_Data_Accept;
        when STATE_Enable_Read =>
				if CTS = '1' then
            NextState <= STATE_Enable_Read;
				else NextState <= STATE_Read;
				end if;
        when STATE_Read =>
				NextState <= STATE_Start;
        when STATE_Data_Accept =>
            if DAV = '1' then
                NextState <= STATE_Data_Accept;
            else
                NextState <= STATE_Start;
            end if;  
    end case;
end process;

-- Generate outputs
selPG  <= '1' when (CurrentState = STATE_Select_Write) or (CurrentState = STATE_Enable_Write) or (CurrentState = STATE_Write) else '0';
Wr     <= '1' when (CurrentState = STATE_Enable_Write) else '0';
Wreg   <= '1' when (CurrentState = STATE_Enable_Read) else '0';
incPut <= '1' when (CurrentState = STATE_Write) else '0';
incGet <= '1' when (CurrentState = STATE_Read) else '0';
DAC    <= '1' when (CurrentState = STATE_Data_Accept) else '0';

end behavioral;