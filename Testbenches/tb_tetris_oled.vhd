library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;
use work.tetris_pkg.ALL;

-- OLED SPI dump test
-- writes the first command/data bytes to oled_spi_dump.txt

entity tb_tetris_oled_dump is
end tb_tetris_oled_dump;

architecture Behavioral of tb_tetris_oled_dump is
    signal clk           : std_logic := '0';
    signal rst           : std_logic := '1';
    signal hold_kind     : std_logic_vector(2 downto 0) := PIECE_T;
    signal next1_kind    : std_logic_vector(2 downto 0) := PIECE_I;
    signal next2_kind    : std_logic_vector(2 downto 0) := PIECE_O;
    signal next3_kind    : std_logic_vector(2 downto 0) := PIECE_L;
    signal state_code    : std_logic_vector(2 downto 0) := ST_PLAY;
    signal menu_sel      : std_logic := MENU_START;
    signal score_in      : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(120, 16));
    signal last_score_in : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(450, 16));
    signal high_score_in : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(1200, 16));
    signal lines_in      : std_logic_vector(9 downto 0) := std_logic_vector(to_unsigned(3, 10));
    signal level_in      : std_logic_vector(3 downto 0) := x"2";
    signal oled_cs       : std_logic;
    signal oled_sdin     : std_logic;
    signal oled_sclk     : std_logic;
    signal oled_dc       : std_logic;
    signal oled_res      : std_logic;
    signal oled_vbatc    : std_logic;
    signal oled_vddc     : std_logic;

    signal done_collecting : std_logic := '0';

    function hex_digit(value : integer) return character is
    begin
        case value is
            when 0 => return '0'; when 1 => return '1'; when 2 => return '2'; when 3 => return '3';
            when 4 => return '4'; when 5 => return '5'; when 6 => return '6'; when 7 => return '7';
            when 8 => return '8'; when 9 => return '9'; when 10 => return 'A'; when 11 => return 'B';
            when 12 => return 'C'; when 13 => return 'D'; when 14 => return 'E'; when others => return 'F';
        end case;
    end function;

    procedure write_hex_byte(variable row : inout line; constant value : in std_logic_vector(7 downto 0)) is
        variable highNibble : integer;
        variable lowNibble  : integer;
    begin
        highNibble := to_integer(unsigned(value(7 downto 4)));
        lowNibble  := to_integer(unsigned(value(3 downto 0)));
        write(row, hex_digit(highNibble));
        write(row, hex_digit(lowNibble));
    end procedure;
begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_oled
        generic map(
            clockFrequencyHz => 10000,
            refreshHz        => 500,
            spiHalfPeriod    => 1
        )
        port map(
            clk           => clk,
            rst           => rst,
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
            oled_cs       => oled_cs,
            oled_sdin     => oled_sdin,
            oled_sclk     => oled_sclk,
            oled_dc       => oled_dc,
            oled_res      => oled_res,
            oled_vbatc    => oled_vbatc,
            oled_vddc     => oled_vddc
        );

    monitor : process
        file dumpFile : text open write_mode is "oled_spi_dump.txt";
        variable row       : line;
        variable shiftByte : std_logic_vector(7 downto 0);
        variable byteCount : integer := 0;
    begin
        write(row, string'("index dc byte"));
        writeline(dumpFile, row);

        while byteCount < 80 loop
            wait until oled_cs = '0';
            shiftByte := (others => '0');

            for bitIndex in 7 downto 0 loop
                wait until rising_edge(oled_sclk);
                shiftByte(bitIndex) := oled_sdin;
            end loop;

            write(row, byteCount);
            write(row, string'(" "));
            if oled_dc = '1' then
                write(row, string'("DATA 0x"));
            else
                write(row, string'("CMD  0x"));
            end if;
            write_hex_byte(row, shiftByte);
            writeline(dumpFile, row);

            byteCount := byteCount + 1;
        end loop;

        done_collecting <= '1';
        wait;
    end process;

    process
    begin
        wait for 80 ns;
        rst <= '0';
        wait until done_collecting = '1';
        report "tb_tetris_oled_dump completed successfully and wrote oled_spi_dump.txt" severity note;
        wait;
    end process;
end Behavioral;
