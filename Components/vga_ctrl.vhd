library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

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

    -- 640x480 @ 60 Hz timing
    signal hcountSig : unsigned(9 downto 0) := (others => '0');
    signal vcountSig : unsigned(9 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                if hcountSig = to_unsigned(799, 10) then
                    hcountSig <= (others => '0');

                    if vcountSig = to_unsigned(524, 10) then
                        vcountSig <= (others => '0');
                    else
                        vcountSig <= vcountSig + 1;
                    end if;
                else
                    hcountSig <= hcountSig + 1;
                end if;
            end if;
        end if;
    end process;

    hcount <= std_logic_vector(hcountSig);
    vcount <= std_logic_vector(vcountSig);

    -- Active video region
    vid <= '1' when (hcountSig < to_unsigned(640, 10) and vcountSig < to_unsigned(480, 10)) else '0';

    -- Sync pulses are active low
    hs <= '0' when (hcountSig >= to_unsigned(656, 10) and hcountSig < to_unsigned(752, 10)) else '1';
    vs <= '0' when (vcountSig >= to_unsigned(490, 10) and vcountSig < to_unsigned(492, 10)) else '1';

end Behavioral;
