library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- core smoke test
-- checks title start movement hold drop pause and score signals

entity tb_tetris_core is
end tb_tetris_core;

architecture Behavioral of tb_tetris_core is
    -- local test signals
    signal clk            : std_logic := '0';
    signal rst            : std_logic := '1';
    signal tick_game      : std_logic := '0';
    signal menu_left      : std_logic := '0';
    signal menu_right     : std_logic := '0';
    signal menu_select    : std_logic := '0';
    signal move_left      : std_logic := '0';
    signal move_right     : std_logic := '0';
    signal rotate_cw      : std_logic := '0';
    signal soft_drop      : std_logic := '0';
    signal hard_drop      : std_logic := '0';
    signal hold_swap      : std_logic := '0';
    signal pause_toggle   : std_logic := '0';
    signal consume_piece  : std_logic;
    signal board_out      : board_flat_t;
    signal active_kind    : cell_t;
    signal active_rot     : std_logic_vector(1 downto 0);
    signal active_x       : std_logic_vector(4 downto 0);
    signal active_y       : std_logic_vector(4 downto 0);
    signal hold_kind      : cell_t;
    signal hold_used      : std_logic;
    signal state_code     : std_logic_vector(2 downto 0);
    signal menu_sel_out   : std_logic;
    signal score_out      : std_logic_vector(15 downto 0);
    signal last_score_out : std_logic_vector(15 downto 0);
    signal high_score_out : std_logic_vector(15 downto 0);
    signal lines_out      : std_logic_vector(9 downto 0);
    signal level_out      : std_logic_vector(3 downto 0);
begin
    clk <= not clk after 4 ns;

    -- device under test
    dut : entity work.tetris_core
        generic map(
            clockFrequencyHz => 1000000,
            gameOverSeconds  => 1
        )
        port map(
            clk            => clk,
            rst            => rst,
            tick_game      => tick_game,
            menu_left      => menu_left,
            menu_right     => menu_right,
            menu_select    => menu_select,
            move_left      => move_left,
            move_right     => move_right,
            rotate_cw      => rotate_cw,
            soft_drop      => soft_drop,
            hard_drop      => hard_drop,
            hold_swap      => hold_swap,
            pause_toggle   => pause_toggle,
            queue_current  => PIECE_I,
            queue_next1    => PIECE_O,
            queue_next2    => PIECE_T,
            queue_next3    => PIECE_L,
            consume_piece  => consume_piece,
            board_out      => board_out,
            active_kind    => active_kind,
            active_rot     => active_rot,
            active_x       => active_x,
            active_y       => active_y,
            hold_kind      => hold_kind,
            hold_used      => hold_used,
            state_code     => state_code,
            menu_sel_out   => menu_sel_out,
            score_out      => score_out,
            last_score_out => last_score_out,
            high_score_out => high_score_out,
            lines_out      => lines_out,
            level_out      => level_out
        );

    -- stimulus process
    process
    begin
        -- release reset and drive the test
        wait for 40 ns;
        rst <= '0';

        -- title menu move to reset hi and back to start then select start
        menu_right <= '1'; wait for 8 ns; menu_right <= '0'; wait for 32 ns;
        menu_left  <= '1'; wait for 8 ns; menu_left  <= '0'; wait for 32 ns;
        menu_select <= '1'; wait for 8 ns; menu_select <= '0'; wait for 40 ns;

        -- in gameplay
        move_left <= '1'; wait for 8 ns; move_left <= '0'; wait for 32 ns;
        rotate_cw <= '1'; wait for 8 ns; rotate_cw <= '0'; wait for 32 ns;
        hold_swap <= '1'; wait for 8 ns; hold_swap <= '0'; wait for 40 ns;

        for i in 0 to 6 loop
            tick_game <= '1'; wait for 8 ns; tick_game <= '0'; wait for 40 ns;
        end loop;

        soft_drop <= '1'; wait for 8 ns; soft_drop <= '0'; wait for 40 ns;
        hard_drop <= '1'; wait for 8 ns; hard_drop <= '0'; wait for 100 ns;

        pause_toggle <= '1'; wait for 8 ns; pause_toggle <= '0'; wait for 60 ns;
        pause_toggle <= '1'; wait for 8 ns; pause_toggle <= '0'; wait for 60 ns;

        wait;
    end process;
end Behavioral;
