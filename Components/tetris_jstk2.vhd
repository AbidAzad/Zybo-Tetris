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
    function safe_div(clockHz : integer; spiHz : integer) return integer is
        variable temp : integer;
    begin
        temp := clockHz / (spiHz * 2);

        if temp < 1 then
            return 1;
        else
            return temp;
        end if;
    end function;

    constant spiClkDiv        : integer := safe_div(clockFrequencyHz, spiClockHz);
    constant pollTicks        : integer := clockFrequencyHz / pollHz;
    constant firstRepeatPolls : integer := integer((pollHz * firstRepeatMs + 999) / 1000);
    constant repeatPolls      : integer := integer((pollHz * repeatMs + 999) / 1000);

    -- 56-bit JSTK2 command frame.
    constant TX_CMD           : std_logic_vector(55 downto 0) := x"C0000000000000";

    type state_t is (
        WaitPoll,
        StartTransfer,
        WaitBusyHigh,
        WaitDone
    );

    type dir_t is (
        DIR_NONE,
        DIR_LEFT,
        DIR_RIGHT
    );

    signal resetN        : std_logic;
    signal stateReg      : state_t := WaitPoll;
    signal pollCount     : integer := 0;

    signal spiEnable     : std_logic := '0';
    signal spiBusy       : std_logic;
    signal spiRx         : std_logic_vector(55 downto 0);
    signal spiSs         : std_logic_vector(0 downto 0);
    signal spiSclkRaw    : std_logic;
    signal spiMosiRaw    : std_logic;

    signal xReg          : std_logic_vector(7 downto 0) := x"80";
    signal yReg          : std_logic_vector(7 downto 0) := x"80";
    signal btnReg        : std_logic_vector(1 downto 0) := (others => '0');

    signal leftPulseReg  : std_logic := '0';
    signal rightPulseReg : std_logic := '0';
    signal holdDirReg    : dir_t := DIR_NONE;
    signal repeatCount   : integer := 0;
begin
    resetN <= not rst;

    jstk_cs   <= spiSs(0);
    jstk_sclk <= spiSclkRaw;
    jstk_mosi <= '0' when spiMosiRaw = 'Z' else spiMosiRaw;

    raw_x       <= xReg;
    raw_y       <= yReg;
    center_btn  <= btnReg(0);
    trigger_btn <= btnReg(1);
    move_left   <= leftPulseReg;
    move_right  <= rightPulseReg;

    spi_inst : entity work.spi_master
        generic map(
            slaves  => 1,
            d_width => 56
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
            tx_data => TX_CMD,
            miso    => jstk_miso,
            sclk    => spiSclkRaw,
            ss_n    => spiSs,
            mosi    => spiMosiRaw,
            busy    => spiBusy,
            rx_data => spiRx
        );

    process(clk)
        variable xInt : integer;
    begin
        if rising_edge(clk) then
            spiEnable     <= '0';
            leftPulseReg  <= '0';
            rightPulseReg <= '0';

            if rst = '1' then
                stateReg    <= WaitPoll;
                pollCount   <= 0;
                xReg        <= x"80";
                yReg        <= x"80";
                btnReg      <= (others => '0');
                holdDirReg  <= DIR_NONE;
                repeatCount <= 0;

            else
                case stateReg is
                    when WaitPoll =>
                        if pollCount < pollTicks - 1 then
                            pollCount <= pollCount + 1;
                        else
                            pollCount <= 0;
                            stateReg  <= StartTransfer;
                        end if;

                    when StartTransfer =>
                        spiEnable <= '1';
                        stateReg  <= WaitBusyHigh;

                    when WaitBusyHigh =>
                        if spiBusy = '1' then
                            stateReg <= WaitDone;
                        end if;

                    when WaitDone =>
                        if spiBusy = '0' then
                            btnReg <= spiRx(17 downto 16);
                            xReg   <= spiRx(15 downto 8);
                            yReg   <= spiRx(7 downto 0);

                            xInt := to_integer(unsigned(spiRx(15 downto 8)));

                            if xInt < leftThreshold then
                                if holdDirReg /= DIR_LEFT then
                                    leftPulseReg <= '1';
                                    holdDirReg   <= DIR_LEFT;
                                    repeatCount  <= 0;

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
                                    holdDirReg    <= DIR_RIGHT;
                                    repeatCount   <= 0;

                                elsif repeatCount >= firstRepeatPolls then
                                    if ((repeatCount - firstRepeatPolls) mod repeatPolls) = 0 then
                                        rightPulseReg <= '1';
                                    end if;

                                    repeatCount <= repeatCount + 1;

                                else
                                    repeatCount <= repeatCount + 1;
                                end if;

                            else
                                holdDirReg  <= DIR_NONE;
                                repeatCount <= 0;
                            end if;

                            stateReg <= WaitPoll;
                        end if;
                end case;
            end if;
        end if;
    end process;
end Behavioral;