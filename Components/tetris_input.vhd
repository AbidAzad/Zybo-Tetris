library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- maps the four zybo buttons into game actions
-- same buttons are reused for menu and gameplay
-- btn3 uses short press for hard drop and long press for pause

entity tetris_input is
    generic(
        clockFrequencyHz : integer := 125000000;
        longPressMs      : integer := 250;
        bypassDebounce   : boolean := false
    );
    port(
        clk             : in  std_logic;
        rst             : in  std_logic;
        btn0_raw        : in  std_logic;
        btn1_raw        : in  std_logic;
        btn2_raw        : in  std_logic;
        btn3_raw        : in  std_logic;
        menu_left       : out std_logic;
        menu_right      : out std_logic;
        menu_select     : out std_logic;
        rotate_cw       : out std_logic;
        soft_drop       : out std_logic;
        hard_drop       : out std_logic;
        hold_swap       : out std_logic;
        pause_toggle    : out std_logic
    );
end tetris_input;

architecture Behavioral of tetris_input is
    -- Converts four Zybo buttons into menu and gameplay pulses
    -- debounce block from earlier lab
    component debounce is
        port(
            clk  : in  std_logic;
            btn  : in  std_logic;
            dbnc : out std_logic
        );
    end component;

    -- chooses counter width for long press timing
    function log2_ceil(n : integer) return integer is
        variable bits  : integer := 0;
        variable value : integer := 1;
    begin
        while value < n loop
            value := value * 2;
            bits  := bits + 1;
        end loop;
        return bits;
    end function;

    constant longPressCountMax : integer := (clockFrequencyHz / 1000) * longPressMs;
    constant holdCountBits      : integer := log2_ceil(longPressCountMax + 1);

    signal btn0Clean, btn1Clean, btn2Clean, btn3Clean : std_logic := '0';
    signal btn0Prev, btn1Prev, btn2Prev, btn3Prev : std_logic := '0';
    signal btn3LongPressSent : std_logic := '0';
    signal btn3HoldCount     : unsigned(holdCountBits-1 downto 0) := (others => '0');
begin
    -- normal hardware path uses debounce
    use_debounce_gen : if not bypassDebounce generate
        db0 : debounce port map(clk => clk, btn => btn0_raw, dbnc => btn0Clean);
        db1 : debounce port map(clk => clk, btn => btn1_raw, dbnc => btn1Clean);
        db2 : debounce port map(clk => clk, btn => btn2_raw, dbnc => btn2Clean);
        db3 : debounce port map(clk => clk, btn => btn3_raw, dbnc => btn3Clean);
    end generate;

    -- testbench path can bypass debounce
    bypass_debounce_gen : if bypassDebounce generate
        btn0Clean <= btn0_raw;
        btn1Clean <= btn1_raw;
        btn2Clean <= btn2_raw;
        btn3Clean <= btn3_raw;
    end generate;

    -- create one clock pulses for each button action
    process(clk)
    begin
        if rising_edge(clk) then
            menu_left    <= '0';
            menu_right   <= '0';
            menu_select  <= '0';
            rotate_cw    <= '0';
            soft_drop    <= '0';
            hard_drop    <= '0';
            hold_swap    <= '0';
            pause_toggle <= '0';

            if rst = '1' then
                btn0Prev <= '0';
                btn1Prev <= '0';
                btn2Prev <= '0';
                btn3Prev <= '0';
                btn3HoldCount <= (others => '0');
                btn3LongPressSent <= '0';
            else
                -- btn0 menu left / rotate
                if btn0Clean = '1' and btn0Prev = '0' then
                    menu_left <= '1';
                    rotate_cw <= '1';
                end if;

                -- btn1 menu right / soft drop
                if btn1Clean = '1' and btn1Prev = '0' then
                    menu_right <= '1';
                    soft_drop  <= '1';
                end if;

                -- btn2 menu select / hold
                if btn2Clean = '1' and btn2Prev = '0' then
                    menu_select <= '1';
                    hold_swap   <= '1';
                end if;

                -- btn3 short press hard drop long press pause
                if btn3Clean = '1' then
                    if btn3HoldCount < to_unsigned(longPressCountMax, holdCountBits) then
                        btn3HoldCount <= btn3HoldCount + 1;
                    elsif btn3LongPressSent = '0' then
                        pause_toggle <= '1';
                        btn3LongPressSent <= '1';
                    end if;
                else
                    if btn3Prev = '1' and btn3LongPressSent = '0' then
                        hard_drop <= '1';
                    end if;
                    btn3HoldCount <= (others => '0');
                    btn3LongPressSent <= '0';
                end if;

                btn0Prev <= btn0Clean;
                btn1Prev <= btn1Clean;
                btn2Prev <= btn2Clean;
                btn3Prev <= btn3Clean;
            end if;
        end if;
    end process;
end Behavioral;
