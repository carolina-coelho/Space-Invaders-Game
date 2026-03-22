LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY OR_LABb IS
 PORT(A, B: IN STD_LOGIC;
 R1 : OUT STD_LOGIC);
END OR_LABb;

ARCHITECTURE logicFunction OF OR_LABb IS
BEGIN

R1<= B or A;



end logicFunction;

