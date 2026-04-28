// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:19:04 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_core_0_1/tetris_game_tetris_core_0_1_stub.v}
// Design      : tetris_game_tetris_core_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "tetris_game_tetris_core_0_1,tetris_core,{}" *) (* core_generation_info = "tetris_game_tetris_core_0_1,tetris_core,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_core,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,gameOverSeconds=3}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "tetris_core,Vivado 2025.2" *) 
module tetris_game_tetris_core_0_1(clk, rst, tick_game, menu_left, menu_right, 
  menu_select, move_left, move_right, rotate_cw, soft_drop, hard_drop, hold_swap, pause_toggle, 
  queue_current, queue_next1, queue_next2, queue_next3, consume_piece, board_out, active_kind, 
  active_rot, active_x, active_y, hold_kind, hold_used, state_code, menu_sel_out, score_out, 
  last_score_out, high_score_out, lines_out, level_out)
/* synthesis syn_black_box black_box_pad_pin="rst,tick_game,menu_left,menu_right,menu_select,move_left,move_right,rotate_cw,soft_drop,hard_drop,hold_swap,pause_toggle,queue_current[2:0],queue_next1[2:0],queue_next2[2:0],queue_next3[2:0],consume_piece,board_out[219:0],active_kind[2:0],active_rot[1:0],active_x[4:0],active_y[4:0],hold_kind[2:0],hold_used,state_code[2:0],menu_sel_out,score_out[15:0],last_score_out[15:0],high_score_out[15:0],lines_out[9:0],level_out[3:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input tick_game;
  input menu_left;
  input menu_right;
  input menu_select;
  input move_left;
  input move_right;
  input rotate_cw;
  input soft_drop;
  input hard_drop;
  input hold_swap;
  input pause_toggle;
  input [2:0]queue_current;
  input [2:0]queue_next1;
  input [2:0]queue_next2;
  input [2:0]queue_next3;
  output consume_piece;
  output [219:0]board_out;
  output [2:0]active_kind;
  output [1:0]active_rot;
  output [4:0]active_x;
  output [4:0]active_y;
  output [2:0]hold_kind;
  output hold_used;
  output [2:0]state_code;
  output menu_sel_out;
  output [15:0]score_out;
  output [15:0]last_score_out;
  output [15:0]high_score_out;
  output [9:0]lines_out;
  output [3:0]level_out;
endmodule
