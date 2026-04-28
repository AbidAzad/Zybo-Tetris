// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:21:05 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_oled_0_1/tetris_game_tetris_oled_0_1_stub.v}
// Design      : tetris_game_tetris_oled_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "tetris_game_tetris_oled_0_1,tetris_oled,{}" *) (* core_generation_info = "tetris_game_tetris_oled_0_1,tetris_oled,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_oled,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,refreshHz=20,spiHalfPeriod=7}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "tetris_oled,Vivado 2025.2" *) 
module tetris_game_tetris_oled_0_1(clk, rst, hold_kind, next1_kind, next2_kind, 
  next3_kind, state_code, menu_sel, score_in, last_score_in, high_score_in, lines_in, level_in, 
  oled_cs, oled_sdin, oled_sclk, oled_dc, oled_res, oled_vbatc, oled_vddc)
/* synthesis syn_black_box black_box_pad_pin="rst,hold_kind[2:0],next1_kind[2:0],next2_kind[2:0],next3_kind[2:0],state_code[2:0],menu_sel,score_in[15:0],last_score_in[15:0],high_score_in[15:0],lines_in[9:0],level_in[3:0],oled_cs,oled_sdin,oled_sclk,oled_dc,oled_res,oled_vbatc,oled_vddc" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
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
  output oled_cs;
  output oled_sdin;
  output oled_sclk;
  output oled_dc;
  output oled_res;
  output oled_vbatc;
  output oled_vddc;
endmodule
