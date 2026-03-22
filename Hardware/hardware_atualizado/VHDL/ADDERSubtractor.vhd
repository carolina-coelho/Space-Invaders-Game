LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity ADDERSubtractor is
    port 
    (
    A : in std_logic_vector (3 downto 0);
    B : in std_logic_vector (3 downto 0);
    CBi : in std_logic;
    OPau : in std_logic;
    R : out std_logic_vector (3 downto 0);
    Co : out std_logic;
    B3 : out std_logic
    );
end ADDERSubtractor ;

architecture structural of ADDERSubtractor  is
component adder4bits is
    port(
--Input ports
  A: in std_logic_vector (3 downto 0);
  B: in std_logic_vector (3 downto 0);
  Ci: in std_logic;
--Output port
  S : out std_logic_vector (3 downto 0);
  Co: out std_logic
  );
end component;

signal AXOR : std_logic_vector (3 downto 0);
signal CBXOR : std_logic;
signal C4XOR : std_logic;

begin 

AXOR(0) <= A(0) xor OPau;
AXOR(1) <= A(1) xor OPau;
AXOR(2) <= A(2) xor OPau;
AXOR(3) <= A(3) xor OPau;

CBXOR <= CBi xor OPau;

U1 : adder4bits port map (A => AXOR, B => B, Ci => CBXOR, S => R, Co => C4XOR);
Co <= OPau xor C4XOR;
B3 <= AXOR(3);

end structural;