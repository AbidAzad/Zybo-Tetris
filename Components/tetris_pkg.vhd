-- shared tetris types constants and drawing helpers
-- keep board math and piece shapes in one place
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

package tetris_pkg is

    -- Shared constants piece helpers board helpers and tiny font tables

    -- board sizing
    constant BOARD_W         : integer := 10;
    constant BOARD_H_VISIBLE : integer := 20;
    constant BOARD_H_TOTAL   : integer := 22;
    constant CELL_BITS       : integer := 3;
    constant BOARD_BITS      : integer := BOARD_W * BOARD_H_TOTAL * CELL_BITS;
    constant BOARD_CELLS     : integer := BOARD_W * BOARD_H_TOTAL;
    constant BOARD_OCC_BITS  : integer := BOARD_CELLS;

    subtype cell_t is std_logic_vector(2 downto 0);
    subtype board_flat_t is std_logic_vector(BOARD_BITS-1 downto 0);
    subtype board_occ_t is std_logic_vector(BOARD_OCC_BITS-1 downto 0);

    -- piece ids stored in each board cell
    constant PIECE_NONE : cell_t := "000";
    constant PIECE_I    : cell_t := "001";
    constant PIECE_O    : cell_t := "010";
    constant PIECE_T    : cell_t := "011";
    constant PIECE_S    : cell_t := "100";
    constant PIECE_Z    : cell_t := "101";
    constant PIECE_J    : cell_t := "110";
    constant PIECE_L    : cell_t := "111";

    -- public state codes for display blocks
    constant ST_TITLE   : std_logic_vector(2 downto 0) := "000";
    constant ST_SPAWN   : std_logic_vector(2 downto 0) := "001";
    constant ST_PLAY    : std_logic_vector(2 downto 0) := "010";
    constant ST_CLEAR   : std_logic_vector(2 downto 0) := "011";
    constant ST_PAUSE   : std_logic_vector(2 downto 0) := "100";
    constant ST_GAMEOVR : std_logic_vector(2 downto 0) := "101";

    constant MENU_START    : std_logic := '0';
    constant MENU_RESET_HI : std_logic := '1';

    -- shared array types
    type piece_list_t is array (0 to 6) of cell_t;
    type oled_ram_t is array (0 to 511) of std_logic_vector(7 downto 0);

    -- board cell helpers
    function board_index(x : integer; y : integer) return integer;
    function get_cell(board : board_flat_t; x : integer; y : integer) return cell_t;
    function set_cell(board : board_flat_t; x : integer; y : integer; value : cell_t) return board_flat_t;
    function clear_board return board_flat_t;

    -- smaller board used by the fit version
    function occ_index(x : integer; y : integer) return integer;
    function get_occ(board : board_occ_t; x : integer; y : integer) return std_logic;
    function set_occ(board : board_occ_t; x : integer; y : integer; value : std_logic) return board_occ_t;
    function clear_occ_board return board_occ_t;

    -- piece shape and color helpers
    function piece_cell(kind : cell_t; rot : std_logic_vector(1 downto 0); px : integer; py : integer) return std_logic;
    function piece_color24(kind : cell_t) return std_logic_vector;
    function piece_color16(kind : cell_t) return std_logic_vector;
    function piece_icon_pixel(kind : cell_t; px : integer; py : integer) return std_logic;

    -- tiny font helpers
    function digit3x5_pixel(digit : integer; px : integer; py : integer) return std_logic;
    function letter3x5_pixel(ch : character; px : integer; py : integer) return std_logic;
    function hex_to_int(n : std_logic_vector(3 downto 0)) return integer;

end package;

package body tetris_pkg is

    function board_index(x : integer; y : integer) return integer is
    begin
        return ((y * BOARD_W) + x) * CELL_BITS;
    end function;

    function get_cell(board : board_flat_t; x : integer; y : integer) return cell_t is
        variable idx : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return PIECE_NONE;
        end if;
        idx := board_index(x, y);
        return board(idx + CELL_BITS - 1 downto idx);
    end function;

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

    function clear_board return board_flat_t is
        variable temp : board_flat_t := (others => '0');
    begin
        return temp;
    end function;

    function occ_index(x : integer; y : integer) return integer is
    begin
        return (y * BOARD_W) + x;
    end function;

    function get_occ(board : board_occ_t; x : integer; y : integer) return std_logic is
        variable idx : integer;
    begin
        if x < 0 or x >= BOARD_W or y < 0 or y >= BOARD_H_TOTAL then
            return '0';
        end if;

        idx := occ_index(x, y);
        return board(idx);
    end function;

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

    function clear_occ_board return board_occ_t is
        variable temp : board_occ_t := (others => '0');
    begin
        return temp;
    end function;

    function piece_cell(kind : cell_t; rot : std_logic_vector(1 downto 0); px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 3 or py < 0 or py > 3 then
            return '0';
        end if;

        case kind is
            when PIECE_I =>
                case rot is
                    when "00" | "10" => if py = 1 and px >= 0 and px <= 3 then return '1'; end if;
                    when others => if px = 2 and py >= 0 and py <= 3 then return '1'; end if;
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
            when others => null;
        end case;
        return '0';
    end function;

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

    function digit3x5_pixel(digit : integer; px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 2 or py < 0 or py > 4 then
            return '0';
        end if;
    
        case digit is
            when 0 =>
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
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif py = 1 and px = 2 then
                    return '1';
                elsif py = 3 and px = 0 then
                    return '1';
                end if;
    
            when 3 =>
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 2 and py > 0 and py < 4 then
                    return '1';
                end if;
    
            when 4 =>
                if py = 2 then
                    return '1';
                elsif px = 2 then
                    return '1';
                elsif px = 0 and py < 2 then
                    return '1';
                end if;
    
            when 5 =>
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif py = 1 and px = 0 then
                    return '1';
                elsif py = 3 and px = 2 then
                    return '1';
                end if;
    
            when 6 =>
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif px = 0 and py > 0 and py < 4 then
                    return '1';
                elsif py = 3 and px = 2 then
                    return '1';
                end if;
    
            when 7 =>
                if py = 0 then
                    return '1';
                elsif px = 2 then
                    return '1';
                end if;
    
            when 8 =>
                if py = 0 or py = 2 or py = 4 then
                    return '1';
                elsif (px = 0 or px = 2) and py > 0 and py < 4 then
                    return '1';
                end if;
    
            when 9 =>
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
    
    function letter3x5_pixel(ch : character; px : integer; py : integer) return std_logic is
    begin
        if px < 0 or px > 2 or py < 0 or py > 4 then
            return '0';
        end if;
    
        case ch is
            when 'A' =>
                if py = 0 or py = 2 then
                    return '1';
                elsif (px = 0 or px = 2) and py /= 0 then
                    return '1';
                end if;
    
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
                if px = 0 or px = 2 then
                    return '1';
                elsif px = 1 and py > 0 and py < 4 then
                    return '1';
                end if;
    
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

    function hex_to_int(n : std_logic_vector(3 downto 0)) return integer is
    begin
        return to_integer(unsigned(n));
    end function;

end package body;
