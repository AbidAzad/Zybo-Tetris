library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- joystick spi test
-- sends fake miso responses for left center and right positions

entity tb_tetris_jstk2 is
end tb_tetris_jstk2;

architecture Behavioral of tb_tetris_jstk2 is
    -- local test signals
    signal clk         : std_logic := '0';
    signal rst         : std_logic := '1';
    signal jstk_cs     : std_logic;
    signal jstk_sclk   : std_logic;
    signal jstk_mosi   : std_logic;
    signal jstk_miso   : std_logic := '0';
    signal move_left   : std_logic;
    signal move_right  : std_logic;
    signal center_btn  : std_logic;
    signal trigger_btn : std_logic;
    signal raw_x       : std_logic_vector(7 downto 0);
    signal raw_y       : std_logic_vector(7 downto 0);

    constant RESP_LEFT   : std_logic_vector(55 downto 0) := x"000000000040";
    constant RESP_CENTER : std_logic_vector(55 downto 0) := x"000000000180";
    constant RESP_RIGHT  : std_logic_vector(55 downto 0) := x"0000000000F0";
begin
    clk <= not clk after 5 ns;

    -- device under test
    dut : entity work.tetris_jstk2
        generic map(
            clockFrequencyHz => 1000000,
            spiClockHz       => 100000,
            pollHz           => 2000,
            firstRepeatMs    => 10,
            repeatMs         => 10,
            leftThreshold    => 80,
            rightThreshold   => 176
        )
        port map(
            clk         => clk,
            rst         => rst,
            jstk_cs     => jstk_cs,
            jstk_sclk   => jstk_sclk,
            jstk_mosi   => jstk_mosi,
            jstk_miso   => jstk_miso,
            move_left   => move_left,
            move_right  => move_right,
            center_btn  => center_btn,
            trigger_btn => trigger_btn,
            raw_x       => raw_x,
            raw_y       => raw_y
        );

    -- stimulus process
    process
        variable resp      : std_logic_vector(55 downto 0) := RESP_LEFT;
        variable bit_index : integer range 0 to 55 := 55;
    begin
        wait until rst = '0';

        loop
            wait until jstk_cs = '0';

            if now < 2 ms then
                resp := RESP_LEFT;
            elsif now < 4 ms then
                resp := RESP_CENTER;
            else
                resp := RESP_RIGHT;
            end if;

            bit_index := 55;
            jstk_miso <= resp(bit_index);

            while jstk_cs = '0' loop
                wait until jstk_sclk'event and jstk_sclk = '0';
                if bit_index > 0 then
                    bit_index := bit_index - 1;
                    jstk_miso <= resp(bit_index);
                else
                    jstk_miso <= '0';
                end if;
            end loop;

            jstk_miso <= '0';
        end loop;
    end process;

    process
    begin
        -- release reset and drive the test
        wait for 50 ns;
        rst <= '0';
        wait for 6 ms;
        wait;
    end process;
end Behavioral;
