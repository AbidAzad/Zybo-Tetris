-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue Apr 28 00:19:04 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_core_0_1/tetris_game_tetris_core_0_1_stub.vhdl}
-- Design      : tetris_game_tetris_core_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tetris_game_tetris_core_0_1 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    tick_game : in STD_LOGIC;
    menu_left : in STD_LOGIC;
    menu_right : in STD_LOGIC;
    menu_select : in STD_LOGIC;
    move_left : in STD_LOGIC;
    move_right : in STD_LOGIC;
    rotate_cw : in STD_LOGIC;
    soft_drop : in STD_LOGIC;
    hard_drop : in STD_LOGIC;
    hold_swap : in STD_LOGIC;
    pause_toggle : in STD_LOGIC;
    queue_current : in STD_LOGIC_VECTOR ( 2 downto 0 );
    queue_next1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    queue_next2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    queue_next3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    consume_piece : out STD_LOGIC;
    board_out : out STD_LOGIC_VECTOR ( 219 downto 0 );
    active_kind : out STD_LOGIC_VECTOR ( 2 downto 0 );
    active_rot : out STD_LOGIC_VECTOR ( 1 downto 0 );
    active_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    active_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    hold_kind : out STD_LOGIC_VECTOR ( 2 downto 0 );
    hold_used : out STD_LOGIC;
    state_code : out STD_LOGIC_VECTOR ( 2 downto 0 );
    menu_sel_out : out STD_LOGIC;
    score_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    last_score_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    high_score_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    lines_out : out STD_LOGIC_VECTOR ( 9 downto 0 );
    level_out : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_core_0_1 : entity is "tetris_game_tetris_core_0_1,tetris_core,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of tetris_game_tetris_core_0_1 : entity is "tetris_game_tetris_core_0_1,tetris_core,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_core,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,gameOverSeconds=3}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_core_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_core_0_1 : entity is "module_ref";
end tetris_game_tetris_core_0_1;

architecture stub of tetris_game_tetris_core_0_1 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,tick_game,menu_left,menu_right,menu_select,move_left,move_right,rotate_cw,soft_drop,hard_drop,hold_swap,pause_toggle,queue_current[2:0],queue_next1[2:0],queue_next2[2:0],queue_next3[2:0],consume_piece,board_out[219:0],active_kind[2:0],active_rot[1:0],active_x[4:0],active_y[4:0],hold_kind[2:0],hold_used,state_code[2:0],menu_sel_out,score_out[15:0],last_score_out[15:0],high_score_out[15:0],lines_out[9:0],level_out[3:0]";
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
  attribute x_core_info of stub : architecture is "tetris_core,Vivado 2025.2";
begin
end;
