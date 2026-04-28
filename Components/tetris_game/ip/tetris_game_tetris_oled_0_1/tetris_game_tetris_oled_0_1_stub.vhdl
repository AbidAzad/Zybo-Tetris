-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue Apr 28 00:21:05 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_oled_0_1/tetris_game_tetris_oled_0_1_stub.vhdl}
-- Design      : tetris_game_tetris_oled_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tetris_game_tetris_oled_0_1 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    hold_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next1_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next2_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next3_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    state_code : in STD_LOGIC_VECTOR ( 2 downto 0 );
    menu_sel : in STD_LOGIC;
    score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    last_score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    high_score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    lines_in : in STD_LOGIC_VECTOR ( 9 downto 0 );
    level_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    oled_cs : out STD_LOGIC;
    oled_sdin : out STD_LOGIC;
    oled_sclk : out STD_LOGIC;
    oled_dc : out STD_LOGIC;
    oled_res : out STD_LOGIC;
    oled_vbatc : out STD_LOGIC;
    oled_vddc : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_oled_0_1 : entity is "tetris_game_tetris_oled_0_1,tetris_oled,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of tetris_game_tetris_oled_0_1 : entity is "tetris_game_tetris_oled_0_1,tetris_oled,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_oled,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,refreshHz=20,spiHalfPeriod=7}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_oled_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_oled_0_1 : entity is "module_ref";
end tetris_game_tetris_oled_0_1;

architecture stub of tetris_game_tetris_oled_0_1 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,hold_kind[2:0],next1_kind[2:0],next2_kind[2:0],next3_kind[2:0],state_code[2:0],menu_sel,score_in[15:0],last_score_in[15:0],high_score_in[15:0],lines_in[9:0],level_in[3:0],oled_cs,oled_sdin,oled_sclk,oled_dc,oled_res,oled_vbatc,oled_vddc";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "tetris_oled,Vivado 2025.2";
begin
end;
