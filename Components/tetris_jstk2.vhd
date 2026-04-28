library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- pmod jstk2 reader
-- uses the provided spi master to poll the joystick
-- x axis creates left and right movement pulses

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
    -- Polls the Pmod JSTK2 over SPI and turns X-axis movement into one-clock pulses
    -- keeps spi divider from becoming zero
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

    constant spiHalfPeriodTicks        : integer := safe_div(clockFrequencyHz, spiClockHz);
    constant pollPeriodTicks        : integer := clockFrequencyHz / pollHz;
    constant firstRepeatPolls : integer := integer((pollHz * firstRepeatMs + 999) / 1000);
    constant repeatPolls      : integer := integer((pollHz * repeatMs + 999) / 1000);

    -- 56-bit request frame used by the joystick read cycle
    -- command frame sent to the joystick
    constant TX_CMD           : std_logic_vector(55 downto 0) := x"C0000000000000";

    -- polling state machine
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

    signal reset_n        : std_logic;
    signal stateReg      : state_t := WaitPoll;
    signal pollCount     : integer := 0;

    signal spiStart     : std_logic := '0';
    signal spiBusy       : std_logic;
    signal spiRxFrame         : std_logic_vector(55 downto 0);
    signal spiSelect         : std_logic_vector(0 downto 0);
    signal spiClockRaw    : std_logic;
    signal spiMosiRaw    : std_logic;

    signal xValueReg          : std_logic_vector(7 downto 0) := x"80";
    signal yValueReg          : std_logic_vector(7 downto 0) := x"80";
    signal buttonReg        : std_logic_vector(1 downto 0) := (others => '0');

    signal leftPulseReg  : std_logic := '0';
    signal rightPulseReg : std_logic := '0';
    signal heldDirectionReg    : dir_t := DIR_NONE;
    signal repeatPollCount   : integer := 0;
begin
    reset_n <= not rst;

    jstk_cs   <= spiSelect(0);
    jstk_sclk <= spiClockRaw;
    jstk_mosi <= '0' when spiMosiRaw = 'Z' else spiMosiRaw;

    raw_x       <= xValueReg;
    raw_y       <= yValueReg;
    center_btn  <= buttonReg(0);
    trigger_btn <= buttonReg(1);
    move_left   <= leftPulseReg;
    move_right  <= rightPulseReg;

    -- provided spi master handles the bit shifting
    spi_inst : entity work.spi_master
        generic map(
            slaves  => 1,
            d_width => 56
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
            tx_data => TX_CMD,
            miso    => jstk_miso,
            sclk    => spiClockRaw,
            ss_n    => spiSelect,
            mosi    => spiMosiRaw,
            busy    => spiBusy,
            rx_data => spiRxFrame
        );

    -- decode each joystick packet after spi finishes
    process(clk)
        variable xValue : integer;
    begin
        if rising_edge(clk) then
            spiStart     <= '0';
            leftPulseReg  <= '0';
            rightPulseReg <= '0';

            if rst = '1' then
                stateReg    <= WaitPoll;
                pollCount   <= 0;
                xValueReg        <= x"80";
                yValueReg        <= x"80";
                buttonReg      <= (others => '0');
                heldDirectionReg  <= DIR_NONE;
                repeatPollCount <= 0;

            else
                case stateReg is
                    -- wait until the next poll time
                    when WaitPoll =>
                        if pollCount < pollPeriodTicks - 1 then
                            pollCount <= pollCount + 1;
                        else
                            pollCount <= 0;
                            stateReg  <= StartTransfer;
                        end if;

                    -- pulse spi enable for one clock
                    when StartTransfer =>
                        spiStart <= '1';
                        stateReg  <= WaitBusyHigh;

                    -- wait until spi master accepts the request
                    when WaitBusyHigh =>
                        if spiBusy = '1' then
                            stateReg <= WaitDone;
                        end if;

                    -- latch x y and button values after transfer
                    when WaitDone =>
                        if spiBusy = '0' then
                            buttonReg <= spiRxFrame(17 downto 16);
                            xValueReg   <= spiRxFrame(15 downto 8);
                            yValueReg   <= spiRxFrame(7 downto 0);

                            xValue := to_integer(unsigned(spiRxFrame(15 downto 8)));

                            if xValue < leftThreshold then
                                if heldDirectionReg /= DIR_LEFT then
                                    leftPulseReg <= '1';
                                    heldDirectionReg   <= DIR_LEFT;
                                    repeatPollCount  <= 0;

                                elsif repeatPollCount >= firstRepeatPolls then
                                    if ((repeatPollCount - firstRepeatPolls) mod repeatPolls) = 0 then
                                        leftPulseReg <= '1';
                                    end if;

                                    repeatPollCount <= repeatPollCount + 1;

                                else
                                    repeatPollCount <= repeatPollCount + 1;
                                end if;

                            elsif xValue > rightThreshold then
                                if heldDirectionReg /= DIR_RIGHT then
                                    rightPulseReg <= '1';
                                    heldDirectionReg    <= DIR_RIGHT;
                                    repeatPollCount   <= 0;

                                elsif repeatPollCount >= firstRepeatPolls then
                                    if ((repeatPollCount - firstRepeatPolls) mod repeatPolls) = 0 then
                                        rightPulseReg <= '1';
                                    end if;

                                    repeatPollCount <= repeatPollCount + 1;

                                else
                                    repeatPollCount <= repeatPollCount + 1;
                                end if;

                            else
                                heldDirectionReg  <= DIR_NONE;
                                repeatPollCount <= 0;
                            end if;

                            stateReg <= WaitPoll;
                        end if;
                end case;
            end if;
        end if;
    end process;
end Behavioral;
