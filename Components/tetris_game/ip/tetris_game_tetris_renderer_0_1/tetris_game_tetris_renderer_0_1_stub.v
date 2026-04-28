// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:18:49 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_renderer_0_1/tetris_game_tetris_renderer_0_1_stub.v}
// Design      : tetris_game_tetris_renderer_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "tetris_game_tetris_renderer_0_1,tetris_renderer,{}" *) (* core_generation_info = "tetris_game_tetris_renderer_0_1,tetris_renderer,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_renderer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "tetris_renderer,Vivado 2025.2" *) 
module tetris_game_tetris_renderer_0_1(vid, hcount, vcount, board_in, active_kind, 
  active_rot, active_x, active_y, hold_kind, next1_kind, next2_kind, next3_kind, state_code, 
  menu_sel, score_in, last_score_in, high_score_in, lines_in, level_in, red, green, blue)
/* synthesis syn_black_box black_box_pad_pin="vid,hcount[9:0],vcount[9:0],board_in[219:0],active_kind[2:0],active_rot[1:0],active_x[4:0],active_y[4:0],hold_kind[2:0],next1_kind[2:0],next2_kind[2:0],next3_kind[2:0],state_code[2:0],menu_sel,score_in[15:0],last_score_in[15:0],high_score_in[15:0],lines_in[9:0],level_in[3:0],red[4:0],green[5:0],blue[4:0]" */;
  input vid;
  input [9:0]hcount;
  input [9:0]vcount;
  input [219:0]board_in;
  input [2:0]active_kind;
  input [1:0]active_rot;
  input [4:0]active_x;
  input [4:0]active_y;
  input [2:0]hold_kind;
  input [2:0]next1_kind;
  input [2:0]next2_kind;
  input [2:0]next3_kind;
  input [2:0]state_code;
  input menu_sel;
  input [15:0]score_in;
  input [15:0]last_score_in;
  input [15:0]high_score_in;
  input [9:0]lines_in;
  input [3:0]level_in;
  output [4:0]red;
  output [5:0]green;
  output [4:0]blue;
endmodule
