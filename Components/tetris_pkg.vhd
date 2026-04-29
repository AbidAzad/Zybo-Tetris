-- shared tetris package
-- this file keeps the common game values in one place
-- the other modules use these constants and helpers so the same piece ids and board math are used everywhere

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

package tetris_pkg is

    -- board size used by the game
    -- visible height is the 20 rows shown on the vga screen
    -- total height keeps 2 hidden rows above the screen for spawning pieces
    constant BOARD_W         : integer := 10;
    constant BOARD_H_VISIBLE : integer := 20;
    constant BOARD_H_TOTAL   : integer := 22;

    -- board format
    -- each cell uses 3 bits so it can store the exact piece id
    -- this is useful for renderer tests and older helper functions
    constant CELL_BITS       : integer := 3;
    constant BOARD_BITS      : integer := BOARD_W * BOARD_H_TOTAL * CELL_BITS;

    -- fit board format
    -- each cell only stores occupied or empty
    -- saves hardware in the final design
    constant BOARD_CELLS     : integer := BOARD_W * BOARD_H_TOTAL;
    constant BOARD_OCC_BITS  : integer := BOARD_CELLS;

    -- each piece id fits in 3 bits
    subtype cell_t is std_logic_vector(2 downto 0);

    -- full color aware board format
    subtype board_flat_t is std_logic_vector(BOARD_BITS-1 downto 0);

    -- occupied only board format
    subtype board_occ_t is std_logic_vector(BOARD_OCC_BITS-1 downto 0);

    -- piece ids
    -- these values are shared by the core renderer oled and piece generator
    constant PIECE_NONE : cell_t := "000";
    constant PIECE_I    : cell_t := "001";
    constant PIECE_O    : cell_t := "010";
    constant PIECE_T    : cell_t := "011";
    constant PIECE_S    : cell_t := "100";
    constant PIECE_Z    : cell_t := "101";
    constant PIECE_J    : cell_t := "110";
    constant PIECE_L    : cell_t := "111";

    -- public state codes used by display blocks
    -- the core owns the real game state
    -- renderer and oled only need these compact state values
    constant ST_TITLE   : std_logic_vector(2 downto 0) := "000";
    constant ST_SPAWN   : std_logic_vector(2 downto 0) := "001";
    constant ST_PLAY    : std_logic_vector(2 downto 0) := "010";
    constant ST_CLEAR   : std_logic_vector(2 downto 0) := "011";
    constant ST_PAUSE   : std_logic_vector(2 downto 0) := "100";
    constant ST_GAMEOVR : std_logic_vector(2 downto 0) := "101";

    -- title menu choices
    constant MENU_START    : std_logic := '0';
    constant MENU_RESET_HI : std_logic := '1';

    -- piece queue type used by the seven bag generator
    type piece_list_t is array (0 to 6) of cell_t;

    -- oled buffer type used by oled test dumps and helper code
    type oled_ram_t is array (0 to 511) of std_logic_vector(7 downto 0);

    -- full board helpers
    -- these work with the 3 bit per cell board format
    function board_index(x : integer; y : integer) return integer;
    function get_cell(board : board_flat_t; x : integer; y : integer) return cell_t;
    function set_cell(board : board_flat_t; x : integer; y : integer; value : cell_t) return board_flat_t;
    function clear_board return board_flat_t;

    -- occupied board helpers
    -- these work with the smaller 1 bit per cell board format
    function occ_index(x : integer; y : integer) return integer;
    function get_occ(board : board_occ_t; x : integer; y : integer) return std_logic;
    function set_occ(board : board_occ_t; x : integer; y : integer; value : std_logic) return board_occ_t;
    function clear_occ_board return board_occ_t;

    -- piece and display helpers
    function piece_cell(kind : cell_t; rot : std_logic_vector(1 downto 0); px : integer; py : integer) return std_logic;
    function piece_color24(kind : cell_t) return std_logic_vector;
    function piece_color16(kind : cell_t) return std_logic_vector;
    function piece_icon_pixel(kind : cell_t; px : integer; py : integer) return std_logic;

    -- small 3 by 5 font helpers
    -- these are used by the renderer and oled text
    function digit3x5_pixel(digit : integer; px : integer; py : integer) return std_logic;
    function letter3x5_pixel(ch : character; px : integer; py : integer) return std_logic;
    function hex_to_int(n : std_logic_vector(3 downto 0)) return integer;

end package;

package body tetris_pkg is

    -- convert x and y board coordinates to a bit index
    -- this is for the full 3 bit per cell board
    function board_index(x : integer; y : integer) return integer is
    begin
        return ((y * BOARD_W) + x) * CELL_BITS;
    end function;

    -- read a piece id from the full board
    -- out of range reads return empty so callers do not crash
    function get_cell(board : board_flat_t; x : integer; y : integer) return cell_t is
        variable idx : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return PIECE_NONE;
        end if;

        idx := board_index(x, y);
        return board(idx + CELL_BITS - 1 downto idx);
    end function;

    -- write a piece id into the full board
    -- out of range writes are ignored
    function set_cell(board : board_flat_t; x : integer; y : integer; value : cell_t) return board_flat_t is
        variable temp : board_flat_t := board;
        variable idx  : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return temp;
        end if;

        idx := board_index(x, y);
        temp(idx + CELL_BITS - 1 downto idx) := value;
        return temp;
    end function;

    -- clear the full board to all empty cells
    function clear_board return board_flat_t is
        variable temp : board_flat_t := (others => '0');
    begin
        return temp;
    end function;

    -- convert x and y board coordinates to a bit index
    -- this is for the occupied only board
    function occ_index(x : integer; y : integer) return integer is
    begin
        return (y * BOARD_W) + x;
    end function;

    -- read one occupied bit from the optimized board
    -- out of range reads act like empty cells
    function get_occ(board : board_occ_t; x : integer; y : integer) return std_logic is
        variable idx : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return '0';
        end if;

        idx := occ_index(x, y);
        return board(idx);
    end function;

    -- write one occupied bit into the optimized board
    -- value is normally 1 for occupied or 0 for empty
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

    -- clear the optimized board to all empty cells
    function clear_occ_board return board_occ_t is
        variable temp : board_occ_t := (others => '0');
    begin
        return temp;
    end function;

    -- return 1 when a local 4 by 4 piece coordinate is filled
    -- px and py are local coordinates inside the piece box
    -- rot selects one of the four rotations
    function piece_cell(kind : cell_t; rot : std_logic_vector(1 downto 0); px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 3 or py < 0 or py > 3 then
            return '0';
        end if;

        case kind is

            -- I piece
            -- horizontal for rotations 0 and 2
            -- vertical for rotations 1 and 3
            when PIECE_I =>
                case rot is
                    when "00" | "10" => if py = 1 and px >= 0 and px <= 3 then return '1'; end if;
                    when others => if px = 2 and py >= 0 and py <= 3 then return '1'; end if;
                end case;

            -- O piece
            -- square does not change with rotation
            when PIECE_O =>
                if (px = 1 or px = 2) and (py = 0 or py = 1) then return '1'; end if;

            -- T piece
            when PIECE_T =>
                case rot is
                    when "00" => if (py = 0 and px = 1) or (py = 1 and px >= 0 and px <= 2) then return '1'; end if;
                    when "01" => if (px = 1 and py >= 0 and py <= 2) or (px = 2 and py = 1) then return '1'; end if;
                    when "10" => if (py = 1 and px >= 0 and px <= 2) or (py = 2 and px = 1) then return '1'; end if;
                    when others => if (px = 1 and py >= 0 and py <= 2) or (px = 0 and py = 1) then return '1'; end if;
                end case;

            -- S piece
            when PIECE_S =>
                case rot is
                    when "00" | "10" => if (py = 0 and (px = 1 or px = 2)) or (py = 1 and (px = 0 or px = 1)) then return '1'; end if;
                    when others => if (px = 1 and (py = 0 or py = 1)) or (px = 2 and (py = 1 or py = 2)) then return '1'; end if;
                end case;

            -- Z piece
            when PIECE_Z =>
                case rot is
                    when "00" | "10" => if (py = 0 and (px = 0 or px = 1)) or (py = 1 and (px = 1 or px = 2)) then return '1'; end if;
                    when others => if (px = 2 and (py = 0 or py = 1)) or (px = 1 and (py = 1 or py = 2)) then return '1'; end if;
                end case;

            -- J piece
            when PIECE_J =>
                case rot is
                    when "00" => if (px = 0 and py = 0) or (py = 1 and px >= 0 and px <= 2) then return '1'; end if;
                    when "01" => if (px = 1 and py >= 0 and py <= 2) or (px = 2 and py = 0) then return '1'; end if;
                    when "10" => if (py = 1 and px >= 0 and px <= 2) or (px = 2 and py = 2) then return '1'; end if;
                    when others => if (px = 1 and py >= 0 and py <= 2) or (px = 0 and py = 2) then return '1'; end if;
                end case;

            -- L piece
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

    -- 24 bit colors used by image dump tests and older display paths
    function piece_color24(kind : cell_t) return std_logic_vector is
    begin
        case kind is
            when PIECE_I => return x"00E5FF";
            when PIECE_O => return x"FFD200";
            when PIECE_T => return x"B000FF";
            when PIECE_S => return x"00D93A";
            when PIECE_Z => return x"FF2A2A";
            when PIECE_J => return x"2A4DFF";
            when PIECE_L => return x"FF8A00";
            when others  => return x"000000";
        end case;
    end function;

    -- 16 bit 5 6 5 colors used by the vga output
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

    -- map an 8 by 8 icon pixel to the 4 by 4 piece shape
    -- each piece cell becomes a 2 by 2 icon block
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

    -- tiny 3 by 5 digit font
    -- px is the column and py is the row
    function digit3x5_pixel(digit : integer; px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 2 or py < 0 or py > 4 then
            return '0';
        end if;

        case digit is
            when 0 =>
                -- 111
                -- 101
                -- 101
                -- 101
                -- 111
                if py = 0 or py = 4 then
                    return '1';
                elsif (px = 0 or px = 2) and py > 0 and py < 4 then
                    return '1';
                end if;

            when 1 =>
                -- 010
                -- 110
                -- 010
                -- 010
                -- 111
                if px = 1 then
                    return '1';
                elsif py = 1 and px = 0 then
                    return '1';
                elsif py = 4 then
                    return '1';
                end if;

            when 2 =>
                -- 111
                -- 001
                -- 111
                -- 100
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif py = 1 and px = 2 then
                    return '1';
                elsif py = 3 and px = 0 then
                    return '1';
                end if;

            when 3 =>
                -- 111
                -- 001
                -- 111
                -- 001
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 2 and py > 0 and py < 4 then
                    return '1';
                end if;

            when 4 =>
                -- 101
                -- 101
                -- 111
                -- 001
                -- 001
                if py = 2 then
                    return '1';
                elsif px = 2 then
                    return '1';
                elsif px = 0 and py < 2 then
                    return '1';
                end if;

            when 5 =>
                -- 111
                -- 100
                -- 111
                -- 001
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif py = 1 and px = 0 then
                    return '1';
                elsif py = 3 and px = 2 then
                    return '1';
                end if;

            when 6 =>
                -- 111
                -- 100
                -- 111
                -- 101
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 0 and py > 0 and py < 4 then
                    return '1';
                elsif py = 3 and px = 2 then
                    return '1';
                end if;

            when 7 =>
                -- 111
                -- 001
                -- 001
                -- 001
                -- 001
                if py = 0 then
                    return '1';
                elsif px = 2 then
                    return '1';
                end if;

            when 8 =>
                -- 111
                -- 101
                -- 111
                -- 101
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif (px = 0 or px = 2) and py > 0 and py < 4 then
                    return '1';
                end if;

            when 9 =>
                -- 111
                -- 101
                -- 111
                -- 001
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 2 and py > 0 and py < 4 then
                    return '1';
                elsif px = 0 and py = 1 then
                    return '1';
                end if;

            when others =>
                null;
        end case;

        return '0';
    end function;

    -- tiny 3 by 5 letter font
    -- only the letters needed for game text are included
    function letter3x5_pixel(ch : character; px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 2 or py < 0 or py > 4 then
            return '0';
        end if;

        case ch is
            when 'A' =>
                -- 111
                -- 101
                -- 111
                -- 101
                -- 101
                if py = 0 or py = 2 then
                    return '1';
                elsif (px = 0 or px = 2) and py /= 0 then
                    return '1';
                end if;

            when 'C' =>
                -- 111
                -- 100
                -- 100
                -- 100
                -- 111
                if py = 0 or py = 4 then
                    return '1';
                elsif px = 0 and py > 0 and py < 4 then
                    return '1';
                end if;

            when 'D' =>
                -- 110
                -- 101
                -- 101
                -- 101
                -- 110
                if px = 0 then
                    return '1';
                elsif (py = 0 or py = 4) and px < 2 then
                    return '1';
                elsif px = 2 and py > 0 and py < 4 then
                    return '1';
                end if;

            when 'E' =>
                -- 111
                -- 100
                -- 111
                -- 100
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 0 then
                    return '1';
                end if;

            when 'G' =>
                -- 111
                -- 100
                -- 101
                -- 101
                -- 111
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
                -- 101
                -- 101
                -- 111
                -- 101
                -- 101
                if px = 0 or px = 2 or py = 2 then
                    return '1';
                end if;

            when 'I' =>
                -- 111
                -- 010
                -- 010
                -- 010
                -- 111
                if py = 0 or py = 4 or px = 1 then
                    return '1';
                end if;

            when 'L' =>
                -- 100
                -- 100
                -- 100
                -- 100
                -- 111
                if px = 0 or py = 4 then
                    return '1';
                end if;

            when 'M' =>
                -- 101
                -- 111
                -- 101
                -- 101
                -- 101
                if ((py = 0) and (px = 0 or px = 2)) or
                   ((py = 1) and (px = 0 or px = 1 or px = 2)) or
                   ((py = 2) and (px = 0 or px = 2)) or
                   ((py = 3) and (px = 0 or px = 2)) or
                   ((py = 4) and (px = 0 or px = 2)) then
                    return '1';
                else
                    return '0';
                end if;

            when 'N' =>
                -- 101
                -- 111
                -- 111
                -- 111
                -- 101
                if px = 0 or px = 2 then
                    return '1';
                elsif px = 1 and py > 0 and py < 4 then
                    return '1';
                end if;

            when 'O' =>
                -- 111
                -- 101
                -- 101
                -- 101
                -- 111
                if py = 0 or py = 4 then
                    return '1';
                elsif px = 0 or px = 2 then
                    return '1';
                end if;

            when 'P' =>
                -- 111
                -- 101
                -- 111
                -- 100
                -- 100
                if px = 0 or py = 0 or py = 2 then
                    return '1';
                elsif px = 2 and py = 1 then
                    return '1';
                end if;

            when 'R' =>
                -- 111
                -- 101
                -- 111
                -- 110
                -- 101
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
                -- 111
                -- 100
                -- 111
                -- 001
                -- 111
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 0 and py = 1 then
                    return '1';
                elsif px = 2 and py = 3 then
                    return '1';
                end if;

            when 'T' =>
                -- 111
                -- 010
                -- 010
                -- 010
                -- 010
                if py = 0 or px = 1 then
                    return '1';
                end if;

            when 'U' =>
                -- 101
                -- 101
                -- 101
                -- 101
                -- 111
                if (px = 0 or px = 2) and py < 4 then
                    return '1';
                elsif py = 4 then
                    return '1';
                end if;

            when 'V' =>
                -- 101
                -- 101
                -- 101
                -- 010
                -- 010
                if (px = 0 or px = 2) and py < 3 then
                    return '1';
                elsif (py = 3 or py = 4) and px = 1 then
                    return '1';
                end if;

            when 'X' =>
                -- 101
                -- 101
                -- 010
                -- 101
                -- 101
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

    -- convert one hex digit into an integer
    -- used by display formatting helpers
    function hex_to_int(n : std_logic_vector(3 downto 0)) return integer is
    begin
        return to_integer(unsigned(n));
    end function;

end package body;
