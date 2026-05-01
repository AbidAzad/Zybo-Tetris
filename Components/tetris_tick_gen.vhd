-- tetris_tick_gen
-- creates the automatic falling pulse
-- higher level means the pulse comes faster
-- tick_game is one clock wide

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

    -- Generates the fall tick Higher levels shorten the delay

    -- map level to a fall interval
    function ticks_for_level(levelNumber : integer) return integer is
    begin
        case levelNumber is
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

    -- counter for the current fall interval
    signal tickCount : integer := 0;
    signal tickPulse : std_logic := '0';

begin

    -- drive the one clock pulse out
    tick_game <= tickPulse;

    -- counter creates one clock tick_game pulse
    -- fall tick counter
    process(clk)
        -- recalculate from level each clock so speed changes right away
        variable levelTickLimit : integer;
    begin
        if rising_edge(clk) then
            tickPulse <= '0';

            if rst = '1' then
                tickCount <= 0;
            else
                levelTickLimit := ticks_for_level(to_integer(unsigned(level)));

                -- count until the next gravity step
                if tickCount < levelTickLimit - 1 then
                    tickCount <= tickCount + 1;
                else
                    tickCount <= 0;
                    tickPulse <= '1';
                end if;
            end if;
        end if;
    end process;

end Behavioral;
