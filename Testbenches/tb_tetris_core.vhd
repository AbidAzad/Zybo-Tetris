library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

-- core smoke test
-- starts the game and checks the main gameplay controls

entity tb_tetris_core is
end tb_tetris_core;

architecture Behavioral of tb_tetris_core is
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

    procedure press(signal c : in std_logic; signal s : out std_logic) is
    begin
        wait until falling_edge(c);
        s <= '1';
        wait until rising_edge(c);
        wait until falling_edge(c);
        s <= '0';
        wait until rising_edge(c);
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

    process
        variable oldX : integer;
        variable oldY : integer;
    begin
        wait for 50 ns;
        rst <= '0';
        wait until rising_edge(clk);

        assert state_code = ST_TITLE report "core did not reset to title" severity error;
        assert board_out = clear_occ_board report "board did not clear on reset" severity error;

        press(clk, menu_right);
        wait until rising_edge(clk);
        assert menu_sel_out = MENU_RESET_HI report "menu did not toggle to reset high score" severity error;

        press(clk, menu_left);
        wait until rising_edge(clk);
        assert menu_sel_out = MENU_START report "menu did not toggle back to start" severity error;

        press(clk, menu_select);
        wait_for_state(clk, state_code, ST_PLAY, 80, "core did not enter play state");
        assert active_kind = PIECE_T report "spawn did not load queue_current" severity error;

        oldX := to_integer(unsigned(active_x));
        press(clk, move_left);
        wait_for_state(clk, state_code, ST_PLAY, 80, "move_left did not return to play");
        assert to_integer(unsigned(active_x)) <= oldX report "move_left increased active_x" severity error;

        press(clk, rotate_cw);
        wait_for_state(clk, state_code, ST_PLAY, 80, "rotate did not return to play");
        assert active_rot = "01" report "rotate_cw did not rotate once" severity error;

        oldY := to_integer(unsigned(active_y));
        press(clk, soft_drop);
        wait_for_state(clk, state_code, ST_PLAY, 80, "soft_drop did not return to play");
        assert to_integer(unsigned(active_y)) >= oldY report "soft_drop did not move the piece down" severity error;

        press(clk, hold_swap);
        wait_for_state(clk, state_code, ST_PLAY, 100, "hold_swap did not return to play");
        assert hold_kind = PIECE_T report "hold did not store first active piece" severity error;

        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PAUSE, 40, "pause_toggle did not enter pause" );
        press(clk, pause_toggle);
        wait_for_state(clk, state_code, ST_PLAY, 40, "pause_toggle did not leave pause" );

        press(clk, hard_drop);
        wait_for_state(clk, state_code, ST_PLAY, 2000, "hard_drop did not finish and return to play" );
        assert board_out /= clear_occ_board report "hard drop did not lock anything onto the board" severity error;

        report "tb_tetris_core completed successfully" severity note;
        wait;
    end process;
end Behavioral;
