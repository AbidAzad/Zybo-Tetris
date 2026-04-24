library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tetris_oled is
    generic(
        clockFrequencyHz : integer := 125000000;
        refreshHz        : integer := 20;
        spiHalfPeriod    : integer := 7
    );
    port(
        clk           : in  std_logic;
        rst           : in  std_logic;

        hold_kind     : in  cell_t;
        next1_kind    : in  cell_t;
        next2_kind    : in  cell_t;
        next3_kind    : in  cell_t;

        state_code    : in  std_logic_vector(2 downto 0);
        menu_sel      : in  std_logic;
        score_in      : in  std_logic_vector(15 downto 0);
        last_score_in : in  std_logic_vector(15 downto 0);
        high_score_in : in  std_logic_vector(15 downto 0);
        lines_in      : in  std_logic_vector(9 downto 0);
        level_in      : in  std_logic_vector(3 downto 0);

        oled_cs       : out std_logic;
        oled_sdin     : out std_logic;
        oled_sclk     : out std_logic;
        oled_dc       : out std_logic;
        oled_res      : out std_logic;
        oled_vbatc    : out std_logic;
        oled_vddc     : out std_logic
    );
end tetris_oled;

architecture Behavioral of tetris_oled is
    type oled_state_t is (
        PowerUpWait,
        ResetLow,
        ResetHigh,

        InitLoad,
        InitStart,
        InitWaitBusy,
        InitWaitDone,

        VbatEnableWait,

        DisplayOnLoad,
        DisplayOnStart,
        DisplayOnWaitBusy,
        DisplayOnWaitDone,

        Idle,

        PageCmd0Load,
        PageCmd0Start,
        PageCmd0WaitBusy,
        PageCmd0WaitDone,

        PageCmd1Load,
        PageCmd1Start,
        PageCmd1WaitBusy,
        PageCmd1WaitDone,

        PageCmd2Load,
        PageCmd2Start,
        PageCmd2WaitBusy,
        PageCmd2WaitDone,

        DataLoad,
        DataStart,
        DataWaitBusy,
        DataWaitDone,

        PageNext
    );

    function safe_refresh_ticks(clockHz : integer; refreshRate : integer) return integer is
        variable temp : integer;
    begin
        temp := clockHz / refreshRate;

        if temp < 1 then
            return 1;
        else
            return temp;
        end if;
    end function;

    function safe_half_period(halfPeriod : integer) return integer is
    begin
        if halfPeriod < 1 then
            return 1;
        else
            return halfPeriod;
        end if;
    end function;

    constant refreshTicks : integer := safe_refresh_ticks(clockFrequencyHz, refreshHz);
    constant spiClkDiv    : integer := safe_half_period(spiHalfPeriod);
    constant wait100ms    : integer := clockFrequencyHz / 10;
    constant wait1ms      : integer := clockFrequencyHz / 1000;
    constant wait5us      : integer := clockFrequencyHz / 200000;

    function init_cmd(index : integer) return std_logic_vector is
    begin
        case index is
            when 0  => return x"AE";
            when 1  => return x"D5";
            when 2  => return x"80";
            when 3  => return x"A8";
            when 4  => return x"1F";
            when 5  => return x"D3";
            when 6  => return x"00";
            when 7  => return x"40";
            when 8  => return x"8D";
            when 9  => return x"14";
            when 10 => return x"20";
            when 11 => return x"02";
            when 12 => return x"A1";
            when 13 => return x"C8"; 
            when 14 => return x"DA";
            when 15 => return x"02";
            when 16 => return x"81";
            when 17 => return x"8F";
            when 18 => return x"D9";
            when 19 => return x"F1";
            when 20 => return x"DB";
            when 21 => return x"40";
            when 22 => return x"A4";
            when 23 => return x"A6";
            when others => return x"00";
        end case;
    end function;

    function build_image(
        holdKind  : cell_t;
        next1Kind : cell_t;
        next2Kind : cell_t;
        next3Kind : cell_t;
        stateCode : std_logic_vector(2 downto 0);
        menuSel   : std_logic;
        scoreVal  : std_logic_vector(15 downto 0);
        lastVal   : std_logic_vector(15 downto 0);
        highVal   : std_logic_vector(15 downto 0);
        linesVal  : std_logic_vector(9 downto 0);
        levelVal  : std_logic_vector(3 downto 0)
    ) return oled_ram_t is
        variable img      : oled_ram_t := (others => (others => '0'));
        variable scoreInt : integer := to_integer(unsigned(scoreVal));
        variable lastInt  : integer := to_integer(unsigned(lastVal));
        variable highInt  : integer := to_integer(unsigned(highVal));

        procedure put_pixel(
            variable ram : inout oled_ram_t;
            x            : integer;
            y            : integer
        ) is
            variable page : integer;
            variable bitn : integer;
            variable adr  : integer;
        begin
            if x < 0 or x > 127 or y < 0 or y > 31 then
                return;
            end if;

            page := y / 8;
            bitn := y mod 8;
            adr  := page * 128 + x;
            ram(adr)(bitn) := '1';
        end procedure;

        procedure draw_char(
            variable ram : inout oled_ram_t;
            ch           : character;
            x0           : integer;
            y0           : integer;
            scale        : integer
        ) is
        begin
            for py in 0 to 4 loop
                for px in 0 to 2 loop
                    if letter3x5_pixel(ch, px, py) = '1' then
                        for sy in 0 to scale - 1 loop
                            for sx in 0 to scale - 1 loop
                                put_pixel(ram, x0 + px * scale + sx, y0 + py * scale + sy);
                            end loop;
                        end loop;
                    end if;
                end loop;
            end loop;
        end procedure;

        procedure draw_digit(
            variable ram : inout oled_ram_t;
            digit        : integer;
            x0           : integer;
            y0           : integer;
            scale        : integer
        ) is
        begin
            for py in 0 to 4 loop
                for px in 0 to 2 loop
                    if digit3x5_pixel(digit, px, py) = '1' then
                        for sy in 0 to scale - 1 loop
                            for sx in 0 to scale - 1 loop
                                put_pixel(ram, x0 + px * scale + sx, y0 + py * scale + sy);
                            end loop;
                        end loop;
                    end if;
                end loop;
            end loop;
        end procedure;

        procedure draw_icon_scaled(
            variable ram : inout oled_ram_t;
            kind         : cell_t;
            x0           : integer;
            y0           : integer;
            scale        : integer
        ) is
        begin
            for py in 0 to 7 loop
                for px in 0 to 7 loop
                    if piece_icon_pixel(kind, px, py) = '1' then
                        for sy in 0 to scale - 1 loop
                            for sx in 0 to scale - 1 loop
                                put_pixel(ram, x0 + px * scale + sx, y0 + py * scale + sy);
                            end loop;
                        end loop;
                    end if;
                end loop;
            end loop;
        end procedure;

    begin
        if stateCode = ST_TITLE then
            -- LAST ####
            draw_char(img, 'L',  2,  3, 1);
            draw_char(img, 'A',  6,  3, 1);
            draw_char(img, 'S', 10,  3, 1);
            draw_char(img, 'T', 14,  3, 1);

            draw_digit(img, (lastInt / 1000) mod 10, 24,  1, 2);
            draw_digit(img, (lastInt / 100)  mod 10, 32,  1, 2);
            draw_digit(img, (lastInt / 10)   mod 10, 40,  1, 2);
            draw_digit(img,  lastInt mod 10,         48,  1, 2);

            -- HIGH ####
            draw_char(img, 'H',  2, 19, 1);
            draw_char(img, 'I',  6, 19, 1);
            draw_char(img, 'G', 10, 19, 1);
            draw_char(img, 'H', 14, 19, 1);

            draw_digit(img, (highInt / 1000) mod 10, 24, 17, 2);
            draw_digit(img, (highInt / 100)  mod 10, 32, 17, 2);
            draw_digit(img, (highInt / 10)   mod 10, 40, 17, 2);
            draw_digit(img,  highInt mod 10,         48, 17, 2);

            -- START / RESET
            if menuSel = MENU_START then
                draw_char(img, 'S', 78, 10, 2);
                draw_char(img, 'T', 86, 10, 2);
                draw_char(img, 'A', 94, 10, 2);
                draw_char(img, 'R',102, 10, 2);
                draw_char(img, 'T',110, 10, 2);
            else
                draw_char(img, 'R', 78, 10, 2);
                draw_char(img, 'E', 86, 10, 2);
                draw_char(img, 'S', 94, 10, 2);
                draw_char(img, 'E',102, 10, 2);
                draw_char(img, 'T',110, 10, 2);
            end if;

        elsif stateCode = ST_PLAY or
              stateCode = ST_SPAWN or
              stateCode = ST_CLEAR or
              stateCode = ST_PAUSE then

            -- "SCORE" label
            draw_char(img, 'S',  5, 13, 1);
            draw_char(img, 'C',  9, 13, 1);
            draw_char(img, 'O', 13, 13, 1);
            draw_char(img, 'R', 17, 13, 1);
            draw_char(img, 'E', 21, 13, 1);

            -- 4 score digits
            draw_digit(img, (scoreInt / 1000) mod 10, 31, 11, 2);
            draw_digit(img, (scoreInt / 100)  mod 10, 39, 11, 2);
            draw_digit(img, (scoreInt / 10)   mod 10, 47, 11, 2);
            draw_digit(img,  scoreInt mod 10,         55, 11, 2);

            -- Large hold-piece icon on the right
            draw_icon_scaled(img, holdKind, 82, 6, 4);
            
        elsif stateCode = ST_GAMEOVR then
            -- LAST ####
            draw_char(img, 'L',  2,  3, 1);
            draw_char(img, 'A',  6,  3, 1);
            draw_char(img, 'S', 10,  3, 1);
            draw_char(img, 'T', 14,  3, 1);

            draw_digit(img, (lastInt / 1000) mod 10, 24,  1, 2);
            draw_digit(img, (lastInt / 100)  mod 10, 32,  1, 2);
            draw_digit(img, (lastInt / 10)   mod 10, 40,  1, 2);
            draw_digit(img,  lastInt mod 10,         48,  1, 2);

            -- HIGH ####
            draw_char(img, 'H',  2, 19, 1);
            draw_char(img, 'I',  6, 19, 1);
            draw_char(img, 'G', 10, 19, 1);
            draw_char(img, 'H', 14, 19, 1);

            draw_digit(img, (highInt / 1000) mod 10, 24, 17, 2);
            draw_digit(img, (highInt / 100)  mod 10, 32, 17, 2);
            draw_digit(img, (highInt / 10)   mod 10, 40, 17, 2);
            draw_digit(img,  highInt mod 10,         48, 17, 2);

            -- GAME / OVER
            draw_char(img, 'G', 82,  2, 2);
            draw_char(img, 'A', 90,  2, 2);
            draw_char(img, 'M', 98,  2, 2);
            draw_char(img, 'E',106,  2, 2);

            draw_char(img, 'O', 82, 18, 2);
            draw_char(img, 'V', 90, 18, 2);
            draw_char(img, 'E', 98, 18, 2);
            draw_char(img, 'R',106, 18, 2);
        end if;

        return img;
    end function;

    signal imageRam     : oled_ram_t := (others => (others => '0'));
    signal stateReg     : oled_state_t := PowerUpWait;
    signal refreshCount : integer := 0;
    signal waitCount    : integer := 0;
    signal pageIndex    : integer range 0 to 3 := 0;
    signal byteIndex    : integer range 0 to 127 := 0;
    signal initIndex    : integer range 0 to 23 := 0;

    signal resetN       : std_logic;
    signal spiEnable    : std_logic := '0';
    signal spiBusy      : std_logic;
    signal spiTx        : std_logic_vector(7 downto 0) := (others => '0');
    signal spiRx        : std_logic_vector(7 downto 0);
    signal spiSs        : std_logic_vector(0 downto 0);
    signal spiSclkRaw   : std_logic;
    signal spiMosiRaw   : std_logic;

    signal dcReg        : std_logic := '0';
    signal resReg       : std_logic := '1';
    signal vbatReg      : std_logic := '1';
    signal vddReg       : std_logic := '1';

begin
    resetN <= not rst;

    imageRam <= build_image(
        hold_kind,
        next1_kind,
        next2_kind,
        next3_kind,
        state_code,
        menu_sel,
        score_in,
        last_score_in,
        high_score_in,
        lines_in,
        level_in
    );

    oled_cs    <= spiSs(0);
    oled_sclk  <= spiSclkRaw;
    oled_sdin  <= '0' when spiMosiRaw = 'Z' else spiMosiRaw;
    oled_dc    <= dcReg;
    oled_res   <= resReg;
    oled_vbatc <= vbatReg;
    oled_vddc  <= vddReg;

    spi_inst : entity work.spi_master
        generic map(
            slaves  => 1,
            d_width => 8
        )
        port map(
            clock   => clk,
            reset_n => resetN,
            enable  => spiEnable,
            cpol    => '0',
            cpha    => '0',
            cont    => '0',
            clk_div => spiClkDiv,
            addr    => 0,
            tx_data => spiTx,
            miso    => '0',
            sclk    => spiSclkRaw,
            ss_n    => spiSs,
            mosi    => spiMosiRaw,
            busy    => spiBusy,
            rx_data => spiRx
        );

    process(clk)
    begin
        if rising_edge(clk) then
            spiEnable <= '0';

            if rst = '1' then
                stateReg     <= PowerUpWait;
                refreshCount <= 0;
                waitCount    <= 0;
                pageIndex    <= 0;
                byteIndex    <= 0;
                initIndex    <= 0;
                spiEnable    <= '0';
                spiTx        <= (others => '0');
                dcReg        <= '0';
                resReg       <= '1';
                vbatReg      <= '1';
                vddReg       <= '1';

            else
                case stateReg is
                    when PowerUpWait =>
                        vddReg  <= '0';
                        vbatReg <= '1';
                        resReg  <= '1';
                        dcReg   <= '0';

                        if waitCount < wait1ms then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ResetLow;
                        end if;

                    when ResetLow =>
                        resReg <= '0';

                        if waitCount < wait5us then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ResetHigh;
                        end if;

                    when ResetHigh =>
                        resReg    <= '1';
                        initIndex <= 0;
                        stateReg  <= InitLoad;

                    when InitLoad =>
                        spiTx    <= init_cmd(initIndex);
                        dcReg    <= '0';
                        stateReg <= InitStart;

                    when InitStart =>
                        spiEnable <= '1';
                        stateReg  <= InitWaitBusy;

                    when InitWaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= InitWaitDone;
                        end if;

                    when InitWaitDone =>
                        if spiBusy = '0' then
                            if initIndex < 23 then
                                initIndex <= initIndex + 1;
                                stateReg  <= InitLoad;
                            else
                                vbatReg   <= '0';
                                waitCount <= 0;
                                stateReg  <= VbatEnableWait;
                            end if;
                        end if;

                    when VbatEnableWait =>
                        if waitCount < wait100ms then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= DisplayOnLoad;
                        end if;

                    when DisplayOnLoad =>
                        spiTx    <= x"AF";
                        dcReg    <= '0';
                        stateReg <= DisplayOnStart;

                    when DisplayOnStart =>
                        spiEnable <= '1';
                        stateReg  <= DisplayOnWaitBusy;

                    when DisplayOnWaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= DisplayOnWaitDone;
                        end if;

                    when DisplayOnWaitDone =>
                        if spiBusy = '0' then
                            pageIndex    <= 0;
                            byteIndex    <= 0;
                            refreshCount <= 0;
                            stateReg     <= Idle;
                        end if;

                    when Idle =>
                        if refreshCount < refreshTicks then
                            refreshCount <= refreshCount + 1;
                        else
                            refreshCount <= 0;
                            pageIndex    <= 0;
                            byteIndex    <= 0;
                            stateReg     <= PageCmd0Load;
                        end if;

                    when PageCmd0Load =>
                        spiTx    <= std_logic_vector(to_unsigned(16#B0# + pageIndex, 8));
                        dcReg    <= '0';
                        stateReg <= PageCmd0Start;

                    when PageCmd0Start =>
                        spiEnable <= '1';
                        stateReg  <= PageCmd0WaitBusy;

                    when PageCmd0WaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= PageCmd0WaitDone;
                        end if;

                    when PageCmd0WaitDone =>
                        if spiBusy = '0' then
                            stateReg <= PageCmd1Load;
                        end if;

                    when PageCmd1Load =>
                        spiTx    <= x"00";
                        dcReg    <= '0';
                        stateReg <= PageCmd1Start;

                    when PageCmd1Start =>
                        spiEnable <= '1';
                        stateReg  <= PageCmd1WaitBusy;

                    when PageCmd1WaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= PageCmd1WaitDone;
                        end if;

                    when PageCmd1WaitDone =>
                        if spiBusy = '0' then
                            stateReg <= PageCmd2Load;
                        end if;

                    when PageCmd2Load =>
                        spiTx    <= x"10";
                        dcReg    <= '0';
                        stateReg <= PageCmd2Start;

                    when PageCmd2Start =>
                        spiEnable <= '1';
                        stateReg  <= PageCmd2WaitBusy;

                    when PageCmd2WaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= PageCmd2WaitDone;
                        end if;

                    when PageCmd2WaitDone =>
                        if spiBusy = '0' then
                            byteIndex <= 0;
                            stateReg  <= DataLoad;
                        end if;

                    when DataLoad =>
                        spiTx    <= imageRam(pageIndex * 128 + byteIndex);
                        dcReg    <= '1';
                        stateReg <= DataStart;

                    when DataStart =>
                        spiEnable <= '1';
                        stateReg  <= DataWaitBusy;

                    when DataWaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= DataWaitDone;
                        end if;

                    when DataWaitDone =>
                        if spiBusy = '0' then
                            stateReg <= PageNext;
                        end if;

                    when PageNext =>
                        if byteIndex < 127 then
                            byteIndex <= byteIndex + 1;
                            stateReg  <= DataLoad;
                        else
                            byteIndex <= 0;

                            if pageIndex < 3 then
                                pageIndex <= pageIndex + 1;
                                stateReg  <= PageCmd0Load;
                            else
                                pageIndex <= 0;
                                stateReg  <= Idle;
                            end if;
                        end if;

                    when others =>
                        stateReg <= Idle;
                end case;
            end if;
        end if;
    end process;
end Behavioral;