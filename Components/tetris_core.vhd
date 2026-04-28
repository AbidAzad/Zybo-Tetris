library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- main tetris gameplay controller
-- this fit version stores the board as occupied or empty
-- that keeps collision and display wiring much smaller
-- active and preview pieces still use their normal colors

entity tetris_core is
    generic(
        clockFrequencyHz : integer := 125000000;
        gameOverSeconds  : integer := 3
    );
    port(
        clk             : in  std_logic;
        rst             : in  std_logic;
        tick_game       : in  std_logic;
        menu_left       : in  std_logic;
        menu_right      : in  std_logic;
        menu_select     : in  std_logic;
        move_left       : in  std_logic;
        move_right      : in  std_logic;
        rotate_cw       : in  std_logic;
        soft_drop       : in  std_logic;
        hard_drop       : in  std_logic;
        hold_swap       : in  std_logic;
        pause_toggle    : in  std_logic;
        queue_current   : in  std_logic_vector(2 downto 0);
        queue_next1     : in  std_logic_vector(2 downto 0);
        queue_next2     : in  std_logic_vector(2 downto 0);
        queue_next3     : in  std_logic_vector(2 downto 0);
        consume_piece   : out std_logic;
        board_out       : out std_logic_vector(219 downto 0);
        active_kind     : out std_logic_vector(2 downto 0);
        active_rot      : out std_logic_vector(1 downto 0);
        active_x        : out std_logic_vector(4 downto 0);
        active_y        : out std_logic_vector(4 downto 0);
        hold_kind       : out std_logic_vector(2 downto 0);
        hold_used       : out std_logic;
        state_code      : out std_logic_vector(2 downto 0);
        menu_sel_out    : out std_logic;
        score_out       : out std_logic_vector(15 downto 0);
        last_score_out  : out std_logic_vector(15 downto 0);
        high_score_out  : out std_logic_vector(15 downto 0);
        lines_out       : out std_logic_vector(9 downto 0);
        level_out       : out std_logic_vector(3 downto 0)
    );
end tetris_core;

architecture Behavioral of tetris_core is
    constant gameOverTicks : integer := clockFrequencyHz * gameOverSeconds;

    type phase_t is (
        PH_TITLE,
        PH_SPAWN,
        PH_PLAY,
        PH_HDROP_SCAN,
        PH_LOCK_APPLY,
        PH_CLEAR_SCAN,
        PH_CLEAR_COPY,
        PH_CLEAR_DONE,
        PH_PAUSE,
        PH_GAMEOVR
    );

    type row_keep_t is array (0 to BOARD_H_TOTAL - 1) of std_logic;

    signal gamePhaseReg   : phase_t := PH_TITLE;

    -- one bit per cell is enough for collision and line clear
    signal boardReg       : board_occ_t := clear_occ_board;
    signal lockBoardReg   : board_occ_t := clear_occ_board;
    signal clearBoardReg  : board_occ_t := clear_occ_board;
    signal rowKeepReg     : row_keep_t := (others => '0');

    signal activePieceReg    : cell_t := PIECE_NONE;
    signal activeRotationReg : std_logic_vector(1 downto 0) := "00";
    signal activeXReg        : integer range -2 to BOARD_W + 2 := 3;
    signal activeYReg        : integer range 0 to BOARD_H_TOTAL := 0;

    signal heldPieceReg  : cell_t := PIECE_NONE;
    signal holdUsedReg   : std_logic := '0';

    signal stateCodeReg  : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuChoiceReg : std_logic := MENU_START;

    signal scoreReg      : integer range 0 to 65535 := 0;
    signal lastScoreReg  : integer range 0 to 65535 := 0;
    signal highScoreReg  : integer range 0 to 65535 := 0;
    signal linesReg      : integer range 0 to 1023 := 0;
    signal levelReg      : integer range 0 to 15 := 0;
    signal gameOverCount : integer range 0 to gameOverTicks := 0;

    signal lockPieceReg     : cell_t := PIECE_NONE;
    signal lockRotationReg  : std_logic_vector(1 downto 0) := "00";
    signal lockXReg         : integer range -2 to BOARD_W + 2 := 3;
    signal lockYReg         : integer range 0 to BOARD_H_TOTAL := 0;

    signal hardDropYReg     : integer range 0 to BOARD_H_TOTAL := 0;
    signal hardDropBonusReg : integer range 0 to 65535 := 0;

    signal rowScanReg     : integer range 0 to BOARD_H_TOTAL - 1 := 0;
    signal rowWriteReg    : integer range 0 to BOARD_H_TOTAL - 1 := 0;
    signal colCopyReg     : integer range 0 to BOARD_W - 1 := 0;
    signal clearedRowsReg : integer range 0 to BOARD_H_TOTAL := 0;

    -- checks one proposed piece location
    function collides(
        boardIn : board_occ_t;
        kindIn  : cell_t;
        rotIn   : std_logic_vector(1 downto 0);
        xIn     : integer;
        yIn     : integer
    ) return boolean is
        variable bx : integer;
        variable by : integer;
    begin
        if kindIn = PIECE_NONE then
            return false;
        end if;

        for py in 0 to 3 loop
            for px in 0 to 3 loop
                if piece_cell(kindIn, rotIn, px, py) = '1' then
                    bx := xIn + px;
                    by := yIn + py;

                    if bx < 0 or bx >= BOARD_W then
                        return true;
                    end if;

                    if by >= BOARD_H_TOTAL then
                        return true;
                    end if;

                    if by >= 0 then
                        if get_occ(boardIn, bx, by) = '1' then
                            return true;
                        end if;
                    end if;
                end if;
            end loop;
        end loop;

        return false;
    end function;

    function line_score(linesCleared : integer) return integer is
    begin
        case linesCleared is
            when 1      => return 100;
            when 2      => return 300;
            when 3      => return 500;
            when 4      => return 800;
            when others => return 0;
        end case;
    end function;

begin
    board_out      <= boardReg;
    active_kind    <= activePieceReg;
    active_rot     <= activeRotationReg;
    hold_kind      <= heldPieceReg;
    hold_used      <= holdUsedReg;
    state_code     <= stateCodeReg;
    menu_sel_out   <= menuChoiceReg;
    score_out      <= std_logic_vector(to_unsigned(scoreReg, 16));
    last_score_out <= std_logic_vector(to_unsigned(lastScoreReg, 16));
    high_score_out <= std_logic_vector(to_unsigned(highScoreReg, 16));
    lines_out      <= std_logic_vector(to_unsigned(linesReg, 10));
    level_out      <= std_logic_vector(to_unsigned(levelReg, 4));
    active_x       <= std_logic_vector(to_unsigned(activeXReg, 5)) when activeXReg >= 0 else (others => '0');
    active_y       <= std_logic_vector(to_unsigned(activeYReg, 5));

    process(clk)
        variable nextBoard    : board_occ_t;
        variable rowIsFull    : boolean;
        variable bx           : integer;
        variable by           : integer;
        variable nextScore    : integer;
        variable nextLines    : integer;
        variable nextLevel    : integer;
        variable tryRotation  : std_logic_vector(1 downto 0);
        variable finalScore   : integer;

        -- selected move for this clock
        variable testMove     : boolean;
        variable testDown     : boolean;
        variable testLock     : boolean;
        variable testX        : integer;
        variable testY        : integer;
        variable testRot      : std_logic_vector(1 downto 0);
    begin
        if rising_edge(clk) then
            consume_piece <= '0';

            if rst = '1' then
                boardReg       <= clear_occ_board;
                lockBoardReg   <= clear_occ_board;
                clearBoardReg  <= clear_occ_board;
                rowKeepReg     <= (others => '0');

                activePieceReg    <= PIECE_NONE;
                activeRotationReg <= "00";
                activeXReg        <= 3;
                activeYReg        <= 0;

                heldPieceReg   <= PIECE_NONE;
                holdUsedReg    <= '0';

                stateCodeReg   <= ST_TITLE;
                gamePhaseReg   <= PH_TITLE;
                menuChoiceReg  <= MENU_START;

                scoreReg       <= 0;
                lastScoreReg   <= 0;
                highScoreReg   <= 0;
                linesReg       <= 0;
                levelReg       <= 0;
                gameOverCount  <= 0;

                lockPieceReg     <= PIECE_NONE;
                lockRotationReg  <= "00";
                lockXReg         <= 3;
                lockYReg         <= 0;
                hardDropYReg     <= 0;
                hardDropBonusReg <= 0;

                rowScanReg      <= 0;
                rowWriteReg     <= 0;
                colCopyReg      <= 0;
                clearedRowsReg  <= 0;

            else
                case gamePhaseReg is
                    when PH_TITLE =>
                        stateCodeReg <= ST_TITLE;

                        if menu_left = '1' or menu_right = '1' then
                            menuChoiceReg <= not menuChoiceReg;

                        elsif menu_select = '1' then
                            if menuChoiceReg = MENU_START then
                                boardReg      <= clear_occ_board;
                                lockBoardReg  <= clear_occ_board;
                                clearBoardReg <= clear_occ_board;
                                rowKeepReg    <= (others => '0');

                                activePieceReg    <= PIECE_NONE;
                                activeRotationReg <= "00";
                                activeXReg        <= 3;
                                activeYReg        <= 0;

                                heldPieceReg  <= PIECE_NONE;
                                holdUsedReg   <= '0';

                                scoreReg      <= 0;
                                linesReg      <= 0;
                                levelReg      <= 0;

                                stateCodeReg  <= ST_SPAWN;
                                gamePhaseReg  <= PH_SPAWN;
                            else
                                highScoreReg  <= 0;
                                menuChoiceReg <= MENU_START;
                            end if;
                        end if;

                    when PH_SPAWN =>
                        stateCodeReg      <= ST_SPAWN;
                        activePieceReg    <= queue_current;
                        activeRotationReg <= "00";
                        activeXReg        <= 3;
                        activeYReg        <= 0;
                        holdUsedReg       <= '0';
                        consume_piece     <= '1';

                        if collides(boardReg, queue_current, "00", 3, 0) then
                            finalScore := scoreReg;
                            lastScoreReg <= finalScore;

                            if finalScore > highScoreReg then
                                highScoreReg <= finalScore;
                            end if;

                            gameOverCount <= 0;
                            stateCodeReg  <= ST_GAMEOVR;
                            gamePhaseReg  <= PH_GAMEOVR;
                        else
                            stateCodeReg  <= ST_PLAY;
                            gamePhaseReg  <= PH_PLAY;
                        end if;

                    when PH_PLAY =>
                        stateCodeReg <= ST_PLAY;

                        if pause_toggle = '1' then
                            stateCodeReg <= ST_PAUSE;
                            gamePhaseReg <= PH_PAUSE;

                        elsif hold_swap = '1' and holdUsedReg = '0' then
                            if heldPieceReg = PIECE_NONE then
                                heldPieceReg      <= activePieceReg;
                                activePieceReg    <= queue_current;
                                activeRotationReg <= "00";
                                activeXReg        <= 3;
                                activeYReg        <= 0;
                                holdUsedReg       <= '1';
                                consume_piece     <= '1';

                                if collides(boardReg, queue_current, "00", 3, 0) then
                                    finalScore := scoreReg;
                                    lastScoreReg <= finalScore;

                                    if finalScore > highScoreReg then
                                        highScoreReg <= finalScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateCodeReg  <= ST_GAMEOVR;
                                    gamePhaseReg  <= PH_GAMEOVR;
                                end if;
                            else
                                heldPieceReg      <= activePieceReg;
                                activePieceReg    <= heldPieceReg;
                                activeRotationReg <= "00";
                                activeXReg        <= 3;
                                activeYReg        <= 0;
                                holdUsedReg       <= '1';

                                if collides(boardReg, heldPieceReg, "00", 3, 0) then
                                    finalScore := scoreReg;
                                    lastScoreReg <= finalScore;

                                    if finalScore > highScoreReg then
                                        highScoreReg <= finalScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateCodeReg  <= ST_GAMEOVR;
                                    gamePhaseReg  <= PH_GAMEOVR;
                                end if;
                            end if;

                        elsif hard_drop = '1' then
                            lockPieceReg     <= activePieceReg;
                            lockRotationReg  <= activeRotationReg;
                            lockXReg         <= activeXReg;
                            hardDropYReg     <= activeYReg;
                            hardDropBonusReg <= 0;
                            gamePhaseReg     <= PH_HDROP_SCAN;

                        else
                            -- one movement test per clock keeps the collision hardware small
                            testMove := false;
                            testDown := false;
                            testLock := false;
                            testX    := activeXReg;
                            testY    := activeYReg;
                            testRot  := activeRotationReg;

                            if rotate_cw = '1' then
                                tryRotation := std_logic_vector(unsigned(activeRotationReg) + 1);
                                testRot     := tryRotation;
                                testMove    := true;

                            elsif move_left = '1' then
                                testX    := activeXReg - 1;
                                testMove := true;

                            elsif move_right = '1' then
                                testX    := activeXReg + 1;
                                testMove := true;

                            elsif soft_drop = '1' then
                                testY    := activeYReg + 1;
                                testMove := true;
                                testDown := true;

                            elsif tick_game = '1' then
                                testY    := activeYReg + 1;
                                testMove := true;
                                testDown := true;
                                testLock := true;
                            end if;

                            if testMove then
                                if collides(boardReg, activePieceReg, testRot, testX, testY) then
                                    if testLock then
                                        lockPieceReg     <= activePieceReg;
                                        lockRotationReg  <= activeRotationReg;
                                        lockXReg         <= activeXReg;
                                        lockYReg         <= activeYReg;
                                        hardDropBonusReg <= 0;
                                        gamePhaseReg     <= PH_LOCK_APPLY;
                                    end if;
                                else
                                    activeRotationReg <= testRot;
                                    activeXReg        <= testX;
                                    activeYReg        <= testY;

                                    if testDown and soft_drop = '1' and scoreReg < 65535 then
                                        scoreReg <= scoreReg + 1;
                                    end if;
                                end if;
                            end if;
                        end if;

                    when PH_HDROP_SCAN =>
                        stateCodeReg <= ST_PLAY;

                        if not collides(boardReg, lockPieceReg, lockRotationReg, lockXReg, hardDropYReg + 1) then
                            hardDropYReg <= hardDropYReg + 1;

                            if hardDropBonusReg <= 65533 then
                                hardDropBonusReg <= hardDropBonusReg + 2;
                            else
                                hardDropBonusReg <= 65535;
                            end if;
                        else
                            lockYReg     <= hardDropYReg;
                            gamePhaseReg <= PH_LOCK_APPLY;
                        end if;

                    when PH_LOCK_APPLY =>
                        stateCodeReg <= ST_PLAY;

                        nextBoard := boardReg;

                        for py in 0 to 3 loop
                            for px in 0 to 3 loop
                                if piece_cell(lockPieceReg, lockRotationReg, px, py) = '1' then
                                    bx := lockXReg + px;
                                    by := lockYReg + py;
                                    nextBoard := set_occ(nextBoard, bx, by, '1');
                                end if;
                            end loop;
                        end loop;

                        lockBoardReg   <= nextBoard;
                        rowKeepReg     <= (others => '0');
                        clearedRowsReg <= 0;
                        rowScanReg     <= BOARD_H_TOTAL - 1;
                        gamePhaseReg   <= PH_CLEAR_SCAN;

                    when PH_CLEAR_SCAN =>
                        stateCodeReg <= ST_PLAY;

                        rowIsFull := true;

                        for col in 0 to BOARD_W - 1 loop
                            if get_occ(lockBoardReg, col, rowScanReg) = '0' then
                                rowIsFull := false;
                            end if;
                        end loop;

                        if rowIsFull then
                            rowKeepReg(rowScanReg) <= '0';
                            clearedRowsReg <= clearedRowsReg + 1;
                        else
                            rowKeepReg(rowScanReg) <= '1';
                        end if;

                        if rowScanReg = 0 then
                            clearBoardReg <= clear_occ_board;
                            rowScanReg    <= BOARD_H_TOTAL - 1;
                            rowWriteReg   <= BOARD_H_TOTAL - 1;
                            colCopyReg    <= 0;
                            gamePhaseReg  <= PH_CLEAR_COPY;
                        else
                            rowScanReg <= rowScanReg - 1;
                        end if;

                    when PH_CLEAR_COPY =>
                        stateCodeReg <= ST_PLAY;

                        if rowKeepReg(rowScanReg) = '1' then
                            clearBoardReg <= set_occ(
                                clearBoardReg,
                                colCopyReg,
                                rowWriteReg,
                                get_occ(lockBoardReg, colCopyReg, rowScanReg)
                            );

                            if colCopyReg = BOARD_W - 1 then
                                if rowScanReg = 0 then
                                    gamePhaseReg <= PH_CLEAR_DONE;
                                else
                                    rowScanReg <= rowScanReg - 1;
                                    colCopyReg <= 0;

                                    if rowWriteReg > 0 then
                                        rowWriteReg <= rowWriteReg - 1;
                                    else
                                        rowWriteReg <= 0;
                                    end if;
                                end if;
                            else
                                colCopyReg <= colCopyReg + 1;
                            end if;

                        else
                            if rowScanReg = 0 then
                                gamePhaseReg <= PH_CLEAR_DONE;
                            else
                                rowScanReg <= rowScanReg - 1;
                                colCopyReg <= 0;
                            end if;
                        end if;

                    when PH_CLEAR_DONE =>
                        stateCodeReg <= ST_SPAWN;
                        boardReg <= clearBoardReg;
                        activeYReg <= lockYReg;

                        nextScore := scoreReg + hardDropBonusReg + (line_score(clearedRowsReg) * (levelReg + 1));

                        if nextScore > 65535 then
                            nextScore := 65535;
                        end if;

                        scoreReg <= nextScore;

                        nextLines := linesReg + clearedRowsReg;

                        if nextLines > 1023 then
                            nextLines := 1023;
                        end if;

                        linesReg <= nextLines;

                        if (nextLines / 10) > 15 then
                            nextLevel := 15;
                        else
                            nextLevel := nextLines / 10;
                        end if;

                        levelReg <= nextLevel;
                        gamePhaseReg <= PH_SPAWN;

                    when PH_PAUSE =>
                        stateCodeReg <= ST_PAUSE;

                        if pause_toggle = '1' or menu_select = '1' then
                            stateCodeReg <= ST_PLAY;
                            gamePhaseReg <= PH_PLAY;
                        elsif menu_left = '1' or menu_right = '1' then
                            menuChoiceReg <= not menuChoiceReg;
                        end if;

                    when PH_GAMEOVR =>
                        stateCodeReg <= ST_GAMEOVR;

                        if gameOverCount < gameOverTicks then
                            gameOverCount <= gameOverCount + 1;
                        else
                            stateCodeReg   <= ST_TITLE;
                            menuChoiceReg  <= MENU_START;
                            gameOverCount  <= 0;
                            gamePhaseReg   <= PH_TITLE;
                        end if;
                end case;
            end if;
        end if;
    end process;
end Behavioral;
