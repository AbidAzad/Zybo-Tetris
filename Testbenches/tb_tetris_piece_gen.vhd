library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.tetris_pkg.ALL;
-- piece queue test
-- checks that advancing shifts the queue

entity tb_tetris_piece_gen is
end tb_tetris_piece_gen;

architecture Behavioral of tb_tetris_piece_gen is
    -- local test signals
    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal adv : std_logic := '0';
    signal q0, q1, q2, q3 : cell_t;
begin
    clk <= not clk after 5 ns;

    -- device under test
    dut : entity work.tetris_piece_gen
        port map(
            clk         => clk,
            rst         => rst,
            advance     => adv,
            current_out => q0,
            next1_out   => q1,
            next2_out   => q2,
            next3_out   => q3
        );

    -- stimulus process
    process
    begin
        -- release reset and drive the test
        wait for 30 ns;
        rst <= '0';

        for i in 0 to 20 loop
            wait for 20 ns;
            adv <= '1';
            wait for 10 ns;
            adv <= '0';
        end loop;

        wait;
    end process;
end Behavioral;
