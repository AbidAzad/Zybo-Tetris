library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- button mapper test
-- debounce is bypassed so each button press shows up right away
-- current mapping:
--   btn0 reset pulse through hard_drop port
--   btn1 hold/swap
--   btn2 rotate
--   btn3 start/pause

entity tb_tetris_input is
end tb_tetris_input;

architecture Behavioral of tb_tetris_input is
    signal clk          : std_logic := '0';
    signal rst          : std_logic := '1';

    signal btn0_raw     : std_logic := '0';
    signal btn1_raw     : std_logic := '0';
    signal btn2_raw     : std_logic := '0';
    signal btn3_raw     : std_logic := '0';

    signal menu_left    : std_logic;
    signal menu_right   : std_logic;
    signal menu_select  : std_logic;
    signal rotate_cw    : std_logic;
    signal soft_drop    : std_logic;
    signal hard_drop    : std_logic;
    signal hold_swap    : std_logic;
    signal pause_toggle : std_logic;
begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_input
        generic map(
            clockFrequencyHz => 1000000,
            longPressMs      => 10,
            bypassDebounce   => true
        )
        port map(
            clk          => clk,
            rst          => rst,
            btn0_raw     => btn0_raw,
            btn1_raw     => btn1_raw,
            btn2_raw     => btn2_raw,
            btn3_raw     => btn3_raw,
            menu_left    => menu_left,
            menu_right   => menu_right,
            menu_select  => menu_select,
            rotate_cw    => rotate_cw,
            soft_drop    => soft_drop,
            hard_drop    => hard_drop,
            hold_swap    => hold_swap,
            pause_toggle => pause_toggle
        );

    process
    begin
        -- let reset run for a few clocks
        wait for 40 ns;
        rst <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        -- BTN0 reset
        -- this uses the old hard_drop output name so the block design stays simple
        btn0_raw <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert hard_drop = '1'
            report "btn0 did not create reset pulse on hard_drop port"
            severity error;

        assert menu_left = '0' and menu_right = '0' and menu_select = '0'
            report "btn0 should not create menu pulses"
            severity error;

        assert rotate_cw = '0' and hold_swap = '0' and pause_toggle = '0'
            report "btn0 should only create reset pulse"
            severity error;

        btn0_raw <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert hard_drop = '0'
            report "btn0 reset pulse lasted longer than one clock"
            severity error;

        -- BTN1 hold/swap
        -- menu_left is still pulsed too because the port already exists
        btn1_raw <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert menu_left = '1' and hold_swap = '1'
            report "btn1 did not create menu_left and hold_swap pulse"
            severity error;

        assert hard_drop = '0' and rotate_cw = '0' and pause_toggle = '0'
            report "btn1 created an unexpected control pulse"
            severity error;

        btn1_raw <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert menu_left = '0' and hold_swap = '0'
            report "btn1 pulse lasted longer than one clock"
            severity error;

        -- BTN2 rotate
        -- menu_right is pulsed too for the old title menu wiring
        btn2_raw <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert menu_right = '1' and rotate_cw = '1'
            report "btn2 did not create menu_right and rotate_cw pulse"
            severity error;

        assert hard_drop = '0' and hold_swap = '0' and pause_toggle = '0'
            report "btn2 created an unexpected control pulse"
            severity error;

        btn2_raw <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert menu_right = '0' and rotate_cw = '0'
            report "btn2 pulse lasted longer than one clock"
            severity error;

        -- BTN3 start/pause
        -- menu_select starts from title, pause_toggle handles gameplay pause
        btn3_raw <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert menu_select = '1' and pause_toggle = '1'
            report "btn3 did not create menu_select and pause_toggle pulse"
            severity error;

        assert hard_drop = '0' and rotate_cw = '0' and hold_swap = '0'
            report "btn3 created an unexpected control pulse"
            severity error;

        btn3_raw <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert menu_select = '0' and pause_toggle = '0'
            report "btn3 pulse lasted longer than one clock"
            severity error;

        -- soft_drop should not come from zybo buttons anymore
        -- joystick down handles soft drop in tetris_jstk2
        assert soft_drop = '0'
            report "soft_drop should stay unused in tetris_input"
            severity error;

        report "tb_tetris_input completed successfully" severity note;
        wait;
    end process;
end Behavioral;