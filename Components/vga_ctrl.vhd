library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- vga timing generator
-- counters only advance when en is high
-- outputs active video plus sync pulses

entity vga_ctrl is
    Port(
        clk             : in  std_logic;
        en              : in  std_logic;
        hcount          : out std_logic_vector(9 downto 0);
        vcount          : out std_logic_vector(9 downto 0);
        vid             : out std_logic;
        hs              : out std_logic;
        vs              : out std_logic
    );
end vga_ctrl;

architecture Behavioral of vga_ctrl is

    -- 640x480 @ 60 Hz timing counters The counters advance only when en = 1
    signal hCounter : unsigned(9 downto 0) := (others => '0');
    signal vCounter : unsigned(9 downto 0) := (others => '0');

begin

    -- update counters only when pixel enable is high
    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                if hCounter = to_unsigned(799, 10) then
                    hCounter <= (others => '0');

                    if vCounter = to_unsigned(524, 10) then
                        vCounter <= (others => '0');
                    else
                        vCounter <= vCounter + 1;
                    end if;
                else
                    hCounter <= hCounter + 1;
                end if;
            end if;
        end if;
    end process;

    hcount <= std_logic_vector(hCounter);
    vcount <= std_logic_vector(vCounter);

    -- Active video region
    -- active video is high inside the visible area
    vid <= '1' when (hCounter < to_unsigned(640, 10) and vCounter < to_unsigned(480, 10)) else '0';

    -- Sync pulses are active low
    -- sync pulses are active low for vga
    hs <= '0' when (hCounter >= to_unsigned(656, 10) and hCounter < to_unsigned(751, 10)) else '1';
    -- vertical sync is active low
    vs <= '0' when (vCounter >= to_unsigned(490, 10) and vCounter < to_unsigned(491, 10)) else '1';

end Behavioral;
