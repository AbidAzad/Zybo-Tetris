library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- renderer spot check test
-- samples several pixel positions and display states

entity tb_tetris_renderer is
end tb_tetris_renderer;

architecture Behavioral of tb_tetris_renderer is
    signal hcount        : std_logic_vector(9 downto 0) := (others => '0');
    signal vcount        : std_logic_vector(9 downto 0) := (others => '0');
    signal vid           : std_logic := '1';
    signal boardIn       : board_flat_t := clear_board;
    signal red           : std_logic_vector(4 downto 0);
    signal green         : std_logic_vector(5 downto 0);
    signal blue          : std_logic_vector(4 downto 0);
    signal stateCodeValue     : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuChoice       : std_logic := MENU_START;
begin
    -- device under test
    dut : entity work.tetris_renderer
        port map(
            vid           => vid,
            hcount        => hcount,
            vcount        => vcount,
            board_in      => boardIn,
            active_kind   => PIECE_T,
            active_rot    => "00",
            active_x      => std_logic_vector(to_unsigned(3,5)),
            active_y      => std_logic_vector(to_unsigned(4,5)),
            hold_kind     => PIECE_I,
            next1_kind    => PIECE_O,
            next2_kind    => PIECE_S,
            next3_kind    => PIECE_L,
            state_code    => stateCodeValue,
            menu_sel      => menuChoice,
            score_in      => x"04D2",
            last_score_in => x"01F4",
            high_score_in => x"0A00",
            lines_in      => std_logic_vector(to_unsigned(12,10)),
            level_in      => std_logic_vector(to_unsigned(3,4)),
            red           => red,
            green         => green,
            blue          => blue
        );

    -- stimulus process
    process
        variable temp : board_flat_t;
    begin
        temp := clear_board;
        temp := set_cell(temp, 0, 21, PIECE_I);
        temp := set_cell(temp, 1, 21, PIECE_O);
        temp := set_cell(temp, 2, 21, PIECE_T);
        temp := set_cell(temp, 3, 21, PIECE_S);
        temp := set_cell(temp, 4, 21, PIECE_Z);
        temp := set_cell(temp, 5, 21, PIECE_J);
        temp := set_cell(temp, 6, 21, PIECE_L);
        boardIn <= temp;

        hcount <= std_logic_vector(to_unsigned(320,10));
        vcount <= std_logic_vector(to_unsigned(180,10));
        -- release reset and drive the test
        wait for 20 ns;

        stateCodeValue <= ST_TITLE;
        menuChoice <= MENU_START;
        hcount <= std_logic_vector(to_unsigned(250,10));
        vcount <= std_logic_vector(to_unsigned(210,10));
        wait for 20 ns;

        stateCodeValue <= ST_TITLE;
        menuChoice <= MENU_RESET_HI;
        hcount <= std_logic_vector(to_unsigned(250,10));
        vcount <= std_logic_vector(to_unsigned(250,10));
        wait for 20 ns;

        stateCodeValue <= ST_PLAY;
        hcount <= std_logic_vector(to_unsigned(120,10));
        vcount <= std_logic_vector(to_unsigned(100,10));
        wait for 20 ns;

        stateCodeValue <= ST_GAMEOVR;
        hcount <= std_logic_vector(to_unsigned(250,10));
        vcount <= std_logic_vector(to_unsigned(140,10));
        wait;
    end process;
end Behavioral;
