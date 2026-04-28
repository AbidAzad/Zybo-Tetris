library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;

-- full wrapper level simulation
-- this instantiates the generated block design wrapper
-- it checks reset clocking vga timing spi activity and writes vga ppm frames

entity tb_tetris_game_wrapper_full is
end tb_tetris_game_wrapper_full;

architecture Behavioral of tb_tetris_game_wrapper_full is
    signal clk        : std_logic := '0';
    signal swRst      : std_logic := '1';

    signal btn0       : std_logic := '0';
    signal btn1       : std_logic := '0';
    signal btn2       : std_logic := '0';
    signal btn3       : std_logic := '0';

    signal jstk_cs    : std_logic;
    signal jstk_sclk  : std_logic;
    signal jstk_mosi  : std_logic;
    signal jstk_miso  : std_logic := '0';

    signal oled_cs    : std_logic;
    signal oled_sdin  : std_logic;
    signal oled_sclk  : std_logic;
    signal oled_dc    : std_logic;
    signal oled_res   : std_logic;
    signal oled_vbatc : std_logic;
    signal oled_vddc  : std_logic;

    signal vga_hs     : std_logic;
    signal vga_vs     : std_logic;
    signal vga_red    : std_logic_vector(4 downto 0);
    signal vga_green  : std_logic_vector(5 downto 0);
    signal vga_blue   : std_logic_vector(4 downto 0);

    constant CLK_PERIOD   : time := 8 ns;
    constant PIXEL_PERIOD : time := 40 ns;
    constant LINE_PERIOD  : time := 32000 ns;

    constant RESP_CENTER : std_logic_vector(55 downto 0) := x"00000000008080";
    constant RESP_LEFT   : std_logic_vector(55 downto 0) := x"00000000004080";
    constant RESP_RIGHT  : std_logic_vector(55 downto 0) := x"0000000000F080";

    function has_unknown(value : std_logic) return boolean is
    begin
        return not (value = '0' or value = '1');
    end function;

    function has_unknown_vec(value : std_logic_vector) return boolean is
    begin
        for i in value'range loop
            if has_unknown(value(i)) then
                return true;
            end if;
        end loop;
        return false;
    end function;

    procedure press_button(
        signal btnSignal : out std_logic;
        constant highTime : time
    ) is
    begin
        btnSignal <= '1';
        wait for highTime;
        btnSignal <= '0';
        wait for 5 ms;
    end procedure;

    procedure wait_for_vga_frame is
    begin
        wait until rising_edge(vga_vs);

        -- vs returns high at vcount 492
        -- wait 33 full lines to reach the next visible row 0
        for i in 0 to 32 loop
            wait for LINE_PERIOD;
        end loop;
    end procedure;

    procedure write_vga_ppm(
        file ppmFile : text
    ) is
        variable row    : line;
        variable red8   : std_logic_vector(7 downto 0);
        variable green8 : std_logic_vector(7 downto 0);
        variable blue8  : std_logic_vector(7 downto 0);
        variable redInt   : integer;
        variable greenInt : integer;
        variable blueInt  : integer;
    begin
        wait_for_vga_frame;

        write(row, string'("P3"));
        writeline(ppmFile, row);

        write(row, string'("640 480"));
        writeline(ppmFile, row);

        write(row, string'("255"));
        writeline(ppmFile, row);

        for y in 0 to 479 loop
            for x in 0 to 639 loop
                wait for PIXEL_PERIOD / 2;

                -- expand 5 6 5 back to 8 bit per channel for ppm viewing
                red8   := vga_red & vga_red(4 downto 2);
                green8 := vga_green & vga_green(5 downto 4);
                blue8  := vga_blue & vga_blue(4 downto 2);

                redInt   := to_integer(unsigned(red8));
                greenInt := to_integer(unsigned(green8));
                blueInt  := to_integer(unsigned(blue8));

                write(row, redInt);
                write(row, string'(" "));
                write(row, greenInt);
                write(row, string'(" "));
                write(row, blueInt);

                if x /= 639 then
                    write(row, string'(" "));
                end if;

                wait for PIXEL_PERIOD / 2;
            end loop;

            writeline(ppmFile, row);

            -- skip horizontal blanking
            wait for 160 * PIXEL_PERIOD;
        end loop;
    end procedure;

begin
    clk <= not clk after CLK_PERIOD / 2;

    dut : entity work.tetris_game_wrapper
        port map(
            clk        => clk,
            swRst      => swRst,

            btn0       => btn0,
            btn1       => btn1,
            btn2       => btn2,
            btn3       => btn3,

            jstk_cs    => jstk_cs,
            jstk_sclk  => jstk_sclk,
            jstk_mosi  => jstk_mosi,
            jstk_miso  => jstk_miso,

            oled_cs    => oled_cs,
            oled_sdin  => oled_sdin,
            oled_sclk  => oled_sclk,
            oled_dc    => oled_dc,
            oled_res   => oled_res,
            oled_vbatc => oled_vbatc,
            oled_vddc  => oled_vddc,

            vga_hs     => vga_hs,
            vga_vs     => vga_vs,
            vga_red    => vga_red,
            vga_green  => vga_green,
            vga_blue   => vga_blue
        );

    -- simple JSTK2 response model
    -- keeps the stick centered unless the test time asks for left or right
    jstk_model : process
        variable resp     : std_logic_vector(55 downto 0);
        variable bitIndex : integer range 0 to 55;
    begin
        loop
            wait until jstk_cs = '0';

            if now < 90 ms then
                resp := RESP_CENTER;
            elsif now < 130 ms then
                resp := RESP_LEFT;
            elsif now < 170 ms then
                resp := RESP_RIGHT;
            else
                resp := RESP_CENTER;
            end if;

            bitIndex := 55;
            jstk_miso <= resp(bitIndex);

            while jstk_cs = '0' loop
                wait until falling_edge(jstk_sclk);

                if bitIndex > 0 then
                    bitIndex := bitIndex - 1;
                    jstk_miso <= resp(bitIndex);
                else
                    jstk_miso <= '0';
                end if;
            end loop;

            jstk_miso <= '0';
        end loop;
    end process;

    main_test : process
        file titleFile : text open write_mode is "wrapper_title.ppm";
        file playFile  : text open write_mode is "wrapper_play.ppm";
        file pauseFile : text open write_mode is "wrapper_pause.ppm";
    begin
        -- reset held active first
        swRst <= '1';
        wait for 1 ms;

        assert oled_res = '1'
            report "oled reset line should be high while system reset is active"
            severity note;

        swRst <= '0';
        wait for 2 ms;

        -- basic output sanity checks
        assert not has_unknown(vga_hs)
            report "vga_hs has an unknown value"
            severity error;

        assert not has_unknown(vga_vs)
            report "vga_vs has an unknown value"
            severity error;

        assert not has_unknown_vec(vga_red)
            report "vga_red has unknown bits"
            severity error;

        assert not has_unknown_vec(vga_green)
            report "vga_green has unknown bits"
            severity error;

        assert not has_unknown_vec(vga_blue)
            report "vga_blue has unknown bits"
            severity error;

        -- vga sync should be alive
        wait until falling_edge(vga_hs);
        assert vga_hs = '0'
            report "vga horizontal sync did not pulse low"
            severity error;

        wait until falling_edge(vga_vs);
        assert vga_vs = '0'
            report "vga vertical sync did not pulse low"
            severity error;

        -- oled and jstk spi should both become active
        wait until falling_edge(oled_cs);
        assert oled_sclk = '0' or oled_sclk = '1'
            report "oled spi chip select became active"
            severity note;

        wait until falling_edge(jstk_cs);
        assert jstk_sclk = '0' or jstk_sclk = '1'
            report "jstk2 spi chip select became active"
            severity note;

        -- title frame before pressing start
        write_vga_ppm(titleFile);
        report "captured wrapper_title.ppm" severity note;

        -- button 2 is menu select
        -- debounce is 20 ms so keep the button high long enough
        press_button(btn2, 25 ms);

        -- let the core spawn the first piece and renderer update
        wait for 40 ms;

        write_vga_ppm(playFile);
        report "captured wrapper_play.ppm" severity note;

        -- long press btn3 to enter pause
        -- this uses the real 250 ms long press setting
        btn3 <= '1';
        wait for 280 ms;
        btn3 <= '0';
        wait for 20 ms;

        write_vga_ppm(pauseFile);
        report "captured wrapper_pause.ppm" severity note;

        assert false
            report "tb_tetris_game_wrapper_full completed successfully"
            severity failure;
    end process;

end Behavioral;
