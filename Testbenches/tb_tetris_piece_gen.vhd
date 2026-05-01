library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

-- queue generator test
-- checks reset queue and basic advance shifting

entity tb_tetris_piece_gen is
end tb_tetris_piece_gen;

architecture Behavioral of tb_tetris_piece_gen is
    signal clk         : std_logic := '0';
    signal rst         : std_logic := '1';
    signal advance     : std_logic := '0';
    signal current_out : std_logic_vector(2 downto 0);
    signal next1_out   : std_logic_vector(2 downto 0);
    signal next2_out   : std_logic_vector(2 downto 0);
    signal next3_out   : std_logic_vector(2 downto 0);

    procedure pulse(signal c : in std_logic; signal s : out std_logic) is
    begin
        wait until falling_edge(c);
        s <= '1';
        wait until rising_edge(c);
        wait until falling_edge(c);
        s <= '0';
        wait until rising_edge(c);
    end procedure;

    function valid_piece(pieceValue : std_logic_vector(2 downto 0)) return boolean is
    begin
        return pieceValue = PIECE_I or pieceValue = PIECE_O or pieceValue = PIECE_T or
               pieceValue = PIECE_S or pieceValue = PIECE_Z or pieceValue = PIECE_J or
               pieceValue = PIECE_L;
    end function;
begin
    clk <= not clk after 5 ns;

    dut : entity work.tetris_piece_gen
        port map(
            clk         => clk,
            rst         => rst,
            advance     => advance,
            current_out => current_out,
            next1_out   => next1_out,
            next2_out   => next2_out,
            next3_out   => next3_out
        );

    process
        variable oldCurrent : std_logic_vector(2 downto 0);
        variable oldNext1   : std_logic_vector(2 downto 0);
        variable oldNext2   : std_logic_vector(2 downto 0);
        variable oldNext3   : std_logic_vector(2 downto 0);
    begin
        wait for 40 ns;
        rst <= '0';
        wait until rising_edge(clk);
        wait until rising_edge(clk);

        assert valid_piece(current_out) report "current_out is not a valid piece" severity error;
        assert valid_piece(next1_out) report "next1_out is not a valid piece" severity error;
        assert valid_piece(next2_out) report "next2_out is not a valid piece" severity error;
        assert valid_piece(next3_out) report "next3_out is not a valid piece" severity error;

        oldCurrent := current_out;
        oldNext1   := next1_out;
        oldNext2   := next2_out;
        oldNext3   := next3_out;

        pulse(clk, advance);
        wait until rising_edge(clk);

        assert current_out = oldNext1
            report "advance did not shift next1 into current"
            severity error;
        assert next1_out = oldNext2
            report "advance did not shift next2 into next1"
            severity error;
        assert next2_out = oldNext3
            report "advance did not shift next3 into next2"
            severity error;
        assert valid_piece(next3_out)
            report "new next3 after advance is not valid"
            severity error;

        for i in 0 to 10 loop
            pulse(clk, advance);
            wait until rising_edge(clk);
            assert valid_piece(current_out) and valid_piece(next1_out) and valid_piece(next2_out) and valid_piece(next3_out)
                report "queue produced an invalid piece after repeated advances"
                severity error;
        end loop;

        report "tb_tetris_piece_gen completed successfully" severity note;
        wait;
    end process;
end Behavioral;
