library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

-- renderer pixel test
-- checks field pixels hold box right next queue and overlays
-- for mini pieces, scan the icon area instead of trusting one exact pixel

entity tb_tetris_renderer is
end tb_tetris_renderer;

architecture Behavioral of tb_tetris_renderer is
    signal vid           : std_logic := '1';
    signal hcount        : std_logic_vector(9 downto 0) := (others => '0');
    signal vcount        : std_logic_vector(9 downto 0) := (others => '0');

    signal board_in      : board_occ_t := clear_occ_board;

    signal active_kind   : std_logic_vector(2 downto 0) := PIECE_T;
    signal active_rot    : std_logic_vector(1 downto 0) := "00";
    signal active_x      : std_logic_vector(4 downto 0) := std_logic_vector(to_signed(3, 5));
    signal active_y      : std_logic_vector(4 downto 0) := std_logic_vector(to_unsigned(2, 5));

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

    constant BLACK16 : std_logic_vector(15 downto 0) := x"0000";

    function rgb_value(
        r : std_logic_vector(4 downto 0);
        g : std_logic_vector(5 downto 0);
        b : std_logic_vector(4 downto 0)
    ) return std_logic_vector is
    begin
        return r & g & b;
    end function;

    procedure sample_pixel(
        signal hx  : out std_logic_vector(9 downto 0);
        signal vy  : out std_logic_vector(9 downto 0);
        constant x : in integer;
        constant y : in integer
    ) is
    begin
        hx <= std_logic_vector(to_unsigned(x, 10));
        vy <= std_logic_vector(to_unsigned(y, 10));
        wait for 10 ns;
    end procedure;

    procedure assert_color_in_region(
        signal hx       : out std_logic_vector(9 downto 0);
        signal vy       : out std_logic_vector(9 downto 0);
        signal r        : in std_logic_vector(4 downto 0);
        signal g        : in std_logic_vector(5 downto 0);
        signal b        : in std_logic_vector(4 downto 0);
        constant x0     : in integer;
        constant y0     : in integer;
        constant x1     : in integer;
        constant y1     : in integer;
        constant expect : in std_logic_vector(15 downto 0);
        constant msg    : in string
    ) is
        variable found : boolean := false;
    begin
        -- sample every 4 pixels so the sim stays quick
        for yy in y0 to y1 loop
            if ((yy - y0) mod 4) = 0 then
                for xx in x0 to x1 loop
                    if ((xx - x0) mod 4) = 0 then
                        hx <= std_logic_vector(to_unsigned(xx, 10));
                        vy <= std_logic_vector(to_unsigned(yy, 10));
                        wait for 10 ns;

                        if rgb_value(r, g, b) = expect then
                            found := true;
                            exit;
                        end if;
                    end if;
                end loop;
            end if;

            if found then
                exit;
            end if;
        end loop;

        assert found report msg severity error;
    end procedure;

    procedure assert_visible_in_region(
        signal hx   : out std_logic_vector(9 downto 0);
        signal vy   : out std_logic_vector(9 downto 0);
        signal r    : in std_logic_vector(4 downto 0);
        signal g    : in std_logic_vector(5 downto 0);
        signal b    : in std_logic_vector(4 downto 0);
        constant x0 : in integer;
        constant y0 : in integer;
        constant x1 : in integer;
        constant y1 : in integer;
        constant msg: in string
    ) is
        variable found : boolean := false;
    begin
        for yy in y0 to y1 loop
            if ((yy - y0) mod 4) = 0 then
                for xx in x0 to x1 loop
                    if ((xx - x0) mod 4) = 0 then
                        hx <= std_logic_vector(to_unsigned(xx, 10));
                        vy <= std_logic_vector(to_unsigned(yy, 10));
                        wait for 10 ns;

                        if rgb_value(r, g, b) /= BLACK16 then
                            found := true;
                            exit;
                        end if;
                    end if;
                end loop;
            end if;

            if found then
                exit;
            end if;
        end loop;

        assert found report msg severity error;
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
        variable testBoard : board_occ_t;
    begin
        -- blanking should force black
        vid <= '0';
        sample_pixel(hcount, vcount, 20, 20);

        assert rgb_value(red, green, blue) = BLACK16
            report "blanking did not output black"
            severity error;

        vid <= '1';
        state_code <= ST_PLAY;

        -- active T piece center pixel
        sample_pixel(hcount, vcount, 200 + (4 * 24) + 8, 0 + (1 * 24) + 8);

        assert rgb_value(red, green, blue) = piece_color16(PIECE_T)
            report "active T piece did not draw with T color"
            severity error;

        -- locked board cell
        -- board row 2 maps to visible row 0
        testBoard := clear_occ_board;
        testBoard := set_occ(testBoard, 0, 2, '1');
        board_in <= testBoard;

        sample_pixel(hcount, vcount, 200 + 8, 0 + 8);

        assert rgb_value(red, green, blue) /= BLACK16
            report "locked board cell was not rendered"
            severity error;

        -- left side HOLD box
        -- scan the box because the mini icon has empty pixels
        assert_color_in_region(
            hcount, vcount, red, green, blue,
            30, 92, 120, 170,
            piece_color16(PIECE_L),
            "left HOLD box did not render hold piece color"
        );

        -- right side NEXT queue
        -- scan each queue region instead of checking one fragile pixel
        assert_color_in_region(
            hcount, vcount, red, green, blue,
            518, 92, 620, 170,
            piece_color16(PIECE_I),
            "right next1 box did not render next1 piece color"
        );

        assert_color_in_region(
            hcount, vcount, red, green, blue,
            518, 185, 620, 285,
            piece_color16(PIECE_O),
            "right next2 box did not render next2 piece color"
        );

        assert_color_in_region(
            hcount, vcount, red, green, blue,
            518, 278, 620, 390,
            piece_color16(PIECE_Z),
            "right next3 box did not render next3 piece color"
        );

        -- title overlay should draw something visible
        state_code <= ST_TITLE;

        assert_visible_in_region(
            hcount, vcount, red, green, blue,
            220, 140, 420, 260,
            "title overlay region was black"
        );

        -- pause overlay should draw something visible
        state_code <= ST_PAUSE;

        assert_visible_in_region(
            hcount, vcount, red, green, blue,
            220, 180, 420, 280,
            "pause overlay region was black"
        );

        -- game over overlay should draw something visible
        state_code <= ST_GAMEOVR;

        assert_visible_in_region(
            hcount, vcount, red, green, blue,
            220, 150, 430, 300,
            "game over overlay region was black"
        );

        report "tb_tetris_renderer completed successfully" severity note;
        wait;
    end process;

end Behavioral;