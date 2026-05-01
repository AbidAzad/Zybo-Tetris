-- tetris_oled
-- direct OLED driver for the pmod OLED
-- screen is four text rows on a 128 by 32 display
-- status text comes from the current game state

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- pmod oled status display
-- uses page text instead of pixel scanning so the OLED path is short enough for timing

entity tetris_oled is
    generic(
        clockFrequencyHz : integer := 125000000;
        refreshHz        : integer := 20;
        spiHalfPeriod    : integer := 25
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

        -- output pin assignments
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
    -- OLED init and refresh state machine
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

        DataBuild,
        DataLoad,
        DataStart,
        DataWaitBusy,
        DataWaitDone,

        PageNext
    );

    -- decimal digits are stored separately so drawing stays simple
    type digit_array_t is array (0 to 4) of integer range 0 to 9;

    -- binary to BCD converter state
    type convert_state_t is (
        ConvertStart,
        ConvertRun
    );

    -- which number the converter is currently updating
    type convert_target_t is (
        ConvertScore,
        ConvertLast,
        ConvertHigh,
        ConvertLines
    );

    -- small local SPI byte shifter
    type spi_state_t is (
        SpiIdle,
        SpiSetup,
        SpiHigh,
        SpiDone
    );

    -- protect against bad generic values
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

    -- protect the SPI timing generic
    function safe_half_period(halfPeriod : integer) return integer is
    begin
        if halfPeriod < 1 then
            return 1;
        else
            return halfPeriod;
        end if;
    end function;

    -- timing constants for refresh init and SPI
    constant refreshPeriodTicks : integer := safe_refresh_ticks(clockFrequencyHz, refreshHz);
    constant spiHalfPeriodTicks : integer := safe_half_period(spiHalfPeriod);
    constant wait100msTicks     : integer := clockFrequencyHz / 10;
    constant wait1msTicks       : integer := clockFrequencyHz / 1000;
    constant wait5usTicks       : integer := clockFrequencyHz / 200000;

    -- SSD1306 init sequence for the 128 by 32 OLED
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

    -- piece id to one letter for OLED text
    function piece_letter(kind : cell_t) return character is
    begin
        case kind is
            when PIECE_I => return 'I';
            when PIECE_O => return 'O';
            when PIECE_T => return 'T';
            when PIECE_S => return 'S';
            when PIECE_Z => return 'Z';
            when PIECE_J => return 'J';
            when PIECE_L => return 'L';
            when others  => return 'N';
        end case;
    end function;

    -- single hex digit helper for level
    function hex_char(valueIn : std_logic_vector(3 downto 0)) return character is
        variable value : integer;
    begin
        value := to_integer(unsigned(valueIn));
        case value is
            when 0  => return '0';
            when 1  => return '1';
            when 2  => return '2';
            when 3  => return '3';
            when 4  => return '4';
            when 5  => return '5';
            when 6  => return '6';
            when 7  => return '7';
            when 8  => return '8';
            when 9  => return '9';
            when 10 => return 'A';
            when 11 => return 'B';
            when 12 => return 'C';
            when 13 => return 'D';
            when 14 => return 'E';
            when others => return 'F';
        end case;
    end function;

    -- decimal digit to character
    function digit_char(digit : integer) return character is
    begin
        case digit is
            when 0 => return '0';
            when 1 => return '1';
            when 2 => return '2';
            when 3 => return '3';
            when 4 => return '4';
            when 5 => return '5';
            when 6 => return '6';
            when 7 => return '7';
            when 8 => return '8';
            when others => return '9';
        end case;
    end function;

    -- main OLED text layout
    -- this decides what each row and column should show
    function screen_char(
        pageIndex : integer;
        charIndex : integer;
        holdKind  : cell_t;
        next1Kind : cell_t;
        next2Kind : cell_t;
        next3Kind : cell_t;
        stateCode : std_logic_vector(2 downto 0);
        menuSel   : std_logic;
        scoreDigs : digit_array_t;
        lastDigs  : digit_array_t;
        highDigs  : digit_array_t;
        lineDigs  : digit_array_t;
        levelIn   : std_logic_vector(3 downto 0)
    ) return character is
        variable ch : character := ' ';
    begin
        ch := ' ';

        case pageIndex is
            when 0 =>
                if stateCode = ST_TITLE then
                    case charIndex is
                        when 0 => ch := 'T'; when 1 => ch := 'E'; when 2 => ch := 'T';
                        when 3 => ch := 'R'; when 4 => ch := 'I'; when 5 => ch := 'S';
                        when 8 =>
                            if menuSel = MENU_START then ch := 'S'; else ch := 'R'; end if;
                        when 9 =>
                            if menuSel = MENU_START then ch := 'T'; else ch := 'E'; end if;
                        when 10 =>
                            if menuSel = MENU_START then ch := 'A'; else ch := 'S'; end if;
                        when 11 =>
                            if menuSel = MENU_START then ch := 'R'; else ch := 'E'; end if;
                        when 12 =>
                            if menuSel = MENU_START then ch := 'T'; else ch := 'T'; end if;
                        when others => ch := ' ';
                    end case;
                elsif stateCode = ST_GAMEOVR then
                    case charIndex is
                        when 0 => ch := 'G'; when 1 => ch := 'A'; when 2 => ch := 'M'; when 3 => ch := 'E';
                        when 5 => ch := 'O'; when 6 => ch := 'V'; when 7 => ch := 'E'; when 8 => ch := 'R';
                        when others => ch := ' ';
                    end case;
                elsif stateCode = ST_PAUSE then
                    case charIndex is
                        when 0 => ch := 'P'; when 1 => ch := 'A'; when 2 => ch := 'U'; when 3 => ch := 'S'; when 4 => ch := 'E'; when 5 => ch := 'D';
                        when others => ch := ' ';
                    end case;
                else
                    case charIndex is
                        when 0 => ch := 'S'; when 1 => ch := 'C'; when 2 => ch := 'O'; when 3 => ch := 'R'; when 4 => ch := 'E';
                        when 6 => ch := digit_char(scoreDigs(0));
                        when 7 => ch := digit_char(scoreDigs(1));
                        when 8 => ch := digit_char(scoreDigs(2));
                        when 9 => ch := digit_char(scoreDigs(3));
                        when 10 => ch := digit_char(scoreDigs(4));
                        when others => ch := ' ';
                    end case;
                end if;

            when 1 =>
                if stateCode = ST_TITLE or stateCode = ST_GAMEOVR then
                    ch := ' ';
                else
                    case charIndex is
                        when 0 => ch := 'H'; when 1 => ch := 'O'; when 2 => ch := 'L'; when 3 => ch := 'D';
                        when 5 => ch := piece_letter(holdKind);
                        when 8 => ch := 'N'; when 9 => ch := 'E'; when 10 => ch := 'X'; when 11 => ch := 'T';
                        when 13 => ch := piece_letter(next1Kind);
                        when 15 => ch := piece_letter(next2Kind);
                        when 17 => ch := piece_letter(next3Kind);
                        when others => ch := ' ';
                    end case;
                end if;

            when 2 =>
                if stateCode = ST_TITLE or stateCode = ST_GAMEOVR then
                    case charIndex is
                        when 0 => ch := 'L'; when 1 => ch := 'A'; when 2 => ch := 'S'; when 3 => ch := 'T';
                        when 5 => ch := digit_char(lastDigs(0));
                        when 6 => ch := digit_char(lastDigs(1));
                        when 7 => ch := digit_char(lastDigs(2));
                        when 8 => ch := digit_char(lastDigs(3));
                        when 9 => ch := digit_char(lastDigs(4));
                        when others => ch := ' ';
                    end case;
                else
                    case charIndex is
                        when 0 => ch := 'L'; when 1 => ch := 'E'; when 2 => ch := 'V'; when 3 => ch := 'E'; when 4 => ch := 'L';
                        when 6 => ch := hex_char(levelIn);
                        when others => ch := ' ';
                    end case;
                end if;

            when others =>
                if stateCode = ST_TITLE or stateCode = ST_GAMEOVR then
                    case charIndex is
                        when 0 => ch := 'H'; when 1 => ch := 'I'; when 2 => ch := 'G'; when 3 => ch := 'H';
                        when 5 => ch := digit_char(highDigs(0));
                        when 6 => ch := digit_char(highDigs(1));
                        when 7 => ch := digit_char(highDigs(2));
                        when 8 => ch := digit_char(highDigs(3));
                        when 9 => ch := digit_char(highDigs(4));
                        when others => ch := ' ';
                    end case;
                elsif stateCode = ST_CLEAR then
                    case charIndex is
                        when 0 => ch := 'L'; when 1 => ch := 'I'; when 2 => ch := 'N'; when 3 => ch := 'E';
                        when 5 => ch := 'C'; when 6 => ch := 'L'; when 7 => ch := 'E'; when 8 => ch := 'A'; when 9 => ch := 'R';
                        when 10 => ch := '!';
                        when others => ch := ' ';
                    end case;
                else
                    case charIndex is
                        when 0 => ch := 'L'; when 1 => ch := 'I'; when 2 => ch := 'N'; when 3 => ch := 'E'; when 4 => ch := 'S';
                        when 6 => ch := digit_char(lineDigs(1));
                        when 7 => ch := digit_char(lineDigs(2));
                        when 8 => ch := digit_char(lineDigs(3));
                        when 9 => ch := digit_char(lineDigs(4));
                        when others => ch := ' ';
                    end case;
                end if;
        end case;

        return ch;
    end function;

    -- 5 by 7 bitmap font stored as columns
    function font_col(ch : character; col : integer) return std_logic_vector is
    begin
        if col > 4 then
            return x"00";
        end if;

        case ch is
            when '0' => case col is when 0 => return x"3E"; when 1 => return x"51"; when 2 => return x"49"; when 3 => return x"45"; when others => return x"3E"; end case;
            when '1' => case col is when 0 => return x"00"; when 1 => return x"42"; when 2 => return x"7F"; when 3 => return x"40"; when others => return x"00"; end case;
            when '2' => case col is when 0 => return x"42"; when 1 => return x"61"; when 2 => return x"51"; when 3 => return x"49"; when others => return x"46"; end case;
            when '3' => case col is when 0 => return x"21"; when 1 => return x"41"; when 2 => return x"45"; when 3 => return x"4B"; when others => return x"31"; end case;
            when '4' => case col is when 0 => return x"18"; when 1 => return x"14"; when 2 => return x"12"; when 3 => return x"7F"; when others => return x"10"; end case;
            when '5' => case col is when 0 => return x"27"; when 1 => return x"45"; when 2 => return x"45"; when 3 => return x"45"; when others => return x"39"; end case;
            when '6' => case col is when 0 => return x"3C"; when 1 => return x"4A"; when 2 => return x"49"; when 3 => return x"49"; when others => return x"30"; end case;
            when '7' => case col is when 0 => return x"01"; when 1 => return x"71"; when 2 => return x"09"; when 3 => return x"05"; when others => return x"03"; end case;
            when '8' => case col is when 0 => return x"36"; when 1 => return x"49"; when 2 => return x"49"; when 3 => return x"49"; when others => return x"36"; end case;
            when '9' => case col is when 0 => return x"06"; when 1 => return x"49"; when 2 => return x"49"; when 3 => return x"29"; when others => return x"1E"; end case;
            when 'A' => case col is when 0 => return x"7E"; when 1 => return x"11"; when 2 => return x"11"; when 3 => return x"11"; when others => return x"7E"; end case;
            when 'B' => case col is when 0 => return x"7F"; when 1 => return x"49"; when 2 => return x"49"; when 3 => return x"49"; when others => return x"36"; end case;
            when 'C' => case col is when 0 => return x"3E"; when 1 => return x"41"; when 2 => return x"41"; when 3 => return x"41"; when others => return x"22"; end case;
            when 'D' => case col is when 0 => return x"7F"; when 1 => return x"41"; when 2 => return x"41"; when 3 => return x"22"; when others => return x"1C"; end case;
            when 'E' => case col is when 0 => return x"7F"; when 1 => return x"49"; when 2 => return x"49"; when 3 => return x"49"; when others => return x"41"; end case;
            when 'F' => case col is when 0 => return x"7F"; when 1 => return x"09"; when 2 => return x"09"; when 3 => return x"09"; when others => return x"01"; end case;
            when 'G' => case col is when 0 => return x"3E"; when 1 => return x"41"; when 2 => return x"49"; when 3 => return x"49"; when others => return x"7A"; end case;
            when 'H' => case col is when 0 => return x"7F"; when 1 => return x"08"; when 2 => return x"08"; when 3 => return x"08"; when others => return x"7F"; end case;
            when 'I' => case col is when 0 => return x"00"; when 1 => return x"41"; when 2 => return x"7F"; when 3 => return x"41"; when others => return x"00"; end case;
            when 'J' => case col is when 0 => return x"20"; when 1 => return x"40"; when 2 => return x"41"; when 3 => return x"3F"; when others => return x"01"; end case;
            when 'K' => case col is when 0 => return x"7F"; when 1 => return x"08"; when 2 => return x"14"; when 3 => return x"22"; when others => return x"41"; end case;
            when 'L' => case col is when 0 => return x"7F"; when 1 => return x"40"; when 2 => return x"40"; when 3 => return x"40"; when others => return x"40"; end case;
            when 'M' => case col is when 0 => return x"7F"; when 1 => return x"02"; when 2 => return x"0C"; when 3 => return x"02"; when others => return x"7F"; end case;
            when 'N' => case col is when 0 => return x"7F"; when 1 => return x"04"; when 2 => return x"08"; when 3 => return x"10"; when others => return x"7F"; end case;
            when 'O' => case col is when 0 => return x"3E"; when 1 => return x"41"; when 2 => return x"41"; when 3 => return x"41"; when others => return x"3E"; end case;
            when 'P' => case col is when 0 => return x"7F"; when 1 => return x"09"; when 2 => return x"09"; when 3 => return x"09"; when others => return x"06"; end case;
            when 'R' => case col is when 0 => return x"7F"; when 1 => return x"09"; when 2 => return x"19"; when 3 => return x"29"; when others => return x"46"; end case;
            when 'S' => case col is when 0 => return x"46"; when 1 => return x"49"; when 2 => return x"49"; when 3 => return x"49"; when others => return x"31"; end case;
            when 'T' => case col is when 0 => return x"01"; when 1 => return x"01"; when 2 => return x"7F"; when 3 => return x"01"; when others => return x"01"; end case;
            when 'U' => case col is when 0 => return x"3F"; when 1 => return x"40"; when 2 => return x"40"; when 3 => return x"40"; when others => return x"3F"; end case;
            when 'V' => case col is when 0 => return x"1F"; when 1 => return x"20"; when 2 => return x"40"; when 3 => return x"20"; when others => return x"1F"; end case;
            when 'W' => case col is when 0 => return x"7F"; when 1 => return x"20"; when 2 => return x"18"; when 3 => return x"20"; when others => return x"7F"; end case;
            when 'X' => case col is when 0 => return x"63"; when 1 => return x"14"; when 2 => return x"08"; when 3 => return x"14"; when others => return x"63"; end case;
            when 'Y' => case col is when 0 => return x"07"; when 1 => return x"08"; when 2 => return x"70"; when 3 => return x"08"; when others => return x"07"; end case;
            when 'Z' => case col is when 0 => return x"61"; when 1 => return x"51"; when 2 => return x"49"; when 3 => return x"45"; when others => return x"43"; end case;
            when '!' => case col is when 0 => return x"00"; when 1 => return x"00"; when 2 => return x"5F"; when 3 => return x"00"; when others => return x"00"; end case;
            when others => return x"00";
        end case;
    end function;

    -- build one display byte from the selected text row
    function oled_byte(
        pageIndex : integer;
        charIndex : integer;
        charColumn: integer;
        holdKind  : cell_t;
        next1Kind : cell_t;
        next2Kind : cell_t;
        next3Kind : cell_t;
        stateCode : std_logic_vector(2 downto 0);
        menuSel   : std_logic;
        scoreDigs : digit_array_t;
        lastDigs  : digit_array_t;
        highDigs  : digit_array_t;
        lineDigs  : digit_array_t;
        levelIn   : std_logic_vector(3 downto 0)
    ) return std_logic_vector is
        variable ch : character;
    begin
        if charColumn = 5 or charIndex > 20 then
            return x"00";
        end if;

        ch := screen_char(
            pageIndex,
            charIndex,
            holdKind,
            next1Kind,
            next2Kind,
            next3Kind,
            stateCode,
            menuSel,
            scoreDigs,
            lastDigs,
            highDigs,
            lineDigs,
            levelIn
        );

        return font_col(ch, charColumn);
    end function;

    -- main OLED controller registers
    signal stateReg     : oled_state_t := PowerUpWait;
    signal refreshCount : integer := 0;
    signal waitCount    : integer := 0;
    signal pageIndex    : integer range 0 to 3 := 0;
    signal byteIndex    : integer range 0 to 127 := 0;
    signal initIndex    : integer range 0 to 23 := 0;
    signal charIndex    : integer range 0 to 21 := 0;
    signal charColumn   : integer range 0 to 5 := 0;

    -- local SPI byte transfer registers
    signal spiStart     : std_logic := '0';
    signal spiBusy      : std_logic := '0';
    signal spiTx        : std_logic_vector(7 downto 0) := (others => '0');
    signal spiStateReg  : spi_state_t := SpiIdle;
    signal spiCountReg  : integer := 0;
    signal spiBitReg    : integer range 0 to 7 := 0;
    signal spiShiftReg  : std_logic_vector(7 downto 0) := (others => '0');
    signal spiCsReg     : std_logic := '1';
    signal spiClockReg  : std_logic := '0';
    signal spiDataReg   : std_logic := '0';

    -- OLED control pins and display latch values
    signal dataCommandReg : std_logic := '0';
    signal oledResetReg   : std_logic := '1';
    signal oledVbatReg    : std_logic := '1';
    signal oledVddReg     : std_logic := '1';

    -- latched game values used while refreshing the screen
    signal holdKindDisplay  : cell_t := PIECE_NONE;
    signal next1KindDisplay : cell_t := PIECE_NONE;
    signal next2KindDisplay : cell_t := PIECE_NONE;
    signal next3KindDisplay : cell_t := PIECE_NONE;
    signal stateCodeDisplay : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuSelDisplay   : std_logic := MENU_START;
    signal levelDisplay     : std_logic_vector(3 downto 0) := (others => '0');

    -- converted display digits
    signal scoreDigitsReg : digit_array_t := (0, 0, 0, 0, 0);
    signal lastDigitsReg  : digit_array_t := (0, 0, 0, 0, 0);
    signal highDigitsReg  : digit_array_t := (0, 0, 0, 0, 0);
    signal lineDigitsReg  : digit_array_t := (0, 0, 0, 0, 0);
    signal dataByteReg    : std_logic_vector(7 downto 0) := (others => '0');

    -- double dabble converter registers
    signal convertState    : convert_state_t := ConvertStart;
    signal convertTarget   : convert_target_t := ConvertScore;
    signal convertBin      : unsigned(15 downto 0) := (others => '0');
    signal convertBcd      : unsigned(19 downto 0) := (others => '0');
    signal convertBitCount : integer range 0 to 15 := 0;

begin
    oled_cs    <= spiCsReg;
    oled_sclk  <= spiClockReg;
    oled_sdin  <= spiDataReg;
    oled_dc    <= dataCommandReg;
    oled_res   <= oledResetReg;
    oled_vbatc <= oledVbatReg;
    oled_vddc  <= oledVddReg;

    -- local SPI shifter
    -- one byte at a time
    -- number converter process
    -- keeps division out of the display byte path
    -- OLED command and refresh process
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                spiStateReg <= SpiIdle;
                spiCountReg <= 0;
                spiBitReg   <= 0;
                spiShiftReg <= (others => '0');
                spiBusy     <= '0';
                spiCsReg    <= '1';
                spiClockReg <= '0';
                spiDataReg  <= '0';

            else
                -- SPI byte FSM
                case spiStateReg is
                    -- wait for spiStart
                    when SpiIdle =>
                        spiBusy     <= '0';
                        spiCsReg    <= '1';
                        spiClockReg <= '0';

                        if spiStart = '1' then
                            spiBusy     <= '1';
                            spiCsReg    <= '0';
                            spiClockReg <= '0';
                            spiShiftReg <= spiTx;
                            spiBitReg   <= 7;
                            spiDataReg  <= spiTx(7);
                            spiCountReg <= 0;
                            spiStateReg <= SpiSetup;
                        end if;

                    -- drive next data bit before clock high
                    when SpiSetup =>
                        spiBusy <= '1';

                        if spiCountReg < spiHalfPeriodTicks - 1 then
                            spiCountReg <= spiCountReg + 1;
                        else
                            spiCountReg <= 0;
                            spiClockReg <= '1';
                            spiStateReg <= SpiHigh;
                        end if;

                    -- toggle clock high for the OLED sample edge
                    when SpiHigh =>
                        spiBusy <= '1';

                        if spiCountReg < spiHalfPeriodTicks - 1 then
                            spiCountReg <= spiCountReg + 1;
                        else
                            spiCountReg <= 0;
                            spiClockReg <= '0';

                            if spiBitReg = 0 then
                                spiStateReg <= SpiDone;
                            else
                                spiBitReg   <= spiBitReg - 1;
                                spiDataReg  <= spiShiftReg(spiBitReg - 1);
                                spiStateReg <= SpiSetup;
                            end if;
                        end if;

                    -- finish byte and release busy
                    when SpiDone =>
                        spiBusy     <= '0';
                        spiCsReg    <= '1';
                        spiClockReg <= '0';
                        spiStateReg <= SpiIdle;
                end case;
            end if;
        end if;
    end process;

    process(clk)
        variable tempBcd : unsigned(19 downto 0);
        variable tempBin : unsigned(15 downto 0);
    begin
        if rising_edge(clk) then
            if rst = '1' then
                convertState    <= ConvertStart;
                convertTarget   <= ConvertScore;
                convertBin      <= (others => '0');
                convertBcd      <= (others => '0');
                convertBitCount <= 0;
                scoreDigitsReg  <= (0, 0, 0, 0, 0);
                lastDigitsReg   <= (0, 0, 0, 0, 0);
                highDigitsReg   <= (0, 0, 0, 0, 0);
                lineDigitsReg   <= (0, 0, 0, 0, 0);

            else
                -- double dabble conversion FSM
                case convertState is
                    -- load one value to convert
                    when ConvertStart =>
                        convertBcd      <= (others => '0');
                        convertBitCount <= 0;

                        case convertTarget is
                            when ConvertScore => convertBin <= unsigned(score_in);
                            when ConvertLast  => convertBin <= unsigned(last_score_in);
                            when ConvertHigh  => convertBin <= unsigned(high_score_in);
                            when ConvertLines => convertBin <= resize(unsigned(lines_in), 16);
                        end case;

                        convertState <= ConvertRun;

                    -- shift one bit each clock
                    when ConvertRun =>
                        tempBcd := convertBcd;
                        tempBin := convertBin;

                        if to_integer(tempBcd(3 downto 0)) > 4 then
                            tempBcd(3 downto 0) := tempBcd(3 downto 0) + to_unsigned(3, 4);
                        end if;

                        if to_integer(tempBcd(7 downto 4)) > 4 then
                            tempBcd(7 downto 4) := tempBcd(7 downto 4) + to_unsigned(3, 4);
                        end if;

                        if to_integer(tempBcd(11 downto 8)) > 4 then
                            tempBcd(11 downto 8) := tempBcd(11 downto 8) + to_unsigned(3, 4);
                        end if;

                        if to_integer(tempBcd(15 downto 12)) > 4 then
                            tempBcd(15 downto 12) := tempBcd(15 downto 12) + to_unsigned(3, 4);
                        end if;

                        if to_integer(tempBcd(19 downto 16)) > 4 then
                            tempBcd(19 downto 16) := tempBcd(19 downto 16) + to_unsigned(3, 4);
                        end if;

                        tempBcd := tempBcd(18 downto 0) & tempBin(15);
                        tempBin := tempBin(14 downto 0) & '0';

                        convertBcd <= tempBcd;
                        convertBin <= tempBin;

                        if convertBitCount = 15 then
                            case convertTarget is
                                when ConvertScore =>
                                    scoreDigitsReg <= (
                                        0 => to_integer(tempBcd(19 downto 16)),
                                        1 => to_integer(tempBcd(15 downto 12)),
                                        2 => to_integer(tempBcd(11 downto 8)),
                                        3 => to_integer(tempBcd(7 downto 4)),
                                        4 => to_integer(tempBcd(3 downto 0))
                                    );
                                    convertTarget <= ConvertLast;

                                when ConvertLast =>
                                    lastDigitsReg <= (
                                        0 => to_integer(tempBcd(19 downto 16)),
                                        1 => to_integer(tempBcd(15 downto 12)),
                                        2 => to_integer(tempBcd(11 downto 8)),
                                        3 => to_integer(tempBcd(7 downto 4)),
                                        4 => to_integer(tempBcd(3 downto 0))
                                    );
                                    convertTarget <= ConvertHigh;

                                when ConvertHigh =>
                                    highDigitsReg <= (
                                        0 => to_integer(tempBcd(19 downto 16)),
                                        1 => to_integer(tempBcd(15 downto 12)),
                                        2 => to_integer(tempBcd(11 downto 8)),
                                        3 => to_integer(tempBcd(7 downto 4)),
                                        4 => to_integer(tempBcd(3 downto 0))
                                    );
                                    convertTarget <= ConvertLines;

                                when ConvertLines =>
                                    lineDigitsReg <= (
                                        0 => to_integer(tempBcd(19 downto 16)),
                                        1 => to_integer(tempBcd(15 downto 12)),
                                        2 => to_integer(tempBcd(11 downto 8)),
                                        3 => to_integer(tempBcd(7 downto 4)),
                                        4 => to_integer(tempBcd(3 downto 0))
                                    );
                                    convertTarget <= ConvertScore;
                            end case;

                            convertState <= ConvertStart;
                        else
                            convertBitCount <= convertBitCount + 1;
                        end if;
                end case;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            spiStart <= '0';

            if rst = '1' then
                stateReg         <= PowerUpWait;
                refreshCount     <= 0;
                waitCount        <= 0;
                pageIndex        <= 0;
                byteIndex        <= 0;
                charIndex        <= 0;
                charColumn       <= 0;
                initIndex        <= 0;
                spiStart         <= '0';
                spiTx            <= (others => '0');
                dataByteReg      <= (others => '0');
                dataCommandReg   <= '0';
                oledResetReg     <= '1';
                oledVbatReg      <= '1';
                oledVddReg       <= '1';
                holdKindDisplay  <= PIECE_NONE;
                next1KindDisplay <= PIECE_NONE;
                next2KindDisplay <= PIECE_NONE;
                next3KindDisplay <= PIECE_NONE;
                stateCodeDisplay <= ST_TITLE;
                menuSelDisplay   <= MENU_START;
                levelDisplay     <= (others => '0');

            else
                -- OLED top level FSM
                case stateReg is
                    -- wait after reset before touching the OLED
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

                    -- hold OLED reset low
                    when ResetLow =>
                        oledResetReg <= '0';

                        if waitCount < wait5usTicks then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ResetHigh;
                        end if;

                    -- release reset and wait
                    when ResetHigh =>
                        oledResetReg <= '1';
                        initIndex    <= 0;
                        stateReg     <= InitLoad;

                    -- load next init command
                    when InitLoad =>
                        spiTx          <= init_cmd(initIndex);
                        dataCommandReg <= '0';
                        stateReg       <= InitStart;

                    -- start sending init byte
                    when InitStart =>
                        spiStart <= '1';
                        stateReg <= InitWaitBusy;

                    -- wait for SPI byte to finish
                    when InitWaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= InitWaitDone;
                        end if;

                    -- move to next init command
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

                    -- turn on VBAT after init
                    when VbatEnableWait =>
                        if waitCount < wait100msTicks then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= DisplayOnLoad;
                        end if;

                    -- load display on command
                    when DisplayOnLoad =>
                        spiTx          <= x"AF";
                        dataCommandReg <= '0';
                        stateReg       <= DisplayOnStart;

                    -- send display on
                    when DisplayOnStart =>
                        spiStart <= '1';
                        stateReg <= DisplayOnWaitBusy;

                    -- wait for display on byte
                    when DisplayOnWaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= DisplayOnWaitDone;
                        end if;

                    -- enter normal refresh
                    when DisplayOnWaitDone =>
                        if spiBusy = '0' then
                            pageIndex    <= 0;
                            byteIndex    <= 0;
                            charIndex    <= 0;
                            charColumn   <= 0;
                            refreshCount <= 0;
                            stateReg     <= Idle;
                        end if;

                    -- wait for next refresh period then latch game values
                    when Idle =>
                        if refreshCount < refreshPeriodTicks then
                            refreshCount <= refreshCount + 1;
                        else
                            refreshCount <= 0;
                            pageIndex    <= 0;
                            byteIndex    <= 0;
                            charIndex    <= 0;
                            charColumn   <= 0;

                            holdKindDisplay  <= hold_kind;
                            next1KindDisplay <= next1_kind;
                            next2KindDisplay <= next2_kind;
                            next3KindDisplay <= next3_kind;
                            stateCodeDisplay <= state_code;
                            menuSelDisplay   <= menu_sel;
                            levelDisplay     <= level_in;

                            stateReg <= PageCmd0Load;
                        end if;

                    -- set page address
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

                    -- set low column address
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

                    -- set high column address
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
                            byteIndex  <= 0;
                            charIndex  <= 0;
                            charColumn <= 0;
                            stateReg   <= DataBuild;
                        end if;

                    -- build the next screen byte from text and font
                    when DataBuild =>
                        dataByteReg <= oled_byte(
                            pageIndex,
                            charIndex,
                            charColumn,
                            holdKindDisplay,
                            next1KindDisplay,
                            next2KindDisplay,
                            next3KindDisplay,
                            stateCodeDisplay,
                            menuSelDisplay,
                            scoreDigitsReg,
                            lastDigitsReg,
                            highDigitsReg,
                            lineDigitsReg,
                            levelDisplay
                        );
                        stateReg <= DataLoad;

                    -- move prepared byte to SPI
                    when DataLoad =>
                        spiTx          <= dataByteReg;
                        dataCommandReg <= '1';
                        stateReg       <= DataStart;

                    -- start data byte transfer
                    when DataStart =>
                        spiStart <= '1';
                        stateReg <= DataWaitBusy;

                    -- wait while data byte shifts out
                    when DataWaitBusy =>
                        if spiBusy = '1' then
                            stateReg <= DataWaitDone;
                        end if;

                    -- advance to the next OLED byte
                    when DataWaitDone =>
                        if spiBusy = '0' then
                            stateReg <= PageNext;
                        end if;

                    -- next OLED page or finish refresh
                    when PageNext =>
                        if byteIndex < 127 then
                            byteIndex <= byteIndex + 1;

                            if charColumn < 5 then
                                charColumn <= charColumn + 1;
                            else
                                charColumn <= 0;

                                if charIndex < 21 then
                                    charIndex <= charIndex + 1;
                                else
                                    charIndex <= 0;
                                end if;
                            end if;

                            stateReg <= DataBuild;
                        else
                            byteIndex  <= 0;
                            charIndex  <= 0;
                            charColumn <= 0;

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
