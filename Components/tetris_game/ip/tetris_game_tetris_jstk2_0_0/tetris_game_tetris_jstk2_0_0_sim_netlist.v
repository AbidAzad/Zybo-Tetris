// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Fri May  1 19:53:08 2026
// Host        : Nexus running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/abill/Desktop/Code
//               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_jstk2_0_0/tetris_game_tetris_jstk2_0_0_sim_netlist.v}
// Design      : tetris_game_tetris_jstk2_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_tetris_jstk2_0_0,tetris_jstk2,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "tetris_jstk2,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_tetris_jstk2_0_0
   (clk,
    rst,
    jstk_cs,
    jstk_sclk,
    jstk_mosi,
    jstk_miso,
    move_left,
    move_right,
    center_btn,
    trigger_btn,
    raw_x,
    raw_y);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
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

  wire center_btn;
  wire clk;
  wire jstk_cs;
  wire jstk_miso;
  wire jstk_mosi;
  wire jstk_sclk;
  wire move_left;
  wire move_right;
  wire [7:0]raw_x;
  wire [7:0]raw_y;
  wire rst;
  wire trigger_btn;

  tetris_game_tetris_jstk2_0_0_tetris_jstk2 U0
       (.center_btn(center_btn),
        .clk(clk),
        .jstk_cs(jstk_cs),
        .jstk_miso(jstk_miso),
        .jstk_mosi(jstk_mosi),
        .jstk_sclk(jstk_sclk),
        .move_left(move_left),
        .move_right(move_right),
        .raw_x(raw_x),
        .raw_y(raw_y),
        .rst(rst),
        .trigger_btn(trigger_btn));
endmodule

(* ORIG_REF_NAME = "tetris_jstk2" *) 
module tetris_game_tetris_jstk2_0_0_tetris_jstk2
   (move_left,
    move_right,
    center_btn,
    trigger_btn,
    raw_x,
    raw_y,
    jstk_cs,
    jstk_sclk,
    jstk_mosi,
    rst,
    clk,
    jstk_miso);
  output move_left;
  output move_right;
  output center_btn;
  output trigger_btn;
  output [7:0]raw_x;
  output [7:0]raw_y;
  output jstk_cs;
  output jstk_sclk;
  output jstk_mosi;
  input rst;
  input clk;
  input jstk_miso;

  wire \FSM_sequential_stateReg[1]_i_2_n_0 ;
  wire \FSM_sequential_stateReg[1]_i_3_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_10_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_11_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_12_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_13_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_15_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_16_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_17_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_18_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_1_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_20_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_21_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_22_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_23_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_24_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_25_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_26_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_27_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_28_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_29_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_30_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_31_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_3_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_5_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_6_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_7_n_0 ;
  wire \FSM_sequential_stateReg[3]_i_8_n_0 ;
  wire \FSM_sequential_stateReg_reg[3]_i_14_n_0 ;
  wire \FSM_sequential_stateReg_reg[3]_i_14_n_1 ;
  wire \FSM_sequential_stateReg_reg[3]_i_14_n_2 ;
  wire \FSM_sequential_stateReg_reg[3]_i_14_n_3 ;
  wire \FSM_sequential_stateReg_reg[3]_i_19_n_0 ;
  wire \FSM_sequential_stateReg_reg[3]_i_19_n_1 ;
  wire \FSM_sequential_stateReg_reg[3]_i_19_n_2 ;
  wire \FSM_sequential_stateReg_reg[3]_i_19_n_3 ;
  wire \FSM_sequential_stateReg_reg[3]_i_4_n_0 ;
  wire \FSM_sequential_stateReg_reg[3]_i_4_n_1 ;
  wire \FSM_sequential_stateReg_reg[3]_i_4_n_2 ;
  wire \FSM_sequential_stateReg_reg[3]_i_4_n_3 ;
  wire \FSM_sequential_stateReg_reg[3]_i_9_n_0 ;
  wire \FSM_sequential_stateReg_reg[3]_i_9_n_1 ;
  wire \FSM_sequential_stateReg_reg[3]_i_9_n_2 ;
  wire \FSM_sequential_stateReg_reg[3]_i_9_n_3 ;
  wire \bitIndexReg[0]_i_1_n_0 ;
  wire \bitIndexReg[1]_i_1_n_0 ;
  wire \bitIndexReg[2]_i_1_n_0 ;
  wire \bitIndexReg[2]_i_2_n_0 ;
  wire \bitIndexReg_reg_n_0_[0] ;
  wire \bitIndexReg_reg_n_0_[1] ;
  wire \bitIndexReg_reg_n_0_[2] ;
  wire \byteIndexReg[0]_i_1_n_0 ;
  wire \byteIndexReg[1]_i_1_n_0 ;
  wire \byteIndexReg[2]_i_1_n_0 ;
  wire \byteIndexReg[2]_i_2_n_0 ;
  wire \byteIndexReg_reg_n_0_[0] ;
  wire \byteIndexReg_reg_n_0_[1] ;
  wire \byteIndexReg_reg_n_0_[2] ;
  wire center_btn;
  wire clk;
  wire csReg_i_1_n_0;
  wire csReg_i_2_n_0;
  wire csReg_i_3_n_0;
  wire \heldDirectionReg[0]_i_1_n_0 ;
  wire \heldDirectionReg[0]_i_2_n_0 ;
  wire \heldDirectionReg[0]_i_3_n_0 ;
  wire \heldDirectionReg[0]_i_4_n_0 ;
  wire \heldDirectionReg[1]_i_1_n_0 ;
  wire \heldDirectionReg[1]_i_2_n_0 ;
  wire \heldDirectionReg_reg_n_0_[0] ;
  wire \heldDirectionReg_reg_n_0_[1] ;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_1__1_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2__0_n_0;
  wire i__carry__0_i_2__1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3__0_n_0;
  wire i__carry__0_i_3__1_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4__0_n_0;
  wire i__carry__0_i_4__1_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5__0_n_0;
  wire i__carry__0_i_5__1_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6__0_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__1_i_1__0_n_0;
  wire i__carry__1_i_1__1_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2__0_n_0;
  wire i__carry__1_i_2__1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3__0_n_0;
  wire i__carry__1_i_3__1_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4__0_n_0;
  wire i__carry__1_i_4__1_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__2_i_1__0_n_0;
  wire i__carry__2_i_1__1_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2__0_n_0;
  wire i__carry__2_i_2__1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3__0_n_0;
  wire i__carry__2_i_3__1_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4__0_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1__1_n_0;
  wire i__carry_i_1__2_n_0;
  wire i__carry_i_1__3_n_0;
  wire i__carry_i_1__4_n_0;
  wire i__carry_i_1__5_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2__1_n_0;
  wire i__carry_i_2__2_n_0;
  wire i__carry_i_2__3_n_0;
  wire i__carry_i_2__4_n_0;
  wire i__carry_i_2__5_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3__1_n_0;
  wire i__carry_i_3__2_n_0;
  wire i__carry_i_3__3_n_0;
  wire i__carry_i_3__4_n_0;
  wire i__carry_i_3__5_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4__1_n_0;
  wire i__carry_i_4__2_n_0;
  wire i__carry_i_4__3_n_0;
  wire i__carry_i_4__4_n_0;
  wire i__carry_i_4__5_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5__0_n_0;
  wire i__carry_i_5__1_n_0;
  wire i__carry_i_5__2_n_0;
  wire i__carry_i_5__3_n_0;
  wire i__carry_i_5__4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6__0_n_0;
  wire i__carry_i_6__1_n_0;
  wire i__carry_i_6__2_n_0;
  wire i__carry_i_6__3_n_0;
  wire i__carry_i_6__4_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7__0_n_0;
  wire i__carry_i_7__1_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire jstk_cs;
  wire jstk_miso;
  wire jstk_mosi;
  wire jstk_sclk;
  wire leftPulseReg;
  wire leftPulseReg_i_10_n_0;
  wire leftPulseReg_i_11_n_0;
  wire leftPulseReg_i_12_n_0;
  wire leftPulseReg_i_13_n_0;
  wire leftPulseReg_i_14_n_0;
  wire leftPulseReg_i_15_n_0;
  wire leftPulseReg_i_16_n_0;
  wire leftPulseReg_i_17_n_0;
  wire leftPulseReg_i_18_n_0;
  wire leftPulseReg_i_19_n_0;
  wire leftPulseReg_i_20_n_0;
  wire leftPulseReg_i_21_n_0;
  wire leftPulseReg_i_22_n_0;
  wire leftPulseReg_i_23_n_0;
  wire leftPulseReg_i_24_n_0;
  wire leftPulseReg_i_25_n_0;
  wire leftPulseReg_i_2_n_0;
  wire leftPulseReg_i_3_n_0;
  wire leftPulseReg_i_4_n_0;
  wire leftPulseReg_i_5_n_0;
  wire leftPulseReg_i_6_n_0;
  wire leftPulseReg_i_7_n_0;
  wire leftPulseReg_i_8_n_0;
  wire leftPulseReg_i_9_n_0;
  wire mosiReg_i_1_n_0;
  wire mosiReg_i_2_n_0;
  wire mosiReg_i_3_n_0;
  wire mosiReg_i_4_n_0;
  wire move_left;
  wire move_right;
  wire p_0_in;
  wire [0:0]pollCount;
  wire \pollCount[0]_i_3_n_0 ;
  wire \pollCount[0]_i_4_n_0 ;
  wire \pollCount[0]_i_5_n_0 ;
  wire \pollCount[0]_i_6_n_0 ;
  wire \pollCount[12]_i_2_n_0 ;
  wire \pollCount[12]_i_3_n_0 ;
  wire \pollCount[12]_i_4_n_0 ;
  wire \pollCount[12]_i_5_n_0 ;
  wire \pollCount[16]_i_2_n_0 ;
  wire \pollCount[16]_i_3_n_0 ;
  wire \pollCount[16]_i_4_n_0 ;
  wire \pollCount[16]_i_5_n_0 ;
  wire \pollCount[20]_i_2_n_0 ;
  wire \pollCount[20]_i_3_n_0 ;
  wire \pollCount[20]_i_4_n_0 ;
  wire \pollCount[20]_i_5_n_0 ;
  wire \pollCount[24]_i_2_n_0 ;
  wire \pollCount[24]_i_3_n_0 ;
  wire \pollCount[24]_i_4_n_0 ;
  wire \pollCount[24]_i_5_n_0 ;
  wire \pollCount[28]_i_2_n_0 ;
  wire \pollCount[28]_i_3_n_0 ;
  wire \pollCount[28]_i_4_n_0 ;
  wire \pollCount[28]_i_5_n_0 ;
  wire \pollCount[4]_i_2_n_0 ;
  wire \pollCount[4]_i_3_n_0 ;
  wire \pollCount[4]_i_4_n_0 ;
  wire \pollCount[4]_i_5_n_0 ;
  wire \pollCount[8]_i_2_n_0 ;
  wire \pollCount[8]_i_3_n_0 ;
  wire \pollCount[8]_i_4_n_0 ;
  wire \pollCount[8]_i_5_n_0 ;
  wire [31:0]pollCount_reg;
  wire \pollCount_reg[0]_i_2_n_0 ;
  wire \pollCount_reg[0]_i_2_n_1 ;
  wire \pollCount_reg[0]_i_2_n_2 ;
  wire \pollCount_reg[0]_i_2_n_3 ;
  wire \pollCount_reg[0]_i_2_n_4 ;
  wire \pollCount_reg[0]_i_2_n_5 ;
  wire \pollCount_reg[0]_i_2_n_6 ;
  wire \pollCount_reg[0]_i_2_n_7 ;
  wire \pollCount_reg[12]_i_1_n_0 ;
  wire \pollCount_reg[12]_i_1_n_1 ;
  wire \pollCount_reg[12]_i_1_n_2 ;
  wire \pollCount_reg[12]_i_1_n_3 ;
  wire \pollCount_reg[12]_i_1_n_4 ;
  wire \pollCount_reg[12]_i_1_n_5 ;
  wire \pollCount_reg[12]_i_1_n_6 ;
  wire \pollCount_reg[12]_i_1_n_7 ;
  wire \pollCount_reg[16]_i_1_n_0 ;
  wire \pollCount_reg[16]_i_1_n_1 ;
  wire \pollCount_reg[16]_i_1_n_2 ;
  wire \pollCount_reg[16]_i_1_n_3 ;
  wire \pollCount_reg[16]_i_1_n_4 ;
  wire \pollCount_reg[16]_i_1_n_5 ;
  wire \pollCount_reg[16]_i_1_n_6 ;
  wire \pollCount_reg[16]_i_1_n_7 ;
  wire \pollCount_reg[20]_i_1_n_0 ;
  wire \pollCount_reg[20]_i_1_n_1 ;
  wire \pollCount_reg[20]_i_1_n_2 ;
  wire \pollCount_reg[20]_i_1_n_3 ;
  wire \pollCount_reg[20]_i_1_n_4 ;
  wire \pollCount_reg[20]_i_1_n_5 ;
  wire \pollCount_reg[20]_i_1_n_6 ;
  wire \pollCount_reg[20]_i_1_n_7 ;
  wire \pollCount_reg[24]_i_1_n_0 ;
  wire \pollCount_reg[24]_i_1_n_1 ;
  wire \pollCount_reg[24]_i_1_n_2 ;
  wire \pollCount_reg[24]_i_1_n_3 ;
  wire \pollCount_reg[24]_i_1_n_4 ;
  wire \pollCount_reg[24]_i_1_n_5 ;
  wire \pollCount_reg[24]_i_1_n_6 ;
  wire \pollCount_reg[24]_i_1_n_7 ;
  wire \pollCount_reg[28]_i_1_n_1 ;
  wire \pollCount_reg[28]_i_1_n_2 ;
  wire \pollCount_reg[28]_i_1_n_3 ;
  wire \pollCount_reg[28]_i_1_n_4 ;
  wire \pollCount_reg[28]_i_1_n_5 ;
  wire \pollCount_reg[28]_i_1_n_6 ;
  wire \pollCount_reg[28]_i_1_n_7 ;
  wire \pollCount_reg[4]_i_1_n_0 ;
  wire \pollCount_reg[4]_i_1_n_1 ;
  wire \pollCount_reg[4]_i_1_n_2 ;
  wire \pollCount_reg[4]_i_1_n_3 ;
  wire \pollCount_reg[4]_i_1_n_4 ;
  wire \pollCount_reg[4]_i_1_n_5 ;
  wire \pollCount_reg[4]_i_1_n_6 ;
  wire \pollCount_reg[4]_i_1_n_7 ;
  wire \pollCount_reg[8]_i_1_n_0 ;
  wire \pollCount_reg[8]_i_1_n_1 ;
  wire \pollCount_reg[8]_i_1_n_2 ;
  wire \pollCount_reg[8]_i_1_n_3 ;
  wire \pollCount_reg[8]_i_1_n_4 ;
  wire \pollCount_reg[8]_i_1_n_5 ;
  wire \pollCount_reg[8]_i_1_n_6 ;
  wire \pollCount_reg[8]_i_1_n_7 ;
  wire [7:0]raw_x;
  wire [7:0]raw_y;
  wire [4:0]repeatWaitReg;
  wire \repeatWaitReg[0]_i_1_n_0 ;
  wire \repeatWaitReg[1]_i_1_n_0 ;
  wire \repeatWaitReg[2]_i_1_n_0 ;
  wire \repeatWaitReg[3]_i_1_n_0 ;
  wire \repeatWaitReg[4]_i_2_n_0 ;
  wire \repeatWaitReg[4]_i_3_n_0 ;
  wire rightPulseReg;
  wire rightPulseReg_i_2_n_0;
  wire rightPulseReg_i_3_n_0;
  wire rst;
  wire [7:0]\rxBytesReg[0] ;
  wire \rxBytesReg[0][7]_i_1_n_0 ;
  wire \rxBytesReg[0][7]_i_2_n_0 ;
  wire [0:0]\rxBytesReg[1]_4 ;
  wire [0:0]\rxBytesReg[2]_3 ;
  wire [0:0]\rxBytesReg[3]_2 ;
  wire \rxBytesReg[4][7]_i_2_n_0 ;
  wire [0:0]\rxBytesReg[4]_0 ;
  wire \rxBytesReg[5][7]_i_2_n_0 ;
  wire [0:0]\rxBytesReg[5]_5 ;
  wire \rxBytesReg[6][7]_i_3_n_0 ;
  wire \rxBytesReg[6][7]_i_4_n_0 ;
  wire \rxBytesReg[6][7]_i_5_n_0 ;
  wire [0:0]\rxBytesReg[6]_1 ;
  wire \rxBytesReg_reg_n_0_[0][0] ;
  wire \rxBytesReg_reg_n_0_[0][1] ;
  wire \rxBytesReg_reg_n_0_[0][2] ;
  wire \rxBytesReg_reg_n_0_[0][3] ;
  wire \rxBytesReg_reg_n_0_[0][4] ;
  wire \rxBytesReg_reg_n_0_[0][5] ;
  wire \rxBytesReg_reg_n_0_[0][6] ;
  wire \rxBytesReg_reg_n_0_[0][7] ;
  wire \rxBytesReg_reg_n_0_[1][0] ;
  wire \rxBytesReg_reg_n_0_[1][1] ;
  wire \rxBytesReg_reg_n_0_[1][2] ;
  wire \rxBytesReg_reg_n_0_[1][3] ;
  wire \rxBytesReg_reg_n_0_[1][4] ;
  wire \rxBytesReg_reg_n_0_[1][5] ;
  wire \rxBytesReg_reg_n_0_[1][6] ;
  wire \rxBytesReg_reg_n_0_[1][7] ;
  wire \rxBytesReg_reg_n_0_[2][0] ;
  wire \rxBytesReg_reg_n_0_[2][1] ;
  wire \rxBytesReg_reg_n_0_[2][2] ;
  wire \rxBytesReg_reg_n_0_[2][3] ;
  wire \rxBytesReg_reg_n_0_[2][4] ;
  wire \rxBytesReg_reg_n_0_[2][5] ;
  wire \rxBytesReg_reg_n_0_[2][6] ;
  wire \rxBytesReg_reg_n_0_[2][7] ;
  wire \rxBytesReg_reg_n_0_[3][0] ;
  wire \rxBytesReg_reg_n_0_[3][1] ;
  wire \rxBytesReg_reg_n_0_[3][2] ;
  wire \rxBytesReg_reg_n_0_[3][3] ;
  wire \rxBytesReg_reg_n_0_[3][4] ;
  wire \rxBytesReg_reg_n_0_[3][5] ;
  wire \rxBytesReg_reg_n_0_[3][6] ;
  wire \rxBytesReg_reg_n_0_[3][7] ;
  wire \rxBytesReg_reg_n_0_[4][0] ;
  wire \rxBytesReg_reg_n_0_[4][2] ;
  wire \rxBytesReg_reg_n_0_[4][3] ;
  wire \rxBytesReg_reg_n_0_[4][4] ;
  wire \rxBytesReg_reg_n_0_[4][5] ;
  wire \rxBytesReg_reg_n_0_[4][6] ;
  wire \rxBytesReg_reg_n_0_[4][7] ;
  wire \rxBytesReg_reg_n_0_[5][0] ;
  wire \rxBytesReg_reg_n_0_[5][1] ;
  wire \rxBytesReg_reg_n_0_[5][2] ;
  wire \rxBytesReg_reg_n_0_[5][3] ;
  wire \rxBytesReg_reg_n_0_[5][4] ;
  wire \rxBytesReg_reg_n_0_[5][5] ;
  wire \rxBytesReg_reg_n_0_[5][6] ;
  wire \rxBytesReg_reg_n_0_[5][7] ;
  wire \rxBytesReg_reg_n_0_[6][0] ;
  wire \rxBytesReg_reg_n_0_[6][1] ;
  wire \rxBytesReg_reg_n_0_[6][2] ;
  wire \rxBytesReg_reg_n_0_[6][3] ;
  wire \rxBytesReg_reg_n_0_[6][4] ;
  wire \rxBytesReg_reg_n_0_[6][5] ;
  wire \rxBytesReg_reg_n_0_[6][6] ;
  wire \rxBytesReg_reg_n_0_[6][7] ;
  wire [7:7]rxShiftReg;
  wire \rxShiftReg[0]_i_1_n_0 ;
  wire \rxShiftReg[0]_i_2_n_0 ;
  wire \rxShiftReg[1]_i_1_n_0 ;
  wire \rxShiftReg[2]_i_1_n_0 ;
  wire \rxShiftReg[3]_i_1_n_0 ;
  wire \rxShiftReg[3]_i_2_n_0 ;
  wire \rxShiftReg[4]_i_1_n_0 ;
  wire \rxShiftReg[4]_i_2_n_0 ;
  wire \rxShiftReg[5]_i_1_n_0 ;
  wire \rxShiftReg[5]_i_2_n_0 ;
  wire \rxShiftReg[6]_i_1_n_0 ;
  wire \rxShiftReg[6]_i_2_n_0 ;
  wire \rxShiftReg[7]_i_1_n_0 ;
  wire \rxShiftReg[7]_i_3_n_0 ;
  wire \rxShiftReg[7]_i_4_n_0 ;
  wire \rxShiftReg[7]_i_5_n_0 ;
  wire \rxShiftReg_reg_n_0_[0] ;
  wire \rxShiftReg_reg_n_0_[1] ;
  wire \rxShiftReg_reg_n_0_[2] ;
  wire \rxShiftReg_reg_n_0_[3] ;
  wire \rxShiftReg_reg_n_0_[4] ;
  wire \rxShiftReg_reg_n_0_[5] ;
  wire \rxShiftReg_reg_n_0_[6] ;
  wire \rxShiftReg_reg_n_0_[7] ;
  wire sclkReg_i_10_n_0;
  wire sclkReg_i_11_n_0;
  wire sclkReg_i_12_n_0;
  wire sclkReg_i_14_n_0;
  wire sclkReg_i_15_n_0;
  wire sclkReg_i_16_n_0;
  wire sclkReg_i_17_n_0;
  wire sclkReg_i_18_n_0;
  wire sclkReg_i_19_n_0;
  wire sclkReg_i_1_n_0;
  wire sclkReg_i_20_n_0;
  wire sclkReg_i_21_n_0;
  wire sclkReg_i_22_n_0;
  wire sclkReg_i_23_n_0;
  wire sclkReg_i_24_n_0;
  wire sclkReg_i_4_n_0;
  wire sclkReg_i_5_n_0;
  wire sclkReg_i_6_n_0;
  wire sclkReg_i_7_n_0;
  wire sclkReg_i_9_n_0;
  wire sclkReg_reg_i_13_n_0;
  wire sclkReg_reg_i_13_n_1;
  wire sclkReg_reg_i_13_n_2;
  wire sclkReg_reg_i_13_n_3;
  wire sclkReg_reg_i_2_n_0;
  wire sclkReg_reg_i_2_n_1;
  wire sclkReg_reg_i_2_n_2;
  wire sclkReg_reg_i_2_n_3;
  wire sclkReg_reg_i_3_n_0;
  wire sclkReg_reg_i_3_n_1;
  wire sclkReg_reg_i_3_n_2;
  wire sclkReg_reg_i_3_n_3;
  wire sclkReg_reg_i_8_n_0;
  wire sclkReg_reg_i_8_n_1;
  wire sclkReg_reg_i_8_n_2;
  wire sclkReg_reg_i_8_n_3;
  wire softDropPulseReg;
  wire softDropPulseReg_i_2_n_0;
  wire [3:0]stateReg;
  wire stateReg1_carry__0_i_1_n_0;
  wire stateReg1_carry__0_i_2_n_0;
  wire stateReg1_carry__0_i_3_n_0;
  wire stateReg1_carry__0_i_4_n_0;
  wire stateReg1_carry__0_i_5_n_0;
  wire stateReg1_carry__0_i_6_n_0;
  wire stateReg1_carry__0_i_7_n_0;
  wire stateReg1_carry__0_n_0;
  wire stateReg1_carry__0_n_1;
  wire stateReg1_carry__0_n_2;
  wire stateReg1_carry__0_n_3;
  wire stateReg1_carry__1_i_1_n_0;
  wire stateReg1_carry__1_i_2_n_0;
  wire stateReg1_carry__1_i_3_n_0;
  wire stateReg1_carry__1_i_4_n_0;
  wire stateReg1_carry__1_i_5_n_0;
  wire stateReg1_carry__1_i_6_n_0;
  wire stateReg1_carry__1_i_7_n_0;
  wire stateReg1_carry__1_i_8_n_0;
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
  wire \stateReg1_inferred__0/i__carry__2_n_0 ;
  wire \stateReg1_inferred__0/i__carry__2_n_1 ;
  wire \stateReg1_inferred__0/i__carry__2_n_2 ;
  wire \stateReg1_inferred__0/i__carry__2_n_3 ;
  wire \stateReg1_inferred__0/i__carry_n_0 ;
  wire \stateReg1_inferred__0/i__carry_n_1 ;
  wire \stateReg1_inferred__0/i__carry_n_2 ;
  wire \stateReg1_inferred__0/i__carry_n_3 ;
  wire \stateReg1_inferred__2/i__carry__0_n_0 ;
  wire \stateReg1_inferred__2/i__carry__0_n_1 ;
  wire \stateReg1_inferred__2/i__carry__0_n_2 ;
  wire \stateReg1_inferred__2/i__carry__0_n_3 ;
  wire \stateReg1_inferred__2/i__carry__1_n_0 ;
  wire \stateReg1_inferred__2/i__carry__1_n_1 ;
  wire \stateReg1_inferred__2/i__carry__1_n_2 ;
  wire \stateReg1_inferred__2/i__carry__1_n_3 ;
  wire \stateReg1_inferred__2/i__carry__2_n_0 ;
  wire \stateReg1_inferred__2/i__carry__2_n_1 ;
  wire \stateReg1_inferred__2/i__carry__2_n_2 ;
  wire \stateReg1_inferred__2/i__carry__2_n_3 ;
  wire \stateReg1_inferred__2/i__carry_n_0 ;
  wire \stateReg1_inferred__2/i__carry_n_1 ;
  wire \stateReg1_inferred__2/i__carry_n_2 ;
  wire \stateReg1_inferred__2/i__carry_n_3 ;
  wire \stateReg1_inferred__3/i__carry__0_n_0 ;
  wire \stateReg1_inferred__3/i__carry__0_n_1 ;
  wire \stateReg1_inferred__3/i__carry__0_n_2 ;
  wire \stateReg1_inferred__3/i__carry__0_n_3 ;
  wire \stateReg1_inferred__3/i__carry__1_n_0 ;
  wire \stateReg1_inferred__3/i__carry__1_n_1 ;
  wire \stateReg1_inferred__3/i__carry__1_n_2 ;
  wire \stateReg1_inferred__3/i__carry__1_n_3 ;
  wire \stateReg1_inferred__3/i__carry__2_n_1 ;
  wire \stateReg1_inferred__3/i__carry__2_n_2 ;
  wire \stateReg1_inferred__3/i__carry__2_n_3 ;
  wire \stateReg1_inferred__3/i__carry_n_0 ;
  wire \stateReg1_inferred__3/i__carry_n_1 ;
  wire \stateReg1_inferred__3/i__carry_n_2 ;
  wire \stateReg1_inferred__3/i__carry_n_3 ;
  wire \stateReg1_inferred__5/i__carry__0_n_0 ;
  wire \stateReg1_inferred__5/i__carry__0_n_1 ;
  wire \stateReg1_inferred__5/i__carry__0_n_2 ;
  wire \stateReg1_inferred__5/i__carry__0_n_3 ;
  wire \stateReg1_inferred__5/i__carry__1_n_0 ;
  wire \stateReg1_inferred__5/i__carry__1_n_1 ;
  wire \stateReg1_inferred__5/i__carry__1_n_2 ;
  wire \stateReg1_inferred__5/i__carry__1_n_3 ;
  wire \stateReg1_inferred__5/i__carry__2_n_0 ;
  wire \stateReg1_inferred__5/i__carry__2_n_1 ;
  wire \stateReg1_inferred__5/i__carry__2_n_2 ;
  wire \stateReg1_inferred__5/i__carry__2_n_3 ;
  wire \stateReg1_inferred__5/i__carry_n_0 ;
  wire \stateReg1_inferred__5/i__carry_n_1 ;
  wire \stateReg1_inferred__5/i__carry_n_2 ;
  wire \stateReg1_inferred__5/i__carry_n_3 ;
  wire [3:0]stateReg__0;
  wire triggerPrevReg;
  wire triggerPrevReg_i_1_n_0;
  wire triggerPrevReg_reg_n_0;
  wire triggerPulseReg;
  wire trigger_btn;
  wire [0:0]txByteReg;
  wire \txByteReg[6]_i_1_n_0 ;
  wire \txByteReg_reg_n_0_[6] ;
  wire \waitCount[0]_i_1_n_0 ;
  wire \waitCount[10]_i_1_n_0 ;
  wire \waitCount[11]_i_1_n_0 ;
  wire \waitCount[12]_i_1_n_0 ;
  wire \waitCount[13]_i_1_n_0 ;
  wire \waitCount[14]_i_1_n_0 ;
  wire \waitCount[15]_i_1_n_0 ;
  wire \waitCount[16]_i_1_n_0 ;
  wire \waitCount[17]_i_1_n_0 ;
  wire \waitCount[18]_i_1_n_0 ;
  wire \waitCount[19]_i_1_n_0 ;
  wire \waitCount[1]_i_1_n_0 ;
  wire \waitCount[20]_i_1_n_0 ;
  wire \waitCount[21]_i_1_n_0 ;
  wire \waitCount[22]_i_1_n_0 ;
  wire \waitCount[23]_i_1_n_0 ;
  wire \waitCount[24]_i_1_n_0 ;
  wire \waitCount[25]_i_1_n_0 ;
  wire \waitCount[26]_i_1_n_0 ;
  wire \waitCount[27]_i_1_n_0 ;
  wire \waitCount[28]_i_1_n_0 ;
  wire \waitCount[29]_i_1_n_0 ;
  wire \waitCount[2]_i_1_n_0 ;
  wire \waitCount[30]_i_1_n_0 ;
  wire \waitCount[31]_i_1_n_0 ;
  wire \waitCount[31]_i_2_n_0 ;
  wire \waitCount[31]_i_4_n_0 ;
  wire \waitCount[31]_i_5_n_0 ;
  wire \waitCount[31]_i_6_n_0 ;
  wire \waitCount[31]_i_7_n_0 ;
  wire \waitCount[3]_i_1_n_0 ;
  wire \waitCount[4]_i_1_n_0 ;
  wire \waitCount[5]_i_1_n_0 ;
  wire \waitCount[6]_i_1_n_0 ;
  wire \waitCount[7]_i_1_n_0 ;
  wire \waitCount[8]_i_1_n_0 ;
  wire \waitCount[9]_i_1_n_0 ;
  wire \waitCount_reg[12]_i_2_n_0 ;
  wire \waitCount_reg[12]_i_2_n_1 ;
  wire \waitCount_reg[12]_i_2_n_2 ;
  wire \waitCount_reg[12]_i_2_n_3 ;
  wire \waitCount_reg[12]_i_2_n_4 ;
  wire \waitCount_reg[12]_i_2_n_5 ;
  wire \waitCount_reg[12]_i_2_n_6 ;
  wire \waitCount_reg[12]_i_2_n_7 ;
  wire \waitCount_reg[16]_i_2_n_0 ;
  wire \waitCount_reg[16]_i_2_n_1 ;
  wire \waitCount_reg[16]_i_2_n_2 ;
  wire \waitCount_reg[16]_i_2_n_3 ;
  wire \waitCount_reg[16]_i_2_n_4 ;
  wire \waitCount_reg[16]_i_2_n_5 ;
  wire \waitCount_reg[16]_i_2_n_6 ;
  wire \waitCount_reg[16]_i_2_n_7 ;
  wire \waitCount_reg[20]_i_2_n_0 ;
  wire \waitCount_reg[20]_i_2_n_1 ;
  wire \waitCount_reg[20]_i_2_n_2 ;
  wire \waitCount_reg[20]_i_2_n_3 ;
  wire \waitCount_reg[20]_i_2_n_4 ;
  wire \waitCount_reg[20]_i_2_n_5 ;
  wire \waitCount_reg[20]_i_2_n_6 ;
  wire \waitCount_reg[20]_i_2_n_7 ;
  wire \waitCount_reg[24]_i_2_n_0 ;
  wire \waitCount_reg[24]_i_2_n_1 ;
  wire \waitCount_reg[24]_i_2_n_2 ;
  wire \waitCount_reg[24]_i_2_n_3 ;
  wire \waitCount_reg[24]_i_2_n_4 ;
  wire \waitCount_reg[24]_i_2_n_5 ;
  wire \waitCount_reg[24]_i_2_n_6 ;
  wire \waitCount_reg[24]_i_2_n_7 ;
  wire \waitCount_reg[28]_i_2_n_0 ;
  wire \waitCount_reg[28]_i_2_n_1 ;
  wire \waitCount_reg[28]_i_2_n_2 ;
  wire \waitCount_reg[28]_i_2_n_3 ;
  wire \waitCount_reg[28]_i_2_n_4 ;
  wire \waitCount_reg[28]_i_2_n_5 ;
  wire \waitCount_reg[28]_i_2_n_6 ;
  wire \waitCount_reg[28]_i_2_n_7 ;
  wire \waitCount_reg[31]_i_3_n_2 ;
  wire \waitCount_reg[31]_i_3_n_3 ;
  wire \waitCount_reg[31]_i_3_n_5 ;
  wire \waitCount_reg[31]_i_3_n_6 ;
  wire \waitCount_reg[31]_i_3_n_7 ;
  wire \waitCount_reg[4]_i_2_n_0 ;
  wire \waitCount_reg[4]_i_2_n_1 ;
  wire \waitCount_reg[4]_i_2_n_2 ;
  wire \waitCount_reg[4]_i_2_n_3 ;
  wire \waitCount_reg[4]_i_2_n_4 ;
  wire \waitCount_reg[4]_i_2_n_5 ;
  wire \waitCount_reg[4]_i_2_n_6 ;
  wire \waitCount_reg[4]_i_2_n_7 ;
  wire \waitCount_reg[8]_i_2_n_0 ;
  wire \waitCount_reg[8]_i_2_n_1 ;
  wire \waitCount_reg[8]_i_2_n_2 ;
  wire \waitCount_reg[8]_i_2_n_3 ;
  wire \waitCount_reg[8]_i_2_n_4 ;
  wire \waitCount_reg[8]_i_2_n_5 ;
  wire \waitCount_reg[8]_i_2_n_6 ;
  wire \waitCount_reg[8]_i_2_n_7 ;
  wire \waitCount_reg_n_0_[0] ;
  wire \waitCount_reg_n_0_[10] ;
  wire \waitCount_reg_n_0_[11] ;
  wire \waitCount_reg_n_0_[12] ;
  wire \waitCount_reg_n_0_[13] ;
  wire \waitCount_reg_n_0_[14] ;
  wire \waitCount_reg_n_0_[15] ;
  wire \waitCount_reg_n_0_[16] ;
  wire \waitCount_reg_n_0_[17] ;
  wire \waitCount_reg_n_0_[18] ;
  wire \waitCount_reg_n_0_[19] ;
  wire \waitCount_reg_n_0_[1] ;
  wire \waitCount_reg_n_0_[20] ;
  wire \waitCount_reg_n_0_[21] ;
  wire \waitCount_reg_n_0_[22] ;
  wire \waitCount_reg_n_0_[23] ;
  wire \waitCount_reg_n_0_[24] ;
  wire \waitCount_reg_n_0_[25] ;
  wire \waitCount_reg_n_0_[26] ;
  wire \waitCount_reg_n_0_[27] ;
  wire \waitCount_reg_n_0_[28] ;
  wire \waitCount_reg_n_0_[29] ;
  wire \waitCount_reg_n_0_[2] ;
  wire \waitCount_reg_n_0_[30] ;
  wire \waitCount_reg_n_0_[31] ;
  wire \waitCount_reg_n_0_[3] ;
  wire \waitCount_reg_n_0_[4] ;
  wire \waitCount_reg_n_0_[5] ;
  wire \waitCount_reg_n_0_[6] ;
  wire \waitCount_reg_n_0_[7] ;
  wire \waitCount_reg_n_0_[8] ;
  wire \waitCount_reg_n_0_[9] ;
  wire [0:0]xValueReg;
  wire [3:0]\NLW_FSM_sequential_stateReg_reg[3]_i_14_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_sequential_stateReg_reg[3]_i_19_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_sequential_stateReg_reg[3]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_FSM_sequential_stateReg_reg[3]_i_9_O_UNCONNECTED ;
  wire [3:3]\NLW_pollCount_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_sclkReg_reg_i_13_O_UNCONNECTED;
  wire [3:0]NLW_sclkReg_reg_i_2_O_UNCONNECTED;
  wire [3:0]NLW_sclkReg_reg_i_3_O_UNCONNECTED;
  wire [3:0]NLW_sclkReg_reg_i_8_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__2_O_UNCONNECTED;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__3/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__3/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__3/i__carry__1_O_UNCONNECTED ;
  wire [3:3]\NLW_stateReg1_inferred__3/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__3/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__5/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__5/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__5/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_stateReg1_inferred__5/i__carry__2_O_UNCONNECTED ;
  wire [3:2]\NLW_waitCount_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:3]\NLW_waitCount_reg[31]_i_3_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h03134747)) 
    \FSM_sequential_stateReg[0]_i_1 
       (.I0(stateReg[1]),
        .I1(stateReg[3]),
        .I2(stateReg[0]),
        .I3(\FSM_sequential_stateReg[3]_i_7_n_0 ),
        .I4(stateReg[2]),
        .O(stateReg__0[0]));
  LUT6 #(
    .INIT(64'h101C101C103C101C)) 
    \FSM_sequential_stateReg[1]_i_1 
       (.I0(stateReg[2]),
        .I1(stateReg[1]),
        .I2(stateReg[0]),
        .I3(stateReg[3]),
        .I4(\FSM_sequential_stateReg[1]_i_2_n_0 ),
        .I5(\FSM_sequential_stateReg[1]_i_3_n_0 ),
        .O(stateReg__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \FSM_sequential_stateReg[1]_i_2 
       (.I0(\byteIndexReg_reg_n_0_[2] ),
        .I1(\byteIndexReg_reg_n_0_[1] ),
        .I2(\byteIndexReg_reg_n_0_[0] ),
        .O(\FSM_sequential_stateReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \FSM_sequential_stateReg[1]_i_3 
       (.I0(\bitIndexReg_reg_n_0_[2] ),
        .I1(\bitIndexReg_reg_n_0_[1] ),
        .I2(\bitIndexReg_reg_n_0_[0] ),
        .O(\FSM_sequential_stateReg[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h00004FA0)) 
    \FSM_sequential_stateReg[2]_i_1 
       (.I0(stateReg[1]),
        .I1(\FSM_sequential_stateReg[3]_i_7_n_0 ),
        .I2(stateReg[0]),
        .I3(stateReg[2]),
        .I4(stateReg[3]),
        .O(stateReg__0[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFF2EEE2222)) 
    \FSM_sequential_stateReg[3]_i_1 
       (.I0(\FSM_sequential_stateReg[3]_i_3_n_0 ),
        .I1(stateReg[3]),
        .I2(\FSM_sequential_stateReg_reg[3]_i_4_n_0 ),
        .I3(stateReg[0]),
        .I4(\FSM_sequential_stateReg[3]_i_5_n_0 ),
        .I5(\FSM_sequential_stateReg[3]_i_6_n_0 ),
        .O(\FSM_sequential_stateReg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_10 
       (.I0(\waitCount_reg_n_0_[31] ),
        .I1(\waitCount_reg_n_0_[30] ),
        .O(\FSM_sequential_stateReg[3]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_11 
       (.I0(\waitCount_reg_n_0_[29] ),
        .I1(\waitCount_reg_n_0_[28] ),
        .O(\FSM_sequential_stateReg[3]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_12 
       (.I0(\waitCount_reg_n_0_[27] ),
        .I1(\waitCount_reg_n_0_[26] ),
        .O(\FSM_sequential_stateReg[3]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_13 
       (.I0(\waitCount_reg_n_0_[25] ),
        .I1(\waitCount_reg_n_0_[24] ),
        .O(\FSM_sequential_stateReg[3]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_15 
       (.I0(\waitCount_reg_n_0_[23] ),
        .I1(\waitCount_reg_n_0_[22] ),
        .O(\FSM_sequential_stateReg[3]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_16 
       (.I0(\waitCount_reg_n_0_[21] ),
        .I1(\waitCount_reg_n_0_[20] ),
        .O(\FSM_sequential_stateReg[3]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_17 
       (.I0(\waitCount_reg_n_0_[19] ),
        .I1(\waitCount_reg_n_0_[18] ),
        .O(\FSM_sequential_stateReg[3]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_18 
       (.I0(\waitCount_reg_n_0_[17] ),
        .I1(\waitCount_reg_n_0_[16] ),
        .O(\FSM_sequential_stateReg[3]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h40400040)) 
    \FSM_sequential_stateReg[3]_i_2 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(stateReg[0]),
        .I3(\FSM_sequential_stateReg[3]_i_7_n_0 ),
        .I4(stateReg[1]),
        .O(stateReg__0[3]));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_20 
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(\FSM_sequential_stateReg[3]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_21 
       (.I0(\waitCount_reg_n_0_[15] ),
        .I1(\waitCount_reg_n_0_[14] ),
        .O(\FSM_sequential_stateReg[3]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_22 
       (.I0(\waitCount_reg_n_0_[13] ),
        .I1(\waitCount_reg_n_0_[12] ),
        .O(\FSM_sequential_stateReg[3]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_stateReg[3]_i_23 
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(\FSM_sequential_stateReg[3]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_24 
       (.I0(\waitCount_reg_n_0_[9] ),
        .I1(\waitCount_reg_n_0_[8] ),
        .O(\FSM_sequential_stateReg[3]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \FSM_sequential_stateReg[3]_i_25 
       (.I0(\waitCount_reg_n_0_[7] ),
        .I1(\waitCount_reg_n_0_[6] ),
        .O(\FSM_sequential_stateReg[3]_i_25_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \FSM_sequential_stateReg[3]_i_26 
       (.I0(\waitCount_reg_n_0_[5] ),
        .O(\FSM_sequential_stateReg[3]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_27 
       (.I0(\waitCount_reg_n_0_[1] ),
        .I1(\waitCount_reg_n_0_[0] ),
        .O(\FSM_sequential_stateReg[3]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \FSM_sequential_stateReg[3]_i_28 
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(\FSM_sequential_stateReg[3]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_stateReg[3]_i_29 
       (.I0(\waitCount_reg_n_0_[5] ),
        .I1(\waitCount_reg_n_0_[4] ),
        .O(\FSM_sequential_stateReg[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hDD11FFFFDD11CC0C)) 
    \FSM_sequential_stateReg[3]_i_3 
       (.I0(sclkReg_reg_i_2_n_0),
        .I1(stateReg[1]),
        .I2(\stateReg1_inferred__0/i__carry__2_n_0 ),
        .I3(\FSM_sequential_stateReg[3]_i_8_n_0 ),
        .I4(stateReg[2]),
        .I5(csReg_i_2_n_0),
        .O(\FSM_sequential_stateReg[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_30 
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(\FSM_sequential_stateReg[3]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_stateReg[3]_i_31 
       (.I0(\waitCount_reg_n_0_[0] ),
        .I1(\waitCount_reg_n_0_[1] ),
        .O(\FSM_sequential_stateReg[3]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_stateReg[3]_i_5 
       (.I0(stateReg[2]),
        .I1(stateReg[1]),
        .O(\FSM_sequential_stateReg[3]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \FSM_sequential_stateReg[3]_i_6 
       (.I0(stateReg[0]),
        .I1(stateReg[2]),
        .I2(stateReg1_carry__2_n_0),
        .I3(stateReg[1]),
        .O(\FSM_sequential_stateReg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFEFEFEFEFEFE)) 
    \FSM_sequential_stateReg[3]_i_7 
       (.I0(\bitIndexReg_reg_n_0_[0] ),
        .I1(\bitIndexReg_reg_n_0_[1] ),
        .I2(\bitIndexReg_reg_n_0_[2] ),
        .I3(\byteIndexReg_reg_n_0_[0] ),
        .I4(\byteIndexReg_reg_n_0_[1] ),
        .I5(\byteIndexReg_reg_n_0_[2] ),
        .O(\FSM_sequential_stateReg[3]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h4C7C)) 
    \FSM_sequential_stateReg[3]_i_8 
       (.I0(\stateReg1_inferred__3/i__carry__2_n_1 ),
        .I1(stateReg[0]),
        .I2(stateReg[2]),
        .I3(\stateReg1_inferred__2/i__carry__2_n_0 ),
        .O(\FSM_sequential_stateReg[3]_i_8_n_0 ));
  (* FSM_ENCODED_STATES = "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[0] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[3]_i_1_n_0 ),
        .D(stateReg__0[0]),
        .Q(stateReg[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[1] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[3]_i_1_n_0 ),
        .D(stateReg__0[1]),
        .Q(stateReg[1]),
        .R(rst));
  (* FSM_ENCODED_STATES = "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[2] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[3]_i_1_n_0 ),
        .D(stateReg__0[2]),
        .Q(stateReg[2]),
        .R(rst));
  (* FSM_ENCODED_STATES = "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[3] 
       (.C(clk),
        .CE(\FSM_sequential_stateReg[3]_i_1_n_0 ),
        .D(stateReg__0[3]),
        .Q(stateReg[3]),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \FSM_sequential_stateReg_reg[3]_i_14 
       (.CI(\FSM_sequential_stateReg_reg[3]_i_19_n_0 ),
        .CO({\FSM_sequential_stateReg_reg[3]_i_14_n_0 ,\FSM_sequential_stateReg_reg[3]_i_14_n_1 ,\FSM_sequential_stateReg_reg[3]_i_14_n_2 ,\FSM_sequential_stateReg_reg[3]_i_14_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\FSM_sequential_stateReg[3]_i_20_n_0 ,1'b0}),
        .O(\NLW_FSM_sequential_stateReg_reg[3]_i_14_O_UNCONNECTED [3:0]),
        .S({\FSM_sequential_stateReg[3]_i_21_n_0 ,\FSM_sequential_stateReg[3]_i_22_n_0 ,\FSM_sequential_stateReg[3]_i_23_n_0 ,\FSM_sequential_stateReg[3]_i_24_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \FSM_sequential_stateReg_reg[3]_i_19 
       (.CI(1'b0),
        .CO({\FSM_sequential_stateReg_reg[3]_i_19_n_0 ,\FSM_sequential_stateReg_reg[3]_i_19_n_1 ,\FSM_sequential_stateReg_reg[3]_i_19_n_2 ,\FSM_sequential_stateReg_reg[3]_i_19_n_3 }),
        .CYINIT(1'b0),
        .DI({\FSM_sequential_stateReg[3]_i_25_n_0 ,\FSM_sequential_stateReg[3]_i_26_n_0 ,1'b0,\FSM_sequential_stateReg[3]_i_27_n_0 }),
        .O(\NLW_FSM_sequential_stateReg_reg[3]_i_19_O_UNCONNECTED [3:0]),
        .S({\FSM_sequential_stateReg[3]_i_28_n_0 ,\FSM_sequential_stateReg[3]_i_29_n_0 ,\FSM_sequential_stateReg[3]_i_30_n_0 ,\FSM_sequential_stateReg[3]_i_31_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \FSM_sequential_stateReg_reg[3]_i_4 
       (.CI(\FSM_sequential_stateReg_reg[3]_i_9_n_0 ),
        .CO({\FSM_sequential_stateReg_reg[3]_i_4_n_0 ,\FSM_sequential_stateReg_reg[3]_i_4_n_1 ,\FSM_sequential_stateReg_reg[3]_i_4_n_2 ,\FSM_sequential_stateReg_reg[3]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({\waitCount_reg_n_0_[31] ,1'b0,1'b0,1'b0}),
        .O(\NLW_FSM_sequential_stateReg_reg[3]_i_4_O_UNCONNECTED [3:0]),
        .S({\FSM_sequential_stateReg[3]_i_10_n_0 ,\FSM_sequential_stateReg[3]_i_11_n_0 ,\FSM_sequential_stateReg[3]_i_12_n_0 ,\FSM_sequential_stateReg[3]_i_13_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \FSM_sequential_stateReg_reg[3]_i_9 
       (.CI(\FSM_sequential_stateReg_reg[3]_i_14_n_0 ),
        .CO({\FSM_sequential_stateReg_reg[3]_i_9_n_0 ,\FSM_sequential_stateReg_reg[3]_i_9_n_1 ,\FSM_sequential_stateReg_reg[3]_i_9_n_2 ,\FSM_sequential_stateReg_reg[3]_i_9_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_FSM_sequential_stateReg_reg[3]_i_9_O_UNCONNECTED [3:0]),
        .S({\FSM_sequential_stateReg[3]_i_15_n_0 ,\FSM_sequential_stateReg[3]_i_16_n_0 ,\FSM_sequential_stateReg[3]_i_17_n_0 ,\FSM_sequential_stateReg[3]_i_18_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h1F50)) 
    \bitIndexReg[0]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\bitIndexReg[2]_i_2_n_0 ),
        .I3(\bitIndexReg_reg_n_0_[0] ),
        .O(\bitIndexReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h51FF1500)) 
    \bitIndexReg[1]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\bitIndexReg_reg_n_0_[0] ),
        .I3(\bitIndexReg[2]_i_2_n_0 ),
        .I4(\bitIndexReg_reg_n_0_[1] ),
        .O(\bitIndexReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5551FFFF11150000)) 
    \bitIndexReg[2]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\bitIndexReg_reg_n_0_[1] ),
        .I3(\bitIndexReg_reg_n_0_[0] ),
        .I4(\bitIndexReg[2]_i_2_n_0 ),
        .I5(\bitIndexReg_reg_n_0_[2] ),
        .O(\bitIndexReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000010CC0000)) 
    \bitIndexReg[2]_i_2 
       (.I0(sclkReg_reg_i_2_n_0),
        .I1(stateReg[1]),
        .I2(\FSM_sequential_stateReg[1]_i_3_n_0 ),
        .I3(stateReg[2]),
        .I4(stateReg[0]),
        .I5(stateReg[3]),
        .O(\bitIndexReg[2]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \bitIndexReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\bitIndexReg[0]_i_1_n_0 ),
        .Q(\bitIndexReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \bitIndexReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\bitIndexReg[1]_i_1_n_0 ),
        .Q(\bitIndexReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \bitIndexReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\bitIndexReg[2]_i_1_n_0 ),
        .Q(\bitIndexReg_reg_n_0_[2] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0F40)) 
    \byteIndexReg[0]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\byteIndexReg[2]_i_2_n_0 ),
        .I3(\byteIndexReg_reg_n_0_[0] ),
        .O(\byteIndexReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h02FF2000)) 
    \byteIndexReg[1]_i_1 
       (.I0(stateReg[2]),
        .I1(stateReg[3]),
        .I2(\byteIndexReg_reg_n_0_[0] ),
        .I3(\byteIndexReg[2]_i_2_n_0 ),
        .I4(\byteIndexReg_reg_n_0_[1] ),
        .O(\byteIndexReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0444FFFF40000000)) 
    \byteIndexReg[2]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[2]),
        .I2(\byteIndexReg_reg_n_0_[1] ),
        .I3(\byteIndexReg_reg_n_0_[0] ),
        .I4(\byteIndexReg[2]_i_2_n_0 ),
        .I5(\byteIndexReg_reg_n_0_[2] ),
        .O(\byteIndexReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFAAAAAAAAAAAA)) 
    \byteIndexReg[2]_i_2 
       (.I0(\rxBytesReg[6][7]_i_3_n_0 ),
        .I1(\byteIndexReg_reg_n_0_[0] ),
        .I2(\byteIndexReg_reg_n_0_[1] ),
        .I3(\byteIndexReg_reg_n_0_[2] ),
        .I4(\rxBytesReg[6][7]_i_4_n_0 ),
        .I5(\rxBytesReg[6][7]_i_5_n_0 ),
        .O(\byteIndexReg[2]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndexReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\byteIndexReg[0]_i_1_n_0 ),
        .Q(\byteIndexReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndexReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\byteIndexReg[1]_i_1_n_0 ),
        .Q(\byteIndexReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \byteIndexReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\byteIndexReg[2]_i_1_n_0 ),
        .Q(\byteIndexReg_reg_n_0_[2] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h000DFFFF000D0000)) 
    csReg_i_1
       (.I0(stateReg[1]),
        .I1(stateReg[2]),
        .I2(csReg_i_2_n_0),
        .I3(stateReg[3]),
        .I4(csReg_i_3_n_0),
        .I5(jstk_cs),
        .O(csReg_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    csReg_i_2
       (.I0(stateReg[0]),
        .I1(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .O(csReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h00000477)) 
    csReg_i_3
       (.I0(stateReg[0]),
        .I1(stateReg[1]),
        .I2(\stateReg1_inferred__2/i__carry__2_n_0 ),
        .I3(stateReg[2]),
        .I4(stateReg[3]),
        .O(csReg_i_3_n_0));
  FDSE #(
    .INIT(1'b1)) 
    csReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(csReg_i_1_n_0),
        .Q(jstk_cs),
        .S(rst));
  LUT6 #(
    .INIT(64'h2FFF2F2F20002020)) 
    \heldDirectionReg[0]_i_1 
       (.I0(leftPulseReg_i_4_n_0),
        .I1(rightPulseReg_i_3_n_0),
        .I2(triggerPrevReg),
        .I3(\heldDirectionReg[0]_i_2_n_0 ),
        .I4(\heldDirectionReg[1]_i_2_n_0 ),
        .I5(\heldDirectionReg_reg_n_0_[0] ),
        .O(\heldDirectionReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8F8F8FFF8F8F8F8F)) 
    \heldDirectionReg[0]_i_2 
       (.I0(leftPulseReg_i_3_n_0),
        .I1(leftPulseReg_i_5_n_0),
        .I2(leftPulseReg_i_8_n_0),
        .I3(leftPulseReg_i_9_n_0),
        .I4(leftPulseReg_i_10_n_0),
        .I5(\heldDirectionReg[0]_i_3_n_0 ),
        .O(\heldDirectionReg[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    \heldDirectionReg[0]_i_3 
       (.I0(\heldDirectionReg[0]_i_4_n_0 ),
        .I1(leftPulseReg_i_21_n_0),
        .I2(leftPulseReg_i_20_n_0),
        .I3(leftPulseReg_i_12_n_0),
        .I4(leftPulseReg_i_13_n_0),
        .O(\heldDirectionReg[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \heldDirectionReg[0]_i_4 
       (.I0(\rxBytesReg_reg_n_0_[4][5] ),
        .I1(\rxBytesReg_reg_n_0_[4][0] ),
        .I2(\rxBytesReg_reg_n_0_[3][7] ),
        .I3(\rxBytesReg_reg_n_0_[1][7] ),
        .O(\heldDirectionReg[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7F55775500002200)) 
    \heldDirectionReg[1]_i_1 
       (.I0(triggerPrevReg),
        .I1(leftPulseReg_i_3_n_0),
        .I2(leftPulseReg_i_5_n_0),
        .I3(leftPulseReg_i_4_n_0),
        .I4(\heldDirectionReg[1]_i_2_n_0 ),
        .I5(\heldDirectionReg_reg_n_0_[1] ),
        .O(\heldDirectionReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0660)) 
    \heldDirectionReg[1]_i_2 
       (.I0(rightPulseReg_i_3_n_0),
        .I1(\heldDirectionReg_reg_n_0_[0] ),
        .I2(leftPulseReg_i_3_n_0),
        .I3(\heldDirectionReg_reg_n_0_[1] ),
        .O(\heldDirectionReg[1]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \heldDirectionReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\heldDirectionReg[0]_i_1_n_0 ),
        .Q(\heldDirectionReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \heldDirectionReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\heldDirectionReg[1]_i_1_n_0 ),
        .Q(\heldDirectionReg_reg_n_0_[1] ),
        .R(rst));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_1
       (.I0(\waitCount_reg_n_0_[11] ),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry__0_i_1__0
       (.I0(\waitCount_reg_n_0_[11] ),
        .I1(\waitCount_reg_n_0_[10] ),
        .O(i__carry__0_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_1__1
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(i__carry__0_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry__0_i_2
       (.I0(\waitCount_reg_n_0_[8] ),
        .I1(\waitCount_reg_n_0_[9] ),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_2__0
       (.I0(\waitCount_reg_n_0_[9] ),
        .I1(\waitCount_reg_n_0_[8] ),
        .O(i__carry__0_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_2__1
       (.I0(\waitCount_reg_n_0_[17] ),
        .I1(\waitCount_reg_n_0_[16] ),
        .O(i__carry__0_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_3
       (.I0(\waitCount_reg_n_0_[15] ),
        .I1(\waitCount_reg_n_0_[14] ),
        .O(i__carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_3__0
       (.I0(\waitCount_reg_n_0_[15] ),
        .I1(\waitCount_reg_n_0_[14] ),
        .O(i__carry__0_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_3__1
       (.I0(\waitCount_reg_n_0_[15] ),
        .I1(\waitCount_reg_n_0_[14] ),
        .O(i__carry__0_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_4
       (.I0(\waitCount_reg_n_0_[13] ),
        .I1(\waitCount_reg_n_0_[12] ),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_4__0
       (.I0(\waitCount_reg_n_0_[13] ),
        .I1(\waitCount_reg_n_0_[12] ),
        .O(i__carry__0_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_4__1
       (.I0(\waitCount_reg_n_0_[13] ),
        .I1(\waitCount_reg_n_0_[12] ),
        .O(i__carry__0_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_5
       (.I0(\waitCount_reg_n_0_[11] ),
        .I1(\waitCount_reg_n_0_[10] ),
        .O(i__carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__0_i_5__0
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(i__carry__0_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_5__1
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(i__carry__0_i_5__1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__0_i_6
       (.I0(\waitCount_reg_n_0_[9] ),
        .I1(\waitCount_reg_n_0_[8] ),
        .O(i__carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__0_i_6__0
       (.I0(\waitCount_reg_n_0_[8] ),
        .I1(\waitCount_reg_n_0_[9] ),
        .O(i__carry__0_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_1
       (.I0(\waitCount_reg_n_0_[23] ),
        .I1(\waitCount_reg_n_0_[22] ),
        .O(i__carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_1__0
       (.I0(\waitCount_reg_n_0_[23] ),
        .I1(\waitCount_reg_n_0_[22] ),
        .O(i__carry__1_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_1__1
       (.I0(\waitCount_reg_n_0_[25] ),
        .I1(\waitCount_reg_n_0_[24] ),
        .O(i__carry__1_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_2
       (.I0(\waitCount_reg_n_0_[21] ),
        .I1(\waitCount_reg_n_0_[20] ),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_2__0
       (.I0(\waitCount_reg_n_0_[21] ),
        .I1(\waitCount_reg_n_0_[20] ),
        .O(i__carry__1_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_2__1
       (.I0(\waitCount_reg_n_0_[23] ),
        .I1(\waitCount_reg_n_0_[22] ),
        .O(i__carry__1_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_3
       (.I0(\waitCount_reg_n_0_[19] ),
        .I1(\waitCount_reg_n_0_[18] ),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_3__0
       (.I0(\waitCount_reg_n_0_[19] ),
        .I1(\waitCount_reg_n_0_[18] ),
        .O(i__carry__1_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_3__1
       (.I0(\waitCount_reg_n_0_[21] ),
        .I1(\waitCount_reg_n_0_[20] ),
        .O(i__carry__1_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_4
       (.I0(\waitCount_reg_n_0_[17] ),
        .I1(\waitCount_reg_n_0_[16] ),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_4__0
       (.I0(\waitCount_reg_n_0_[17] ),
        .I1(\waitCount_reg_n_0_[16] ),
        .O(i__carry__1_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_4__1
       (.I0(\waitCount_reg_n_0_[19] ),
        .I1(\waitCount_reg_n_0_[18] ),
        .O(i__carry__1_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_1
       (.I0(\waitCount_reg_n_0_[31] ),
        .I1(\waitCount_reg_n_0_[30] ),
        .O(i__carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_1__0
       (.I0(\waitCount_reg_n_0_[31] ),
        .I1(\waitCount_reg_n_0_[30] ),
        .O(i__carry__2_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_1__1
       (.I0(\waitCount_reg_n_0_[31] ),
        .I1(\waitCount_reg_n_0_[30] ),
        .O(i__carry__2_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_2
       (.I0(\waitCount_reg_n_0_[29] ),
        .I1(\waitCount_reg_n_0_[28] ),
        .O(i__carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_2__0
       (.I0(\waitCount_reg_n_0_[29] ),
        .I1(\waitCount_reg_n_0_[28] ),
        .O(i__carry__2_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_2__1
       (.I0(\waitCount_reg_n_0_[29] ),
        .I1(\waitCount_reg_n_0_[28] ),
        .O(i__carry__2_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_3
       (.I0(\waitCount_reg_n_0_[27] ),
        .I1(\waitCount_reg_n_0_[26] ),
        .O(i__carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_3__0
       (.I0(\waitCount_reg_n_0_[27] ),
        .I1(\waitCount_reg_n_0_[26] ),
        .O(i__carry__2_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_3__1
       (.I0(\waitCount_reg_n_0_[27] ),
        .I1(\waitCount_reg_n_0_[26] ),
        .O(i__carry__2_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_4
       (.I0(\waitCount_reg_n_0_[25] ),
        .I1(\waitCount_reg_n_0_[24] ),
        .O(i__carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_4__0
       (.I0(\waitCount_reg_n_0_[25] ),
        .I1(\waitCount_reg_n_0_[24] ),
        .O(i__carry__2_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1
       (.I0(pollCount_reg[6]),
        .I1(pollCount_reg[7]),
        .O(i__carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_1__0
       (.I0(pollCount_reg[15]),
        .O(i__carry_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_1__1
       (.I0(pollCount_reg[19]),
        .O(i__carry_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1__2
       (.I0(pollCount_reg[30]),
        .I1(pollCount_reg[31]),
        .O(i__carry_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_1__3
       (.I0(\waitCount_reg_n_0_[7] ),
        .I1(\waitCount_reg_n_0_[6] ),
        .O(i__carry_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_1__4
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(i__carry_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_1__5
       (.I0(\waitCount_reg_n_0_[4] ),
        .I1(\waitCount_reg_n_0_[5] ),
        .O(i__carry_i_1__5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2
       (.I0(pollCount_reg[5]),
        .O(i__carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2__0
       (.I0(pollCount_reg[11]),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__1
       (.I0(pollCount_reg[16]),
        .I1(pollCount_reg[17]),
        .O(i__carry_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__2
       (.I0(pollCount_reg[28]),
        .I1(pollCount_reg[29]),
        .O(i__carry_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_2__3
       (.I0(\waitCount_reg_n_0_[0] ),
        .I1(\waitCount_reg_n_0_[1] ),
        .O(i__carry_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__4
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(i__carry_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_2__5
       (.I0(\waitCount_reg_n_0_[5] ),
        .I1(\waitCount_reg_n_0_[4] ),
        .O(i__carry_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3
       (.I0(pollCount_reg[2]),
        .I1(pollCount_reg[3]),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__0
       (.I0(pollCount_reg[8]),
        .I1(pollCount_reg[9]),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__1
       (.I0(pollCount_reg[22]),
        .I1(pollCount_reg[23]),
        .O(i__carry_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__2
       (.I0(pollCount_reg[26]),
        .I1(pollCount_reg[27]),
        .O(i__carry_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_3__3
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(i__carry_i_3__3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_3__4
       (.I0(\waitCount_reg_n_0_[1] ),
        .O(i__carry_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_3__5
       (.I0(\waitCount_reg_n_0_[9] ),
        .I1(\waitCount_reg_n_0_[8] ),
        .O(i__carry_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_4
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i__carry_i_4__0
       (.I0(pollCount_reg[1]),
        .I1(pollCount_reg[0]),
        .O(i__carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_4__1
       (.I0(pollCount_reg[15]),
        .I1(pollCount_reg[14]),
        .O(i__carry_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__2
       (.I0(pollCount_reg[20]),
        .I1(pollCount_reg[21]),
        .O(i__carry_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__3
       (.I0(pollCount_reg[24]),
        .I1(pollCount_reg[25]),
        .O(i__carry_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__4
       (.I0(\waitCount_reg_n_0_[5] ),
        .I1(\waitCount_reg_n_0_[4] ),
        .O(i__carry_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__5
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(i__carry_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5
       (.I0(pollCount_reg[6]),
        .I1(pollCount_reg[7]),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5__0
       (.I0(pollCount_reg[12]),
        .I1(pollCount_reg[13]),
        .O(i__carry_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5__1
       (.I0(pollCount_reg[19]),
        .I1(pollCount_reg[18]),
        .O(i__carry_i_5__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5__2
       (.I0(\waitCount_reg_n_0_[4] ),
        .I1(\waitCount_reg_n_0_[5] ),
        .O(i__carry_i_5__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5__3
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(i__carry_i_5__3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_5__4
       (.I0(\waitCount_reg_n_0_[5] ),
        .I1(\waitCount_reg_n_0_[4] ),
        .O(i__carry_i_5__4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(i__carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6__0
       (.I0(pollCount_reg[5]),
        .I1(pollCount_reg[4]),
        .O(i__carry_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6__1
       (.I0(pollCount_reg[11]),
        .I1(pollCount_reg[10]),
        .O(i__carry_i_6__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6__2
       (.I0(pollCount_reg[16]),
        .I1(pollCount_reg[17]),
        .O(i__carry_i_6__2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_6__3
       (.I0(\waitCount_reg_n_0_[1] ),
        .I1(\waitCount_reg_n_0_[0] ),
        .O(i__carry_i_6__3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_6__4
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(i__carry_i_6__4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_7
       (.I0(pollCount_reg[2]),
        .I1(pollCount_reg[3]),
        .O(i__carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_7__0
       (.I0(pollCount_reg[8]),
        .I1(pollCount_reg[9]),
        .O(i__carry_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_7__1
       (.I0(\waitCount_reg_n_0_[1] ),
        .I1(\waitCount_reg_n_0_[0] ),
        .O(i__carry_i_7__1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_8
       (.I0(pollCount_reg[0]),
        .I1(pollCount_reg[1]),
        .O(i__carry_i_8_n_0));
  LUT5 #(
    .INIT(32'h00008000)) 
    leftPulseReg_i_1
       (.I0(leftPulseReg_i_2_n_0),
        .I1(leftPulseReg_i_3_n_0),
        .I2(triggerPrevReg),
        .I3(leftPulseReg_i_4_n_0),
        .I4(leftPulseReg_i_5_n_0),
        .O(leftPulseReg));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    leftPulseReg_i_10
       (.I0(leftPulseReg_i_18_n_0),
        .I1(\rxBytesReg_reg_n_0_[5][5] ),
        .I2(\rxBytesReg_reg_n_0_[3][3] ),
        .I3(\rxBytesReg_reg_n_0_[3][1] ),
        .I4(\rxBytesReg_reg_n_0_[0][0] ),
        .I5(leftPulseReg_i_19_n_0),
        .O(leftPulseReg_i_10_n_0));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    leftPulseReg_i_11
       (.I0(leftPulseReg_i_20_n_0),
        .I1(leftPulseReg_i_21_n_0),
        .I2(\rxBytesReg_reg_n_0_[4][5] ),
        .I3(\rxBytesReg_reg_n_0_[4][0] ),
        .I4(\rxBytesReg_reg_n_0_[3][7] ),
        .I5(\rxBytesReg_reg_n_0_[1][7] ),
        .O(leftPulseReg_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    leftPulseReg_i_12
       (.I0(\rxBytesReg_reg_n_0_[6][4] ),
        .I1(\rxBytesReg_reg_n_0_[6][1] ),
        .I2(\rxBytesReg_reg_n_0_[6][0] ),
        .I3(\rxBytesReg_reg_n_0_[6][3] ),
        .I4(\rxBytesReg_reg_n_0_[6][2] ),
        .O(leftPulseReg_i_12_n_0));
  LUT5 #(
    .INIT(32'h80000000)) 
    leftPulseReg_i_13
       (.I0(\rxBytesReg_reg_n_0_[5][4] ),
        .I1(\rxBytesReg_reg_n_0_[5][2] ),
        .I2(\rxBytesReg_reg_n_0_[5][3] ),
        .I3(\rxBytesReg_reg_n_0_[5][0] ),
        .I4(\rxBytesReg_reg_n_0_[5][1] ),
        .O(leftPulseReg_i_13_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    leftPulseReg_i_14
       (.I0(leftPulseReg_i_7_n_0),
        .I1(leftPulseReg_i_22_n_0),
        .I2(\rxBytesReg_reg_n_0_[4][6] ),
        .I3(\rxBytesReg_reg_n_0_[4][4] ),
        .I4(\rxBytesReg_reg_n_0_[4][5] ),
        .I5(\rxBytesReg_reg_n_0_[4][2] ),
        .O(leftPulseReg_i_14_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    leftPulseReg_i_15
       (.I0(\rxBytesReg_reg_n_0_[5][4] ),
        .I1(\rxBytesReg_reg_n_0_[6][7] ),
        .I2(\rxBytesReg_reg_n_0_[5][0] ),
        .I3(\rxBytesReg_reg_n_0_[5][7] ),
        .I4(leftPulseReg_i_23_n_0),
        .O(leftPulseReg_i_15_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    leftPulseReg_i_16
       (.I0(\rxBytesReg_reg_n_0_[3][5] ),
        .I1(\rxBytesReg_reg_n_0_[0][7] ),
        .I2(\rxBytesReg_reg_n_0_[4][6] ),
        .I3(\rxBytesReg_reg_n_0_[4][4] ),
        .O(leftPulseReg_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    leftPulseReg_i_17
       (.I0(\rxBytesReg_reg_n_0_[3][2] ),
        .I1(\rxBytesReg_reg_n_0_[5][6] ),
        .I2(p_0_in),
        .I3(\rxBytesReg_reg_n_0_[2][2] ),
        .I4(leftPulseReg_i_24_n_0),
        .O(leftPulseReg_i_17_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    leftPulseReg_i_18
       (.I0(\rxBytesReg_reg_n_0_[1][4] ),
        .I1(\rxBytesReg_reg_n_0_[1][0] ),
        .I2(\rxBytesReg_reg_n_0_[1][3] ),
        .I3(\rxBytesReg_reg_n_0_[0][1] ),
        .O(leftPulseReg_i_18_n_0));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    leftPulseReg_i_19
       (.I0(\rxBytesReg_reg_n_0_[2][4] ),
        .I1(\rxBytesReg_reg_n_0_[3][4] ),
        .I2(\rxBytesReg_reg_n_0_[2][5] ),
        .I3(\rxBytesReg_reg_n_0_[2][6] ),
        .I4(leftPulseReg_i_25_n_0),
        .O(leftPulseReg_i_19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFD7D7FF)) 
    leftPulseReg_i_2
       (.I0(leftPulseReg_i_6_n_0),
        .I1(\heldDirectionReg_reg_n_0_[1] ),
        .I2(leftPulseReg_i_3_n_0),
        .I3(\heldDirectionReg_reg_n_0_[0] ),
        .I4(rightPulseReg_i_3_n_0),
        .O(leftPulseReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    leftPulseReg_i_20
       (.I0(\rxBytesReg_reg_n_0_[6][5] ),
        .I1(\rxBytesReg_reg_n_0_[6][6] ),
        .I2(\rxBytesReg_reg_n_0_[0][4] ),
        .I3(\rxBytesReg_reg_n_0_[5][7] ),
        .I4(\rxBytesReg_reg_n_0_[2][1] ),
        .I5(\rxBytesReg_reg_n_0_[2][3] ),
        .O(leftPulseReg_i_20_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    leftPulseReg_i_21
       (.I0(\rxBytesReg_reg_n_0_[1][6] ),
        .I1(\rxBytesReg_reg_n_0_[0][5] ),
        .I2(\rxBytesReg_reg_n_0_[4][7] ),
        .I3(\rxBytesReg_reg_n_0_[1][1] ),
        .O(leftPulseReg_i_21_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    leftPulseReg_i_22
       (.I0(\rxBytesReg_reg_n_0_[6][5] ),
        .I1(\rxBytesReg_reg_n_0_[6][6] ),
        .I2(\rxBytesReg_reg_n_0_[5][5] ),
        .I3(\rxBytesReg_reg_n_0_[4][0] ),
        .O(leftPulseReg_i_22_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    leftPulseReg_i_23
       (.I0(\rxBytesReg_reg_n_0_[5][6] ),
        .I1(\rxBytesReg_reg_n_0_[4][3] ),
        .I2(\rxBytesReg_reg_n_0_[4][7] ),
        .I3(p_0_in),
        .O(leftPulseReg_i_23_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    leftPulseReg_i_24
       (.I0(\rxBytesReg_reg_n_0_[4][2] ),
        .I1(\rxBytesReg_reg_n_0_[0][2] ),
        .I2(\rxBytesReg_reg_n_0_[3][6] ),
        .I3(\rxBytesReg_reg_n_0_[2][7] ),
        .O(leftPulseReg_i_24_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    leftPulseReg_i_25
       (.I0(\rxBytesReg_reg_n_0_[1][2] ),
        .I1(\rxBytesReg_reg_n_0_[0][6] ),
        .I2(\rxBytesReg_reg_n_0_[2][0] ),
        .I3(\rxBytesReg_reg_n_0_[0][3] ),
        .O(leftPulseReg_i_25_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h02AA0AAA)) 
    leftPulseReg_i_3
       (.I0(softDropPulseReg_i_2_n_0),
        .I1(\rxBytesReg_reg_n_0_[6][5] ),
        .I2(\rxBytesReg_reg_n_0_[6][6] ),
        .I3(\rxBytesReg_reg_n_0_[6][7] ),
        .I4(leftPulseReg_i_7_n_0),
        .O(leftPulseReg_i_3_n_0));
  LUT6 #(
    .INIT(64'hA8AAAAAAAAAAAAAA)) 
    leftPulseReg_i_4
       (.I0(leftPulseReg_i_8_n_0),
        .I1(leftPulseReg_i_9_n_0),
        .I2(leftPulseReg_i_10_n_0),
        .I3(leftPulseReg_i_11_n_0),
        .I4(leftPulseReg_i_12_n_0),
        .I5(leftPulseReg_i_13_n_0),
        .O(leftPulseReg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFC8)) 
    leftPulseReg_i_5
       (.I0(leftPulseReg_i_12_n_0),
        .I1(\rxBytesReg_reg_n_0_[6][6] ),
        .I2(\rxBytesReg_reg_n_0_[6][5] ),
        .I3(\rxBytesReg_reg_n_0_[6][7] ),
        .O(leftPulseReg_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    leftPulseReg_i_6
       (.I0(repeatWaitReg[4]),
        .I1(repeatWaitReg[2]),
        .I2(repeatWaitReg[0]),
        .I3(repeatWaitReg[1]),
        .I4(repeatWaitReg[3]),
        .O(leftPulseReg_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    leftPulseReg_i_7
       (.I0(\rxBytesReg_reg_n_0_[6][4] ),
        .I1(\rxBytesReg_reg_n_0_[6][1] ),
        .I2(\rxBytesReg_reg_n_0_[6][0] ),
        .I3(\rxBytesReg_reg_n_0_[6][3] ),
        .I4(\rxBytesReg_reg_n_0_[6][2] ),
        .O(leftPulseReg_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    leftPulseReg_i_8
       (.I0(leftPulseReg_i_14_n_0),
        .I1(leftPulseReg_i_15_n_0),
        .I2(\rxBytesReg_reg_n_0_[5][1] ),
        .I3(\rxBytesReg_reg_n_0_[5][3] ),
        .I4(\rxBytesReg_reg_n_0_[5][2] ),
        .O(leftPulseReg_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    leftPulseReg_i_9
       (.I0(leftPulseReg_i_16_n_0),
        .I1(\rxBytesReg_reg_n_0_[6][7] ),
        .I2(\rxBytesReg_reg_n_0_[1][5] ),
        .I3(\rxBytesReg_reg_n_0_[4][3] ),
        .I4(\rxBytesReg_reg_n_0_[3][0] ),
        .I5(leftPulseReg_i_17_n_0),
        .O(leftPulseReg_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    leftPulseReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(leftPulseReg),
        .Q(move_left),
        .R(rst));
  LUT6 #(
    .INIT(64'hEEEEEEEA2222222A)) 
    mosiReg_i_1
       (.I0(mosiReg_i_2_n_0),
        .I1(mosiReg_i_3_n_0),
        .I2(stateReg[2]),
        .I3(stateReg[1]),
        .I4(stateReg[3]),
        .I5(jstk_mosi),
        .O(mosiReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0001000055555555)) 
    mosiReg_i_2
       (.I0(stateReg[3]),
        .I1(\byteIndexReg_reg_n_0_[0] ),
        .I2(\byteIndexReg_reg_n_0_[1] ),
        .I3(\byteIndexReg_reg_n_0_[2] ),
        .I4(stateReg[1]),
        .I5(mosiReg_i_4_n_0),
        .O(mosiReg_i_2_n_0));
  LUT6 #(
    .INIT(64'hFBFBFBFBFBFBBBFB)) 
    mosiReg_i_3
       (.I0(stateReg[3]),
        .I1(stateReg[0]),
        .I2(stateReg[2]),
        .I3(\FSM_sequential_stateReg[1]_i_3_n_0 ),
        .I4(stateReg[1]),
        .I5(sclkReg_reg_i_2_n_0),
        .O(mosiReg_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h7FFFFFBF)) 
    mosiReg_i_4
       (.I0(\bitIndexReg_reg_n_0_[2] ),
        .I1(stateReg[2]),
        .I2(\txByteReg_reg_n_0_[6] ),
        .I3(\bitIndexReg_reg_n_0_[0] ),
        .I4(\bitIndexReg_reg_n_0_[1] ),
        .O(mosiReg_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    mosiReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(mosiReg_i_1_n_0),
        .Q(jstk_mosi),
        .R(rst));
  LUT4 #(
    .INIT(16'h0004)) 
    \pollCount[0]_i_1 
       (.I0(stateReg[3]),
        .I1(stateReg[0]),
        .I2(stateReg[1]),
        .I3(stateReg[2]),
        .O(pollCount));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[0]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[3]),
        .O(\pollCount[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[0]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[2]),
        .O(\pollCount[0]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[0]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[1]),
        .O(\pollCount[0]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h4)) 
    \pollCount[0]_i_6 
       (.I0(pollCount_reg[0]),
        .I1(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .O(\pollCount[0]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[15]),
        .O(\pollCount[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[14]),
        .O(\pollCount[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[13]),
        .O(\pollCount[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[12]),
        .O(\pollCount[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[19]),
        .O(\pollCount[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[18]),
        .O(\pollCount[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[17]),
        .O(\pollCount[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[16]),
        .O(\pollCount[16]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[23]),
        .O(\pollCount[20]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[22]),
        .O(\pollCount[20]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[21]),
        .O(\pollCount[20]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[20]),
        .O(\pollCount[20]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[27]),
        .O(\pollCount[24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[26]),
        .O(\pollCount[24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[25]),
        .O(\pollCount[24]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[24]),
        .O(\pollCount[24]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[31]),
        .O(\pollCount[28]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[30]),
        .O(\pollCount[28]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[29]),
        .O(\pollCount[28]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[28]),
        .O(\pollCount[28]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[7]),
        .O(\pollCount[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[6]),
        .O(\pollCount[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[5]),
        .O(\pollCount[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[4]),
        .O(\pollCount[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_2 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[11]),
        .O(\pollCount[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_3 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[10]),
        .O(\pollCount[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_4 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[9]),
        .O(\pollCount[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_5 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount_reg[8]),
        .O(\pollCount[8]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[0] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[0]_i_2_n_7 ),
        .Q(pollCount_reg[0]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\pollCount_reg[0]_i_2_n_0 ,\pollCount_reg[0]_i_2_n_1 ,\pollCount_reg[0]_i_2_n_2 ,\pollCount_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\stateReg1_inferred__5/i__carry__2_n_0 }),
        .O({\pollCount_reg[0]_i_2_n_4 ,\pollCount_reg[0]_i_2_n_5 ,\pollCount_reg[0]_i_2_n_6 ,\pollCount_reg[0]_i_2_n_7 }),
        .S({\pollCount[0]_i_3_n_0 ,\pollCount[0]_i_4_n_0 ,\pollCount[0]_i_5_n_0 ,\pollCount[0]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[10] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[8]_i_1_n_5 ),
        .Q(pollCount_reg[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[11] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[8]_i_1_n_4 ),
        .Q(pollCount_reg[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[12] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[12]_i_1_n_7 ),
        .Q(pollCount_reg[12]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[12]_i_1 
       (.CI(\pollCount_reg[8]_i_1_n_0 ),
        .CO({\pollCount_reg[12]_i_1_n_0 ,\pollCount_reg[12]_i_1_n_1 ,\pollCount_reg[12]_i_1_n_2 ,\pollCount_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[12]_i_1_n_4 ,\pollCount_reg[12]_i_1_n_5 ,\pollCount_reg[12]_i_1_n_6 ,\pollCount_reg[12]_i_1_n_7 }),
        .S({\pollCount[12]_i_2_n_0 ,\pollCount[12]_i_3_n_0 ,\pollCount[12]_i_4_n_0 ,\pollCount[12]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[13] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[12]_i_1_n_6 ),
        .Q(pollCount_reg[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[14] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[12]_i_1_n_5 ),
        .Q(pollCount_reg[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[15] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[12]_i_1_n_4 ),
        .Q(pollCount_reg[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[16] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[16]_i_1_n_7 ),
        .Q(pollCount_reg[16]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[16]_i_1 
       (.CI(\pollCount_reg[12]_i_1_n_0 ),
        .CO({\pollCount_reg[16]_i_1_n_0 ,\pollCount_reg[16]_i_1_n_1 ,\pollCount_reg[16]_i_1_n_2 ,\pollCount_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[16]_i_1_n_4 ,\pollCount_reg[16]_i_1_n_5 ,\pollCount_reg[16]_i_1_n_6 ,\pollCount_reg[16]_i_1_n_7 }),
        .S({\pollCount[16]_i_2_n_0 ,\pollCount[16]_i_3_n_0 ,\pollCount[16]_i_4_n_0 ,\pollCount[16]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[17] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[16]_i_1_n_6 ),
        .Q(pollCount_reg[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[18] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[16]_i_1_n_5 ),
        .Q(pollCount_reg[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[19] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[16]_i_1_n_4 ),
        .Q(pollCount_reg[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[1] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[0]_i_2_n_6 ),
        .Q(pollCount_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[20] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[20]_i_1_n_7 ),
        .Q(pollCount_reg[20]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[20]_i_1 
       (.CI(\pollCount_reg[16]_i_1_n_0 ),
        .CO({\pollCount_reg[20]_i_1_n_0 ,\pollCount_reg[20]_i_1_n_1 ,\pollCount_reg[20]_i_1_n_2 ,\pollCount_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[20]_i_1_n_4 ,\pollCount_reg[20]_i_1_n_5 ,\pollCount_reg[20]_i_1_n_6 ,\pollCount_reg[20]_i_1_n_7 }),
        .S({\pollCount[20]_i_2_n_0 ,\pollCount[20]_i_3_n_0 ,\pollCount[20]_i_4_n_0 ,\pollCount[20]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[21] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[20]_i_1_n_6 ),
        .Q(pollCount_reg[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[22] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[20]_i_1_n_5 ),
        .Q(pollCount_reg[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[23] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[20]_i_1_n_4 ),
        .Q(pollCount_reg[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[24] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[24]_i_1_n_7 ),
        .Q(pollCount_reg[24]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[24]_i_1 
       (.CI(\pollCount_reg[20]_i_1_n_0 ),
        .CO({\pollCount_reg[24]_i_1_n_0 ,\pollCount_reg[24]_i_1_n_1 ,\pollCount_reg[24]_i_1_n_2 ,\pollCount_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[24]_i_1_n_4 ,\pollCount_reg[24]_i_1_n_5 ,\pollCount_reg[24]_i_1_n_6 ,\pollCount_reg[24]_i_1_n_7 }),
        .S({\pollCount[24]_i_2_n_0 ,\pollCount[24]_i_3_n_0 ,\pollCount[24]_i_4_n_0 ,\pollCount[24]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[25] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[24]_i_1_n_6 ),
        .Q(pollCount_reg[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[26] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[24]_i_1_n_5 ),
        .Q(pollCount_reg[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[27] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[24]_i_1_n_4 ),
        .Q(pollCount_reg[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[28] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[28]_i_1_n_7 ),
        .Q(pollCount_reg[28]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[28]_i_1 
       (.CI(\pollCount_reg[24]_i_1_n_0 ),
        .CO({\NLW_pollCount_reg[28]_i_1_CO_UNCONNECTED [3],\pollCount_reg[28]_i_1_n_1 ,\pollCount_reg[28]_i_1_n_2 ,\pollCount_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[28]_i_1_n_4 ,\pollCount_reg[28]_i_1_n_5 ,\pollCount_reg[28]_i_1_n_6 ,\pollCount_reg[28]_i_1_n_7 }),
        .S({\pollCount[28]_i_2_n_0 ,\pollCount[28]_i_3_n_0 ,\pollCount[28]_i_4_n_0 ,\pollCount[28]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[29] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[28]_i_1_n_6 ),
        .Q(pollCount_reg[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[2] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[0]_i_2_n_5 ),
        .Q(pollCount_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[30] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[28]_i_1_n_5 ),
        .Q(pollCount_reg[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[31] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[28]_i_1_n_4 ),
        .Q(pollCount_reg[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[3] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[0]_i_2_n_4 ),
        .Q(pollCount_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[4] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[4]_i_1_n_7 ),
        .Q(pollCount_reg[4]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[4]_i_1 
       (.CI(\pollCount_reg[0]_i_2_n_0 ),
        .CO({\pollCount_reg[4]_i_1_n_0 ,\pollCount_reg[4]_i_1_n_1 ,\pollCount_reg[4]_i_1_n_2 ,\pollCount_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[4]_i_1_n_4 ,\pollCount_reg[4]_i_1_n_5 ,\pollCount_reg[4]_i_1_n_6 ,\pollCount_reg[4]_i_1_n_7 }),
        .S({\pollCount[4]_i_2_n_0 ,\pollCount[4]_i_3_n_0 ,\pollCount[4]_i_4_n_0 ,\pollCount[4]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[5] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[4]_i_1_n_6 ),
        .Q(pollCount_reg[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[6] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[4]_i_1_n_5 ),
        .Q(pollCount_reg[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[7] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[4]_i_1_n_4 ),
        .Q(pollCount_reg[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[8] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[8]_i_1_n_7 ),
        .Q(pollCount_reg[8]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pollCount_reg[8]_i_1 
       (.CI(\pollCount_reg[4]_i_1_n_0 ),
        .CO({\pollCount_reg[8]_i_1_n_0 ,\pollCount_reg[8]_i_1_n_1 ,\pollCount_reg[8]_i_1_n_2 ,\pollCount_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pollCount_reg[8]_i_1_n_4 ,\pollCount_reg[8]_i_1_n_5 ,\pollCount_reg[8]_i_1_n_6 ,\pollCount_reg[8]_i_1_n_7 }),
        .S({\pollCount[8]_i_2_n_0 ,\pollCount[8]_i_3_n_0 ,\pollCount[8]_i_4_n_0 ,\pollCount[8]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pollCount_reg[9] 
       (.C(clk),
        .CE(pollCount),
        .D(\pollCount_reg[8]_i_1_n_6 ),
        .Q(pollCount_reg[9]),
        .R(rst));
  LUT5 #(
    .INIT(32'h00007000)) 
    \repeatWaitReg[0]_i_1 
       (.I0(leftPulseReg_i_3_n_0),
        .I1(leftPulseReg_i_5_n_0),
        .I2(leftPulseReg_i_4_n_0),
        .I3(\heldDirectionReg[1]_i_2_n_0 ),
        .I4(repeatWaitReg[0]),
        .O(\repeatWaitReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7000000000007000)) 
    \repeatWaitReg[1]_i_1 
       (.I0(leftPulseReg_i_3_n_0),
        .I1(leftPulseReg_i_5_n_0),
        .I2(leftPulseReg_i_4_n_0),
        .I3(\heldDirectionReg[1]_i_2_n_0 ),
        .I4(repeatWaitReg[0]),
        .I5(repeatWaitReg[1]),
        .O(\repeatWaitReg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00004441)) 
    \repeatWaitReg[2]_i_1 
       (.I0(leftPulseReg_i_2_n_0),
        .I1(repeatWaitReg[2]),
        .I2(repeatWaitReg[0]),
        .I3(repeatWaitReg[1]),
        .I4(\heldDirectionReg[0]_i_2_n_0 ),
        .O(\repeatWaitReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4444444155555555)) 
    \repeatWaitReg[3]_i_1 
       (.I0(\heldDirectionReg[0]_i_2_n_0 ),
        .I1(repeatWaitReg[3]),
        .I2(repeatWaitReg[1]),
        .I3(repeatWaitReg[0]),
        .I4(repeatWaitReg[2]),
        .I5(\heldDirectionReg[1]_i_2_n_0 ),
        .O(\repeatWaitReg[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0100)) 
    \repeatWaitReg[4]_i_1 
       (.I0(stateReg[0]),
        .I1(stateReg[2]),
        .I2(stateReg[1]),
        .I3(stateReg[3]),
        .O(triggerPrevReg));
  LUT6 #(
    .INIT(64'h2A0000002A2A2A2A)) 
    \repeatWaitReg[4]_i_2 
       (.I0(leftPulseReg_i_4_n_0),
        .I1(leftPulseReg_i_5_n_0),
        .I2(leftPulseReg_i_3_n_0),
        .I3(\repeatWaitReg[4]_i_3_n_0 ),
        .I4(repeatWaitReg[4]),
        .I5(\heldDirectionReg[1]_i_2_n_0 ),
        .O(\repeatWaitReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \repeatWaitReg[4]_i_3 
       (.I0(repeatWaitReg[3]),
        .I1(repeatWaitReg[1]),
        .I2(repeatWaitReg[0]),
        .I3(repeatWaitReg[2]),
        .O(\repeatWaitReg[4]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \repeatWaitReg_reg[0] 
       (.C(clk),
        .CE(triggerPrevReg),
        .D(\repeatWaitReg[0]_i_1_n_0 ),
        .Q(repeatWaitReg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatWaitReg_reg[1] 
       (.C(clk),
        .CE(triggerPrevReg),
        .D(\repeatWaitReg[1]_i_1_n_0 ),
        .Q(repeatWaitReg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatWaitReg_reg[2] 
       (.C(clk),
        .CE(triggerPrevReg),
        .D(\repeatWaitReg[2]_i_1_n_0 ),
        .Q(repeatWaitReg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatWaitReg_reg[3] 
       (.C(clk),
        .CE(triggerPrevReg),
        .D(\repeatWaitReg[3]_i_1_n_0 ),
        .Q(repeatWaitReg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatWaitReg_reg[4] 
       (.C(clk),
        .CE(triggerPrevReg),
        .D(\repeatWaitReg[4]_i_2_n_0 ),
        .Q(repeatWaitReg[4]),
        .R(rst));
  LUT5 #(
    .INIT(32'h80000000)) 
    rightPulseReg_i_1
       (.I0(leftPulseReg_i_2_n_0),
        .I1(rightPulseReg_i_2_n_0),
        .I2(rightPulseReg_i_3_n_0),
        .I3(leftPulseReg_i_4_n_0),
        .I4(triggerPrevReg),
        .O(rightPulseReg));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hC8C0)) 
    rightPulseReg_i_2
       (.I0(leftPulseReg_i_7_n_0),
        .I1(\rxBytesReg_reg_n_0_[6][7] ),
        .I2(\rxBytesReg_reg_n_0_[6][6] ),
        .I3(\rxBytesReg_reg_n_0_[6][5] ),
        .O(rightPulseReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hAA88A888)) 
    rightPulseReg_i_3
       (.I0(softDropPulseReg_i_2_n_0),
        .I1(\rxBytesReg_reg_n_0_[6][7] ),
        .I2(\rxBytesReg_reg_n_0_[6][5] ),
        .I3(\rxBytesReg_reg_n_0_[6][6] ),
        .I4(leftPulseReg_i_12_n_0),
        .O(rightPulseReg_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rightPulseReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(rightPulseReg),
        .Q(move_right),
        .R(rst));
  LUT6 #(
    .INIT(64'h444F444444444444)) 
    \rxBytesReg[0][7]_i_1 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount),
        .I2(\byteIndexReg_reg_n_0_[1] ),
        .I3(\byteIndexReg_reg_n_0_[0] ),
        .I4(\rxBytesReg[6][7]_i_4_n_0 ),
        .I5(\rxBytesReg[0][7]_i_2_n_0 ),
        .O(\rxBytesReg[0][7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000100)) 
    \rxBytesReg[0][7]_i_2 
       (.I0(\bitIndexReg_reg_n_0_[2] ),
        .I1(\bitIndexReg_reg_n_0_[1] ),
        .I2(\bitIndexReg_reg_n_0_[0] ),
        .I3(stateReg[2]),
        .I4(sclkReg_reg_i_2_n_0),
        .I5(\byteIndexReg_reg_n_0_[2] ),
        .O(\rxBytesReg[0][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h44F4444444444444)) 
    \rxBytesReg[1][7]_i_1 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount),
        .I2(\byteIndexReg_reg_n_0_[0] ),
        .I3(\byteIndexReg_reg_n_0_[1] ),
        .I4(\rxBytesReg[6][7]_i_4_n_0 ),
        .I5(\rxBytesReg[0][7]_i_2_n_0 ),
        .O(\rxBytesReg[1]_4 ));
  LUT6 #(
    .INIT(64'h44F4444444444444)) 
    \rxBytesReg[2][7]_i_1 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount),
        .I2(\byteIndexReg_reg_n_0_[1] ),
        .I3(\byteIndexReg_reg_n_0_[0] ),
        .I4(\rxBytesReg[6][7]_i_4_n_0 ),
        .I5(\rxBytesReg[0][7]_i_2_n_0 ),
        .O(\rxBytesReg[2]_3 ));
  LUT6 #(
    .INIT(64'hF444444444444444)) 
    \rxBytesReg[3][7]_i_1 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(pollCount),
        .I2(\byteIndexReg_reg_n_0_[1] ),
        .I3(\byteIndexReg_reg_n_0_[0] ),
        .I4(\rxBytesReg[6][7]_i_4_n_0 ),
        .I5(\rxBytesReg[0][7]_i_2_n_0 ),
        .O(\rxBytesReg[3]_2 ));
  LUT6 #(
    .INIT(64'h000080000A0A8A0A)) 
    \rxBytesReg[4][7]_i_1 
       (.I0(\rxBytesReg[6][7]_i_4_n_0 ),
        .I1(\rxShiftReg[0]_i_2_n_0 ),
        .I2(stateReg[2]),
        .I3(\byteIndexReg_reg_n_0_[2] ),
        .I4(\rxBytesReg[4][7]_i_2_n_0 ),
        .I5(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .O(\rxBytesReg[4]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \rxBytesReg[4][7]_i_2 
       (.I0(\byteIndexReg_reg_n_0_[0] ),
        .I1(\byteIndexReg_reg_n_0_[1] ),
        .O(\rxBytesReg[4][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000080000A0A8A0A)) 
    \rxBytesReg[5][7]_i_1 
       (.I0(\rxBytesReg[6][7]_i_4_n_0 ),
        .I1(\rxShiftReg[0]_i_2_n_0 ),
        .I2(stateReg[2]),
        .I3(\byteIndexReg_reg_n_0_[2] ),
        .I4(\rxBytesReg[5][7]_i_2_n_0 ),
        .I5(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .O(\rxBytesReg[5]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rxBytesReg[5][7]_i_2 
       (.I0(\byteIndexReg_reg_n_0_[1] ),
        .I1(\byteIndexReg_reg_n_0_[0] ),
        .O(\rxBytesReg[5][7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][0]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[0] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [0]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][1]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[1] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [1]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][2]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[2] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [2]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][3]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[3] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [3]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][4]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[4] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [4]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][5]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[5] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [5]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][6]_i_1 
       (.I0(\rxShiftReg_reg_n_0_[6] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [6]));
  LUT6 #(
    .INIT(64'hAEAAAAAAAAAAAAAA)) 
    \rxBytesReg[6][7]_i_1 
       (.I0(\rxBytesReg[6][7]_i_3_n_0 ),
        .I1(\rxBytesReg[6][7]_i_4_n_0 ),
        .I2(\byteIndexReg_reg_n_0_[0] ),
        .I3(\byteIndexReg_reg_n_0_[1] ),
        .I4(\byteIndexReg_reg_n_0_[2] ),
        .I5(\rxBytesReg[6][7]_i_5_n_0 ),
        .O(\rxBytesReg[6]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxBytesReg[6][7]_i_2 
       (.I0(\rxShiftReg_reg_n_0_[7] ),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(\rxBytesReg[0] [7]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \rxBytesReg[6][7]_i_3 
       (.I0(stateReg[2]),
        .I1(stateReg[1]),
        .I2(stateReg[0]),
        .I3(stateReg[3]),
        .I4(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .O(\rxBytesReg[6][7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \rxBytesReg[6][7]_i_4 
       (.I0(stateReg[3]),
        .I1(stateReg[0]),
        .I2(stateReg[1]),
        .O(\rxBytesReg[6][7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \rxBytesReg[6][7]_i_5 
       (.I0(sclkReg_reg_i_2_n_0),
        .I1(stateReg[2]),
        .I2(\bitIndexReg_reg_n_0_[0] ),
        .I3(\bitIndexReg_reg_n_0_[1] ),
        .I4(\bitIndexReg_reg_n_0_[2] ),
        .O(\rxBytesReg[6][7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][0] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[0][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][1] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [1]),
        .Q(\rxBytesReg_reg_n_0_[0][1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][2] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[0][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][3] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[0][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][4] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[0][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][5] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[0][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][6] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[0][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[0][7] 
       (.C(clk),
        .CE(\rxBytesReg[0][7]_i_1_n_0 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[0][7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][0] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[1][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][1] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [1]),
        .Q(\rxBytesReg_reg_n_0_[1][1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][2] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[1][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][3] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[1][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][4] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[1][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][5] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[1][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][6] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[1][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[1][7] 
       (.C(clk),
        .CE(\rxBytesReg[1]_4 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[1][7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][0] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[2][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][1] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [1]),
        .Q(\rxBytesReg_reg_n_0_[2][1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][2] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[2][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][3] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[2][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][4] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[2][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][5] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[2][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][6] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[2][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[2][7] 
       (.C(clk),
        .CE(\rxBytesReg[2]_3 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[2][7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][0] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[3][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][1] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [1]),
        .Q(\rxBytesReg_reg_n_0_[3][1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][2] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[3][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][3] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[3][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][4] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[3][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][5] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[3][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][6] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[3][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[3][7] 
       (.C(clk),
        .CE(\rxBytesReg[3]_2 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[3][7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][0] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[4][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][1] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [1]),
        .Q(p_0_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][2] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[4][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][3] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[4][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][4] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[4][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][5] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[4][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][6] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[4][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[4][7] 
       (.C(clk),
        .CE(\rxBytesReg[4]_0 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[4][7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][0] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[5][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][1] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [1]),
        .Q(\rxBytesReg_reg_n_0_[5][1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][2] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[5][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][3] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[5][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][4] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[5][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][5] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[5][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][6] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[5][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[5][7] 
       (.C(clk),
        .CE(\rxBytesReg[5]_5 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[5][7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][0] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [0]),
        .Q(\rxBytesReg_reg_n_0_[6][0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][1] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [1]),
        .Q(\rxBytesReg_reg_n_0_[6][1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][2] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [2]),
        .Q(\rxBytesReg_reg_n_0_[6][2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][3] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [3]),
        .Q(\rxBytesReg_reg_n_0_[6][3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][4] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [4]),
        .Q(\rxBytesReg_reg_n_0_[6][4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][5] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [5]),
        .Q(\rxBytesReg_reg_n_0_[6][5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][6] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [6]),
        .Q(\rxBytesReg_reg_n_0_[6][6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxBytesReg_reg[6][7] 
       (.C(clk),
        .CE(\rxBytesReg[6]_1 ),
        .D(\rxBytesReg[0] [7]),
        .Q(\rxBytesReg_reg_n_0_[6][7] ),
        .R(rst));
  LUT6 #(
    .INIT(64'hFFFF20F000002000)) 
    \rxShiftReg[0]_i_1 
       (.I0(jstk_miso),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .I3(\rxShiftReg[0]_i_2_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[0] ),
        .O(\rxShiftReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \rxShiftReg[0]_i_2 
       (.I0(\bitIndexReg_reg_n_0_[2] ),
        .I1(sclkReg_reg_i_2_n_0),
        .I2(\bitIndexReg_reg_n_0_[1] ),
        .I3(\bitIndexReg_reg_n_0_[0] ),
        .O(\rxShiftReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFAEEE0000A222)) 
    \rxShiftReg[1]_i_1 
       (.I0(rxShiftReg),
        .I1(stateReg[2]),
        .I2(\rxShiftReg[5]_i_2_n_0 ),
        .I3(\rxShiftReg[3]_i_2_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[1] ),
        .O(\rxShiftReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFAEEE0000A222)) 
    \rxShiftReg[2]_i_1 
       (.I0(rxShiftReg),
        .I1(stateReg[2]),
        .I2(\rxShiftReg[6]_i_2_n_0 ),
        .I3(\rxShiftReg[3]_i_2_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[2] ),
        .O(\rxShiftReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFAEEE0000A222)) 
    \rxShiftReg[3]_i_1 
       (.I0(rxShiftReg),
        .I1(stateReg[2]),
        .I2(\rxShiftReg[3]_i_2_n_0 ),
        .I3(\rxShiftReg[7]_i_3_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[3] ),
        .O(\rxShiftReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rxShiftReg[3]_i_2 
       (.I0(sclkReg_reg_i_2_n_0),
        .I1(\bitIndexReg_reg_n_0_[2] ),
        .O(\rxShiftReg[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h20FF2000)) 
    \rxShiftReg[4]_i_1 
       (.I0(jstk_miso),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .I3(\rxShiftReg[4]_i_2_n_0 ),
        .I4(\rxShiftReg_reg_n_0_[4] ),
        .O(\rxShiftReg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000055555755)) 
    \rxShiftReg[4]_i_2 
       (.I0(stateReg[2]),
        .I1(\bitIndexReg_reg_n_0_[0] ),
        .I2(\bitIndexReg_reg_n_0_[1] ),
        .I3(\bitIndexReg_reg_n_0_[2] ),
        .I4(sclkReg_reg_i_2_n_0),
        .I5(\rxShiftReg[7]_i_5_n_0 ),
        .O(\rxShiftReg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEEAE000022A2)) 
    \rxShiftReg[5]_i_1 
       (.I0(rxShiftReg),
        .I1(stateReg[2]),
        .I2(\rxShiftReg[5]_i_2_n_0 ),
        .I3(\rxShiftReg[7]_i_4_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[5] ),
        .O(\rxShiftReg[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rxShiftReg[5]_i_2 
       (.I0(\bitIndexReg_reg_n_0_[0] ),
        .I1(\bitIndexReg_reg_n_0_[1] ),
        .O(\rxShiftReg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEEAE000022A2)) 
    \rxShiftReg[6]_i_1 
       (.I0(rxShiftReg),
        .I1(stateReg[2]),
        .I2(\rxShiftReg[6]_i_2_n_0 ),
        .I3(\rxShiftReg[7]_i_4_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[6] ),
        .O(\rxShiftReg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rxShiftReg[6]_i_2 
       (.I0(\bitIndexReg_reg_n_0_[1] ),
        .I1(\bitIndexReg_reg_n_0_[0] ),
        .O(\rxShiftReg[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEEAE000022A2)) 
    \rxShiftReg[7]_i_1 
       (.I0(rxShiftReg),
        .I1(stateReg[2]),
        .I2(\rxShiftReg[7]_i_3_n_0 ),
        .I3(\rxShiftReg[7]_i_4_n_0 ),
        .I4(\rxShiftReg[7]_i_5_n_0 ),
        .I5(\rxShiftReg_reg_n_0_[7] ),
        .O(\rxShiftReg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \rxShiftReg[7]_i_2 
       (.I0(jstk_miso),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .O(rxShiftReg));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rxShiftReg[7]_i_3 
       (.I0(\bitIndexReg_reg_n_0_[0] ),
        .I1(\bitIndexReg_reg_n_0_[1] ),
        .O(\rxShiftReg[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rxShiftReg[7]_i_4 
       (.I0(sclkReg_reg_i_2_n_0),
        .I1(\bitIndexReg_reg_n_0_[2] ),
        .O(\rxShiftReg[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hFDEF)) 
    \rxShiftReg[7]_i_5 
       (.I0(stateReg[1]),
        .I1(stateReg[3]),
        .I2(stateReg[2]),
        .I3(stateReg[0]),
        .O(\rxShiftReg[7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[0]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[1]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[2]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[3]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[4]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[5]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[6]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rxShiftReg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\rxShiftReg[7]_i_1_n_0 ),
        .Q(\rxShiftReg_reg_n_0_[7] ),
        .R(rst));
  LUT6 #(
    .INIT(64'hFFFDCCCC00010000)) 
    sclkReg_i_1
       (.I0(stateReg[0]),
        .I1(stateReg[3]),
        .I2(sclkReg_reg_i_2_n_0),
        .I3(stateReg[1]),
        .I4(stateReg[2]),
        .I5(jstk_sclk),
        .O(sclkReg_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_10
       (.I0(\waitCount_reg_n_0_[21] ),
        .I1(\waitCount_reg_n_0_[20] ),
        .O(sclkReg_i_10_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_11
       (.I0(\waitCount_reg_n_0_[19] ),
        .I1(\waitCount_reg_n_0_[18] ),
        .O(sclkReg_i_11_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_12
       (.I0(\waitCount_reg_n_0_[17] ),
        .I1(\waitCount_reg_n_0_[16] ),
        .O(sclkReg_i_12_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_14
       (.I0(\waitCount_reg_n_0_[15] ),
        .I1(\waitCount_reg_n_0_[14] ),
        .O(sclkReg_i_14_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_15
       (.I0(\waitCount_reg_n_0_[13] ),
        .I1(\waitCount_reg_n_0_[12] ),
        .O(sclkReg_i_15_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_16
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(sclkReg_i_16_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_17
       (.I0(\waitCount_reg_n_0_[9] ),
        .I1(\waitCount_reg_n_0_[8] ),
        .O(sclkReg_i_17_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    sclkReg_i_18
       (.I0(\waitCount_reg_n_0_[4] ),
        .I1(\waitCount_reg_n_0_[5] ),
        .O(sclkReg_i_18_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    sclkReg_i_19
       (.I0(\waitCount_reg_n_0_[3] ),
        .I1(\waitCount_reg_n_0_[2] ),
        .O(sclkReg_i_19_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_20
       (.I0(\waitCount_reg_n_0_[1] ),
        .I1(\waitCount_reg_n_0_[0] ),
        .O(sclkReg_i_20_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_21
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(sclkReg_i_21_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    sclkReg_i_22
       (.I0(\waitCount_reg_n_0_[5] ),
        .I1(\waitCount_reg_n_0_[4] ),
        .O(sclkReg_i_22_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    sclkReg_i_23
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(sclkReg_i_23_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    sclkReg_i_24
       (.I0(\waitCount_reg_n_0_[0] ),
        .I1(\waitCount_reg_n_0_[1] ),
        .O(sclkReg_i_24_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_4
       (.I0(\waitCount_reg_n_0_[31] ),
        .I1(\waitCount_reg_n_0_[30] ),
        .O(sclkReg_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_5
       (.I0(\waitCount_reg_n_0_[29] ),
        .I1(\waitCount_reg_n_0_[28] ),
        .O(sclkReg_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_6
       (.I0(\waitCount_reg_n_0_[27] ),
        .I1(\waitCount_reg_n_0_[26] ),
        .O(sclkReg_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_7
       (.I0(\waitCount_reg_n_0_[25] ),
        .I1(\waitCount_reg_n_0_[24] ),
        .O(sclkReg_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    sclkReg_i_9
       (.I0(\waitCount_reg_n_0_[23] ),
        .I1(\waitCount_reg_n_0_[22] ),
        .O(sclkReg_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    sclkReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(sclkReg_i_1_n_0),
        .Q(jstk_sclk),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 sclkReg_reg_i_13
       (.CI(1'b0),
        .CO({sclkReg_reg_i_13_n_0,sclkReg_reg_i_13_n_1,sclkReg_reg_i_13_n_2,sclkReg_reg_i_13_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,sclkReg_i_18_n_0,sclkReg_i_19_n_0,sclkReg_i_20_n_0}),
        .O(NLW_sclkReg_reg_i_13_O_UNCONNECTED[3:0]),
        .S({sclkReg_i_21_n_0,sclkReg_i_22_n_0,sclkReg_i_23_n_0,sclkReg_i_24_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 sclkReg_reg_i_2
       (.CI(sclkReg_reg_i_3_n_0),
        .CO({sclkReg_reg_i_2_n_0,sclkReg_reg_i_2_n_1,sclkReg_reg_i_2_n_2,sclkReg_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({\waitCount_reg_n_0_[31] ,1'b0,1'b0,1'b0}),
        .O(NLW_sclkReg_reg_i_2_O_UNCONNECTED[3:0]),
        .S({sclkReg_i_4_n_0,sclkReg_i_5_n_0,sclkReg_i_6_n_0,sclkReg_i_7_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 sclkReg_reg_i_3
       (.CI(sclkReg_reg_i_8_n_0),
        .CO({sclkReg_reg_i_3_n_0,sclkReg_reg_i_3_n_1,sclkReg_reg_i_3_n_2,sclkReg_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_sclkReg_reg_i_3_O_UNCONNECTED[3:0]),
        .S({sclkReg_i_9_n_0,sclkReg_i_10_n_0,sclkReg_i_11_n_0,sclkReg_i_12_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 sclkReg_reg_i_8
       (.CI(sclkReg_reg_i_13_n_0),
        .CO({sclkReg_reg_i_8_n_0,sclkReg_reg_i_8_n_1,sclkReg_reg_i_8_n_2,sclkReg_reg_i_8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_sclkReg_reg_i_8_O_UNCONNECTED[3:0]),
        .S({sclkReg_i_14_n_0,sclkReg_i_15_n_0,sclkReg_i_16_n_0,sclkReg_i_17_n_0}));
  LUT4 #(
    .INIT(16'h0080)) 
    softDropPulseReg_i_1
       (.I0(leftPulseReg_i_2_n_0),
        .I1(leftPulseReg_i_4_n_0),
        .I2(triggerPrevReg),
        .I3(softDropPulseReg_i_2_n_0),
        .O(softDropPulseReg));
  LUT4 #(
    .INIT(16'hFEAA)) 
    softDropPulseReg_i_2
       (.I0(\rxBytesReg_reg_n_0_[5][7] ),
        .I1(\rxBytesReg_reg_n_0_[5][5] ),
        .I2(leftPulseReg_i_13_n_0),
        .I3(\rxBytesReg_reg_n_0_[5][6] ),
        .O(softDropPulseReg_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    softDropPulseReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(softDropPulseReg),
        .Q(center_btn),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry
       (.CI(1'b0),
        .CO({stateReg1_carry_n_0,stateReg1_carry_n_1,stateReg1_carry_n_2,stateReg1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,stateReg1_carry_i_1_n_0,stateReg1_carry_i_2_n_0,stateReg1_carry_i_3_n_0}),
        .O(NLW_stateReg1_carry_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry_i_4_n_0,stateReg1_carry_i_5_n_0,stateReg1_carry_i_6_n_0,stateReg1_carry_i_7_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__0
       (.CI(stateReg1_carry_n_0),
        .CO({stateReg1_carry__0_n_0,stateReg1_carry__0_n_1,stateReg1_carry__0_n_2,stateReg1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({stateReg1_carry__0_i_1_n_0,stateReg1_carry__0_i_2_n_0,stateReg1_carry__0_i_3_n_0,1'b0}),
        .O(NLW_stateReg1_carry__0_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry__0_i_4_n_0,stateReg1_carry__0_i_5_n_0,stateReg1_carry__0_i_6_n_0,stateReg1_carry__0_i_7_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry__0_i_1
       (.I0(\waitCount_reg_n_0_[15] ),
        .O(stateReg1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry__0_i_2
       (.I0(\waitCount_reg_n_0_[12] ),
        .I1(\waitCount_reg_n_0_[13] ),
        .O(stateReg1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry__0_i_3
       (.I0(\waitCount_reg_n_0_[11] ),
        .I1(\waitCount_reg_n_0_[10] ),
        .O(stateReg1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry__0_i_4
       (.I0(\waitCount_reg_n_0_[15] ),
        .I1(\waitCount_reg_n_0_[14] ),
        .O(stateReg1_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry__0_i_5
       (.I0(\waitCount_reg_n_0_[13] ),
        .I1(\waitCount_reg_n_0_[12] ),
        .O(stateReg1_carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry__0_i_6
       (.I0(\waitCount_reg_n_0_[10] ),
        .I1(\waitCount_reg_n_0_[11] ),
        .O(stateReg1_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__0_i_7
       (.I0(\waitCount_reg_n_0_[9] ),
        .I1(\waitCount_reg_n_0_[8] ),
        .O(stateReg1_carry__0_i_7_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__1
       (.CI(stateReg1_carry__0_n_0),
        .CO({stateReg1_carry__1_n_0,stateReg1_carry__1_n_1,stateReg1_carry__1_n_2,stateReg1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({stateReg1_carry__1_i_1_n_0,stateReg1_carry__1_i_2_n_0,stateReg1_carry__1_i_3_n_0,stateReg1_carry__1_i_4_n_0}),
        .O(NLW_stateReg1_carry__1_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry__1_i_5_n_0,stateReg1_carry__1_i_6_n_0,stateReg1_carry__1_i_7_n_0,stateReg1_carry__1_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry__1_i_1
       (.I0(\waitCount_reg_n_0_[23] ),
        .O(stateReg1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry__1_i_2
       (.I0(\waitCount_reg_n_0_[20] ),
        .I1(\waitCount_reg_n_0_[21] ),
        .O(stateReg1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry__1_i_3
       (.I0(\waitCount_reg_n_0_[18] ),
        .I1(\waitCount_reg_n_0_[19] ),
        .O(stateReg1_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry__1_i_4
       (.I0(\waitCount_reg_n_0_[17] ),
        .O(stateReg1_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry__1_i_5
       (.I0(\waitCount_reg_n_0_[23] ),
        .I1(\waitCount_reg_n_0_[22] ),
        .O(stateReg1_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry__1_i_6
       (.I0(\waitCount_reg_n_0_[21] ),
        .I1(\waitCount_reg_n_0_[20] ),
        .O(stateReg1_carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry__1_i_7
       (.I0(\waitCount_reg_n_0_[19] ),
        .I1(\waitCount_reg_n_0_[18] ),
        .O(stateReg1_carry__1_i_7_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry__1_i_8
       (.I0(\waitCount_reg_n_0_[17] ),
        .I1(\waitCount_reg_n_0_[16] ),
        .O(stateReg1_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__2
       (.CI(stateReg1_carry__1_n_0),
        .CO({stateReg1_carry__2_n_0,stateReg1_carry__2_n_1,stateReg1_carry__2_n_2,stateReg1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\waitCount_reg_n_0_[31] ,1'b0,1'b0,1'b0}),
        .O(NLW_stateReg1_carry__2_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry__2_i_1_n_0,stateReg1_carry__2_i_2_n_0,stateReg1_carry__2_i_3_n_0,stateReg1_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_1
       (.I0(\waitCount_reg_n_0_[31] ),
        .I1(\waitCount_reg_n_0_[30] ),
        .O(stateReg1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_2
       (.I0(\waitCount_reg_n_0_[29] ),
        .I1(\waitCount_reg_n_0_[28] ),
        .O(stateReg1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_3
       (.I0(\waitCount_reg_n_0_[27] ),
        .I1(\waitCount_reg_n_0_[26] ),
        .O(stateReg1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry__2_i_4
       (.I0(\waitCount_reg_n_0_[25] ),
        .I1(\waitCount_reg_n_0_[24] ),
        .O(stateReg1_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_1
       (.I0(\waitCount_reg_n_0_[5] ),
        .I1(\waitCount_reg_n_0_[4] ),
        .O(stateReg1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry_i_2
       (.I0(\waitCount_reg_n_0_[3] ),
        .I1(\waitCount_reg_n_0_[2] ),
        .O(stateReg1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry_i_3
       (.I0(\waitCount_reg_n_0_[0] ),
        .I1(\waitCount_reg_n_0_[1] ),
        .O(stateReg1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_4
       (.I0(\waitCount_reg_n_0_[6] ),
        .I1(\waitCount_reg_n_0_[7] ),
        .O(stateReg1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_5
       (.I0(\waitCount_reg_n_0_[4] ),
        .I1(\waitCount_reg_n_0_[5] ),
        .O(stateReg1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry_i_6
       (.I0(\waitCount_reg_n_0_[2] ),
        .I1(\waitCount_reg_n_0_[3] ),
        .O(stateReg1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry_i_7
       (.I0(\waitCount_reg_n_0_[1] ),
        .I1(\waitCount_reg_n_0_[0] ),
        .O(stateReg1_carry_i_7_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__0/i__carry_n_0 ,\stateReg1_inferred__0/i__carry_n_1 ,\stateReg1_inferred__0/i__carry_n_2 ,\stateReg1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__4_n_0,i__carry_i_2__5_n_0,1'b0,i__carry_i_3__4_n_0}),
        .O(\NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_4_n_0,i__carry_i_5__2_n_0,i__carry_i_6__4_n_0,i__carry_i_7__1_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry__0 
       (.CI(\stateReg1_inferred__0/i__carry_n_0 ),
        .CO({\stateReg1_inferred__0/i__carry__0_n_0 ,\stateReg1_inferred__0/i__carry__0_n_1 ,\stateReg1_inferred__0/i__carry__0_n_2 ,\stateReg1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i__carry__0_i_1__1_n_0,i__carry__0_i_2_n_0}),
        .O(\NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_3_n_0,i__carry__0_i_4_n_0,i__carry__0_i_5__1_n_0,i__carry__0_i_6_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry__1 
       (.CI(\stateReg1_inferred__0/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__0/i__carry__1_n_0 ,\stateReg1_inferred__0/i__carry__1_n_1 ,\stateReg1_inferred__0/i__carry__1_n_2 ,\stateReg1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__0/i__carry__2 
       (.CI(\stateReg1_inferred__0/i__carry__1_n_0 ),
        .CO({\stateReg1_inferred__0/i__carry__2_n_0 ,\stateReg1_inferred__0/i__carry__2_n_1 ,\stateReg1_inferred__0/i__carry__2_n_2 ,\stateReg1_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\waitCount_reg_n_0_[31] ,1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__2/i__carry_n_0 ,\stateReg1_inferred__2/i__carry_n_1 ,\stateReg1_inferred__2/i__carry_n_2 ,\stateReg1_inferred__2/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__3_n_0,1'b0,1'b0,i__carry_i_2__3_n_0}),
        .O(\NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3__3_n_0,i__carry_i_4__4_n_0,i__carry_i_5__3_n_0,i__carry_i_6__3_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry__0 
       (.CI(\stateReg1_inferred__2/i__carry_n_0 ),
        .CO({\stateReg1_inferred__2/i__carry__0_n_0 ,\stateReg1_inferred__2/i__carry__0_n_1 ,\stateReg1_inferred__2/i__carry__0_n_2 ,\stateReg1_inferred__2/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i__carry__0_i_1_n_0,i__carry__0_i_2__0_n_0}),
        .O(\NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_3__0_n_0,i__carry__0_i_4__0_n_0,i__carry__0_i_5_n_0,i__carry__0_i_6__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry__1 
       (.CI(\stateReg1_inferred__2/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__2/i__carry__1_n_0 ,\stateReg1_inferred__2/i__carry__1_n_1 ,\stateReg1_inferred__2/i__carry__1_n_2 ,\stateReg1_inferred__2/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_1__0_n_0,i__carry__1_i_2__0_n_0,i__carry__1_i_3__0_n_0,i__carry__1_i_4__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__2/i__carry__2 
       (.CI(\stateReg1_inferred__2/i__carry__1_n_0 ),
        .CO({\stateReg1_inferred__2/i__carry__2_n_0 ,\stateReg1_inferred__2/i__carry__2_n_1 ,\stateReg1_inferred__2/i__carry__2_n_2 ,\stateReg1_inferred__2/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\waitCount_reg_n_0_[31] ,1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__2_i_1__0_n_0,i__carry__2_i_2__0_n_0,i__carry__2_i_3__0_n_0,i__carry__2_i_4__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__3/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__3/i__carry_n_0 ,\stateReg1_inferred__3/i__carry_n_1 ,\stateReg1_inferred__3/i__carry_n_2 ,\stateReg1_inferred__3/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i__carry_i_1__5_n_0,i__carry_i_2__4_n_0}),
        .O(\NLW_stateReg1_inferred__3/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3__5_n_0,i__carry_i_4__5_n_0,i__carry_i_5__4_n_0,i__carry_i_6_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__3/i__carry__0 
       (.CI(\stateReg1_inferred__3/i__carry_n_0 ),
        .CO({\stateReg1_inferred__3/i__carry__0_n_0 ,\stateReg1_inferred__3/i__carry__0_n_1 ,\stateReg1_inferred__3/i__carry__0_n_2 ,\stateReg1_inferred__3/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,i__carry__0_i_1__0_n_0}),
        .O(\NLW_stateReg1_inferred__3/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_2__1_n_0,i__carry__0_i_3__1_n_0,i__carry__0_i_4__1_n_0,i__carry__0_i_5__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__3/i__carry__1 
       (.CI(\stateReg1_inferred__3/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__3/i__carry__1_n_0 ,\stateReg1_inferred__3/i__carry__1_n_1 ,\stateReg1_inferred__3/i__carry__1_n_2 ,\stateReg1_inferred__3/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__3/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_1__1_n_0,i__carry__1_i_2__1_n_0,i__carry__1_i_3__1_n_0,i__carry__1_i_4__1_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__3/i__carry__2 
       (.CI(\stateReg1_inferred__3/i__carry__1_n_0 ),
        .CO({\NLW_stateReg1_inferred__3/i__carry__2_CO_UNCONNECTED [3],\stateReg1_inferred__3/i__carry__2_n_1 ,\stateReg1_inferred__3/i__carry__2_n_2 ,\stateReg1_inferred__3/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\waitCount_reg_n_0_[31] ,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__3/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,i__carry__2_i_1__1_n_0,i__carry__2_i_2__1_n_0,i__carry__2_i_3__1_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__5/i__carry 
       (.CI(1'b0),
        .CO({\stateReg1_inferred__5/i__carry_n_0 ,\stateReg1_inferred__5/i__carry_n_1 ,\stateReg1_inferred__5/i__carry_n_2 ,\stateReg1_inferred__5/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4__0_n_0}),
        .O(\NLW_stateReg1_inferred__5/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6__0_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__5/i__carry__0 
       (.CI(\stateReg1_inferred__5/i__carry_n_0 ),
        .CO({\stateReg1_inferred__5/i__carry__0_n_0 ,\stateReg1_inferred__5/i__carry__0_n_1 ,\stateReg1_inferred__5/i__carry__0_n_2 ,\stateReg1_inferred__5/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__0_n_0,1'b0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0}),
        .O(\NLW_stateReg1_inferred__5/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry_i_4__1_n_0,i__carry_i_5__0_n_0,i__carry_i_6__1_n_0,i__carry_i_7__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__5/i__carry__1 
       (.CI(\stateReg1_inferred__5/i__carry__0_n_0 ),
        .CO({\stateReg1_inferred__5/i__carry__1_n_0 ,\stateReg1_inferred__5/i__carry__1_n_1 ,\stateReg1_inferred__5/i__carry__1_n_2 ,\stateReg1_inferred__5/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i__carry_i_1__1_n_0,i__carry_i_2__1_n_0}),
        .O(\NLW_stateReg1_inferred__5/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry_i_3__1_n_0,i__carry_i_4__2_n_0,i__carry_i_5__1_n_0,i__carry_i_6__2_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \stateReg1_inferred__5/i__carry__2 
       (.CI(\stateReg1_inferred__5/i__carry__1_n_0 ),
        .CO({\stateReg1_inferred__5/i__carry__2_n_0 ,\stateReg1_inferred__5/i__carry__2_n_1 ,\stateReg1_inferred__5/i__carry__2_n_2 ,\stateReg1_inferred__5/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({pollCount_reg[31],1'b0,1'b0,1'b0}),
        .O(\NLW_stateReg1_inferred__5/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry_i_1__2_n_0,i__carry_i_2__2_n_0,i__carry_i_3__2_n_0,i__carry_i_4__3_n_0}));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    triggerPrevReg_i_1
       (.I0(p_0_in),
        .I1(leftPulseReg_i_4_n_0),
        .O(triggerPrevReg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    triggerPrevReg_reg
       (.C(clk),
        .CE(triggerPrevReg),
        .D(triggerPrevReg_i_1_n_0),
        .Q(triggerPrevReg_reg_n_0),
        .R(rst));
  LUT4 #(
    .INIT(16'h0080)) 
    triggerPulseReg_i_1
       (.I0(leftPulseReg_i_4_n_0),
        .I1(p_0_in),
        .I2(triggerPrevReg),
        .I3(triggerPrevReg_reg_n_0),
        .O(triggerPulseReg));
  FDRE #(
    .INIT(1'b0)) 
    triggerPulseReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(triggerPulseReg),
        .Q(trigger_btn),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h01FF0100)) 
    \txByteReg[6]_i_1 
       (.I0(\byteIndexReg_reg_n_0_[2] ),
        .I1(\byteIndexReg_reg_n_0_[1] ),
        .I2(\byteIndexReg_reg_n_0_[0] ),
        .I3(txByteReg),
        .I4(\txByteReg_reg_n_0_[6] ),
        .O(\txByteReg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \txByteReg[6]_i_2 
       (.I0(stateReg[3]),
        .I1(stateReg[0]),
        .I2(stateReg[1]),
        .I3(stateReg[2]),
        .O(txByteReg));
  FDRE #(
    .INIT(1'b0)) 
    \txByteReg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\txByteReg[6]_i_1_n_0 ),
        .Q(\txByteReg_reg_n_0_[6] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \waitCount[0]_i_1 
       (.I0(\waitCount_reg_n_0_[0] ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[10]_i_1 
       (.I0(\waitCount_reg[12]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[11]_i_1 
       (.I0(\waitCount_reg[12]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[12]_i_1 
       (.I0(\waitCount_reg[12]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[13]_i_1 
       (.I0(\waitCount_reg[16]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[14]_i_1 
       (.I0(\waitCount_reg[16]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[15]_i_1 
       (.I0(\waitCount_reg[16]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[16]_i_1 
       (.I0(\waitCount_reg[16]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[17]_i_1 
       (.I0(\waitCount_reg[20]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[18]_i_1 
       (.I0(\waitCount_reg[20]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[19]_i_1 
       (.I0(\waitCount_reg[20]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[1]_i_1 
       (.I0(\waitCount_reg[4]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[20]_i_1 
       (.I0(\waitCount_reg[20]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[21]_i_1 
       (.I0(\waitCount_reg[24]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[22]_i_1 
       (.I0(\waitCount_reg[24]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[23]_i_1 
       (.I0(\waitCount_reg[24]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[24]_i_1 
       (.I0(\waitCount_reg[24]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[25]_i_1 
       (.I0(\waitCount_reg[28]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[26]_i_1 
       (.I0(\waitCount_reg[28]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[27]_i_1 
       (.I0(\waitCount_reg[28]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[28]_i_1 
       (.I0(\waitCount_reg[28]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[29]_i_1 
       (.I0(\waitCount_reg[31]_i_3_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[2]_i_1 
       (.I0(\waitCount_reg[4]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[30]_i_1 
       (.I0(\waitCount_reg[31]_i_3_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0300FDFF)) 
    \waitCount[31]_i_1 
       (.I0(\stateReg1_inferred__5/i__carry__2_n_0 ),
        .I1(stateReg[1]),
        .I2(stateReg[2]),
        .I3(stateReg[0]),
        .I4(stateReg[3]),
        .O(\waitCount[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[31]_i_2 
       (.I0(\waitCount_reg[31]_i_3_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2222222220222222)) 
    \waitCount[31]_i_4 
       (.I0(\waitCount[31]_i_5_n_0 ),
        .I1(\waitCount[31]_i_6_n_0 ),
        .I2(stateReg[1]),
        .I3(stateReg[2]),
        .I4(sclkReg_reg_i_2_n_0),
        .I5(stateReg[3]),
        .O(\waitCount[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3F5FFF0F3F5FFFFF)) 
    \waitCount[31]_i_5 
       (.I0(\stateReg1_inferred__2/i__carry__2_n_0 ),
        .I1(\stateReg1_inferred__3/i__carry__2_n_1 ),
        .I2(\waitCount[31]_i_7_n_0 ),
        .I3(stateReg[0]),
        .I4(stateReg[2]),
        .I5(\stateReg1_inferred__0/i__carry__2_n_0 ),
        .O(\waitCount[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h1000111110001000)) 
    \waitCount[31]_i_6 
       (.I0(stateReg[1]),
        .I1(stateReg[2]),
        .I2(\FSM_sequential_stateReg_reg[3]_i_4_n_0 ),
        .I3(stateReg[3]),
        .I4(stateReg[0]),
        .I5(stateReg1_carry__2_n_0),
        .O(\waitCount[31]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[31]_i_7 
       (.I0(stateReg[1]),
        .I1(stateReg[3]),
        .O(\waitCount[31]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[3]_i_1 
       (.I0(\waitCount_reg[4]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[4]_i_1 
       (.I0(\waitCount_reg[4]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[5]_i_1 
       (.I0(\waitCount_reg[8]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[6]_i_1 
       (.I0(\waitCount_reg[8]_i_2_n_6 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[7]_i_1 
       (.I0(\waitCount_reg[8]_i_2_n_5 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[8]_i_1 
       (.I0(\waitCount_reg[8]_i_2_n_4 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \waitCount[9]_i_1 
       (.I0(\waitCount_reg[12]_i_2_n_7 ),
        .I1(\waitCount[31]_i_4_n_0 ),
        .O(\waitCount[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[0] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[0]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[10] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[10]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[11] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[11]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[12] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[12]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[12] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[12]_i_2 
       (.CI(\waitCount_reg[8]_i_2_n_0 ),
        .CO({\waitCount_reg[12]_i_2_n_0 ,\waitCount_reg[12]_i_2_n_1 ,\waitCount_reg[12]_i_2_n_2 ,\waitCount_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[12]_i_2_n_4 ,\waitCount_reg[12]_i_2_n_5 ,\waitCount_reg[12]_i_2_n_6 ,\waitCount_reg[12]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[12] ,\waitCount_reg_n_0_[11] ,\waitCount_reg_n_0_[10] ,\waitCount_reg_n_0_[9] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[13] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[13]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[14] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[14]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[15] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[15]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[16] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[16]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[16] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[16]_i_2 
       (.CI(\waitCount_reg[12]_i_2_n_0 ),
        .CO({\waitCount_reg[16]_i_2_n_0 ,\waitCount_reg[16]_i_2_n_1 ,\waitCount_reg[16]_i_2_n_2 ,\waitCount_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[16]_i_2_n_4 ,\waitCount_reg[16]_i_2_n_5 ,\waitCount_reg[16]_i_2_n_6 ,\waitCount_reg[16]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[16] ,\waitCount_reg_n_0_[15] ,\waitCount_reg_n_0_[14] ,\waitCount_reg_n_0_[13] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[17] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[17]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[17] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[18] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[18]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[18] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[19] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[19]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[19] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[1] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[1]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[20] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[20]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[20] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[20]_i_2 
       (.CI(\waitCount_reg[16]_i_2_n_0 ),
        .CO({\waitCount_reg[20]_i_2_n_0 ,\waitCount_reg[20]_i_2_n_1 ,\waitCount_reg[20]_i_2_n_2 ,\waitCount_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[20]_i_2_n_4 ,\waitCount_reg[20]_i_2_n_5 ,\waitCount_reg[20]_i_2_n_6 ,\waitCount_reg[20]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[20] ,\waitCount_reg_n_0_[19] ,\waitCount_reg_n_0_[18] ,\waitCount_reg_n_0_[17] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[21] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[21]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[21] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[22] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[22]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[22] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[23] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[23]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[23] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[24] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[24]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[24] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[24]_i_2 
       (.CI(\waitCount_reg[20]_i_2_n_0 ),
        .CO({\waitCount_reg[24]_i_2_n_0 ,\waitCount_reg[24]_i_2_n_1 ,\waitCount_reg[24]_i_2_n_2 ,\waitCount_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[24]_i_2_n_4 ,\waitCount_reg[24]_i_2_n_5 ,\waitCount_reg[24]_i_2_n_6 ,\waitCount_reg[24]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[24] ,\waitCount_reg_n_0_[23] ,\waitCount_reg_n_0_[22] ,\waitCount_reg_n_0_[21] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[25] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[25]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[25] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[26] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[26]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[26] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[27] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[27]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[27] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[28] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[28]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[28] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[28]_i_2 
       (.CI(\waitCount_reg[24]_i_2_n_0 ),
        .CO({\waitCount_reg[28]_i_2_n_0 ,\waitCount_reg[28]_i_2_n_1 ,\waitCount_reg[28]_i_2_n_2 ,\waitCount_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[28]_i_2_n_4 ,\waitCount_reg[28]_i_2_n_5 ,\waitCount_reg[28]_i_2_n_6 ,\waitCount_reg[28]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[28] ,\waitCount_reg_n_0_[27] ,\waitCount_reg_n_0_[26] ,\waitCount_reg_n_0_[25] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[29] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[29]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[29] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[2] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[2]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[30] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[30]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[30] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[31] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[31]_i_2_n_0 ),
        .Q(\waitCount_reg_n_0_[31] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[31]_i_3 
       (.CI(\waitCount_reg[28]_i_2_n_0 ),
        .CO({\NLW_waitCount_reg[31]_i_3_CO_UNCONNECTED [3:2],\waitCount_reg[31]_i_3_n_2 ,\waitCount_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_waitCount_reg[31]_i_3_O_UNCONNECTED [3],\waitCount_reg[31]_i_3_n_5 ,\waitCount_reg[31]_i_3_n_6 ,\waitCount_reg[31]_i_3_n_7 }),
        .S({1'b0,\waitCount_reg_n_0_[31] ,\waitCount_reg_n_0_[30] ,\waitCount_reg_n_0_[29] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[3] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[3]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[4] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[4]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[4] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\waitCount_reg[4]_i_2_n_0 ,\waitCount_reg[4]_i_2_n_1 ,\waitCount_reg[4]_i_2_n_2 ,\waitCount_reg[4]_i_2_n_3 }),
        .CYINIT(\waitCount_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[4]_i_2_n_4 ,\waitCount_reg[4]_i_2_n_5 ,\waitCount_reg[4]_i_2_n_6 ,\waitCount_reg[4]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[4] ,\waitCount_reg_n_0_[3] ,\waitCount_reg_n_0_[2] ,\waitCount_reg_n_0_[1] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[5] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[5]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[6] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[6]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[7] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[7]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[8] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[8]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[8] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \waitCount_reg[8]_i_2 
       (.CI(\waitCount_reg[4]_i_2_n_0 ),
        .CO({\waitCount_reg[8]_i_2_n_0 ,\waitCount_reg[8]_i_2_n_1 ,\waitCount_reg[8]_i_2_n_2 ,\waitCount_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\waitCount_reg[8]_i_2_n_4 ,\waitCount_reg[8]_i_2_n_5 ,\waitCount_reg[8]_i_2_n_6 ,\waitCount_reg[8]_i_2_n_7 }),
        .S({\waitCount_reg_n_0_[8] ,\waitCount_reg_n_0_[7] ,\waitCount_reg_n_0_[6] ,\waitCount_reg_n_0_[5] }));
  FDRE #(
    .INIT(1'b0)) 
    \waitCount_reg[9] 
       (.C(clk),
        .CE(\waitCount[31]_i_1_n_0 ),
        .D(\waitCount[9]_i_1_n_0 ),
        .Q(\waitCount_reg_n_0_[9] ),
        .R(rst));
  LUT5 #(
    .INIT(32'h01000000)) 
    \xValueReg[7]_i_1 
       (.I0(stateReg[0]),
        .I1(stateReg[2]),
        .I2(stateReg[1]),
        .I3(stateReg[3]),
        .I4(leftPulseReg_i_4_n_0),
        .O(xValueReg));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[0] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][0] ),
        .Q(raw_x[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[1] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][1] ),
        .Q(raw_x[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[2] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][2] ),
        .Q(raw_x[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[3] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][3] ),
        .Q(raw_x[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[4] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][4] ),
        .Q(raw_x[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[5] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][5] ),
        .Q(raw_x[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[6] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][6] ),
        .Q(raw_x[6]),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \xValueReg_reg[7] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[5][7] ),
        .Q(raw_x[7]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[0] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][0] ),
        .Q(raw_y[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[1] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][1] ),
        .Q(raw_y[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[2] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][2] ),
        .Q(raw_y[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[3] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][3] ),
        .Q(raw_y[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[4] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][4] ),
        .Q(raw_y[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[5] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][5] ),
        .Q(raw_y[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[6] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][6] ),
        .Q(raw_y[6]),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \yValueReg_reg[7] 
       (.C(clk),
        .CE(xValueReg),
        .D(\rxBytesReg_reg_n_0_[6][7] ),
        .Q(raw_y[7]),
        .S(rst));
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
