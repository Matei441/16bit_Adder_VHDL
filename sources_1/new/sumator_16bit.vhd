
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sumator_16bit is
    Port ( a : in STD_LOGIC_VECTOR(15 downto 0);
           b : in STD_LOGIC_VECTOR (15 downto 0);
           cin : in std_logic;
           s : out STD_LOGIC_VECTOR (15 downto 0);
           cout: out STD_LOGIC;
           Pp : out STD_LOGIC;
           Gg : out STD_LOGIC);
end sumator_16bit;

architecture Behavioral of sumator_16bit is

signal p, g, c : STD_LOGIC_VECTOR(3 downto 0);

begin
    uat: entity work.uat Port map(p, g, cin, c, Pp, Gg);

    sumator0: entity work.sumator_4bit port map(a(3 downto 0), b(3 downto 0), cin, s(3 downto 0), p(0), g(0));
    sumator1: entity work.sumator_4bit port map(a(7 downto 4), b(7 downto 4), c(0), s(7 downto 4), p(1), g(1));
    sumator2: entity work.sumator_4bit port map(a(11 downto 8), b(11 downto 8), c(1), s(11 downto 8), p(2), g(2));
    sumator3: entity work.sumator_4bit port map(a(15 downto 12), b(15 downto 12), c(2), s(15 downto 12), p(3), g(3));
    
    cout <= c(3);

end Behavioral;
