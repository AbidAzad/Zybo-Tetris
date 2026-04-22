library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tb_tetris_core is
end tb_tetris_core;

architecture Behavioral of tb_tetris_core is
    constant QUICK_TIMEOUT : natural := 32;
    constant DROP_TIMEOUT  : natural := 600;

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

    signal queue_current  : cell_t := PIECE_T;
    signal queue_next1    : cell_t := PIECE_O;
    signal queue_next2    : cell_t := PIECE_I;
    signal queue_next3    : cell_t := PIECE_L;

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

    procedure press(signal c : in std_logic; signal s : out std_logic) is
    begin
        wait until falling_edge(c);
        s <= '1';
        wait until rising_edge(c);
        s <= '0';
    end procedure;

    procedure wait_clks(signal c : in std_logic; constant n : in natural) is
    begin
        for i in 1 to n loop
            wait until rising_edge(c);
        end loop;
    end procedure;

    procedure wait_for_pulse(
        signal c     : in std_logic;
        signal s     : in std_logic;
        constant max : in natural;
        constant msg : in string
    ) is
        variable seen : boolean := false;
    begin
        for i in 1 to max loop
            wait until rising_edge(c);
            if s = '1' then
                seen := true;
                exit;
            end if;
        end loop;

        assert seen
            report msg
            severity error;
    end procedure;

    procedure wait_for_state(
        signal c      : in std_logic;
        signal st     : in std_logic_vector(2 downto 0);
        constant want : in std_logic_vector(2 downto 0);
        constant max  : in natural;
        constant msg  : in string
    ) is
        variable seen : boolean := false;
    begin
        for i in 1 to max loop
            wait until rising_edge(c);
            if st = want then
                seen := true;
                exit;
            end if;
        end loop;

        assert seen
            report msg
            severity error;
    end procedure;
begin
    -- 125 MHz board-style clock
    clk <= not clk after 4 ns;

    dut : entity work.tetris_core
        generic map(
            clockFrequencyHz => 125000000,
            gameOverSeconds  => 0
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
            queue_current  => queue_current,
            queue_next1    => queue_next1,
            queue_next2    => queue_next2,
            queue_next3    => queue_next3,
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

    process
    begin
        -- reset
        wait for 40 ns;
        rst <= '0';
        wait_clks(clk, 4);

        assert state_code = ST_TITLE
            report "Did not come up in title state"
            severity error;

        assert menu_sel_out = MENU_START
            report "Title menu did not default to START"
            severity error;

        -- title menu toggle right then left
        press(clk, menu_right);
        wait_clks(clk, 1);
        assert menu_sel_out = MENU_RESET_HI
            report "Menu right did not move selection to RESET HI"
            severity error;

        press(clk, menu_left);
        wait_clks(clk, 1);
        assert menu_sel_out = MENU_START
            report "Menu left did not move selection back to START"
            severity error;

        -- start game
        press(clk, menu_select);
        wait_for_pulse(clk, consume_piece, QUICK_TIMEOUT, "Timed out waiting for initial consume_piece pulse");
        wait_clks(clk, 2);

        assert state_code = ST_PLAY
            report "Did not enter play state after start"
            severity error;

        assert active_kind = PIECE_T
            report "First spawned piece was not PIECE_T"
            severity error;

        assert active_x = std_logic_vector(to_unsigned(3, 5))
            report "First spawned piece did not start at x = 3"
            severity error;

        assert active_y = std_logic_vector(to_unsigned(0, 5))
            report "First spawned piece did not start at y = 0"
            severity error;

        -- rotate once
        press(clk, rotate_cw);
        wait_clks(clk, 2);

        assert active_rot = "01"
            report "Rotate did not update active_rot"
            severity error;

        -- hold once: store T, bring in O
        queue_current <= PIECE_O;
        press(clk, hold_swap);
        wait_for_pulse(clk, consume_piece, QUICK_TIMEOUT, "Timed out waiting for hold consume_piece pulse");
        wait_clks(clk, 2);

        assert state_code = ST_PLAY
            report "Did not stay in play after hold"
            severity error;

        assert hold_kind = PIECE_T
            report "Hold did not store the original T piece"
            severity error;

        assert active_kind = PIECE_O
            report "Hold did not bring in PIECE_O"
            severity error;

        assert hold_used = '1'
            report "hold_used did not set"
            severity error;

        -- pause and resume
        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PAUSE, QUICK_TIMEOUT, "Pause did not enter ST_PAUSE");

        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "Pause did not return to ST_PLAY");

        -- soft drop
        press(clk, soft_drop);
        wait_clks(clk, 2);

        assert active_y = std_logic_vector(to_unsigned(1, 5))
            report "Soft drop did not move down by one row"
            severity error;

        assert score_out = x"0001"
            report "Soft drop did not increment score"
            severity error;

        -- move left once
        press(clk, move_left);
        wait_clks(clk, 2);

        assert active_x = std_logic_vector(to_unsigned(2, 5))
            report "Move left did not update x from 3 to 2"
            severity error;

        -- hard drop should now take longer because the core is multi-cycle
        queue_current <= PIECE_I;
        press(clk, hard_drop);
        wait_for_pulse(clk, consume_piece, DROP_TIMEOUT, "Timed out waiting for consume_piece after hard drop");
        wait_clks(clk, 4);

        assert state_code = ST_PLAY
            report "Did not return to play after hard drop"
            severity error;

        assert active_kind = PIECE_I
            report "Did not spawn PIECE_I after hard drop"
            severity error;

        assert board_out /= clear_board
            report "Board did not change after hard drop"
            severity error;

        report "tb_tetris_core completed successfully" severity note;
        wait;
    end process;
end Behavioral;