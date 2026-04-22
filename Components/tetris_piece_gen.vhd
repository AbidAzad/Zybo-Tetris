library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

entity tetris_piece_gen is
    port(
        clk         : in  std_logic;
        rst         : in  std_logic;
        advance     : in  std_logic;
        current_out : out cell_t;
        next1_out   : out cell_t;
        next2_out   : out cell_t;
        next3_out   : out cell_t
    );
end tetris_piece_gen;

architecture Behavioral of tetris_piece_gen is

    function next_lfsr(seed : unsigned(7 downto 0)) return unsigned is
        variable temp : unsigned(7 downto 0) := seed;
        variable fb   : std_logic;
    begin
        fb := temp(7) xor temp(5) xor temp(4) xor temp(3);
        temp := temp(6 downto 0) & fb;
        if temp = 0 then
            temp := x"A5";
        end if;
        return temp;
    end function;

    function shuffle_bag(seed_in : unsigned(7 downto 0)) return piece_list_t is
        variable seed : unsigned(7 downto 0) := seed_in;
        variable temp : piece_list_t := (
            0 => PIECE_I,
            1 => PIECE_O,
            2 => PIECE_T,
            3 => PIECE_S,
            4 => PIECE_Z,
            5 => PIECE_J,
            6 => PIECE_L
        );
        variable swapIdx : integer;
        variable held    : cell_t;
    begin
        -- Cheap 7-bag shuffle. Each refill contains one of each piece.
        for i in 6 downto 1 loop
            seed := next_lfsr(seed);
            swapIdx := to_integer(seed(2 downto 0)) mod (i + 1);
            held := temp(i);
            temp(i) := temp(swapIdx);
            temp(swapIdx) := held;
        end loop;
        return temp;
    end function;

    signal lfsrReg : unsigned(7 downto 0) := x"5D";
    signal bagReg  : piece_list_t := (
        0 => PIECE_I,
        1 => PIECE_O,
        2 => PIECE_T,
        3 => PIECE_S,
        4 => PIECE_Z,
        5 => PIECE_J,
        6 => PIECE_L
    );
    signal bagIdx  : integer range 0 to 7 := 0;

    signal q0, q1, q2, q3 : cell_t := PIECE_I;

begin

    current_out <= q0;
    next1_out   <= q1;
    next2_out   <= q2;
    next3_out   <= q3;

    process(clk)
        variable localSeed : unsigned(7 downto 0);
        variable localBag  : piece_list_t;
        variable localIdx  : integer range 0 to 7;
        variable newQ0, newQ1, newQ2, newQ3 : cell_t;

        procedure pop_piece(
            variable seedRef : inout unsigned(7 downto 0);
            variable bagRef  : inout piece_list_t;
            variable idxRef  : inout integer;
            variable pieceOut : out cell_t
        ) is
        begin
            if idxRef > 6 then
                seedRef := next_lfsr(seedRef);
                bagRef  := shuffle_bag(seedRef);
                idxRef  := 0;
            end if;

            pieceOut := bagRef(idxRef);
            idxRef   := idxRef + 1;
        end procedure;

    begin
        if rising_edge(clk) then
            if rst = '1' then
                localSeed := x"5D";
                localBag  := shuffle_bag(localSeed);
                localIdx  := 0;
                pop_piece(localSeed, localBag, localIdx, newQ0);
                pop_piece(localSeed, localBag, localIdx, newQ1);
                pop_piece(localSeed, localBag, localIdx, newQ2);
                pop_piece(localSeed, localBag, localIdx, newQ3);

                lfsrReg <= localSeed;
                bagReg  <= localBag;
                bagIdx  <= localIdx;
                q0 <= newQ0;
                q1 <= newQ1;
                q2 <= newQ2;
                q3 <= newQ3;

            elsif advance = '1' then
                localSeed := lfsrReg;
                localBag  := bagReg;
                localIdx  := bagIdx;

                newQ0 := q1;
                newQ1 := q2;
                newQ2 := q3;
                pop_piece(localSeed, localBag, localIdx, newQ3);

                lfsrReg <= localSeed;
                bagReg  <= localBag;
                bagIdx  <= localIdx;
                q0 <= newQ0;
                q1 <= newQ1;
                q2 <= newQ2;
                q3 <= newQ3;
            end if;
        end if;
    end process;

end Behavioral;
