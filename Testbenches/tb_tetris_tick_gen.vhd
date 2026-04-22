library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_tetris_tick_gen is
end tb_tetris_tick_gen;

architecture Behavioral of tb_tetris_tick_gen is
    signal clk       : std_logic := '0';
    signal rst       : std_logic := '1';
    signal level     : std_logic_vector(3 downto 0) := (others => '0');
    signal tick_game : std_logic;
begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_tick_gen
        generic map(
            inputFrequencyHz => 100
        )
        port map(
            clk       => clk,
            rst       => rst,
            level     => level,
            tick_game => tick_game
        );

    process
    begin
        wait for 30 ns;
        rst <= '0';

        level <= "0000";
        wait for 1200 ns;

        level <= "0011";
        wait for 1200 ns;

        level <= "0111";
        wait for 1200 ns;

        wait;
    end process;
end Behavioral;
