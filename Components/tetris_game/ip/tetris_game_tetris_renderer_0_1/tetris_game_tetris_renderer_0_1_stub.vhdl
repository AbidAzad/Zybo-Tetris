-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue Apr 28 00:18:49 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_renderer_0_1/tetris_game_tetris_renderer_0_1_stub.vhdl}
-- Design      : tetris_game_tetris_renderer_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tetris_game_tetris_renderer_0_1 is
  Port ( 
    vid : in STD_LOGIC;
    hcount : in STD_LOGIC_VECTOR ( 9 downto 0 );
    vcount : in STD_LOGIC_VECTOR ( 9 downto 0 );
    board_in : in STD_LOGIC_VECTOR ( 219 downto 0 );
    active_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    active_rot : in STD_LOGIC_VECTOR ( 1 downto 0 );
    active_x : in STD_LOGIC_VECTOR ( 4 downto 0 );
    active_y : in STD_LOGIC_VECTOR ( 4 downto 0 );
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
    red : out STD_LOGIC_VECTOR ( 4 downto 0 );
    green : out STD_LOGIC_VECTOR ( 5 downto 0 );
    blue : out STD_LOGIC_VECTOR ( 4 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_renderer_0_1 : entity is "tetris_game_tetris_renderer_0_1,tetris_renderer,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of tetris_game_tetris_renderer_0_1 : entity is "tetris_game_tetris_renderer_0_1,tetris_renderer,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_renderer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_renderer_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_renderer_0_1 : entity is "module_ref";
end tetris_game_tetris_renderer_0_1;

architecture stub of tetris_game_tetris_renderer_0_1 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "vid,hcount[9:0],vcount[9:0],board_in[219:0],active_kind[2:0],active_rot[1:0],active_x[4:0],active_y[4:0],hold_kind[2:0],next1_kind[2:0],next2_kind[2:0],next3_kind[2:0],state_code[2:0],menu_sel,score_in[15:0],last_score_in[15:0],high_score_in[15:0],lines_in[9:0],level_in[3:0],red[4:0],green[5:0],blue[4:0]";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "tetris_renderer,Vivado 2025.2";
begin
end;
