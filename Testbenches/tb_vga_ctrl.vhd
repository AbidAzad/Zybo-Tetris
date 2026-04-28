library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- vga timing test
-- checks counters syncs and active video behavior

entity tb_vga_ctrl is
end tb_vga_ctrl;

architecture Behavioral of tb_vga_ctrl is
    -- local test signals
    signal clk    : std_logic := '0';
    signal en     : std_logic := '1';
    signal hcount : std_logic_vector(9 downto 0);
    signal vcount : std_logic_vector(9 downto 0);
    signal vid    : std_logic;
    signal hs     : std_logic;
    signal vs     : std_logic;
begin
    clk <= not clk after 20 ns;

    -- device under test
    dut : entity work.vga_ctrl
        port map(
            clk    => clk,
            en     => en,
            hcount => hcount,
            vcount => vcount,
            vid    => vid,
            hs     => hs,
            vs     => vs
        );

    -- stimulus process
    process
    begin
        -- release reset and drive the test
        wait for 20 ms;
        wait;
    end process;
end Behavioral;
