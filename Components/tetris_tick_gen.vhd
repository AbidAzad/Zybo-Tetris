library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tetris_tick_gen is
    generic(
        inputFrequencyHz : integer := 125000000
    );
    port(
        clk         : in  std_logic;
        rst         : in  std_logic;
        level       : in  std_logic_vector(3 downto 0);
        tick_game   : out std_logic
    );
end tetris_tick_gen;

architecture Behavioral of tetris_tick_gen is

    function ticks_for_level(levelInt : integer) return integer is
    begin
        case levelInt is
            when 0      => return inputFrequencyHz / 1;
            when 1      => return inputFrequencyHz / 2;
            when 2      => return inputFrequencyHz / 3;
            when 3      => return inputFrequencyHz / 4;
            when 4      => return inputFrequencyHz / 5;
            when 5      => return inputFrequencyHz / 6;
            when 6      => return inputFrequencyHz / 7;
            when 7      => return inputFrequencyHz / 8;
            when others => return inputFrequencyHz / 10;
        end case;
    end function;

    signal count : integer := 0;
    signal pulse : std_logic := '0';

begin

    tick_game <= pulse;

    process(clk)
        variable maxCount : integer;
    begin
        if rising_edge(clk) then
            pulse <= '0';

            if rst = '1' then
                count <= 0;
            else
                maxCount := ticks_for_level(to_integer(unsigned(level)));

                if count < maxCount - 1 then
                    count <= count + 1;
                else
                    count <= 0;
                    pulse <= '1';
                end if;
            end if;
        end if;
    end process;

end Behavioral;
