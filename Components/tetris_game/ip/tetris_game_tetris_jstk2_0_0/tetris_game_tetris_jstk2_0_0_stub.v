// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:18:30 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_jstk2_0_0/tetris_game_tetris_jstk2_0_0_stub.v}
// Design      : tetris_game_tetris_jstk2_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "tetris_game_tetris_jstk2_0_0,tetris_jstk2,{}" *) (* core_generation_info = "tetris_game_tetris_jstk2_0_0,tetris_jstk2,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_jstk2,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,spiClockHz=1000000,pollHz=200,firstRepeatMs=180,repeatMs=80,leftThreshold=80,rightThreshold=176}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "tetris_jstk2,Vivado 2025.2" *) 
module tetris_game_tetris_jstk2_0_0(clk, rst, jstk_cs, jstk_sclk, jstk_mosi, jstk_miso, 
  move_left, move_right, center_btn, trigger_btn, raw_x, raw_y)
/* synthesis syn_black_box black_box_pad_pin="rst,jstk_cs,jstk_sclk,jstk_mosi,jstk_miso,move_left,move_right,center_btn,trigger_btn,raw_x[7:0],raw_y[7:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  output jstk_cs;
  output jstk_sclk;
  output jstk_mosi;
  input jstk_miso;
  output move_left;
  output move_right;
  output center_btn;
  output trigger_btn;
  output [7:0]raw_x;
  output [7:0]raw_y;
endmodule
