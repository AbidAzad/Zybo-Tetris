library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tb_tetris_core_deep is
end tb_tetris_core_deep;

architecture Behavioral of tb_tetris_core_deep is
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

    procedure assert_no_pulse(
        signal c     : in std_logic;
        signal s     : in std_logic;
        constant max : in natural;
        constant msg : in string
    ) is
    begin
        for i in 1 to max loop
            wait until rising_edge(c);
            assert s = '0'
                report msg
                severity error;
        end loop;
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
        variable x_prev        : integer;
        variable x_now         : integer;
        variable y_prev        : integer;
        variable score_before  : integer;
        variable score_after   : integer;
        variable reached_left  : boolean;
        variable reached_right : boolean;
        variable got_title     : boolean;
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

        --------------------------------------------------------------------
        -- Title menu navigation
        --------------------------------------------------------------------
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

        --------------------------------------------------------------------
        -- Start game and verify initial spawn
        --------------------------------------------------------------------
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
            report "Initial spawn x was not 3"
            severity error;

        assert active_y = std_logic_vector(to_unsigned(0, 5))
            report "Initial spawn y was not 0"
            severity error;

        --------------------------------------------------------------------
        -- Rotate once
        --------------------------------------------------------------------
        press(clk, rotate_cw);
        wait_clks(clk, 2);

        assert active_rot = "01"
            report "Rotate did not update active_rot"
            severity error;

        --------------------------------------------------------------------
        -- Hold once: T goes to hold, O becomes active
        --------------------------------------------------------------------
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
            report "hold_used did not set after hold"
            severity error;

        --------------------------------------------------------------------
        -- Second hold in the same turn should be ignored
        --------------------------------------------------------------------
        queue_current <= PIECE_I;
        press(clk, hold_swap);
        assert_no_pulse(clk, consume_piece, QUICK_TIMEOUT, "Second hold in same turn incorrectly pulsed consume_piece");

        assert hold_kind = PIECE_T
            report "Second hold changed hold_kind when it should have been blocked"
            severity error;

        assert active_kind = PIECE_O
            report "Second hold changed active_kind when it should have been blocked"
            severity error;

        assert hold_used = '1'
            report "hold_used unexpectedly cleared during blocked second hold"
            severity error;

        --------------------------------------------------------------------
        -- Pause must ignore gravity ticks
        --------------------------------------------------------------------
        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PAUSE, QUICK_TIMEOUT, "Pause did not enter ST_PAUSE");

        y_prev := to_integer(unsigned(active_y));

        press(clk, tick_game);
        press(clk, tick_game);
        press(clk, tick_game);
        wait_clks(clk, 2);

        assert state_code = ST_PAUSE
            report "State changed unexpectedly while paused"
            severity error;

        assert to_integer(unsigned(active_y)) = y_prev
            report "Gravity tick moved the piece while paused"
            severity error;

        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "Pause did not return to ST_PLAY");

        --------------------------------------------------------------------
        -- Soft drop should move down by one row and add one point
        --------------------------------------------------------------------
        press(clk, soft_drop);
        wait_clks(clk, 2);

        assert active_y = std_logic_vector(to_unsigned(1, 5))
            report "Soft drop did not move down by one row"
            severity error;

        assert score_out = x"0001"
            report "Soft drop did not add one point"
            severity error;

        --------------------------------------------------------------------
        -- Hard drop current O piece, then spawn I piece
        --------------------------------------------------------------------
        queue_current <= PIECE_I;
        score_before := to_integer(unsigned(score_out));

        press(clk, hard_drop);
        wait_for_pulse(clk, consume_piece, DROP_TIMEOUT, "Timed out waiting for consume_piece after first hard drop");
        wait_clks(clk, 4);

        score_after := to_integer(unsigned(score_out));

        assert state_code = ST_PLAY
            report "Did not return to play after first hard drop"
            severity error;

        assert active_kind = PIECE_I
            report "Did not spawn PIECE_I after first hard drop"
            severity error;

        assert board_out /= clear_board
            report "Board did not change after first hard drop"
            severity error;

        assert score_after > score_before
            report "Hard drop did not increase score"
            severity error;

        --------------------------------------------------------------------
        -- Move current piece to left edge, then verify extra left press is rejected
        --------------------------------------------------------------------
        reached_left := false;
        x_prev := to_integer(unsigned(active_x));

        for i in 0 to 7 loop
            press(clk, move_left);
            wait_clks(clk, 2);

            x_now := to_integer(unsigned(active_x));
            assert x_now <= x_prev
                report "Move left unexpectedly increased x"
                severity error;

            if x_now = x_prev then
                reached_left := true;
                exit;
            end if;

            x_prev := x_now;
        end loop;

        assert reached_left
            report "Did not reach a stable left edge"
            severity error;

        press(clk, move_left);
        wait_clks(clk, 2);
        x_now := to_integer(unsigned(active_x));

        assert x_now = x_prev
            report "Extra left press changed x past the left edge"
            severity error;

        --------------------------------------------------------------------
        -- Move current piece to right edge, then verify extra right press is rejected
        --------------------------------------------------------------------
        reached_right := false;
        x_prev := to_integer(unsigned(active_x));

        for i in 0 to 15 loop
            press(clk, move_right);
            wait_clks(clk, 2);

            x_now := to_integer(unsigned(active_x));
            assert x_now >= x_prev
                report "Move right unexpectedly decreased x"
                severity error;

            if x_now = x_prev then
                reached_right := true;
                exit;
            end if;

            x_prev := x_now;
        end loop;

        assert reached_right
            report "Did not reach a stable right edge"
            severity error;

        press(clk, move_right);
        wait_clks(clk, 2);
        x_now := to_integer(unsigned(active_x));

        assert x_now = x_prev
            report "Extra right press changed x past the right edge"
            severity error;

        --------------------------------------------------------------------
        -- Drop current I piece, then repeatedly drop O pieces in the center
        -- to force spawn collision and return to title
        --------------------------------------------------------------------
        queue_current <= PIECE_O;
        queue_next1   <= PIECE_O;
        queue_next2   <= PIECE_O;
        queue_next3   <= PIECE_O;

        -- get rid of current I piece first
        press(clk, hard_drop);
        wait_for_pulse(clk, consume_piece, DROP_TIMEOUT, "Timed out waiting for consume_piece after I-piece drop");
        wait_clks(clk, 4);

        assert state_code = ST_PLAY
            report "Did not return to play after I-piece drop"
            severity error;

        assert active_kind = PIECE_O
            report "Did not spawn PIECE_O before game-over stacking loop"
            severity error;

        got_title := false;

        for i in 0 to 13 loop
            press(clk, hard_drop);
            wait_for_pulse(clk, consume_piece, DROP_TIMEOUT, "Timed out waiting for consume_piece during game-over stacking");
            wait_clks(clk, 8);

            if state_code = ST_TITLE then
                got_title := true;
                exit;
            elsif state_code = ST_GAMEOVR then
                wait_clks(clk, 8);
                if state_code = ST_TITLE then
                    got_title := true;
                    exit;
                end if;
            else
                assert state_code = ST_PLAY
                    report "Unexpected state during repeated hard-drop stacking"
                    severity error;
            end if;
        end loop;

        assert got_title
            report "Did not reach title after repeated hard drops"
            severity error;

        assert last_score_out /= x"0000"
            report "last_score_out did not update after game over"
            severity error;

        assert high_score_out /= x"0000"
            report "high_score_out did not update after game over"
            severity error;

        --------------------------------------------------------------------
        -- Reset high score from the title menu
        --------------------------------------------------------------------
        press(clk, menu_right);
        wait_clks(clk, 1);

        assert menu_sel_out = MENU_RESET_HI
            report "Could not select RESET HI after returning to title"
            severity error;

        press(clk, menu_select);
        wait_clks(clk, 2);

        assert high_score_out = x"0000"
            report "RESET HI did not clear high_score_out"
            severity error;

        assert menu_sel_out = MENU_START
            report "Menu did not return to START after RESET HI"
            severity error;

        report "tb_tetris_core_deep completed successfully" severity note;
        wait;
    end process;
end Behavioral;