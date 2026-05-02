library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;
use work.tetris_pkg.ALL;

-- renderer frame dump
-- creates tetris_frame_play.ppm and tetris_frame_gameover.ppm
-- useful for checking the full screen without using the board

entity tb_tetris_frame_dump is
end tb_tetris_frame_dump;

architecture Behavioral of tb_tetris_frame_dump is
    signal vid           : std_logic := '1';
    signal hcount        : std_logic_vector(9 downto 0) := (others => '0');
    signal vcount        : std_logic_vector(9 downto 0) := (others => '0');

    signal board_in      : board_occ_t := clear_occ_board;

    signal active_kind   : std_logic_vector(2 downto 0) := PIECE_T;
    signal active_rot    : std_logic_vector(1 downto 0) := "00";
    signal active_x      : std_logic_vector(4 downto 0) := std_logic_vector(to_signed(3, 5));
    signal active_y      : std_logic_vector(4 downto 0) := std_logic_vector(to_unsigned(4, 5));

    signal hold_kind     : std_logic_vector(2 downto 0) := PIECE_L;
    signal next1_kind    : std_logic_vector(2 downto 0) := PIECE_I;
    signal next2_kind    : std_logic_vector(2 downto 0) := PIECE_O;
    signal next3_kind    : std_logic_vector(2 downto 0) := PIECE_Z;

    signal state_code    : std_logic_vector(2 downto 0) := ST_PLAY;
    signal menu_sel      : std_logic := MENU_START;

    signal score_in      : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(120, 16));
    signal last_score_in : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(450, 16));
    signal high_score_in : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(1200, 16));
    signal lines_in      : std_logic_vector(9 downto 0) := std_logic_vector(to_unsigned(3, 10));
    signal level_in      : std_logic_vector(3 downto 0) := x"2";

    signal red           : std_logic_vector(4 downto 0);
    signal green         : std_logic_vector(5 downto 0);
    signal blue          : std_logic_vector(4 downto 0);

    procedure write_pixel(
        variable row       : inout line;
        constant r         : in std_logic_vector(4 downto 0);
        constant g         : in std_logic_vector(5 downto 0);
        constant b         : in std_logic_vector(4 downto 0);
        constant lastPixel : in boolean
    ) is
        variable red8   : std_logic_vector(7 downto 0);
        variable green8 : std_logic_vector(7 downto 0);
        variable blue8  : std_logic_vector(7 downto 0);
    begin
        -- expand 5-6-5 color into 8-bit PPM values
        red8   := r & r(4 downto 2);
        green8 := g & g(5 downto 4);
        blue8  := b & b(4 downto 2);

        write(row, to_integer(unsigned(red8)));
        write(row, string'(" "));
        write(row, to_integer(unsigned(green8)));
        write(row, string'(" "));
        write(row, to_integer(unsigned(blue8)));

        if not lastPixel then
            write(row, string'(" "));
        end if;
    end procedure;

begin
    dut : entity work.tetris_renderer
        port map(
            vid           => vid,
            hcount        => hcount,
            vcount        => vcount,
            board_in      => board_in,
            active_kind   => active_kind,
            active_rot    => active_rot,
            active_x      => active_x,
            active_y      => active_y,
            hold_kind     => hold_kind,
            next1_kind    => next1_kind,
            next2_kind    => next2_kind,
            next3_kind    => next3_kind,
            state_code    => state_code,
            menu_sel      => menu_sel,
            score_in      => score_in,
            last_score_in => last_score_in,
            high_score_in => high_score_in,
            lines_in      => lines_in,
            level_in      => level_in,
            red           => red,
            green         => green,
            blue          => blue
        );

    process
        file playFile     : text open write_mode is "tetris_frame_play.ppm";
        file gameOverFile : text open write_mode is "tetris_frame_gameover.ppm";

        variable row       : line;
        variable tempBoard : board_occ_t;
    begin
        -- build a simple bottom row so the play frame has locked cells
        tempBoard := clear_occ_board;

        for x in 0 to BOARD_W - 1 loop
            tempBoard := set_occ(tempBoard, x, BOARD_H_TOTAL - 1, '1');
        end loop;

        board_in <= tempBoard;

        -- dump normal gameplay frame
        write(row, string'("P3"));
        writeline(playFile, row);

        write(row, string'("640 480"));
        writeline(playFile, row);

        write(row, string'("255"));
        writeline(playFile, row);

        state_code <= ST_PLAY;
        wait for 10 ns;

        for y in 0 to 479 loop
            for x in 0 to 639 loop
                hcount <= std_logic_vector(to_unsigned(x, 10));
                vcount <= std_logic_vector(to_unsigned(y, 10));
                wait for 1 ns;

                write_pixel(row, red, green, blue, x = 639);
            end loop;

            writeline(playFile, row);
        end loop;

        -- dump game over frame
        write(row, string'("P3"));
        writeline(gameOverFile, row);

        write(row, string'("640 480"));
        writeline(gameOverFile, row);

        write(row, string'("255"));
        writeline(gameOverFile, row);

        state_code <= ST_GAMEOVR;
        wait for 10 ns;

        for y in 0 to 479 loop
            for x in 0 to 639 loop
                hcount <= std_logic_vector(to_unsigned(x, 10));
                vcount <= std_logic_vector(to_unsigned(y, 10));
                wait for 1 ns;

                write_pixel(row, red, green, blue, x = 639);
            end loop;

            writeline(gameOverFile, row);
        end loop;

        report "tb_tetris_frame_dump completed successfully and wrote PPM files" severity note;
        wait;
    end process;

end Behavioral;