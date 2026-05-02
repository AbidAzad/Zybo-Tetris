library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- JSTK2 reader test
-- model feeds fake 7-byte SPI frames into the joystick reader
-- current design uses:
--   raw_y byte for left/right
--   raw_x byte for soft drop
--   center_btn port is reused as the soft-drop pulse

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

    signal frame_select : integer range 0 to 4 := 0;

    constant RESP_CENTER  : std_logic_vector(55 downto 0) := x"00000000008080";

    -- left/right are driven through byte6 because horizontalValue = rxBytesReg(6)
    constant RESP_LEFT    : std_logic_vector(55 downto 0) := x"00000000008040";
    constant RESP_RIGHT   : std_logic_vector(55 downto 0) := x"000000000080C0";

    -- soft drop is driven through byte5 because verticalValue = rxBytesReg(5)
    -- verticalHighIsDown is false, so down is the low side
    constant RESP_DOWN    : std_logic_vector(55 downto 0) := x"00000000004080";

    -- trigger is byte4 bit 1
    constant RESP_TRIGGER : std_logic_vector(55 downto 0) := x"00000000028080";

    procedure wait_for_pulse(
        signal c        : in std_logic;
        signal p        : in std_logic;
        constant cycles : in natural;
        constant msg    : in string
    ) is
        variable seen : boolean := false;
    begin
        for i in 1 to cycles loop
            wait until rising_edge(c);
            wait for 1 ns;

            if p = '1' then
                seen := true;
                exit;
            end if;
        end loop;

        assert seen report msg severity error;
    end procedure;

    function selected_frame(sel : integer) return std_logic_vector is
    begin
        case sel is
            when 1      => return RESP_LEFT;
            when 2      => return RESP_RIGHT;
            when 3      => return RESP_DOWN;
            when 4      => return RESP_TRIGGER;
            when others => return RESP_CENTER;
        end case;
    end function;

begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_jstk2
        generic map(
            -- the real design still uses the 125 MHz board clock values
            clockFrequencyHz => 100000,
            spiClockHz       => 20000,
            pollHz           => 1000,
            firstRepeatMs    => 2,
            repeatMs         => 1,

            leftThreshold    => 95,
            rightThreshold   => 160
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

    -- Fake PMOD response
    -- Whenever CS goes low, send one 7-byte response MSB first
    jstk_model : process
        variable resp : std_logic_vector(55 downto 0);
    begin
        loop
            wait until jstk_cs = '0';

            resp := selected_frame(frame_select);

            for idx in 55 downto 0 loop
                jstk_miso <= resp(idx);
                wait until falling_edge(jstk_sclk);
            end loop;

            wait until jstk_cs = '1';
            jstk_miso <= '0';
        end loop;
    end process;

    -- Test flow
    process
    begin
        wait for 200 ns;
        rst <= '0';

        -- Center frame
        frame_select <= 0;
        wait for 140 us;

        assert raw_x = x"80" and raw_y = x"80"
            report "center frame was not decoded"
            severity error;

        assert move_left = '0' and move_right = '0' and center_btn = '0' and trigger_btn = '0'
            report "center frame should not create movement pulses"
            severity error;

        -- Left frame
        frame_select <= 1;
        wait_for_pulse(clk, move_left, 40000, "left movement pulse was not generated");

        assert move_right = '0'
            report "right pulse should not happen during left frame"
            severity error;

        assert raw_y = x"40"
            report "left frame did not update raw_y"
            severity error;

        -- Right frame
        frame_select <= 2;
        wait_for_pulse(clk, move_right, 40000, "right movement pulse was not generated");

        assert move_left = '0'
            report "left pulse should not happen during right frame"
            severity error;

        assert raw_y = x"C0"
            report "right frame did not update raw_y"
            severity error;

        -- Down frame / soft drop
        -- center_btn is intentionally reused as soft drop
        frame_select <= 3;
        wait_for_pulse(clk, center_btn, 40000, "down direction did not create soft-drop pulse on center_btn port");

        assert raw_x = x"40"
            report "down frame did not update raw_x"
            severity error;

        -- Trigger frame / hard drop
        frame_select <= 4;
        wait_for_pulse(clk, trigger_btn, 40000, "trigger button pulse was not generated");

        -- Back to center
        frame_select <= 0;
        wait for 100 us;

        assert raw_x = x"80" and raw_y = x"80"
            report "return to center frame was not decoded"
            severity error;

        report "tb_tetris_jstk2 completed successfully" severity note;
        wait;
    end process;

end Behavioral;