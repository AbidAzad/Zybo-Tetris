library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- fall tick generator test
-- uses a tiny inputFrequencyHz so the tick shows up quickly

entity tb_tetris_tick_gen is
end tb_tetris_tick_gen;

architecture Behavioral of tb_tetris_tick_gen is
    signal clk       : std_logic := '0';
    signal rst       : std_logic := '1';
    signal level     : std_logic_vector(3 downto 0) := (others => '0');
    signal tick_game : std_logic;

    procedure wait_clks(signal c : in std_logic; constant n : in natural) is
    begin
        for i in 1 to n loop
            wait until rising_edge(c);
        end loop;
    end procedure;

    procedure wait_for_tick(signal c : in std_logic; signal t : in std_logic; constant maxCycles : in natural; constant msg : in string) is
        variable seen : boolean := false;
    begin
        for i in 1 to maxCycles loop
            wait until rising_edge(c);
            wait for 1 ns;
            if t = '1' then
                seen := true;
                exit;
            end if;
        end loop;
        assert seen report msg severity error;
    end procedure;
begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_tick_gen
        generic map(
            inputFrequencyHz => 20
        )
        port map(
            clk       => clk,
            rst       => rst,
            level     => level,
            tick_game => tick_game
        );

    process
    begin
        wait_clks(clk, 4);
        rst <= '0';

        level <= "0000";
        wait_for_tick(clk, tick_game, 25, "level 0 tick did not arrive");
        assert tick_game = '1' report "level 0 tick not high" severity error;
        wait until rising_edge(clk);
        wait for 1 ns;
        assert tick_game = '0' report "tick_game was not one clock wide" severity error;

        level <= "0011";
        wait_for_tick(clk, tick_game, 8, "level 3 tick did not arrive quickly enough");
        wait until rising_edge(clk);
        wait for 1 ns;
        assert tick_game = '0' report "level 3 tick was not one clock wide" severity error;

        level <= "0111";
        wait_for_tick(clk, tick_game, 5, "level 7 tick did not arrive quickly enough");
        wait until rising_edge(clk);
        wait for 1 ns;
        assert tick_game = '0' report "level 7 tick was not one clock wide" severity error;

        report "tb_tetris_tick_gen completed successfully" severity note;
        wait;
    end process;
end Behavioral;
