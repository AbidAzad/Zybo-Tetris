library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
-- button mapping test
-- checks menu pulses gameplay pulses and long press pause

entity tb_tetris_input is
end tb_tetris_input;

architecture Behavioral of tb_tetris_input is
    -- local test signals
    signal clk          : std_logic := '0';
    signal rst          : std_logic := '1';
    signal b0, b1, b2, b3 : std_logic := '0';
    signal menu_left    : std_logic;
    signal menu_right   : std_logic;
    signal menu_select  : std_logic;
    signal rotate_cw    : std_logic;
    signal soft_drop    : std_logic;
    signal hard_drop    : std_logic;
    signal hold_swap    : std_logic;
    signal pause_toggle : std_logic;
begin
    clk <= not clk after 4 ns;

    -- device under test
    dut : entity work.tetris_input
        generic map(
            clockFrequencyHz => 1000000,
            longPressMs      => 1,
            bypassDebounce   => true
        )
        port map(
            clk          => clk,
            rst          => rst,
            btn0_raw     => b0,
            btn1_raw     => b1,
            btn2_raw     => b2,
            btn3_raw     => b3,
            menu_left    => menu_left,
            menu_right   => menu_right,
            menu_select  => menu_select,
            rotate_cw    => rotate_cw,
            soft_drop    => soft_drop,
            hard_drop    => hard_drop,
            hold_swap    => hold_swap,
            pause_toggle => pause_toggle
        );

    -- stimulus process
    process
    begin
        -- release reset and drive the test
        wait for 40 ns;
        rst <= '0';

        -- BTN0 menu left / rotate
        b0 <= '1'; wait for 16 ns; b0 <= '0'; wait for 40 ns;

        -- BTN1 menu right / soft drop
        b1 <= '1'; wait for 16 ns; b1 <= '0'; wait for 40 ns;

        -- BTN2 menu select / hold
        b2 <= '1'; wait for 16 ns; b2 <= '0'; wait for 40 ns;

        -- BTN3 short hard drop
        b3 <= '1'; wait for 16 ns; b3 <= '0'; wait for 40 ns;

        -- BTN3 long pause toggle
        b3 <= '1'; wait for 2 ms; b3 <= '0'; wait for 40 ns;

        wait;
    end process;
end Behavioral;
