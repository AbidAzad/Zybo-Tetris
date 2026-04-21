library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tetris_jstk2 is
    generic(
        clockFrequencyHz : integer := 125000000;
        spiClockHz       : integer := 1000000;
        pollHz           : integer := 200;
        firstRepeatMs    : integer := 180;
        repeatMs         : integer := 80;
        leftThreshold    : integer := 80;
        rightThreshold   : integer := 176
    );
    port(
        clk         : in  std_logic;
        rst         : in  std_logic;
        jstk_cs     : out std_logic;
        jstk_sclk   : out std_logic;
        jstk_mosi   : out std_logic;
        jstk_miso   : in  std_logic;
        move_left   : out std_logic;
        move_right  : out std_logic;
        center_btn  : out std_logic;
        trigger_btn : out std_logic;
        raw_x       : out std_logic_vector(7 downto 0);
        raw_y       : out std_logic_vector(7 downto 0)
    );
end tetris_jstk2;

architecture Behavioral of tetris_jstk2 is
    constant halfPeriodTicks : integer := clockFrequencyHz / (spiClockHz * 2);
    constant pollTicks       : integer := clockFrequencyHz / pollHz;
    constant firstRepeatPolls: integer := integer((pollHz * firstRepeatMs + 999) / 1000);
    constant repeatPolls     : integer := integer((pollHz * repeatMs + 999) / 1000);
    constant TX_CMD          : std_logic_vector(55 downto 0) := x"C0000000000000";

    type dir_t is (DIR_NONE, DIR_LEFT, DIR_RIGHT);

    signal csReg        : std_logic := '1';
    signal sclkReg      : std_logic := '0';
    signal mosiReg      : std_logic := '0';
    signal activeReg    : std_logic := '0';
    signal halfCount    : integer := 0;
    signal pollCount    : integer := 0;
    signal bitCount     : integer range 0 to 55 := 0;
    signal txShift      : std_logic_vector(55 downto 0) := (others => '0');
    signal rxShift      : std_logic_vector(55 downto 0) := (others => '0');

    signal xReg         : std_logic_vector(7 downto 0) := x"80";
    signal yReg         : std_logic_vector(7 downto 0) := x"80";
    signal btnReg       : std_logic_vector(1 downto 0) := (others => '0');
    signal leftPulseReg : std_logic := '0';
    signal rightPulseReg: std_logic := '0';
    signal holdDirReg   : dir_t := DIR_NONE;
    signal repeatCount  : integer := 0;
begin
    jstk_cs     <= csReg;
    jstk_sclk   <= sclkReg;
    jstk_mosi   <= mosiReg;
    raw_x       <= xReg;
    raw_y       <= yReg;
    center_btn  <= btnReg(0);
    trigger_btn <= btnReg(1);
    move_left   <= leftPulseReg;
    move_right  <= rightPulseReg;

    process(clk)
        variable xInt   : integer;
        variable rxNext : std_logic_vector(55 downto 0);
    begin
        if rising_edge(clk) then
            leftPulseReg  <= '0';
            rightPulseReg <= '0';

            if rst = '1' then
                csReg <= '1';
                sclkReg <= '0';
                mosiReg <= '0';
                activeReg <= '0';
                halfCount <= 0;
                pollCount <= 0;
                bitCount <= 0;
                txShift <= (others => '0');
                rxShift <= (others => '0');
                xReg <= x"80";
                yReg <= x"80";
                btnReg <= (others => '0');
                holdDirReg <= DIR_NONE;
                repeatCount <= 0;
            else
                if activeReg = '0' then
                    csReg <= '1';
                    sclkReg <= '0';
                    if pollCount < pollTicks - 1 then
                        pollCount <= pollCount + 1;
                    else
                        pollCount <= 0;
                        activeReg <= '1';
                        csReg <= '0';
                        bitCount <= 0;
                        halfCount <= 0;
                        txShift <= TX_CMD;
                        rxShift <= (others => '0');
                        mosiReg <= TX_CMD(55);
                    end if;
                else
                    if halfCount < halfPeriodTicks - 1 then
                        halfCount <= halfCount + 1;
                    else
                        halfCount <= 0;
                        if sclkReg = '0' then
                            sclkReg <= '1';
                            rxNext := rxShift(54 downto 0) & jstk_miso;
                            rxShift <= rxNext;

                            if bitCount = 55 then
                                activeReg <= '0';
                                csReg <= '1';
                                sclkReg <= '0';

                                btnReg <= rxNext(17 downto 16);
                                xReg   <= rxNext(15 downto 8);
                                yReg   <= rxNext(7 downto 0);

                                xInt := to_integer(unsigned(rxNext(15 downto 8)));
                                if xInt < leftThreshold then
                                    if holdDirReg /= DIR_LEFT then
                                        leftPulseReg <= '1';
                                        holdDirReg <= DIR_LEFT;
                                        repeatCount <= 0;
                                    elsif repeatCount >= firstRepeatPolls then
                                        if ((repeatCount - firstRepeatPolls) mod repeatPolls) = 0 then
                                            leftPulseReg <= '1';
                                        end if;
                                        repeatCount <= repeatCount + 1;
                                    else
                                        repeatCount <= repeatCount + 1;
                                    end if;
                                elsif xInt > rightThreshold then
                                    if holdDirReg /= DIR_RIGHT then
                                        rightPulseReg <= '1';
                                        holdDirReg <= DIR_RIGHT;
                                        repeatCount <= 0;
                                    elsif repeatCount >= firstRepeatPolls then
                                        if ((repeatCount - firstRepeatPolls) mod repeatPolls) = 0 then
                                            rightPulseReg <= '1';
                                        end if;
                                        repeatCount <= repeatCount + 1;
                                    else
                                        repeatCount <= repeatCount + 1;
                                    end if;
                                else
                                    holdDirReg <= DIR_NONE;
                                    repeatCount <= 0;
                                end if;
                            end if;
                        else
                            sclkReg <= '0';
                            if bitCount < 55 then
                                bitCount <= bitCount + 1;
                                txShift <= txShift(54 downto 0) & '0';
                                mosiReg <= txShift(54);
                            end if;
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
end Behavioral;
