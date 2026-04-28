// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:18:28 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_input_0_0/tetris_game_tetris_input_0_0_stub.v}
// Design      : tetris_game_tetris_input_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "tetris_game_tetris_input_0_0,tetris_input,{}" *) (* core_generation_info = "tetris_game_tetris_input_0_0,tetris_input,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_input,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,longPressMs=250,bypassDebounce=false}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "tetris_input,Vivado 2025.2" *) 
module tetris_game_tetris_input_0_0(clk, rst, btn0_raw, btn1_raw, btn2_raw, btn3_raw, 
  menu_left, menu_right, menu_select, rotate_cw, soft_drop, hard_drop, hold_swap, pause_toggle)
/* synthesis syn_black_box black_box_pad_pin="rst,btn0_raw,btn1_raw,btn2_raw,btn3_raw,menu_left,menu_right,menu_select,rotate_cw,soft_drop,hard_drop,hold_swap,pause_toggle" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input btn0_raw;
  input btn1_raw;
  input btn2_raw;
  input btn3_raw;
  output menu_left;
  output menu_right;
  output menu_select;
  output rotate_cw;
  output soft_drop;
  output hard_drop;
  output hold_swap;
  output pause_toggle;
endmodule
