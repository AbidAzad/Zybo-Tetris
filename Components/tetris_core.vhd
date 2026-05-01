-- tetris_core
-- main gameplay state machine
-- most work is staged over multiple clocks to keep timing reasonable
-- boardReg is what the renderer sees
-- lockBoardReg and clearBoardReg are work buffers so the screen does not glitch

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.tetris_pkg.ALL;
-- main tetris gameplay controller
-- collision checks are split over a few clocks so the design can meet timing
-- active and preview pieces still use their normal ids, while the board stores occupied bits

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
    -- timeouts used by states that need to sit on screen for a bit
    -- gameOverTicks controls how long GAME OVER stays before title
    constant gameOverTicks  : integer := clockFrequencyHz * gameOverSeconds;
    constant clearFlashTicks : integer := clockFrequencyHz / 2;

    -- internal flow of the game
    -- split into small steps so one clock does not do too much
    type phase_t is (
        PH_TITLE,
        PH_SPAWN,
        PH_PLAY,
        PH_CHECK_RUN,
        PH_CHECK_DONE,
        PH_LOCK_INIT,
        PH_LOCK_APPLY,
        PH_LOCK_WRITE,
        PH_CLEAR_SCAN,
        PH_CLEAR_FLASH_PREP,
        PH_CLEAR_FLASH_WAIT,
        PH_CLEAR_COPY,
        PH_CLEAR_DONE,
        PH_SCORE_ADD,
        PH_SCORE_DONE,
        PH_PAUSE,
        PH_GAMEOVR
    );

    -- collision check modes
    -- same checker is reused for spawn move hold swap and hard drop
    type check_mode_t is (
        CHK_SPAWN,
        CHK_MOVE,
        CHK_HOLD_EMPTY,
        CHK_HOLD_SWAP,
        CHK_HDROP
    );

    -- row helpers are used during line clear
    -- copying a row at a time is easier on timing than rebuilding the whole board
    subtype occ_row_t is std_logic_vector(BOARD_W - 1 downto 0);
    type row_keep_t is array (0 to BOARD_H_TOTAL - 1) of std_logic;

    -- current phase of the gameplay FSM
    signal gamePhaseReg   : phase_t := PH_TITLE;

    -- visible locked board
    -- one bit per board cell
    signal boardReg       : board_occ_t := clear_occ_board;
    signal lockBoardReg   : board_occ_t := clear_occ_board;
    signal clearBoardReg  : board_occ_t := clear_occ_board;
    signal rowKeepReg     : row_keep_t := (others => '0');

    -- active falling piece
    -- activeXReg can go negative for rotated pieces near the left wall
    signal activePieceReg    : cell_t := PIECE_NONE;
    signal activeRotationReg : std_logic_vector(1 downto 0) := "00";
    signal activeXReg        : integer range -4 to BOARD_W + 4 := 3;
    signal activeYReg        : integer range 0 to BOARD_H_TOTAL := 0;

    -- hold state
    -- holdUsedReg blocks multiple swaps during the same falling piece
    signal heldPieceReg  : cell_t := PIECE_NONE;
    signal holdUsedReg   : std_logic := '0';

    signal stateCodeReg  : std_logic_vector(2 downto 0) := ST_TITLE;
    signal menuChoiceReg : std_logic := MENU_START;

    -- score and progress counters
    -- linesToNextReg tracks when to bump the level
    signal scoreReg      : integer range 0 to 65535 := 0;
    signal lastScoreReg  : integer range 0 to 65535 := 0;
    signal highScoreReg  : integer range 0 to 65535 := 0;
    signal linesReg      : integer range 0 to 1023 := 0;
    signal levelReg      : integer range 0 to 15 := 0;
    signal gameOverCount : integer range 0 to gameOverTicks := 0;
    signal linesToNextReg : integer range 0 to 9 := 0;

    signal clearFlashCountReg : integer range 0 to clearFlashTicks := 0;
    signal scoreAddReg        : integer range 0 to 65535 := 0;
    signal scoreBaseReg       : integer range 0 to 800 := 0;
    signal scoreRepeatReg     : integer range 0 to 16 := 0;

    -- registered controls break long input to core paths
    -- raw inputs get registered first
    -- helps the core not build long input paths
    signal tickGameReg    : std_logic := '0';
    signal menuLeftReg    : std_logic := '0';
    signal menuRightReg   : std_logic := '0';
    signal menuSelectReg  : std_logic := '0';
    signal moveLeftReg    : std_logic := '0';
    signal moveRightReg   : std_logic := '0';
    signal rotateCwReg    : std_logic := '0';
    signal softDropReg    : std_logic := '0';
    signal hardDropReg    : std_logic := '0';
    signal holdSwapReg    : std_logic := '0';
    signal pauseToggleReg : std_logic := '0';

    -- pending controls keep one clock pulses from getting missed
    -- important because collision and clear states take multiple clocks
    signal tickGamePendingReg    : std_logic := '0';
    signal menuLeftPendingReg    : std_logic := '0';
    signal menuRightPendingReg   : std_logic := '0';
    signal menuSelectPendingReg  : std_logic := '0';
    signal moveLeftPendingReg    : std_logic := '0';
    signal moveRightPendingReg   : std_logic := '0';
    signal rotateCwPendingReg    : std_logic := '0';
    signal softDropPendingReg    : std_logic := '0';
    signal hardDropPendingReg    : std_logic := '0';
    signal holdSwapPendingReg    : std_logic := '0';
    signal pauseTogglePendingReg : std_logic := '0';

    -- lock stage values
    -- these hold the piece while it is being written into the board
    signal lockPieceReg     : cell_t := PIECE_NONE;
    signal lockRotationReg  : std_logic_vector(1 downto 0) := "00";
    signal lockXReg         : integer range -4 to BOARD_W + 4 := 3;
    signal lockYReg         : integer range 0 to BOARD_H_TOTAL := 0;
    signal lockIndexReg     : integer range 0 to 15 := 0;
    signal lockBitReg       : integer range 0 to BOARD_CELLS - 1 := 0;
    signal lockFilledReg    : std_logic := '0';

    signal hardDropYReg     : integer range 0 to BOARD_H_TOTAL := 0;
    signal hardDropBonusReg : integer range 0 to 65535 := 0;

    -- one-cell-at-a-time collision request
    -- collision checker registers
    -- the 4 by 4 piece box is scanned one cell at a time
    signal checkModeReg     : check_mode_t := CHK_SPAWN;
    signal checkKindReg     : cell_t := PIECE_NONE;
    signal checkRotationReg : std_logic_vector(1 downto 0) := "00";
    signal checkXReg        : integer range -4 to BOARD_W + 4 := 3;
    signal checkYReg        : integer range 0 to BOARD_H_TOTAL + 2 := 0;
    signal checkIndexReg    : integer range 0 to 15 := 0;
    signal checkHitReg      : std_logic := '0';
    signal checkLockReg     : std_logic := '0';
    signal checkDownReg     : std_logic := '0';
    signal checkSoftReg     : std_logic := '0';

    -- line clear scan and row copy counters
    signal rowScanReg     : integer range 0 to BOARD_H_TOTAL - 1 := 0;
    signal rowWriteReg    : integer range 0 to BOARD_H_TOTAL - 1 := 0;
    signal colCopyReg     : integer range 0 to BOARD_W - 1 := 0;
    signal clearedRowsReg : integer range 0 to BOARD_H_TOTAL := 0;

    -- checks one local piece cell against walls floor and locked blocks
    -- this function is small on purpose
    function check_cell_collides(
        boardIn : board_occ_t;
        kindIn  : cell_t;
        rotIn   : std_logic_vector(1 downto 0);
        xIn     : integer;
        yIn     : integer;
        indexIn : integer
    ) return boolean is
        variable px : integer;
        variable py : integer;
        variable bx : integer;
        variable by : integer;
    begin
        if kindIn = PIECE_NONE then
            return false;
        end if;

        px := indexIn mod 4;
        py := indexIn / 4;

        if piece_cell(kindIn, rotIn, px, py) = '0' then
            return false;
        end if;

        bx := xIn + px;
        by := yIn + py;

        if bx < 0 or bx >= BOARD_W then
            return true;
        end if;

        if by >= BOARD_H_TOTAL then
            return true;
        end if;

        if get_occ(boardIn, bx, by) = '1' then
            return true;
        end if;

        return false;
    end function;

    -- pull one packed row out of the board
    function get_occ_row(boardIn : board_occ_t; rowIn : integer) return occ_row_t is
        variable rowValue : occ_row_t := (others => '0');
        variable baseIndex : integer;
    begin
        if rowIn < 0 or rowIn >= BOARD_H_TOTAL then
            return rowValue;
        end if;

        baseIndex := rowIn * BOARD_W;

        for col in 0 to BOARD_W - 1 loop
            rowValue(col) := boardIn(baseIndex + col);
        end loop;

        return rowValue;
    end function;

    -- write one packed row back into the board
    function set_occ_row(
        boardIn : board_occ_t;
        rowIn   : integer;
        rowData : occ_row_t
    ) return board_occ_t is
        variable temp      : board_occ_t := boardIn;
        variable baseIndex : integer;
    begin
        if rowIn < 0 or rowIn >= BOARD_H_TOTAL then
            return temp;
        end if;

        baseIndex := rowIn * BOARD_W;

        for col in 0 to BOARD_W - 1 loop
            temp(baseIndex + col) := rowData(col);
        end loop;

        return temp;
    end function;

    -- blank one completed row before the flash delay
    function clear_occ_row(boardIn : board_occ_t; rowIn : integer) return board_occ_t is
        variable emptyRow : occ_row_t := (others => '0');
    begin
        return set_occ_row(boardIn, rowIn, emptyRow);
    end function;

    -- full row detector for line clear
    function is_occ_row_full(boardIn : board_occ_t; rowIn : integer) return boolean is
        variable rowValue : occ_row_t;
        variable fullRow  : occ_row_t := (others => '1');
    begin
        rowValue := get_occ_row(boardIn, rowIn);
        return rowValue = fullRow;
    end function;

    -- standard tetris line score before level multiplier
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

    -- keeps a rotated piece inside the board based on filled cells
    -- do not clamp using the whole 4 by 4 box or wall movement breaks
    function clamp_piece_x(
        kindIn : cell_t;
        rotIn  : std_logic_vector(1 downto 0);
        xIn    : integer
    ) return integer is
        variable minX      : integer := 3;
        variable maxX      : integer := 0;
        variable foundCell : boolean := false;
    begin
        -- use the filled blocks, not the full 4 by 4 box
        -- this is what lets a rotated piece slide all the way to the wall
        for py in 0 to 3 loop
            for px in 0 to 3 loop
                if piece_cell(kindIn, rotIn, px, py) = '1' then
                    foundCell := true;

                    if px < minX then
                        minX := px;
                    end if;

                    if px > maxX then
                        maxX := px;
                    end if;
                end if;
            end loop;
        end loop;

        if not foundCell then
            return xIn;

        -- negative activeX is valid here
        -- example: a vertical I has its filled column at local x=2
        -- so activeX=-2 means the visible block is actually at board column 0
        elsif xIn + minX < 0 then
            return -minX;

        elsif xIn + maxX >= BOARD_W then
            return BOARD_W - 1 - maxX;

        else
            return xIn;
        end if;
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
    -- active_x is signed 5 bit now. No port change needed,
    -- but the renderer must read it as signed so left-wall rotations show right.
    active_x       <= std_logic_vector(to_signed(activeXReg, 5));
    active_y       <= std_logic_vector(to_unsigned(activeYReg, 5));

    -- main synchronous process
    -- one clocked process owns all game state
    process(clk)
        variable rowIsFull          : boolean;
        variable bx                 : integer;
        variable by                 : integer;
        variable nextScore          : integer;
        variable nextLines          : integer;
        variable nextLevel          : integer;
        variable nextLineRemainder  : integer;
        variable tryRotation        : std_logic_vector(1 downto 0);
        variable finalScore         : integer;
        variable hitNow             : boolean;
        variable filledCell         : std_logic;
        variable tempBoard          : board_occ_t;
        variable newClearedRows     : integer;
        variable addValue           : integer;
    begin
        if rising_edge(clk) then
            consume_piece <= '0';

            -- full reset back to title screen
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
                linesReg       <= 0;
                levelReg       <= 0;
                linesToNextReg <= 0;
                gameOverCount  <= 0;
                clearFlashCountReg <= 0;
                scoreAddReg        <= 0;
                scoreBaseReg       <= 0;
                scoreRepeatReg     <= 0;

                tickGameReg    <= '0';
                menuLeftReg    <= '0';
                menuRightReg   <= '0';
                menuSelectReg  <= '0';
                moveLeftReg    <= '0';
                moveRightReg   <= '0';
                rotateCwReg    <= '0';
                softDropReg    <= '0';
                hardDropReg    <= '0';
                holdSwapReg    <= '0';
                pauseToggleReg <= '0';

                tickGamePendingReg    <= '0';
                menuLeftPendingReg    <= '0';
                menuRightPendingReg   <= '0';
                menuSelectPendingReg  <= '0';
                moveLeftPendingReg    <= '0';
                moveRightPendingReg   <= '0';
                rotateCwPendingReg    <= '0';
                softDropPendingReg    <= '0';
                hardDropPendingReg    <= '0';
                holdSwapPendingReg    <= '0';
                pauseTogglePendingReg <= '0';

                lockPieceReg     <= PIECE_NONE;
                lockRotationReg  <= "00";
                lockXReg         <= 3;
                lockYReg         <= 0;
                lockIndexReg     <= 0;
                lockBitReg       <= 0;
                lockFilledReg    <= '0';
                hardDropYReg     <= 0;
                hardDropBonusReg <= 0;

                checkModeReg     <= CHK_SPAWN;
                checkKindReg     <= PIECE_NONE;
                checkRotationReg <= "00";
                checkXReg        <= 3;
                checkYReg        <= 0;
                checkIndexReg    <= 0;
                checkHitReg      <= '0';
                checkLockReg     <= '0';
                checkDownReg     <= '0';
                checkSoftReg     <= '0';

                rowScanReg      <= 0;
                rowWriteReg     <= 0;
                colCopyReg      <= 0;
                clearedRowsReg  <= 0;

            else
                tickGameReg    <= tick_game;
                menuLeftReg    <= menu_left;
                menuRightReg   <= menu_right;
                menuSelectReg  <= menu_select;
                moveLeftReg    <= move_left;
                moveRightReg   <= move_right;
                rotateCwReg    <= rotate_cw;
                softDropReg    <= soft_drop;
                hardDropReg    <= hard_drop;
                holdSwapReg    <= hold_swap;
                pauseToggleReg <= pause_toggle;

                if tick_game = '1' then
                    tickGamePendingReg <= '1';
                end if;

                if menu_left = '1' then
                    menuLeftPendingReg <= '1';
                end if;

                if menu_right = '1' then
                    menuRightPendingReg <= '1';
                end if;

                if menu_select = '1' then
                    menuSelectPendingReg <= '1';
                end if;

                if move_left = '1' then
                    moveLeftPendingReg <= '1';
                end if;

                if move_right = '1' then
                    moveRightPendingReg <= '1';
                end if;

                if rotate_cw = '1' then
                    rotateCwPendingReg <= '1';
                end if;

                if soft_drop = '1' then
                    softDropPendingReg <= '1';
                end if;

                if hard_drop = '1' then
                    hardDropPendingReg <= '1';
                end if;

                if hold_swap = '1' then
                    holdSwapPendingReg <= '1';
                end if;

                if pause_toggle = '1' then
                    pauseTogglePendingReg <= '1';
                end if;

                -- main phase switch
                -- each phase only handles one small part of the game
                case gamePhaseReg is
                    -- title screen waits for the start pulse
                    when PH_TITLE =>
                        stateCodeReg <= ST_TITLE;

                        tickGamePendingReg    <= '0';
                        moveLeftPendingReg    <= '0';
                        moveRightPendingReg   <= '0';
                        rotateCwPendingReg    <= '0';
                        softDropPendingReg    <= '0';
                        hardDropPendingReg    <= '0';
                        holdSwapPendingReg    <= '0';
                        pauseTogglePendingReg <= '0';

                        if menuLeftPendingReg = '1' or menuRightPendingReg = '1' then
                            menuLeftPendingReg  <= '0';
                            menuRightPendingReg <= '0';
                            menuChoiceReg <= not menuChoiceReg;

                        elsif menuSelectPendingReg = '1' then
                            menuSelectPendingReg <= '0';

                            if menuChoiceReg = MENU_START then
                                boardReg       <= clear_occ_board;
                                lockBoardReg   <= clear_occ_board;
                                clearBoardReg  <= clear_occ_board;
                                rowKeepReg     <= (others => '0');

                                activePieceReg    <= PIECE_NONE;
                                activeRotationReg <= "00";
                                activeXReg        <= 3;
                                activeYReg        <= 0;

                                heldPieceReg  <= PIECE_NONE;
                                holdUsedReg   <= '0';

                                scoreReg       <= 0;
                                linesReg       <= 0;
                                levelReg       <= 0;
                                linesToNextReg <= 0;
                                clearFlashCountReg <= 0;
                                scoreAddReg        <= 0;
                                scoreBaseReg       <= 0;
                                scoreRepeatReg     <= 0;

                                stateCodeReg <= ST_SPAWN;
                                gamePhaseReg <= PH_SPAWN;
                            else
                                menuChoiceReg <= MENU_START;
                            end if;
                        end if;

                    -- request a spawn check for the current queue piece
                    when PH_SPAWN =>
                        stateCodeReg      <= ST_SPAWN;
                        activePieceReg    <= queue_current;
                        activeRotationReg <= "00";
                        activeXReg        <= 3;
                        activeYReg        <= 0;
                        holdUsedReg       <= '0';
                        consume_piece     <= '1';

                        checkModeReg     <= CHK_SPAWN;
                        checkKindReg     <= queue_current;
                        checkRotationReg <= "00";
                        checkXReg        <= 3;
                        checkYReg        <= 0;
                        checkIndexReg    <= 0;
                        checkHitReg      <= '0';
                        checkLockReg     <= '0';
                        checkDownReg     <= '0';
                        checkSoftReg     <= '0';
                        gamePhaseReg     <= PH_CHECK_RUN;

                    -- normal gameplay
                    -- consume one pending action at a time
                    when PH_PLAY =>
                        stateCodeReg <= ST_PLAY;

                        if holdSwapPendingReg = '1' and holdUsedReg = '1' then
                            holdSwapPendingReg <= '0';
                        end if;

                        if pauseTogglePendingReg = '1' then
                            -- btn3 also makes menu_select for the title screen
                            -- clear both here or pause will enter and exit right away
                            pauseTogglePendingReg <= '0';
                            menuSelectPendingReg  <= '0';
                            stateCodeReg <= ST_PAUSE;
                            gamePhaseReg <= PH_PAUSE;

                        elsif holdSwapPendingReg = '1' and holdUsedReg = '0' then
                            holdSwapPendingReg <= '0';
                            if heldPieceReg = PIECE_NONE then
                                checkModeReg <= CHK_HOLD_EMPTY;
                                checkKindReg <= queue_current;
                            else
                                checkModeReg <= CHK_HOLD_SWAP;
                                checkKindReg <= heldPieceReg;
                            end if;

                            checkRotationReg <= "00";
                            checkXReg        <= 3;
                            checkYReg        <= 0;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '0';
                            checkDownReg     <= '0';
                            checkSoftReg     <= '0';
                            gamePhaseReg     <= PH_CHECK_RUN;

                        elsif hardDropPendingReg = '1' then
                            hardDropPendingReg <= '0';
                            lockPieceReg     <= activePieceReg;
                            lockRotationReg  <= activeRotationReg;
                            lockXReg         <= activeXReg;
                            hardDropYReg     <= activeYReg;
                            hardDropBonusReg <= 0;

                            checkModeReg     <= CHK_HDROP;
                            checkKindReg     <= activePieceReg;
                            checkRotationReg <= activeRotationReg;
                            checkXReg        <= activeXReg;
                            checkYReg        <= activeYReg + 1;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '0';
                            checkDownReg     <= '0';
                            checkSoftReg     <= '0';
                            gamePhaseReg     <= PH_CHECK_RUN;

                        elsif rotateCwPendingReg = '1' then
                            rotateCwPendingReg <= '0';
                            tryRotation := std_logic_vector(unsigned(activeRotationReg) + 1);

                            checkModeReg     <= CHK_MOVE;
                            checkKindReg     <= activePieceReg;
                            checkRotationReg <= tryRotation;
                            checkXReg        <= clamp_piece_x(activePieceReg, tryRotation, activeXReg);
                            checkYReg        <= activeYReg;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '0';
                            checkDownReg     <= '0';
                            checkSoftReg     <= '0';
                            gamePhaseReg     <= PH_CHECK_RUN;

                        elsif moveLeftPendingReg = '1' then
                            moveLeftPendingReg <= '0';
                            checkModeReg     <= CHK_MOVE;
                            checkKindReg     <= activePieceReg;
                            checkRotationReg <= activeRotationReg;
                            checkXReg        <= activeXReg - 1;
                            checkYReg        <= activeYReg;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '0';
                            checkDownReg     <= '0';
                            checkSoftReg     <= '0';
                            gamePhaseReg     <= PH_CHECK_RUN;

                        elsif moveRightPendingReg = '1' then
                            moveRightPendingReg <= '0';
                            checkModeReg     <= CHK_MOVE;
                            checkKindReg     <= activePieceReg;
                            checkRotationReg <= activeRotationReg;
                            checkXReg        <= activeXReg + 1;
                            checkYReg        <= activeYReg;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '0';
                            checkDownReg     <= '0';
                            checkSoftReg     <= '0';
                            gamePhaseReg     <= PH_CHECK_RUN;

                        elsif softDropPendingReg = '1' then
                            softDropPendingReg <= '0';
                            checkModeReg     <= CHK_MOVE;
                            checkKindReg     <= activePieceReg;
                            checkRotationReg <= activeRotationReg;
                            checkXReg        <= activeXReg;
                            checkYReg        <= activeYReg + 1;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '0';
                            checkDownReg     <= '1';
                            checkSoftReg     <= '1';
                            gamePhaseReg     <= PH_CHECK_RUN;

                        elsif tickGamePendingReg = '1' then
                            tickGamePendingReg <= '0';
                            checkModeReg     <= CHK_MOVE;
                            checkKindReg     <= activePieceReg;
                            checkRotationReg <= activeRotationReg;
                            checkXReg        <= activeXReg;
                            checkYReg        <= activeYReg + 1;
                            checkIndexReg    <= 0;
                            checkHitReg      <= '0';
                            checkLockReg     <= '1';
                            checkDownReg     <= '1';
                            checkSoftReg     <= '0';
                            gamePhaseReg     <= PH_CHECK_RUN;
                        end if;

                    -- scan one cell of the candidate piece this clock
                    when PH_CHECK_RUN =>
                        stateCodeReg <= ST_PLAY;
                        hitNow := check_cell_collides(
                            boardReg,
                            checkKindReg,
                            checkRotationReg,
                            checkXReg,
                            checkYReg,
                            checkIndexReg
                        );

                        if hitNow then
                            checkHitReg <= '1';
                        end if;

                        if checkIndexReg = 15 then
                            gamePhaseReg <= PH_CHECK_DONE;
                        else
                            checkIndexReg <= checkIndexReg + 1;
                        end if;

                    -- apply the result from the staged collision check
                    when PH_CHECK_DONE =>
                        stateCodeReg <= ST_PLAY;

                        case checkModeReg is
                            when CHK_SPAWN =>
                                if checkHitReg = '1' then
                                    finalScore := scoreReg;
                                    lastScoreReg <= finalScore;

                                    if finalScore > highScoreReg then
                                        highScoreReg <= finalScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateCodeReg  <= ST_GAMEOVR;
                                    gamePhaseReg  <= PH_GAMEOVR;
                                else
                                    stateCodeReg <= ST_PLAY;
                                    gamePhaseReg <= PH_PLAY;
                                end if;

                            when CHK_HOLD_EMPTY =>
                                if checkHitReg = '1' then
                                    finalScore := scoreReg;
                                    lastScoreReg <= finalScore;

                                    if finalScore > highScoreReg then
                                        highScoreReg <= finalScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateCodeReg  <= ST_GAMEOVR;
                                    gamePhaseReg  <= PH_GAMEOVR;
                                else
                                    heldPieceReg      <= activePieceReg;
                                    activePieceReg    <= queue_current;
                                    activeRotationReg <= "00";
                                    activeXReg        <= 3;
                                    activeYReg        <= 0;
                                    holdUsedReg       <= '1';
                                    consume_piece     <= '1';
                                    gamePhaseReg      <= PH_PLAY;
                                end if;

                            when CHK_HOLD_SWAP =>
                                if checkHitReg = '1' then
                                    finalScore := scoreReg;
                                    lastScoreReg <= finalScore;

                                    if finalScore > highScoreReg then
                                        highScoreReg <= finalScore;
                                    end if;

                                    gameOverCount <= 0;
                                    stateCodeReg  <= ST_GAMEOVR;
                                    gamePhaseReg  <= PH_GAMEOVR;
                                else
                                    heldPieceReg      <= activePieceReg;
                                    activePieceReg    <= heldPieceReg;
                                    activeRotationReg <= "00";
                                    activeXReg        <= 3;
                                    activeYReg        <= 0;
                                    holdUsedReg       <= '1';
                                    gamePhaseReg      <= PH_PLAY;
                                end if;

                            when CHK_MOVE =>
                                if checkHitReg = '1' then
                                    if checkLockReg = '1' then
                                        lockPieceReg     <= activePieceReg;
                                        lockRotationReg  <= activeRotationReg;
                                        lockXReg         <= activeXReg;
                                        lockYReg         <= activeYReg;
                                        hardDropBonusReg <= 0;
                                        gamePhaseReg     <= PH_LOCK_INIT;
                                    else
                                        gamePhaseReg <= PH_PLAY;
                                    end if;
                                else
                                    activeRotationReg <= checkRotationReg;
                                    activeXReg        <= checkXReg;

                                    if checkYReg > BOARD_H_TOTAL then
                                        activeYReg <= BOARD_H_TOTAL;
                                    else
                                        activeYReg <= checkYReg;
                                    end if;

                                    if checkDownReg = '1' and checkSoftReg = '1' and scoreReg < 65535 then
                                        scoreReg <= scoreReg + 1;
                                    end if;

                                    gamePhaseReg <= PH_PLAY;
                                end if;

                            when CHK_HDROP =>
                                if checkHitReg = '1' then
                                    lockYReg     <= hardDropYReg;
                                    gamePhaseReg <= PH_LOCK_INIT;
                                else
                                    if hardDropYReg < BOARD_H_TOTAL then
                                        hardDropYReg <= hardDropYReg + 1;
                                    end if;

                                    if hardDropBonusReg <= 65533 then
                                        hardDropBonusReg <= hardDropBonusReg + 2;
                                    else
                                        hardDropBonusReg <= 65535;
                                    end if;

                                    checkYReg     <= hardDropYReg + 2;
                                    checkIndexReg <= 0;
                                    checkHitReg   <= '0';
                                    gamePhaseReg  <= PH_CHECK_RUN;
                                end if;
                        end case;

                    -- start writing the active piece into the lock buffer
                    when PH_LOCK_INIT =>
                        stateCodeReg  <= ST_PLAY;
                        lockBoardReg   <= boardReg;
                        lockIndexReg   <= 0;
                        lockBitReg     <= 0;
                        lockFilledReg  <= '0';
                        gamePhaseReg   <= PH_LOCK_APPLY;

                    -- calculate the next board bit to write
                    -- kept separate from the actual write for timing
                    when PH_LOCK_APPLY =>
                        stateCodeReg <= ST_PLAY;

                        -- first clock figures out which board bit needs the active piece cell
                        -- this keeps the index math away from the actual board write
                        bx := lockXReg + (lockIndexReg mod 4);
                        by := lockYReg + (lockIndexReg / 4);
                        filledCell := piece_cell(lockPieceReg, lockRotationReg, lockIndexReg mod 4, lockIndexReg / 4);

                        if filledCell = '1' and bx >= 0 and bx < BOARD_W and by >= 0 and by < BOARD_H_TOTAL then
                            lockBitReg    <= occ_index(bx, by);
                            lockFilledReg <= '1';
                        else
                            lockBitReg    <= 0;
                            lockFilledReg <= '0';
                        end if;

                        gamePhaseReg <= PH_LOCK_WRITE;

                    -- write the staged cell into lockBoardReg
                    when PH_LOCK_WRITE =>
                        stateCodeReg <= ST_PLAY;

                        -- second clock writes the staged bit
                        -- this is slower but it cuts the lockIndex to lockBoard timing path down
                        if lockFilledReg = '1' then
                            tempBoard := lockBoardReg;
                            tempBoard(lockBitReg) := '1';
                            lockBoardReg <= tempBoard;
                        end if;

                        if lockIndexReg = 15 then
                            rowKeepReg     <= (others => '0');
                            clearedRowsReg <= 0;
                            rowScanReg     <= BOARD_H_TOTAL - 1;
                            gamePhaseReg   <= PH_CLEAR_SCAN;
                        else
                            lockIndexReg <= lockIndexReg + 1;
                            gamePhaseReg <= PH_LOCK_APPLY;
                        end if;

                    -- scan rows from bottom to top and blank completed rows
                    when PH_CLEAR_SCAN =>
                        stateCodeReg <= ST_CLEAR;
                        newClearedRows := clearedRowsReg;

                        -- Check one row per clock. If the row is full, clear only that row
                        -- in the staging board. This avoids rebuilding the full 220-bit
                        -- board from a dynamic occ_index path in one cycle.
                        if is_occ_row_full(lockBoardReg, rowScanReg) then
                            rowKeepReg(rowScanReg) <= '0';

                            if clearedRowsReg < BOARD_H_TOTAL then
                                newClearedRows := clearedRowsReg + 1;
                            end if;

                            lockBoardReg <= clear_occ_row(lockBoardReg, rowScanReg);
                        else
                            rowKeepReg(rowScanReg) <= '1';
                        end if;

                        clearedRowsReg <= newClearedRows;

                        if rowScanReg = 0 then
                            clearBoardReg <= clear_occ_board;
                            rowScanReg    <= BOARD_H_TOTAL - 1;
                            rowWriteReg   <= BOARD_H_TOTAL - 1;
                            colCopyReg    <= 0;

                            if newClearedRows > 0 then
                                clearFlashCountReg <= 0;
                                gamePhaseReg <= PH_CLEAR_FLASH_PREP;
                            else
                                gamePhaseReg <= PH_CLEAR_COPY;
                            end if;
                        else
                            rowScanReg <= rowScanReg - 1;
                        end if;

                    -- show the blank rows before compacting
                    when PH_CLEAR_FLASH_PREP =>
                        stateCodeReg <= ST_CLEAR;

                        -- lockBoardReg already has the cleared rows blanked. Copy it to
                        -- the visible board one clock later instead of driving boardReg
                        -- directly from the dynamic row clear logic.
                        boardReg <= lockBoardReg;
                        clearFlashCountReg <= 0;
                        gamePhaseReg <= PH_CLEAR_FLASH_WAIT;

                    -- half second visual pause so the clear is noticeable
                    when PH_CLEAR_FLASH_WAIT =>
                        stateCodeReg <= ST_CLEAR;

                        if clearFlashCountReg < clearFlashTicks then
                            clearFlashCountReg <= clearFlashCountReg + 1;
                        else
                            clearFlashCountReg <= 0;
                            clearBoardReg <= clear_occ_board;
                            rowScanReg    <= BOARD_H_TOTAL - 1;
                            rowWriteReg   <= BOARD_H_TOTAL - 1;
                            colCopyReg    <= 0;
                            gamePhaseReg  <= PH_CLEAR_COPY;
                        end if;

                    -- compact kept rows downward
                    when PH_CLEAR_COPY =>
                        stateCodeReg <= ST_CLEAR;

                        -- Compact one full row per clock instead of one cell per clock.
                        -- This keeps the row-copy path shallow and removes the old
                        -- dynamic set_occ path that fanned into many board bits.
                        if rowKeepReg(rowScanReg) = '1' then
                            clearBoardReg <= set_occ_row(
                                clearBoardReg,
                                rowWriteReg,
                                get_occ_row(lockBoardReg, rowScanReg)
                            );

                            if rowWriteReg > 0 then
                                rowWriteReg <= rowWriteReg - 1;
                            else
                                rowWriteReg <= 0;
                            end if;
                        end if;

                        if rowScanReg = 0 then
                            gamePhaseReg <= PH_CLEAR_DONE;
                        else
                            rowScanReg <= rowScanReg - 1;
                        end if;

                    -- commit board and prepare score update
                    when PH_CLEAR_DONE =>
                        stateCodeReg <= ST_SPAWN;

                        if clearedRowsReg = 0 then
                            boardReg <= lockBoardReg;
                        else
                            boardReg <= clearBoardReg;
                        end if;

                        activeYReg <= lockYReg;

                        -- Score calculation is split over a few clocks.
                        -- This removes the long clearedRows-to-score path.
                        scoreAddReg    <= hardDropBonusReg;
                        scoreBaseReg   <= line_score(clearedRowsReg);
                        scoreRepeatReg <= levelReg + 1;

                        nextLines := linesReg + clearedRowsReg;

                        if nextLines > 1023 then
                            nextLines := 1023;
                        end if;

                        linesReg <= nextLines;
                        nextLineRemainder := linesToNextReg + clearedRowsReg;
                        nextLevel := levelReg;

                        if levelReg < 15 then
                            if nextLineRemainder >= 10 then
                                nextLevel := levelReg + 1;
                                linesToNextReg <= nextLineRemainder - 10;
                            else
                                linesToNextReg <= nextLineRemainder;
                            end if;
                        else
                            nextLevel := 15;

                            if nextLineRemainder > 9 then
                                linesToNextReg <= 9;
                            else
                                linesToNextReg <= nextLineRemainder;
                            end if;
                        end if;

                        levelReg     <= nextLevel;
                        gamePhaseReg <= PH_SCORE_ADD;

                    -- add line score over multiple clocks
                    when PH_SCORE_ADD =>
                        stateCodeReg <= ST_SPAWN;

                        if scoreRepeatReg > 0 and scoreBaseReg > 0 then
                            if scoreAddReg <= 65535 - scoreBaseReg then
                                scoreAddReg <= scoreAddReg + scoreBaseReg;
                            else
                                scoreAddReg <= 65535;
                            end if;

                            scoreRepeatReg <= scoreRepeatReg - 1;
                        else
                            gamePhaseReg <= PH_SCORE_DONE;
                        end if;

                    -- finish scoring and spawn next piece
                    when PH_SCORE_DONE =>
                        stateCodeReg <= ST_SPAWN;
                        addValue := scoreAddReg;

                        if scoreReg > 65535 - addValue then
                            scoreReg <= 65535;
                        else
                            scoreReg <= scoreReg + addValue;
                        end if;

                        gamePhaseReg <= PH_SPAWN;

                    -- pause screen
                    -- clear gameplay controls so pause does not instantly undo itself
                    when PH_PAUSE =>
                        stateCodeReg <= ST_PAUSE;

                        tickGamePendingReg  <= '0';
                        moveLeftPendingReg  <= '0';
                        moveRightPendingReg <= '0';
                        rotateCwPendingReg  <= '0';
                        softDropPendingReg  <= '0';
                        hardDropPendingReg  <= '0';
                        holdSwapPendingReg  <= '0';

                        if pauseTogglePendingReg = '1' or menuSelectPendingReg = '1' then
                            pauseTogglePendingReg <= '0';
                            menuSelectPendingReg  <= '0';
                            stateCodeReg <= ST_PLAY;
                            gamePhaseReg <= PH_PLAY;
                        elsif menuLeftPendingReg = '1' or menuRightPendingReg = '1' then
                            menuLeftPendingReg  <= '0';
                            menuRightPendingReg <= '0';
                            menuChoiceReg <= not menuChoiceReg;
                        end if;

                    -- game over screen timeout before returning to title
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
