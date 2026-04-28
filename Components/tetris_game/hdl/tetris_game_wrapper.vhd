--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
--Date        : Tue Apr 28 00:17:21 2026
--Host        : Abid-PC running 64-bit major release  (build 9200)
--Command     : generate_target tetris_game_wrapper.bd
--Design      : tetris_game_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_wrapper is
  port (
    btn0 : in STD_LOGIC;
    btn1 : in STD_LOGIC;
    btn2 : in STD_LOGIC;
    btn3 : in STD_LOGIC;
    clk : in STD_LOGIC;
    jstk_cs : out STD_LOGIC;
    jstk_miso : in STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    oled_cs : out STD_LOGIC;
    oled_dc : out STD_LOGIC;
    oled_res : out STD_LOGIC;
    oled_sclk : out STD_LOGIC;
    oled_sdin : out STD_LOGIC;
    oled_vbatc : out STD_LOGIC;
    oled_vddc : out STD_LOGIC;
    swRst : in STD_LOGIC;
    vga_blue : out STD_LOGIC_VECTOR ( 4 downto 0 );
    vga_green : out STD_LOGIC_VECTOR ( 5 downto 0 );
    vga_hs : out STD_LOGIC;
    vga_red : out STD_LOGIC_VECTOR ( 4 downto 0 );
    vga_vs : out STD_LOGIC
  );
end tetris_game_wrapper;

architecture STRUCTURE of tetris_game_wrapper is
  component tetris_game is
  port (
    clk : in STD_LOGIC;
    swRst : in STD_LOGIC;
    btn0 : in STD_LOGIC;
    btn1 : in STD_LOGIC;
    btn2 : in STD_LOGIC;
    btn3 : in STD_LOGIC;
    jstk_miso : in STD_LOGIC;
    jstk_cs : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    oled_cs : out STD_LOGIC;
    oled_sdin : out STD_LOGIC;
    oled_sclk : out STD_LOGIC;
    oled_dc : out STD_LOGIC;
    oled_res : out STD_LOGIC;
    oled_vbatc : out STD_LOGIC;
    oled_vddc : out STD_LOGIC;
    vga_green : out STD_LOGIC_VECTOR ( 5 downto 0 );
    vga_vs : out STD_LOGIC;
    vga_hs : out STD_LOGIC;
    vga_red : out STD_LOGIC_VECTOR ( 4 downto 0 );
    vga_blue : out STD_LOGIC_VECTOR ( 4 downto 0 )
  );
  end component tetris_game;
begin
tetris_game_i: component tetris_game
     port map (
      btn0 => btn0,
      btn1 => btn1,
      btn2 => btn2,
      btn3 => btn3,
      clk => clk,
      jstk_cs => jstk_cs,
      jstk_miso => jstk_miso,
      jstk_mosi => jstk_mosi,
      jstk_sclk => jstk_sclk,
      oled_cs => oled_cs,
      oled_dc => oled_dc,
      oled_res => oled_res,
      oled_sclk => oled_sclk,
      oled_sdin => oled_sdin,
      oled_vbatc => oled_vbatc,
      oled_vddc => oled_vddc,
      swRst => swRst,
      vga_blue(4 downto 0) => vga_blue(4 downto 0),
      vga_green(5 downto 0) => vga_green(5 downto 0),
      vga_hs => vga_hs,
      vga_red(4 downto 0) => vga_red(4 downto 0),
      vga_vs => vga_vs
    );
end STRUCTURE;
