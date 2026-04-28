library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- pmod oled status display
-- streams one display byte at a time
-- this avoids buiding the full oled image as parallel logic

entity tetris_oled is
    generic(
        clockFrequencyHz : integer := 125000000;
        refreshHz        : integer := 20;
        spiHalfPeriod    : integer := 7
    );
    port(
        clk           : in  std_logic;
        rst           : in  std_logic;

        hold_kind     : in  std_logic_vector(2 downto 0);
        next1_kind    : in  std_logic_vector(2 downto 0);
        next2_kind    : in  std_logic_vector(2 downto 0);
        next3_kind    : in  std_logic_vector(2 downto 0);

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

    constant refreshPeriodTicks : integer := safe_refresh_ticks(clockFrequencyHz, refreshHz);
    constant spiHalfPeriodTicks : integer := safe_half_period(spiHalfPeriod);
    constant wait100msTicks     : integer := clockFrequencyHz / 10;
    constant wait1msTicks       : integer := clockFrequencyHz / 1000;
    constant wait5usTicks       : integer := clockFrequencyHz / 200000;

    function init_cmd(index : integer) return std_logic_vector is
    begin
        case index is
            when 0  => return x"AE"; -- display off
            when 1  => return x"D5";
            when 2  => return x"80";
            when 3  => return x"A8";
            when 4  => return x"1F"; -- 32 rows
            when 5  => return x"D3";
            when 6  => return x"00";
            when 7  => return x"40";
            when 8  => return x"8D";
            when 9  => return x"14"; -- charge pump on
            when 10 => return x"20";
            when 11 => return x"02"; -- page addressing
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

    function char_pixel(
        ch    : character;
        x0    : integer;
        y0    : integer;
        scale : integer;
        x     : integer;
        y     : integer
    ) return std_logic is
        variable px : integer;
        variable py : integer;
    begin
        if x < x0 or x >= x0 + (3 * scale) or
           y < y0 or y >= y0 + (5 * scale) then
            return '0';
        end if;

        px := (x - x0) / scale;
        py := (y - y0) / scale;

        return letter3x5_pixel(ch, px, py);
    end function;

    function digit_pixel(
        digit : integer;
        x0    : integer;
        y0    : integer;
        scale : integer;
        x     : integer;
        y     : integer
    ) return std_logic is
        variable px : integer;
        variable py : integer;
    begin
        if x < x0 or x >= x0 + (3 * scale) or
           y < y0 or y >= y0 + (5 * scale) then
            return '0';
        end if;

        px := (x - x0) / scale;
        py := (y - y0) / scale;

        return digit3x5_pixel(digit, px, py);
    end function;

    function icon_pixel(
        kind  : cell_t;
        x0    : integer;
        y0    : integer;
        scale : integer;
        x     : integer;
        y     : integer
    ) return std_logic is
        variable px : integer;
        variable py : integer;
    begin
        if x < x0 or x >= x0 + (8 * scale) or
           y < y0 or y >= y0 + (8 * scale) then
            return '0';
        end if;

        px := (x - x0) / scale;
        py := (y - y0) / scale;

        return piece_icon_pixel(kind, px, py);
    end function;

    function screen_pixel(
        x          : integer;
        y          : integer;
        holdKind   : cell_t;
        stateCode  : std_logic_vector(2 downto 0);
        menuSel    : std_logic;
        scoreVal   : std_logic_vector(15 downto 0);
        lastVal    : std_logic_vector(15 downto 0);
        highVal    : std_logic_vector(15 downto 0)
    ) return std_logic is
        variable scoreValue     : integer := to_integer(unsigned(scoreVal));
        variable lastScoreValue : integer := to_integer(unsigned(lastVal));
        variable highScoreValue : integer := to_integer(unsigned(highVal));
    begin
        -- title screen has score history on the left and menu text on the right
        if stateCode = ST_TITLE then
            if char_pixel('L',  2,  3, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('A',  6,  3, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('S', 10,  3, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('T', 14,  3, 1, x, y) = '1' then return '1'; end if;

            if digit_pixel((lastScoreValue / 1000) mod 10, 24,  1, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((lastScoreValue / 100)  mod 10, 32,  1, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((lastScoreValue / 10)   mod 10, 40,  1, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel( lastScoreValue mod 10,         48,  1, 2, x, y) = '1' then return '1'; end if;

            if char_pixel('H',  2, 19, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('I',  6, 19, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('G', 10, 19, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('H', 14, 19, 1, x, y) = '1' then return '1'; end if;

            if digit_pixel((highScoreValue / 1000) mod 10, 24, 17, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((highScoreValue / 100)  mod 10, 32, 17, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((highScoreValue / 10)   mod 10, 40, 17, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel( highScoreValue mod 10,         48, 17, 2, x, y) = '1' then return '1'; end if;

            if menuSel = MENU_START then
                if char_pixel('S', 78, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('T', 86, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('A', 94, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('R',102, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('T',110, 10, 2, x, y) = '1' then return '1'; end if;
            else
                if char_pixel('R', 78, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('E', 86, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('S', 94, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('E',102, 10, 2, x, y) = '1' then return '1'; end if;
                if char_pixel('T',110, 10, 2, x, y) = '1' then return '1'; end if;
            end if;

        elsif stateCode = ST_PLAY or stateCode = ST_SPAWN or
              stateCode = ST_CLEAR or stateCode = ST_PAUSE then
            -- play screen shows score and the held piece only
            if char_pixel('S',  5, 13, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('C',  9, 13, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('O', 13, 13, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('R', 17, 13, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('E', 21, 13, 1, x, y) = '1' then return '1'; end if;

            if digit_pixel((scoreValue / 1000) mod 10, 31, 11, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((scoreValue / 100)  mod 10, 39, 11, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((scoreValue / 10)   mod 10, 47, 11, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel( scoreValue mod 10,         55, 11, 2, x, y) = '1' then return '1'; end if;

            if icon_pixel(holdKind, 82, 6, 4, x, y) = '1' then return '1'; end if;

        elsif stateCode = ST_GAMEOVR then
            if char_pixel('L',  2,  3, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('A',  6,  3, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('S', 10,  3, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('T', 14,  3, 1, x, y) = '1' then return '1'; end if;

            if digit_pixel((lastScoreValue / 1000) mod 10, 24,  1, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((lastScoreValue / 100)  mod 10, 32,  1, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((lastScoreValue / 10)   mod 10, 40,  1, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel( lastScoreValue mod 10,         48,  1, 2, x, y) = '1' then return '1'; end if;

            if char_pixel('H',  2, 19, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('I',  6, 19, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('G', 10, 19, 1, x, y) = '1' then return '1'; end if;
            if char_pixel('H', 14, 19, 1, x, y) = '1' then return '1'; end if;

            if digit_pixel((highScoreValue / 1000) mod 10, 24, 17, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((highScoreValue / 100)  mod 10, 32, 17, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel((highScoreValue / 10)   mod 10, 40, 17, 2, x, y) = '1' then return '1'; end if;
            if digit_pixel( highScoreValue mod 10,         48, 17, 2, x, y) = '1' then return '1'; end if;

            if char_pixel('G', 82,  2, 2, x, y) = '1' then return '1'; end if;
            if char_pixel('A', 90,  2, 2, x, y) = '1' then return '1'; end if;
            if char_pixel('M', 98,  2, 2, x, y) = '1' then return '1'; end if;
            if char_pixel('E',106,  2, 2, x, y) = '1' then return '1'; end if;

            if char_pixel('O', 82, 18, 2, x, y) = '1' then return '1'; end if;
            if char_pixel('V', 90, 18, 2, x, y) = '1' then return '1'; end if;
            if char_pixel('E', 98, 18, 2, x, y) = '1' then return '1'; end if;
            if char_pixel('R',106, 18, 2, x, y) = '1' then return '1'; end if;
        end if;

        return '0';
    end function;

    function oled_byte(
        pageIndex : integer;
        byteIndex : integer;
        holdKind  : cell_t;
        stateCode : std_logic_vector(2 downto 0);
        menuSel   : std_logic;
        scoreVal  : std_logic_vector(15 downto 0);
        lastVal   : std_logic_vector(15 downto 0);
        highVal   : std_logic_vector(15 downto 0)
    ) return std_logic_vector is
        variable byteValue : std_logic_vector(7 downto 0) := (others => '0');
        variable yPixel    : integer;
    begin
        -- one byte is one vertical group of 8 pixels in the selected page
        for bitIndex in 0 to 7 loop
            yPixel := (pageIndex * 8) + bitIndex;
            byteValue(bitIndex) := screen_pixel(
                byteIndex,
                yPixel,
                holdKind,
                stateCode,
                menuSel,
                scoreVal,
                lastVal,
                highVal
            );
        end loop;

        return byteValue;
    end function;

    signal stateReg     : oled_state_t := PowerUpWait;
    signal refreshCount : integer := 0;
    signal waitCount    : integer := 0;
    signal pageIndex    : integer range 0 to 3 := 0;
    signal byteIndex    : integer range 0 to 127 := 0;
    signal initIndex    : integer range 0 to 23 := 0;

    signal reset_n      : std_logic;
    signal spiStart     : std_logic := '0';
    signal spiBusy      : std_logic;
    signal spiTx        : std_logic_vector(7 downto 0) := (others => '0');
    signal spiRx        : std_logic_vector(7 downto 0);
    signal spiSelect    : std_logic_vector(0 downto 0);
    signal spiClockRaw  : std_logic;
    signal spiDataRaw   : std_logic;

    signal dataCommandReg : std_logic := '0';
    signal oledResetReg   : std_logic := '1';
    signal oledVbatReg    : std_logic := '1';
    signal oledVddReg     : std_logic := '1';

begin
    reset_n <= not rst;

    oled_cs    <= spiSelect(0);
    oled_sclk  <= spiClockRaw;
    oled_sdin  <= '0' when spiDataRaw = 'Z' else spiDataRaw;
    oled_dc    <= dataCommandReg;
    oled_res   <= oledResetReg;
    oled_vbatc <= oledVbatReg;
    oled_vddc  <= oledVddReg;

    spi_inst : entity work.spi_master
        generic map(
            slaves  => 1,
            d_width => 8
        )
        port map(
            clock   => clk,
            reset_n => reset_n,
            enable  => spiStart,
            cpol    => '0',
            cpha    => '0',
            cont    => '0',
            clk_div => spiHalfPeriodTicks,
            addr    => 0,
            tx_data => spiTx,
            miso    => '0',
            sclk    => spiClockRaw,
            ss_n    => spiSelect,
            mosi    => spiDataRaw,
            busy    => spiBusy,
            rx_data => spiRx
        );

    process(clk)
    begin
        if rising_edge(clk) then
            spiStart <= '0';

            if rst = '1' then
                stateReg        <= PowerUpWait;
                refreshCount    <= 0;
                waitCount       <= 0;
                pageIndex       <= 0;
                byteIndex       <= 0;
                initIndex       <= 0;
                spiStart        <= '0';
                spiTx           <= (others => '0');
                dataCommandReg  <= '0';
                oledResetReg    <= '1';
                oledVbatReg     <= '1';
                oledVddReg      <= '1';

            else
                case stateReg is
                    when PowerUpWait =>
                        oledVddReg     <= '0';
                        oledVbatReg    <= '1';
                        oledResetReg   <= '1';
                        dataCommandReg <= '0';

                        if waitCount < wait1msTicks then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ResetLow;
                        end if;

                    when ResetLow =>
                        oledResetReg <= '0';

                        if waitCount < wait5usTicks then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ResetHigh;
                        end if;

                    when ResetHigh =>
                        oledResetReg <= '1';
                        initIndex    <= 0;
                        stateReg     <= InitLoad;

                    when InitLoad =>
                        spiTx          <= init_cmd(initIndex);
                        dataCommandReg <= '0';
                        stateReg       <= InitStart;

                    when InitStart =>
                        spiStart <= '1';
                        stateReg <= InitWaitBusy;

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
                                oledVbatReg <= '0';
                                waitCount   <= 0;
                                stateReg    <= VbatEnableWait;
                            end if;
                        end if;

                    when VbatEnableWait =>
                        if waitCount < wait100msTicks then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= DisplayOnLoad;
                        end if;

                    when DisplayOnLoad =>
                        spiTx          <= x"AF";
                        dataCommandReg <= '0';
                        stateReg       <= DisplayOnStart;

                    when DisplayOnStart =>
                        spiStart <= '1';
                        stateReg <= DisplayOnWaitBusy;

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
                        if refreshCount < refreshPeriodTicks then
                            refreshCount <= refreshCount + 1;
                        else
                            refreshCount <= 0;
                            pageIndex    <= 0;
                            byteIndex    <= 0;
                            stateReg     <= PageCmd0Load;
                        end if;

                    when PageCmd0Load =>
                        spiTx          <= std_logic_vector(to_unsigned(16#B0# + pageIndex, 8));
                        dataCommandReg <= '0';
                        stateReg       <= PageCmd0Start;

                    when PageCmd0Start =>
                        spiStart <= '1';
                        stateReg <= PageCmd0WaitBusy;

                    when PageCmd0WaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= PageCmd0WaitDone;
                        end if;

                    when PageCmd0WaitDone =>
                        if spiBusy = '0' then
                            stateReg <= PageCmd1Load;
                        end if;

                    when PageCmd1Load =>
                        spiTx          <= x"00";
                        dataCommandReg <= '0';
                        stateReg       <= PageCmd1Start;

                    when PageCmd1Start =>
                        spiStart <= '1';
                        stateReg <= PageCmd1WaitBusy;

                    when PageCmd1WaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= PageCmd1WaitDone;
                        end if;

                    when PageCmd1WaitDone =>
                        if spiBusy = '0' then
                            stateReg <= PageCmd2Load;
                        end if;

                    when PageCmd2Load =>
                        spiTx          <= x"10";
                        dataCommandReg <= '0';
                        stateReg       <= PageCmd2Start;

                    when PageCmd2Start =>
                        spiStart <= '1';
                        stateReg <= PageCmd2WaitBusy;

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
                        -- build only the one byte that is about to be sent
                        spiTx <= oled_byte(
                            pageIndex,
                            byteIndex,
                            hold_kind,
                            state_code,
                            menu_sel,
                            score_in,
                            last_score_in,
                            high_score_in
                        );
                        dataCommandReg <= '1';
                        stateReg       <= DataStart;

                    when DataStart =>
                        spiStart <= '1';
                        stateReg <= DataWaitBusy;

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
