-- tetris_piece_gen
-- seven bag piece queue
-- core consumes current_out when it spawns a new piece
-- the preview boxes use next1 next2 and next3

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- tetris piece queue
-- uses a seven bag style shuffle so every bag has all pieces
-- current_out feeds the core and next outputs feed the previews

entity tetris_piece_gen is
    port(
        clk         : in  std_logic;
        rst         : in  std_logic;
        advance     : in  std_logic;
        current_out : out std_logic_vector(2 downto 0);
        next1_out   : out std_logic_vector(2 downto 0);
        next2_out   : out std_logic_vector(2 downto 0);
        next3_out   : out std_logic_vector(2 downto 0)
    );
end tetris_piece_gen;

architecture Behavioral of tetris_piece_gen is

    -- 7-bag piece queue Outputs current piece and the next three previews

    -- small random source for shuffling
    -- small pseudo random source
    -- not meant to be cryptographic just enough to shuffle pieces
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

    -- makes a new seven piece bag
    -- fisher yates style shuffle over the seven tetrominoes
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
        variable swapIndex : integer;
        variable held    : cell_t;
    begin
        -- 7-bag shuffle Each refill contains one of each tetromino
        for i in 6 downto 1 loop
            seed := next_lfsr(seed);
            swapIndex := to_integer(seed(2 downto 0)) mod (i + 1);
            held := temp(i);
            temp(i) := temp(swapIndex);
            temp(swapIndex) := held;
        end loop;
        return temp;
    end function;

    -- queue state that is kept between advances
    signal randomReg : unsigned(7 downto 0) := x"5D";
    signal pieceBagReg  : piece_list_t := (
        0 => PIECE_I,
        1 => PIECE_O,
        2 => PIECE_T,
        3 => PIECE_S,
        4 => PIECE_Z,
        5 => PIECE_J,
        6 => PIECE_L
    );
    signal bagIndexReg  : integer range 0 to 7 := 0;

    signal currentPieceReg, nextPiece1Reg, nextPiece2Reg, nextPiece3Reg : cell_t := PIECE_I;

begin

    -- registered outputs to the rest of the game
    current_out <= currentPieceReg;
    next1_out   <= nextPiece1Reg;
    next2_out   <= nextPiece2Reg;
    next3_out   <= nextPiece3Reg;

    -- updates the queue only on reset or advance
    process(clk)
        variable nextRandom : unsigned(7 downto 0);
        variable nextBag  : piece_list_t;
        variable nextBagIndex  : integer range 0 to 7;
        variable newCurrentPiece, newNextPiece1, newNextPiece2, newNextPiece3 : cell_t;

        -- reads one piece and refills the bag when needed
        -- grab the next piece
        -- refill the bag when the old one is empty
        procedure pop_piece(
            variable randomRef : inout unsigned(7 downto 0);
            variable bagRef  : inout piece_list_t;
            variable bagIndexRef  : inout integer;
            variable pieceOut : out cell_t
        ) is
        begin
            if bagIndexRef > 6 then
                randomRef := next_lfsr(randomRef);
                bagRef  := shuffle_bag(randomRef);
                bagIndexRef  := 0;
            end if;

            pieceOut := bagRef(bagIndexRef);
            bagIndexRef   := bagIndexRef + 1;
        end procedure;

    begin
        if rising_edge(clk) then
            -- reset builds the first queue
            -- build the first visible queue
            if rst = '1' then
                nextRandom := x"5D";
                nextBag  := shuffle_bag(nextRandom);
                nextBagIndex  := 0;
                pop_piece(nextRandom, nextBag, nextBagIndex, newCurrentPiece);
                pop_piece(nextRandom, nextBag, nextBagIndex, newNextPiece1);
                pop_piece(nextRandom, nextBag, nextBagIndex, newNextPiece2);
                pop_piece(nextRandom, nextBag, nextBagIndex, newNextPiece3);

                randomReg <= nextRandom;
                pieceBagReg  <= nextBag;
                bagIndexReg  <= nextBagIndex;
                currentPieceReg <= newCurrentPiece;
                nextPiece1Reg <= newNextPiece1;
                nextPiece2Reg <= newNextPiece2;
                nextPiece3Reg <= newNextPiece3;

            -- advance shifts next pieces forward
            -- shift next pieces forward after the core consumes one
            elsif advance = '1' then
                nextRandom := randomReg;
                nextBag  := pieceBagReg;
                nextBagIndex  := bagIndexReg;

                newCurrentPiece := nextPiece1Reg;
                newNextPiece1 := nextPiece2Reg;
                newNextPiece2 := nextPiece3Reg;
                pop_piece(nextRandom, nextBag, nextBagIndex, newNextPiece3);

                randomReg <= nextRandom;
                pieceBagReg  <= nextBag;
                bagIndexReg  <= nextBagIndex;
                currentPieceReg <= newCurrentPiece;
                nextPiece1Reg <= newNextPiece1;
                nextPiece2Reg <= newNextPiece2;
                nextPiece3Reg <= newNextPiece3;
            end if;
        end if;
    end process;

end Behavioral;
