library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;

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
        queue_current   : in  cell_t;
        queue_next1     : in  cell_t;
        queue_next2     : in  cell_t;
        queue_next3     : in  cell_t;
        consume_piece   : out std_logic;
        board_out       : out board_flat_t;
        active_kind     : out cell_t;
        active_rot      : out std_logic_vector(1 downto 0);
        active_x        : out std_logic_vector(4 downto 0);
        active_y        : out std_logic_vector(4 downto 0);
        hold_kind       : out cell_t;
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
        PH_PAUSE,
        PH_HDROP_SCAN,
        PH_LOCK_APPLY,
        PH_CLEAR_SCAN,
        PH_CLEAR_COPY,
        PH_CLEAR_DONE,
        PH_GAMEOVR
    );

    type row_keep_t is array (0 to BOARD_H_TOTAL - 1) of std_logic;

    signal phaseReg        : phase_t := PH_TITLE;

    signal boardReg        : board_flat_t := clear_board;
    signal boardWorkReg    : board_flat_t := clear_board;
    signal clearWorkReg    : board_flat_t := clear_board;
    signal rowKeepReg      : row_keep_t := (others => '0');

    signal currKindReg     : cell_t := PIECE_NONE;
    signal currRotReg      : std_logic_vector(1 downto 0) := "00";
    signal currXReg        : integer range -2 to BOARD_W + 2 := 3;
    signal currYReg        : integer range 0 to BOARD_H_TOTAL := 0;

    signal holdKindReg     : cell_t := PIECE_NONE;
    signal holdUsedReg     : std_logic := '0';

    signal stateReg        : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuSelReg      : std_logic := MENU_START;

    signal scoreReg        : integer range 0 to 65535 := 0;
    signal lastScoreReg    : integer range 0 to 65535 := 0;
    signal highScoreReg    : integer range 0 to 65535 := 0;
    signal linesReg        : integer range 0 to 1023 := 0;
    signal levelReg        : integer range 0 to 15 := 0;
    signal gameOverCount   : integer range 0 to gameOverTicks := 0;

    signal lockKindReg     : cell_t := PIECE_NONE;
    signal lockRotReg      : std_logic_vector(1 downto 0) := "00";
    signal lockXReg        : integer range -2 to BOARD_W + 2 := 3;
    signal lockYReg        : integer range 0 to BOARD_H_TOTAL := 0;

    signal dropYReg        : integer range 0 to BOARD_H_TOTAL := 0;
    signal dropBonusReg    : integer range 0 to 65535 := 0;

    signal scanRowReg      : integer range 0 to BOARD_H_TOTAL - 1 := 0;
    signal writeRowReg     : integer range 0 to BOARD_H_TOTAL - 1 := 0;
    signal copyColReg      : integer range 0 to BOARD_W - 1 := 0;
    signal clearCountReg   : integer range 0 to BOARD_H_TOTAL := 0;

    function collides(
        boardIn : board_flat_t;
        kindIn  : cell_t;
        rotIn   : std_logic_vector(1 downto 0);
        xIn     : integer;
        yIn     : integer
    ) return boolean is
        variable bx : integer;
        variable by : integer;
    begin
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
                        if get_cell(boardIn, bx, by) /= PIECE_NONE then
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
    active_kind    <= currKindReg;
    active_rot     <= currRotReg;
    hold_kind      <= holdKindReg;
    hold_used      <= holdUsedReg;
    state_code     <= stateReg;
    menu_sel_out   <= menuSelReg;
    score_out      <= std_logic_vector(to_unsigned(scoreReg, 16));
    last_score_out <= std_logic_vector(to_unsigned(lastScoreReg, 16));
    high_score_out <= std_logic_vector(to_unsigned(highScoreReg, 16));
    lines_out      <= std_logic_vector(to_unsigned(linesReg, 10));
    level_out      <= std_logic_vector(to_unsigned(levelReg, 4));
    active_x       <= std_logic_vector(to_unsigned(currXReg, 5)) when currXReg >= 0 else (others => '0');
    active_y       <= std_logic_vector(to_unsigned(currYReg, 5));

    process(clk)
        variable boardVar  : board_flat_t;
        variable rowFull   : boolean;
        variable bx        : integer;
        variable by        : integer;
        variable newScore  : integer;
        variable newLines  : integer;
        variable newLevel  : integer;
        variable nextRot   : std_logic_vector(1 downto 0);
        variable overScore : integer;
    begin
        if rising_edge(clk) then
            consume_piece <= '0';

            if rst = '1' then
                boardReg      <= clear_board;
                boardWorkReg  <= clear_board;
                clearWorkReg  <= clear_board;
                rowKeepReg    <= (others => '0');

                currKindReg   <= PIECE_NONE;
                currRotReg    <= "00";
                currXReg      <= 3;
                currYReg      <= 0;

                holdKindReg   <= PIECE_NONE;
                holdUsedReg   <= '0';

                stateReg      <= ST_TITLE;
                phaseReg      <= PH_TITLE;
                menuSelReg    <= MENU_START;

                scoreReg      <= 0;
                lastScoreReg  <= 0;
                highScoreReg  <= 0;
                linesReg      <= 0;
                levelReg      <= 0;
                gameOverCount <= 0;

                lockKindReg   <= PIECE_NONE;
                lockRotReg    <= "00";
                lockXReg      <= 3;
                lockYReg      <= 0;
                dropYReg      <= 0;
                dropBonusReg  <= 0;

                scanRowReg    <= 0;
                writeRowReg   <= 0;
                copyColReg    <= 0;
                clearCountReg <= 0;

            else
                case phaseReg is
                    when PH_TITLE =>
                        stateReg <= ST_TITLE;

                        if menu_left = '1' or menu_right = '1' then
                            menuSelReg <= not menuSelReg;

                        elsif menu_select = '1' then
                            if menuSelReg = MENU_START then
                                boardReg      <= clear_board;
                                boardWorkReg  <= clear_board;
                                clearWorkReg  <= clear_board;
                                rowKeepReg    <= (others => '0');

                                currKindReg   <= PIECE_NONE;
                                currRotReg    <= "00";
                                currXReg      <= 3;
                                currYReg      <= 0;

                                holdKindReg   <= PIECE_NONE;
                                holdUsedReg   <= '0';

                                scoreReg      <= 0;
                                linesReg      <= 0;
                                levelReg      <= 0;

                                stateReg      <= ST_SPAWN;
                                phaseReg      <= PH_SPAWN;
                            else
                                highScoreReg <= 0;
                                menuSelReg   <= MENU_START;
                            end if;
                        end if;

                    when PH_SPAWN =>
                        stateReg     <= ST_SPAWN;
                        currKindReg  <= queue_current;
                        currRotReg   <= "00";
                        currXReg     <= 3;
                        currYReg     <= 0;
                        holdUsedReg  <= '0';
                        consume_piece <= '1';

                        if collides(boardReg, queue_current, "00", 3, 0) then
                            overScore    := scoreReg;
                            lastScoreReg <= overScore;

                            if overScore > highScoreReg then
                                highScoreReg <= overScore;
                            end if;

                            gameOverCount <= 0;
                            stateReg      <= ST_GAMEOVR;
                            phaseReg      <= PH_GAMEOVR;
                        else
                            stateReg <= ST_PLAY;
                            phaseReg <= PH_PLAY;
                        end if;

                    when PH_PLAY =>
                        stateReg <= ST_PLAY;

                        if pause_toggle = '1' then
                            stateReg <= ST_PAUSE;
                            phaseReg <= PH_PAUSE;

                        elsif hold_swap = '1' and holdUsedReg = '0' then
                            if holdKindReg = PIECE_NONE then
                                holdKindReg  <= currKindReg;
                                currKindReg  <= queue_current;
                                currRotReg   <= "00";
                                currXReg     <= 3;
                                currYReg     <= 0;
                                holdUsedReg  <= '1';
                                consume_piece <= '1';

                                if collides(boardReg, queue_current, "00", 3, 0) then
                                    overScore    := scoreReg;
                                    lastScoreReg <= overScore;

                                    if overScore > highScoreReg then
                                        highScoreReg <= overScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateReg      <= ST_GAMEOVR;
                                    phaseReg      <= PH_GAMEOVR;
                                end if;
                            else
                                holdKindReg <= currKindReg;
                                currKindReg <= holdKindReg;
                                currRotReg  <= "00";
                                currXReg    <= 3;
                                currYReg    <= 0;
                                holdUsedReg <= '1';

                                if collides(boardReg, holdKindReg, "00", 3, 0) then
                                    overScore    := scoreReg;
                                    lastScoreReg <= overScore;

                                    if overScore > highScoreReg then
                                        highScoreReg <= overScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateReg      <= ST_GAMEOVR;
                                    phaseReg      <= PH_GAMEOVR;
                                end if;
                            end if;

                        else
                            nextRot := std_logic_vector(unsigned(currRotReg) + 1);

                            if rotate_cw = '1' then
                                if not collides(boardReg, currKindReg, nextRot, currXReg, currYReg) then
                                    currRotReg <= nextRot;
                                elsif not collides(boardReg, currKindReg, nextRot, currXReg - 1, currYReg) then
                                    currRotReg <= nextRot;
                                    currXReg   <= currXReg - 1;
                                elsif not collides(boardReg, currKindReg, nextRot, currXReg + 1, currYReg) then
                                    currRotReg <= nextRot;
                                    currXReg   <= currXReg + 1;
                                end if;
                            end if;

                            if move_left = '1' and not collides(boardReg, currKindReg, currRotReg, currXReg - 1, currYReg) then
                                currXReg <= currXReg - 1;
                            elsif move_right = '1' and not collides(boardReg, currKindReg, currRotReg, currXReg + 1, currYReg) then
                                currXReg <= currXReg + 1;
                            end if;

                            if soft_drop = '1' then
                                if not collides(boardReg, currKindReg, currRotReg, currXReg, currYReg + 1) then
                                    currYReg <= currYReg + 1;
                                    if scoreReg < 65535 then
                                        scoreReg <= scoreReg + 1;
                                    end if;
                                end if;
                            end if;

                            if hard_drop = '1' then
                                lockKindReg  <= currKindReg;
                                lockRotReg   <= currRotReg;
                                lockXReg     <= currXReg;
                                dropYReg     <= currYReg;
                                dropBonusReg <= 0;
                                phaseReg     <= PH_HDROP_SCAN;

                            elsif tick_game = '1' then
                                if not collides(boardReg, currKindReg, currRotReg, currXReg, currYReg + 1) then
                                    currYReg <= currYReg + 1;
                                else
                                    lockKindReg  <= currKindReg;
                                    lockRotReg   <= currRotReg;
                                    lockXReg     <= currXReg;
                                    lockYReg     <= currYReg;
                                    dropBonusReg <= 0;
                                    phaseReg     <= PH_LOCK_APPLY;
                                end if;
                            end if;
                        end if;

                    when PH_HDROP_SCAN =>
                        stateReg <= ST_PLAY;

                        if not collides(boardReg, lockKindReg, lockRotReg, lockXReg, dropYReg + 1) then
                            dropYReg <= dropYReg + 1;

                            if dropBonusReg <= 65533 then
                                dropBonusReg <= dropBonusReg + 2;
                            else
                                dropBonusReg <= 65535;
                            end if;
                        else
                            lockYReg  <= dropYReg;
                            phaseReg  <= PH_LOCK_APPLY;
                        end if;

                    when PH_LOCK_APPLY =>
                        stateReg <= ST_PLAY;

                        boardVar := boardReg;
                        for py in 0 to 3 loop
                            for px in 0 to 3 loop
                                if piece_cell(lockKindReg, lockRotReg, px, py) = '1' then
                                    bx := lockXReg + px;
                                    by := lockYReg + py;
                                    boardVar := set_cell(boardVar, bx, by, lockKindReg);
                                end if;
                            end loop;
                        end loop;

                        boardWorkReg  <= boardVar;
                        rowKeepReg    <= (others => '0');
                        clearCountReg <= 0;
                        scanRowReg    <= BOARD_H_TOTAL - 1;
                        phaseReg      <= PH_CLEAR_SCAN;

                    when PH_CLEAR_SCAN =>
                        stateReg <= ST_PLAY;

                        rowFull := true;
                        for col in 0 to BOARD_W - 1 loop
                            if get_cell(boardWorkReg, col, scanRowReg) = PIECE_NONE then
                                rowFull := false;
                            end if;
                        end loop;

                        if rowFull then
                            rowKeepReg(scanRowReg) <= '0';
                            clearCountReg          <= clearCountReg + 1;
                        else
                            rowKeepReg(scanRowReg) <= '1';
                        end if;

                        if scanRowReg = 0 then
                            clearWorkReg <= clear_board;
                            scanRowReg   <= BOARD_H_TOTAL - 1;
                            writeRowReg  <= BOARD_H_TOTAL - 1;
                            copyColReg   <= 0;
                            phaseReg     <= PH_CLEAR_COPY;
                        else
                            scanRowReg <= scanRowReg - 1;
                        end if;

                    when PH_CLEAR_COPY =>
                        stateReg <= ST_PLAY;

                        if rowKeepReg(scanRowReg) = '1' then
                            clearWorkReg <= set_cell(
                                clearWorkReg,
                                copyColReg,
                                writeRowReg,
                                get_cell(boardWorkReg, copyColReg, scanRowReg)
                            );

                            if copyColReg = BOARD_W - 1 then
                                if scanRowReg = 0 then
                                    phaseReg <= PH_CLEAR_DONE;
                                else
                                    scanRowReg <= scanRowReg - 1;
                                    copyColReg <= 0;

                                    if writeRowReg > 0 then
                                        writeRowReg <= writeRowReg - 1;
                                    else
                                        writeRowReg <= 0;
                                    end if;
                                end if;
                            else
                                copyColReg <= copyColReg + 1;
                            end if;

                        else
                            if scanRowReg = 0 then
                                phaseReg <= PH_CLEAR_DONE;
                            else
                                scanRowReg <= scanRowReg - 1;
                                copyColReg <= 0;
                            end if;
                        end if;

                    when PH_CLEAR_DONE =>
                        stateReg <= ST_SPAWN;
                        boardReg <= clearWorkReg;
                        currYReg <= lockYReg;

                        newScore := scoreReg + dropBonusReg + (line_score(clearCountReg) * (levelReg + 1));
                        if newScore > 65535 then
                            newScore := 65535;
                        end if;
                        scoreReg <= newScore;

                        newLines := linesReg + clearCountReg;
                        if newLines > 1023 then
                            newLines := 1023;
                        end if;
                        linesReg <= newLines;

                        if (newLines / 10) > 15 then
                            newLevel := 15;
                        else
                            newLevel := newLines / 10;
                        end if;
                        levelReg <= newLevel;

                        phaseReg <= PH_SPAWN;

                    when PH_PAUSE =>
                        stateReg <= ST_PAUSE;

                        if pause_toggle = '1' or menu_select = '1' then
                            stateReg <= ST_PLAY;
                            phaseReg <= PH_PLAY;
                        elsif menu_left = '1' or menu_right = '1' then
                            menuSelReg <= not menuSelReg;
                        end if;

                    when PH_GAMEOVR =>
                        stateReg <= ST_GAMEOVR;

                        if gameOverCount < gameOverTicks then
                            gameOverCount <= gameOverCount + 1;
                        else
                            stateReg      <= ST_TITLE;
                            menuSelReg    <= MENU_START;
                            gameOverCount <= 0;
                            phaseReg      <= PH_TITLE;
                        end if;
                end case;
            end if;
        end if;
    end process;
end Behavioral;