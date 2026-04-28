library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- integrated system smoke test
-- connects the main blocks without board pins

entity tb_tetris_system is
end tb_tetris_system;

architecture Behavioral of tb_tetris_system is
    -- local test signals
    signal clk          : std_logic := '0';
    signal rst          : std_logic := '1';

    signal menu_left    : std_logic := '0';
    signal menu_right   : std_logic := '0';
    signal menu_select  : std_logic := '0';
    signal move_left    : std_logic := '0';
    signal move_right   : std_logic := '0';
    signal rotate_cw    : std_logic := '0';
    signal soft_drop    : std_logic := '0';
    signal hard_drop    : std_logic := '0';
    signal hold_swap    : std_logic := '0';
    signal pause_toggle : std_logic := '0';

    signal tick_game    : std_logic;
    signal q0           : cell_t;
    signal q1           : cell_t;
    signal q2           : cell_t;
    signal q3           : cell_t;
    signal consume      : std_logic;

    signal boardValue    : board_flat_t;
    signal activePiece   : cell_t;
    signal activeRotation    : std_logic_vector(1 downto 0);
    signal activeXValue      : std_logic_vector(4 downto 0);
    signal activeYValue      : std_logic_vector(4 downto 0);
    signal heldPiece     : cell_t;
    signal holdUsedFlag     : std_logic;
    signal stateCodeValue    : std_logic_vector(2 downto 0);
    signal menuChoice      : std_logic;
    signal scoreValue     : std_logic_vector(15 downto 0);
    signal lastScoreValue : std_logic_vector(15 downto 0);
    signal highScoreValue : std_logic_vector(15 downto 0);
    signal linesValue     : std_logic_vector(9 downto 0);
    signal levelValue     : std_logic_vector(3 downto 0);

    signal hcount       : std_logic_vector(9 downto 0);
    signal vcount       : std_logic_vector(9 downto 0);
    signal vid          : std_logic;
    signal hs           : std_logic;
    signal vs           : std_logic;
    signal red          : std_logic_vector(4 downto 0);
    signal green        : std_logic_vector(5 downto 0);
    signal blue         : std_logic_vector(4 downto 0);
begin
    clk <= not clk after 5 ns;

    queue_inst : entity work.tetris_piece_gen
        port map(
            clk         => clk,
            rst         => rst,
            advance     => consume,
            current_out => q0,
            next1_out   => q1,
            next2_out   => q2,
            next3_out   => q3
        );

    tick_inst : entity work.tetris_tick_gen
        generic map(
            inputFrequencyHz => 100
        )
        port map(
            clk       => clk,
            rst       => rst,
            level     => levelValue,
            tick_game => tick_game
        );

    core_inst : entity work.tetris_core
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
            queue_current  => q0,
            queue_next1    => q1,
            queue_next2    => q2,
            queue_next3    => q3,
            consume_piece  => consume,
            board_out      => boardValue,
            active_kind    => activePiece,
            active_rot     => activeRotation,
            active_x       => activeXValue,
            active_y       => activeYValue,
            hold_kind      => heldPiece,
            hold_used      => holdUsedFlag,
            state_code     => stateCodeValue,
            menu_sel_out   => menuChoice,
            score_out      => scoreValue,
            last_score_out => lastScoreValue,
            high_score_out => highScoreValue,
            lines_out      => linesValue,
            level_out      => levelValue
        );

    vga_inst : entity work.vga_ctrl
        port map(
            clk    => clk,
            en     => '1',
            hcount => hcount,
            vcount => vcount,
            vid    => vid,
            hs     => hs,
            vs     => vs
        );

    renderer_inst : entity work.tetris_renderer
        port map(
            vid           => vid,
            hcount        => hcount,
            vcount        => vcount,
            board_in      => boardValue,
            active_kind   => activePiece,
            active_rot    => activeRotation,
            active_x      => activeXValue,
            active_y      => activeYValue,
            hold_kind     => heldPiece,
            next1_kind    => q1,
            next2_kind    => q2,
            next3_kind    => q3,
            state_code    => stateCodeValue,
            menu_sel      => menuChoice,
            score_in      => scoreValue,
            last_score_in => lastScoreValue,
            high_score_in => highScoreValue,
            lines_in      => linesValue,
            level_in      => levelValue,
            red           => red,
            green         => green,
            blue          => blue
        );

    -- stimulus process
    process
    begin
        -- release reset and drive the test
        wait for 30 ns;
        rst <= '0';

        -- title menu start
        menu_select <= '1'; wait for 10 ns; menu_select <= '0'; wait for 100 ns;

        -- live gameplay controls
        move_left <= '1'; wait for 10 ns; move_left <= '0'; wait for 80 ns;
        rotate_cw <= '1'; wait for 10 ns; rotate_cw <= '0'; wait for 80 ns;
        soft_drop <= '1'; wait for 10 ns; soft_drop <= '0'; wait for 80 ns;
        hard_drop <= '1'; wait for 10 ns; hard_drop <= '0'; wait for 100 ns;

        pause_toggle <= '1'; wait for 10 ns; pause_toggle <= '0'; wait for 100 ns;
        pause_toggle <= '1'; wait for 10 ns; pause_toggle <= '0'; wait for 100 ns;

        wait;
    end process;
end Behavioral;
