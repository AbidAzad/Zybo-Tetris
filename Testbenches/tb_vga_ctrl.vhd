library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_vga_ctrl is
end tb_vga_ctrl;

architecture Behavioral of tb_vga_ctrl is
    signal clk    : std_logic := '0';
    signal en     : std_logic := '1';
    signal hcount : std_logic_vector(9 downto 0);
    signal vcount : std_logic_vector(9 downto 0);
    signal vid    : std_logic;
    signal hs     : std_logic;
    signal vs     : std_logic;
begin
    clk <= not clk after 20 ns;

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

    process
    begin
        wait for 20 ms;
        wait;
    end process;
end Behavioral;
