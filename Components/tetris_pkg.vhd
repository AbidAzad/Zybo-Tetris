-- tetris_pkg
-- shared constants and small drawing helpers
-- shape data lives here so core renderer and previews all agree

-- Shared constants and helper functions for the Tetris design
-- If something is not called by the core renderer OLED or queue then it should not live here

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

package tetris_pkg is

    -- Board is 10 wide by 22 high
    -- Top 2 rows are hidden spawn space before the visible 20 rows
    -- 10 by 20 visible field with two hidden spawn rows
    constant BOARD_W         : integer := 10;
    constant BOARD_H_VISIBLE : integer := 20;
    constant BOARD_H_TOTAL   : integer := 22;

    -- Board storage is just occupied/not occupied
    -- Piece color is handled separately by the active piece and renderer
    constant BOARD_CELLS     : integer := BOARD_W * BOARD_H_TOTAL;
    constant BOARD_OCC_BITS  : integer := BOARD_CELLS;

    -- piece ids and board type
    subtype cell_t is std_logic_vector(2 downto 0);
    subtype board_occ_t is std_logic_vector(BOARD_OCC_BITS - 1 downto 0);

    -- Piece ids shared across every module
    -- 000 means no piece so hold and spawn can start empty
    -- piece id values
    constant PIECE_NONE : cell_t := "000";
    constant PIECE_I    : cell_t := "001";
    constant PIECE_O    : cell_t := "010";
    constant PIECE_T    : cell_t := "011";
    constant PIECE_S    : cell_t := "100";
    constant PIECE_Z    : cell_t := "101";
    constant PIECE_J    : cell_t := "110";
    constant PIECE_L    : cell_t := "111";

    -- Display state codes driven by the core
    -- Renderer and OLED use these to pick the right screen
    -- state codes visible to renderer and OLED
    constant ST_TITLE   : std_logic_vector(2 downto 0) := "000";
    constant ST_SPAWN   : std_logic_vector(2 downto 0) := "001";
    constant ST_PLAY    : std_logic_vector(2 downto 0) := "010";
    constant ST_CLEAR   : std_logic_vector(2 downto 0) := "011";
    constant ST_PAUSE   : std_logic_vector(2 downto 0) := "100";
    constant ST_GAMEOVR : std_logic_vector(2 downto 0) := "101";

    constant MENU_START : std_logic := '0';

    -- piece queue bag type
    type piece_list_t is array (0 to 6) of cell_t;

    -- Board helper calls
    -- packed board helper declarations
    -- packed board index x y to bit number
    function occ_index(x : integer; y : integer) return integer;
    -- read one occupied cell safely
    function get_occ(board : board_occ_t; x : integer; y : integer) return std_logic;
    -- write one occupied cell safely
    function set_occ(board : board_occ_t; x : integer; y : integer; value : std_logic) return board_occ_t;
    -- empty board value
    function clear_occ_board return board_occ_t;

    -- Drawing and piece shape helpers
    -- piece shape helper declarations
    -- 4 by 4 tetromino lookup
    function piece_cell(kind : cell_t; rot : std_logic_vector(1 downto 0); px : integer; py : integer) return std_logic;
    -- 565 color lookup for VGA
    function piece_color16(kind : cell_t) return std_logic_vector;
    -- mini preview icon lookup
    function piece_icon_pixel(kind : cell_t; px : integer; py : integer) return std_logic;
    -- tiny overlay font used by VGA text
    function letter3x5_pixel(ch : character; px : integer; py : integer) return std_logic;

end package;

-- helper implementations
package body tetris_pkg is

    -- Convert x/y into the packed board bit index
    function occ_index(x : integer; y : integer) return integer is
    begin
        return (y * BOARD_W) + x;
    end function;

    -- Read one board cell
    -- Out of range is treated as empty for helper safety
    function get_occ(board : board_occ_t; x : integer; y : integer) return std_logic is
        variable idx : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return '0';
        end if;

        idx := occ_index(x, y);
        return board(idx);
    end function;

    -- Write one board cell and return the updated board copy
    function set_occ(board : board_occ_t; x : integer; y : integer; value : std_logic) return board_occ_t is
        variable temp : board_occ_t := board;
        variable idx  : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return temp;
        end if;

        idx := occ_index(x, y);
        temp(idx) := value;
        return temp;
    end function;

    -- Empty board constant as a function so resets stay readable
    function clear_occ_board return board_occ_t is
        variable temp : board_occ_t := (others => '0');
    begin
        return temp;
    end function;

    -- Filled-cell lookup for the 4 by 4 local piece box
    -- px and py are local to the piece not the board
    function piece_cell(kind : cell_t; rot : std_logic_vector(1 downto 0); px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 3 or py < 0 or py > 3 then
            return '0';
        end if;

        case kind is
            when PIECE_I =>
                case rot is
                    when "00" | "10" =>
                        if py = 1 and px >= 0 and px <= 3 then return '1'; end if;
                    when others =>
                        if px = 2 and py >= 0 and py <= 3 then return '1'; end if;
                end case;

            when PIECE_O =>
                if (px = 1 or px = 2) and (py = 0 or py = 1) then return '1'; end if;

            when PIECE_T =>
                case rot is
                    when "00" => if (py = 0 and px = 1) or (py = 1 and px >= 0 and px <= 2) then return '1'; end if;
                    when "01" => if (px = 1 and py >= 0 and py <= 2) or (px = 2 and py = 1) then return '1'; end if;
                    when "10" => if (py = 1 and px >= 0 and px <= 2) or (py = 2 and px = 1) then return '1'; end if;
                    when others => if (px = 1 and py >= 0 and py <= 2) or (px = 0 and py = 1) then return '1'; end if;
                end case;

            when PIECE_S =>
                case rot is
                    when "00" | "10" => if (py = 0 and (px = 1 or px = 2)) or (py = 1 and (px = 0 or px = 1)) then return '1'; end if;
                    when others => if (px = 1 and (py = 0 or py = 1)) or (px = 2 and (py = 1 or py = 2)) then return '1'; end if;
                end case;

            when PIECE_Z =>
                case rot is
                    when "00" | "10" => if (py = 0 and (px = 0 or px = 1)) or (py = 1 and (px = 1 or px = 2)) then return '1'; end if;
                    when others => if (px = 2 and (py = 0 or py = 1)) or (px = 1 and (py = 1 or py = 2)) then return '1'; end if;
                end case;

            when PIECE_J =>
                case rot is
                    when "00" => if (px = 0 and py = 0) or (py = 1 and px >= 0 and px <= 2) then return '1'; end if;
                    when "01" => if (px = 1 and py >= 0 and py <= 2) or (px = 2 and py = 0) then return '1'; end if;
                    when "10" => if (py = 1 and px >= 0 and px <= 2) or (px = 2 and py = 2) then return '1'; end if;
                    when others => if (px = 1 and py >= 0 and py <= 2) or (px = 0 and py = 2) then return '1'; end if;
                end case;

            when PIECE_L =>
                case rot is
                    when "00" => if (px = 2 and py = 0) or (py = 1 and px >= 0 and px <= 2) then return '1'; end if;
                    when "01" => if (px = 1 and py >= 0 and py <= 2) or (px = 2 and py = 2) then return '1'; end if;
                    when "10" => if (py = 1 and px >= 0 and px <= 2) or (px = 0 and py = 2) then return '1'; end if;
                    when others => if (px = 1 and py >= 0 and py <= 2) or (px = 0 and py = 0) then return '1'; end if;
                end case;

            when others =>
                null;
        end case;

        return '0';
    end function;

    -- 16-bit 5-6-5 colors for VGA
    function piece_color16(kind : cell_t) return std_logic_vector is
    begin
        case kind is
            when PIECE_I => return x"07FF";
            when PIECE_O => return x"FEC0";
            when PIECE_T => return x"A81F";
            when PIECE_S => return x"07E0";
            when PIECE_Z => return x"F800";
            when PIECE_J => return x"001F";
            when PIECE_L => return x"FD20";
            when others  => return x"0000";
        end case;
    end function;

    -- 8 by 8 mini icon
    -- Each piece cell becomes a 2 by 2 block
    function piece_icon_pixel(kind : cell_t; px : integer; py : integer) return std_logic is
        variable cell_x : integer;
        variable cell_y : integer;
    begin
        if px < 0 or px > 7 or py < 0 or py > 7 then
            return '0';
        end if;

        cell_x := px / 2;
        cell_y := py / 2;
        return piece_cell(kind, "00", cell_x, cell_y);
    end function;

    -- Tiny 3 by 5 letters used by the VGA overlay
    -- Only letters needed by the screen text are included
    function letter3x5_pixel(ch : character; px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 2 or py < 0 or py > 4 then
            return '0';
        end if;

        case ch is
            -- A
            when 'A' =>
                if py = 0 or py = 2 then
                    return '1';
                elsif (px = 0 or px = 2) and py /= 0 then
                    return '1';
                end if;

            -- C
            when 'C' =>
                if py = 0 or py = 4 then
                    return '1';
                elsif px = 0 and py > 0 and py < 4 then
                    return '1';
                end if;

            when 'D' =>
                if px = 0 then
                    return '1';
                elsif (py = 0 or py = 4) and px < 2 then
                    return '1';
                elsif px = 2 and py > 0 and py < 4 then
                    return '1';
                end if;

            when 'E' =>
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 0 then
                    return '1';
                end if;

            when 'G' =>
                if py = 0 or py = 4 then
                    return '1';
                elsif px = 0 and py > 0 and py < 4 then
                    return '1';
                elsif py = 2 and px > 0 then
                    return '1';
                elsif px = 2 and py > 2 then
                    return '1';
                end if;

            when 'H' =>
                if px = 0 or px = 2 or py = 2 then
                    return '1';
                end if;

            when 'I' =>
                if py = 0 or py = 4 or px = 1 then
                    return '1';
                end if;

            when 'L' =>
                if px = 0 or py = 4 then
                    return '1';
                end if;

            when 'M' =>
                if px = 0 or px = 2 then
                    return '1';
                elsif px = 1 and py = 1 then
                    return '1';
                end if;

            when 'N' =>
                if px = 0 or px = 2 then
                    return '1';
                elsif px = 1 and py > 0 and py < 4 then
                    return '1';
                end if;

            -- O
            when 'O' =>
                if py = 0 or py = 4 then
                    return '1';
                elsif px = 0 or px = 2 then
                    return '1';
                end if;

            when 'P' =>
                if px = 0 or py = 0 or py = 2 then
                    return '1';
                elsif px = 2 and py = 1 then
                    return '1';
                end if;

            -- R
            when 'R' =>
                if px = 0 or py = 0 or py = 2 then
                    return '1';
                elsif px = 2 and py = 1 then
                    return '1';
                elsif px = 1 and py = 3 then
                    return '1';
                elsif px = 2 and py = 4 then
                    return '1';
                end if;

            when 'S' =>
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 0 and py = 1 then
                    return '1';
                elsif px = 2 and py = 3 then
                    return '1';
                end if;

            when 'T' =>
                if py = 0 or px = 1 then
                    return '1';
                end if;

            when 'U' =>
                if (px = 0 or px = 2) and py < 4 then
                    return '1';
                elsif py = 4 then
                    return '1';
                end if;

            -- V
            when 'V' =>
                if (px = 0 or px = 2) and py < 3 then
                    return '1';
                elsif (py = 3 or py = 4) and px = 1 then
                    return '1';
                end if;

            when 'X' =>
                if ((py = 0 or py = 1 or py = 3 or py = 4) and (px = 0 or px = 2)) then
                    return '1';
                elsif py = 2 and px = 1 then
                    return '1';
                end if;

            when others =>
                null;
        end case;

        return '0';
    end function;

end package body;
