library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- clock divider used as a one cycle enable source
-- this does not create a second clock net
-- vga_ctrl uses this pulse on its en input

entity clock_div is
    generic (
        inputFrequencyHz  : integer := 125000000; -- expected: 125000000
        outputFrequencyHz : integer := 2          -- expected: 2
    );
    port (
        clock   : in  std_logic;
        clk_div : out std_logic
    );
end clock_div;

architecture behavior of clock_div is

    -- Number of input clocks between enable pulses
    constant ticksPerPulse : integer := inputFrequencyHz / outputFrequencyHz;

    -- returns countBits so 2^countBits >= n
    -- gets enough counter bits for max count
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

    -- Counter width for the selected output rate
    constant countBits : integer := log2_ceil(ticksPerPulse);

    signal counter : unsigned(countBits-1 downto 0) := (others => '0');
    signal enablePulse : std_logic := '0';

    -- Last counter value before the next pulse
    constant terminalCount : unsigned(countBits-1 downto 0) :=
        to_unsigned(ticksPerPulse - 1, countBits);

begin
    clk_div <= enablePulse;

    -- pulse is high for one input clock
    process(clock)
    begin
        if rising_edge(clock) then
            enablePulse <= '0'; -- default low

            if counter < terminalCount then
                counter <= counter + 1;       -- keep counting
            else
                counter <= (others => '0'); -- restart
                enablePulse <= '1';             -- 1 clock wide
            end if;
        end if;
    end process;

end behavior;
