library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tetris_renderer is
    port(
        vid           : in  std_logic;
        hcount        : in  std_logic_vector(9 downto 0);
        vcount        : in  std_logic_vector(9 downto 0);
        board_in      : in  board_flat_t;
        active_kind   : in  cell_t;
        active_rot    : in  std_logic_vector(1 downto 0);
        active_x      : in  std_logic_vector(4 downto 0);
        active_y      : in  std_logic_vector(4 downto 0);
        hold_kind     : in  cell_t;  -- kept so top-level wiring does not change
        next1_kind    : in  cell_t;
        next2_kind    : in  cell_t;
        next3_kind    : in  cell_t;
        state_code    : in  std_logic_vector(2 downto 0);
        menu_sel      : in  std_logic;
        score_in      : in  std_logic_vector(15 downto 0);  -- kept, not used
        last_score_in : in  std_logic_vector(15 downto 0);  -- kept, not used
        high_score_in : in  std_logic_vector(15 downto 0);  -- kept, not used
        lines_in      : in  std_logic_vector(9 downto 0);
        level_in      : in  std_logic_vector(3 downto 0);
        red           : out std_logic_vector(7 downto 0);
        green         : out std_logic_vector(7 downto 0);
        blue          : out std_logic_vector(7 downto 0)
    );
end tetris_renderer;

architecture Behavioral of tetris_renderer is
    constant BG_COL          : std_logic_vector(23 downto 0) := x"070B1C";
    constant PANEL_COL       : std_logic_vector(23 downto 0) := x"0B1030";
    constant FIELD_BG_COL    : std_logic_vector(23 downto 0) := x"040811";
    constant FIELD_BRD_COL   : std_logic_vector(23 downto 0) := x"5E6782";
    constant GRID_COL        : std_logic_vector(23 downto 0) := x"142145";
    constant BOX_BG_COL      : std_logic_vector(23 downto 0) := x"1B223A";
    constant BOX_BRD_COL     : std_logic_vector(23 downto 0) := x"8A94AA";
    constant TEXT_COL        : std_logic_vector(23 downto 0) := x"F4F4F4";
    constant OVERLAY_COL     : std_logic_vector(23 downto 0) := x"182033";
    constant OVERLAY_BRD_COL : std_logic_vector(23 downto 0) := x"9CA6BD";
    constant START_SEL_COL   : std_logic_vector(23 downto 0) := x"32B45A";
    constant RESET_SEL_COL   : std_logic_vector(23 downto 0) := x"D06B40";
    constant IDLE_SEL_COL    : std_logic_vector(23 downto 0) := x"6B7388";
    constant CELL_EDGE_COL   : std_logic_vector(23 downto 0) := x"1C2233";

    constant LEFT_PANEL_W    : integer := 160;
    constant RIGHT_PANEL_X   : integer := 500;

    constant FIELD_X0        : integer := 200;
    constant FIELD_Y0        : integer := 0;
    constant CELL_SIZE       : integer := 24;
    constant FIELD_W_PIX     : integer := BOARD_W * CELL_SIZE;
    constant FIELD_H_PIX     : integer := BOARD_H_VISIBLE * CELL_SIZE;

    constant BOX_X0          : integer := 518;
    constant BOX_W           : integer := 100;
    constant BOX_H           : integer := 54;
    constant NEXT1_Y0        : integer := 92;
    constant NEXT2_Y0        : integer := 212;
    constant NEXT3_Y0        : integer := 332;
begin
    process(vid, hcount, vcount, board_in, active_kind, active_rot, active_x, active_y,
            hold_kind, next1_kind, next2_kind, next3_kind, state_code, menu_sel,
            score_in, last_score_in, high_score_in, lines_in, level_in)
        variable xPix, yPix      : integer;
        variable boardX, boardY  : integer;
        variable localX, localY  : integer;
        variable drawColor       : std_logic_vector(23 downto 0);
        variable cellValue       : cell_t;
        variable ax, ay          : integer;
        variable digitVal        : integer;
        variable hx, hy          : integer;
        variable started         : boolean;
        variable selectedColor   : std_logic_vector(23 downto 0);

        procedure draw_letter(
            ch  : in character;
            x0  : in integer;
            y0  : in integer;
            sc  : in integer;
            col : in std_logic_vector(23 downto 0)
        ) is
        begin
            if xPix >= x0 and xPix < x0 + (3 * sc) and
               yPix >= y0 and yPix < y0 + (5 * sc) then
                if letter3x5_pixel(ch, (xPix - x0) / sc, (yPix - y0) / sc) = '1' then
                    drawColor := col;
                end if;
            end if;
        end procedure;

        procedure draw_digit_proc(
            value : in integer;
            x0    : in integer;
            y0    : in integer;
            sc    : in integer;
            col   : in std_logic_vector(23 downto 0)
        ) is
        begin
            if xPix >= x0 and xPix < x0 + (3 * sc) and
               yPix >= y0 and yPix < y0 + (5 * sc) then
                if digit3x5_pixel(value, (xPix - x0) / sc, (yPix - y0) / sc) = '1' then
                    drawColor := col;
                end if;
            end if;
        end procedure;

    begin
        drawColor := x"000000";
        xPix := to_integer(unsigned(hcount));
        yPix := to_integer(unsigned(vcount));
        ax := to_integer(unsigned(active_x));
        ay := to_integer(unsigned(active_y));

        if vid = '1' then
            drawColor := BG_COL;

            -- Left panel
            if xPix < LEFT_PANEL_W then
                drawColor := PANEL_COL;
            end if;

            -- Right panel
            if xPix >= RIGHT_PANEL_X then
                drawColor := PANEL_COL;
            end if;

            -- Field border
            if xPix >= FIELD_X0 - 2 and xPix < FIELD_X0 + FIELD_W_PIX + 2 and
               yPix >= FIELD_Y0 and yPix < FIELD_Y0 + FIELD_H_PIX then
                drawColor := FIELD_BRD_COL;
            end if;

            -- Field contents
            if xPix >= FIELD_X0 and xPix < FIELD_X0 + FIELD_W_PIX and
               yPix >= FIELD_Y0 and yPix < FIELD_Y0 + FIELD_H_PIX then

                boardX := (xPix - FIELD_X0) / CELL_SIZE;
                boardY := (yPix - FIELD_Y0) / CELL_SIZE;
                localX := (xPix - FIELD_X0) mod CELL_SIZE;
                localY := (yPix - FIELD_Y0) mod CELL_SIZE;

                cellValue := get_cell(board_in, boardX, boardY + 2);

                if state_code = ST_PLAY or state_code = ST_PAUSE then
                    for py in 0 to 3 loop
                        for px in 0 to 3 loop
                            if piece_cell(active_kind, active_rot, px, py) = '1' then
                                if (ax + px) = boardX and (ay + py - 2) = boardY then
                                    cellValue := active_kind;
                                end if;
                            end if;
                        end loop;
                    end loop;
                end if;

                if cellValue /= PIECE_NONE then
                    if localX >= 2 and localX < CELL_SIZE - 2 and localY >= 2 and localY < CELL_SIZE - 2 then
                        drawColor := piece_color24(cellValue);
                    else
                        drawColor := CELL_EDGE_COL;
                    end if;
                else
                    if localX = 0 or localY = 0 then
                        drawColor := GRID_COL;
                    else
                        drawColor := FIELD_BG_COL;
                    end if;
                end if;
            end if;

            -- Left panel: LINES
            draw_letter('L', 50, 132, 3, TEXT_COL);
            draw_letter('I', 62, 132, 3, TEXT_COL);
            draw_letter('N', 74, 132, 3, TEXT_COL);
            draw_letter('E', 86, 132, 3, TEXT_COL);
            draw_letter('S', 98, 132, 3, TEXT_COL);

            -- Left panel: LEVEL
            draw_letter('L', 50, 238, 3, TEXT_COL);
            draw_letter('E', 62, 238, 3, TEXT_COL);
            draw_letter('V', 74, 238, 3, TEXT_COL);
            draw_letter('E', 86, 238, 3, TEXT_COL);
            draw_letter('L', 98, 238, 3, TEXT_COL);

            -- Lines
            started := false;
            for idx in 0 to 2 loop
                digitVal := (to_integer(unsigned(lines_in)) / (10 ** (2 - idx))) mod 10;
                if digitVal /= 0 or idx = 2 or started then
                    started := true;
                    draw_digit_proc(digitVal, 56 + idx * 16, 162, 4, TEXT_COL);
                end if;
            end loop;

            -- Level
            started := false;
            for idx in 0 to 1 loop
                digitVal := (to_integer(unsigned(level_in)) / (10 ** (1 - idx))) mod 10;
                if digitVal /= 0 or idx = 1 or started then
                    started := true;
                    draw_digit_proc(digitVal, 64 + idx * 16, 268, 4, TEXT_COL);
                end if;
            end loop;

            -- Right panel: NEXT label only
            draw_letter('N', 534, 28, 3, TEXT_COL);
            draw_letter('E', 546, 28, 3, TEXT_COL);
            draw_letter('X', 558, 28, 3, TEXT_COL);
            draw_letter('T', 570, 28, 3, TEXT_COL);

            -- Next 1
            if xPix >= BOX_X0 and xPix < BOX_X0 + BOX_W and
               yPix >= NEXT1_Y0 and yPix < NEXT1_Y0 + BOX_H then
                drawColor := BOX_BG_COL;
                if xPix = BOX_X0 or xPix = BOX_X0 + BOX_W - 1 or
                   yPix = NEXT1_Y0 or yPix = NEXT1_Y0 + BOX_H - 1 then
                    drawColor := BOX_BRD_COL;
                end if;

                hx := (xPix - (BOX_X0 + 24)) / 4;
                hy := (yPix - (NEXT1_Y0 + 14)) / 4;
                if piece_icon_pixel(next1_kind, hx, hy) = '1' then
                    drawColor := piece_color24(next1_kind);
                end if;
            end if;

            -- Next 2
            if xPix >= BOX_X0 and xPix < BOX_X0 + BOX_W and
               yPix >= NEXT2_Y0 and yPix < NEXT2_Y0 + BOX_H then
                drawColor := BOX_BG_COL;
                if xPix = BOX_X0 or xPix = BOX_X0 + BOX_W - 1 or
                   yPix = NEXT2_Y0 or yPix = NEXT2_Y0 + BOX_H - 1 then
                    drawColor := BOX_BRD_COL;
                end if;

                hx := (xPix - (BOX_X0 + 24)) / 4;
                hy := (yPix - (NEXT2_Y0 + 14)) / 4;
                if piece_icon_pixel(next2_kind, hx, hy) = '1' then
                    drawColor := piece_color24(next2_kind);
                end if;
            end if;

            -- Next 3
            if xPix >= BOX_X0 and xPix < BOX_X0 + BOX_W and
               yPix >= NEXT3_Y0 and yPix < NEXT3_Y0 + BOX_H then
                drawColor := BOX_BG_COL;
                if xPix = BOX_X0 or xPix = BOX_X0 + BOX_W - 1 or
                   yPix = NEXT3_Y0 or yPix = NEXT3_Y0 + BOX_H - 1 then
                    drawColor := BOX_BRD_COL;
                end if;

                hx := (xPix - (BOX_X0 + 24)) / 4;
                hy := (yPix - (NEXT3_Y0 + 14)) / 4;
                if piece_icon_pixel(next3_kind, hx, hy) = '1' then
                    drawColor := piece_color24(next3_kind);
                end if;
            end if;

            -- Title overlay
            if state_code = ST_TITLE then
                if xPix >= 210 and xPix < 430 and yPix >= 150 and yPix < 312 then
                    drawColor := OVERLAY_COL;
                    if xPix = 210 or xPix = 429 or yPix = 150 or yPix = 311 then
                        drawColor := OVERLAY_BRD_COL;
                    end if;
                end if;

                draw_letter('T', 250, 172, 6, TEXT_COL);
                draw_letter('E', 274, 172, 6, TEXT_COL);
                draw_letter('T', 298, 172, 6, TEXT_COL);
                draw_letter('R', 322, 172, 6, TEXT_COL);
                draw_letter('I', 346, 172, 6, TEXT_COL);
                draw_letter('S', 370, 172, 6, TEXT_COL);

                if menu_sel = MENU_START then
                    selectedColor := START_SEL_COL;
                else
                    selectedColor := IDLE_SEL_COL;
                end if;

                if xPix >= 244 and xPix < 396 and yPix >= 236 and yPix < 272 then
                    drawColor := x"222A3E";
                    if xPix = 244 or xPix = 395 or yPix = 236 or yPix = 271 then
                        drawColor := selectedColor;
                    end if;
                end if;

                draw_letter('S', 286, 246, 3, TEXT_COL);
                draw_letter('T', 298, 246, 3, TEXT_COL);
                draw_letter('A', 310, 246, 3, TEXT_COL);
                draw_letter('R', 322, 246, 3, TEXT_COL);
                draw_letter('T', 334, 246, 3, TEXT_COL);

            elsif state_code = ST_GAMEOVR then
                if xPix >= 220 and xPix < 420 and yPix >= 184 and yPix < 248 then
                    drawColor := OVERLAY_COL;
                    if xPix = 220 or xPix = 419 or yPix = 184 or yPix = 247 then
                        drawColor := OVERLAY_BRD_COL;
                    end if;
                end if;

                draw_letter('O', 262, 198, 4, TEXT_COL);
                draw_letter('V', 278, 198, 4, TEXT_COL);
                draw_letter('E', 294, 198, 4, TEXT_COL);
                draw_letter('R', 310, 198, 4, TEXT_COL);

            elsif state_code = ST_PAUSE then
                if xPix >= 220 and xPix < 420 and yPix >= 196 and yPix < 252 then
                    drawColor := OVERLAY_COL;
                    if xPix = 220 or xPix = 419 or yPix = 196 or yPix = 251 then
                        drawColor := OVERLAY_BRD_COL;
                    end if;
                end if;

                draw_letter('P', 250, 210, 4, TEXT_COL);
                draw_letter('A', 266, 210, 4, TEXT_COL);
                draw_letter('U', 282, 210, 4, TEXT_COL);
                draw_letter('S', 298, 210, 4, TEXT_COL);
                draw_letter('E', 314, 210, 4, TEXT_COL);
            end if;
        end if;

        red   <= drawColor(23 downto 16);
        green <= drawColor(15 downto 8);
        blue  <= drawColor(7 downto 0);
    end process;
end Behavioral;