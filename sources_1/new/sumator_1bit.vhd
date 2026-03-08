

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sumator_1bit is
    Port ( a : in  STD_LOGIC;
           b : in  STD_LOGIC;
           cin : in  STD_LOGIC;
           s : out  STD_LOGIC;
           p : inout  STD_LOGIC;
           g : out STD_LOGIC);
end sumator_1bit;

architecture Behavioral of sumator_1bit is
begin
    s <= p xor cin;
    p <= a xor b;
    g <= a and b;
end Behavioral;
