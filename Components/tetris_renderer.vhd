-- tetris_renderer
-- draws the VGA frame from the board and game state
-- left side is hold only
-- right side is next queue
-- active_x is signed so rotated pieces can show correctly at the left wall

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tetris_renderer is
    port(
        vid           : in  std_logic;
        hcount        : in  std_logic_vector(9 downto 0);
        vcount        : in  std_logic_vector(9 downto 0);
        board_in      : in  std_logic_vector(219 downto 0);
        active_kind   : in  std_logic_vector(2 downto 0);
        active_rot    : in  std_logic_vector(1 downto 0);
        active_x      : in  std_logic_vector(4 downto 0);
        active_y      : in  std_logic_vector(4 downto 0);
        hold_kind     : in  std_logic_vector(2 downto 0); 
        next1_kind    : in  std_logic_vector(2 downto 0);
        next2_kind    : in  std_logic_vector(2 downto 0);
        next3_kind    : in  std_logic_vector(2 downto 0);
        state_code    : in  std_logic_vector(2 downto 0);
        menu_sel      : in  std_logic;
        score_in      : in  std_logic_vector(15 downto 0); -- kept for the same interface
        last_score_in : in  std_logic_vector(15 downto 0); -- kept for the same interface
        high_score_in : in  std_logic_vector(15 downto 0); -- kept for the same interface
        lines_in      : in  std_logic_vector(9 downto 0);
        level_in      : in  std_logic_vector(3 downto 0);
        red           : out std_logic_vector(4 downto 0);
        green         : out std_logic_vector(5 downto 0);
        blue          : out std_logic_vector(4 downto 0)
    );
end tetris_renderer;

architecture Behavioral of tetris_renderer is
    -- basic screen colors
    constant BG_COL          : std_logic_vector(15 downto 0) := x"0843";
    constant PANEL_COL       : std_logic_vector(15 downto 0) := x"1086";
    constant FIELD_BG_COL    : std_logic_vector(15 downto 0) := x"0001";
    constant FIELD_BRD_COL   : std_logic_vector(15 downto 0) := x"7BEF";
    constant GRID_COL        : std_logic_vector(15 downto 0) := x"2108";
    constant BOX_BG_COL      : std_logic_vector(15 downto 0) := x"18E3";
    constant BOX_BRD_COL     : std_logic_vector(15 downto 0) := x"AD75";
    constant TEXT_COL        : std_logic_vector(15 downto 0) := x"FFFF";
    constant OVERLAY_COL     : std_logic_vector(15 downto 0) := x"2106";
    constant OVERLAY_BRD_COL : std_logic_vector(15 downto 0) := x"B596";
    constant START_COL       : std_logic_vector(15 downto 0) := x"2D6B";
    constant CELL_EDGE_COL   : std_logic_vector(15 downto 0) := x"18C3";
    constant LOCKED_COL      : std_logic_vector(15 downto 0) := x"8410";

    constant LEFT_PANEL_W    : integer := 160;
    constant RIGHT_PANEL_X   : integer := 500;

    constant FIELD_X0        : integer := 200;
    constant FIELD_Y0        : integer := 0;
    -- screen layout constants
    constant CELL_SIZE       : integer := 24;
    constant FIELD_W_PIX     : integer := BOARD_W * CELL_SIZE;
    constant FIELD_H_PIX     : integer := BOARD_H_VISIBLE * CELL_SIZE;

    constant BOX_X0          : integer := 518;
    constant BOX_W           : integer := 100;
    constant BOX_H           : integer := 54;
    constant NEXT1_Y0        : integer := 92;
    constant NEXT2_Y0        : integer := 212;
    constant NEXT3_Y0        : integer := 332;

    constant LEFT_BOX_X0     : integer := 30;
    constant LEFT_HOLD_Y0    : integer := 92;

    -- convert a pixel coordinate into a board cell
    function pixel_to_cell(
        pixel  : integer;
        origin : integer;
        size   : integer;
        count  : integer
    ) return integer is
    begin
        for i in 0 to count - 1 loop
            if pixel >= origin + (i * size) and pixel < origin + ((i + 1) * size) then
                return i;
            end if;
        end loop;

        return -1;
    end function;

begin
    -- combinational pixel renderer
    -- given hcount and vcount it chooses one 565 color
    process(vid, hcount, vcount, board_in, active_kind, active_rot, active_x, active_y,
            hold_kind, next1_kind, next2_kind, next3_kind, state_code, menu_sel,
            score_in, last_score_in, high_score_in, lines_in, level_in)
        variable pixelX, pixelY : integer;
        variable pixelColor     : std_logic_vector(15 downto 0);

        variable cellX          : integer;
        variable cellY          : integer;
        variable localX         : integer;
        variable localY         : integer;
        variable drawActive     : std_logic;
        variable drawLocked     : std_logic;

        variable activeCol      : integer;
        variable activeRow      : integer;
        variable activeCellX    : integer;
        variable activeCellY    : integer;

        variable iconX          : integer;
        variable iconY          : integer;

        -- small 3 by 5 text helper
        procedure draw_letter(
            ch  : in character;
            x0  : in integer;
            y0  : in integer;
            sc  : in integer;
            col : in std_logic_vector(15 downto 0)
        ) is
        begin
            if pixelX >= x0 and pixelX < x0 + (3 * sc) and
               pixelY >= y0 and pixelY < y0 + (5 * sc) then
                if letter3x5_pixel(ch, (pixelX - x0) / sc, (pixelY - y0) / sc) = '1' then
                    pixelColor := col;
                end if;
            end if;
        end procedure;

        -- draw one preview or hold box
        procedure draw_piece_box(
            kind : in cell_t;
            x0   : in integer;
            y0   : in integer
        ) is
        begin
            if pixelX >= x0 and pixelX < x0 + BOX_W and
               pixelY >= y0 and pixelY < y0 + BOX_H then
                pixelColor := BOX_BG_COL;

                if pixelX = x0 or pixelX = x0 + BOX_W - 1 or
                   pixelY = y0 or pixelY = y0 + BOX_H - 1 then
                    pixelColor := BOX_BRD_COL;
                end if;

                if pixelX >= x0 + 34 and pixelX < x0 + 66 and
                   pixelY >= y0 + 12 and pixelY < y0 + 44 then
                    iconX := (pixelX - (x0 + 34)) / 4;
                    iconY := (pixelY - (y0 + 12)) / 4;

                    if piece_icon_pixel(kind, iconX, iconY) = '1' then
                        pixelColor := piece_color16(kind);
                    end if;
                end if;
            end if;
        end procedure;

    begin
        pixelX := to_integer(unsigned(hcount));
        pixelY := to_integer(unsigned(vcount));

        -- active_x comes from the core as signed 5 bit
        -- negative values are needed for left wall rotations
        -- active_x is signed because wall kicks can make it negative
        activeCol := to_integer(signed(active_x));
        activeRow := to_integer(unsigned(active_y));

        pixelColor := x"0000";
        drawActive := '0';
        drawLocked := '0';

        -- only draw during active video
        if vid = '1' then
            pixelColor := BG_COL;

            -- side panels
            if pixelX < LEFT_PANEL_W or pixelX >= RIGHT_PANEL_X then
                pixelColor := PANEL_COL;
            end if;

            -- playfield border
            if pixelX >= FIELD_X0 - 2 and pixelX < FIELD_X0 + FIELD_W_PIX + 2 and
               pixelY >= FIELD_Y0 and pixelY < FIELD_Y0 + FIELD_H_PIX then
                pixelColor := FIELD_BRD_COL;
            end if;

            -- inside the playfield
            if pixelX >= FIELD_X0 and pixelX < FIELD_X0 + FIELD_W_PIX and
               pixelY >= FIELD_Y0 and pixelY < FIELD_Y0 + FIELD_H_PIX then

                cellX := pixel_to_cell(pixelX, FIELD_X0, CELL_SIZE, BOARD_W);
                cellY := pixel_to_cell(pixelY, FIELD_Y0, CELL_SIZE, BOARD_H_VISIBLE);

                localX := pixelX - (FIELD_X0 + (cellX * CELL_SIZE));
                localY := pixelY - (FIELD_Y0 + (cellY * CELL_SIZE));

                drawLocked := get_occ(board_in, cellX, cellY + 2);

                if state_code = ST_PLAY or state_code = ST_PAUSE then
                    for py in 0 to 3 loop
                        for px in 0 to 3 loop
                            if piece_cell(active_kind, active_rot, px, py) = '1' then
                                activeCellX := activeCol + px;
                                activeCellY := activeRow + py - 2;

                                if activeCellX = cellX and activeCellY = cellY then
                                    drawActive := '1';
                                end if;
                            end if;
                        end loop;
                    end loop;
                end if;

                if drawActive = '1' or drawLocked = '1' then
                    if localX = 0 or localX = CELL_SIZE - 1 or
                       localY = 0 or localY = CELL_SIZE - 1 then
                        pixelColor := CELL_EDGE_COL;
                    elsif drawActive = '1' then
                        pixelColor := piece_color16(active_kind);
                    else
                        pixelColor := LOCKED_COL;
                    end if;
                else
                    if localX = 0 or localY = 0 then
                        pixelColor := GRID_COL;
                    else
                        pixelColor := FIELD_BG_COL;
                    end if;
                end if;
            end if;

            draw_letter('H', 54, 28, 3, TEXT_COL);
            draw_letter('O', 66, 28, 3, TEXT_COL);
            draw_letter('L', 78, 28, 3, TEXT_COL);
            draw_letter('D', 90, 28, 3, TEXT_COL);

            -- left panel only shows hold
            draw_piece_box(hold_kind, LEFT_BOX_X0, LEFT_HOLD_Y0);

            draw_letter('N', 534, 28, 3, TEXT_COL);
            draw_letter('E', 546, 28, 3, TEXT_COL);
            draw_letter('X', 558, 28, 3, TEXT_COL);
            draw_letter('T', 570, 28, 3, TEXT_COL);

            -- right panel next queue
            draw_piece_box(next1_kind, BOX_X0, NEXT1_Y0);
            draw_piece_box(next2_kind, BOX_X0, NEXT2_Y0);
            draw_piece_box(next3_kind, BOX_X0, NEXT3_Y0);

            -- title overlay
            if state_code = ST_TITLE then
                if pixelX >= 210 and pixelX < 430 and pixelY >= 150 and pixelY < 312 then
                    pixelColor := OVERLAY_COL;

                    if pixelX = 210 or pixelX = 429 or pixelY = 150 or pixelY = 311 then
                        pixelColor := OVERLAY_BRD_COL;
                    end if;
                end if;

                draw_letter('T', 250, 172, 6, TEXT_COL);
                draw_letter('E', 274, 172, 6, TEXT_COL);
                draw_letter('T', 298, 172, 6, TEXT_COL);
                draw_letter('R', 322, 172, 6, TEXT_COL);
                draw_letter('I', 346, 172, 6, TEXT_COL);
                draw_letter('S', 370, 172, 6, TEXT_COL);

                if pixelX >= 244 and pixelX < 396 and pixelY >= 236 and pixelY < 272 then
                    pixelColor := x"2128";

                    if pixelX = 244 or pixelX = 395 or pixelY = 236 or pixelY = 271 then
                        pixelColor := START_COL;
                    end if;
                end if;

                draw_letter('S', 286, 246, 3, TEXT_COL);
                draw_letter('T', 298, 246, 3, TEXT_COL);
                draw_letter('A', 310, 246, 3, TEXT_COL);
                draw_letter('R', 322, 246, 3, TEXT_COL);
                draw_letter('T', 334, 246, 3, TEXT_COL);

            -- game over overlay
            elsif state_code = ST_GAMEOVR then
                if pixelX >= 210 and pixelX < 430 and pixelY >= 160 and pixelY < 292 then
                    pixelColor := OVERLAY_COL;

                    if pixelX = 210 or pixelX = 429 or pixelY = 160 or pixelY = 291 then
                        pixelColor := OVERLAY_BRD_COL;
                    end if;
                end if;

                -- two lines so the box actually reads GAME OVER
                draw_letter('G', 254, 184, 5, TEXT_COL);
                draw_letter('A', 274, 184, 5, TEXT_COL);
                draw_letter('M', 294, 184, 5, TEXT_COL);
                draw_letter('E', 314, 184, 5, TEXT_COL);

                draw_letter('O', 262, 232, 5, TEXT_COL);
                draw_letter('V', 282, 232, 5, TEXT_COL);
                draw_letter('E', 302, 232, 5, TEXT_COL);
                draw_letter('R', 322, 232, 5, TEXT_COL);

            -- pause overlay
            elsif state_code = ST_PAUSE then
                if pixelX >= 220 and pixelX < 420 and pixelY >= 196 and pixelY < 252 then
                    pixelColor := OVERLAY_COL;

                    if pixelX = 220 or pixelX = 419 or pixelY = 196 or pixelY = 251 then
                        pixelColor := OVERLAY_BRD_COL;
                    end if;
                end if;

                draw_letter('P', 250, 210, 4, TEXT_COL);
                draw_letter('A', 266, 210, 4, TEXT_COL);
                draw_letter('U', 282, 210, 4, TEXT_COL);
                draw_letter('S', 298, 210, 4, TEXT_COL);
                draw_letter('E', 314, 210, 4, TEXT_COL);
            end if;
        end if;

        -- split 565 color into the Zybo VGA ports
        red   <= pixelColor(15 downto 11);
        green <= pixelColor(10 downto 5);
        blue  <= pixelColor(4 downto 0);
    end process;
end Behavioral;
