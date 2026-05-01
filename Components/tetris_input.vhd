-- tetris_input
-- button mapper for the zybo push buttons
-- btn0 reset btn1 hold btn2 rotate btn3 pause start

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- maps the four zybo buttons into the current game controls
-- gameplay mapping from the board:
--   btn0 reset pulse through the hard_drop output name
--   btn1 hold/swap
--   btn2 rotate
--   btn3 pause
-- joystick handles left right soft drop and hard drop

entity tetris_input is
    generic(
        clockFrequencyHz : integer := 125000000;
        longPressMs      : integer := 250;
        bypassDebounce   : boolean := false
    );
    port(
        clk             : in  std_logic;
        rst             : in  std_logic;
        btn0_raw        : in  std_logic;
        btn1_raw        : in  std_logic;
        btn2_raw        : in  std_logic;
        btn3_raw        : in  std_logic;
        menu_left       : out std_logic;
        menu_right      : out std_logic;
        menu_select     : out std_logic;
        rotate_cw       : out std_logic;
        soft_drop       : out std_logic;
        hard_drop       : out std_logic;
        hold_swap       : out std_logic;
        pause_toggle    : out std_logic
    );
end tetris_input;

architecture Behavioral of tetris_input is
    -- course debounce block used for real board buttons
    component debounce is
        port(
            clk  : in  std_logic;
            btn  : in  std_logic;
            dbnc : out std_logic
        );
    end component;

    -- cleaned button levels and previous samples
    signal btn0Clean, btn1Clean, btn2Clean, btn3Clean : std_logic := '0';
    signal btn0Prev, btn1Prev, btn2Prev, btn3Prev : std_logic := '0';
begin
    -- normal hardware path
    use_debounce_gen : if not bypassDebounce generate
        db0 : debounce port map(clk => clk, btn => btn0_raw, dbnc => btn0Clean);
        db1 : debounce port map(clk => clk, btn => btn1_raw, dbnc => btn1Clean);
        db2 : debounce port map(clk => clk, btn => btn2_raw, dbnc => btn2Clean);
        db3 : debounce port map(clk => clk, btn => btn3_raw, dbnc => btn3Clean);
    end generate;

    -- simulation path so testbenches do not wait on debounce
    bypass_debounce_gen : if bypassDebounce generate
        btn0Clean <= btn0_raw;
        btn1Clean <= btn1_raw;
        btn2Clean <= btn2_raw;
        btn3Clean <= btn3_raw;
    end generate;

    -- edge detector
    -- outputs are one clock pulses
    process(clk)
    begin
        if rising_edge(clk) then
            menu_left    <= '0';
            menu_right   <= '0';
            menu_select  <= '0';
            rotate_cw    <= '0';
            soft_drop    <= '0';
            hard_drop    <= '0';
            hold_swap    <= '0';
            pause_toggle <= '0';

            -- clear previous button samples on reset
            if rst = '1' then
                btn0Prev <= '0';
                btn1Prev <= '0';
                btn2Prev <= '0';
                btn3Prev <= '0';
            else
                -- btn0 is reset
                -- keeping the old hard_drop port name so the block design does not break
                -- btn0 is reset
                -- sent through hard_drop only because the port name already existed
                if btn0Clean = '1' and btn0Prev = '0' then
                    hard_drop <= '1';
                end if;

                -- btn1 is hold/swap
                -- also lets me move the simple title menu if I ever use reset high score
                -- btn1 hold swap
                if btn1Clean = '1' and btn1Prev = '0' then
                    menu_left <= '1';
                    hold_swap <= '1';
                end if;

                -- btn2 is rotate
                -- btn2 rotate
                if btn2Clean = '1' and btn2Prev = '0' then
                    menu_right <= '1';
                    rotate_cw  <= '1';
                end if;

                -- btn3 is pause during play
                -- on the title screen the same pulse starts the game
                -- btn3 pause during play and start from title
                if btn3Clean = '1' and btn3Prev = '0' then
                    menu_select  <= '1';
                    pause_toggle <= '1';
                end if;

                -- store current button levels for next edge check
                btn0Prev <= btn0Clean;
                btn1Prev <= btn1Clean;
                btn2Prev <= btn2Clean;
                btn3Prev <= btn3Clean;
            end if;
        end if;
    end process;
end Behavioral;
