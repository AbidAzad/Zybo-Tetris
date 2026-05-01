-- tetris_jstk2
-- reads the JSTK2 over SPI
-- outputs movement pulses for the core
-- center_btn name is reused for joystick down soft drop
-- trigger_btn is hard drop

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- pmod jstk2 reader
-- JB/JA board orientation is handled here:
--   toward JB  = left
--   away from JB = right
--   away from JA = soft drop
-- center_btn port is reused as the joystick soft drop pulse

entity tetris_jstk2 is
    generic(
        clockFrequencyHz : integer := 125000000;
        spiClockHz       : integer := 1000000;
        pollHz           : integer := 200;
        firstRepeatMs    : integer := 120;
        repeatMs         : integer := 55;
        leftThreshold    : integer := 95;
        rightThreshold   : integer := 160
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
    -- keeps the SPI divider from ever becoming zero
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

    -- turn a rate into clock ticks safely
    function safe_ticks(clockHz : integer; rateHz : integer) return integer is
        variable temp : integer;
    begin
        temp := clockHz / rateHz;
        if temp < 1 then
            return 1;
        else
            return temp;
        end if;
    end function;

    -- small delays around chip select and bytes
    function us_ticks(clockHz : integer; usValue : integer) return integer is
        variable temp : integer;
    begin
        temp := (clockHz / 1000000) * usValue;
        if temp < 1 then
            return 1;
        else
            return temp;
        end if;
    end function;

    -- timing values for the JSTK2 SPI transaction
    constant spiHalfPeriodTicks : integer := safe_div(clockFrequencyHz, spiClockHz);
    constant pollPeriodTicks    : integer := safe_ticks(clockFrequencyHz, pollHz);
    constant startWaitTicks     : integer := clockFrequencyHz / 10;
    constant csToByteTicks      : integer := us_ticks(clockFrequencyHz, 15);
    constant byteGapTicks       : integer := us_ticks(clockFrequencyHz, 10);
    constant lastByteTicks      : integer := us_ticks(clockFrequencyHz, 20);
    constant csHighTicks        : integer := us_ticks(clockFrequencyHz, 25);
    constant firstRepeatPolls   : integer := integer((pollHz * firstRepeatMs + 999) / 1000);
    constant repeatPolls        : integer := integer((pollHz * repeatMs + 999) / 1000);
    constant getPositionCmd     : std_logic_vector(7 downto 0) := x"C0";

    -- Set these two constants only if your physical orientation ends up reversed.
    -- orientation switches
    -- flip these if the physical joystick direction is reversed
    constant horizontalLowIsLeft : boolean := true;
    constant verticalHighIsDown  : boolean := false; 

    -- SPI transaction state machine
    type state_t is (
        StartWait,
        WaitPoll,
        CsLowWait,
        ByteStart,
        BitSetup,
        BitHigh,
        ByteGap,
        LastByteWait,
        CsHighWait,
        DecodeFrame
    );

    -- movement repeat tracking
    type dir_t is (
        DIR_NONE,
        DIR_LEFT,
        DIR_RIGHT,
        DIR_DOWN
    );

    -- received frame storage
    type byte_array_t is array (0 to 6) of std_logic_vector(7 downto 0);

    -- SPI reader state
    signal stateReg       : state_t := StartWait;
    signal pollCount      : integer := 0;
    signal waitCount      : integer := 0;
    signal byteIndexReg   : integer range 0 to 6 := 0;
    signal bitIndexReg    : integer range 0 to 7 := 0;
    signal txByteReg      : std_logic_vector(7 downto 0) := (others => '0');
    signal rxBytesReg     : byte_array_t := (others => (others => '0'));
    signal rxShiftReg     : std_logic_vector(7 downto 0) := (others => '0');

    signal csReg          : std_logic := '1';
    signal sclkReg        : std_logic := '0';
    signal mosiReg        : std_logic := '0';

    -- last accepted joystick position
    signal xValueReg      : std_logic_vector(7 downto 0) := x"80";
    signal yValueReg      : std_logic_vector(7 downto 0) := x"80";
    signal triggerPrevReg : std_logic := '0';
    signal triggerPulseReg: std_logic := '0';

    -- one clock movement pulses sent to the core
    signal leftPulseReg      : std_logic := '0';
    signal rightPulseReg     : std_logic := '0';
    signal softDropPulseReg  : std_logic := '0';
    signal heldDirectionReg  : dir_t := DIR_NONE;
    signal repeatWaitReg     : integer range 0 to firstRepeatPolls + repeatPolls + 2 := 0;
begin
    jstk_cs     <= csReg;
    jstk_sclk   <= sclkReg;
    jstk_mosi   <= mosiReg;
    raw_x       <= xValueReg;
    raw_y       <= yValueReg;
    center_btn  <= softDropPulseReg;
    trigger_btn <= triggerPulseReg;
    move_left   <= leftPulseReg;
    move_right  <= rightPulseReg;

    -- poll the JSTK2 and decode one frame at a time
    process(clk)
        variable horizontalValue : integer;
        variable verticalValue   : integer;
        variable validFrame      : boolean;
        variable frameAllZero    : boolean;
        variable frameAllOne     : boolean;
        variable triggerLevel    : std_logic;
        variable nextDirection   : dir_t;
        variable isLeft          : boolean;
        variable isRight         : boolean;
        variable isDown          : boolean;
    begin
        if rising_edge(clk) then
            leftPulseReg     <= '0';
            rightPulseReg    <= '0';
            softDropPulseReg <= '0';
            triggerPulseReg  <= '0';

            -- reset SPI pins to idle and clear repeats
            if rst = '1' then
                stateReg          <= StartWait;
                pollCount         <= 0;
                waitCount         <= 0;
                byteIndexReg      <= 0;
                bitIndexReg       <= 0;
                txByteReg         <= (others => '0');
                rxBytesReg        <= (others => (others => '0'));
                rxShiftReg        <= (others => '0');
                csReg             <= '1';
                sclkReg           <= '0';
                mosiReg           <= '0';
                xValueReg         <= x"80";
                yValueReg         <= x"80";
                triggerPrevReg    <= '0';
                heldDirectionReg  <= DIR_NONE;
                repeatWaitReg     <= 0;

            else
                -- SPI read sequence
                -- cs low then seven bytes then decode
                case stateReg is
                    -- give the peripheral time after reset
                    when StartWait =>
                        csReg   <= '1';
                        sclkReg <= '0';
                        mosiReg <= '0';

                        if waitCount < startWaitTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= WaitPoll;
                        end if;

                    -- wait until the next joystick poll
                    when WaitPoll =>
                        csReg   <= '1';
                        sclkReg <= '0';
                        mosiReg <= '0';

                        if pollCount < pollPeriodTicks - 1 then
                            pollCount <= pollCount + 1;
                        else
                            pollCount    <= 0;
                            waitCount    <= 0;
                            byteIndexReg <= 0;
                            rxBytesReg   <= (others => (others => '0'));
                            csReg        <= '0';
                            stateReg     <= CsLowWait;
                        end if;

                    -- hold chip select low before the first byte
                    when CsLowWait =>
                        csReg   <= '0';
                        sclkReg <= '0';

                        if waitCount < csToByteTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ByteStart;
                        end if;

                    -- load command byte or dummy byte
                    when ByteStart =>
                        if byteIndexReg = 0 then
                            txByteReg <= getPositionCmd;
                            mosiReg   <= getPositionCmd(7);
                        else
                            txByteReg <= x"00";
                            mosiReg   <= '0';
                        end if;

                        rxShiftReg <= (others => '0');
                        bitIndexReg <= 7;
                        waitCount   <= 0;
                        sclkReg     <= '0';
                        stateReg    <= BitSetup;

                    -- drive MOSI before the rising edge
                    when BitSetup =>
                        if waitCount < spiHalfPeriodTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount  <= 0;
                            sclkReg    <= '1';
                            rxShiftReg(bitIndexReg) <= jstk_miso;
                            stateReg   <= BitHigh;
                        end if;

                    -- sample MISO while clock is high
                    when BitHigh =>
                        if waitCount < spiHalfPeriodTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            sclkReg   <= '0';

                            if bitIndexReg = 0 then
                                rxBytesReg(byteIndexReg) <= rxShiftReg;

                                if byteIndexReg = 6 then
                                    stateReg <= LastByteWait;
                                else
                                    byteIndexReg <= byteIndexReg + 1;
                                    stateReg     <= ByteGap;
                                end if;
                            else
                                bitIndexReg <= bitIndexReg - 1;
                                mosiReg     <= txByteReg(bitIndexReg - 1);
                                stateReg    <= BitSetup;
                            end if;
                        end if;

                    -- small delay between bytes
                    when ByteGap =>
                        if waitCount < byteGapTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= ByteStart;
                        end if;

                    -- let the last byte settle before releasing cs
                    when LastByteWait =>
                        if waitCount < lastByteTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            csReg     <= '1';
                            stateReg  <= CsHighWait;
                        end if;

                    -- keep cs high before decoding the frame
                    when CsHighWait =>
                        if waitCount < csHighTicks - 1 then
                            waitCount <= waitCount + 1;
                        else
                            waitCount <= 0;
                            stateReg  <= DecodeFrame;
                        end if;

                    -- turn raw x y and buttons into pulses
                    when DecodeFrame =>
                        -- bad or unplugged frames often read all zero or all one
                        -- ignore those so the piece does not get stuck moving
                        frameAllZero := true;
                        frameAllOne  := true;

                        for i in 0 to 6 loop
                            if rxBytesReg(i) /= x"00" then
                                frameAllZero := false;
                            end if;

                            if rxBytesReg(i) /= x"FF" then
                                frameAllOne := false;
                            end if;
                        end loop;

                        validFrame := not frameAllZero and not frameAllOne;

                        if rxBytesReg(4) = x"00" and rxBytesReg(5) = x"00" and rxBytesReg(6) = x"00" then
                            validFrame := false;
                        end if;

                        if validFrame then
                            xValueReg <= rxBytesReg(5);
                            yValueReg <= rxBytesReg(6);

                            triggerLevel := rxBytesReg(4)(1);

                            if triggerLevel = '1' and triggerPrevReg = '0' then
                                triggerPulseReg <= '1';
                            end if;
                            triggerPrevReg <= triggerLevel;

                            -- On this board placement the physical left/right direction lines up
                            -- with the returned Y byte, while up/down lines up with X.
                            horizontalValue := to_integer(unsigned(rxBytesReg(6)));
                            verticalValue   := to_integer(unsigned(rxBytesReg(5)));

                            if horizontalLowIsLeft then
                                isLeft  := horizontalValue < leftThreshold;
                                isRight := horizontalValue > rightThreshold;
                            else
                                isLeft  := horizontalValue > rightThreshold;
                                isRight := horizontalValue < leftThreshold;
                            end if;

                            if verticalHighIsDown then
                                isDown := verticalValue > rightThreshold;
                            else
                                isDown := verticalValue < leftThreshold;
                            end if;

                            if isDown then
                                nextDirection := DIR_DOWN;
                            elsif isLeft then
                                nextDirection := DIR_LEFT;
                            elsif isRight then
                                nextDirection := DIR_RIGHT;
                            else
                                nextDirection := DIR_NONE;
                            end if;

                            if nextDirection = DIR_NONE then
                                heldDirectionReg <= DIR_NONE;
                                repeatWaitReg    <= 0;
                            elsif nextDirection /= heldDirectionReg then
                                heldDirectionReg <= nextDirection;
                                repeatWaitReg    <= firstRepeatPolls;

                                case nextDirection is
                                    when DIR_LEFT  => leftPulseReg     <= '1';
                                    when DIR_RIGHT => rightPulseReg    <= '1';
                                    when DIR_DOWN  => softDropPulseReg <= '1';
                                    when others    => null;
                                end case;
                            else
                                if repeatWaitReg = 0 then
                                    repeatWaitReg <= repeatPolls;

                                    case nextDirection is
                                        when DIR_LEFT  => leftPulseReg     <= '1';
                                        when DIR_RIGHT => rightPulseReg    <= '1';
                                        when DIR_DOWN  => softDropPulseReg <= '1';
                                        when others    => null;
                                    end case;
                                else
                                    repeatWaitReg <= repeatWaitReg - 1;
                                end if;
                            end if;
                        else
                            triggerPrevReg   <= '0';
                            heldDirectionReg <= DIR_NONE;
                            repeatWaitReg    <= 0;
                        end if;

                        stateReg <= WaitPoll;
                end case;
            end if;
        end if;
    end process;
end Behavioral;
