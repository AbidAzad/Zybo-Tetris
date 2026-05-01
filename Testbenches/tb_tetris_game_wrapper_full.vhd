library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- wrapper level smoke test
-- this uses the real top level timing so it takes longer than the small module tests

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

    signal saw_vga_hs    : std_logic := '0';
    signal saw_vga_vs    : std_logic := '0';
    signal saw_oled_spi  : std_logic := '0';
    signal saw_jstk_spi  : std_logic := '0';

    constant RESP_CENTER  : std_logic_vector(55 downto 0) := x"00000000008080";
    constant RESP_LEFT    : std_logic_vector(55 downto 0) := x"00000000008020";
    constant RESP_RIGHT   : std_logic_vector(55 downto 0) := x"000000000080E0";
    constant RESP_DOWN    : std_logic_vector(55 downto 0) := x"0000000000E080";
    constant RESP_TRIGGER : std_logic_vector(55 downto 0) := x"00000000028080";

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

    function current_jstk_response(nowTime : time) return std_logic_vector is
    begin
        if nowTime < 125 ms then
            return RESP_CENTER;
        elsif nowTime < 145 ms then
            return RESP_LEFT;
        elsif nowTime < 165 ms then
            return RESP_RIGHT;
        elsif nowTime < 185 ms then
            return RESP_DOWN;
        elsif nowTime < 205 ms then
            return RESP_TRIGGER;
        else
            return RESP_CENTER;
        end if;
    end function;

    procedure press_button(signal btnSignal : out std_logic; constant highTime : time) is
    begin
        btnSignal <= '1';
        wait for highTime;
        btnSignal <= '0';
    end procedure;
begin
    clk <= not clk after 4 ns;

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
            vga_blue   => vga_blue,
            vga_green  => vga_green,
            vga_hs     => vga_hs,
            vga_red    => vga_red,
            vga_vs     => vga_vs
        );

    process(clk)
    begin
        if rising_edge(clk) then
            if vga_hs = '0' then
                saw_vga_hs <= '1';
            end if;
            if vga_vs = '0' then
                saw_vga_vs <= '1';
            end if;
            if oled_cs = '0' then
                saw_oled_spi <= '1';
            end if;
            if jstk_cs = '0' then
                saw_jstk_spi <= '1';
            end if;
        end if;
    end process;

    -- simple JSTK2 response model
    jstk_model : process
        variable resp     : std_logic_vector(55 downto 0);
            begin
        loop
            wait until jstk_cs = '0';
            resp := current_jstk_response(now);
            for idx in 55 downto 0 loop
                jstk_miso <= resp(idx);
                wait until falling_edge(jstk_sclk);
            end loop;

            wait until jstk_cs = '1';
            jstk_miso <= '0';
        end loop;
    end process;

    process
    begin
        swRst <= '1';
        wait for 2 ms;
        swRst <= '0';

        wait for 30 ms;
        assert not has_unknown(vga_hs) report "vga_hs is unknown" severity error;
        assert not has_unknown(vga_vs) report "vga_vs is unknown" severity error;
        assert not has_unknown_vec(vga_red) report "vga_red has unknown bits" severity error;
        assert not has_unknown_vec(vga_green) report "vga_green has unknown bits" severity error;
        assert not has_unknown_vec(vga_blue) report "vga_blue has unknown bits" severity error;
        assert saw_vga_hs = '1' report "wrapper did not generate hsync" severity error;
        assert saw_vga_vs = '1' report "wrapper did not generate vsync" severity error;

        -- btn2 is menu select. Real debounce is still active here.
        press_button(btn2, 25 ms);
        wait for 25 ms;

        -- OLED and JSTK2 have real startup waits in the full wrapper.
        wait for 130 ms;
        assert saw_oled_spi = '1' report "OLED SPI never became active" severity error;
        assert saw_jstk_spi = '1' report "JSTK2 SPI never became active" severity error;
        assert oled_res = '1' report "OLED reset line did not return high" severity error;

        -- btn0 rotate btn1 hold btn3 reset pulse path
        press_button(btn0, 25 ms);
        wait for 5 ms;
        press_button(btn1, 25 ms);
        wait for 5 ms;
        press_button(btn3, 25 ms);
        wait for 10 ms;

        report "tb_tetris_game_wrapper_full completed successfully" severity note;
        wait;
    end process;
end Behavioral;
