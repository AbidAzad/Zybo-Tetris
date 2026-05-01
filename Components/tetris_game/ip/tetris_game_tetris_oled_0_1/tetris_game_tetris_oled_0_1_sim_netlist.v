// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Fri May  1 15:15:03 2026
// Host        : Nexus running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/abill/Desktop/Code
//               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_oled_0_1/tetris_game_tetris_oled_0_1_sim_netlist.v}
// Design      : tetris_game_tetris_oled_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_tetris_oled_0_1,tetris_oled,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "tetris_oled,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_tetris_oled_0_1
   (clk,
    rst,
    hold_kind,
    next1_kind,
    next2_kind,
    next3_kind,
    state_code,
    menu_sel,
    score_in,
    last_score_in,
    high_score_in,
    lines_in,
    level_in,
    oled_cs,
    oled_sdin,
    oled_sclk,
    oled_dc,
    oled_res,
    oled_vbatc,
    oled_vddc);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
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

  wire clk;
  wire [15:0]high_score_in;
  wire [2:0]hold_kind;
  wire [15:0]last_score_in;
  wire [3:0]level_in;
  wire [9:0]lines_in;
  wire menu_sel;
  wire [2:0]next1_kind;
  wire [2:0]next2_kind;
  wire [2:0]next3_kind;
  wire oled_cs;
  wire oled_dc;
  wire oled_res;
  wire oled_sclk;
  wire oled_sdin;
  wire oled_vbatc;
  wire oled_vddc;
  wire rst;
  wire [15:0]score_in;
  wire [2:0]state_code;

  tetris_game_tetris_oled_0_1_tetris_oled U0
       (.clk(clk),
        .high_score_in(high_score_in),
        .hold_kind(hold_kind),
        .last_score_in(last_score_in),
        .level_in(level_in),
        .lines_in(lines_in),
        .menu_sel(menu_sel),
        .next1_kind(next1_kind),
        .next2_kind(next2_kind),
        .next3_kind(next3_kind),
        .oled_cs(oled_cs),
        .oled_dc(oled_dc),
        .oled_res(oled_res),
        .oled_sclk(oled_sclk),
        .oled_sdin(oled_sdin),
        .oled_vbatc(oled_vbatc),
        .oled_vddc(oled_vddc),
        .rst(rst),
        .score_in(score_in),
        .state_code(state_code));
endmodule

(* ORIG_REF_NAME = "tetris_oled" *) 
module tetris_game_tetris_oled_0_1_tetris_oled
   (oled_vddc,
    oled_sdin,
    oled_cs,
    oled_sclk,
    oled_dc,
    oled_res,
    oled_vbatc,
    rst,
    clk,
    state_code,
    hold_kind,
    next1_kind,
    next2_kind,
    next3_kind,
    level_in,
    lines_in,
    last_score_in,
    high_score_in,
    score_in,
    menu_sel);
  output oled_vddc;
  output oled_sdin;
  output oled_cs;
  output oled_sclk;
  output oled_dc;
  output oled_res;
  output oled_vbatc;
  input rst;
  input clk;
  input [2:0]state_code;
  input [2:0]hold_kind;
  input [2:0]next1_kind;
  input [2:0]next2_kind;
  input [2:0]next3_kind;
  input [3:0]level_in;
  input [9:0]lines_in;
  input [15:0]last_score_in;
  input [15:0]high_score_in;
  input [15:0]score_in;
  input menu_sel;

  wire \FSM_onehot_spiStateReg[1]_i_1_n_0 ;
  wire \FSM_onehot_spiStateReg[3]_i_1_n_0 ;
  wire \FSM_onehot_spiStateReg[3]_i_2_n_0 ;
  wire \FSM_onehot_spiStateReg_reg_n_0_[0] ;
  wire \FSM_onehot_spiStateReg_reg_n_0_[1] ;
  wire \FSM_onehot_spiStateReg_reg_n_0_[2] ;
  wire \FSM_onehot_spiStateReg_reg_n_0_[3] ;
  wire \FSM_sequential_convertTarget[0]_i_1_n_0 ;
  wire \FSM_sequential_convertTarget[1]_i_1_n_0 ;
  wire \FSM_sequential_convertTarget[1]_i_2_n_0 ;
  wire \FSM_sequential_stateReg[0]_i_2_n_0 ;
  wire \FSM_sequential_stateReg[2]_i_2_n_0 ;
  wire \FSM_sequential_stateReg[2]_i_3_n_0 ;
  wire \FSM_sequential_stateReg[2]_i_4_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_1_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_2_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_3_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_4_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_5_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_6_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_7_n_0 ;
  wire \FSM_sequential_stateReg[4]_i_8_n_0 ;
  wire [6:0]byteIndex;
  wire \byteIndex[1]_i_2_n_0 ;
  wire \byteIndex[2]_i_2_n_0 ;
  wire \byteIndex[3]_i_2_n_0 ;
  wire \byteIndex[4]_i_2_n_0 ;
  wire \byteIndex[5]_i_2_n_0 ;
  wire \byteIndex[6]_i_1_n_0 ;
  wire \byteIndex[6]_i_3_n_0 ;
  wire \byteIndex[6]_i_4_n_0 ;
  wire \byteIndex[6]_i_5_n_0 ;
  wire \byteIndex[6]_i_6_n_0 ;
  wire \byteIndex_reg_n_0_[0] ;
  wire \byteIndex_reg_n_0_[1] ;
  wire \byteIndex_reg_n_0_[2] ;
  wire \byteIndex_reg_n_0_[3] ;
  wire \byteIndex_reg_n_0_[4] ;
  wire \byteIndex_reg_n_0_[5] ;
  wire \byteIndex_reg_n_0_[6] ;
  wire ch1__0;
  wire [2:0]charColumn;
  wire \charColumn[0]_i_2_n_0 ;
  wire \charColumn[1]_i_2_n_0 ;
  wire \charColumn[2]_i_2_n_0 ;
  wire \charColumn_reg_n_0_[0] ;
  wire \charColumn_reg_n_0_[1] ;
  wire \charColumn_reg_n_0_[2] ;
  wire [4:0]charIndex;
  wire \charIndex[0]_i_2_n_0 ;
  wire \charIndex[1]_i_2_n_0 ;
  wire \charIndex[2]_i_2_n_0 ;
  wire \charIndex[3]_i_2_n_0 ;
  wire \charIndex[4]_i_1_n_0 ;
  wire \charIndex[4]_i_3_n_0 ;
  wire \charIndex[4]_i_4_n_0 ;
  wire \charIndex[4]_i_5_n_0 ;
  wire \charIndex_reg_n_0_[0] ;
  wire \charIndex_reg_n_0_[1] ;
  wire \charIndex_reg_n_0_[2] ;
  wire \charIndex_reg_n_0_[3] ;
  wire \charIndex_reg_n_0_[4] ;
  wire clk;
  wire [19:0]convertBcd;
  wire \convertBcd[10]_i_1_n_0 ;
  wire \convertBcd[11]_i_1_n_0 ;
  wire \convertBcd[12]_i_1_n_0 ;
  wire \convertBcd[19]_i_1_n_0 ;
  wire \convertBcd[1]_i_1_n_0 ;
  wire \convertBcd[2]_i_1_n_0 ;
  wire \convertBcd[3]_i_1_n_0 ;
  wire \convertBcd[4]_i_1_n_0 ;
  wire \convertBcd[9]_i_1_n_0 ;
  wire [15:1]convertBin0_in;
  wire \convertBin[0]_i_1_n_0 ;
  wire \convertBin[0]_i_2_n_0 ;
  wire \convertBin[10]_i_1_n_0 ;
  wire \convertBin[11]_i_1_n_0 ;
  wire \convertBin[12]_i_1_n_0 ;
  wire \convertBin[13]_i_1_n_0 ;
  wire \convertBin[14]_i_1_n_0 ;
  wire \convertBin[15]_i_1_n_0 ;
  wire \convertBin[1]_i_1_n_0 ;
  wire \convertBin[2]_i_1_n_0 ;
  wire \convertBin[3]_i_1_n_0 ;
  wire \convertBin[4]_i_1_n_0 ;
  wire \convertBin[5]_i_1_n_0 ;
  wire \convertBin[6]_i_1_n_0 ;
  wire \convertBin[7]_i_1_n_0 ;
  wire \convertBin[8]_i_1_n_0 ;
  wire \convertBin[9]_i_1_n_0 ;
  wire \convertBin_reg_n_0_[0] ;
  wire \convertBin_reg_n_0_[10] ;
  wire \convertBin_reg_n_0_[11] ;
  wire \convertBin_reg_n_0_[12] ;
  wire \convertBin_reg_n_0_[13] ;
  wire \convertBin_reg_n_0_[14] ;
  wire \convertBin_reg_n_0_[15] ;
  wire \convertBin_reg_n_0_[1] ;
  wire \convertBin_reg_n_0_[2] ;
  wire \convertBin_reg_n_0_[3] ;
  wire \convertBin_reg_n_0_[4] ;
  wire \convertBin_reg_n_0_[5] ;
  wire \convertBin_reg_n_0_[6] ;
  wire \convertBin_reg_n_0_[7] ;
  wire \convertBin_reg_n_0_[8] ;
  wire \convertBin_reg_n_0_[9] ;
  wire \convertBitCount[2]_i_1_n_0 ;
  wire \convertBitCount[3]_i_1_n_0 ;
  wire [3:0]convertBitCount_reg;
  wire convertState;
  wire convertState_i_1_n_0;
  wire [1:0]convertTarget__0;
  wire [4:4]data0;
  wire [0:0]dataByteReg;
  wire \dataByteReg[0]_i_2_n_0 ;
  wire \dataByteReg[0]_i_3_n_0 ;
  wire \dataByteReg[0]_i_4_n_0 ;
  wire \dataByteReg[0]_i_5_n_0 ;
  wire \dataByteReg[0]_i_6_n_0 ;
  wire \dataByteReg[0]_i_7_n_0 ;
  wire \dataByteReg[1]_i_2_n_0 ;
  wire \dataByteReg[1]_i_3_n_0 ;
  wire \dataByteReg[1]_i_4_n_0 ;
  wire \dataByteReg[1]_i_5_n_0 ;
  wire \dataByteReg[1]_i_6_n_0 ;
  wire \dataByteReg[2]_i_10_n_0 ;
  wire \dataByteReg[2]_i_2_n_0 ;
  wire \dataByteReg[2]_i_3_n_0 ;
  wire \dataByteReg[2]_i_4_n_0 ;
  wire \dataByteReg[2]_i_5_n_0 ;
  wire \dataByteReg[2]_i_6_n_0 ;
  wire \dataByteReg[2]_i_7_n_0 ;
  wire \dataByteReg[2]_i_8_n_0 ;
  wire \dataByteReg[2]_i_9_n_0 ;
  wire \dataByteReg[3]_i_10_n_0 ;
  wire \dataByteReg[3]_i_11_n_0 ;
  wire \dataByteReg[3]_i_3_n_0 ;
  wire \dataByteReg[3]_i_6_n_0 ;
  wire \dataByteReg[3]_i_7_n_0 ;
  wire \dataByteReg[3]_i_8_n_0 ;
  wire \dataByteReg[3]_i_9_n_0 ;
  wire \dataByteReg[4]_i_10_n_0 ;
  wire \dataByteReg[4]_i_11_n_0 ;
  wire \dataByteReg[4]_i_3_n_0 ;
  wire \dataByteReg[4]_i_6_n_0 ;
  wire \dataByteReg[4]_i_7_n_0 ;
  wire \dataByteReg[4]_i_8_n_0 ;
  wire \dataByteReg[4]_i_9_n_0 ;
  wire \dataByteReg[5]_i_2_n_0 ;
  wire \dataByteReg[5]_i_3_n_0 ;
  wire \dataByteReg[5]_i_4_n_0 ;
  wire \dataByteReg[5]_i_5_n_0 ;
  wire \dataByteReg[5]_i_6_n_0 ;
  wire \dataByteReg[5]_i_7_n_0 ;
  wire \dataByteReg[5]_i_8_n_0 ;
  wire \dataByteReg[5]_i_9_n_0 ;
  wire \dataByteReg[6]_i_100_n_0 ;
  wire \dataByteReg[6]_i_101_n_0 ;
  wire \dataByteReg[6]_i_102_n_0 ;
  wire \dataByteReg[6]_i_103_n_0 ;
  wire \dataByteReg[6]_i_105_n_0 ;
  wire \dataByteReg[6]_i_106_n_0 ;
  wire \dataByteReg[6]_i_107_n_0 ;
  wire \dataByteReg[6]_i_108_n_0 ;
  wire \dataByteReg[6]_i_109_n_0 ;
  wire \dataByteReg[6]_i_10_n_0 ;
  wire \dataByteReg[6]_i_110_n_0 ;
  wire \dataByteReg[6]_i_111_n_0 ;
  wire \dataByteReg[6]_i_113_n_0 ;
  wire \dataByteReg[6]_i_114_n_0 ;
  wire \dataByteReg[6]_i_115_n_0 ;
  wire \dataByteReg[6]_i_116_n_0 ;
  wire \dataByteReg[6]_i_117_n_0 ;
  wire \dataByteReg[6]_i_118_n_0 ;
  wire \dataByteReg[6]_i_119_n_0 ;
  wire \dataByteReg[6]_i_11_n_0 ;
  wire \dataByteReg[6]_i_120_n_0 ;
  wire \dataByteReg[6]_i_121_n_0 ;
  wire \dataByteReg[6]_i_122_n_0 ;
  wire \dataByteReg[6]_i_123_n_0 ;
  wire \dataByteReg[6]_i_124_n_0 ;
  wire \dataByteReg[6]_i_125_n_0 ;
  wire \dataByteReg[6]_i_126_n_0 ;
  wire \dataByteReg[6]_i_127_n_0 ;
  wire \dataByteReg[6]_i_128_n_0 ;
  wire \dataByteReg[6]_i_129_n_0 ;
  wire \dataByteReg[6]_i_12_n_0 ;
  wire \dataByteReg[6]_i_130_n_0 ;
  wire \dataByteReg[6]_i_132_n_0 ;
  wire \dataByteReg[6]_i_133_n_0 ;
  wire \dataByteReg[6]_i_134_n_0 ;
  wire \dataByteReg[6]_i_135_n_0 ;
  wire \dataByteReg[6]_i_136_n_0 ;
  wire \dataByteReg[6]_i_137_n_0 ;
  wire \dataByteReg[6]_i_138_n_0 ;
  wire \dataByteReg[6]_i_139_n_0 ;
  wire \dataByteReg[6]_i_13_n_0 ;
  wire \dataByteReg[6]_i_140_n_0 ;
  wire \dataByteReg[6]_i_141_n_0 ;
  wire \dataByteReg[6]_i_142_n_0 ;
  wire \dataByteReg[6]_i_143_n_0 ;
  wire \dataByteReg[6]_i_145_n_0 ;
  wire \dataByteReg[6]_i_146_n_0 ;
  wire \dataByteReg[6]_i_147_n_0 ;
  wire \dataByteReg[6]_i_148_n_0 ;
  wire \dataByteReg[6]_i_149_n_0 ;
  wire \dataByteReg[6]_i_14_n_0 ;
  wire \dataByteReg[6]_i_150_n_0 ;
  wire \dataByteReg[6]_i_151_n_0 ;
  wire \dataByteReg[6]_i_152_n_0 ;
  wire \dataByteReg[6]_i_153_n_0 ;
  wire \dataByteReg[6]_i_154_n_0 ;
  wire \dataByteReg[6]_i_155_n_0 ;
  wire \dataByteReg[6]_i_156_n_0 ;
  wire \dataByteReg[6]_i_157_n_0 ;
  wire \dataByteReg[6]_i_158_n_0 ;
  wire \dataByteReg[6]_i_159_n_0 ;
  wire \dataByteReg[6]_i_15_n_0 ;
  wire \dataByteReg[6]_i_160_n_0 ;
  wire \dataByteReg[6]_i_161_n_0 ;
  wire \dataByteReg[6]_i_162_n_0 ;
  wire \dataByteReg[6]_i_163_n_0 ;
  wire \dataByteReg[6]_i_164_n_0 ;
  wire \dataByteReg[6]_i_165_n_0 ;
  wire \dataByteReg[6]_i_166_n_0 ;
  wire \dataByteReg[6]_i_167_n_0 ;
  wire \dataByteReg[6]_i_168_n_0 ;
  wire \dataByteReg[6]_i_169_n_0 ;
  wire \dataByteReg[6]_i_170_n_0 ;
  wire \dataByteReg[6]_i_171_n_0 ;
  wire \dataByteReg[6]_i_172_n_0 ;
  wire \dataByteReg[6]_i_173_n_0 ;
  wire \dataByteReg[6]_i_174_n_0 ;
  wire \dataByteReg[6]_i_175_n_0 ;
  wire \dataByteReg[6]_i_176_n_0 ;
  wire \dataByteReg[6]_i_177_n_0 ;
  wire \dataByteReg[6]_i_178_n_0 ;
  wire \dataByteReg[6]_i_179_n_0 ;
  wire \dataByteReg[6]_i_17_n_0 ;
  wire \dataByteReg[6]_i_180_n_0 ;
  wire \dataByteReg[6]_i_181_n_0 ;
  wire \dataByteReg[6]_i_182_n_0 ;
  wire \dataByteReg[6]_i_183_n_0 ;
  wire \dataByteReg[6]_i_184_n_0 ;
  wire \dataByteReg[6]_i_185_n_0 ;
  wire \dataByteReg[6]_i_186_n_0 ;
  wire \dataByteReg[6]_i_187_n_0 ;
  wire \dataByteReg[6]_i_188_n_0 ;
  wire \dataByteReg[6]_i_189_n_0 ;
  wire \dataByteReg[6]_i_18_n_0 ;
  wire \dataByteReg[6]_i_190_n_0 ;
  wire \dataByteReg[6]_i_19_n_0 ;
  wire \dataByteReg[6]_i_20_n_0 ;
  wire \dataByteReg[6]_i_22_n_0 ;
  wire \dataByteReg[6]_i_23_n_0 ;
  wire \dataByteReg[6]_i_24_n_0 ;
  wire \dataByteReg[6]_i_25_n_0 ;
  wire \dataByteReg[6]_i_26_n_0 ;
  wire \dataByteReg[6]_i_27_n_0 ;
  wire \dataByteReg[6]_i_28_n_0 ;
  wire \dataByteReg[6]_i_29_n_0 ;
  wire \dataByteReg[6]_i_30_n_0 ;
  wire \dataByteReg[6]_i_31_n_0 ;
  wire \dataByteReg[6]_i_33_n_0 ;
  wire \dataByteReg[6]_i_34_n_0 ;
  wire \dataByteReg[6]_i_35_n_0 ;
  wire \dataByteReg[6]_i_38_n_0 ;
  wire \dataByteReg[6]_i_3_n_0 ;
  wire \dataByteReg[6]_i_40_n_0 ;
  wire \dataByteReg[6]_i_41_n_0 ;
  wire \dataByteReg[6]_i_42_n_0 ;
  wire \dataByteReg[6]_i_43_n_0 ;
  wire \dataByteReg[6]_i_44_n_0 ;
  wire \dataByteReg[6]_i_45_n_0 ;
  wire \dataByteReg[6]_i_46_n_0 ;
  wire \dataByteReg[6]_i_47_n_0 ;
  wire \dataByteReg[6]_i_48_n_0 ;
  wire \dataByteReg[6]_i_49_n_0 ;
  wire \dataByteReg[6]_i_4_n_0 ;
  wire \dataByteReg[6]_i_50_n_0 ;
  wire \dataByteReg[6]_i_51_n_0 ;
  wire \dataByteReg[6]_i_52_n_0 ;
  wire \dataByteReg[6]_i_54_n_0 ;
  wire \dataByteReg[6]_i_55_n_0 ;
  wire \dataByteReg[6]_i_56_n_0 ;
  wire \dataByteReg[6]_i_59_n_0 ;
  wire \dataByteReg[6]_i_5_n_0 ;
  wire \dataByteReg[6]_i_60_n_0 ;
  wire \dataByteReg[6]_i_62_n_0 ;
  wire \dataByteReg[6]_i_63_n_0 ;
  wire \dataByteReg[6]_i_64_n_0 ;
  wire \dataByteReg[6]_i_65_n_0 ;
  wire \dataByteReg[6]_i_66_n_0 ;
  wire \dataByteReg[6]_i_67_n_0 ;
  wire \dataByteReg[6]_i_68_n_0 ;
  wire \dataByteReg[6]_i_6_n_0 ;
  wire \dataByteReg[6]_i_70_n_0 ;
  wire \dataByteReg[6]_i_72_n_0 ;
  wire \dataByteReg[6]_i_74_n_0 ;
  wire \dataByteReg[6]_i_75_n_0 ;
  wire \dataByteReg[6]_i_76_n_0 ;
  wire \dataByteReg[6]_i_77_n_0 ;
  wire \dataByteReg[6]_i_78_n_0 ;
  wire \dataByteReg[6]_i_79_n_0 ;
  wire \dataByteReg[6]_i_7_n_0 ;
  wire \dataByteReg[6]_i_80_n_0 ;
  wire \dataByteReg[6]_i_81_n_0 ;
  wire \dataByteReg[6]_i_83_n_0 ;
  wire \dataByteReg[6]_i_84_n_0 ;
  wire \dataByteReg[6]_i_85_n_0 ;
  wire \dataByteReg[6]_i_86_n_0 ;
  wire \dataByteReg[6]_i_87_n_0 ;
  wire \dataByteReg[6]_i_88_n_0 ;
  wire \dataByteReg[6]_i_89_n_0 ;
  wire \dataByteReg[6]_i_90_n_0 ;
  wire \dataByteReg[6]_i_92_n_0 ;
  wire \dataByteReg[6]_i_93_n_0 ;
  wire \dataByteReg[6]_i_94_n_0 ;
  wire \dataByteReg[6]_i_95_n_0 ;
  wire \dataByteReg[6]_i_96_n_0 ;
  wire \dataByteReg[6]_i_97_n_0 ;
  wire \dataByteReg[6]_i_98_n_0 ;
  wire \dataByteReg[6]_i_99_n_0 ;
  wire \dataByteReg[6]_i_9_n_0 ;
  wire \dataByteReg_reg[3]_i_2_n_0 ;
  wire \dataByteReg_reg[3]_i_4_n_0 ;
  wire \dataByteReg_reg[3]_i_5_n_0 ;
  wire \dataByteReg_reg[4]_i_2_n_0 ;
  wire \dataByteReg_reg[4]_i_4_n_0 ;
  wire \dataByteReg_reg[4]_i_5_n_0 ;
  wire \dataByteReg_reg[6]_i_104_n_0 ;
  wire \dataByteReg_reg[6]_i_112_n_0 ;
  wire \dataByteReg_reg[6]_i_131_n_0 ;
  wire \dataByteReg_reg[6]_i_144_n_0 ;
  wire \dataByteReg_reg[6]_i_16_n_0 ;
  wire \dataByteReg_reg[6]_i_37_n_0 ;
  wire \dataByteReg_reg[6]_i_58_n_0 ;
  wire \dataByteReg_reg[6]_i_69_n_0 ;
  wire \dataByteReg_reg[6]_i_71_n_0 ;
  wire \dataByteReg_reg[6]_i_73_n_0 ;
  wire \dataByteReg_reg[6]_i_91_n_0 ;
  wire \dataByteReg_reg_n_0_[0] ;
  wire \dataByteReg_reg_n_0_[1] ;
  wire \dataByteReg_reg_n_0_[2] ;
  wire \dataByteReg_reg_n_0_[3] ;
  wire \dataByteReg_reg_n_0_[4] ;
  wire \dataByteReg_reg_n_0_[5] ;
  wire \dataByteReg_reg_n_0_[6] ;
  wire dataCommandReg_i_1_n_0;
  wire g0_b0_n_0;
  wire g0_b1_n_0;
  wire g0_b2_n_0;
  wire g0_b3_n_0;
  wire g0_b4_n_0;
  wire g0_b5_n_0;
  wire g0_b6_n_0;
  wire g0_b7_n_0;
  wire [0:0]\highDigitsReg[4]_21 ;
  wire [3:0]\highDigitsReg_reg[0]_9 ;
  wire [3:0]\highDigitsReg_reg[1]_10 ;
  wire [3:0]\highDigitsReg_reg[2]_11 ;
  wire [3:0]\highDigitsReg_reg[3]_12 ;
  wire [3:0]\highDigitsReg_reg[4]_13 ;
  wire [15:0]high_score_in;
  wire [2:0]holdKind;
  wire [0:0]holdKindDisplay;
  wire [2:0]hold_kind;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2__0_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3__0_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4__0_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5__0_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6__0_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7__0_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8__0_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1__0_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2__0_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3__0_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4__0_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__2_i_1__0_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2__0_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1__1_n_0;
  wire i__carry_i_1__2_n_0;
  wire i__carry_i_1__3_n_0;
  wire i__carry_i_1__4_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2__1_n_0;
  wire i__carry_i_2__2_n_0;
  wire i__carry_i_2__3_n_0;
  wire i__carry_i_2__4_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3__1_n_0;
  wire i__carry_i_3__2_n_0;
  wire i__carry_i_3__3_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4__1_n_0;
  wire i__carry_i_4__2_n_0;
  wire i__carry_i_4__3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5__0_n_0;
  wire i__carry_i_5__1_n_0;
  wire i__carry_i_5__2_n_0;
  wire i__carry_i_5__3_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6__0_n_0;
  wire i__carry_i_6__1_n_0;
  wire i__carry_i_6__2_n_0;
  wire i__carry_i_6__3_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7__0_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [1:0]in29;
  wire [4:0]initIndex;
  wire \initIndex[4]_i_1_n_0 ;
  wire \initIndex[4]_i_3_n_0 ;
  wire \initIndex[4]_i_4_n_0 ;
  wire \initIndex[4]_i_5_n_0 ;
  wire \initIndex_reg_n_0_[0] ;
  wire \initIndex_reg_n_0_[1] ;
  wire \initIndex_reg_n_0_[2] ;
  wire \initIndex_reg_n_0_[3] ;
  wire \initIndex_reg_n_0_[4] ;
  wire [0:0]\lastDigitsReg[4]_22 ;
  wire [3:0]\lastDigitsReg_reg[0]_14 ;
  wire [3:0]\lastDigitsReg_reg[1]_15 ;
  wire [3:0]\lastDigitsReg_reg[2]_16 ;
  wire [3:0]\lastDigitsReg_reg[3]_17 ;
  wire [3:0]\lastDigitsReg_reg[4]_18 ;
  wire [15:0]last_score_in;
  wire [3:0]levelDisplay;
  wire [3:0]level_in;
  wire [0:0]\lineDigitsReg[4]_20 ;
  wire [3:0]\lineDigitsReg_reg[1]_0 ;
  wire [3:0]\lineDigitsReg_reg[2]_1 ;
  wire [3:0]\lineDigitsReg_reg[3]_2 ;
  wire [3:0]\lineDigitsReg_reg[4]_3 ;
  wire [9:0]lines_in;
  wire menuSel;
  wire menu_sel;
  wire [2:0]next1Kind;
  wire [2:0]next1_kind;
  wire [2:0]next2Kind;
  wire [2:0]next2_kind;
  wire [2:0]next3Kind;
  wire [2:0]next3_kind;
  wire oledResetReg_i_1_n_0;
  wire oledVbatReg_i_1_n_0;
  wire oledVbatReg_i_2_n_0;
  wire oledVddReg_i_1_n_0;
  wire [6:0]oled_byte;
  wire oled_byte1__3;
  wire oled_cs;
  wire oled_dc;
  wire oled_res;
  wire oled_sclk;
  wire oled_sdin;
  wire oled_vbatc;
  wire oled_vddc;
  wire [3:0]p_0_in;
  wire [5:0]p_0_out__0;
  wire [31:1]p_1_in;
  wire \pageIndex[0]_i_1_n_0 ;
  wire \pageIndex[1]_i_1_n_0 ;
  wire \pageIndex[1]_i_2_n_0 ;
  wire \pageIndex[1]_i_3_n_0 ;
  wire [31:0]refreshCount;
  wire [31:1]refreshCount0;
  wire \refreshCount[0]_i_1_n_0 ;
  wire \refreshCount[10]_i_1_n_0 ;
  wire \refreshCount[11]_i_1_n_0 ;
  wire \refreshCount[12]_i_1_n_0 ;
  wire \refreshCount[13]_i_1_n_0 ;
  wire \refreshCount[14]_i_1_n_0 ;
  wire \refreshCount[15]_i_1_n_0 ;
  wire \refreshCount[16]_i_1_n_0 ;
  wire \refreshCount[17]_i_1_n_0 ;
  wire \refreshCount[18]_i_1_n_0 ;
  wire \refreshCount[19]_i_1_n_0 ;
  wire \refreshCount[1]_i_1_n_0 ;
  wire \refreshCount[20]_i_1_n_0 ;
  wire \refreshCount[21]_i_1_n_0 ;
  wire \refreshCount[22]_i_1_n_0 ;
  wire \refreshCount[23]_i_1_n_0 ;
  wire \refreshCount[24]_i_1_n_0 ;
  wire \refreshCount[25]_i_1_n_0 ;
  wire \refreshCount[26]_i_1_n_0 ;
  wire \refreshCount[27]_i_1_n_0 ;
  wire \refreshCount[28]_i_1_n_0 ;
  wire \refreshCount[29]_i_1_n_0 ;
  wire \refreshCount[2]_i_1_n_0 ;
  wire \refreshCount[30]_i_1_n_0 ;
  wire \refreshCount[31]_i_1_n_0 ;
  wire \refreshCount[31]_i_2_n_0 ;
  wire \refreshCount[3]_i_1_n_0 ;
  wire \refreshCount[4]_i_1_n_0 ;
  wire \refreshCount[5]_i_1_n_0 ;
  wire \refreshCount[6]_i_1_n_0 ;
  wire \refreshCount[7]_i_1_n_0 ;
  wire \refreshCount[8]_i_1_n_0 ;
  wire \refreshCount[9]_i_1_n_0 ;
  wire \refreshCount_reg[12]_i_2_n_0 ;
  wire \refreshCount_reg[12]_i_2_n_1 ;
  wire \refreshCount_reg[12]_i_2_n_2 ;
  wire \refreshCount_reg[12]_i_2_n_3 ;
  wire \refreshCount_reg[16]_i_2_n_0 ;
  wire \refreshCount_reg[16]_i_2_n_1 ;
  wire \refreshCount_reg[16]_i_2_n_2 ;
  wire \refreshCount_reg[16]_i_2_n_3 ;
  wire \refreshCount_reg[20]_i_2_n_0 ;
  wire \refreshCount_reg[20]_i_2_n_1 ;
  wire \refreshCount_reg[20]_i_2_n_2 ;
  wire \refreshCount_reg[20]_i_2_n_3 ;
  wire \refreshCount_reg[24]_i_2_n_0 ;
  wire \refreshCount_reg[24]_i_2_n_1 ;
  wire \refreshCount_reg[24]_i_2_n_2 ;
  wire \refreshCount_reg[24]_i_2_n_3 ;
  wire \refreshCount_reg[28]_i_2_n_0 ;
  wire \refreshCount_reg[28]_i_2_n_1 ;
  wire \refreshCount_reg[28]_i_2_n_2 ;
  wire \refreshCount_reg[28]_i_2_n_3 ;
  wire \refreshCount_reg[31]_i_3_n_2 ;
  wire \refreshCount_reg[31]_i_3_n_3 ;
  wire \refreshCount_reg[4]_i_2_n_0 ;
  wire \refreshCount_reg[4]_i_2_n_1 ;
  wire \refreshCount_reg[4]_i_2_n_2 ;
  wire \refreshCount_reg[4]_i_2_n_3 ;
  wire \refreshCount_reg[8]_i_2_n_0 ;
  wire \refreshCount_reg[8]_i_2_n_1 ;
  wire \refreshCount_reg[8]_i_2_n_2 ;
  wire \refreshCount_reg[8]_i_2_n_3 ;
  wire rst;
  wire [0:0]\scoreDigitsReg[4]_19 ;
  wire [3:0]\scoreDigitsReg_reg[0]_4 ;
  wire [3:0]\scoreDigitsReg_reg[1]_5 ;
  wire [3:0]\scoreDigitsReg_reg[2]_6 ;
  wire [3:0]\scoreDigitsReg_reg[3]_7 ;
  wire [3:0]\scoreDigitsReg_reg[4]_8 ;
  wire [15:0]score_in;
  wire \spiBitReg[0]_i_1_n_0 ;
  wire \spiBitReg[1]_i_1_n_0 ;
  wire \spiBitReg[2]_i_1_n_0 ;
  wire \spiBitReg_reg_n_0_[0] ;
  wire \spiBitReg_reg_n_0_[1] ;
  wire \spiBitReg_reg_n_0_[2] ;
  wire spiBusy_reg_n_0;
  wire spiClockReg_i_1_n_0;
  wire [0:0]spiCountReg;
  wire spiCountReg0_carry__0_n_0;
  wire spiCountReg0_carry__0_n_1;
  wire spiCountReg0_carry__0_n_2;
  wire spiCountReg0_carry__0_n_3;
  wire spiCountReg0_carry__0_n_4;
  wire spiCountReg0_carry__0_n_5;
  wire spiCountReg0_carry__0_n_6;
  wire spiCountReg0_carry__0_n_7;
  wire spiCountReg0_carry__1_n_0;
  wire spiCountReg0_carry__1_n_1;
  wire spiCountReg0_carry__1_n_2;
  wire spiCountReg0_carry__1_n_3;
  wire spiCountReg0_carry__1_n_4;
  wire spiCountReg0_carry__1_n_5;
  wire spiCountReg0_carry__1_n_6;
  wire spiCountReg0_carry__1_n_7;
  wire spiCountReg0_carry__2_n_0;
  wire spiCountReg0_carry__2_n_1;
  wire spiCountReg0_carry__2_n_2;
  wire spiCountReg0_carry__2_n_3;
  wire spiCountReg0_carry__2_n_4;
  wire spiCountReg0_carry__2_n_5;
  wire spiCountReg0_carry__2_n_6;
  wire spiCountReg0_carry__2_n_7;
  wire spiCountReg0_carry__3_n_0;
  wire spiCountReg0_carry__3_n_1;
  wire spiCountReg0_carry__3_n_2;
  wire spiCountReg0_carry__3_n_3;
  wire spiCountReg0_carry__3_n_4;
  wire spiCountReg0_carry__3_n_5;
  wire spiCountReg0_carry__3_n_6;
  wire spiCountReg0_carry__3_n_7;
  wire spiCountReg0_carry__4_n_0;
  wire spiCountReg0_carry__4_n_1;
  wire spiCountReg0_carry__4_n_2;
  wire spiCountReg0_carry__4_n_3;
  wire spiCountReg0_carry__4_n_4;
  wire spiCountReg0_carry__4_n_5;
  wire spiCountReg0_carry__4_n_6;
  wire spiCountReg0_carry__4_n_7;
  wire spiCountReg0_carry__5_n_0;
  wire spiCountReg0_carry__5_n_1;
  wire spiCountReg0_carry__5_n_2;
  wire spiCountReg0_carry__5_n_3;
  wire spiCountReg0_carry__5_n_4;
  wire spiCountReg0_carry__5_n_5;
  wire spiCountReg0_carry__5_n_6;
  wire spiCountReg0_carry__5_n_7;
  wire spiCountReg0_carry__6_n_2;
  wire spiCountReg0_carry__6_n_3;
  wire spiCountReg0_carry__6_n_5;
  wire spiCountReg0_carry__6_n_6;
  wire spiCountReg0_carry__6_n_7;
  wire spiCountReg0_carry_n_0;
  wire spiCountReg0_carry_n_1;
  wire spiCountReg0_carry_n_2;
  wire spiCountReg0_carry_n_3;
  wire spiCountReg0_carry_n_4;
  wire spiCountReg0_carry_n_5;
  wire spiCountReg0_carry_n_6;
  wire spiCountReg0_carry_n_7;
  wire \spiCountReg[0]_i_1_n_0 ;
  wire \spiCountReg[10]_i_1_n_0 ;
  wire \spiCountReg[11]_i_1_n_0 ;
  wire \spiCountReg[12]_i_1_n_0 ;
  wire \spiCountReg[13]_i_1_n_0 ;
  wire \spiCountReg[14]_i_1_n_0 ;
  wire \spiCountReg[15]_i_1_n_0 ;
  wire \spiCountReg[16]_i_1_n_0 ;
  wire \spiCountReg[17]_i_1_n_0 ;
  wire \spiCountReg[18]_i_1_n_0 ;
  wire \spiCountReg[19]_i_1_n_0 ;
  wire \spiCountReg[1]_i_1_n_0 ;
  wire \spiCountReg[20]_i_1_n_0 ;
  wire \spiCountReg[21]_i_1_n_0 ;
  wire \spiCountReg[22]_i_1_n_0 ;
  wire \spiCountReg[23]_i_1_n_0 ;
  wire \spiCountReg[24]_i_1_n_0 ;
  wire \spiCountReg[25]_i_1_n_0 ;
  wire \spiCountReg[26]_i_1_n_0 ;
  wire \spiCountReg[27]_i_1_n_0 ;
  wire \spiCountReg[28]_i_1_n_0 ;
  wire \spiCountReg[29]_i_1_n_0 ;
  wire \spiCountReg[2]_i_1_n_0 ;
  wire \spiCountReg[30]_i_1_n_0 ;
  wire \spiCountReg[31]_i_1_n_0 ;
  wire \spiCountReg[3]_i_1_n_0 ;
  wire \spiCountReg[4]_i_1_n_0 ;
  wire \spiCountReg[5]_i_1_n_0 ;
  wire \spiCountReg[6]_i_1_n_0 ;
  wire \spiCountReg[7]_i_1_n_0 ;
  wire \spiCountReg[8]_i_1_n_0 ;
  wire \spiCountReg[9]_i_1_n_0 ;
  wire \spiCountReg_reg_n_0_[0] ;
  wire \spiCountReg_reg_n_0_[10] ;
  wire \spiCountReg_reg_n_0_[11] ;
  wire \spiCountReg_reg_n_0_[12] ;
  wire \spiCountReg_reg_n_0_[13] ;
  wire \spiCountReg_reg_n_0_[14] ;
  wire \spiCountReg_reg_n_0_[15] ;
  wire \spiCountReg_reg_n_0_[16] ;
  wire \spiCountReg_reg_n_0_[17] ;
  wire \spiCountReg_reg_n_0_[18] ;
  wire \spiCountReg_reg_n_0_[19] ;
  wire \spiCountReg_reg_n_0_[1] ;
  wire \spiCountReg_reg_n_0_[20] ;
  wire \spiCountReg_reg_n_0_[21] ;
  wire \spiCountReg_reg_n_0_[22] ;
  wire \spiCountReg_reg_n_0_[23] ;
  wire \spiCountReg_reg_n_0_[24] ;
  wire \spiCountReg_reg_n_0_[25] ;
  wire \spiCountReg_reg_n_0_[26] ;
  wire \spiCountReg_reg_n_0_[27] ;
  wire \spiCountReg_reg_n_0_[28] ;
  wire \spiCountReg_reg_n_0_[29] ;
  wire \spiCountReg_reg_n_0_[2] ;
  wire \spiCountReg_reg_n_0_[30] ;
  wire \spiCountReg_reg_n_0_[31] ;
  wire \spiCountReg_reg_n_0_[3] ;
  wire \spiCountReg_reg_n_0_[4] ;
  wire \spiCountReg_reg_n_0_[5] ;
  wire \spiCountReg_reg_n_0_[6] ;
  wire \spiCountReg_reg_n_0_[7] ;
  wire \spiCountReg_reg_n_0_[8] ;
  wire \spiCountReg_reg_n_0_[9] ;
  wire spiCsReg_i_1_n_0;
  wire spiDataReg;
  wire spiDataReg_i_2_n_0;
  wire spiDataReg_i_4_n_0;
  wire spiDataReg_i_5_n_0;
  wire spiDataReg_i_6_n_0;
  wire spiDataReg_reg_i_3_n_0;
  wire [0:0]spiShiftReg;
  wire \spiShiftReg_reg_n_0_[0] ;
  wire \spiShiftReg_reg_n_0_[1] ;
  wire \spiShiftReg_reg_n_0_[2] ;
  wire \spiShiftReg_reg_n_0_[3] ;
  wire \spiShiftReg_reg_n_0_[4] ;
  wire \spiShiftReg_reg_n_0_[5] ;
  wire \spiShiftReg_reg_n_0_[6] ;
  wire \spiShiftReg_reg_n_0_[7] ;
  wire spiStart;
  wire spiStart_reg_n_0;
  wire spiStateReg1_carry__0_i_1_n_0;
  wire spiStateReg1_carry__0_i_2_n_0;
  wire spiStateReg1_carry__0_i_3_n_0;
  wire spiStateReg1_carry__0_i_4_n_0;
  wire spiStateReg1_carry__0_n_0;
  wire spiStateReg1_carry__0_n_1;
  wire spiStateReg1_carry__0_n_2;
  wire spiStateReg1_carry__0_n_3;
  wire spiStateReg1_carry__1_i_1_n_0;
  wire spiStateReg1_carry__1_i_2_n_0;
  wire spiStateReg1_carry__1_i_3_n_0;
  wire spiStateReg1_carry__1_i_4_n_0;
  wire spiStateReg1_carry__1_n_0;
  wire spiStateReg1_carry__1_n_1;
  wire spiStateReg1_carry__1_n_2;
  wire spiStateReg1_carry__1_n_3;
  wire spiStateReg1_carry__2_i_1_n_0;
  wire spiStateReg1_carry__2_i_2_n_0;
  wire spiStateReg1_carry__2_i_3_n_0;
  wire spiStateReg1_carry__2_n_1;
  wire spiStateReg1_carry__2_n_2;
  wire spiStateReg1_carry__2_n_3;
  wire spiStateReg1_carry_i_1_n_0;
  wire spiStateReg1_carry_i_2_n_0;
  wire spiStateReg1_carry_i_3_n_0;
  wire spiStateReg1_carry_i_4_n_0;
  wire spiStateReg1_carry_i_5_n_0;
  wire spiStateReg1_carry_i_6_n_0;
  wire spiStateReg1_carry_n_0;
  wire spiStateReg1_carry_n_1;
  wire spiStateReg1_carry_n_2;
  wire spiStateReg1_carry_n_3;
  wire [6:0]spiTx;
  wire \spiTx[0]_i_1_n_0 ;
  wire \spiTx[1]_i_1_n_0 ;
  wire \spiTx[2]_i_1_n_0 ;
  wire \spiTx[3]_i_1_n_0 ;
  wire \spiTx[4]_i_1_n_0 ;
  wire \spiTx[5]_i_1_n_0 ;
  wire \spiTx[6]_i_1_n_0 ;
  wire \spiTx[7]_i_1_n_0 ;
  wire \spiTx[7]_i_2_n_0 ;
  wire \spiTx_reg_n_0_[7] ;
  wire [2:0]stateCode;
  wire [4:0]stateReg;
  wire stateReg1_carry__0_i_1_n_0;
  wire stateReg1_carry__0_i_2_n_0;
  wire stateReg1_carry__0_i_3_n_0;
  wire stateReg1_carry__0_i_4_n_0;
  wire stateReg1_carry__0_i_5_n_0;
  wire stateReg1_carry__0_n_0;
  wire stateReg1_carry__0_n_1;
  wire stateReg1_carry__0_n_2;
  wire stateReg1_carry__0_n_3;
  wire stateReg1_carry__1_i_1_n_0;
  wire stateReg1_carry__1_i_2_n_0;
  wire stateReg1_carry__1_i_3_n_0;
  wire stateReg1_carry__1_i_4_n_0;
  wire stateReg1_carry__1_n_0;
  wire stateReg1_carry__1_n_1;
  wire stateReg1_carry__1_n_2;
  wire stateReg1_carry__1_n_3;
  wire stateReg1_carry__2_i_1_n_0;
  wire stateReg1_carry__2_i_2_n_0;
  wire stateReg1_carry__2_i_3_n_0;
  wire stateReg1_carry__2_i_4_n_0;
  wire stateReg1_carry__2_n_0;
  wire stateReg1_carry__2_n_1;
  wire stateReg1_carry__2_n_2;
  wire stateReg1_carry__2_n_3;
  wire stateReg1_carry_i_1_n_0;
  wire stateReg1_carry_i_2_n_0;
  wire stateReg1_carry_i_3_n_0;
  wire stateReg1_carry_i_4_n_0;
  wire stateReg1_carry_i_5_n_0;
  wire stateReg1_carry_i_6_n_0;
  wire stateReg1_carry_i_7_n_0;
  wire stateReg1_carry_n_0;
  wire stateReg1_carry_n_1;
  wire stateReg1_carry_n_2;
  wire stateReg1_carry_n_3;
  wire \stateReg1_inferred__0/i__carry__0_n_0 ;
  wire \stateReg1_inferred__0/i__carry__0_n_1 ;
  wire \stateReg1_inferred__0/i__carry__0_n_2 ;
  wire \stateReg1_inferred__0/i__carry__0_n_3 ;
  wire \stateReg1_inferred__0/i__carry__1_n_0 ;
  wire \stateReg1_inferred__0/i__carry__1_n_1 ;
  wire \stateReg1_inferred__0/i__carry__1_n_2 ;
  wire \stateReg1_inferred__0/i__carry__1_n_3 ;
  wire \stateReg1_inferred__0/i__carry__2_n_2 ;
  wire \stateReg1_inferred__0/i__carry__2_n_3 ;
  wire \stateReg1_inferred__0/i__carry_n_0 ;
  wire \stateReg1_inferred__0/i__carry_n_1 ;
  wire \stateReg1_inferred__0/i__carry_n_2 ;
  wire \stateReg1_inferred__0/i__carry_n_3 ;
  wire \stateReg1_inferred__1/i__carry__0_n_0 ;
  wire \stateReg1_inferred__1/i__carry__0_n_1 ;
  wire \stateReg1_inferred__1/i__carry__0_n_2 ;
  wire \stateReg1_inferred__1/i__carry__0_n_3 ;
  wire \stateReg1_inferred__1/i__carry__1_n_0 ;
  wire \stateReg1_inferred__1/i__carry__1_n_1 ;
  wire \stateReg1_inferred__1/i__carry__1_n_2 ;
  wire \stateReg1_inferred__1/i__carry__1_n_3 ;
  wire \stateReg1_inferred__1/i__carry__2_n_1 ;
  wire \stateReg1_inferred__1/i__carry__2_n_2 ;
  wire \stateReg1_inferred__1/i__carry__2_n_3 ;
  wire \stateReg1_inferred__1/i__carry_n_0 ;
  wire \stateReg1_inferred__1/i__carry_n_1 ;
  wire \stateReg1_inferred__1/i__carry_n_2 ;
  wire \stateReg1_inferred__1/i__carry_n_3 ;
  wire \stateReg1_inferred__2/i__carry__0_n_0 ;
  wire \stateReg1_inferred__2/i__carry__0_n_1 ;
  wire \stateReg1_inferred__2/i__carry__0_n_2 ;
  wire \stateReg1_inferred__2/i__carry__0_n_3 ;
  wire \stateReg1_inferred__2/i__carry__1_n_0 ;
  wire \stateReg1_inferred__2/i__carry__1_n_1 ;
  wire \stateReg1_inferred__2/i__carry__1_n_2 ;
  wire \stateReg1_inferred__2/i__carry__1_n_3 ;
  wire \stateReg1_inferred__2/i__carry__2_n_2 ;
  wire \stateReg1_inferred__2/i__carry__2_n_3 ;
  wire \stateReg1_inferred__2/i__carry_n_0 ;
  wire \stateReg1_inferred__2/i__carry_n_1 ;
  wire \stateReg1_inferred__2/i__carry_n_2 ;
  wire \stateReg1_inferred__2/i__carry_n_3 ;
  wire [3:0]stateReg__0;
  wire [2:0]state_code;
  wire [18:16]tempBcd;
  wire [7:4]tempBcd1_out;
  wire [15:12]tempBcd3_out;
  wire [31:0]waitCount;
  wire \waitCount[0]_i_1_n_0 ;
  wire \waitCount[0]_i_2_n_0 ;
  wire \waitCount[10]_i_1_n_0 ;
  wire \waitCount[10]_i_2_n_0 ;
  wire \waitCount[11]_i_1_n_0 ;
  wire \waitCount[11]_i_2_n_0 ;
  wire \waitCount[12]_i_1_n_0 ;
  wire \waitCount[12]_i_3_n_0 ;
  wire \waitCount[13]_i_1_n_0 ;
  wire \waitCount[13]_i_2_n_0 ;
  wire \waitCount[14]_i_1_n_0 ;
  wire \waitCount[14]_i_2_n_0 ;
  wire \waitCount[15]_i_1_n_0 ;
  wire \waitCount[15]_i_2_n_0 ;
  wire \waitCount[16]_i_1_n_0 ;
  wire \waitCount[16]_i_3_n_0 ;
  wire \waitCount[17]_i_1_n_0 ;
  wire \waitCount[17]_i_2_n_0 ;
  wire \waitCount[18]_i_1_n_0 ;
  wire \waitCount[18]_i_2_n_0 ;
  wire \waitCount[19]_i_1_n_0 ;
  wire \waitCount[19]_i_2_n_0 ;
  wire \waitCount[1]_i_1_n_0 ;
  wire \waitCount[1]_i_2_n_0 ;
  wire \waitCount[20]_i_1_n_0 ;
  wire \waitCount[20]_i_3_n_0 ;
  wire \waitCount[21]_i_1_n_0 ;
  wire \waitCount[21]_i_2_n_0 ;
  wire \waitCount[22]_i_1_n_0 ;
  wire \waitCount[22]_i_2_n_0 ;
  wire \waitCount[23]_i_1_n_0 ;
  wire \waitCount[23]_i_2_n_0 ;
  wire \waitCount[24]_i_1_n_0 ;
  wire \waitCount[24]_i_3_n_0 ;
  wire \waitCount[25]_i_1_n_0 ;
  wire \waitCount[25]_i_2_n_0 ;
  wire \waitCount[26]_i_1_n_0 ;
  wire \waitCount[26]_i_2_n_0 ;
  wire \waitCount[27]_i_1_n_0 ;
  wire \waitCount[27]_i_2_n_0 ;
  wire \waitCount[28]_i_1_n_0 ;
  wire \waitCount[28]_i_3_n_0 ;
  wire \waitCount[29]_i_1_n_0 ;
  wire \waitCount[29]_i_2_n_0 ;
  wire \waitCount[2]_i_1_n_0 ;
  wire \waitCount[2]_i_2_n_0 ;
  wire \waitCount[30]_i_1_n_0 ;
  wire \waitCount[30]_i_2_n_0 ;
  wire \waitCount[31]_i_1_n_0 ;
  wire \waitCount[31]_i_2_n_0 ;
  wire \waitCount[31]_i_3_n_0 ;
  wire \waitCount[31]_i_5_n_0 ;
  wire \waitCount[3]_i_1_n_0 ;
  wire \waitCount[3]_i_2_n_0 ;
  wire \waitCount[4]_i_1_n_0 ;
  wire \waitCount[4]_i_3_n_0 ;
  wire \waitCount[5]_i_1_n_0 ;
  wire \waitCount[5]_i_2_n_0 ;
  wire \waitCount[6]_i_1_n_0 ;
  wire \waitCount[6]_i_2_n_0 ;
  wire \waitCount[7]_i_1_n_0 ;
  wire \waitCount[7]_i_2_n_0 ;
  wire \waitCount[8]_i_1_n_0 ;
  wire \waitCount[8]_i_3_n_0 ;
  wire \waitCount[9]_i_1_n_0 ;
  wire \waitCount[9]_i_2_n_0 ;
  wire \waitCount_reg[12]_i_2_n_0 ;
  wire \waitCount_reg[12]_i_2_n_1 ;
  wire \waitCount_reg[12]_i_2_n_2 ;
  wire \waitCount_reg[12]_i_2_n_3 ;
  wire \waitCount_reg[16]_i_2_n_0 ;
  wire \waitCount_reg[16]_i_2_n_1 ;
  wire \waitCount_reg[16]_i_2_n_2 ;
  wire \waitCount_reg[16]_i_2_n_3 ;
  wire \waitCount_reg[20]_i_2_n_0 ;
  wire \waitCount_reg[20]_i_2_n_1 ;
  wire \waitCount_reg[20]_i_2_n_2 ;
  wire \waitCount_reg[20]_i_2_n_3 ;
  wire \waitCount_reg[24]_i_2_n_0 ;
  wire \waitCount_reg[24]_i_2_n_1 ;
  wire \waitCount_reg[24]_i_2_n_2 ;
  wire \waitCount_reg[24]_i_2_n_3 ;
  wire \waitCount_reg[28]_i_2_n_0 ;
  wire \waitCount_reg[28]_i_2_n_1 ;
  wire \waitCount_reg[28]_i_2_n_2 ;
  wire \waitCount_reg[28]_i_2_n_3 ;
  wire \waitCount_reg[31]_i_4_n_2 ;
  wire \waitCount_reg[31]_i_4_n_3 ;
  wire \waitCount_reg[4]_i_2_n_0 ;
  wire \waitCount_reg[4]_i_2_n_1 ;
  wire \waitCount_reg[4]_i_2_n_2 ;
  wire \waitCount_reg[4]_i_2_n_3 ;
  wire \waitCount_reg[8]_i_2_n_0 ;
  wire \waitCount_reg[8]_i_2_n_1 ;
  wire \waitCount_reg[8]_i_2_n_2 ;
  wire \waitCount_reg[8]_i_2_n_3 ;
  wire [3:2]\NLW_refreshCount_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:3]\NLW_refreshCount_reg[31]_i_3_O_UNCONNECTED ;
  wire [3:2]NLW_spiCountReg0_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_spiCountReg0_carry__6_O_UNCONNECTED;
  wire [3:0]NLW_spiStateReg1_carry_O_UNCONNECTED;
  wire [3:0]NLW_spiStateReg1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_spiStateReg1_carry__1_O_UNCONNECTED;
  wire [3:3]NLW_spiStateReg1_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_spiStateReg1_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__2_O_UNCONNECTED;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:2]\NLW_stateReg1_inferred__0/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__1/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__1/i__carry__1_O_UNCONNECTED ;
  wire [3:3]\NLW_stateReg1_inferred__1/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__1/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED ;
  wire [3:2]\NLW_stateReg1_inferred__2/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED ;
  wire [3:2]\NLW_waitCount_reg[31]_i_4_CO_UNCONNECTED ;
  wire [3:3]\NLW_waitCount_reg[31]_i_4_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'hFFFEAAAA)) 
    \FSM_onehot_spiStateReg[1]_i_1 
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I1(\spiBitReg_reg_n_0_[0] ),
        .I2(\spiBitReg_reg_n_0_[2] ),
        .I3(\spiBitReg_reg_n_0_[1] ),
        .I4(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .O(\FSM_onehot_spiStateReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888FFFFFFF8)) 
    \FSM_onehot_spiStateReg[3]_i_1 
       (.I0(spiStart_reg_n_0),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I4(\FSM_onehot_spiStateReg_reg_n_0_[3] ),
        .I5(spiStateReg1_carry__2_n_1),
        .O(\FSM_onehot_spiStateReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \FSM_onehot_spiStateReg[3]_i_2 
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I1(\spiBitReg_reg_n_0_[1] ),
        .I2(\spiBitReg_reg_n_0_[2] ),
        .I3(\spiBitReg_reg_n_0_[0] ),
        .O(\FSM_onehot_spiStateReg[3]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_spiStateReg_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_spiStateReg[3]_i_1_n_0 ),
        .D(\FSM_onehot_spiStateReg_reg_n_0_[3] ),
        .Q(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .S(rst));
  (* FSM_ENCODED_STATES = "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_spiStateReg_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_spiStateReg[3]_i_1_n_0 ),
        .D(\FSM_onehot_spiStateReg[1]_i_1_n_0 ),
        .Q(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_spiStateReg_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_spiStateReg[3]_i_1_n_0 ),
        .D(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .Q(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_spiStateReg_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_spiStateReg[3]_i_1_n_0 ),
        .D(\FSM_onehot_spiStateReg[3]_i_2_n_0 ),
        .Q(\FSM_onehot_spiStateReg_reg_n_0_[3] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \FSM_sequential_convertTarget[0]_i_1 
       (.I0(convertBitCount_reg[3]),
        .I1(convertBitCount_reg[2]),
        .I2(convertBitCount_reg[0]),
        .I3(convertBitCount_reg[1]),
        .I4(convertState),
        .I5(convertTarget__0[0]),
        .O(\FSM_sequential_convertTarget[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    \FSM_sequential_convertTarget[1]_i_1 
       (.I0(convertTarget__0[0]),
        .I1(convertState),
        .I2(\FSM_sequential_convertTarget[1]_i_2_n_0 ),
        .I3(convertBitCount_reg[2]),
        .I4(convertBitCount_reg[3]),
        .I5(convertTarget__0[1]),
        .O(\FSM_sequential_convertTarget[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \FSM_sequential_convertTarget[1]_i_2 
       (.I0(convertBitCount_reg[1]),
        .I1(convertBitCount_reg[0]),
        .O(\FSM_sequential_convertTarget[1]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "convertscore:00,convertlast:01,converthigh:10,convertlines:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_convertTarget_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_convertTarget[0]_i_1_n_0 ),
        .Q(convertTarget__0[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "convertscore:00,convertlast:01,converthigh:10,convertlines:11" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_convertTarget_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_convertTarget[1]_i_1_n_0 ),
        .Q(convertTarget__0[1]),
        .R(rst));
  LUT4 #(
    .INIT(16'h80BF)) 
    \FSM_sequential_stateReg[0]_i_1 
       (.I0(\FSM_sequential_stateReg[0]_i_2_n_0 ),
        .I1(stateReg[3]),
        .I2(stateReg[4]),
        .I3(stateReg[0]),
        .O(stateReg__0[0]));
  LUT6 #(
    .INIT(64'hBF000000BFFFFFFF)) 
    \FSM_sequential_stateReg[0]_i_2 
       (.I0(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I1(in29[0]),
        .I2(in29[1]),
        .I3(stateReg[1]),
        .I4(stateReg[2]),
        .I5(stateReg[0]),
        .O(\FSM_sequential_stateReg[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00FF7F00)) 
    \FSM_sequential_stateReg[1]_i_1 
       (.I0(stateReg[2]),
        .I1(stateReg[3]),
        .I2(stateReg[4]),
        .I3(stateReg[1]),
        .I4(stateReg[0]),
        .O(stateReg__0[1]));
  LUT6 #(
    .INIT(64'h8ABABA8ABA8ABA8A)) 
    \FSM_sequential_stateReg[2]_i_1 
       (.I0(\FSM_sequential_stateReg[2]_i_2_n_0 ),
        .I1(stateReg[3]),
        .I2(stateReg[4]),
        .I3(stateReg[2]),
        .I4(stateReg[1]),
        .I5(stateReg[0]),
        .O(stateReg__0[2]));
  LUT6 #(
    .INIT(64'h8B8BBB88BBBB8888)) 
    \FSM_sequential_stateReg[2]_i_2 
       (.I0(\FSM_sequential_stateReg[2]_i_3_n_0 ),
        .I1(\FSM_sequential_stateReg[2]_i_4_n_0 ),
        .I2(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I3(stateReg[0]),
        .I4(stateReg[2]),
        .I5(stateReg[1]),
        .O(\FSM_sequential_stateReg[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0FF0B0F0)) 
    \FSM_sequential_stateReg[2]_i_3 
       (.I0(stateReg[3]),
        .I1(\initIndex[4]_i_3_n_0 ),
        .I2(stateReg[2]),
        .I3(stateReg[1]),
        .I4(stateReg[0]),
        .O(\FSM_sequential_stateReg[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h5D)) 
    \FSM_sequential_stateReg[2]_i_4 
       (.I0(stateReg[4]),
        .I1(stateReg[2]),
        .I2(stateReg[3]),
        .O(\FSM_sequential_stateReg[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'hDAAAAAAA)) 
    \FSM_sequential_stateReg[3]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[4]),
        .I2(stateReg[2]),
        .I3(stateReg[0]),
        .I4(stateReg[1]),
        .O(stateReg__0[3]));
  LUT5 #(
    .INIT(32'hFFFEAAFE)) 
    \FSM_sequential_stateReg[4]_i_1 
       (.I0(\FSM_sequential_stateReg[4]_i_3_n_0 ),
        .I1(\FSM_sequential_stateReg[4]_i_4_n_0 ),
        .I2(\FSM_sequential_stateReg[4]_i_5_n_0 ),
        .I3(stateReg[4]),
        .I4(\FSM_sequential_stateReg[4]_i_6_n_0 ),
        .O(\FSM_sequential_stateReg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF5FF8800FFFF0000)) 
    \FSM_sequential_stateReg[4]_i_2 
       (.I0(stateReg[1]),
        .I1(stateReg[0]),
        .I2(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I3(stateReg[2]),
        .I4(stateReg[4]),
        .I5(stateReg[3]),
        .O(\FSM_sequential_stateReg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h300C3C3034C4C404)) 
    \FSM_sequential_stateReg[4]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(stateReg[1]),
        .I3(stateReg[3]),
        .I4(spiBusy_reg_n_0),
        .I5(stateReg[2]),
        .O(\FSM_sequential_stateReg[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h80B03C3C)) 
    \FSM_sequential_stateReg[4]_i_4 
       (.I0(spiBusy_reg_n_0),
        .I1(stateReg[1]),
        .I2(stateReg[3]),
        .I3(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I4(stateReg[2]),
        .O(\FSM_sequential_stateReg[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00004444CCCC3303)) 
    \FSM_sequential_stateReg[4]_i_5 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(stateReg[2]),
        .I4(stateReg[3]),
        .I5(stateReg[1]),
        .O(\FSM_sequential_stateReg[4]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h3EDA3B5F)) 
    \FSM_sequential_stateReg[4]_i_6 
       (.I0(stateReg[1]),
        .I1(stateReg[2]),
        .I2(stateReg[0]),
        .I3(stateReg[3]),
        .I4(spiBusy_reg_n_0),
        .O(\FSM_sequential_stateReg[4]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \FSM_sequential_stateReg[4]_i_7 
       (.I0(\FSM_sequential_stateReg[4]_i_8_n_0 ),
        .I1(\byteIndex_reg_n_0_[0] ),
        .O(\FSM_sequential_stateReg[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \FSM_sequential_stateReg[4]_i_8 
       (.I0(\byteIndex_reg_n_0_[2] ),
        .I1(\byteIndex_reg_n_0_[1] ),
        .I2(\byteIndex_reg_n_0_[5] ),
        .I3(\byteIndex_reg_n_0_[6] ),
        .I4(\byteIndex_reg_n_0_[3] ),
        .I5(\byteIndex_reg_n_0_[4] ),
        .O(\FSM_sequential_stateReg[4]_i_8_n_0 ));
  (* FSM_ENCODED_STATES = "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[0] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[4]_i_1_n_0 ),
        .D(stateReg__0[0]),
        .Q(stateReg[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[1] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[4]_i_1_n_0 ),
        .D(stateReg__0[1]),
        .Q(stateReg[1]),
        .R(rst));
  (* FSM_ENCODED_STATES = "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[2] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[4]_i_1_n_0 ),
        .D(stateReg__0[2]),
        .Q(stateReg[2]),
        .R(rst));
  (* FSM_ENCODED_STATES = "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[3] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[4]_i_1_n_0 ),
        .D(stateReg__0[3]),
        .Q(stateReg[3]),
        .R(rst));
  (* FSM_ENCODED_STATES = "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[4] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_stateReg[4]_i_2_n_0 ),
        .Q(stateReg[4]),
        .R(rst));
  LUT6 #(
    .INIT(64'h0C0C5C0C0C0C0C0C)) 
    \byteIndex[0]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex_reg_n_0_[0] ),
        .I5(stateReg[1]),
        .O(byteIndex[0]));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \byteIndex[1]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex[1]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(byteIndex[1]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \byteIndex[1]_i_2 
       (.I0(\byteIndex_reg_n_0_[0] ),
        .I1(\byteIndex_reg_n_0_[1] ),
        .O(\byteIndex[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \byteIndex[2]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex[2]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(byteIndex[2]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \byteIndex[2]_i_2 
       (.I0(\byteIndex_reg_n_0_[0] ),
        .I1(\byteIndex_reg_n_0_[1] ),
        .I2(\byteIndex_reg_n_0_[2] ),
        .O(\byteIndex[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \byteIndex[3]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex[3]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(byteIndex[3]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \byteIndex[3]_i_2 
       (.I0(\byteIndex_reg_n_0_[1] ),
        .I1(\byteIndex_reg_n_0_[0] ),
        .I2(\byteIndex_reg_n_0_[2] ),
        .I3(\byteIndex_reg_n_0_[3] ),
        .O(\byteIndex[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \byteIndex[4]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex[4]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(byteIndex[4]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \byteIndex[4]_i_2 
       (.I0(\byteIndex_reg_n_0_[2] ),
        .I1(\byteIndex_reg_n_0_[0] ),
        .I2(\byteIndex_reg_n_0_[1] ),
        .I3(\byteIndex_reg_n_0_[3] ),
        .I4(\byteIndex_reg_n_0_[4] ),
        .O(\byteIndex[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \byteIndex[5]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex[5]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(byteIndex[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \byteIndex[5]_i_2 
       (.I0(\byteIndex_reg_n_0_[3] ),
        .I1(\byteIndex_reg_n_0_[1] ),
        .I2(\byteIndex_reg_n_0_[0] ),
        .I3(\byteIndex_reg_n_0_[2] ),
        .I4(\byteIndex_reg_n_0_[4] ),
        .I5(\byteIndex_reg_n_0_[5] ),
        .O(\byteIndex[5]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \byteIndex[6]_i_1 
       (.I0(\byteIndex[6]_i_3_n_0 ),
        .I1(stateReg[0]),
        .I2(\byteIndex[6]_i_4_n_0 ),
        .O(\byteIndex[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \byteIndex[6]_i_2 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\byteIndex[6]_i_5_n_0 ),
        .I5(stateReg[1]),
        .O(byteIndex[6]));
  LUT5 #(
    .INIT(32'h00000040)) 
    \byteIndex[6]_i_3 
       (.I0(stateReg[4]),
        .I1(stateReg[3]),
        .I2(stateReg[1]),
        .I3(stateReg[2]),
        .I4(spiBusy_reg_n_0),
        .O(\byteIndex[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA000A00000200A20)) 
    \byteIndex[6]_i_4 
       (.I0(stateReg[3]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[4]),
        .I3(stateReg[2]),
        .I4(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I5(stateReg[1]),
        .O(\byteIndex[6]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \byteIndex[6]_i_5 
       (.I0(\byteIndex[6]_i_6_n_0 ),
        .I1(\byteIndex_reg_n_0_[5] ),
        .I2(\byteIndex_reg_n_0_[6] ),
        .O(\byteIndex[6]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \byteIndex[6]_i_6 
       (.I0(\byteIndex_reg_n_0_[4] ),
        .I1(\byteIndex_reg_n_0_[2] ),
        .I2(\byteIndex_reg_n_0_[0] ),
        .I3(\byteIndex_reg_n_0_[1] ),
        .I4(\byteIndex_reg_n_0_[3] ),
        .O(\byteIndex[6]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[0] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[0]),
        .Q(\byteIndex_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[1] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[1]),
        .Q(\byteIndex_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[2] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[2]),
        .Q(\byteIndex_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[3] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[3]),
        .Q(\byteIndex_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[4] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[4]),
        .Q(\byteIndex_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[5] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[5]),
        .Q(\byteIndex_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndex_reg[6] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(byteIndex[6]),
        .Q(\byteIndex_reg_n_0_[6] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charColumn[0]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charColumn[0]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charColumn[0]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'h07)) 
    \charColumn[0]_i_2 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[0] ),
        .O(\charColumn[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charColumn[1]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charColumn[1]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charColumn[1]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \charColumn[1]_i_2 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[0] ),
        .O(\charColumn[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charColumn[2]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charColumn[2]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charColumn[2]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'h42)) 
    \charColumn[2]_i_2 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[1] ),
        .O(\charColumn[2]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \charColumn_reg[0] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(charColumn[0]),
        .Q(\charColumn_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \charColumn_reg[1] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(charColumn[1]),
        .Q(\charColumn_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \charColumn_reg[2] 
       (.C(clk),
        .CE(\byteIndex[6]_i_1_n_0 ),
        .D(charColumn[2]),
        .Q(\charColumn_reg_n_0_[2] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charIndex[0]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charIndex[0]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charIndex[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0000557F)) 
    \charIndex[0]_i_2 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\charIndex[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charIndex[1]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charIndex[1]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charIndex[1]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h00575700)) 
    \charIndex[1]_i_2 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .O(\charIndex[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charIndex[2]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charIndex[2]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charIndex[2]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h07505070)) 
    \charIndex[2]_i_2 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\charIndex[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charIndex[3]_i_1 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charIndex[3]_i_2_n_0 ),
        .I5(stateReg[1]),
        .O(charIndex[3]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h14444444)) 
    \charIndex[3]_i_2 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .O(\charIndex[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \charIndex[4]_i_1 
       (.I0(\byteIndex[6]_i_3_n_0 ),
        .I1(stateReg[0]),
        .I2(\charIndex[4]_i_3_n_0 ),
        .I3(stateReg[1]),
        .I4(\charIndex[4]_i_4_n_0 ),
        .O(\charIndex[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5C0C0C0C0C0C0C0C)) 
    \charIndex[4]_i_2 
       (.I0(stateReg[0]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I4(\charIndex[4]_i_5_n_0 ),
        .I5(stateReg[1]),
        .O(charIndex[4]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h88080000)) 
    \charIndex[4]_i_3 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .I3(\dataByteReg[6]_i_3_n_0 ),
        .I4(stateReg[4]),
        .O(\charIndex[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h04340000)) 
    \charIndex[4]_i_4 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(stateReg[2]),
        .I2(stateReg[4]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[3]),
        .O(\charIndex[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h40022222)) 
    \charIndex[4]_i_5 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .O(\charIndex[4]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \charIndex_reg[0] 
       (.C(clk),
        .CE(\charIndex[4]_i_1_n_0 ),
        .D(charIndex[0]),
        .Q(\charIndex_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \charIndex_reg[1] 
       (.C(clk),
        .CE(\charIndex[4]_i_1_n_0 ),
        .D(charIndex[1]),
        .Q(\charIndex_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \charIndex_reg[2] 
       (.C(clk),
        .CE(\charIndex[4]_i_1_n_0 ),
        .D(charIndex[2]),
        .Q(\charIndex_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \charIndex_reg[3] 
       (.C(clk),
        .CE(\charIndex[4]_i_1_n_0 ),
        .D(charIndex[3]),
        .Q(\charIndex_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \charIndex_reg[4] 
       (.C(clk),
        .CE(\charIndex[4]_i_1_n_0 ),
        .D(charIndex[4]),
        .Q(\charIndex_reg_n_0_[4] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'hC2C6)) 
    \convertBcd[10]_i_1 
       (.I0(convertBcd[11]),
        .I1(convertBcd[9]),
        .I2(convertBcd[8]),
        .I3(convertBcd[10]),
        .O(\convertBcd[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'h03A8)) 
    \convertBcd[11]_i_1 
       (.I0(convertBcd[11]),
        .I1(convertBcd[9]),
        .I2(convertBcd[8]),
        .I3(convertBcd[10]),
        .O(\convertBcd[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h56AA)) 
    \convertBcd[12]_i_1 
       (.I0(convertBcd[11]),
        .I1(convertBcd[9]),
        .I2(convertBcd[8]),
        .I3(convertBcd[10]),
        .O(\convertBcd[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT4 #(
    .INIT(16'h05F8)) 
    \convertBcd[13]_i_1 
       (.I0(convertBcd[14]),
        .I1(convertBcd[13]),
        .I2(convertBcd[15]),
        .I3(convertBcd[12]),
        .O(tempBcd3_out[12]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT4 #(
    .INIT(16'hC2C6)) 
    \convertBcd[14]_i_1 
       (.I0(convertBcd[15]),
        .I1(convertBcd[13]),
        .I2(convertBcd[12]),
        .I3(convertBcd[14]),
        .O(tempBcd3_out[13]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT4 #(
    .INIT(16'h03A8)) 
    \convertBcd[15]_i_1 
       (.I0(convertBcd[15]),
        .I1(convertBcd[13]),
        .I2(convertBcd[12]),
        .I3(convertBcd[14]),
        .O(tempBcd3_out[14]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT4 #(
    .INIT(16'h56AA)) 
    \convertBcd[16]_i_1 
       (.I0(convertBcd[15]),
        .I1(convertBcd[13]),
        .I2(convertBcd[12]),
        .I3(convertBcd[14]),
        .O(tempBcd3_out[15]));
  LUT4 #(
    .INIT(16'h05F8)) 
    \convertBcd[17]_i_1 
       (.I0(convertBcd[18]),
        .I1(convertBcd[17]),
        .I2(convertBcd[19]),
        .I3(convertBcd[16]),
        .O(tempBcd[16]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT4 #(
    .INIT(16'hC2C6)) 
    \convertBcd[18]_i_1 
       (.I0(convertBcd[19]),
        .I1(convertBcd[17]),
        .I2(convertBcd[16]),
        .I3(convertBcd[18]),
        .O(tempBcd[17]));
  LUT2 #(
    .INIT(4'hB)) 
    \convertBcd[19]_i_1 
       (.I0(rst),
        .I1(convertState),
        .O(\convertBcd[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT4 #(
    .INIT(16'h03A8)) 
    \convertBcd[19]_i_2 
       (.I0(convertBcd[19]),
        .I1(convertBcd[17]),
        .I2(convertBcd[16]),
        .I3(convertBcd[18]),
        .O(tempBcd[18]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h05F8)) 
    \convertBcd[1]_i_1 
       (.I0(convertBcd[2]),
        .I1(convertBcd[1]),
        .I2(convertBcd[3]),
        .I3(convertBcd[0]),
        .O(\convertBcd[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'hC2C6)) 
    \convertBcd[2]_i_1 
       (.I0(convertBcd[3]),
        .I1(convertBcd[1]),
        .I2(convertBcd[0]),
        .I3(convertBcd[2]),
        .O(\convertBcd[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'h03A8)) 
    \convertBcd[3]_i_1 
       (.I0(convertBcd[3]),
        .I1(convertBcd[1]),
        .I2(convertBcd[0]),
        .I3(convertBcd[2]),
        .O(\convertBcd[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h56AA)) 
    \convertBcd[4]_i_1 
       (.I0(convertBcd[3]),
        .I1(convertBcd[1]),
        .I2(convertBcd[0]),
        .I3(convertBcd[2]),
        .O(\convertBcd[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h05F8)) 
    \convertBcd[5]_i_1 
       (.I0(convertBcd[6]),
        .I1(convertBcd[5]),
        .I2(convertBcd[7]),
        .I3(convertBcd[4]),
        .O(tempBcd1_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT4 #(
    .INIT(16'hC2C6)) 
    \convertBcd[6]_i_1 
       (.I0(convertBcd[7]),
        .I1(convertBcd[5]),
        .I2(convertBcd[4]),
        .I3(convertBcd[6]),
        .O(tempBcd1_out[5]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT4 #(
    .INIT(16'h03A8)) 
    \convertBcd[7]_i_1 
       (.I0(convertBcd[7]),
        .I1(convertBcd[5]),
        .I2(convertBcd[4]),
        .I3(convertBcd[6]),
        .O(tempBcd1_out[6]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h56AA)) 
    \convertBcd[8]_i_1 
       (.I0(convertBcd[7]),
        .I1(convertBcd[5]),
        .I2(convertBcd[4]),
        .I3(convertBcd[6]),
        .O(tempBcd1_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h05F8)) 
    \convertBcd[9]_i_1 
       (.I0(convertBcd[10]),
        .I1(convertBcd[9]),
        .I2(convertBcd[11]),
        .I3(convertBcd[8]),
        .O(\convertBcd[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin_reg_n_0_[15] ),
        .Q(convertBcd[0]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[10]_i_1_n_0 ),
        .Q(convertBcd[10]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[11]_i_1_n_0 ),
        .Q(convertBcd[11]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[12]_i_1_n_0 ),
        .Q(convertBcd[12]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd3_out[12]),
        .Q(convertBcd[13]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd3_out[13]),
        .Q(convertBcd[14]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd3_out[14]),
        .Q(convertBcd[15]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd3_out[15]),
        .Q(convertBcd[16]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd[16]),
        .Q(convertBcd[17]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd[17]),
        .Q(convertBcd[18]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd[18]),
        .Q(convertBcd[19]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[1]_i_1_n_0 ),
        .Q(convertBcd[1]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[2]_i_1_n_0 ),
        .Q(convertBcd[2]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[3]_i_1_n_0 ),
        .Q(convertBcd[3]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[4]_i_1_n_0 ),
        .Q(convertBcd[4]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd1_out[4]),
        .Q(convertBcd[5]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd1_out[5]),
        .Q(convertBcd[6]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd1_out[6]),
        .Q(convertBcd[7]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(tempBcd1_out[7]),
        .Q(convertBcd[8]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBcd_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBcd[9]_i_1_n_0 ),
        .Q(convertBcd[9]),
        .R(\convertBcd[19]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \convertBin[0]_i_1 
       (.I0(\convertBin[0]_i_2_n_0 ),
        .I1(convertState),
        .I2(rst),
        .O(\convertBin[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[0]_i_2 
       (.I0(lines_in[0]),
        .I1(last_score_in[0]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[0]),
        .I4(convertTarget__0[1]),
        .I5(score_in[0]),
        .O(\convertBin[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[10]_i_1 
       (.I0(\convertBin_reg_n_0_[9] ),
        .I1(convertState),
        .I2(convertBin0_in[10]),
        .O(\convertBin[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \convertBin[10]_i_2 
       (.I0(last_score_in[10]),
        .I1(convertTarget__0[0]),
        .I2(high_score_in[10]),
        .I3(convertTarget__0[1]),
        .I4(score_in[10]),
        .O(convertBin0_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[11]_i_1 
       (.I0(\convertBin_reg_n_0_[10] ),
        .I1(convertState),
        .I2(convertBin0_in[11]),
        .O(\convertBin[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \convertBin[11]_i_2 
       (.I0(last_score_in[11]),
        .I1(convertTarget__0[0]),
        .I2(high_score_in[11]),
        .I3(convertTarget__0[1]),
        .I4(score_in[11]),
        .O(convertBin0_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[12]_i_1 
       (.I0(\convertBin_reg_n_0_[11] ),
        .I1(convertState),
        .I2(convertBin0_in[12]),
        .O(\convertBin[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \convertBin[12]_i_2 
       (.I0(last_score_in[12]),
        .I1(convertTarget__0[0]),
        .I2(high_score_in[12]),
        .I3(convertTarget__0[1]),
        .I4(score_in[12]),
        .O(convertBin0_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[13]_i_1 
       (.I0(\convertBin_reg_n_0_[12] ),
        .I1(convertState),
        .I2(convertBin0_in[13]),
        .O(\convertBin[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \convertBin[13]_i_2 
       (.I0(last_score_in[13]),
        .I1(convertTarget__0[0]),
        .I2(high_score_in[13]),
        .I3(convertTarget__0[1]),
        .I4(score_in[13]),
        .O(convertBin0_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[14]_i_1 
       (.I0(\convertBin_reg_n_0_[13] ),
        .I1(convertState),
        .I2(convertBin0_in[14]),
        .O(\convertBin[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \convertBin[14]_i_2 
       (.I0(last_score_in[14]),
        .I1(convertTarget__0[0]),
        .I2(high_score_in[14]),
        .I3(convertTarget__0[1]),
        .I4(score_in[14]),
        .O(convertBin0_in[14]));
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[15]_i_1 
       (.I0(\convertBin_reg_n_0_[14] ),
        .I1(convertState),
        .I2(convertBin0_in[15]),
        .O(\convertBin[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \convertBin[15]_i_2 
       (.I0(last_score_in[15]),
        .I1(convertTarget__0[0]),
        .I2(high_score_in[15]),
        .I3(convertTarget__0[1]),
        .I4(score_in[15]),
        .O(convertBin0_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[1]_i_1 
       (.I0(\convertBin_reg_n_0_[0] ),
        .I1(convertState),
        .I2(convertBin0_in[1]),
        .O(\convertBin[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[1]_i_2 
       (.I0(lines_in[1]),
        .I1(last_score_in[1]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[1]),
        .I4(convertTarget__0[1]),
        .I5(score_in[1]),
        .O(convertBin0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[2]_i_1 
       (.I0(\convertBin_reg_n_0_[1] ),
        .I1(convertState),
        .I2(convertBin0_in[2]),
        .O(\convertBin[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[2]_i_2 
       (.I0(lines_in[2]),
        .I1(last_score_in[2]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[2]),
        .I4(convertTarget__0[1]),
        .I5(score_in[2]),
        .O(convertBin0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[3]_i_1 
       (.I0(\convertBin_reg_n_0_[2] ),
        .I1(convertState),
        .I2(convertBin0_in[3]),
        .O(\convertBin[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[3]_i_2 
       (.I0(lines_in[3]),
        .I1(last_score_in[3]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[3]),
        .I4(convertTarget__0[1]),
        .I5(score_in[3]),
        .O(convertBin0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[4]_i_1 
       (.I0(\convertBin_reg_n_0_[3] ),
        .I1(convertState),
        .I2(convertBin0_in[4]),
        .O(\convertBin[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[4]_i_2 
       (.I0(lines_in[4]),
        .I1(last_score_in[4]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[4]),
        .I4(convertTarget__0[1]),
        .I5(score_in[4]),
        .O(convertBin0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[5]_i_1 
       (.I0(\convertBin_reg_n_0_[4] ),
        .I1(convertState),
        .I2(convertBin0_in[5]),
        .O(\convertBin[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[5]_i_2 
       (.I0(lines_in[5]),
        .I1(last_score_in[5]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[5]),
        .I4(convertTarget__0[1]),
        .I5(score_in[5]),
        .O(convertBin0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[6]_i_1 
       (.I0(\convertBin_reg_n_0_[5] ),
        .I1(convertState),
        .I2(convertBin0_in[6]),
        .O(\convertBin[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[6]_i_2 
       (.I0(lines_in[6]),
        .I1(last_score_in[6]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[6]),
        .I4(convertTarget__0[1]),
        .I5(score_in[6]),
        .O(convertBin0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[7]_i_1 
       (.I0(\convertBin_reg_n_0_[6] ),
        .I1(convertState),
        .I2(convertBin0_in[7]),
        .O(\convertBin[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[7]_i_2 
       (.I0(lines_in[7]),
        .I1(last_score_in[7]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[7]),
        .I4(convertTarget__0[1]),
        .I5(score_in[7]),
        .O(convertBin0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[8]_i_1 
       (.I0(\convertBin_reg_n_0_[7] ),
        .I1(convertState),
        .I2(convertBin0_in[8]),
        .O(\convertBin[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[8]_i_2 
       (.I0(lines_in[8]),
        .I1(last_score_in[8]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[8]),
        .I4(convertTarget__0[1]),
        .I5(score_in[8]),
        .O(convertBin0_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \convertBin[9]_i_1 
       (.I0(\convertBin_reg_n_0_[8] ),
        .I1(convertState),
        .I2(convertBin0_in[9]),
        .O(\convertBin[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \convertBin[9]_i_2 
       (.I0(lines_in[9]),
        .I1(last_score_in[9]),
        .I2(convertTarget__0[0]),
        .I3(high_score_in[9]),
        .I4(convertTarget__0[1]),
        .I5(score_in[9]),
        .O(convertBin0_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[0]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[10]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[11]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[12]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[12] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[13]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[14]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[15]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[1]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[2]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[3]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[4]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[5]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[6]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[7]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[8]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[8] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \convertBin_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\convertBin[9]_i_1_n_0 ),
        .Q(\convertBin_reg_n_0_[9] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \convertBitCount[0]_i_1 
       (.I0(convertBitCount_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \convertBitCount[1]_i_1 
       (.I0(convertBitCount_reg[0]),
        .I1(convertBitCount_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \convertBitCount[2]_i_1 
       (.I0(convertBitCount_reg[0]),
        .I1(convertBitCount_reg[1]),
        .I2(convertBitCount_reg[2]),
        .O(\convertBitCount[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \convertBitCount[3]_i_1 
       (.I0(convertBitCount_reg[3]),
        .I1(convertBitCount_reg[2]),
        .I2(convertBitCount_reg[0]),
        .I3(convertBitCount_reg[1]),
        .O(\convertBitCount[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \convertBitCount[3]_i_2 
       (.I0(convertBitCount_reg[1]),
        .I1(convertBitCount_reg[0]),
        .I2(convertBitCount_reg[2]),
        .I3(convertBitCount_reg[3]),
        .O(p_0_in[3]));
  FDRE #(
    .INIT(1'b0)) 
    \convertBitCount_reg[0] 
       (.C(clk),
        .CE(\convertBitCount[3]_i_1_n_0 ),
        .D(p_0_in[0]),
        .Q(convertBitCount_reg[0]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBitCount_reg[1] 
       (.C(clk),
        .CE(\convertBitCount[3]_i_1_n_0 ),
        .D(p_0_in[1]),
        .Q(convertBitCount_reg[1]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBitCount_reg[2] 
       (.C(clk),
        .CE(\convertBitCount[3]_i_1_n_0 ),
        .D(\convertBitCount[2]_i_1_n_0 ),
        .Q(convertBitCount_reg[2]),
        .R(\convertBcd[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \convertBitCount_reg[3] 
       (.C(clk),
        .CE(\convertBitCount[3]_i_1_n_0 ),
        .D(p_0_in[3]),
        .Q(convertBitCount_reg[3]),
        .R(\convertBcd[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    convertState_i_1
       (.I0(convertBitCount_reg[3]),
        .I1(convertBitCount_reg[2]),
        .I2(convertBitCount_reg[0]),
        .I3(convertBitCount_reg[1]),
        .I4(convertState),
        .O(convertState_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    convertState_reg
       (.C(clk),
        .CE(1'b1),
        .D(convertState_i_1_n_0),
        .Q(convertState),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[0]_i_1 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg[0]_i_2_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[0]_i_3_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dataByteReg[0]_i_2 
       (.I0(\dataByteReg[6]_i_9_n_0 ),
        .I1(\dataByteReg[0]_i_4_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[0]_i_5_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[0]_i_6_n_0 ),
        .O(\dataByteReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4F400F0F4F400000)) 
    \dataByteReg[0]_i_3 
       (.I0(\dataByteReg[2]_i_9_n_0 ),
        .I1(\dataByteReg[2]_i_8_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[0]_i_7_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[6]_i_26_n_0 ),
        .O(\dataByteReg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2D942D902D942D2B)) 
    \dataByteReg[0]_i_4 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h55AAAAAA540257FF)) 
    \dataByteReg[0]_i_5 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[0] ),
        .I3(\dataByteReg[6]_i_29_n_0 ),
        .I4(\dataByteReg[6]_i_28_n_0 ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2222FFF28888CEEE)) 
    \dataByteReg[0]_i_6 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[0] ),
        .I3(\charColumn_reg_n_0_[1] ),
        .I4(\charColumn_reg_n_0_[2] ),
        .I5(\dataByteReg[6]_i_28_n_0 ),
        .O(\dataByteReg[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hE0E0E0E0EFFDE5E0)) 
    \dataByteReg[0]_i_7 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[1]_i_1 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg[1]_i_2_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[1]_i_3_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dataByteReg[1]_i_2 
       (.I0(\dataByteReg[1]_i_4_n_0 ),
        .I1(\dataByteReg[1]_i_5_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[2]_i_6_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[5]_i_7_n_0 ),
        .O(\dataByteReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1F100F0F1F100000)) 
    \dataByteReg[1]_i_3 
       (.I0(\dataByteReg[2]_i_8_n_0 ),
        .I1(\dataByteReg[2]_i_9_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[1]_i_6_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[6]_i_26_n_0 ),
        .O(\dataByteReg[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000F000F1)) 
    \dataByteReg[1]_i_4 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_29_n_0 ),
        .I5(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA924A920A910A9AB)) 
    \dataByteReg[1]_i_5 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8542851885128525)) 
    \dataByteReg[1]_i_6 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[2]_i_1 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg[2]_i_2_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[2]_i_3_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[2]));
  LUT6 #(
    .INIT(64'h05A3057005220529)) 
    \dataByteReg[2]_i_10 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[0] ),
        .I5(\charColumn_reg_n_0_[1] ),
        .O(\dataByteReg[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dataByteReg[2]_i_2 
       (.I0(\dataByteReg[2]_i_4_n_0 ),
        .I1(\dataByteReg[2]_i_5_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[2]_i_6_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[2]_i_7_n_0 ),
        .O(\dataByteReg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1F100F0F1F100000)) 
    \dataByteReg[2]_i_3 
       (.I0(\dataByteReg[2]_i_8_n_0 ),
        .I1(\dataByteReg[2]_i_9_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[2]_i_10_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[6]_i_26_n_0 ),
        .O(\dataByteReg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000004040004)) 
    \dataByteReg[2]_i_4 
       (.I0(\dataByteReg[6]_i_28_n_0 ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_29_n_0 ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA904A908A930A9AB)) 
    \dataByteReg[2]_i_5 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2D002D002D022D6D)) 
    \dataByteReg[2]_i_6 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h16161616000000FE)) 
    \dataByteReg[2]_i_7 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[2]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \dataByteReg[2]_i_8 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[2]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dataByteReg[2]_i_9 
       (.I0(\dataByteReg[6]_i_29_n_0 ),
        .I1(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[2]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[3]_i_1 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg_reg[3]_i_2_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[3]_i_3_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[3]));
  LUT6 #(
    .INIT(64'hA0A0A3AA9591999B)) 
    \dataByteReg[3]_i_10 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\charColumn_reg_n_0_[1] ),
        .I4(\charColumn_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_28_n_0 ),
        .O(\dataByteReg[3]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h00000010)) 
    \dataByteReg[3]_i_11 
       (.I0(\dataByteReg[6]_i_28_n_0 ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[1] ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[3]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \dataByteReg[3]_i_3 
       (.I0(\dataByteReg[3]_i_6_n_0 ),
        .I1(\dataByteReg[6]_i_11_n_0 ),
        .I2(\dataByteReg[3]_i_7_n_0 ),
        .I3(\dataByteReg[6]_i_13_n_0 ),
        .I4(\dataByteReg[6]_i_26_n_0 ),
        .O(\dataByteReg[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000FE54)) 
    \dataByteReg[3]_i_6 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[0] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_30_n_0 ),
        .I5(\dataByteReg[6]_i_29_n_0 ),
        .O(\dataByteReg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h221140E82211909B)) 
    \dataByteReg[3]_i_7 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[1] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\charColumn_reg_n_0_[2] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h92929292ACAC2CFE)) 
    \dataByteReg[3]_i_8 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h00AAAA0054025775)) 
    \dataByteReg[3]_i_9 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[1] ),
        .I3(\dataByteReg[6]_i_29_n_0 ),
        .I4(\dataByteReg[6]_i_28_n_0 ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[3]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[4]_i_1 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg_reg[4]_i_2_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[4]_i_3_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[4]));
  LUT6 #(
    .INIT(64'hA90CA900A910A9AB)) 
    \dataByteReg[4]_i_10 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[4]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000040404)) 
    \dataByteReg[4]_i_11 
       (.I0(\dataByteReg[6]_i_28_n_0 ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_29_n_0 ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[4]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \dataByteReg[4]_i_3 
       (.I0(\dataByteReg[4]_i_6_n_0 ),
        .I1(\dataByteReg[6]_i_11_n_0 ),
        .I2(\dataByteReg[4]_i_7_n_0 ),
        .I3(\dataByteReg[6]_i_13_n_0 ),
        .I4(\dataByteReg[6]_i_26_n_0 ),
        .O(\dataByteReg[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000F0F1)) 
    \dataByteReg[4]_i_6 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_30_n_0 ),
        .I5(\dataByteReg[6]_i_29_n_0 ),
        .O(\dataByteReg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h66BB012666BB803B)) 
    \dataByteReg[4]_i_7 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[0] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\charColumn_reg_n_0_[2] ),
        .I5(\charColumn_reg_n_0_[1] ),
        .O(\dataByteReg[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h888B55574447888A)) 
    \dataByteReg[4]_i_8 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\charColumn_reg_n_0_[2] ),
        .I2(\charColumn_reg_n_0_[1] ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\dataByteReg[6]_i_29_n_0 ),
        .I5(\dataByteReg[6]_i_28_n_0 ),
        .O(\dataByteReg[4]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h606060628080868D)) 
    \dataByteReg[4]_i_9 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\charColumn_reg_n_0_[1] ),
        .I4(\charColumn_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_28_n_0 ),
        .O(\dataByteReg[4]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[5]_i_1 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg[5]_i_2_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[5]_i_3_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dataByteReg[5]_i_2 
       (.I0(\dataByteReg[5]_i_4_n_0 ),
        .I1(\dataByteReg[5]_i_5_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[5]_i_6_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[5]_i_7_n_0 ),
        .O(\dataByteReg[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB080)) 
    \dataByteReg[5]_i_3 
       (.I0(\dataByteReg[5]_i_8_n_0 ),
        .I1(\dataByteReg[6]_i_11_n_0 ),
        .I2(\dataByteReg[6]_i_13_n_0 ),
        .I3(\dataByteReg[5]_i_9_n_0 ),
        .O(\dataByteReg[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000000100F1)) 
    \dataByteReg[5]_i_4 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_29_n_0 ),
        .I5(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA904A900A910A9AF)) 
    \dataByteReg[5]_i_5 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h606060620C080205)) 
    \dataByteReg[5]_i_6 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\charColumn_reg_n_0_[1] ),
        .I4(\charColumn_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_28_n_0 ),
        .O(\dataByteReg[5]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD4D4D4D4020000FE)) 
    \dataByteReg[5]_i_7 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[5]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h00000000000008F1)) 
    \dataByteReg[5]_i_8 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_30_n_0 ),
        .I5(\dataByteReg[6]_i_29_n_0 ),
        .O(\dataByteReg[5]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6902698469106969)) 
    \dataByteReg[5]_i_9 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[5]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h00400000)) 
    \dataByteReg[6]_i_1 
       (.I0(stateReg[2]),
        .I1(stateReg[4]),
        .I2(stateReg[0]),
        .I3(stateReg[1]),
        .I4(stateReg[3]),
        .O(dataByteReg));
  LUT6 #(
    .INIT(64'h2B922B962B962B2B)) 
    \dataByteReg[6]_i_10 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[2] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h0000FD0D)) 
    \dataByteReg[6]_i_100 
       (.I0(\charIndex_reg_n_0_[2] ),
        .I1(\dataByteReg[6]_i_141_n_0 ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\dataByteReg[6]_i_142_n_0 ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_100_n_0 ));
  LUT6 #(
    .INIT(64'h00000000020264A4)) 
    \dataByteReg[6]_i_101 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(menuSel),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_101_n_0 ));
  LUT6 #(
    .INIT(64'h0323232300202020)) 
    \dataByteReg[6]_i_102 
       (.I0(\dataByteReg[6]_i_143_n_0 ),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\dataByteReg[6]_i_70_n_0 ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[3] ),
        .I5(\dataByteReg_reg[6]_i_144_n_0 ),
        .O(\dataByteReg[6]_i_102_n_0 ));
  LUT6 #(
    .INIT(64'h00000000222222E2)) 
    \dataByteReg[6]_i_103 
       (.I0(\dataByteReg[6]_i_145_n_0 ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\dataByteReg[6]_i_146_n_0 ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_103_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \dataByteReg[6]_i_105 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_105_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h9A8AFFFF)) 
    \dataByteReg[6]_i_106 
       (.I0(levelDisplay[1]),
        .I1(levelDisplay[0]),
        .I2(levelDisplay[3]),
        .I3(levelDisplay[2]),
        .I4(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_106_n_0 ));
  LUT6 #(
    .INIT(64'h00FFFFFFFFFFD100)) 
    \dataByteReg[6]_i_107 
       (.I0(holdKind[2]),
        .I1(holdKind[0]),
        .I2(holdKind[1]),
        .I3(\dataByteReg[6]_i_41_n_0 ),
        .I4(\dataByteReg[6]_i_116_n_0 ),
        .I5(\dataByteReg[6]_i_117_n_0 ),
        .O(\dataByteReg[6]_i_107_n_0 ));
  LUT6 #(
    .INIT(64'hBB8B888BBBBBBBBB)) 
    \dataByteReg[6]_i_108 
       (.I0(\dataByteReg[6]_i_149_n_0 ),
        .I1(\dataByteReg[6]_i_116_n_0 ),
        .I2(next1Kind[2]),
        .I3(next1Kind[0]),
        .I4(next1Kind[1]),
        .I5(\dataByteReg[6]_i_117_n_0 ),
        .O(\dataByteReg[6]_i_108_n_0 ));
  LUT6 #(
    .INIT(64'h0202030002030102)) 
    \dataByteReg[6]_i_109 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_109_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \dataByteReg[6]_i_11 
       (.I0(\dataByteReg[6]_i_31_n_0 ),
        .I1(p_0_out__0[3]),
        .I2(\dataByteReg[6]_i_33_n_0 ),
        .I3(in29[0]),
        .I4(in29[1]),
        .I5(\dataByteReg[6]_i_34_n_0 ),
        .O(\dataByteReg[6]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    \dataByteReg[6]_i_110 
       (.I0(\dataByteReg[6]_i_150_n_0 ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\dataByteReg[6]_i_151_n_0 ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\dataByteReg[6]_i_152_n_0 ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_110_n_0 ));
  LUT6 #(
    .INIT(64'h0000000002029D1D)) 
    \dataByteReg[6]_i_111 
       (.I0(\charIndex_reg_n_0_[3] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(menuSel),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_111_n_0 ));
  LUT6 #(
    .INIT(64'h30333088303330BB)) 
    \dataByteReg[6]_i_113 
       (.I0(\dataByteReg[6]_i_155_n_0 ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\dataByteReg[6]_i_156_n_0 ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_113_n_0 ));
  LUT6 #(
    .INIT(64'h1000100010001010)) 
    \dataByteReg[6]_i_114 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\dataByteReg[6]_i_70_n_0 ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_114_n_0 ));
  LUT6 #(
    .INIT(64'hDDFDFDFDDFFDFFFD)) 
    \dataByteReg[6]_i_115 
       (.I0(\dataByteReg[6]_i_157_n_0 ),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(ch1__0),
        .I4(\dataByteReg[6]_i_158_n_0 ),
        .I5(\dataByteReg[6]_i_159_n_0 ),
        .O(\dataByteReg[6]_i_115_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h01920022)) 
    \dataByteReg[6]_i_116 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[4] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_116_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h0004430C)) 
    \dataByteReg[6]_i_117 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_117_n_0 ));
  LUT5 #(
    .INIT(32'hDBFFDB00)) 
    \dataByteReg[6]_i_118 
       (.I0(next3Kind[0]),
        .I1(next3Kind[2]),
        .I2(next3Kind[1]),
        .I3(\dataByteReg[6]_i_117_n_0 ),
        .I4(\dataByteReg[6]_i_160_n_0 ),
        .O(\dataByteReg[6]_i_118_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'hA000CF00)) 
    \dataByteReg[6]_i_119 
       (.I0(\scoreDigitsReg_reg[1]_5 [3]),
        .I1(\scoreDigitsReg_reg[0]_4 [3]),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_119_n_0 ));
  LUT6 #(
    .INIT(64'h0606060440404A45)) 
    \dataByteReg[6]_i_12 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\charColumn_reg_n_0_[1] ),
        .I4(\charColumn_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_28_n_0 ),
        .O(\dataByteReg[6]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \dataByteReg[6]_i_120 
       (.I0(\scoreDigitsReg_reg[2]_6 [3]),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\scoreDigitsReg_reg[4]_8 [3]),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\scoreDigitsReg_reg[3]_7 [3]),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_120_n_0 ));
  LUT6 #(
    .INIT(64'hAAFFCC00F0FF00FF)) 
    \dataByteReg[6]_i_121 
       (.I0(\highDigitsReg_reg[2]_11 [3]),
        .I1(\highDigitsReg_reg[1]_10 [3]),
        .I2(\highDigitsReg_reg[0]_9 [3]),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_121_n_0 ));
  LUT5 #(
    .INIT(32'h000E0002)) 
    \dataByteReg[6]_i_122 
       (.I0(\highDigitsReg_reg[3]_12 [3]),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\highDigitsReg_reg[4]_13 [3]),
        .O(\dataByteReg[6]_i_122_n_0 ));
  LUT5 #(
    .INIT(32'hC00FAF0F)) 
    \dataByteReg[6]_i_123 
       (.I0(\lineDigitsReg_reg[1]_0 [3]),
        .I1(\lineDigitsReg_reg[2]_1 [3]),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_123_n_0 ));
  LUT5 #(
    .INIT(32'h000E0002)) 
    \dataByteReg[6]_i_124 
       (.I0(\lineDigitsReg_reg[3]_2 [3]),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\lineDigitsReg_reg[4]_3 [3]),
        .O(\dataByteReg[6]_i_124_n_0 ));
  LUT6 #(
    .INIT(64'hAA00CC00F00000FF)) 
    \dataByteReg[6]_i_125 
       (.I0(\lastDigitsReg_reg[2]_16 [3]),
        .I1(\lastDigitsReg_reg[1]_15 [3]),
        .I2(\lastDigitsReg_reg[0]_14 [3]),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_125_n_0 ));
  LUT5 #(
    .INIT(32'h000E0002)) 
    \dataByteReg[6]_i_126 
       (.I0(\lastDigitsReg_reg[3]_17 [3]),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\lastDigitsReg_reg[4]_18 [3]),
        .O(\dataByteReg[6]_i_126_n_0 ));
  LUT5 #(
    .INIT(32'h38FF3800)) 
    \dataByteReg[6]_i_127 
       (.I0(next3Kind[0]),
        .I1(next3Kind[1]),
        .I2(next3Kind[2]),
        .I3(\dataByteReg[6]_i_117_n_0 ),
        .I4(\dataByteReg[6]_i_161_n_0 ),
        .O(\dataByteReg[6]_i_127_n_0 ));
  LUT6 #(
    .INIT(64'hBFBBBBBFFFFFFFFF)) 
    \dataByteReg[6]_i_128 
       (.I0(levelDisplay[2]),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(stateCode[1]),
        .I3(stateCode[0]),
        .I4(stateCode[2]),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_128_n_0 ));
  LUT5 #(
    .INIT(32'h16FF1600)) 
    \dataByteReg[6]_i_129 
       (.I0(next3Kind[0]),
        .I1(next3Kind[1]),
        .I2(next3Kind[2]),
        .I3(\dataByteReg[6]_i_117_n_0 ),
        .I4(\dataByteReg[6]_i_162_n_0 ),
        .O(\dataByteReg[6]_i_129_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \dataByteReg[6]_i_13 
       (.I0(\dataByteReg[6]_i_35_n_0 ),
        .I1(p_0_out__0[4]),
        .I2(\dataByteReg_reg[6]_i_37_n_0 ),
        .I3(in29[0]),
        .I4(in29[1]),
        .I5(\dataByteReg[6]_i_38_n_0 ),
        .O(\dataByteReg[6]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \dataByteReg[6]_i_130 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_130_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    \dataByteReg[6]_i_132 
       (.I0(\dataByteReg[6]_i_165_n_0 ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\dataByteReg[6]_i_166_n_0 ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\dataByteReg[6]_i_167_n_0 ),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_132_n_0 ));
  LUT6 #(
    .INIT(64'hAA00F0FFCCFFF000)) 
    \dataByteReg[6]_i_133 
       (.I0(\dataByteReg[6]_i_168_n_0 ),
        .I1(\dataByteReg[6]_i_169_n_0 ),
        .I2(\dataByteReg[6]_i_170_n_0 ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_133_n_0 ));
  LUT5 #(
    .INIT(32'h000E0002)) 
    \dataByteReg[6]_i_134 
       (.I0(\dataByteReg[6]_i_171_n_0 ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\dataByteReg[6]_i_172_n_0 ),
        .O(\dataByteReg[6]_i_134_n_0 ));
  LUT6 #(
    .INIT(64'hFFE0FFFFFFE00000)) 
    \dataByteReg[6]_i_135 
       (.I0(\lineDigitsReg_reg[4]_3 [1]),
        .I1(\lineDigitsReg_reg[4]_3 [2]),
        .I2(\lineDigitsReg_reg[4]_3 [3]),
        .I3(\lineDigitsReg_reg[4]_3 [0]),
        .I4(\dataByteReg[6]_i_173_n_0 ),
        .I5(\dataByteReg[6]_i_174_n_0 ),
        .O(\dataByteReg[6]_i_135_n_0 ));
  LUT6 #(
    .INIT(64'hFFE0FFFFFFE00000)) 
    \dataByteReg[6]_i_136 
       (.I0(\lineDigitsReg_reg[2]_1 [1]),
        .I1(\lineDigitsReg_reg[2]_1 [2]),
        .I2(\lineDigitsReg_reg[2]_1 [3]),
        .I3(\lineDigitsReg_reg[2]_1 [0]),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_175_n_0 ),
        .O(\dataByteReg[6]_i_136_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \dataByteReg[6]_i_137 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_137_n_0 ));
  LUT6 #(
    .INIT(64'hFFE0FFFFFFE00000)) 
    \dataByteReg[6]_i_138 
       (.I0(\lastDigitsReg_reg[4]_18 [1]),
        .I1(\lastDigitsReg_reg[4]_18 [2]),
        .I2(\lastDigitsReg_reg[4]_18 [3]),
        .I3(\lastDigitsReg_reg[4]_18 [0]),
        .I4(\dataByteReg[6]_i_173_n_0 ),
        .I5(\dataByteReg[6]_i_176_n_0 ),
        .O(\dataByteReg[6]_i_138_n_0 ));
  LUT6 #(
    .INIT(64'hAA00F0FFCCFFF000)) 
    \dataByteReg[6]_i_139 
       (.I0(\dataByteReg[6]_i_177_n_0 ),
        .I1(\dataByteReg[6]_i_178_n_0 ),
        .I2(\dataByteReg[6]_i_179_n_0 ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_139_n_0 ));
  LUT6 #(
    .INIT(64'hB0B0B0B0E4E6E63E)) 
    \dataByteReg[6]_i_14 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_29_n_0 ),
        .I2(\dataByteReg[6]_i_28_n_0 ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h5DFF5D00)) 
    \dataByteReg[6]_i_140 
       (.I0(next3Kind[0]),
        .I1(next3Kind[2]),
        .I2(next3Kind[1]),
        .I3(\dataByteReg[6]_i_117_n_0 ),
        .I4(\dataByteReg[6]_i_180_n_0 ),
        .O(\dataByteReg[6]_i_140_n_0 ));
  LUT6 #(
    .INIT(64'h40004F0040004000)) 
    \dataByteReg[6]_i_141 
       (.I0(\scoreDigitsReg_reg[1]_5 [3]),
        .I1(\scoreDigitsReg_reg[1]_5 [1]),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\scoreDigitsReg_reg[0]_4 [3]),
        .I5(\scoreDigitsReg_reg[0]_4 [1]),
        .O(\dataByteReg[6]_i_141_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022222E22)) 
    \dataByteReg[6]_i_142 
       (.I0(\dataByteReg[6]_i_181_n_0 ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\scoreDigitsReg_reg[3]_7 [1]),
        .I4(\scoreDigitsReg_reg[3]_7 [3]),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_142_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'h2224)) 
    \dataByteReg[6]_i_143 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_143_n_0 ));
  LUT6 #(
    .INIT(64'hAA003000AAFF0000)) 
    \dataByteReg[6]_i_145 
       (.I0(\dataByteReg[6]_i_184_n_0 ),
        .I1(\highDigitsReg_reg[0]_9 [3]),
        .I2(\highDigitsReg_reg[0]_9 [1]),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_145_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_146 
       (.I0(\highDigitsReg_reg[4]_13 [1]),
        .I1(\highDigitsReg_reg[4]_13 [3]),
        .I2(\dataByteReg[6]_i_173_n_0 ),
        .I3(\highDigitsReg_reg[3]_12 [1]),
        .I4(\highDigitsReg_reg[3]_12 [3]),
        .O(\dataByteReg[6]_i_146_n_0 ));
  LUT6 #(
    .INIT(64'hAA003000AAFF0000)) 
    \dataByteReg[6]_i_147 
       (.I0(\dataByteReg[6]_i_185_n_0 ),
        .I1(\lastDigitsReg_reg[0]_14 [3]),
        .I2(\lastDigitsReg_reg[0]_14 [1]),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_147_n_0 ));
  LUT6 #(
    .INIT(64'h0020AA2000200020)) 
    \dataByteReg[6]_i_148 
       (.I0(\dataByteReg[6]_i_137_n_0 ),
        .I1(\lastDigitsReg_reg[3]_17 [3]),
        .I2(\lastDigitsReg_reg[3]_17 [1]),
        .I3(\dataByteReg[6]_i_173_n_0 ),
        .I4(\lastDigitsReg_reg[4]_18 [3]),
        .I5(\lastDigitsReg_reg[4]_18 [1]),
        .O(\dataByteReg[6]_i_148_n_0 ));
  LUT5 #(
    .INIT(32'h8BFF8B00)) 
    \dataByteReg[6]_i_149 
       (.I0(next3Kind[1]),
        .I1(next3Kind[0]),
        .I2(next3Kind[2]),
        .I3(\dataByteReg[6]_i_117_n_0 ),
        .I4(\dataByteReg[6]_i_186_n_0 ),
        .O(\dataByteReg[6]_i_149_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h00150000)) 
    \dataByteReg[6]_i_15 
       (.I0(ch1__0),
        .I1(\dataByteReg[6]_i_40_n_0 ),
        .I2(\dataByteReg[6]_i_41_n_0 ),
        .I3(in29[1]),
        .I4(in29[0]),
        .O(\dataByteReg[6]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \dataByteReg[6]_i_150 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_150_n_0 ));
  LUT6 #(
    .INIT(64'h404F40400F0F0F0F)) 
    \dataByteReg[6]_i_151 
       (.I0(\scoreDigitsReg_reg[1]_5 [3]),
        .I1(\scoreDigitsReg_reg[1]_5 [2]),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\scoreDigitsReg_reg[0]_4 [3]),
        .I4(\scoreDigitsReg_reg[0]_4 [2]),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_151_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022222E22)) 
    \dataByteReg[6]_i_152 
       (.I0(\dataByteReg[6]_i_187_n_0 ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\scoreDigitsReg_reg[3]_7 [2]),
        .I4(\scoreDigitsReg_reg[3]_7 [3]),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_152_n_0 ));
  LUT6 #(
    .INIT(64'hAA003000AAFF0000)) 
    \dataByteReg[6]_i_153 
       (.I0(\dataByteReg[6]_i_188_n_0 ),
        .I1(\highDigitsReg_reg[0]_9 [3]),
        .I2(\highDigitsReg_reg[0]_9 [2]),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_153_n_0 ));
  LUT6 #(
    .INIT(64'h0020AA2000200020)) 
    \dataByteReg[6]_i_154 
       (.I0(\dataByteReg[6]_i_137_n_0 ),
        .I1(\highDigitsReg_reg[3]_12 [3]),
        .I2(\highDigitsReg_reg[3]_12 [2]),
        .I3(\dataByteReg[6]_i_173_n_0 ),
        .I4(\highDigitsReg_reg[4]_13 [3]),
        .I5(\highDigitsReg_reg[4]_13 [2]),
        .O(\dataByteReg[6]_i_154_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_155 
       (.I0(\lineDigitsReg_reg[4]_3 [2]),
        .I1(\lineDigitsReg_reg[4]_3 [3]),
        .I2(\dataByteReg[6]_i_173_n_0 ),
        .I3(\lineDigitsReg_reg[3]_2 [2]),
        .I4(\lineDigitsReg_reg[3]_2 [3]),
        .O(\dataByteReg[6]_i_155_n_0 ));
  LUT6 #(
    .INIT(64'h0020AA2000200020)) 
    \dataByteReg[6]_i_156 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\lineDigitsReg_reg[1]_0 [3]),
        .I2(\lineDigitsReg_reg[1]_0 [2]),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\lineDigitsReg_reg[2]_1 [3]),
        .I5(\lineDigitsReg_reg[2]_1 [2]),
        .O(\dataByteReg[6]_i_156_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFDFFFFF)) 
    \dataByteReg[6]_i_157 
       (.I0(levelDisplay[3]),
        .I1(levelDisplay[0]),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(ch1__0),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(levelDisplay[1]),
        .O(\dataByteReg[6]_i_157_n_0 ));
  LUT6 #(
    .INIT(64'h0020AA2000200020)) 
    \dataByteReg[6]_i_158 
       (.I0(\dataByteReg[6]_i_137_n_0 ),
        .I1(\lastDigitsReg_reg[3]_17 [3]),
        .I2(\lastDigitsReg_reg[3]_17 [2]),
        .I3(\dataByteReg[6]_i_173_n_0 ),
        .I4(\lastDigitsReg_reg[4]_18 [3]),
        .I5(\lastDigitsReg_reg[4]_18 [2]),
        .O(\dataByteReg[6]_i_158_n_0 ));
  LUT6 #(
    .INIT(64'hAAFF3000AA0000FF)) 
    \dataByteReg[6]_i_159 
       (.I0(\dataByteReg[6]_i_189_n_0 ),
        .I1(\lastDigitsReg_reg[0]_14 [3]),
        .I2(\lastDigitsReg_reg[0]_14 [2]),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_159_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'hDB)) 
    \dataByteReg[6]_i_160 
       (.I0(next2Kind[0]),
        .I1(next2Kind[2]),
        .I2(next2Kind[1]),
        .O(\dataByteReg[6]_i_160_n_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \dataByteReg[6]_i_161 
       (.I0(next2Kind[0]),
        .I1(next2Kind[1]),
        .I2(next2Kind[2]),
        .O(\dataByteReg[6]_i_161_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'h16)) 
    \dataByteReg[6]_i_162 
       (.I0(next2Kind[0]),
        .I1(next2Kind[1]),
        .I2(next2Kind[2]),
        .O(\dataByteReg[6]_i_162_n_0 ));
  LUT5 #(
    .INIT(32'hEEEAFFFF)) 
    \dataByteReg[6]_i_163 
       (.I0(\scoreDigitsReg_reg[0]_4 [0]),
        .I1(\scoreDigitsReg_reg[0]_4 [3]),
        .I2(\scoreDigitsReg_reg[0]_4 [2]),
        .I3(\scoreDigitsReg_reg[0]_4 [1]),
        .I4(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_163_n_0 ));
  LUT5 #(
    .INIT(32'hA8A8A888)) 
    \dataByteReg[6]_i_164 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\scoreDigitsReg_reg[1]_5 [0]),
        .I2(\scoreDigitsReg_reg[1]_5 [3]),
        .I3(\scoreDigitsReg_reg[1]_5 [2]),
        .I4(\scoreDigitsReg_reg[1]_5 [1]),
        .O(\dataByteReg[6]_i_164_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_165 
       (.I0(\scoreDigitsReg_reg[2]_6 [1]),
        .I1(\scoreDigitsReg_reg[2]_6 [2]),
        .I2(\scoreDigitsReg_reg[2]_6 [3]),
        .I3(\scoreDigitsReg_reg[2]_6 [0]),
        .O(\dataByteReg[6]_i_165_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_166 
       (.I0(\scoreDigitsReg_reg[4]_8 [1]),
        .I1(\scoreDigitsReg_reg[4]_8 [2]),
        .I2(\scoreDigitsReg_reg[4]_8 [3]),
        .I3(\scoreDigitsReg_reg[4]_8 [0]),
        .O(\dataByteReg[6]_i_166_n_0 ));
  LUT5 #(
    .INIT(32'h0000EEEA)) 
    \dataByteReg[6]_i_167 
       (.I0(\scoreDigitsReg_reg[3]_7 [0]),
        .I1(\scoreDigitsReg_reg[3]_7 [3]),
        .I2(\scoreDigitsReg_reg[3]_7 [2]),
        .I3(\scoreDigitsReg_reg[3]_7 [1]),
        .I4(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_167_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_168 
       (.I0(\highDigitsReg_reg[2]_11 [1]),
        .I1(\highDigitsReg_reg[2]_11 [2]),
        .I2(\highDigitsReg_reg[2]_11 [3]),
        .I3(\highDigitsReg_reg[2]_11 [0]),
        .O(\dataByteReg[6]_i_168_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_169 
       (.I0(\highDigitsReg_reg[1]_10 [1]),
        .I1(\highDigitsReg_reg[1]_10 [2]),
        .I2(\highDigitsReg_reg[1]_10 [3]),
        .I3(\highDigitsReg_reg[1]_10 [0]),
        .O(\dataByteReg[6]_i_169_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000155)) 
    \dataByteReg[6]_i_17 
       (.I0(\charIndex_reg_n_0_[3] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_17_n_0 ));
  LUT5 #(
    .INIT(32'hA8A8A888)) 
    \dataByteReg[6]_i_170 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\highDigitsReg_reg[0]_9 [0]),
        .I2(\highDigitsReg_reg[0]_9 [3]),
        .I3(\highDigitsReg_reg[0]_9 [2]),
        .I4(\highDigitsReg_reg[0]_9 [1]),
        .O(\dataByteReg[6]_i_170_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_171 
       (.I0(\highDigitsReg_reg[3]_12 [1]),
        .I1(\highDigitsReg_reg[3]_12 [2]),
        .I2(\highDigitsReg_reg[3]_12 [3]),
        .I3(\highDigitsReg_reg[3]_12 [0]),
        .O(\dataByteReg[6]_i_171_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_172 
       (.I0(\highDigitsReg_reg[4]_13 [1]),
        .I1(\highDigitsReg_reg[4]_13 [2]),
        .I2(\highDigitsReg_reg[4]_13 [3]),
        .I3(\highDigitsReg_reg[4]_13 [0]),
        .O(\dataByteReg[6]_i_172_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \dataByteReg[6]_i_173 
       (.I0(\charIndex_reg_n_0_[2] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_173_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_174 
       (.I0(\lineDigitsReg_reg[3]_2 [1]),
        .I1(\lineDigitsReg_reg[3]_2 [2]),
        .I2(\lineDigitsReg_reg[3]_2 [3]),
        .I3(\lineDigitsReg_reg[3]_2 [0]),
        .O(\dataByteReg[6]_i_174_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_175 
       (.I0(\lineDigitsReg_reg[1]_0 [1]),
        .I1(\lineDigitsReg_reg[1]_0 [2]),
        .I2(\lineDigitsReg_reg[1]_0 [3]),
        .I3(\lineDigitsReg_reg[1]_0 [0]),
        .O(\dataByteReg[6]_i_175_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_176 
       (.I0(\lastDigitsReg_reg[3]_17 [1]),
        .I1(\lastDigitsReg_reg[3]_17 [2]),
        .I2(\lastDigitsReg_reg[3]_17 [3]),
        .I3(\lastDigitsReg_reg[3]_17 [0]),
        .O(\dataByteReg[6]_i_176_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_177 
       (.I0(\lastDigitsReg_reg[2]_16 [1]),
        .I1(\lastDigitsReg_reg[2]_16 [2]),
        .I2(\lastDigitsReg_reg[2]_16 [3]),
        .I3(\lastDigitsReg_reg[2]_16 [0]),
        .O(\dataByteReg[6]_i_177_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \dataByteReg[6]_i_178 
       (.I0(\lastDigitsReg_reg[1]_15 [1]),
        .I1(\lastDigitsReg_reg[1]_15 [2]),
        .I2(\lastDigitsReg_reg[1]_15 [3]),
        .I3(\lastDigitsReg_reg[1]_15 [0]),
        .O(\dataByteReg[6]_i_178_n_0 ));
  LUT5 #(
    .INIT(32'hA8A8A888)) 
    \dataByteReg[6]_i_179 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\lastDigitsReg_reg[0]_14 [0]),
        .I2(\lastDigitsReg_reg[0]_14 [3]),
        .I3(\lastDigitsReg_reg[0]_14 [2]),
        .I4(\lastDigitsReg_reg[0]_14 [1]),
        .O(\dataByteReg[6]_i_179_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \dataByteReg[6]_i_18 
       (.I0(in29[0]),
        .I1(in29[1]),
        .O(\dataByteReg[6]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'h5D)) 
    \dataByteReg[6]_i_180 
       (.I0(next2Kind[0]),
        .I1(next2Kind[2]),
        .I2(next2Kind[1]),
        .O(\dataByteReg[6]_i_180_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_181 
       (.I0(\scoreDigitsReg_reg[4]_8 [1]),
        .I1(\scoreDigitsReg_reg[4]_8 [3]),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\scoreDigitsReg_reg[2]_6 [1]),
        .I4(\scoreDigitsReg_reg[2]_6 [3]),
        .O(\dataByteReg[6]_i_181_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \dataByteReg[6]_i_182 
       (.I0(\dataByteReg[6]_i_190_n_0 ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_182_n_0 ));
  LUT6 #(
    .INIT(64'h0020AA2000200020)) 
    \dataByteReg[6]_i_183 
       (.I0(\dataByteReg[6]_i_137_n_0 ),
        .I1(\lineDigitsReg_reg[3]_2 [3]),
        .I2(\lineDigitsReg_reg[3]_2 [1]),
        .I3(\dataByteReg[6]_i_173_n_0 ),
        .I4(\lineDigitsReg_reg[4]_3 [3]),
        .I5(\lineDigitsReg_reg[4]_3 [1]),
        .O(\dataByteReg[6]_i_183_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_184 
       (.I0(\highDigitsReg_reg[2]_11 [1]),
        .I1(\highDigitsReg_reg[2]_11 [3]),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\highDigitsReg_reg[1]_10 [1]),
        .I4(\highDigitsReg_reg[1]_10 [3]),
        .O(\dataByteReg[6]_i_184_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_185 
       (.I0(\lastDigitsReg_reg[2]_16 [1]),
        .I1(\lastDigitsReg_reg[2]_16 [3]),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\lastDigitsReg_reg[1]_15 [1]),
        .I4(\lastDigitsReg_reg[1]_15 [3]),
        .O(\dataByteReg[6]_i_185_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'h8B)) 
    \dataByteReg[6]_i_186 
       (.I0(next2Kind[1]),
        .I1(next2Kind[0]),
        .I2(next2Kind[2]),
        .O(\dataByteReg[6]_i_186_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_187 
       (.I0(\scoreDigitsReg_reg[4]_8 [2]),
        .I1(\scoreDigitsReg_reg[4]_8 [3]),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\scoreDigitsReg_reg[2]_6 [2]),
        .I4(\scoreDigitsReg_reg[2]_6 [3]),
        .O(\dataByteReg[6]_i_187_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_188 
       (.I0(\highDigitsReg_reg[2]_11 [2]),
        .I1(\highDigitsReg_reg[2]_11 [3]),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\highDigitsReg_reg[1]_10 [2]),
        .I4(\highDigitsReg_reg[1]_10 [3]),
        .O(\dataByteReg[6]_i_188_n_0 ));
  LUT5 #(
    .INIT(32'h20202F20)) 
    \dataByteReg[6]_i_189 
       (.I0(\lastDigitsReg_reg[2]_16 [2]),
        .I1(\lastDigitsReg_reg[2]_16 [3]),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\lastDigitsReg_reg[1]_15 [2]),
        .I4(\lastDigitsReg_reg[1]_15 [3]),
        .O(\dataByteReg[6]_i_189_n_0 ));
  LUT6 #(
    .INIT(64'hC808C8C8C8080808)) 
    \dataByteReg[6]_i_19 
       (.I0(\dataByteReg[6]_i_44_n_0 ),
        .I1(in29[1]),
        .I2(in29[0]),
        .I3(\dataByteReg[6]_i_45_n_0 ),
        .I4(ch1__0),
        .I5(\dataByteReg[6]_i_46_n_0 ),
        .O(\dataByteReg[6]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h2222000000F0FFFF)) 
    \dataByteReg[6]_i_190 
       (.I0(\lineDigitsReg_reg[2]_1 [1]),
        .I1(\lineDigitsReg_reg[2]_1 [3]),
        .I2(\lineDigitsReg_reg[1]_0 [1]),
        .I3(\lineDigitsReg_reg[1]_0 [3]),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_190_n_0 ));
  LUT6 #(
    .INIT(64'h0000000005400040)) 
    \dataByteReg[6]_i_2 
       (.I0(\dataByteReg[6]_i_3_n_0 ),
        .I1(\dataByteReg[6]_i_4_n_0 ),
        .I2(\dataByteReg[6]_i_5_n_0 ),
        .I3(\dataByteReg[6]_i_6_n_0 ),
        .I4(\dataByteReg[6]_i_7_n_0 ),
        .I5(oled_byte1__3),
        .O(oled_byte[6]));
  LUT6 #(
    .INIT(64'hEFFFEEEEEFEFEEAE)) 
    \dataByteReg[6]_i_20 
       (.I0(ch1__0),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \dataByteReg[6]_i_21 
       (.I0(\dataByteReg[6]_i_47_n_0 ),
        .I1(stateCode[1]),
        .I2(\dataByteReg[6]_i_48_n_0 ),
        .I3(stateCode[2]),
        .I4(\dataByteReg[6]_i_49_n_0 ),
        .O(p_0_out__0[5]));
  LUT5 #(
    .INIT(32'hFEFFFE00)) 
    \dataByteReg[6]_i_22 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(ch1__0),
        .I4(\dataByteReg[6]_i_50_n_0 ),
        .O(\dataByteReg[6]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hFFFAFFFAFFFFFFEA)) 
    \dataByteReg[6]_i_23 
       (.I0(\charIndex_reg_n_0_[3] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[4] ),
        .I4(\dataByteReg[6]_i_51_n_0 ),
        .I5(ch1__0),
        .O(\dataByteReg[6]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000001454)) 
    \dataByteReg[6]_i_24 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[0] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_30_n_0 ),
        .I5(\dataByteReg[6]_i_29_n_0 ),
        .O(\dataByteReg[6]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h101010107F7DFD10)) 
    \dataByteReg[6]_i_25 
       (.I0(\dataByteReg[6]_i_30_n_0 ),
        .I1(\dataByteReg[6]_i_28_n_0 ),
        .I2(\dataByteReg[6]_i_29_n_0 ),
        .I3(\charColumn_reg_n_0_[0] ),
        .I4(\charColumn_reg_n_0_[1] ),
        .I5(\charColumn_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000400)) 
    \dataByteReg[6]_i_26 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_30_n_0 ),
        .I5(\dataByteReg[6]_i_29_n_0 ),
        .O(\dataByteReg[6]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \dataByteReg[6]_i_27 
       (.I0(\charIndex_reg_n_0_[2] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \dataByteReg[6]_i_28 
       (.I0(\dataByteReg[6]_i_52_n_0 ),
        .I1(p_0_out__0[0]),
        .I2(\dataByteReg[6]_i_54_n_0 ),
        .I3(in29[0]),
        .I4(in29[1]),
        .I5(\dataByteReg[6]_i_55_n_0 ),
        .O(\dataByteReg[6]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \dataByteReg[6]_i_29 
       (.I0(\dataByteReg[6]_i_56_n_0 ),
        .I1(p_0_out__0[1]),
        .I2(\dataByteReg_reg[6]_i_58_n_0 ),
        .I3(in29[0]),
        .I4(in29[1]),
        .I5(\dataByteReg[6]_i_59_n_0 ),
        .O(\dataByteReg[6]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hA8)) 
    \dataByteReg[6]_i_3 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \dataByteReg[6]_i_30 
       (.I0(\dataByteReg[6]_i_60_n_0 ),
        .I1(p_0_out__0[2]),
        .I2(\dataByteReg[6]_i_62_n_0 ),
        .I3(in29[0]),
        .I4(in29[1]),
        .I5(\dataByteReg[6]_i_63_n_0 ),
        .O(\dataByteReg[6]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'h00002E22)) 
    \dataByteReg[6]_i_31 
       (.I0(\dataByteReg[6]_i_64_n_0 ),
        .I1(\dataByteReg[6]_i_40_n_0 ),
        .I2(\dataByteReg[6]_i_41_n_0 ),
        .I3(\dataByteReg[6]_i_65_n_0 ),
        .I4(ch1__0),
        .O(\dataByteReg[6]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hEF40EF45EF40EA40)) 
    \dataByteReg[6]_i_32 
       (.I0(stateCode[1]),
        .I1(\dataByteReg[6]_i_66_n_0 ),
        .I2(stateCode[2]),
        .I3(\dataByteReg[6]_i_67_n_0 ),
        .I4(stateCode[0]),
        .I5(\dataByteReg[6]_i_68_n_0 ),
        .O(p_0_out__0[3]));
  LUT6 #(
    .INIT(64'h3333BBBB00008B88)) 
    \dataByteReg[6]_i_33 
       (.I0(\dataByteReg_reg[6]_i_69_n_0 ),
        .I1(ch1__0),
        .I2(\dataByteReg[6]_i_70_n_0 ),
        .I3(\dataByteReg_reg[6]_i_71_n_0 ),
        .I4(\charIndex_reg_n_0_[4] ),
        .I5(\dataByteReg[6]_i_72_n_0 ),
        .O(\dataByteReg[6]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h2222222200030000)) 
    \dataByteReg[6]_i_34 
       (.I0(\dataByteReg_reg[6]_i_73_n_0 ),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\dataByteReg[6]_i_74_n_0 ),
        .I5(ch1__0),
        .O(\dataByteReg[6]_i_34_n_0 ));
  LUT5 #(
    .INIT(32'h00003808)) 
    \dataByteReg[6]_i_35 
       (.I0(\dataByteReg[6]_i_75_n_0 ),
        .I1(\dataByteReg[6]_i_41_n_0 ),
        .I2(\dataByteReg[6]_i_40_n_0 ),
        .I3(\dataByteReg[6]_i_76_n_0 ),
        .I4(ch1__0),
        .O(\dataByteReg[6]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'hEF40EF45EF40EA40)) 
    \dataByteReg[6]_i_36 
       (.I0(stateCode[1]),
        .I1(\dataByteReg[6]_i_77_n_0 ),
        .I2(stateCode[2]),
        .I3(\dataByteReg[6]_i_78_n_0 ),
        .I4(stateCode[0]),
        .I5(\dataByteReg[6]_i_79_n_0 ),
        .O(p_0_out__0[4]));
  LUT6 #(
    .INIT(64'hAAAAAAAA0CCCCCCC)) 
    \dataByteReg[6]_i_38 
       (.I0(data0),
        .I1(\dataByteReg[6]_i_83_n_0 ),
        .I2(\dataByteReg[6]_i_84_n_0 ),
        .I3(levelDisplay[3]),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(ch1__0),
        .O(\dataByteReg[6]_i_38_n_0 ));
  LUT3 #(
    .INIT(8'h09)) 
    \dataByteReg[6]_i_39 
       (.I0(stateCode[2]),
        .I1(stateCode[0]),
        .I2(stateCode[1]),
        .O(ch1__0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dataByteReg[6]_i_4 
       (.I0(\dataByteReg[6]_i_9_n_0 ),
        .I1(\dataByteReg[6]_i_10_n_0 ),
        .I2(\dataByteReg[6]_i_11_n_0 ),
        .I3(\dataByteReg[6]_i_12_n_0 ),
        .I4(\dataByteReg[6]_i_13_n_0 ),
        .I5(\dataByteReg[6]_i_14_n_0 ),
        .O(\dataByteReg[6]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hFEEAFFAA)) 
    \dataByteReg[6]_i_40 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_40_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hFEFF1CFC)) 
    \dataByteReg[6]_i_41 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h000000001133157F)) 
    \dataByteReg[6]_i_42 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h000C000F000B040F)) 
    \dataByteReg[6]_i_43 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(stateCode[0]),
        .I2(\charIndex_reg_n_0_[4] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h00000000F3F3FBFF)) 
    \dataByteReg[6]_i_44 
       (.I0(levelDisplay[3]),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(ch1__0),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_85_n_0 ),
        .O(\dataByteReg[6]_i_44_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \dataByteReg[6]_i_45 
       (.I0(\charIndex_reg_n_0_[2] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000A90AFF)) 
    \dataByteReg[6]_i_46 
       (.I0(\dataByteReg[6]_i_70_n_0 ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_46_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hFFFFEEEA)) 
    \dataByteReg[6]_i_47 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\charIndex_reg_n_0_[3] ),
        .O(\dataByteReg[6]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFB3400)) 
    \dataByteReg[6]_i_48 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(stateCode[0]),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[3] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFEFCEECCEECC)) 
    \dataByteReg[6]_i_49 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_49_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEAEAAAA)) 
    \dataByteReg[6]_i_5 
       (.I0(\dataByteReg[6]_i_15_n_0 ),
        .I1(\dataByteReg_reg[6]_i_16_n_0 ),
        .I2(stateCode[1]),
        .I3(\dataByteReg[6]_i_17_n_0 ),
        .I4(\dataByteReg[6]_i_18_n_0 ),
        .I5(\dataByteReg[6]_i_19_n_0 ),
        .O(\dataByteReg[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFAAFAFEFFBAEA)) 
    \dataByteReg[6]_i_50 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_70_n_0 ),
        .I4(\charIndex_reg_n_0_[3] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_50_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h222A0000)) 
    \dataByteReg[6]_i_51 
       (.I0(\charIndex_reg_n_0_[2] ),
        .I1(levelDisplay[3]),
        .I2(levelDisplay[2]),
        .I3(levelDisplay[1]),
        .I4(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_51_n_0 ));
  LUT5 #(
    .INIT(32'h00002E22)) 
    \dataByteReg[6]_i_52 
       (.I0(\dataByteReg[6]_i_86_n_0 ),
        .I1(\dataByteReg[6]_i_40_n_0 ),
        .I2(\dataByteReg[6]_i_41_n_0 ),
        .I3(\dataByteReg[6]_i_87_n_0 ),
        .I4(ch1__0),
        .O(\dataByteReg[6]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'hEF40EF45EF40EA40)) 
    \dataByteReg[6]_i_53 
       (.I0(stateCode[1]),
        .I1(\dataByteReg[6]_i_88_n_0 ),
        .I2(stateCode[2]),
        .I3(\dataByteReg[6]_i_89_n_0 ),
        .I4(stateCode[0]),
        .I5(\dataByteReg[6]_i_90_n_0 ),
        .O(p_0_out__0[0]));
  LUT6 #(
    .INIT(64'h0000B8BB0000B888)) 
    \dataByteReg[6]_i_54 
       (.I0(\dataByteReg_reg[6]_i_91_n_0 ),
        .I1(ch1__0),
        .I2(\dataByteReg[6]_i_92_n_0 ),
        .I3(\dataByteReg[6]_i_70_n_0 ),
        .I4(\charIndex_reg_n_0_[4] ),
        .I5(\dataByteReg[6]_i_93_n_0 ),
        .O(\dataByteReg[6]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEAEA0AEA0AEAE)) 
    \dataByteReg[6]_i_55 
       (.I0(\dataByteReg[6]_i_94_n_0 ),
        .I1(\dataByteReg[6]_i_95_n_0 ),
        .I2(ch1__0),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\dataByteReg[6]_i_96_n_0 ),
        .I5(levelDisplay[0]),
        .O(\dataByteReg[6]_i_55_n_0 ));
  LUT5 #(
    .INIT(32'h00002E22)) 
    \dataByteReg[6]_i_56 
       (.I0(\dataByteReg[6]_i_97_n_0 ),
        .I1(\dataByteReg[6]_i_40_n_0 ),
        .I2(\dataByteReg[6]_i_41_n_0 ),
        .I3(\dataByteReg[6]_i_98_n_0 ),
        .I4(ch1__0),
        .O(\dataByteReg[6]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'hEF40EF45EF40EA40)) 
    \dataByteReg[6]_i_57 
       (.I0(stateCode[1]),
        .I1(\dataByteReg[6]_i_99_n_0 ),
        .I2(stateCode[2]),
        .I3(\dataByteReg[6]_i_100_n_0 ),
        .I4(stateCode[0]),
        .I5(\dataByteReg[6]_i_101_n_0 ),
        .O(p_0_out__0[1]));
  LUT6 #(
    .INIT(64'h00AA00AA00030000)) 
    \dataByteReg[6]_i_59 
       (.I0(\dataByteReg_reg[6]_i_104_n_0 ),
        .I1(\dataByteReg[6]_i_105_n_0 ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[4] ),
        .I4(\dataByteReg[6]_i_106_n_0 ),
        .I5(ch1__0),
        .O(\dataByteReg[6]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \dataByteReg[6]_i_6 
       (.I0(\dataByteReg[6]_i_20_n_0 ),
        .I1(p_0_out__0[5]),
        .I2(\dataByteReg[6]_i_22_n_0 ),
        .I3(in29[0]),
        .I4(in29[1]),
        .I5(\dataByteReg[6]_i_23_n_0 ),
        .O(\dataByteReg[6]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00002E22)) 
    \dataByteReg[6]_i_60 
       (.I0(\dataByteReg[6]_i_107_n_0 ),
        .I1(\dataByteReg[6]_i_40_n_0 ),
        .I2(\dataByteReg[6]_i_41_n_0 ),
        .I3(\dataByteReg[6]_i_108_n_0 ),
        .I4(ch1__0),
        .O(\dataByteReg[6]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'hEF40EF45EF40EA40)) 
    \dataByteReg[6]_i_61 
       (.I0(stateCode[1]),
        .I1(\dataByteReg[6]_i_109_n_0 ),
        .I2(stateCode[2]),
        .I3(\dataByteReg[6]_i_110_n_0 ),
        .I4(stateCode[0]),
        .I5(\dataByteReg[6]_i_111_n_0 ),
        .O(p_0_out__0[2]));
  LUT6 #(
    .INIT(64'h3333BBBB00008B88)) 
    \dataByteReg[6]_i_62 
       (.I0(\dataByteReg_reg[6]_i_112_n_0 ),
        .I1(ch1__0),
        .I2(\dataByteReg[6]_i_70_n_0 ),
        .I3(\dataByteReg[6]_i_113_n_0 ),
        .I4(\charIndex_reg_n_0_[4] ),
        .I5(\dataByteReg[6]_i_114_n_0 ),
        .O(\dataByteReg[6]_i_62_n_0 ));
  LUT6 #(
    .INIT(64'h00000000F3F3FBFF)) 
    \dataByteReg[6]_i_63 
       (.I0(levelDisplay[2]),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(ch1__0),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\dataByteReg[6]_i_115_n_0 ),
        .O(\dataByteReg[6]_i_63_n_0 ));
  LUT6 #(
    .INIT(64'hFF00FFFF00FFDBFF)) 
    \dataByteReg[6]_i_64 
       (.I0(holdKind[1]),
        .I1(holdKind[2]),
        .I2(holdKind[0]),
        .I3(\dataByteReg[6]_i_41_n_0 ),
        .I4(\dataByteReg[6]_i_116_n_0 ),
        .I5(\dataByteReg[6]_i_117_n_0 ),
        .O(\dataByteReg[6]_i_64_n_0 ));
  LUT6 #(
    .INIT(64'hB8B888B8B888B8B8)) 
    \dataByteReg[6]_i_65 
       (.I0(\dataByteReg[6]_i_118_n_0 ),
        .I1(\dataByteReg[6]_i_116_n_0 ),
        .I2(\dataByteReg[6]_i_117_n_0 ),
        .I3(next1Kind[1]),
        .I4(next1Kind[2]),
        .I5(next1Kind[0]),
        .O(\dataByteReg[6]_i_65_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000820)) 
    \dataByteReg[6]_i_66 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[3] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \dataByteReg[6]_i_67 
       (.I0(\dataByteReg[6]_i_119_n_0 ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\dataByteReg[6]_i_120_n_0 ),
        .I3(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_67_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \dataByteReg[6]_i_68 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_68_n_0 ));
  LUT5 #(
    .INIT(32'hB833B800)) 
    \dataByteReg[6]_i_7 
       (.I0(\dataByteReg[6]_i_24_n_0 ),
        .I1(\dataByteReg[6]_i_11_n_0 ),
        .I2(\dataByteReg[6]_i_25_n_0 ),
        .I3(\dataByteReg[6]_i_13_n_0 ),
        .I4(\dataByteReg[6]_i_26_n_0 ),
        .O(\dataByteReg[6]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \dataByteReg[6]_i_70 
       (.I0(stateCode[2]),
        .I1(stateCode[0]),
        .I2(stateCode[1]),
        .O(\dataByteReg[6]_i_70_n_0 ));
  LUT6 #(
    .INIT(64'h0010000000101010)) 
    \dataByteReg[6]_i_72 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\dataByteReg[6]_i_70_n_0 ),
        .I3(\charIndex_reg_n_0_[0] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_72_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h555555D5)) 
    \dataByteReg[6]_i_74 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(levelDisplay[3]),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(levelDisplay[2]),
        .I4(levelDisplay[1]),
        .O(\dataByteReg[6]_i_74_n_0 ));
  LUT5 #(
    .INIT(32'hAAAA1404)) 
    \dataByteReg[6]_i_75 
       (.I0(\dataByteReg[6]_i_116_n_0 ),
        .I1(holdKind[2]),
        .I2(holdKind[1]),
        .I3(holdKind[0]),
        .I4(\dataByteReg[6]_i_117_n_0 ),
        .O(\dataByteReg[6]_i_75_n_0 ));
  LUT6 #(
    .INIT(64'h8BB888B8BBBBBBBB)) 
    \dataByteReg[6]_i_76 
       (.I0(\dataByteReg[6]_i_127_n_0 ),
        .I1(\dataByteReg[6]_i_116_n_0 ),
        .I2(next1Kind[2]),
        .I3(next1Kind[1]),
        .I4(next1Kind[0]),
        .I5(\dataByteReg[6]_i_117_n_0 ),
        .O(\dataByteReg[6]_i_76_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000022051)) 
    \dataByteReg[6]_i_77 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[3] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_77_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h000007A9)) 
    \dataByteReg[6]_i_78 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_78_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000667B5D)) 
    \dataByteReg[6]_i_79 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(menuSel),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_79_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF0808080808)) 
    \dataByteReg[6]_i_8 
       (.I0(\charColumn_reg_n_0_[2] ),
        .I1(\charColumn_reg_n_0_[0] ),
        .I2(\charColumn_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\dataByteReg[6]_i_27_n_0 ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(oled_byte1__3));
  LUT6 #(
    .INIT(64'h0000000D00002300)) 
    \dataByteReg[6]_i_80 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[1] ),
        .I2(\dataByteReg[6]_i_70_n_0 ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_80_n_0 ));
  LUT5 #(
    .INIT(32'h000005E0)) 
    \dataByteReg[6]_i_81 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[0] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_81_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h000011EA)) 
    \dataByteReg[6]_i_82 
       (.I0(\charIndex_reg_n_0_[1] ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[0] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\charIndex_reg_n_0_[4] ),
        .O(data0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h0010)) 
    \dataByteReg[6]_i_83 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_83_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dataByteReg[6]_i_84 
       (.I0(levelDisplay[1]),
        .I1(levelDisplay[2]),
        .O(\dataByteReg[6]_i_84_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFF1FFF1FFF1)) 
    \dataByteReg[6]_i_85 
       (.I0(\dataByteReg[6]_i_128_n_0 ),
        .I1(levelDisplay[1]),
        .I2(\charIndex_reg_n_0_[4] ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(ch1__0),
        .I5(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_85_n_0 ));
  LUT6 #(
    .INIT(64'h0000FF0000FF1600)) 
    \dataByteReg[6]_i_86 
       (.I0(holdKind[2]),
        .I1(holdKind[1]),
        .I2(holdKind[0]),
        .I3(\dataByteReg[6]_i_41_n_0 ),
        .I4(\dataByteReg[6]_i_117_n_0 ),
        .I5(\dataByteReg[6]_i_116_n_0 ),
        .O(\dataByteReg[6]_i_86_n_0 ));
  LUT6 #(
    .INIT(64'h888888B888B8B888)) 
    \dataByteReg[6]_i_87 
       (.I0(\dataByteReg[6]_i_129_n_0 ),
        .I1(\dataByteReg[6]_i_116_n_0 ),
        .I2(\dataByteReg[6]_i_117_n_0 ),
        .I3(next1Kind[2]),
        .I4(next1Kind[1]),
        .I5(next1Kind[0]),
        .O(\dataByteReg[6]_i_87_n_0 ));
  LUT6 #(
    .INIT(64'h0203020300030102)) 
    \dataByteReg[6]_i_88 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[1] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_88_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    \dataByteReg[6]_i_89 
       (.I0(\dataByteReg[6]_i_130_n_0 ),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\dataByteReg_reg[6]_i_131_n_0 ),
        .I3(\charIndex_reg_n_0_[3] ),
        .I4(\dataByteReg[6]_i_132_n_0 ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_89_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000FF00F1)) 
    \dataByteReg[6]_i_9 
       (.I0(\charColumn_reg_n_0_[0] ),
        .I1(\charColumn_reg_n_0_[1] ),
        .I2(\charColumn_reg_n_0_[2] ),
        .I3(\dataByteReg[6]_i_28_n_0 ),
        .I4(\dataByteReg[6]_i_29_n_0 ),
        .I5(\dataByteReg[6]_i_30_n_0 ),
        .O(\dataByteReg[6]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h000000000033C4A6)) 
    \dataByteReg[6]_i_90 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(menuSel),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[4] ),
        .O(\dataByteReg[6]_i_90_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \dataByteReg[6]_i_92 
       (.I0(\charIndex_reg_n_0_[0] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[2] ),
        .O(\dataByteReg[6]_i_92_n_0 ));
  LUT6 #(
    .INIT(64'h300033BB30330088)) 
    \dataByteReg[6]_i_93 
       (.I0(\dataByteReg[6]_i_135_n_0 ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\dataByteReg[6]_i_136_n_0 ),
        .I3(\charIndex_reg_n_0_[1] ),
        .I4(\charIndex_reg_n_0_[2] ),
        .I5(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_93_n_0 ));
  LUT6 #(
    .INIT(64'h2000222220000000)) 
    \dataByteReg[6]_i_94 
       (.I0(ch1__0),
        .I1(\charIndex_reg_n_0_[4] ),
        .I2(\dataByteReg[6]_i_137_n_0 ),
        .I3(\dataByteReg[6]_i_138_n_0 ),
        .I4(\charIndex_reg_n_0_[3] ),
        .I5(\dataByteReg[6]_i_139_n_0 ),
        .O(\dataByteReg[6]_i_94_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h00111000)) 
    \dataByteReg[6]_i_95 
       (.I0(\charIndex_reg_n_0_[4] ),
        .I1(\charIndex_reg_n_0_[3] ),
        .I2(\charIndex_reg_n_0_[1] ),
        .I3(\charIndex_reg_n_0_[2] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .O(\dataByteReg[6]_i_95_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h57)) 
    \dataByteReg[6]_i_96 
       (.I0(levelDisplay[3]),
        .I1(levelDisplay[2]),
        .I2(levelDisplay[1]),
        .O(\dataByteReg[6]_i_96_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFF5D00)) 
    \dataByteReg[6]_i_97 
       (.I0(holdKind[0]),
        .I1(holdKind[2]),
        .I2(holdKind[1]),
        .I3(\dataByteReg[6]_i_41_n_0 ),
        .I4(\dataByteReg[6]_i_117_n_0 ),
        .I5(\dataByteReg[6]_i_116_n_0 ),
        .O(\dataByteReg[6]_i_97_n_0 ));
  LUT6 #(
    .INIT(64'h88B88888B8B8B8B8)) 
    \dataByteReg[6]_i_98 
       (.I0(\dataByteReg[6]_i_140_n_0 ),
        .I1(\dataByteReg[6]_i_116_n_0 ),
        .I2(\dataByteReg[6]_i_117_n_0 ),
        .I3(next1Kind[1]),
        .I4(next1Kind[2]),
        .I5(next1Kind[0]),
        .O(\dataByteReg[6]_i_98_n_0 ));
  LUT6 #(
    .INIT(64'h0001000800080022)) 
    \dataByteReg[6]_i_99 
       (.I0(stateCode[0]),
        .I1(\charIndex_reg_n_0_[2] ),
        .I2(\charIndex_reg_n_0_[3] ),
        .I3(\charIndex_reg_n_0_[4] ),
        .I4(\charIndex_reg_n_0_[0] ),
        .I5(\charIndex_reg_n_0_[1] ),
        .O(\dataByteReg[6]_i_99_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[0] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[0]),
        .Q(\dataByteReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[1] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[1]),
        .Q(\dataByteReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[2] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[2]),
        .Q(\dataByteReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[3] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[3]),
        .Q(\dataByteReg_reg_n_0_[3] ),
        .R(rst));
  MUXF8 \dataByteReg_reg[3]_i_2 
       (.I0(\dataByteReg_reg[3]_i_4_n_0 ),
        .I1(\dataByteReg_reg[3]_i_5_n_0 ),
        .O(\dataByteReg_reg[3]_i_2_n_0 ),
        .S(\dataByteReg[6]_i_11_n_0 ));
  MUXF7 \dataByteReg_reg[3]_i_4 
       (.I0(\dataByteReg[3]_i_8_n_0 ),
        .I1(\dataByteReg[3]_i_9_n_0 ),
        .O(\dataByteReg_reg[3]_i_4_n_0 ),
        .S(\dataByteReg[6]_i_13_n_0 ));
  MUXF7 \dataByteReg_reg[3]_i_5 
       (.I0(\dataByteReg[3]_i_10_n_0 ),
        .I1(\dataByteReg[3]_i_11_n_0 ),
        .O(\dataByteReg_reg[3]_i_5_n_0 ),
        .S(\dataByteReg[6]_i_13_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[4] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[4]),
        .Q(\dataByteReg_reg_n_0_[4] ),
        .R(rst));
  MUXF8 \dataByteReg_reg[4]_i_2 
       (.I0(\dataByteReg_reg[4]_i_4_n_0 ),
        .I1(\dataByteReg_reg[4]_i_5_n_0 ),
        .O(\dataByteReg_reg[4]_i_2_n_0 ),
        .S(\dataByteReg[6]_i_11_n_0 ));
  MUXF7 \dataByteReg_reg[4]_i_4 
       (.I0(\dataByteReg[4]_i_8_n_0 ),
        .I1(\dataByteReg[4]_i_9_n_0 ),
        .O(\dataByteReg_reg[4]_i_4_n_0 ),
        .S(\dataByteReg[6]_i_13_n_0 ));
  MUXF7 \dataByteReg_reg[4]_i_5 
       (.I0(\dataByteReg[4]_i_10_n_0 ),
        .I1(\dataByteReg[4]_i_11_n_0 ),
        .O(\dataByteReg_reg[4]_i_5_n_0 ),
        .S(\dataByteReg[6]_i_13_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[5] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[5]),
        .Q(\dataByteReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \dataByteReg_reg[6] 
       (.C(clk),
        .CE(dataByteReg),
        .D(oled_byte[6]),
        .Q(\dataByteReg_reg_n_0_[6] ),
        .R(rst));
  MUXF7 \dataByteReg_reg[6]_i_104 
       (.I0(\dataByteReg[6]_i_147_n_0 ),
        .I1(\dataByteReg[6]_i_148_n_0 ),
        .O(\dataByteReg_reg[6]_i_104_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  MUXF7 \dataByteReg_reg[6]_i_112 
       (.I0(\dataByteReg[6]_i_153_n_0 ),
        .I1(\dataByteReg[6]_i_154_n_0 ),
        .O(\dataByteReg_reg[6]_i_112_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  MUXF7 \dataByteReg_reg[6]_i_131 
       (.I0(\dataByteReg[6]_i_163_n_0 ),
        .I1(\dataByteReg[6]_i_164_n_0 ),
        .O(\dataByteReg_reg[6]_i_131_n_0 ),
        .S(\charIndex_reg_n_0_[0] ));
  MUXF7 \dataByteReg_reg[6]_i_144 
       (.I0(\dataByteReg[6]_i_182_n_0 ),
        .I1(\dataByteReg[6]_i_183_n_0 ),
        .O(\dataByteReg_reg[6]_i_144_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  MUXF7 \dataByteReg_reg[6]_i_16 
       (.I0(\dataByteReg[6]_i_42_n_0 ),
        .I1(\dataByteReg[6]_i_43_n_0 ),
        .O(\dataByteReg_reg[6]_i_16_n_0 ),
        .S(stateCode[2]));
  MUXF7 \dataByteReg_reg[6]_i_37 
       (.I0(\dataByteReg[6]_i_80_n_0 ),
        .I1(\dataByteReg[6]_i_81_n_0 ),
        .O(\dataByteReg_reg[6]_i_37_n_0 ),
        .S(ch1__0));
  MUXF7 \dataByteReg_reg[6]_i_58 
       (.I0(\dataByteReg[6]_i_102_n_0 ),
        .I1(\dataByteReg[6]_i_103_n_0 ),
        .O(\dataByteReg_reg[6]_i_58_n_0 ),
        .S(ch1__0));
  MUXF7 \dataByteReg_reg[6]_i_69 
       (.I0(\dataByteReg[6]_i_121_n_0 ),
        .I1(\dataByteReg[6]_i_122_n_0 ),
        .O(\dataByteReg_reg[6]_i_69_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  MUXF7 \dataByteReg_reg[6]_i_71 
       (.I0(\dataByteReg[6]_i_123_n_0 ),
        .I1(\dataByteReg[6]_i_124_n_0 ),
        .O(\dataByteReg_reg[6]_i_71_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  MUXF7 \dataByteReg_reg[6]_i_73 
       (.I0(\dataByteReg[6]_i_125_n_0 ),
        .I1(\dataByteReg[6]_i_126_n_0 ),
        .O(\dataByteReg_reg[6]_i_73_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  MUXF7 \dataByteReg_reg[6]_i_91 
       (.I0(\dataByteReg[6]_i_133_n_0 ),
        .I1(\dataByteReg[6]_i_134_n_0 ),
        .O(\dataByteReg_reg[6]_i_91_n_0 ),
        .S(\charIndex_reg_n_0_[3] ));
  LUT6 #(
    .INIT(64'hFFF6FD5E10000000)) 
    dataCommandReg_i_1
       (.I0(stateReg[0]),
        .I1(stateReg[2]),
        .I2(stateReg[4]),
        .I3(stateReg[1]),
        .I4(stateReg[3]),
        .I5(oled_dc),
        .O(dataCommandReg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    dataCommandReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(dataCommandReg_i_1_n_0),
        .Q(oled_dc),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h001F1132)) 
    g0_b0
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h0092C831)) 
    g0_b1
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h00C20313)) 
    g0_b2
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h00166119)) 
    g0_b3
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h001C4232)) 
    g0_b4
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h00C81409)) 
    g0_b5
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h003C60A2)) 
    g0_b6
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h00DF712F)) 
    g0_b7
       (.I0(\initIndex_reg_n_0_[0] ),
        .I1(\initIndex_reg_n_0_[1] ),
        .I2(\initIndex_reg_n_0_[2] ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(g0_b7_n_0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \highDigitsReg[0][3]_i_1 
       (.I0(convertState),
        .I1(convertBitCount_reg[2]),
        .I2(convertTarget__0[1]),
        .I3(convertTarget__0[0]),
        .I4(\FSM_sequential_convertTarget[1]_i_2_n_0 ),
        .I5(convertBitCount_reg[3]),
        .O(\highDigitsReg[4]_21 ));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[0][0] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd3_out[15]),
        .Q(\highDigitsReg_reg[0]_9 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[0][1] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd[16]),
        .Q(\highDigitsReg_reg[0]_9 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[0][2] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd[17]),
        .Q(\highDigitsReg_reg[0]_9 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[0][3] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd[18]),
        .Q(\highDigitsReg_reg[0]_9 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[1][0] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[12]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[1]_10 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[1][1] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd3_out[12]),
        .Q(\highDigitsReg_reg[1]_10 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[1][2] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd3_out[13]),
        .Q(\highDigitsReg_reg[1]_10 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[1][3] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd3_out[14]),
        .Q(\highDigitsReg_reg[1]_10 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[2][0] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd1_out[7]),
        .Q(\highDigitsReg_reg[2]_11 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[2][1] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[9]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[2]_11 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[2][2] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[10]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[2]_11 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[2][3] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[11]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[2]_11 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[3][0] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[4]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[3]_12 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[3][1] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd1_out[4]),
        .Q(\highDigitsReg_reg[3]_12 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[3][2] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd1_out[5]),
        .Q(\highDigitsReg_reg[3]_12 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[3][3] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(tempBcd1_out[6]),
        .Q(\highDigitsReg_reg[3]_12 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[4][0] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBin_reg_n_0_[15] ),
        .Q(\highDigitsReg_reg[4]_13 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[4][1] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[1]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[4]_13 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[4][2] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[2]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[4]_13 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \highDigitsReg_reg[4][3] 
       (.C(clk),
        .CE(\highDigitsReg[4]_21 ),
        .D(\convertBcd[3]_i_1_n_0 ),
        .Q(\highDigitsReg_reg[4]_13 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \holdKindDisplay_reg[0] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(hold_kind[0]),
        .Q(holdKind[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \holdKindDisplay_reg[1] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(hold_kind[1]),
        .Q(holdKind[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \holdKindDisplay_reg[2] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(hold_kind[2]),
        .Q(holdKind[2]),
        .R(rst));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_1
       (.I0(waitCount[16]),
        .I1(waitCount[17]),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry__0_i_1__0
       (.I0(waitCount[18]),
        .I1(waitCount[19]),
        .O(i__carry__0_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_2
       (.I0(waitCount[17]),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry__0_i_2__0
       (.I0(waitCount[14]),
        .I1(waitCount[15]),
        .O(i__carry__0_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_3
       (.I0(waitCount[15]),
        .O(i__carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_3__0
       (.I0(waitCount[13]),
        .O(i__carry__0_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_4
       (.I0(waitCount[11]),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry__0_i_4__0
       (.I0(waitCount[12]),
        .I1(waitCount[13]),
        .O(i__carry__0_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__0_i_5
       (.I0(waitCount[18]),
        .I1(waitCount[19]),
        .O(i__carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_5__0
       (.I0(waitCount[16]),
        .I1(waitCount[17]),
        .O(i__carry__0_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__0_i_6
       (.I0(waitCount[14]),
        .I1(waitCount[15]),
        .O(i__carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_6__0
       (.I0(waitCount[17]),
        .I1(waitCount[16]),
        .O(i__carry__0_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_7
       (.I0(waitCount[15]),
        .I1(waitCount[14]),
        .O(i__carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_7__0
       (.I0(waitCount[13]),
        .I1(waitCount[12]),
        .O(i__carry__0_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__0_i_8
       (.I0(waitCount[12]),
        .I1(waitCount[13]),
        .O(i__carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_8__0
       (.I0(waitCount[11]),
        .I1(waitCount[10]),
        .O(i__carry__0_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_1
       (.I0(waitCount[23]),
        .O(i__carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_1__0
       (.I0(waitCount[24]),
        .I1(waitCount[25]),
        .O(i__carry__1_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry__1_i_2
       (.I0(waitCount[20]),
        .I1(waitCount[21]),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_2__0
       (.I0(waitCount[22]),
        .I1(waitCount[23]),
        .O(i__carry__1_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_3
       (.I0(waitCount[20]),
        .I1(waitCount[21]),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_3__0
       (.I0(waitCount[26]),
        .I1(waitCount[27]),
        .O(i__carry__1_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_4
       (.I0(waitCount[18]),
        .I1(waitCount[19]),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_4__0
       (.I0(waitCount[24]),
        .I1(waitCount[25]),
        .O(i__carry__1_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__1_i_5
       (.I0(waitCount[23]),
        .I1(waitCount[22]),
        .O(i__carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__1_i_6
       (.I0(waitCount[20]),
        .I1(waitCount[21]),
        .O(i__carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_1
       (.I0(waitCount[30]),
        .I1(waitCount[31]),
        .O(i__carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_1__0
       (.I0(waitCount[30]),
        .I1(waitCount[31]),
        .O(i__carry__2_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_2
       (.I0(waitCount[28]),
        .I1(waitCount[29]),
        .O(i__carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_2__0
       (.I0(waitCount[28]),
        .I1(waitCount[29]),
        .O(i__carry__2_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_3
       (.I0(waitCount[26]),
        .I1(waitCount[27]),
        .O(i__carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_1
       (.I0(refreshCount[10]),
        .I1(refreshCount[11]),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_1__0
       (.I0(refreshCount[18]),
        .I1(refreshCount[19]),
        .O(i__carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1__1
       (.I0(refreshCount[30]),
        .I1(refreshCount[31]),
        .O(i__carry_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1__2
       (.I0(refreshCount[22]),
        .I1(refreshCount[23]),
        .O(i__carry_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_1__3
       (.I0(waitCount[10]),
        .I1(waitCount[11]),
        .O(i__carry_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1__4
       (.I0(waitCount[6]),
        .I1(waitCount[7]),
        .O(i__carry_i_1__4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2
       (.I0(refreshCount[9]),
        .O(i__carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2__0
       (.I0(waitCount[3]),
        .O(i__carry_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2__1
       (.I0(waitCount[5]),
        .O(i__carry_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_2__2
       (.I0(refreshCount[16]),
        .I1(refreshCount[17]),
        .O(i__carry_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__3
       (.I0(refreshCount[28]),
        .I1(refreshCount[29]),
        .O(i__carry_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__4
       (.I0(refreshCount[20]),
        .I1(refreshCount[21]),
        .O(i__carry_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_3
       (.I0(waitCount[10]),
        .I1(waitCount[11]),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__0
       (.I0(refreshCount[26]),
        .I1(refreshCount[27]),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__1
       (.I0(refreshCount[14]),
        .I1(refreshCount[15]),
        .O(i__carry_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__2
       (.I0(refreshCount[4]),
        .I1(refreshCount[5]),
        .O(i__carry_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__3
       (.I0(waitCount[8]),
        .I1(waitCount[9]),
        .O(i__carry_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_4
       (.I0(refreshCount[10]),
        .I1(refreshCount[11]),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__0
       (.I0(refreshCount[24]),
        .I1(refreshCount[25]),
        .O(i__carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__1
       (.I0(refreshCount[12]),
        .I1(refreshCount[13]),
        .O(i__carry_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_4__2
       (.I0(waitCount[6]),
        .I1(waitCount[7]),
        .O(i__carry_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__3
       (.I0(waitCount[8]),
        .I1(waitCount[9]),
        .O(i__carry_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_5
       (.I0(refreshCount[18]),
        .I1(refreshCount[19]),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5__0
       (.I0(refreshCount[22]),
        .I1(refreshCount[23]),
        .O(i__carry_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5__1
       (.I0(refreshCount[9]),
        .I1(refreshCount[8]),
        .O(i__carry_i_5__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5__2
       (.I0(waitCount[4]),
        .I1(waitCount[5]),
        .O(i__carry_i_5__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5__3
       (.I0(waitCount[6]),
        .I1(waitCount[7]),
        .O(i__carry_i_5__3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_6
       (.I0(refreshCount[16]),
        .I1(refreshCount[17]),
        .O(i__carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6__0
       (.I0(refreshCount[20]),
        .I1(refreshCount[21]),
        .O(i__carry_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_6__1
       (.I0(refreshCount[6]),
        .I1(refreshCount[7]),
        .O(i__carry_i_6__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6__2
       (.I0(waitCount[3]),
        .I1(waitCount[2]),
        .O(i__carry_i_6__2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6__3
       (.I0(waitCount[5]),
        .I1(waitCount[4]),
        .O(i__carry_i_6__3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_7
       (.I0(refreshCount[14]),
        .I1(refreshCount[15]),
        .O(i__carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_7__0
       (.I0(refreshCount[4]),
        .I1(refreshCount[5]),
        .O(i__carry_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_8
       (.I0(refreshCount[12]),
        .I1(refreshCount[13]),
        .O(i__carry_i_8_n_0));
  LUT3 #(
    .INIT(8'h04)) 
    \initIndex[0]_i_1 
       (.I0(stateReg[4]),
        .I1(stateReg[2]),
        .I2(\initIndex_reg_n_0_[0] ),
        .O(initIndex[0]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0440)) 
    \initIndex[1]_i_1 
       (.I0(stateReg[4]),
        .I1(stateReg[2]),
        .I2(\initIndex_reg_n_0_[0] ),
        .I3(\initIndex_reg_n_0_[1] ),
        .O(initIndex[1]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h04444000)) 
    \initIndex[2]_i_1 
       (.I0(stateReg[4]),
        .I1(stateReg[2]),
        .I2(\initIndex_reg_n_0_[0] ),
        .I3(\initIndex_reg_n_0_[1] ),
        .I4(\initIndex_reg_n_0_[2] ),
        .O(initIndex[2]));
  LUT6 #(
    .INIT(64'h0444444440000000)) 
    \initIndex[3]_i_1 
       (.I0(stateReg[4]),
        .I1(stateReg[2]),
        .I2(\initIndex_reg_n_0_[1] ),
        .I3(\initIndex_reg_n_0_[0] ),
        .I4(\initIndex_reg_n_0_[2] ),
        .I5(\initIndex_reg_n_0_[3] ),
        .O(initIndex[3]));
  LUT6 #(
    .INIT(64'h0000000000202222)) 
    \initIndex[4]_i_1 
       (.I0(stateReg[1]),
        .I1(stateReg[0]),
        .I2(\initIndex[4]_i_3_n_0 ),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\initIndex[4]_i_4_n_0 ),
        .O(\initIndex[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h04444000)) 
    \initIndex[4]_i_2 
       (.I0(stateReg[4]),
        .I1(stateReg[2]),
        .I2(\initIndex[4]_i_5_n_0 ),
        .I3(\initIndex_reg_n_0_[3] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(initIndex[4]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h1555FFFF)) 
    \initIndex[4]_i_3 
       (.I0(\initIndex_reg_n_0_[3] ),
        .I1(\initIndex_reg_n_0_[2] ),
        .I2(\initIndex_reg_n_0_[1] ),
        .I3(\initIndex_reg_n_0_[0] ),
        .I4(\initIndex_reg_n_0_[4] ),
        .O(\initIndex[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \initIndex[4]_i_4 
       (.I0(stateReg[3]),
        .I1(stateReg[4]),
        .O(\initIndex[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \initIndex[4]_i_5 
       (.I0(\initIndex_reg_n_0_[2] ),
        .I1(\initIndex_reg_n_0_[0] ),
        .I2(\initIndex_reg_n_0_[1] ),
        .O(\initIndex[4]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \initIndex_reg[0] 
       (.C(clk),
        .CE(\initIndex[4]_i_1_n_0 ),
        .D(initIndex[0]),
        .Q(\initIndex_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \initIndex_reg[1] 
       (.C(clk),
        .CE(\initIndex[4]_i_1_n_0 ),
        .D(initIndex[1]),
        .Q(\initIndex_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \initIndex_reg[2] 
       (.C(clk),
        .CE(\initIndex[4]_i_1_n_0 ),
        .D(initIndex[2]),
        .Q(\initIndex_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \initIndex_reg[3] 
       (.C(clk),
        .CE(\initIndex[4]_i_1_n_0 ),
        .D(initIndex[3]),
        .Q(\initIndex_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \initIndex_reg[4] 
       (.C(clk),
        .CE(\initIndex[4]_i_1_n_0 ),
        .D(initIndex[4]),
        .Q(\initIndex_reg_n_0_[4] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \lastDigitsReg[0][3]_i_1 
       (.I0(convertState),
        .I1(convertBitCount_reg[2]),
        .I2(convertTarget__0[0]),
        .I3(convertTarget__0[1]),
        .I4(\FSM_sequential_convertTarget[1]_i_2_n_0 ),
        .I5(convertBitCount_reg[3]),
        .O(\lastDigitsReg[4]_22 ));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[0][0] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd3_out[15]),
        .Q(\lastDigitsReg_reg[0]_14 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[0][1] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd[16]),
        .Q(\lastDigitsReg_reg[0]_14 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[0][2] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd[17]),
        .Q(\lastDigitsReg_reg[0]_14 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[0][3] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd[18]),
        .Q(\lastDigitsReg_reg[0]_14 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[1][0] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[12]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[1]_15 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[1][1] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd3_out[12]),
        .Q(\lastDigitsReg_reg[1]_15 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[1][2] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd3_out[13]),
        .Q(\lastDigitsReg_reg[1]_15 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[1][3] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd3_out[14]),
        .Q(\lastDigitsReg_reg[1]_15 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[2][0] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd1_out[7]),
        .Q(\lastDigitsReg_reg[2]_16 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[2][1] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[9]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[2]_16 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[2][2] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[10]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[2]_16 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[2][3] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[11]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[2]_16 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[3][0] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[4]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[3]_17 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[3][1] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd1_out[4]),
        .Q(\lastDigitsReg_reg[3]_17 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[3][2] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd1_out[5]),
        .Q(\lastDigitsReg_reg[3]_17 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[3][3] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(tempBcd1_out[6]),
        .Q(\lastDigitsReg_reg[3]_17 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[4][0] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBin_reg_n_0_[15] ),
        .Q(\lastDigitsReg_reg[4]_18 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[4][1] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[1]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[4]_18 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[4][2] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[2]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[4]_18 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lastDigitsReg_reg[4][3] 
       (.C(clk),
        .CE(\lastDigitsReg[4]_22 ),
        .D(\convertBcd[3]_i_1_n_0 ),
        .Q(\lastDigitsReg_reg[4]_18 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelDisplay_reg[0] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(level_in[0]),
        .Q(levelDisplay[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelDisplay_reg[1] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(level_in[1]),
        .Q(levelDisplay[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelDisplay_reg[2] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(level_in[2]),
        .Q(levelDisplay[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelDisplay_reg[3] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(level_in[3]),
        .Q(levelDisplay[3]),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \lineDigitsReg[1][3]_i_1 
       (.I0(convertState),
        .I1(convertBitCount_reg[2]),
        .I2(convertTarget__0[0]),
        .I3(convertTarget__0[1]),
        .I4(\FSM_sequential_convertTarget[1]_i_2_n_0 ),
        .I5(convertBitCount_reg[3]),
        .O(\lineDigitsReg[4]_20 ));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[1][0] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[12]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[1]_0 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[1][1] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd3_out[12]),
        .Q(\lineDigitsReg_reg[1]_0 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[1][2] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd3_out[13]),
        .Q(\lineDigitsReg_reg[1]_0 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[1][3] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd3_out[14]),
        .Q(\lineDigitsReg_reg[1]_0 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[2][0] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd1_out[7]),
        .Q(\lineDigitsReg_reg[2]_1 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[2][1] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[9]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[2]_1 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[2][2] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[10]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[2]_1 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[2][3] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[11]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[2]_1 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[3][0] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[4]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[3]_2 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[3][1] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd1_out[4]),
        .Q(\lineDigitsReg_reg[3]_2 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[3][2] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd1_out[5]),
        .Q(\lineDigitsReg_reg[3]_2 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[3][3] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(tempBcd1_out[6]),
        .Q(\lineDigitsReg_reg[3]_2 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[4][0] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBin_reg_n_0_[15] ),
        .Q(\lineDigitsReg_reg[4]_3 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[4][1] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[1]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[4]_3 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[4][2] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[2]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[4]_3 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lineDigitsReg_reg[4][3] 
       (.C(clk),
        .CE(\lineDigitsReg[4]_20 ),
        .D(\convertBcd[3]_i_1_n_0 ),
        .Q(\lineDigitsReg_reg[4]_3 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    menuSelDisplay_reg
       (.C(clk),
        .CE(holdKindDisplay),
        .D(menu_sel),
        .Q(menuSel),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next1KindDisplay_reg[0] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next1_kind[0]),
        .Q(next1Kind[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next1KindDisplay_reg[1] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next1_kind[1]),
        .Q(next1Kind[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next1KindDisplay_reg[2] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next1_kind[2]),
        .Q(next1Kind[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next2KindDisplay_reg[0] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next2_kind[0]),
        .Q(next2Kind[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next2KindDisplay_reg[1] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next2_kind[1]),
        .Q(next2Kind[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next2KindDisplay_reg[2] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next2_kind[2]),
        .Q(next2Kind[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next3KindDisplay_reg[0] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next3_kind[0]),
        .Q(next3Kind[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next3KindDisplay_reg[1] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next3_kind[1]),
        .Q(next3Kind[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \next3KindDisplay_reg[2] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(next3_kind[2]),
        .Q(next3Kind[2]),
        .R(rst));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000101)) 
    oledResetReg_i_1
       (.I0(stateReg[4]),
        .I1(stateReg[3]),
        .I2(stateReg[0]),
        .I3(stateReg[1]),
        .I4(stateReg[2]),
        .I5(oled_res),
        .O(oledResetReg_i_1_n_0));
  FDSE #(
    .INIT(1'b1)) 
    oledResetReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(oledResetReg_i_1_n_0),
        .Q(oled_res),
        .S(rst));
  LUT5 #(
    .INIT(32'h5DFF5D00)) 
    oledVbatReg_i_1
       (.I0(stateReg[1]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[4]),
        .I3(oledVbatReg_i_2_n_0),
        .I4(oled_vbatc),
        .O(oledVbatReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0100000100000001)) 
    oledVbatReg_i_2
       (.I0(stateReg[4]),
        .I1(stateReg[0]),
        .I2(stateReg[3]),
        .I3(stateReg[2]),
        .I4(stateReg[1]),
        .I5(\waitCount[31]_i_3_n_0 ),
        .O(oledVbatReg_i_2_n_0));
  FDSE #(
    .INIT(1'b1)) 
    oledVbatReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(oledVbatReg_i_1_n_0),
        .Q(oled_vbatc),
        .S(rst));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    oledVddReg_i_1
       (.I0(oled_vddc),
        .I1(stateReg[2]),
        .I2(stateReg[4]),
        .I3(stateReg[0]),
        .I4(stateReg[1]),
        .I5(stateReg[3]),
        .O(oledVddReg_i_1_n_0));
  FDSE #(
    .INIT(1'b1)) 
    oledVddReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(oledVddReg_i_1_n_0),
        .Q(oled_vddc),
        .S(rst));
  LUT5 #(
    .INIT(32'h08FF3800)) 
    \pageIndex[0]_i_1 
       (.I0(spiBusy_reg_n_0),
        .I1(stateReg[0]),
        .I2(stateReg[4]),
        .I3(\pageIndex[1]_i_2_n_0 ),
        .I4(in29[0]),
        .O(\pageIndex[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0838FFFF38080000)) 
    \pageIndex[1]_i_1 
       (.I0(spiBusy_reg_n_0),
        .I1(stateReg[0]),
        .I2(stateReg[4]),
        .I3(in29[0]),
        .I4(\pageIndex[1]_i_2_n_0 ),
        .I5(in29[1]),
        .O(\pageIndex[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pageIndex[1]_i_2 
       (.I0(\byteIndex[6]_i_3_n_0 ),
        .I1(stateReg[0]),
        .I2(\pageIndex[1]_i_3_n_0 ),
        .O(\pageIndex[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000888000008)) 
    \pageIndex[1]_i_3 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I3(stateReg[4]),
        .I4(stateReg[1]),
        .I5(\FSM_sequential_stateReg[4]_i_7_n_0 ),
        .O(\pageIndex[1]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \pageIndex_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\pageIndex[0]_i_1_n_0 ),
        .Q(in29[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pageIndex_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\pageIndex[1]_i_1_n_0 ),
        .Q(in29[1]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    \refreshCount[0]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount[0]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[10]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[10]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[11]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[11]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[12]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[12]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[13]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[13]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[14]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[14]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[15]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[15]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[16]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[16]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[17]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[17]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[18]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[18]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[19]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[19]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[1]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[1]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[20]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[20]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[21]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[21]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[22]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[22]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[23]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[23]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[24]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[24]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[25]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[25]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[26]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[26]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[27]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[27]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[28]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[28]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[29]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[29]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[2]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[2]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[30]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[30]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000200000A0000)) 
    \refreshCount[31]_i_1 
       (.I0(stateReg[3]),
        .I1(spiBusy_reg_n_0),
        .I2(stateReg[4]),
        .I3(stateReg[1]),
        .I4(stateReg[2]),
        .I5(stateReg[0]),
        .O(\refreshCount[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[31]_i_2 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[31]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[3]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[3]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[4]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[4]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[5]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[5]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[6]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[6]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[7]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[7]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[8]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[8]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \refreshCount[9]_i_1 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .I1(refreshCount0[9]),
        .I2(stateReg[2]),
        .I3(spiBusy_reg_n_0),
        .O(\refreshCount[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[0] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[0]_i_1_n_0 ),
        .Q(refreshCount[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[10] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[10]_i_1_n_0 ),
        .Q(refreshCount[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[11] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[11]_i_1_n_0 ),
        .Q(refreshCount[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[12] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[12]_i_1_n_0 ),
        .Q(refreshCount[12]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[12]_i_2 
       (.CI(\refreshCount_reg[8]_i_2_n_0 ),
        .CO({\refreshCount_reg[12]_i_2_n_0 ,\refreshCount_reg[12]_i_2_n_1 ,\refreshCount_reg[12]_i_2_n_2 ,\refreshCount_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[12:9]),
        .S(refreshCount[12:9]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[13] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[13]_i_1_n_0 ),
        .Q(refreshCount[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[14] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[14]_i_1_n_0 ),
        .Q(refreshCount[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[15] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[15]_i_1_n_0 ),
        .Q(refreshCount[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[16] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[16]_i_1_n_0 ),
        .Q(refreshCount[16]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[16]_i_2 
       (.CI(\refreshCount_reg[12]_i_2_n_0 ),
        .CO({\refreshCount_reg[16]_i_2_n_0 ,\refreshCount_reg[16]_i_2_n_1 ,\refreshCount_reg[16]_i_2_n_2 ,\refreshCount_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[16:13]),
        .S(refreshCount[16:13]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[17] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[17]_i_1_n_0 ),
        .Q(refreshCount[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[18] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[18]_i_1_n_0 ),
        .Q(refreshCount[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[19] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[19]_i_1_n_0 ),
        .Q(refreshCount[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[1] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[1]_i_1_n_0 ),
        .Q(refreshCount[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[20] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[20]_i_1_n_0 ),
        .Q(refreshCount[20]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[20]_i_2 
       (.CI(\refreshCount_reg[16]_i_2_n_0 ),
        .CO({\refreshCount_reg[20]_i_2_n_0 ,\refreshCount_reg[20]_i_2_n_1 ,\refreshCount_reg[20]_i_2_n_2 ,\refreshCount_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[20:17]),
        .S(refreshCount[20:17]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[21] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[21]_i_1_n_0 ),
        .Q(refreshCount[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[22] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[22]_i_1_n_0 ),
        .Q(refreshCount[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[23] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[23]_i_1_n_0 ),
        .Q(refreshCount[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[24] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[24]_i_1_n_0 ),
        .Q(refreshCount[24]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[24]_i_2 
       (.CI(\refreshCount_reg[20]_i_2_n_0 ),
        .CO({\refreshCount_reg[24]_i_2_n_0 ,\refreshCount_reg[24]_i_2_n_1 ,\refreshCount_reg[24]_i_2_n_2 ,\refreshCount_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[24:21]),
        .S(refreshCount[24:21]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[25] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[25]_i_1_n_0 ),
        .Q(refreshCount[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[26] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[26]_i_1_n_0 ),
        .Q(refreshCount[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[27] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[27]_i_1_n_0 ),
        .Q(refreshCount[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[28] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[28]_i_1_n_0 ),
        .Q(refreshCount[28]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[28]_i_2 
       (.CI(\refreshCount_reg[24]_i_2_n_0 ),
        .CO({\refreshCount_reg[28]_i_2_n_0 ,\refreshCount_reg[28]_i_2_n_1 ,\refreshCount_reg[28]_i_2_n_2 ,\refreshCount_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[28:25]),
        .S(refreshCount[28:25]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[29] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[29]_i_1_n_0 ),
        .Q(refreshCount[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[2] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[2]_i_1_n_0 ),
        .Q(refreshCount[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[30] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[30]_i_1_n_0 ),
        .Q(refreshCount[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[31] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[31]_i_2_n_0 ),
        .Q(refreshCount[31]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[31]_i_3 
       (.CI(\refreshCount_reg[28]_i_2_n_0 ),
        .CO({\NLW_refreshCount_reg[31]_i_3_CO_UNCONNECTED [3:2],\refreshCount_reg[31]_i_3_n_2 ,\refreshCount_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_refreshCount_reg[31]_i_3_O_UNCONNECTED [3],refreshCount0[31:29]}),
        .S({1'b0,refreshCount[31:29]}));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[3] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[3]_i_1_n_0 ),
        .Q(refreshCount[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[4] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[4]_i_1_n_0 ),
        .Q(refreshCount[4]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\refreshCount_reg[4]_i_2_n_0 ,\refreshCount_reg[4]_i_2_n_1 ,\refreshCount_reg[4]_i_2_n_2 ,\refreshCount_reg[4]_i_2_n_3 }),
        .CYINIT(refreshCount[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[4:1]),
        .S(refreshCount[4:1]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[5] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[5]_i_1_n_0 ),
        .Q(refreshCount[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[6] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[6]_i_1_n_0 ),
        .Q(refreshCount[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[7] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[7]_i_1_n_0 ),
        .Q(refreshCount[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[8] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[8]_i_1_n_0 ),
        .Q(refreshCount[8]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \refreshCount_reg[8]_i_2 
       (.CI(\refreshCount_reg[4]_i_2_n_0 ),
        .CO({\refreshCount_reg[8]_i_2_n_0 ,\refreshCount_reg[8]_i_2_n_1 ,\refreshCount_reg[8]_i_2_n_2 ,\refreshCount_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(refreshCount0[8:5]),
        .S(refreshCount[8:5]));
  FDRE #(
    .INIT(1'b0)) 
    \refreshCount_reg[9] 
       (.C(clk),
        .CE(\refreshCount[31]_i_1_n_0 ),
        .D(\refreshCount[9]_i_1_n_0 ),
        .Q(refreshCount[9]),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \scoreDigitsReg[0][3]_i_1 
       (.I0(convertState),
        .I1(convertBitCount_reg[2]),
        .I2(convertTarget__0[0]),
        .I3(convertTarget__0[1]),
        .I4(\FSM_sequential_convertTarget[1]_i_2_n_0 ),
        .I5(convertBitCount_reg[3]),
        .O(\scoreDigitsReg[4]_19 ));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[0][0] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd3_out[15]),
        .Q(\scoreDigitsReg_reg[0]_4 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[0][1] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd[16]),
        .Q(\scoreDigitsReg_reg[0]_4 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[0][2] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd[17]),
        .Q(\scoreDigitsReg_reg[0]_4 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[0][3] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd[18]),
        .Q(\scoreDigitsReg_reg[0]_4 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[1][0] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[12]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[1]_5 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[1][1] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd3_out[12]),
        .Q(\scoreDigitsReg_reg[1]_5 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[1][2] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd3_out[13]),
        .Q(\scoreDigitsReg_reg[1]_5 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[1][3] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd3_out[14]),
        .Q(\scoreDigitsReg_reg[1]_5 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[2][0] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd1_out[7]),
        .Q(\scoreDigitsReg_reg[2]_6 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[2][1] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[9]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[2]_6 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[2][2] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[10]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[2]_6 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[2][3] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[11]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[2]_6 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[3][0] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[4]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[3]_7 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[3][1] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd1_out[4]),
        .Q(\scoreDigitsReg_reg[3]_7 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[3][2] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd1_out[5]),
        .Q(\scoreDigitsReg_reg[3]_7 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[3][3] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(tempBcd1_out[6]),
        .Q(\scoreDigitsReg_reg[3]_7 [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[4][0] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBin_reg_n_0_[15] ),
        .Q(\scoreDigitsReg_reg[4]_8 [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[4][1] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[1]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[4]_8 [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[4][2] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[2]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[4]_8 [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreDigitsReg_reg[4][3] 
       (.C(clk),
        .CE(\scoreDigitsReg[4]_19 ),
        .D(\convertBcd[3]_i_1_n_0 ),
        .Q(\scoreDigitsReg_reg[4]_8 [3]),
        .R(rst));
  LUT5 #(
    .INIT(32'hFFAEAEAE)) 
    \spiBitReg[0]_i_1 
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I2(\spiBitReg_reg_n_0_[0] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I4(spiStart_reg_n_0),
        .O(\spiBitReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEAAEEAAEEAAE)) 
    \spiBitReg[1]_i_1 
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I2(\spiBitReg_reg_n_0_[1] ),
        .I3(\spiBitReg_reg_n_0_[0] ),
        .I4(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I5(spiStart_reg_n_0),
        .O(\spiBitReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEAEAEAAE)) 
    \spiBitReg[2]_i_1 
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I2(\spiBitReg_reg_n_0_[2] ),
        .I3(\spiBitReg_reg_n_0_[0] ),
        .I4(\spiBitReg_reg_n_0_[1] ),
        .I5(spiShiftReg),
        .O(\spiBitReg[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \spiBitReg_reg[0] 
       (.C(clk),
        .CE(spiDataReg),
        .D(\spiBitReg[0]_i_1_n_0 ),
        .Q(\spiBitReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiBitReg_reg[1] 
       (.C(clk),
        .CE(spiDataReg),
        .D(\spiBitReg[1]_i_1_n_0 ),
        .Q(\spiBitReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiBitReg_reg[2] 
       (.C(clk),
        .CE(spiDataReg),
        .D(\spiBitReg[2]_i_1_n_0 ),
        .Q(\spiBitReg_reg_n_0_[2] ),
        .R(rst));
  LUT4 #(
    .INIT(16'hFFEA)) 
    spiBusy_i_1
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I2(spiStart_reg_n_0),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(spiCountReg));
  FDRE #(
    .INIT(1'b0)) 
    spiBusy_reg
       (.C(clk),
        .CE(1'b1),
        .D(spiCountReg),
        .Q(spiBusy_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hF0F5F0F1F0A0F0F0)) 
    spiClockReg_i_1
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[3] ),
        .I4(spiStateReg1_carry__2_n_1),
        .I5(oled_sclk),
        .O(spiClockReg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    spiClockReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(spiClockReg_i_1_n_0),
        .Q(oled_sclk),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry
       (.CI(1'b0),
        .CO({spiCountReg0_carry_n_0,spiCountReg0_carry_n_1,spiCountReg0_carry_n_2,spiCountReg0_carry_n_3}),
        .CYINIT(\spiCountReg_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry_n_4,spiCountReg0_carry_n_5,spiCountReg0_carry_n_6,spiCountReg0_carry_n_7}),
        .S({\spiCountReg_reg_n_0_[4] ,\spiCountReg_reg_n_0_[3] ,\spiCountReg_reg_n_0_[2] ,\spiCountReg_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__0
       (.CI(spiCountReg0_carry_n_0),
        .CO({spiCountReg0_carry__0_n_0,spiCountReg0_carry__0_n_1,spiCountReg0_carry__0_n_2,spiCountReg0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry__0_n_4,spiCountReg0_carry__0_n_5,spiCountReg0_carry__0_n_6,spiCountReg0_carry__0_n_7}),
        .S({\spiCountReg_reg_n_0_[8] ,\spiCountReg_reg_n_0_[7] ,\spiCountReg_reg_n_0_[6] ,\spiCountReg_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__1
       (.CI(spiCountReg0_carry__0_n_0),
        .CO({spiCountReg0_carry__1_n_0,spiCountReg0_carry__1_n_1,spiCountReg0_carry__1_n_2,spiCountReg0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry__1_n_4,spiCountReg0_carry__1_n_5,spiCountReg0_carry__1_n_6,spiCountReg0_carry__1_n_7}),
        .S({\spiCountReg_reg_n_0_[12] ,\spiCountReg_reg_n_0_[11] ,\spiCountReg_reg_n_0_[10] ,\spiCountReg_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__2
       (.CI(spiCountReg0_carry__1_n_0),
        .CO({spiCountReg0_carry__2_n_0,spiCountReg0_carry__2_n_1,spiCountReg0_carry__2_n_2,spiCountReg0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry__2_n_4,spiCountReg0_carry__2_n_5,spiCountReg0_carry__2_n_6,spiCountReg0_carry__2_n_7}),
        .S({\spiCountReg_reg_n_0_[16] ,\spiCountReg_reg_n_0_[15] ,\spiCountReg_reg_n_0_[14] ,\spiCountReg_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__3
       (.CI(spiCountReg0_carry__2_n_0),
        .CO({spiCountReg0_carry__3_n_0,spiCountReg0_carry__3_n_1,spiCountReg0_carry__3_n_2,spiCountReg0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry__3_n_4,spiCountReg0_carry__3_n_5,spiCountReg0_carry__3_n_6,spiCountReg0_carry__3_n_7}),
        .S({\spiCountReg_reg_n_0_[20] ,\spiCountReg_reg_n_0_[19] ,\spiCountReg_reg_n_0_[18] ,\spiCountReg_reg_n_0_[17] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__4
       (.CI(spiCountReg0_carry__3_n_0),
        .CO({spiCountReg0_carry__4_n_0,spiCountReg0_carry__4_n_1,spiCountReg0_carry__4_n_2,spiCountReg0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry__4_n_4,spiCountReg0_carry__4_n_5,spiCountReg0_carry__4_n_6,spiCountReg0_carry__4_n_7}),
        .S({\spiCountReg_reg_n_0_[24] ,\spiCountReg_reg_n_0_[23] ,\spiCountReg_reg_n_0_[22] ,\spiCountReg_reg_n_0_[21] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__5
       (.CI(spiCountReg0_carry__4_n_0),
        .CO({spiCountReg0_carry__5_n_0,spiCountReg0_carry__5_n_1,spiCountReg0_carry__5_n_2,spiCountReg0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({spiCountReg0_carry__5_n_4,spiCountReg0_carry__5_n_5,spiCountReg0_carry__5_n_6,spiCountReg0_carry__5_n_7}),
        .S({\spiCountReg_reg_n_0_[28] ,\spiCountReg_reg_n_0_[27] ,\spiCountReg_reg_n_0_[26] ,\spiCountReg_reg_n_0_[25] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 spiCountReg0_carry__6
       (.CI(spiCountReg0_carry__5_n_0),
        .CO({NLW_spiCountReg0_carry__6_CO_UNCONNECTED[3:2],spiCountReg0_carry__6_n_2,spiCountReg0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_spiCountReg0_carry__6_O_UNCONNECTED[3],spiCountReg0_carry__6_n_5,spiCountReg0_carry__6_n_6,spiCountReg0_carry__6_n_7}),
        .S({1'b0,\spiCountReg_reg_n_0_[31] ,\spiCountReg_reg_n_0_[30] ,\spiCountReg_reg_n_0_[29] }));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h4440)) 
    \spiCountReg[0]_i_1 
       (.I0(\spiCountReg_reg_n_0_[0] ),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[10]_i_1 
       (.I0(spiCountReg0_carry__1_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[11]_i_1 
       (.I0(spiCountReg0_carry__1_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[12]_i_1 
       (.I0(spiCountReg0_carry__1_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[13]_i_1 
       (.I0(spiCountReg0_carry__2_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[14]_i_1 
       (.I0(spiCountReg0_carry__2_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[15]_i_1 
       (.I0(spiCountReg0_carry__2_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[16]_i_1 
       (.I0(spiCountReg0_carry__2_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[17]_i_1 
       (.I0(spiCountReg0_carry__3_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[18]_i_1 
       (.I0(spiCountReg0_carry__3_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[19]_i_1 
       (.I0(spiCountReg0_carry__3_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[1]_i_1 
       (.I0(spiCountReg0_carry_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[20]_i_1 
       (.I0(spiCountReg0_carry__3_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[21]_i_1 
       (.I0(spiCountReg0_carry__4_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[22]_i_1 
       (.I0(spiCountReg0_carry__4_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[23]_i_1 
       (.I0(spiCountReg0_carry__4_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[24]_i_1 
       (.I0(spiCountReg0_carry__4_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[25]_i_1 
       (.I0(spiCountReg0_carry__5_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[26]_i_1 
       (.I0(spiCountReg0_carry__5_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[27]_i_1 
       (.I0(spiCountReg0_carry__5_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[28]_i_1 
       (.I0(spiCountReg0_carry__5_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[29]_i_1 
       (.I0(spiCountReg0_carry__6_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[2]_i_1 
       (.I0(spiCountReg0_carry_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[30]_i_1 
       (.I0(spiCountReg0_carry__6_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[31]_i_1 
       (.I0(spiCountReg0_carry__6_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[3]_i_1 
       (.I0(spiCountReg0_carry_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[4]_i_1 
       (.I0(spiCountReg0_carry_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[5]_i_1 
       (.I0(spiCountReg0_carry__0_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[6]_i_1 
       (.I0(spiCountReg0_carry__0_n_6),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[7]_i_1 
       (.I0(spiCountReg0_carry__0_n_5),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[8]_i_1 
       (.I0(spiCountReg0_carry__0_n_4),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \spiCountReg[9]_i_1 
       (.I0(spiCountReg0_carry__1_n_7),
        .I1(spiStateReg1_carry__2_n_1),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .O(\spiCountReg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[0] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[0]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[10] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[10]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[11] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[11]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[12] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[12]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[12] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[13] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[13]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[14] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[14]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[15] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[15]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[16] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[16]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[16] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[17] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[17]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[17] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[18] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[18]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[18] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[19] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[19]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[19] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[1] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[1]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[20] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[20]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[20] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[21] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[21]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[21] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[22] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[22]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[22] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[23] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[23]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[23] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[24] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[24]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[24] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[25] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[25]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[25] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[26] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[26]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[26] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[27] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[27]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[27] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[28] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[28]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[28] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[29] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[29]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[29] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[2] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[2]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[30] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[30]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[30] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[31] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[31]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[31] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[3] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[3]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[4] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[4]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[5] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[5]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[6] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[6]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[7] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[7]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[8] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[8]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[8] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiCountReg_reg[9] 
       (.C(clk),
        .CE(spiCountReg),
        .D(\spiCountReg[9]_i_1_n_0 ),
        .Q(\spiCountReg_reg_n_0_[9] ),
        .R(rst));
  LUT6 #(
    .INIT(64'hFFFFFBFFFFFFFB00)) 
    spiCsReg_i_1
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I1(spiStart_reg_n_0),
        .I2(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I4(\FSM_onehot_spiStateReg_reg_n_0_[3] ),
        .I5(oled_cs),
        .O(spiCsReg_i_1_n_0));
  FDSE #(
    .INIT(1'b1)) 
    spiCsReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(spiCsReg_i_1_n_0),
        .Q(oled_cs),
        .S(rst));
  LUT6 #(
    .INIT(64'hAAAAFFFEAAAAAAAA)) 
    spiDataReg_i_1
       (.I0(spiShiftReg),
        .I1(\spiBitReg_reg_n_0_[0] ),
        .I2(\spiBitReg_reg_n_0_[2] ),
        .I3(\spiBitReg_reg_n_0_[1] ),
        .I4(spiStateReg1_carry__2_n_1),
        .I5(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .O(spiDataReg));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    spiDataReg_i_2
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[1] ),
        .I1(\FSM_onehot_spiStateReg_reg_n_0_[2] ),
        .I2(spiDataReg_reg_i_3_n_0),
        .I3(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I4(\spiTx_reg_n_0_[7] ),
        .O(spiDataReg_i_2_n_0));
  LUT3 #(
    .INIT(8'h1E)) 
    spiDataReg_i_4
       (.I0(\spiBitReg_reg_n_0_[1] ),
        .I1(\spiBitReg_reg_n_0_[0] ),
        .I2(\spiBitReg_reg_n_0_[2] ),
        .O(spiDataReg_i_4_n_0));
  LUT6 #(
    .INIT(64'hFCAF0CAFFCA00CA0)) 
    spiDataReg_i_5
       (.I0(\spiShiftReg_reg_n_0_[4] ),
        .I1(\spiShiftReg_reg_n_0_[5] ),
        .I2(\spiBitReg_reg_n_0_[0] ),
        .I3(\spiBitReg_reg_n_0_[1] ),
        .I4(\spiShiftReg_reg_n_0_[6] ),
        .I5(\spiShiftReg_reg_n_0_[7] ),
        .O(spiDataReg_i_5_n_0));
  LUT6 #(
    .INIT(64'hFCAF0CAFFCA00CA0)) 
    spiDataReg_i_6
       (.I0(\spiShiftReg_reg_n_0_[0] ),
        .I1(\spiShiftReg_reg_n_0_[1] ),
        .I2(\spiBitReg_reg_n_0_[0] ),
        .I3(\spiBitReg_reg_n_0_[1] ),
        .I4(\spiShiftReg_reg_n_0_[2] ),
        .I5(\spiShiftReg_reg_n_0_[3] ),
        .O(spiDataReg_i_6_n_0));
  FDRE #(
    .INIT(1'b0)) 
    spiDataReg_reg
       (.C(clk),
        .CE(spiDataReg),
        .D(spiDataReg_i_2_n_0),
        .Q(oled_sdin),
        .R(rst));
  MUXF7 spiDataReg_reg_i_3
       (.I0(spiDataReg_i_5_n_0),
        .I1(spiDataReg_i_6_n_0),
        .O(spiDataReg_reg_i_3_n_0),
        .S(spiDataReg_i_4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    \spiShiftReg[7]_i_1 
       (.I0(\FSM_onehot_spiStateReg_reg_n_0_[0] ),
        .I1(spiStart_reg_n_0),
        .O(spiShiftReg));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[0] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[0]),
        .Q(\spiShiftReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[1] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[1]),
        .Q(\spiShiftReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[2] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[2]),
        .Q(\spiShiftReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[3] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[3]),
        .Q(\spiShiftReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[4] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[4]),
        .Q(\spiShiftReg_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[5] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[5]),
        .Q(\spiShiftReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[6] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(spiTx[6]),
        .Q(\spiShiftReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiShiftReg_reg[7] 
       (.C(clk),
        .CE(spiShiftReg),
        .D(\spiTx_reg_n_0_[7] ),
        .Q(\spiShiftReg_reg_n_0_[7] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h08424410)) 
    spiStart_i_1
       (.I0(stateReg[0]),
        .I1(stateReg[1]),
        .I2(stateReg[2]),
        .I3(stateReg[4]),
        .I4(stateReg[3]),
        .O(spiStart));
  FDRE #(
    .INIT(1'b0)) 
    spiStart_reg
       (.C(clk),
        .CE(1'b1),
        .D(spiStart),
        .Q(spiStart_reg_n_0),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 spiStateReg1_carry
       (.CI(1'b0),
        .CO({spiStateReg1_carry_n_0,spiStateReg1_carry_n_1,spiStateReg1_carry_n_2,spiStateReg1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,spiStateReg1_carry_i_1_n_0,spiStateReg1_carry_i_2_n_0}),
        .O(NLW_spiStateReg1_carry_O_UNCONNECTED[3:0]),
        .S({spiStateReg1_carry_i_3_n_0,spiStateReg1_carry_i_4_n_0,spiStateReg1_carry_i_5_n_0,spiStateReg1_carry_i_6_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 spiStateReg1_carry__0
       (.CI(spiStateReg1_carry_n_0),
        .CO({spiStateReg1_carry__0_n_0,spiStateReg1_carry__0_n_1,spiStateReg1_carry__0_n_2,spiStateReg1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_spiStateReg1_carry__0_O_UNCONNECTED[3:0]),
        .S({spiStateReg1_carry__0_i_1_n_0,spiStateReg1_carry__0_i_2_n_0,spiStateReg1_carry__0_i_3_n_0,spiStateReg1_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__0_i_1
       (.I0(\spiCountReg_reg_n_0_[16] ),
        .I1(\spiCountReg_reg_n_0_[17] ),
        .O(spiStateReg1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__0_i_2
       (.I0(\spiCountReg_reg_n_0_[14] ),
        .I1(\spiCountReg_reg_n_0_[15] ),
        .O(spiStateReg1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__0_i_3
       (.I0(\spiCountReg_reg_n_0_[12] ),
        .I1(\spiCountReg_reg_n_0_[13] ),
        .O(spiStateReg1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__0_i_4
       (.I0(\spiCountReg_reg_n_0_[10] ),
        .I1(\spiCountReg_reg_n_0_[11] ),
        .O(spiStateReg1_carry__0_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 spiStateReg1_carry__1
       (.CI(spiStateReg1_carry__0_n_0),
        .CO({spiStateReg1_carry__1_n_0,spiStateReg1_carry__1_n_1,spiStateReg1_carry__1_n_2,spiStateReg1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_spiStateReg1_carry__1_O_UNCONNECTED[3:0]),
        .S({spiStateReg1_carry__1_i_1_n_0,spiStateReg1_carry__1_i_2_n_0,spiStateReg1_carry__1_i_3_n_0,spiStateReg1_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__1_i_1
       (.I0(\spiCountReg_reg_n_0_[24] ),
        .I1(\spiCountReg_reg_n_0_[25] ),
        .O(spiStateReg1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__1_i_2
       (.I0(\spiCountReg_reg_n_0_[22] ),
        .I1(\spiCountReg_reg_n_0_[23] ),
        .O(spiStateReg1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__1_i_3
       (.I0(\spiCountReg_reg_n_0_[20] ),
        .I1(\spiCountReg_reg_n_0_[21] ),
        .O(spiStateReg1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__1_i_4
       (.I0(\spiCountReg_reg_n_0_[18] ),
        .I1(\spiCountReg_reg_n_0_[19] ),
        .O(spiStateReg1_carry__1_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 spiStateReg1_carry__2
       (.CI(spiStateReg1_carry__1_n_0),
        .CO({NLW_spiStateReg1_carry__2_CO_UNCONNECTED[3],spiStateReg1_carry__2_n_1,spiStateReg1_carry__2_n_2,spiStateReg1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,\spiCountReg_reg_n_0_[31] ,1'b0,1'b0}),
        .O(NLW_spiStateReg1_carry__2_O_UNCONNECTED[3:0]),
        .S({1'b0,spiStateReg1_carry__2_i_1_n_0,spiStateReg1_carry__2_i_2_n_0,spiStateReg1_carry__2_i_3_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__2_i_1
       (.I0(\spiCountReg_reg_n_0_[30] ),
        .I1(\spiCountReg_reg_n_0_[31] ),
        .O(spiStateReg1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__2_i_2
       (.I0(\spiCountReg_reg_n_0_[28] ),
        .I1(\spiCountReg_reg_n_0_[29] ),
        .O(spiStateReg1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry__2_i_3
       (.I0(\spiCountReg_reg_n_0_[26] ),
        .I1(\spiCountReg_reg_n_0_[27] ),
        .O(spiStateReg1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry_i_1
       (.I0(\spiCountReg_reg_n_0_[4] ),
        .I1(\spiCountReg_reg_n_0_[5] ),
        .O(spiStateReg1_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    spiStateReg1_carry_i_2
       (.I0(\spiCountReg_reg_n_0_[3] ),
        .O(spiStateReg1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry_i_3
       (.I0(\spiCountReg_reg_n_0_[8] ),
        .I1(\spiCountReg_reg_n_0_[9] ),
        .O(spiStateReg1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    spiStateReg1_carry_i_4
       (.I0(\spiCountReg_reg_n_0_[6] ),
        .I1(\spiCountReg_reg_n_0_[7] ),
        .O(spiStateReg1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    spiStateReg1_carry_i_5
       (.I0(\spiCountReg_reg_n_0_[4] ),
        .I1(\spiCountReg_reg_n_0_[5] ),
        .O(spiStateReg1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    spiStateReg1_carry_i_6
       (.I0(\spiCountReg_reg_n_0_[3] ),
        .I1(\spiCountReg_reg_n_0_[2] ),
        .O(spiStateReg1_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h22FFF3002200F300)) 
    \spiTx[0]_i_1 
       (.I0(\dataByteReg_reg_n_0_[0] ),
        .I1(stateReg[2]),
        .I2(in29[0]),
        .I3(stateReg[3]),
        .I4(stateReg[1]),
        .I5(g0_b0_n_0),
        .O(\spiTx[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h22FFF3002200F300)) 
    \spiTx[1]_i_1 
       (.I0(\dataByteReg_reg_n_0_[1] ),
        .I1(stateReg[2]),
        .I2(in29[1]),
        .I3(stateReg[3]),
        .I4(stateReg[1]),
        .I5(g0_b1_n_0),
        .O(\spiTx[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h55400540)) 
    \spiTx[2]_i_1 
       (.I0(stateReg[2]),
        .I1(g0_b2_n_0),
        .I2(stateReg[1]),
        .I3(stateReg[3]),
        .I4(\dataByteReg_reg_n_0_[2] ),
        .O(\spiTx[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h55400540)) 
    \spiTx[3]_i_1 
       (.I0(stateReg[2]),
        .I1(g0_b3_n_0),
        .I2(stateReg[1]),
        .I3(stateReg[3]),
        .I4(\dataByteReg_reg_n_0_[3] ),
        .O(\spiTx[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00FFE200)) 
    \spiTx[4]_i_1 
       (.I0(g0_b4_n_0),
        .I1(stateReg[3]),
        .I2(\dataByteReg_reg_n_0_[4] ),
        .I3(stateReg[1]),
        .I4(stateReg[2]),
        .O(\spiTx[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2FF020F0)) 
    \spiTx[5]_i_1 
       (.I0(\dataByteReg_reg_n_0_[5] ),
        .I1(stateReg[2]),
        .I2(stateReg[3]),
        .I3(stateReg[1]),
        .I4(g0_b5_n_0),
        .O(\spiTx[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h44400040)) 
    \spiTx[6]_i_1 
       (.I0(stateReg[2]),
        .I1(stateReg[1]),
        .I2(g0_b6_n_0),
        .I3(stateReg[3]),
        .I4(\dataByteReg_reg_n_0_[6] ),
        .O(\spiTx[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h100A0290)) 
    \spiTx[7]_i_1 
       (.I0(stateReg[0]),
        .I1(stateReg[2]),
        .I2(stateReg[3]),
        .I3(stateReg[1]),
        .I4(stateReg[4]),
        .O(\spiTx[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h38)) 
    \spiTx[7]_i_2 
       (.I0(g0_b7_n_0),
        .I1(stateReg[1]),
        .I2(stateReg[3]),
        .O(\spiTx[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[0] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[0]_i_1_n_0 ),
        .Q(spiTx[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[1] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[1]_i_1_n_0 ),
        .Q(spiTx[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[2] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[2]_i_1_n_0 ),
        .Q(spiTx[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[3] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[3]_i_1_n_0 ),
        .Q(spiTx[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[4] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[4]_i_1_n_0 ),
        .Q(spiTx[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[5] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[5]_i_1_n_0 ),
        .Q(spiTx[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[6] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[6]_i_1_n_0 ),
        .Q(spiTx[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \spiTx_reg[7] 
       (.C(clk),
        .CE(\spiTx[7]_i_1_n_0 ),
        .D(\spiTx[7]_i_2_n_0 ),
        .Q(\spiTx_reg_n_0_[7] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \stateCodeDisplay[2]_i_1 
       (.I0(stateReg[1]),
        .I1(stateReg[4]),
        .I2(stateReg[2]),
        .I3(stateReg[3]),
        .I4(stateReg[0]),
        .I5(\stateReg1_inferred__2/i__carry__2_n_2 ),
        .O(holdKindDisplay));
  FDRE #(
    .INIT(1'b0)) 
    \stateCodeDisplay_reg[0] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(state_code[0]),
        .Q(stateCode[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \stateCodeDisplay_reg[1] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(state_code[1]),
        .Q(stateCode[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \stateCodeDisplay_reg[2] 
       (.C(clk),
        .CE(holdKindDisplay),
        .D(state_code[2]),
        .Q(stateCode[2]),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry
       (.CI(1'b0),
        .CO({stateReg1_carry_n_0,stateReg1_carry_n_1,stateReg1_carry_n_2,stateReg1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({stateReg1_carry_i_1_n_0,stateReg1_carry_i_2_n_0,1'b0,stateReg1_carry_i_3_n_0}),
        .O(NLW_stateReg1_carry_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry_i_4_n_0,stateReg1_carry_i_5_n_0,stateReg1_carry_i_6_n_0,stateReg1_carry_i_7_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__0
       (.CI(stateReg1_carry_n_0),
        .CO({stateReg1_carry__0_n_0,stateReg1_carry__0_n_1,stateReg1_carry__0_n_2,stateReg1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,stateReg1_carry__0_i_1_n_0}),
        .O(NLW_stateReg1_carry__0_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry__0_i_2_n_0,stateReg1_carry__0_i_3_n_0,stateReg1_carry__0_i_4_n_0,stateReg1_carry__0_i_5_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry__0_i_1
       (.I0(waitCount[9]),
        .O(stateReg1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__0_i_2
       (.I0(waitCount[14]),
        .I1(waitCount[15]),
        .O(stateReg1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__0_i_3
       (.I0(waitCount[12]),
        .I1(waitCount[13]),
        .O(stateReg1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__0_i_4
       (.I0(waitCount[10]),
        .I1(waitCount[11]),
        .O(stateReg1_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry__0_i_5
       (.I0(waitCount[9]),
        .I1(waitCount[8]),
        .O(stateReg1_carry__0_i_5_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__1
       (.CI(stateReg1_carry__0_n_0),
        .CO({stateReg1_carry__1_n_0,stateReg1_carry__1_n_1,stateReg1_carry__1_n_2,stateReg1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_stateReg1_carry__1_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry__1_i_1_n_0,stateReg1_carry__1_i_2_n_0,stateReg1_carry__1_i_3_n_0,stateReg1_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__1_i_1
       (.I0(waitCount[22]),
        .I1(waitCount[23]),
        .O(stateReg1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__1_i_2
       (.I0(waitCount[20]),
        .I1(waitCount[21]),
        .O(stateReg1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__1_i_3
       (.I0(waitCount[18]),
        .I1(waitCount[19]),
        .O(stateReg1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__1_i_4
       (.I0(waitCount[16]),
        .I1(waitCount[17]),
        .O(stateReg1_carry__1_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__2
       (.CI(stateReg1_carry__1_n_0),
        .CO({stateReg1_carry__2_n_0,stateReg1_carry__2_n_1,stateReg1_carry__2_n_2,stateReg1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({waitCount[31],1'b0,1'b0,1'b0}),
        .O(NLW_stateReg1_carry__2_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry__2_i_1_n_0,stateReg1_carry__2_i_2_n_0,stateReg1_carry__2_i_3_n_0,stateReg1_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_1
       (.I0(waitCount[30]),
        .I1(waitCount[31]),
        .O(stateReg1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_2
       (.I0(waitCount[28]),
        .I1(waitCount[29]),
        .O(stateReg1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_3
       (.I0(waitCount[26]),
        .I1(waitCount[27]),
        .O(stateReg1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_4
       (.I0(waitCount[24]),
        .I1(waitCount[25]),
        .O(stateReg1_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_1
       (.I0(waitCount[6]),
        .I1(waitCount[7]),
        .O(stateReg1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry_i_2
       (.I0(waitCount[4]),
        .I1(waitCount[5]),
        .O(stateReg1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_3
       (.I0(waitCount[0]),
        .I1(waitCount[1]),
        .O(stateReg1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_4
       (.I0(waitCount[6]),
        .I1(waitCount[7]),
        .O(stateReg1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry_i_5
       (.I0(waitCount[4]),
        .I1(waitCount[5]),
        .O(stateReg1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_6
       (.I0(waitCount[2]),
        .I1(waitCount[3]),
        .O(stateReg1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_7
       (.I0(waitCount[0]),
        .I1(waitCount[1]),
        .O(stateReg1_carry_i_7_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__0/i__carry_n_0 ,\stateReg1_inferred__0/i__carry_n_1 ,\stateReg1_inferred__0/i__carry_n_2 ,\stateReg1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__3_n_0,1'b0,1'b0,i__carry_i_2__1_n_0}),
        .O(\NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3_n_0,i__carry_i_4__3_n_0,i__carry_i_5__3_n_0,i__carry_i_6__3_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry__0 
       (.CI(\stateReg1_inferred__0/i__carry_n_0 ),
        .CO({\stateReg1_inferred__0/i__carry__0_n_0 ,\stateReg1_inferred__0/i__carry__0_n_1 ,\stateReg1_inferred__0/i__carry__0_n_2 ,\stateReg1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1__0_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4__0_n_0}),
        .O(\NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6__0_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry__1 
       (.CI(\stateReg1_inferred__0/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__0/i__carry__1_n_0 ,\stateReg1_inferred__0/i__carry__1_n_1 ,\stateReg1_inferred__0/i__carry__1_n_2 ,\stateReg1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i__carry__1_i_1_n_0,i__carry__1_i_2_n_0}),
        .O(\NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_3__0_n_0,i__carry__1_i_4__0_n_0,i__carry__1_i_5_n_0,i__carry__1_i_6_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry__2 
       (.CI(\stateReg1_inferred__0/i__carry__1_n_0 ),
        .CO({\NLW_stateReg1_inferred__0/i__carry__2_CO_UNCONNECTED [3:2],\stateReg1_inferred__0/i__carry__2_n_2 ,\stateReg1_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,waitCount[31],1'b0}),
        .O(\NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,i__carry__2_i_1__0_n_0,i__carry__2_i_2__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__1/i__carry_n_0 ,\stateReg1_inferred__1/i__carry_n_1 ,\stateReg1_inferred__1/i__carry_n_2 ,\stateReg1_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,i__carry_i_1__4_n_0,1'b0,i__carry_i_2__0_n_0}),
        .O(\NLW_stateReg1_inferred__1/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3__3_n_0,i__carry_i_4__2_n_0,i__carry_i_5__2_n_0,i__carry_i_6__2_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__1/i__carry__0 
       (.CI(\stateReg1_inferred__1/i__carry_n_0 ),
        .CO({\stateReg1_inferred__1/i__carry__0_n_0 ,\stateReg1_inferred__1/i__carry__0_n_1 ,\stateReg1_inferred__1/i__carry__0_n_2 ,\stateReg1_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2__0_n_0,i__carry__0_i_3__0_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_stateReg1_inferred__1/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5__0_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7__0_n_0,i__carry__0_i_8__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__1/i__carry__1 
       (.CI(\stateReg1_inferred__1/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__1/i__carry__1_n_0 ,\stateReg1_inferred__1/i__carry__1_n_1 ,\stateReg1_inferred__1/i__carry__1_n_2 ,\stateReg1_inferred__1/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__1/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_1__0_n_0,i__carry__1_i_2__0_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__1/i__carry__2 
       (.CI(\stateReg1_inferred__1/i__carry__1_n_0 ),
        .CO({\NLW_stateReg1_inferred__1/i__carry__2_CO_UNCONNECTED [3],\stateReg1_inferred__1/i__carry__2_n_1 ,\stateReg1_inferred__1/i__carry__2_n_2 ,\stateReg1_inferred__1/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,waitCount[31],1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__1/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__2/i__carry_n_0 ,\stateReg1_inferred__2/i__carry_n_1 ,\stateReg1_inferred__2/i__carry_n_2 ,\stateReg1_inferred__2/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,1'b0,i__carry_i_3__2_n_0}),
        .O(\NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_4_n_0,i__carry_i_5__1_n_0,i__carry_i_6__1_n_0,i__carry_i_7__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry__0 
       (.CI(\stateReg1_inferred__2/i__carry_n_0 ),
        .CO({\stateReg1_inferred__2/i__carry__0_n_0 ,\stateReg1_inferred__2/i__carry__0_n_1 ,\stateReg1_inferred__2/i__carry__0_n_2 ,\stateReg1_inferred__2/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__0_n_0,i__carry_i_2__2_n_0,i__carry_i_3__1_n_0,i__carry_i_4__1_n_0}),
        .O(\NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry__1 
       (.CI(\stateReg1_inferred__2/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__2/i__carry__1_n_0 ,\stateReg1_inferred__2/i__carry__1_n_1 ,\stateReg1_inferred__2/i__carry__1_n_2 ,\stateReg1_inferred__2/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i__carry_i_1__2_n_0,i__carry_i_2__4_n_0}),
        .O(\NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3__0_n_0,i__carry_i_4__0_n_0,i__carry_i_5__0_n_0,i__carry_i_6__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry__2 
       (.CI(\stateReg1_inferred__2/i__carry__1_n_0 ),
        .CO({\NLW_stateReg1_inferred__2/i__carry__2_CO_UNCONNECTED [3:2],\stateReg1_inferred__2/i__carry__2_n_2 ,\stateReg1_inferred__2/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,refreshCount[31],1'b0}),
        .O(\NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,i__carry_i_1__1_n_0,i__carry_i_2__3_n_0}));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    \waitCount[0]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(waitCount[0]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[0]_i_2_n_0 ),
        .O(\waitCount[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    \waitCount[0]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(waitCount[0]),
        .O(\waitCount[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[10]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[10]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[10]_i_2_n_0 ),
        .O(\waitCount[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[10]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[10]),
        .O(\waitCount[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[11]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[11]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[11]_i_2_n_0 ),
        .O(\waitCount[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[11]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[11]),
        .O(\waitCount[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[12]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[12]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[12]_i_3_n_0 ),
        .O(\waitCount[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[12]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[12]),
        .O(\waitCount[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[13]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[13]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[13]_i_2_n_0 ),
        .O(\waitCount[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[13]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[13]),
        .O(\waitCount[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[14]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[14]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[14]_i_2_n_0 ),
        .O(\waitCount[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[14]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[14]),
        .O(\waitCount[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[15]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[15]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[15]_i_2_n_0 ),
        .O(\waitCount[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[15]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[15]),
        .O(\waitCount[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[16]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[16]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[16]_i_3_n_0 ),
        .O(\waitCount[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[16]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[16]),
        .O(\waitCount[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[17]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[17]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[17]_i_2_n_0 ),
        .O(\waitCount[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[17]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[17]),
        .O(\waitCount[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[18]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[18]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[18]_i_2_n_0 ),
        .O(\waitCount[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[18]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[18]),
        .O(\waitCount[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[19]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[19]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[19]_i_2_n_0 ),
        .O(\waitCount[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[19]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[19]),
        .O(\waitCount[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[1]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[1]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[1]_i_2_n_0 ),
        .O(\waitCount[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[1]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[1]),
        .O(\waitCount[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[20]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[20]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[20]_i_3_n_0 ),
        .O(\waitCount[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[20]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[20]),
        .O(\waitCount[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[21]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[21]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[21]_i_2_n_0 ),
        .O(\waitCount[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[21]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[21]),
        .O(\waitCount[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[22]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[22]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[22]_i_2_n_0 ),
        .O(\waitCount[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[22]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[22]),
        .O(\waitCount[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[23]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[23]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[23]_i_2_n_0 ),
        .O(\waitCount[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[23]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[23]),
        .O(\waitCount[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[24]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[24]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[24]_i_3_n_0 ),
        .O(\waitCount[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[24]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[24]),
        .O(\waitCount[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[25]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[25]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[25]_i_2_n_0 ),
        .O(\waitCount[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[25]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[25]),
        .O(\waitCount[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[26]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[26]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[26]_i_2_n_0 ),
        .O(\waitCount[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[26]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[26]),
        .O(\waitCount[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[27]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[27]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[27]_i_2_n_0 ),
        .O(\waitCount[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[27]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[27]),
        .O(\waitCount[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[28]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[28]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[28]_i_3_n_0 ),
        .O(\waitCount[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[28]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[28]),
        .O(\waitCount[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[29]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[29]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[29]_i_2_n_0 ),
        .O(\waitCount[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[29]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[29]),
        .O(\waitCount[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[2]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[2]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[2]_i_2_n_0 ),
        .O(\waitCount[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[2]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[2]),
        .O(\waitCount[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[30]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[30]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[30]_i_2_n_0 ),
        .O(\waitCount[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[30]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[30]),
        .O(\waitCount[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1010100001010101)) 
    \waitCount[31]_i_1 
       (.I0(stateReg[4]),
        .I1(stateReg[3]),
        .I2(stateReg[1]),
        .I3(stateReg[0]),
        .I4(\waitCount[31]_i_3_n_0 ),
        .I5(stateReg[2]),
        .O(\waitCount[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[31]_i_2 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[31]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[31]_i_5_n_0 ),
        .O(\waitCount[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4444444440000000)) 
    \waitCount[31]_i_3 
       (.I0(spiBusy_reg_n_0),
        .I1(\initIndex_reg_n_0_[4] ),
        .I2(\initIndex_reg_n_0_[0] ),
        .I3(\initIndex_reg_n_0_[1] ),
        .I4(\initIndex_reg_n_0_[2] ),
        .I5(\initIndex_reg_n_0_[3] ),
        .O(\waitCount[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[31]_i_5 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[31]),
        .O(\waitCount[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[3]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[3]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[3]_i_2_n_0 ),
        .O(\waitCount[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[3]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[3]),
        .O(\waitCount[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[4]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[4]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[4]_i_3_n_0 ),
        .O(\waitCount[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[4]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[4]),
        .O(\waitCount[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[5]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[5]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[5]_i_2_n_0 ),
        .O(\waitCount[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[5]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[5]),
        .O(\waitCount[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[6]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[6]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[6]_i_2_n_0 ),
        .O(\waitCount[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[6]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[6]),
        .O(\waitCount[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[7]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[7]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[7]_i_2_n_0 ),
        .O(\waitCount[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[7]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[7]),
        .O(\waitCount[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[8]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[8]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[8]_i_3_n_0 ),
        .O(\waitCount[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[8]_i_3 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[8]),
        .O(\waitCount[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \waitCount[9]_i_1 
       (.I0(\stateReg1_inferred__0/i__carry__2_n_2 ),
        .I1(p_1_in[9]),
        .I2(stateReg[0]),
        .I3(spiBusy_reg_n_0),
        .I4(stateReg[2]),
        .I5(\waitCount[9]_i_2_n_0 ),
        .O(\waitCount[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'hB800)) 
    \waitCount[9]_i_2 
       (.I0(stateReg1_carry__2_n_0),
        .I1(stateReg[0]),
        .I2(\stateReg1_inferred__1/i__carry__2_n_1 ),
        .I3(p_1_in[9]),
        .O(\waitCount[9]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[0] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[0]_i_1_n_0 ),
        .Q(waitCount[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[10] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[10]_i_1_n_0 ),
        .Q(waitCount[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[11] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[11]_i_1_n_0 ),
        .Q(waitCount[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[12] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[12]_i_1_n_0 ),
        .Q(waitCount[12]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[12]_i_2 
       (.CI(\waitCount_reg[8]_i_2_n_0 ),
        .CO({\waitCount_reg[12]_i_2_n_0 ,\waitCount_reg[12]_i_2_n_1 ,\waitCount_reg[12]_i_2_n_2 ,\waitCount_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[12:9]),
        .S(waitCount[12:9]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[13] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[13]_i_1_n_0 ),
        .Q(waitCount[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[14] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[14]_i_1_n_0 ),
        .Q(waitCount[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[15] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[15]_i_1_n_0 ),
        .Q(waitCount[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[16] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[16]_i_1_n_0 ),
        .Q(waitCount[16]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[16]_i_2 
       (.CI(\waitCount_reg[12]_i_2_n_0 ),
        .CO({\waitCount_reg[16]_i_2_n_0 ,\waitCount_reg[16]_i_2_n_1 ,\waitCount_reg[16]_i_2_n_2 ,\waitCount_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[16:13]),
        .S(waitCount[16:13]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[17] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[17]_i_1_n_0 ),
        .Q(waitCount[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[18] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[18]_i_1_n_0 ),
        .Q(waitCount[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[19] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[19]_i_1_n_0 ),
        .Q(waitCount[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[1] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[1]_i_1_n_0 ),
        .Q(waitCount[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[20] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[20]_i_1_n_0 ),
        .Q(waitCount[20]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[20]_i_2 
       (.CI(\waitCount_reg[16]_i_2_n_0 ),
        .CO({\waitCount_reg[20]_i_2_n_0 ,\waitCount_reg[20]_i_2_n_1 ,\waitCount_reg[20]_i_2_n_2 ,\waitCount_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[20:17]),
        .S(waitCount[20:17]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[21] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[21]_i_1_n_0 ),
        .Q(waitCount[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[22] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[22]_i_1_n_0 ),
        .Q(waitCount[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[23] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[23]_i_1_n_0 ),
        .Q(waitCount[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[24] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[24]_i_1_n_0 ),
        .Q(waitCount[24]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[24]_i_2 
       (.CI(\waitCount_reg[20]_i_2_n_0 ),
        .CO({\waitCount_reg[24]_i_2_n_0 ,\waitCount_reg[24]_i_2_n_1 ,\waitCount_reg[24]_i_2_n_2 ,\waitCount_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[24:21]),
        .S(waitCount[24:21]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[25] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[25]_i_1_n_0 ),
        .Q(waitCount[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[26] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[26]_i_1_n_0 ),
        .Q(waitCount[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[27] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[27]_i_1_n_0 ),
        .Q(waitCount[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[28] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[28]_i_1_n_0 ),
        .Q(waitCount[28]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[28]_i_2 
       (.CI(\waitCount_reg[24]_i_2_n_0 ),
        .CO({\waitCount_reg[28]_i_2_n_0 ,\waitCount_reg[28]_i_2_n_1 ,\waitCount_reg[28]_i_2_n_2 ,\waitCount_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[28:25]),
        .S(waitCount[28:25]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[29] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[29]_i_1_n_0 ),
        .Q(waitCount[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[2] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[2]_i_1_n_0 ),
        .Q(waitCount[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[30] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[30]_i_1_n_0 ),
        .Q(waitCount[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[31] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[31]_i_2_n_0 ),
        .Q(waitCount[31]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[31]_i_4 
       (.CI(\waitCount_reg[28]_i_2_n_0 ),
        .CO({\NLW_waitCount_reg[31]_i_4_CO_UNCONNECTED [3:2],\waitCount_reg[31]_i_4_n_2 ,\waitCount_reg[31]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_waitCount_reg[31]_i_4_O_UNCONNECTED [3],p_1_in[31:29]}),
        .S({1'b0,waitCount[31:29]}));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[3] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[3]_i_1_n_0 ),
        .Q(waitCount[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[4] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[4]_i_1_n_0 ),
        .Q(waitCount[4]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\waitCount_reg[4]_i_2_n_0 ,\waitCount_reg[4]_i_2_n_1 ,\waitCount_reg[4]_i_2_n_2 ,\waitCount_reg[4]_i_2_n_3 }),
        .CYINIT(waitCount[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[4:1]),
        .S(waitCount[4:1]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[5] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[5]_i_1_n_0 ),
        .Q(waitCount[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[6] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[6]_i_1_n_0 ),
        .Q(waitCount[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[7] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[7]_i_1_n_0 ),
        .Q(waitCount[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[8] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[8]_i_1_n_0 ),
        .Q(waitCount[8]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[8]_i_2 
       (.CI(\waitCount_reg[4]_i_2_n_0 ),
        .CO({\waitCount_reg[8]_i_2_n_0 ,\waitCount_reg[8]_i_2_n_1 ,\waitCount_reg[8]_i_2_n_2 ,\waitCount_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[8:5]),
        .S(waitCount[8:5]));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[9] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[9]_i_1_n_0 ),
        .Q(waitCount[9]),
        .R(rst));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
