library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;
use work.tetris_pkg.ALL;

entity tb_tetris_oled_dump is
end tb_tetris_oled_dump;

architecture Behavioral of tb_tetris_oled_dump is
    signal clk          : std_logic := '0';
    signal rst          : std_logic := '1';

    signal oled_cs      : std_logic;
    signal oled_sdin    : std_logic;
    signal oled_sclk    : std_logic;
    signal oled_dc      : std_logic;
    signal oled_res     : std_logic;
    signal oled_vbatc   : std_logic;
    signal oled_vddc    : std_logic;

    signal stateCode    : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuSel      : std_logic := MENU_START;
    signal scoreVal     : std_logic_vector(15 downto 0) := x"0123";
    signal lastScoreVal : std_logic_vector(15 downto 0) := x"00F0";
    signal highScoreVal : std_logic_vector(15 downto 0) := x"0456";
    signal linesVal     : std_logic_vector(9 downto 0)  := std_logic_vector(to_unsigned(14, 10));
    signal levelVal     : std_logic_vector(3 downto 0)  := std_logic_vector(to_unsigned(3, 4));

    procedure read_spi_byte(
        signal cs_in    : in std_logic;
        signal sclk_in  : in std_logic;
        signal sdin_in  : in std_logic;
        signal dc_in    : in std_logic;
        variable byte_v : out std_logic_vector(7 downto 0);
        variable isData : out std_logic
    ) is
    begin
        wait until falling_edge(cs_in);
        isData := dc_in;

        for bitPos in 7 downto 0 loop
            wait until rising_edge(sclk_in);
            byte_v(bitPos) := sdin_in;
        end loop;

        wait until rising_edge(cs_in);
    end procedure;

    procedure capture_frame(
        signal cs_in   : in std_logic;
        signal sclk_in : in std_logic;
        signal sdin_in : in std_logic;
        signal dc_in   : in std_logic;
        variable ram   : out oled_ram_t
    ) is
        variable byte_v : std_logic_vector(7 downto 0);
        variable isData : std_logic;
        variable idx    : integer;
    begin
        ram := (others => (others => '0'));

        -- Wait for the start of a clean frame.
        -- In page mode, page 0 begins with command B0.
        loop
            read_spi_byte(cs_in, sclk_in, sdin_in, dc_in, byte_v, isData);
            exit when isData = '0' and byte_v = x"B0";
        end loop;

        -- After that, just collect the next 512 data bytes.
        idx := 0;
        while idx < 512 loop
            read_spi_byte(cs_in, sclk_in, sdin_in, dc_in, byte_v, isData);
            if isData = '1' then
                ram(idx) := byte_v;
                idx := idx + 1;
            end if;
        end loop;
    end procedure;

    procedure dump_ppm(
        file ppm_file : text;
        constant ram  : in oled_ram_t
    ) is
        variable L     : line;
        variable adr   : integer;
        variable bitn  : integer;
        variable pixel : std_logic;
    begin
        L := null;
        write(L, string'("P3"));
        writeline(ppm_file, L);

        L := null;
        write(L, string'("128 32"));
        writeline(ppm_file, L);

        L := null;
        write(L, string'("255"));
        writeline(ppm_file, L);

        for y in 0 to 31 loop
            L := null;
            for x in 0 to 127 loop
                adr  := (y / 8) * 128 + x;
                bitn := y mod 8;
                pixel := ram(adr)(bitn);

                if pixel = '1' then
                    write(L, string'("255 255 255"));
                else
                    write(L, string'("0 0 0"));
                end if;

                if x /= 127 then
                    write(L, string'(" "));
                end if;
            end loop;
            writeline(ppm_file, L);
        end loop;
    end procedure;
begin
    clk <= not clk after 4 ns;

    dut : entity work.tetris_oled
        generic map(
            -- Keep these "slow" values, but the 125 MHz TB clock makes sim go fast enough.
            clockFrequencyHz => 1000000,
            refreshHz        => 100,
            spiHalfPeriod    => 1
        )
        port map(
            clk           => clk,
            rst           => rst,
            hold_kind     => PIECE_T,
            next1_kind    => PIECE_I,
            next2_kind    => PIECE_O,
            next3_kind    => PIECE_L,
            state_code    => stateCode,
            menu_sel      => menuSel,
            score_in      => scoreVal,
            last_score_in => lastScoreVal,
            high_score_in => highScoreVal,
            lines_in      => linesVal,
            level_in      => levelVal,
            oled_cs       => oled_cs,
            oled_sdin     => oled_sdin,
            oled_sclk     => oled_sclk,
            oled_dc       => oled_dc,
            oled_res      => oled_res,
            oled_vbatc    => oled_vbatc,
            oled_vddc     => oled_vddc
        );

    process
        file title_file : text open write_mode is "oled_title.ppm";
        file play_file  : text open write_mode is "oled_play.ppm";
        file over_file  : text open write_mode is "oled_gameover.ppm";

        variable title_ram : oled_ram_t;
        variable play_ram  : oled_ram_t;
        variable over_ram  : oled_ram_t;
    begin
        wait for 100 ns;
        rst <= '0';

        -- Title frame
        stateCode <= ST_TITLE;
        menuSel   <= MENU_START;
        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, title_ram);
        dump_ppm(title_file, title_ram);

        -- Play frame: score + hold piece
        stateCode <= ST_PLAY;
        scoreVal  <= x"0123";
        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, play_ram);
        dump_ppm(play_file, play_ram);

        -- Game over frame
        stateCode <= ST_GAMEOVR;
        scoreVal  <= x"0456";
        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, over_ram);
        dump_ppm(over_file, over_ram);

        report "tb_tetris_oled_dump completed successfully" severity note;
        wait;
    end process;
end Behavioral;