library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- button cleaner for the board inputs
-- samples the button and only changes output after it is stable

entity debounce is
    port(
        clk  : in  std_logic;
        btn  : in  std_logic;
        dbnc : out std_logic
    );
end debounce;

architecture Behavioral of debounce is

    -- Button must stay high for the debounce window before dbnc pulses

    constant inputFrequencyHz : integer := 125000000; -- expected: 125000000
    constant debounceTimeMs   : integer := 20;        -- expected: 20

    -- expected 125000000/1000*20 = 2500000
    constant stableTicks : integer := (inputFrequencyHz / 1000) * debounceTimeMs;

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

    -- expected log2_ceil2500000 = 22
    constant countBits : integer := log2_ceil(stableTicks);

    -- button samples and stable output state
    signal buttonSync : std_logic_vector(1 downto 0) := (others => '0');
    signal stableCount     : unsigned(countBits-1 downto 0) := (others => '0');

    -- expected 2500000 - 1 = 2499999
    constant stableCountMax : unsigned(countBits-1 downto 0) :=
        to_unsigned(stableTicks - 1, countBits);

begin
    dbnc <= '1' when stableCount = stableCountMax else '0';

    -- update output after enough matching samples
    process(clk)
    begin
        if rising_edge(clk) then
            buttonSync(0) <= btn;
            buttonSync(1) <= buttonSync(0);

            if buttonSync(1) = '1' then
                if stableCount < stableCountMax then
                    stableCount <= stableCount + 1;
                end if;
            else
                stableCount <= (others => '0');
            end if;
        end if;
    end process;

end Behavioral;
