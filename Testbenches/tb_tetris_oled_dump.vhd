library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;
use work.tetris_pkg.ALL;

-- oled image dump test
-- rebuilds 128x32 oled frames from the real spi bytes

entity tb_tetris_oled_dump is
end tb_tetris_oled_dump;

architecture Behavioral of tb_tetris_oled_dump is
    -- local OLED frame storage for the dump only
    subtype oled_byte_t is std_logic_vector(7 downto 0);
    type oled_ram_t is array (0 to 511) of oled_byte_t;

    signal clk             : std_logic := '0';
    signal rst             : std_logic := '1';

    signal oled_cs         : std_logic;
    signal oled_sdin       : std_logic;
    signal oled_sclk       : std_logic;
    signal oled_dc         : std_logic;
    signal oled_res        : std_logic;
    signal oled_vbatc      : std_logic;
    signal oled_vddc       : std_logic;

    signal holdKindValue   : std_logic_vector(2 downto 0) := PIECE_T;
    signal next1Value      : std_logic_vector(2 downto 0) := PIECE_I;
    signal next2Value      : std_logic_vector(2 downto 0) := PIECE_O;
    signal next3Value      : std_logic_vector(2 downto 0) := PIECE_L;

    signal stateCodeValue  : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuChoice      : std_logic := MENU_START;

    signal scoreValue      : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(123, 16));
    signal lastScoreValue  : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(240, 16));
    signal highScoreValue  : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(456, 16));
    signal linesValue      : std_logic_vector(9 downto 0)  := std_logic_vector(to_unsigned(14, 10));
    signal levelValue      : std_logic_vector(3 downto 0)  := std_logic_vector(to_unsigned(3, 4));

    -- grab one spi byte from the oled bus
    -- dc tells us if the byte is command or data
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

        -- sample dc at the start of the byte
        isData := dc_in;

        for bitPos in 7 downto 0 loop
            wait until rising_edge(sclk_in);
            byte_v(bitPos) := sdin_in;
        end loop;

        wait until rising_edge(cs_in);
    end procedure;

    -- wait for page 0 command and then collect one full 128x32 frame
    -- commands between pages are ignored, only data bytes go into ram
    procedure capture_frame(
        signal cs_in   : in std_logic;
        signal sclk_in : in std_logic;
        signal sdin_in : in std_logic;
        signal dc_in   : in std_logic;
        variable ram   : out oled_ram_t
    ) is
        variable byte_v : std_logic_vector(7 downto 0);
        variable isData : std_logic;
        variable index  : integer;
    begin
        ram := (others => (others => '0'));

        -- page 0 starts with B0
        loop
            read_spi_byte(cs_in, sclk_in, sdin_in, dc_in, byte_v, isData);
            exit when isData = '0' and byte_v = x"B0";
        end loop;

        index := 0;

        while index < 512 loop
            read_spi_byte(cs_in, sclk_in, sdin_in, dc_in, byte_v, isData);

            if isData = '1' then
                ram(index) := byte_v;
                index := index + 1;
            end if;
        end loop;
    end procedure;

    -- write the captured oled ram as a black/white PPM image
    procedure dump_ppm(
        file ppm_file : text;
        constant ram  : in oled_ram_t
    ) is
        variable lineOut : line;
        variable address : integer;
        variable bitNum  : integer;
        variable pixelOn : std_logic;
    begin
        lineOut := null;
        write(lineOut, string'("P3"));
        writeline(ppm_file, lineOut);

        lineOut := null;
        write(lineOut, string'("128 32"));
        writeline(ppm_file, lineOut);

        lineOut := null;
        write(lineOut, string'("255"));
        writeline(ppm_file, lineOut);

        for y in 0 to 31 loop
            lineOut := null;

            for x in 0 to 127 loop
                address := (y / 8) * 128 + x;
                bitNum  := y mod 8;
                pixelOn := ram(address)(bitNum);

                if pixelOn = '1' then
                    write(lineOut, string'("255 255 255"));
                else
                    write(lineOut, string'("0 0 0"));
                end if;

                if x /= 127 then
                    write(lineOut, string'(" "));
                end if;
            end loop;

            writeline(ppm_file, lineOut);
        end loop;
    end procedure;

begin
    -- fast sim clock
    clk <= not clk after 4 ns;

    dut : entity work.tetris_oled
        generic map(
            clockFrequencyHz => 1000000,
            refreshHz        => 1000,
            spiHalfPeriod    => 1
        )
        port map(
            clk           => clk,
            rst           => rst,
            hold_kind     => holdKindValue,
            next1_kind    => next1Value,
            next2_kind    => next2Value,
            next3_kind    => next3Value,
            state_code    => stateCodeValue,
            menu_sel      => menuChoice,
            score_in      => scoreValue,
            last_score_in => lastScoreValue,
            high_score_in => highScoreValue,
            lines_in      => linesValue,
            level_in      => levelValue,
            oled_cs       => oled_cs,
            oled_sdin     => oled_sdin,
            oled_sclk     => oled_sclk,
            oled_dc       => oled_dc,
            oled_res      => oled_res,
            oled_vbatc    => oled_vbatc,
            oled_vddc     => oled_vddc
        );

    process
        file titleFile : text open write_mode is "oled_title.ppm";
        file playFile  : text open write_mode is "oled_play.ppm";
        file clearFile : text open write_mode is "oled_clear.ppm";
        file pauseFile : text open write_mode is "oled_pause.ppm";
        file overFile  : text open write_mode is "oled_gameover.ppm";

        variable titleRam : oled_ram_t;
        variable playRam  : oled_ram_t;
        variable clearRam : oled_ram_t;
        variable pauseRam : oled_ram_t;
        variable overRam  : oled_ram_t;
    begin
        -- reset release
        wait for 100 ns;
        rst <= '0';

        -- title screen
        -- should show title/start plus last/high score memory
        stateCodeValue <= ST_TITLE;
        menuChoice     <= MENU_START;
        scoreValue     <= std_logic_vector(to_unsigned(0, 16));
        lastScoreValue <= std_logic_vector(to_unsigned(240, 16));
        highScoreValue <= std_logic_vector(to_unsigned(456, 16));

        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, titleRam);
        dump_ppm(titleFile, titleRam);

        -- gameplay screen
        -- should show score hold next level and lines
        stateCodeValue <= ST_PLAY;
        holdKindValue  <= PIECE_T;
        next1Value     <= PIECE_I;
        next2Value     <= PIECE_O;
        next3Value     <= PIECE_L;
        scoreValue     <= std_logic_vector(to_unsigned(123, 16));
        linesValue     <= std_logic_vector(to_unsigned(14, 10));
        levelValue     <= std_logic_vector(to_unsigned(3, 4));

        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, playRam);
        dump_ppm(playFile, playRam);

        -- clear state
        -- should show LINE CLEAR on the status line
        stateCodeValue <= ST_CLEAR;
        scoreValue     <= std_logic_vector(to_unsigned(223, 16));
        linesValue     <= std_logic_vector(to_unsigned(15, 10));

        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, clearRam);
        dump_ppm(clearFile, clearRam);

        -- pause state
        -- should show paused layout
        stateCodeValue <= ST_PAUSE;

        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, pauseRam);
        dump_ppm(pauseFile, pauseRam);

        -- game over screen
        -- should show game over plus last/high score memory
        stateCodeValue <= ST_GAMEOVR;
        scoreValue     <= std_logic_vector(to_unsigned(456, 16));
        lastScoreValue <= std_logic_vector(to_unsigned(456, 16));
        highScoreValue <= std_logic_vector(to_unsigned(456, 16));

        capture_frame(oled_cs, oled_sclk, oled_sdin, oled_dc, overRam);
        dump_ppm(overFile, overRam);

        report "tb_tetris_oled_dump completed successfully and wrote OLED PPM files" severity note;
        wait;
    end process;

end Behavioral;