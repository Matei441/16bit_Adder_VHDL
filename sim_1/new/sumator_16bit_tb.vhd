

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity sumator_16bit_tb is
--  Port ( );
end sumator_16bit_tb;

architecture Behavioral of sumator_16bit_tb is

    signal a, b, s : std_logic_vector(15 downto 0);
    signal cin, cout : std_logic;
begin
    
    sumator: entity work.sumator_16bit port map(a, b, cin, s, cout);
    
    test: process
    begin
        -- a = 6, b = 2, cin = 0
        a <= "0000000000000110";
        b <= "0000000000000010";
        cin <= '0';
        wait for 40 ns;

        -- a = 1, b = 2, cin = 0
        a <= "0000000000000001";
        b <= "0000000000000010";
        cin <= '0';
        wait for 40 ns;

       -- a = 26, b = 16, cin = 0
       a <= "0000000000011010";
       b <= "0000000000010000";
       cin <= '0';
       wait for 40 ns;

       -- a = 65535, b = 1, cin = 1, overflow
       a <= "1111111111111111";
       b <= "0000000000000001";
       cin <= '1';
       wait;

    end process;

end Behavioral;
