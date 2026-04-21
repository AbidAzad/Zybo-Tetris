library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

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
    component debounce is
        port(
            clk  : in  std_logic;
            btn  : in  std_logic;
            dbnc : out std_logic
        );
    end component;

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

    constant longPressTicks : integer := (clockFrequencyHz / 1000) * longPressMs;
    constant countBits      : integer := log2_ceil(longPressTicks + 1);

    signal btn0_db, btn1_db, btn2_db, btn3_db : std_logic := '0';
    signal btn0_prev, btn1_prev, btn2_prev, btn3_prev : std_logic := '0';
    signal btn3LongFired : std_logic := '0';
    signal btn3Count     : unsigned(countBits-1 downto 0) := (others => '0');
begin
    use_debounce_gen : if not bypassDebounce generate
        db0 : debounce port map(clk => clk, btn => btn0_raw, dbnc => btn0_db);
        db1 : debounce port map(clk => clk, btn => btn1_raw, dbnc => btn1_db);
        db2 : debounce port map(clk => clk, btn => btn2_raw, dbnc => btn2_db);
        db3 : debounce port map(clk => clk, btn => btn3_raw, dbnc => btn3_db);
    end generate;

    bypass_debounce_gen : if bypassDebounce generate
        btn0_db <= btn0_raw;
        btn1_db <= btn1_raw;
        btn2_db <= btn2_raw;
        btn3_db <= btn3_raw;
    end generate;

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
                btn0_prev <= '0';
                btn1_prev <= '0';
                btn2_prev <= '0';
                btn3_prev <= '0';
                btn3Count <= (others => '0');
                btn3LongFired <= '0';
            else
                if btn0_db = '1' and btn0_prev = '0' then
                    menu_left <= '1';
                    rotate_cw <= '1';
                end if;

                if btn1_db = '1' and btn1_prev = '0' then
                    menu_right <= '1';
                    soft_drop  <= '1';
                end if;

                if btn2_db = '1' and btn2_prev = '0' then
                    menu_select <= '1';
                    hold_swap   <= '1';
                end if;

                if btn3_db = '1' then
                    if btn3Count < to_unsigned(longPressTicks, countBits) then
                        btn3Count <= btn3Count + 1;
                    elsif btn3LongFired = '0' then
                        pause_toggle <= '1';
                        btn3LongFired <= '1';
                    end if;
                else
                    if btn3_prev = '1' and btn3LongFired = '0' then
                        hard_drop <= '1';
                    end if;
                    btn3Count <= (others => '0');
                    btn3LongFired <= '0';
                end if;

                btn0_prev <= btn0_db;
                btn1_prev <= btn1_db;
                btn2_prev <= btn2_db;
                btn3_prev <= btn3_db;
            end if;
        end if;
    end process;
end Behavioral;
