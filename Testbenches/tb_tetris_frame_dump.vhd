library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;
use work.tetris_pkg.ALL;

entity tb_tetris_frame_dump is
end tb_tetris_frame_dump;

architecture Behavioral of tb_tetris_frame_dump is
    signal hcount        : std_logic_vector(9 downto 0) := (others => '0');
    signal vcount        : std_logic_vector(9 downto 0) := (others => '0');
    signal vid           : std_logic := '1';
    signal boardIn       : board_flat_t := clear_board;
    signal red           : std_logic_vector(7 downto 0);
    signal green         : std_logic_vector(7 downto 0);
    signal blue          : std_logic_vector(7 downto 0);
    signal stateCode     : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuSel       : std_logic := MENU_START;
begin
    dut : entity work.tetris_renderer
        port map(
            vid           => vid,
            hcount        => hcount,
            vcount        => vcount,
            board_in      => boardIn,
            active_kind   => PIECE_T,
            active_rot    => "01",
            active_x      => std_logic_vector(to_unsigned(4,5)),
            active_y      => std_logic_vector(to_unsigned(16,5)),
            hold_kind     => PIECE_I,
            next1_kind    => PIECE_O,
            next2_kind    => PIECE_S,
            next3_kind    => PIECE_L,
            state_code    => stateCode,
            menu_sel      => menuSel,
            score_in      => x"04D2",
            last_score_in => x"0210",
            high_score_in => x"0800",
            lines_in      => std_logic_vector(to_unsigned(12,10)),
            level_in      => std_logic_vector(to_unsigned(3,4)),
            red           => red,
            green         => green,
            blue          => blue
        );

    process
        file ppmFile  : text open write_mode is "tetris_frame.ppm";
        variable row  : line;
        variable temp : board_flat_t;
    begin
        temp := clear_board;

        for x in 0 to 9 loop
            temp := set_cell(temp, x, 21, PIECE_O);
        end loop;
        temp := set_cell(temp, 4, 20, PIECE_T);
        temp := set_cell(temp, 5, 20, PIECE_T);
        temp := set_cell(temp, 6, 20, PIECE_T);
        temp := set_cell(temp, 5, 19, PIECE_T);
        temp := set_cell(temp, 0, 20, PIECE_L);
        temp := set_cell(temp, 1, 20, PIECE_L);
        temp := set_cell(temp, 2, 20, PIECE_L);
        temp := set_cell(temp, 2, 19, PIECE_L);
        boardIn <= temp;
        stateCode <= ST_PLAY;

        write(row, string'("P3"));
        writeline(ppmFile, row);
        write(row, string'("640 480"));
        writeline(ppmFile, row);
        write(row, string'("255"));
        writeline(ppmFile, row);

        wait for 20 ns;

        for y in 0 to 479 loop
            for x in 0 to 639 loop
                hcount <= std_logic_vector(to_unsigned(x, 10));
                vcount <= std_logic_vector(to_unsigned(y, 10));
                wait for 1 ns;
                write(row, integer'image(to_integer(unsigned(red))) & " " &
                                 integer'image(to_integer(unsigned(green))) & " " &
                                 integer'image(to_integer(unsigned(blue))) & " ");
            end loop;
            writeline(ppmFile, row);
        end loop;

        wait;
    end process;
end Behavioral;