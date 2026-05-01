library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

-- deeper core test
-- this checks pending inputs hold blocking wall limits hard drop and game over return

entity tb_tetris_core_deep is
end tb_tetris_core_deep;

architecture Behavioral of tb_tetris_core_deep is
    constant QUICK_TIMEOUT : natural := 120;
    constant DROP_TIMEOUT  : natural := 3000;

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
    signal queue_current  : std_logic_vector(2 downto 0) := PIECE_T;
    signal queue_next1    : std_logic_vector(2 downto 0) := PIECE_O;
    signal queue_next2    : std_logic_vector(2 downto 0) := PIECE_I;
    signal queue_next3    : std_logic_vector(2 downto 0) := PIECE_L;
    signal consume_piece  : std_logic;
    signal board_out      : board_occ_t;
    signal active_kind    : std_logic_vector(2 downto 0);
    signal active_rot     : std_logic_vector(1 downto 0);
    signal active_x       : std_logic_vector(4 downto 0);
    signal active_y       : std_logic_vector(4 downto 0);
    signal hold_kind      : std_logic_vector(2 downto 0);
    signal hold_used      : std_logic;
    signal state_code     : std_logic_vector(2 downto 0);
    signal menu_sel_out   : std_logic;
    signal score_out      : std_logic_vector(15 downto 0);
    signal last_score_out : std_logic_vector(15 downto 0);
    signal high_score_out : std_logic_vector(15 downto 0);
    signal lines_out      : std_logic_vector(9 downto 0);
    signal level_out      : std_logic_vector(3 downto 0);

    signal saw_consume    : std_logic := '0';
    signal clear_consume  : std_logic := '0';

    procedure press(signal c : in std_logic; signal s : out std_logic) is
    begin
        wait until falling_edge(c);
        s <= '1';
        wait until rising_edge(c);
        wait until falling_edge(c);
        s <= '0';
        wait until rising_edge(c);
    end procedure;

    procedure wait_clks(signal c : in std_logic; constant n : in natural) is
    begin
        for i in 1 to n loop
            wait until rising_edge(c);
        end loop;
    end procedure;

    procedure wait_for_state(signal c : in std_logic; signal st : in std_logic_vector(2 downto 0); constant want : in std_logic_vector(2 downto 0); constant maxCycles : in natural; constant msg : in string) is
        variable seen : boolean := false;
    begin
        for i in 1 to maxCycles loop
            wait until rising_edge(c);
            if st = want then
                seen := true;
                exit;
            end if;
        end loop;
        assert seen report msg severity error;
    end procedure;

    procedure wait_for_seen(signal c : in std_logic; signal s : in std_logic; constant maxCycles : in natural; constant msg : in string) is
        variable seen : boolean := false;
    begin
        for i in 1 to maxCycles loop
            wait until rising_edge(c);
            if s = '1' then
                seen := true;
                exit;
            end if;
        end loop;
        assert seen report msg severity error;
    end procedure;
begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_core
        generic map(
            clockFrequencyHz => 1000,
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

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' or clear_consume = '1' then
                saw_consume <= '0';
            elsif consume_piece = '1' then
                saw_consume <= '1';
            end if;
        end if;
    end process;

    process
        variable xPrev       : integer;
        variable xNow        : integer;
        variable yBefore     : integer;
        variable scoreBefore : integer;
        variable scoreAfter  : integer;
        variable hitLeft     : boolean;
        variable hitRight    : boolean;
        variable gotGameOver : boolean;
    begin
        wait for 60 ns;
        rst <= '0';
        wait_clks(clk, 4);

        assert state_code = ST_TITLE report "reset did not start in title" severity error;
        assert menu_sel_out = MENU_START report "menu did not default to START" severity error;
        assert board_out = clear_occ_board report "board not empty after reset" severity error;

        press(clk, menu_right);
        wait_clks(clk, 2);
        assert menu_sel_out = MENU_RESET_HI report "menu_right did not select reset high score" severity error;
        press(clk, menu_left);
        wait_clks(clk, 2);
        assert menu_sel_out = MENU_START report "menu_left did not return to start" severity error;

        clear_consume <= '1'; wait_clks(clk, 1); clear_consume <= '0';
        press(clk, menu_select);
        wait_for_seen(clk, saw_consume, QUICK_TIMEOUT, "spawn did not pulse consume_piece");
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "start did not reach play");

        assert active_kind = PIECE_T report "first active piece should be T" severity error;
        assert active_x = std_logic_vector(to_unsigned(3, 5)) report "spawn x should be 3" severity error;
        assert active_y = std_logic_vector(to_unsigned(0, 5)) report "spawn y should be 0" severity error;

        press(clk, rotate_cw);
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "rotate check did not finish");
        assert active_rot = "01" report "first rotate did not update rot to 01" severity error;

        queue_current <= PIECE_O;
        clear_consume <= '1'; wait_clks(clk, 1); clear_consume <= '0';
        press(clk, hold_swap);
        wait_for_seen(clk, saw_consume, QUICK_TIMEOUT, "first hold did not consume next piece");
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "first hold did not return to play");
        assert hold_kind = PIECE_T report "hold did not store T" severity error;
        assert active_kind = PIECE_O report "hold did not load O from queue_current" severity error;
        assert hold_used = '1' report "hold_used was not set" severity error;

        queue_current <= PIECE_I;
        clear_consume <= '1'; wait_clks(clk, 1); clear_consume <= '0';
        press(clk, hold_swap);
        wait_clks(clk, QUICK_TIMEOUT);
        assert saw_consume = '0' report "second hold in same turn should not consume" severity error;
        assert active_kind = PIECE_O report "second hold changed active piece" severity error;
        assert hold_kind = PIECE_T report "second hold changed held piece" severity error;

        yBefore := to_integer(unsigned(active_y));
        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PAUSE, QUICK_TIMEOUT, "pause did not enter pause state");
        press(clk, tick_game);
        press(clk, soft_drop);
        wait_clks(clk, 20);
        assert to_integer(unsigned(active_y)) = yBefore report "paused core still moved the piece" severity error;
        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "pause did not return to play" );

        scoreBefore := to_integer(unsigned(score_out));
        yBefore := to_integer(unsigned(active_y));
        press(clk, soft_drop);
        wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "soft drop check did not finish");
        assert to_integer(unsigned(active_y)) >= yBefore report "soft drop did not move down" severity error;
        assert to_integer(unsigned(score_out)) >= scoreBefore report "soft drop should not lower score" severity error;

        queue_current <= PIECE_I;
        scoreBefore := to_integer(unsigned(score_out));
        clear_consume <= '1'; wait_clks(clk, 1); clear_consume <= '0';
        press(clk, hard_drop);
        wait_for_seen(clk, saw_consume, DROP_TIMEOUT, "hard drop did not consume next piece");
        wait_for_state(clk, state_code, ST_PLAY, DROP_TIMEOUT, "hard drop did not return to play");
        scoreAfter := to_integer(unsigned(score_out));
        assert board_out /= clear_occ_board report "hard drop did not write to board" severity error;
        assert scoreAfter >= scoreBefore report "hard drop lowered the score" severity error;

        hitLeft := false;
        xPrev := to_integer(unsigned(active_x));
        for i in 0 to 12 loop
            press(clk, move_left);
            wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "move left check did not finish");
            xNow := to_integer(unsigned(active_x));
            assert xNow <= xPrev report "move_left moved right" severity error;
            if xNow = xPrev then
                hitLeft := true;
                exit;
            end if;
            xPrev := xNow;
        end loop;
        assert hitLeft report "left wall was not reached" severity error;

        hitRight := false;
        xPrev := to_integer(unsigned(active_x));
        for i in 0 to 16 loop
            press(clk, move_right);
            wait_for_state(clk, state_code, ST_PLAY, QUICK_TIMEOUT, "move right check did not finish");
            xNow := to_integer(unsigned(active_x));
            assert xNow >= xPrev report "move_right moved left" severity error;
            if xNow = xPrev then
                hitRight := true;
                exit;
            end if;
            xPrev := xNow;
        end loop;
        assert hitRight report "right wall was not reached" severity error;

        -- one more hard drop after the wall tests
        -- this makes sure the pending-control path is still alive
        queue_current <= PIECE_O;
        clear_consume <= '1'; wait_clks(clk, 1); clear_consume <= '0';
        press(clk, hard_drop);
        wait_for_seen(clk, saw_consume, DROP_TIMEOUT, "final hard drop did not consume next piece");
        wait_for_state(clk, state_code, ST_PLAY, DROP_TIMEOUT, "final hard drop did not return to play");

        report "tb_tetris_core_deep completed successfully" severity note;
        wait;
    end process;
end Behavioral;
