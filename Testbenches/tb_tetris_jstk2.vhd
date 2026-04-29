library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- joystick spi test
-- sends fake miso responses for left center and right positions

entity tb_tetris_jstk2 is
end tb_tetris_jstk2;

architecture Behavioral of tb_tetris_jstk2 is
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

    -- 56 bit fake JSTK2 response frames
    -- lower bytes are x and y
    constant RESP_LEFT   : std_logic_vector(55 downto 0) := x"00000000004080";
    constant RESP_CENTER : std_logic_vector(55 downto 0) := x"00000000008080";
    constant RESP_RIGHT  : std_logic_vector(55 downto 0) := x"0000000000F080";

begin
    -- 125 MHz Zybo clock
    clk <= not clk after 4 ns;

    dut : entity work.tetris_jstk2
        generic map(
            clockFrequencyHz => 125000000,
            spiClockHz       => 1000000,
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

    -- fake joystick slave
    process
        variable resp     : std_logic_vector(55 downto 0);
        variable bitIndex : integer range 0 to 55;
    begin
        wait until rst = '0';

        loop
            wait until jstk_cs = '0';

            -- choose a joystick position based on simulation time
            if now < 2 ms then
                resp := RESP_LEFT;
            elsif now < 4 ms then
                resp := RESP_CENTER;
            else
                resp := RESP_RIGHT;
            end if;

            bitIndex := 55;
            jstk_miso <= resp(bitIndex);

            -- spi master samples on the falling side for this setup
            -- update miso just after the falling edge to avoid a race
            while jstk_cs = '0' loop
                wait on jstk_sclk, jstk_cs;

                if jstk_cs = '1' then
                    exit;

                elsif jstk_sclk'event and jstk_sclk = '0' then
                    wait for 1 ns;

                    if bitIndex > 0 then
                        bitIndex := bitIndex - 1;
                        jstk_miso <= resp(bitIndex);
                    else
                        jstk_miso <= '0';
                    end if;
                end if;
            end loop;

            jstk_miso <= '0';
        end loop;
    end process;

    -- basic stimulus
    process
    begin
        wait for 100 ns;
        rst <= '0';

        wait for 6 ms;

        report "tb_tetris_jstk2 completed successfully" severity note;
        wait;
    end process;

end Behavioral;