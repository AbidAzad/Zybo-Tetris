// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:18:28 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_clock_div_0_0/tetris_game_clock_div_0_0_stub.v}
// Design      : tetris_game_clock_div_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "tetris_game_clock_div_0_0,clock_div,{}" *) (* core_generation_info = "tetris_game_clock_div_0_0,clock_div,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=clock_div,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,inputFrequencyHz=125000000,outputFrequencyHz=25000000}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "clock_div,Vivado 2025.2" *) 
module tetris_game_clock_div_0_0(clock, clk_div)
/* synthesis syn_black_box black_box_pad_pin="clk_div" */
/* synthesis syn_force_seq_prim="clock" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clock CLK" *) (* x_interface_mode = "slave clock" *) (* x_interface_parameter = "XIL_INTERFACENAME clock, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clock /* synthesis syn_isclock = 1 */;
  output clk_div;
endmodule
