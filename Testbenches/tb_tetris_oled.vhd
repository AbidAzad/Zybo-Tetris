library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tb_tetris_oled is
end tb_tetris_oled;

architecture Behavioral of tb_tetris_oled is
    signal clk          : std_logic := '0';
    signal rst          : std_logic := '1';
    signal oled_cs      : std_logic;
    signal oled_sdin    : std_logic;
    signal oled_sclk    : std_logic;
    signal oled_dc      : std_logic;
    signal oled_res     : std_logic;
    signal oled_vbatc   : std_logic;
    signal oled_vddc    : std_logic;
    signal stateCode    : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuSel      : std_logic := MENU_START;
begin
    clk <= not clk after 4 ns;

    dut : entity work.tetris_oled
        generic map(
            clockFrequencyHz => 1000000,
            refreshHz        => 100,
            spiHalfPeriod    => 1
        )
        port map(
            clk           => clk,
            rst           => rst,
            hold_kind     => PIECE_T,
            next1_kind    => PIECE_I,
            next2_kind    => PIECE_O,
            next3_kind    => PIECE_L,
            state_code    => stateCode,
            menu_sel      => menuSel,
            score_in      => x"0123",
            last_score_in => x"00F0",
            high_score_in => x"0456",
            lines_in      => std_logic_vector(to_unsigned(14,10)),
            level_in      => std_logic_vector(to_unsigned(3,4)),
            oled_cs       => oled_cs,
            oled_sdin     => oled_sdin,
            oled_sclk     => oled_sclk,
            oled_dc       => oled_dc,
            oled_res      => oled_res,
            oled_vbatc    => oled_vbatc,
            oled_vddc     => oled_vddc
        );

    process
    begin
        wait for 100 ns;
        rst <= '0';
        wait for 3 ms;
        stateCode <= ST_PLAY;
        wait for 3 ms;
        stateCode <= ST_GAMEOVR;
        wait for 3 ms;
        wait;
    end process;
end Behavioral;
