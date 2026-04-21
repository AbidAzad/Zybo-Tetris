library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debounce is
    port(
        clk  : in  std_logic;
        btn  : in  std_logic;
        dbnc : out std_logic
    );
end debounce;

architecture Behavioral of debounce is

    constant inputFrequencyHz : integer := 125000000; -- expected: 125000000
    constant debounceTimeMs   : integer := 20;        -- expected: 20

    -- expected: (125000000/1000)*20 = 2500000
    constant ticksNeeded : integer := (inputFrequencyHz / 1000) * debounceTimeMs;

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

    -- expected: log2_ceil(2500000) = 22
    constant bitsNeeded : integer := log2_ceil(ticksNeeded);

    signal sampleBtn : std_logic_vector(1 downto 0) := (others => '0');
    signal count     : unsigned(bitsNeeded-1 downto 0) := (others => '0');

    -- expected: 2500000 - 1 = 2499999
    constant maxCount : unsigned(bitsNeeded-1 downto 0) :=
        to_unsigned(ticksNeeded - 1, bitsNeeded);

begin
    dbnc <= '1' when count = maxCount else '0';

    process(clk)
    begin
        if rising_edge(clk) then
            sampleBtn(0) <= btn;
            sampleBtn(1) <= sampleBtn(0);

            if sampleBtn(1) = '1' then
                if count < maxCount then
                    count <= count + 1;
                end if;
            else
                count <= (others => '0');
            end if;
        end if;
    end process;

end Behavioral;
