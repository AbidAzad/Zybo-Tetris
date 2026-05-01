// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Fri May  1 15:15:13 2026
// Host        : Nexus running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/abill/Desktop/Code
//               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_core_0_1/tetris_game_tetris_core_0_1_sim_netlist.v}
// Design      : tetris_game_tetris_core_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_tetris_core_0_1,tetris_core,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "tetris_core,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_tetris_core_0_1
   (clk,
    rst,
    tick_game,
    menu_left,
    menu_right,
    menu_select,
    move_left,
    move_right,
    rotate_cw,
    soft_drop,
    hard_drop,
    hold_swap,
    pause_toggle,
    queue_current,
    queue_next1,
    queue_next2,
    queue_next3,
    consume_piece,
    board_out,
    active_kind,
    active_rot,
    active_x,
    active_y,
    hold_kind,
    hold_used,
    state_code,
    menu_sel_out,
    score_out,
    last_score_out,
    high_score_out,
    lines_out,
    level_out);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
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

  wire [2:0]active_kind;
  wire [1:0]active_rot;
  wire [4:0]active_x;
  wire [4:0]active_y;
  wire [219:0]board_out;
  wire clk;
  wire consume_piece;
  wire hard_drop;
  wire [15:0]high_score_out;
  wire [2:0]hold_kind;
  wire hold_swap;
  wire hold_used;
  wire [15:0]last_score_out;
  wire [3:0]level_out;
  wire [9:0]lines_out;
  wire menu_left;
  wire menu_right;
  wire menu_sel_out;
  wire menu_select;
  wire move_left;
  wire move_right;
  wire pause_toggle;
  wire [2:0]queue_current;
  wire rotate_cw;
  wire rst;
  wire [15:0]score_out;
  wire soft_drop;
  wire [2:0]state_code;
  wire tick_game;

  tetris_game_tetris_core_0_1_tetris_core U0
       (.active_kind(active_kind),
        .active_rot(active_rot),
        .active_x(active_x),
        .active_y(active_y),
        .board_out(board_out),
        .clk(clk),
        .consume_piece(consume_piece),
        .hard_drop(hard_drop),
        .\heldPieceReg_reg[0]_0 (hold_kind[0]),
        .\heldPieceReg_reg[1]_0 (hold_kind[1]),
        .\heldPieceReg_reg[2]_0 (hold_kind[2]),
        .high_score_out(high_score_out),
        .holdUsedReg_reg_0(hold_used),
        .hold_swap(hold_swap),
        .last_score_out(last_score_out),
        .level_out(level_out),
        .lines_out(lines_out),
        .menuChoiceReg_reg_0(menu_sel_out),
        .menu_left(menu_left),
        .menu_right(menu_right),
        .menu_select(menu_select),
        .move_left(move_left),
        .move_right(move_right),
        .pause_toggle(pause_toggle),
        .queue_current(queue_current),
        .rotate_cw(rotate_cw),
        .rst(rst),
        .score_out(score_out),
        .soft_drop(soft_drop),
        .state_code(state_code),
        .tick_game(tick_game));
endmodule

(* ORIG_REF_NAME = "tetris_core" *) 
module tetris_game_tetris_core_0_1_tetris_core
   (active_x,
    menuChoiceReg_reg_0,
    holdUsedReg_reg_0,
    active_y,
    level_out,
    active_kind,
    board_out,
    score_out,
    high_score_out,
    active_rot,
    \heldPieceReg_reg[2]_0 ,
    \heldPieceReg_reg[1]_0 ,
    \heldPieceReg_reg[0]_0 ,
    lines_out,
    consume_piece,
    state_code,
    last_score_out,
    pause_toggle,
    rst,
    clk,
    menu_select,
    rotate_cw,
    tick_game,
    soft_drop,
    move_left,
    move_right,
    queue_current,
    hold_swap,
    hard_drop,
    menu_right,
    menu_left);
  output [4:0]active_x;
  output menuChoiceReg_reg_0;
  output holdUsedReg_reg_0;
  output [4:0]active_y;
  output [3:0]level_out;
  output [2:0]active_kind;
  output [219:0]board_out;
  output [15:0]score_out;
  output [15:0]high_score_out;
  output [1:0]active_rot;
  output \heldPieceReg_reg[2]_0 ;
  output \heldPieceReg_reg[1]_0 ;
  output \heldPieceReg_reg[0]_0 ;
  output [9:0]lines_out;
  output consume_piece;
  output [2:0]state_code;
  output [15:0]last_score_out;
  input pause_toggle;
  input rst;
  input clk;
  input menu_select;
  input rotate_cw;
  input tick_game;
  input soft_drop;
  input move_left;
  input move_right;
  input [2:0]queue_current;
  input hold_swap;
  input hard_drop;
  input menu_right;
  input menu_left;

  wire [3:1]C;
  wire [5:1]C__0;
  wire \FSM_sequential_gamePhaseReg[0]_i_2_n_0 ;
  wire \FSM_sequential_gamePhaseReg[0]_i_3_n_0 ;
  wire \FSM_sequential_gamePhaseReg[1]_i_1_n_0 ;
  wire \FSM_sequential_gamePhaseReg[1]_i_2_n_0 ;
  wire \FSM_sequential_gamePhaseReg[1]_i_3_n_0 ;
  wire \FSM_sequential_gamePhaseReg[1]_i_4_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_10_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_11_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_12_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_13_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_14_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_15_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_16_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_18_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_20_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_21_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_23_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_26_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_27_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_28_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_29_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_2_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_30_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_31_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_32_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_33_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_34_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_35_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_36_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_37_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_38_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_39_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_3_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_4_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_5_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_6_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_7_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_8_n_0 ;
  wire \FSM_sequential_gamePhaseReg[2]_i_9_n_0 ;
  wire \FSM_sequential_gamePhaseReg[3]_rep_i_1__0_n_0 ;
  wire \FSM_sequential_gamePhaseReg[3]_rep_i_1__1_n_0 ;
  wire \FSM_sequential_gamePhaseReg[3]_rep_i_1__2_n_0 ;
  wire \FSM_sequential_gamePhaseReg[3]_rep_i_1_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_i_1_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_i_3_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_i_4_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_i_5_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_i_6_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_i_7_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_rep_i_1__0_n_0 ;
  wire \FSM_sequential_gamePhaseReg[4]_rep_i_1_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[2]_i_17_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[2]_i_19_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[2]_i_22_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[2]_i_24_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[2]_i_25_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ;
  wire \FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ;
  wire [0:0]activePieceReg;
  wire \activePieceReg[0]_i_1_n_0 ;
  wire \activePieceReg[0]_i_2_n_0 ;
  wire \activePieceReg[1]_i_1_n_0 ;
  wire \activePieceReg[1]_i_2_n_0 ;
  wire \activePieceReg[2]_i_2_n_0 ;
  wire \activePieceReg[2]_i_3_n_0 ;
  wire \activePieceReg[2]_i_4_n_0 ;
  wire [0:0]activeRotationReg;
  wire \activeRotationReg[0]_i_1_n_0 ;
  wire \activeRotationReg[1]_i_2_n_0 ;
  wire \activeRotationReg[1]_i_3_n_0 ;
  wire \activeRotationReg[1]_i_4_n_0 ;
  wire \activeXReg[0]_i_1_n_0 ;
  wire \activeXReg[1]_i_1_n_0 ;
  wire \activeXReg[2]_i_1_n_0 ;
  wire \activeXReg[3]_i_1_n_0 ;
  wire \activeXReg[4]_i_1_n_0 ;
  wire [0:0]activeYReg;
  wire \activeYReg[0]_i_1_n_0 ;
  wire \activeYReg[0]_i_2_n_0 ;
  wire \activeYReg[1]_i_1_n_0 ;
  wire \activeYReg[1]_i_2_n_0 ;
  wire \activeYReg[2]_i_1_n_0 ;
  wire \activeYReg[2]_i_2_n_0 ;
  wire \activeYReg[3]_i_1_n_0 ;
  wire \activeYReg[3]_i_2_n_0 ;
  wire \activeYReg[3]_i_3_n_0 ;
  wire \activeYReg[4]_i_2_n_0 ;
  wire \activeYReg[4]_i_3_n_0 ;
  wire \activeYReg[4]_i_4_n_0 ;
  wire [2:0]active_kind;
  wire [1:0]active_rot;
  wire [4:0]active_x;
  wire [4:0]active_y;
  wire [0:0]boardReg;
  wire \boardReg[0]_i_1_n_0 ;
  wire \boardReg[100]_i_1_n_0 ;
  wire \boardReg[101]_i_1_n_0 ;
  wire \boardReg[102]_i_1_n_0 ;
  wire \boardReg[103]_i_1_n_0 ;
  wire \boardReg[104]_i_1_n_0 ;
  wire \boardReg[105]_i_1_n_0 ;
  wire \boardReg[106]_i_1_n_0 ;
  wire \boardReg[107]_i_1_n_0 ;
  wire \boardReg[108]_i_1_n_0 ;
  wire \boardReg[109]_i_1_n_0 ;
  wire \boardReg[10]_i_1_n_0 ;
  wire \boardReg[110]_i_1_n_0 ;
  wire \boardReg[111]_i_1_n_0 ;
  wire \boardReg[112]_i_1_n_0 ;
  wire \boardReg[113]_i_1_n_0 ;
  wire \boardReg[114]_i_1_n_0 ;
  wire \boardReg[115]_i_1_n_0 ;
  wire \boardReg[116]_i_1_n_0 ;
  wire \boardReg[117]_i_1_n_0 ;
  wire \boardReg[118]_i_1_n_0 ;
  wire \boardReg[119]_i_1_n_0 ;
  wire \boardReg[11]_i_1_n_0 ;
  wire \boardReg[120]_i_1_n_0 ;
  wire \boardReg[121]_i_1_n_0 ;
  wire \boardReg[122]_i_1_n_0 ;
  wire \boardReg[123]_i_1_n_0 ;
  wire \boardReg[124]_i_1_n_0 ;
  wire \boardReg[125]_i_1_n_0 ;
  wire \boardReg[126]_i_1_n_0 ;
  wire \boardReg[127]_i_1_n_0 ;
  wire \boardReg[128]_i_1_n_0 ;
  wire \boardReg[129]_i_1_n_0 ;
  wire \boardReg[12]_i_1_n_0 ;
  wire \boardReg[130]_i_1_n_0 ;
  wire \boardReg[131]_i_1_n_0 ;
  wire \boardReg[132]_i_1_n_0 ;
  wire \boardReg[133]_i_1_n_0 ;
  wire \boardReg[134]_i_1_n_0 ;
  wire \boardReg[135]_i_1_n_0 ;
  wire \boardReg[136]_i_1_n_0 ;
  wire \boardReg[137]_i_1_n_0 ;
  wire \boardReg[138]_i_1_n_0 ;
  wire \boardReg[139]_i_1_n_0 ;
  wire \boardReg[13]_i_1_n_0 ;
  wire \boardReg[140]_i_1_n_0 ;
  wire \boardReg[141]_i_1_n_0 ;
  wire \boardReg[142]_i_1_n_0 ;
  wire \boardReg[143]_i_1_n_0 ;
  wire \boardReg[144]_i_1_n_0 ;
  wire \boardReg[145]_i_1_n_0 ;
  wire \boardReg[146]_i_1_n_0 ;
  wire \boardReg[147]_i_1_n_0 ;
  wire \boardReg[148]_i_1_n_0 ;
  wire \boardReg[149]_i_1_n_0 ;
  wire \boardReg[14]_i_1_n_0 ;
  wire \boardReg[150]_i_1_n_0 ;
  wire \boardReg[151]_i_1_n_0 ;
  wire \boardReg[152]_i_1_n_0 ;
  wire \boardReg[153]_i_1_n_0 ;
  wire \boardReg[154]_i_1_n_0 ;
  wire \boardReg[155]_i_1_n_0 ;
  wire \boardReg[156]_i_1_n_0 ;
  wire \boardReg[157]_i_1_n_0 ;
  wire \boardReg[158]_i_1_n_0 ;
  wire \boardReg[159]_i_1_n_0 ;
  wire \boardReg[15]_i_1_n_0 ;
  wire \boardReg[160]_i_1_n_0 ;
  wire \boardReg[161]_i_1_n_0 ;
  wire \boardReg[162]_i_1_n_0 ;
  wire \boardReg[163]_i_1_n_0 ;
  wire \boardReg[164]_i_1_n_0 ;
  wire \boardReg[165]_i_1_n_0 ;
  wire \boardReg[166]_i_1_n_0 ;
  wire \boardReg[167]_i_1_n_0 ;
  wire \boardReg[168]_i_1_n_0 ;
  wire \boardReg[169]_i_1_n_0 ;
  wire \boardReg[16]_i_1_n_0 ;
  wire \boardReg[170]_i_1_n_0 ;
  wire \boardReg[171]_i_1_n_0 ;
  wire \boardReg[172]_i_1_n_0 ;
  wire \boardReg[173]_i_1_n_0 ;
  wire \boardReg[174]_i_1_n_0 ;
  wire \boardReg[175]_i_1_n_0 ;
  wire \boardReg[176]_i_1_n_0 ;
  wire \boardReg[177]_i_1_n_0 ;
  wire \boardReg[178]_i_1_n_0 ;
  wire \boardReg[179]_i_1_n_0 ;
  wire \boardReg[17]_i_1_n_0 ;
  wire \boardReg[180]_i_1_n_0 ;
  wire \boardReg[181]_i_1_n_0 ;
  wire \boardReg[182]_i_1_n_0 ;
  wire \boardReg[183]_i_1_n_0 ;
  wire \boardReg[184]_i_1_n_0 ;
  wire \boardReg[185]_i_1_n_0 ;
  wire \boardReg[186]_i_1_n_0 ;
  wire \boardReg[187]_i_1_n_0 ;
  wire \boardReg[188]_i_1_n_0 ;
  wire \boardReg[189]_i_1_n_0 ;
  wire \boardReg[18]_i_1_n_0 ;
  wire \boardReg[190]_i_1_n_0 ;
  wire \boardReg[191]_i_1_n_0 ;
  wire \boardReg[192]_i_1_n_0 ;
  wire \boardReg[193]_i_1_n_0 ;
  wire \boardReg[194]_i_1_n_0 ;
  wire \boardReg[195]_i_1_n_0 ;
  wire \boardReg[196]_i_1_n_0 ;
  wire \boardReg[197]_i_1_n_0 ;
  wire \boardReg[198]_i_1_n_0 ;
  wire \boardReg[199]_i_1_n_0 ;
  wire \boardReg[19]_i_1_n_0 ;
  wire \boardReg[1]_i_1_n_0 ;
  wire \boardReg[200]_i_1_n_0 ;
  wire \boardReg[201]_i_1_n_0 ;
  wire \boardReg[202]_i_1_n_0 ;
  wire \boardReg[203]_i_1_n_0 ;
  wire \boardReg[204]_i_1_n_0 ;
  wire \boardReg[205]_i_1_n_0 ;
  wire \boardReg[206]_i_1_n_0 ;
  wire \boardReg[207]_i_1_n_0 ;
  wire \boardReg[208]_i_1_n_0 ;
  wire \boardReg[209]_i_1_n_0 ;
  wire \boardReg[20]_i_1_n_0 ;
  wire \boardReg[210]_i_1_n_0 ;
  wire \boardReg[211]_i_1_n_0 ;
  wire \boardReg[212]_i_1_n_0 ;
  wire \boardReg[213]_i_1_n_0 ;
  wire \boardReg[214]_i_1_n_0 ;
  wire \boardReg[215]_i_1_n_0 ;
  wire \boardReg[215]_i_2_n_0 ;
  wire \boardReg[216]_i_1_n_0 ;
  wire \boardReg[217]_i_1_n_0 ;
  wire \boardReg[218]_i_1_n_0 ;
  wire \boardReg[219]_i_2_n_0 ;
  wire \boardReg[219]_i_3_n_0 ;
  wire \boardReg[219]_i_4_n_0 ;
  wire \boardReg[21]_i_1_n_0 ;
  wire \boardReg[22]_i_1_n_0 ;
  wire \boardReg[23]_i_1_n_0 ;
  wire \boardReg[24]_i_1_n_0 ;
  wire \boardReg[25]_i_1_n_0 ;
  wire \boardReg[26]_i_1_n_0 ;
  wire \boardReg[27]_i_1_n_0 ;
  wire \boardReg[28]_i_1_n_0 ;
  wire \boardReg[29]_i_1_n_0 ;
  wire \boardReg[2]_i_1_n_0 ;
  wire \boardReg[30]_i_1_n_0 ;
  wire \boardReg[31]_i_1_n_0 ;
  wire \boardReg[32]_i_1_n_0 ;
  wire \boardReg[33]_i_1_n_0 ;
  wire \boardReg[34]_i_1_n_0 ;
  wire \boardReg[35]_i_1_n_0 ;
  wire \boardReg[36]_i_1_n_0 ;
  wire \boardReg[37]_i_1_n_0 ;
  wire \boardReg[38]_i_1_n_0 ;
  wire \boardReg[39]_i_1_n_0 ;
  wire \boardReg[3]_i_1_n_0 ;
  wire \boardReg[40]_i_1_n_0 ;
  wire \boardReg[41]_i_1_n_0 ;
  wire \boardReg[42]_i_1_n_0 ;
  wire \boardReg[43]_i_1_n_0 ;
  wire \boardReg[44]_i_1_n_0 ;
  wire \boardReg[45]_i_1_n_0 ;
  wire \boardReg[46]_i_1_n_0 ;
  wire \boardReg[47]_i_1_n_0 ;
  wire \boardReg[48]_i_1_n_0 ;
  wire \boardReg[49]_i_1_n_0 ;
  wire \boardReg[4]_i_1_n_0 ;
  wire \boardReg[50]_i_1_n_0 ;
  wire \boardReg[51]_i_1_n_0 ;
  wire \boardReg[52]_i_1_n_0 ;
  wire \boardReg[53]_i_1_n_0 ;
  wire \boardReg[54]_i_1_n_0 ;
  wire \boardReg[55]_i_1_n_0 ;
  wire \boardReg[56]_i_1_n_0 ;
  wire \boardReg[57]_i_1_n_0 ;
  wire \boardReg[58]_i_1_n_0 ;
  wire \boardReg[59]_i_1_n_0 ;
  wire \boardReg[5]_i_1_n_0 ;
  wire \boardReg[60]_i_1_n_0 ;
  wire \boardReg[61]_i_1_n_0 ;
  wire \boardReg[62]_i_1_n_0 ;
  wire \boardReg[63]_i_1_n_0 ;
  wire \boardReg[64]_i_1_n_0 ;
  wire \boardReg[65]_i_1_n_0 ;
  wire \boardReg[66]_i_1_n_0 ;
  wire \boardReg[67]_i_1_n_0 ;
  wire \boardReg[68]_i_1_n_0 ;
  wire \boardReg[69]_i_1_n_0 ;
  wire \boardReg[6]_i_1_n_0 ;
  wire \boardReg[70]_i_1_n_0 ;
  wire \boardReg[71]_i_1_n_0 ;
  wire \boardReg[72]_i_1_n_0 ;
  wire \boardReg[73]_i_1_n_0 ;
  wire \boardReg[74]_i_1_n_0 ;
  wire \boardReg[75]_i_1_n_0 ;
  wire \boardReg[76]_i_1_n_0 ;
  wire \boardReg[77]_i_1_n_0 ;
  wire \boardReg[78]_i_1_n_0 ;
  wire \boardReg[79]_i_1_n_0 ;
  wire \boardReg[7]_i_1_n_0 ;
  wire \boardReg[80]_i_1_n_0 ;
  wire \boardReg[81]_i_1_n_0 ;
  wire \boardReg[82]_i_1_n_0 ;
  wire \boardReg[83]_i_1_n_0 ;
  wire \boardReg[84]_i_1_n_0 ;
  wire \boardReg[85]_i_1_n_0 ;
  wire \boardReg[86]_i_1_n_0 ;
  wire \boardReg[87]_i_1_n_0 ;
  wire \boardReg[88]_i_1_n_0 ;
  wire \boardReg[89]_i_1_n_0 ;
  wire \boardReg[8]_i_1_n_0 ;
  wire \boardReg[90]_i_1_n_0 ;
  wire \boardReg[91]_i_1_n_0 ;
  wire \boardReg[92]_i_1_n_0 ;
  wire \boardReg[93]_i_1_n_0 ;
  wire \boardReg[94]_i_1_n_0 ;
  wire \boardReg[95]_i_1_n_0 ;
  wire \boardReg[96]_i_1_n_0 ;
  wire \boardReg[97]_i_1_n_0 ;
  wire \boardReg[98]_i_1_n_0 ;
  wire \boardReg[99]_i_1_n_0 ;
  wire \boardReg[9]_i_1_n_0 ;
  wire [219:0]board_out;
  wire checkDownReg;
  wire checkDownReg_reg_n_0;
  wire checkHitReg_i_106_n_0;
  wire checkHitReg_i_107_n_0;
  wire checkHitReg_i_108_n_0;
  wire checkHitReg_i_109_n_0;
  wire checkHitReg_i_110_n_0;
  wire checkHitReg_i_111_n_0;
  wire checkHitReg_i_112_n_0;
  wire checkHitReg_i_113_n_0;
  wire checkHitReg_i_12_n_0;
  wire checkHitReg_i_130_n_0;
  wire checkHitReg_i_131_n_0;
  wire checkHitReg_i_132_n_0;
  wire checkHitReg_i_133_n_0;
  wire checkHitReg_i_134_n_0;
  wire checkHitReg_i_135_n_0;
  wire checkHitReg_i_136_n_0;
  wire checkHitReg_i_137_n_0;
  wire checkHitReg_i_138_n_0;
  wire checkHitReg_i_139_n_0;
  wire checkHitReg_i_13_n_0;
  wire checkHitReg_i_140_n_0;
  wire checkHitReg_i_141_n_0;
  wire checkHitReg_i_142_n_0;
  wire checkHitReg_i_143_n_0;
  wire checkHitReg_i_14_n_0;
  wire checkHitReg_i_15_n_0;
  wire checkHitReg_i_176_n_0;
  wire checkHitReg_i_177_n_0;
  wire checkHitReg_i_178_n_0;
  wire checkHitReg_i_179_n_0;
  wire checkHitReg_i_17_n_0;
  wire checkHitReg_i_180_n_0;
  wire checkHitReg_i_181_n_0;
  wire checkHitReg_i_182_n_0;
  wire checkHitReg_i_183_n_0;
  wire checkHitReg_i_184_n_0;
  wire checkHitReg_i_185_n_0;
  wire checkHitReg_i_186_n_0;
  wire checkHitReg_i_187_n_0;
  wire checkHitReg_i_188_n_0;
  wire checkHitReg_i_189_n_0;
  wire checkHitReg_i_190_n_0;
  wire checkHitReg_i_191_n_0;
  wire checkHitReg_i_192_n_0;
  wire checkHitReg_i_193_n_0;
  wire checkHitReg_i_194_n_0;
  wire checkHitReg_i_195_n_0;
  wire checkHitReg_i_196_n_0;
  wire checkHitReg_i_197_n_0;
  wire checkHitReg_i_198_n_0;
  wire checkHitReg_i_199_n_0;
  wire checkHitReg_i_1_n_0;
  wire checkHitReg_i_200_n_0;
  wire checkHitReg_i_201_n_0;
  wire checkHitReg_i_202_n_0;
  wire checkHitReg_i_203_n_0;
  wire checkHitReg_i_204_n_0;
  wire checkHitReg_i_205_n_0;
  wire checkHitReg_i_206_n_0;
  wire checkHitReg_i_207_n_0;
  wire checkHitReg_i_208_n_0;
  wire checkHitReg_i_209_n_0;
  wire checkHitReg_i_210_n_0;
  wire checkHitReg_i_211_n_0;
  wire checkHitReg_i_212_n_0;
  wire checkHitReg_i_213_n_0;
  wire checkHitReg_i_214_n_0;
  wire checkHitReg_i_215_n_0;
  wire checkHitReg_i_216_n_0;
  wire checkHitReg_i_217_n_0;
  wire checkHitReg_i_218_n_0;
  wire checkHitReg_i_219_n_0;
  wire checkHitReg_i_220_n_0;
  wire checkHitReg_i_221_n_0;
  wire checkHitReg_i_222_n_0;
  wire checkHitReg_i_223_n_0;
  wire checkHitReg_i_224_n_0;
  wire checkHitReg_i_225_n_0;
  wire checkHitReg_i_226_n_0;
  wire checkHitReg_i_227_n_0;
  wire checkHitReg_i_228_n_0;
  wire checkHitReg_i_229_n_0;
  wire checkHitReg_i_230_n_0;
  wire checkHitReg_i_231_n_0;
  wire checkHitReg_i_232_n_0;
  wire checkHitReg_i_233_n_0;
  wire checkHitReg_i_234_n_0;
  wire checkHitReg_i_235_n_0;
  wire checkHitReg_i_236_n_0;
  wire checkHitReg_i_237_n_0;
  wire checkHitReg_i_238_n_0;
  wire checkHitReg_i_239_n_0;
  wire checkHitReg_i_23_n_0;
  wire checkHitReg_i_240_n_0;
  wire checkHitReg_i_241_n_0;
  wire checkHitReg_i_242_n_0;
  wire checkHitReg_i_243_n_0;
  wire checkHitReg_i_244_n_0;
  wire checkHitReg_i_245_n_0;
  wire checkHitReg_i_246_n_0;
  wire checkHitReg_i_247_n_0;
  wire checkHitReg_i_248_n_0;
  wire checkHitReg_i_249_n_0;
  wire checkHitReg_i_24_n_0;
  wire checkHitReg_i_250_n_0;
  wire checkHitReg_i_251_n_0;
  wire checkHitReg_i_252_n_0;
  wire checkHitReg_i_253_n_0;
  wire checkHitReg_i_254_n_0;
  wire checkHitReg_i_255_n_0;
  wire checkHitReg_i_256_n_0;
  wire checkHitReg_i_257_n_0;
  wire checkHitReg_i_258_n_0;
  wire checkHitReg_i_259_n_0;
  wire checkHitReg_i_25_n_0;
  wire checkHitReg_i_260_n_0;
  wire checkHitReg_i_261_n_0;
  wire checkHitReg_i_262_n_0;
  wire checkHitReg_i_263_n_0;
  wire checkHitReg_i_264_n_0;
  wire checkHitReg_i_265_n_0;
  wire checkHitReg_i_266_n_0;
  wire checkHitReg_i_267_n_0;
  wire checkHitReg_i_268_n_0;
  wire checkHitReg_i_269_n_0;
  wire checkHitReg_i_270_n_0;
  wire checkHitReg_i_271_n_0;
  wire checkHitReg_i_272_n_0;
  wire checkHitReg_i_273_n_0;
  wire checkHitReg_i_274_n_0;
  wire checkHitReg_i_275_n_0;
  wire checkHitReg_i_276_n_0;
  wire checkHitReg_i_277_n_0;
  wire checkHitReg_i_278_n_0;
  wire checkHitReg_i_28_n_0;
  wire checkHitReg_i_29_n_0;
  wire checkHitReg_i_2_n_0;
  wire checkHitReg_i_30_n_0;
  wire checkHitReg_i_32_n_0;
  wire checkHitReg_i_33_n_0;
  wire checkHitReg_i_34_n_0;
  wire checkHitReg_i_35_n_0;
  wire checkHitReg_i_36_n_0;
  wire checkHitReg_i_37_n_0;
  wire checkHitReg_i_38_n_0;
  wire checkHitReg_i_39_n_0;
  wire checkHitReg_i_3_n_0;
  wire checkHitReg_i_40_n_0;
  wire checkHitReg_i_41_n_0;
  wire checkHitReg_i_42_n_0;
  wire checkHitReg_i_43_n_0;
  wire checkHitReg_i_45_n_0;
  wire checkHitReg_i_46_n_0;
  wire checkHitReg_i_47_n_0;
  wire checkHitReg_i_48_n_0;
  wire checkHitReg_i_49_n_0;
  wire checkHitReg_i_4_n_0;
  wire checkHitReg_i_50_n_0;
  wire checkHitReg_i_51_n_0;
  wire checkHitReg_i_55_n_0;
  wire checkHitReg_i_56_n_0;
  wire checkHitReg_i_57_n_0;
  wire checkHitReg_i_59_n_0;
  wire checkHitReg_i_5_n_0;
  wire checkHitReg_i_60_n_0;
  wire checkHitReg_i_61_n_0;
  wire checkHitReg_i_62_n_0;
  wire checkHitReg_i_64_n_0;
  wire checkHitReg_i_65_n_0;
  wire checkHitReg_i_66_n_0;
  wire checkHitReg_i_67_n_0;
  wire checkHitReg_i_68_n_0;
  wire checkHitReg_i_69_n_0;
  wire checkHitReg_i_6_n_0;
  wire checkHitReg_i_70_n_0;
  wire checkHitReg_i_71_n_0;
  wire checkHitReg_i_7_n_0;
  wire checkHitReg_i_88_n_0;
  wire checkHitReg_reg_i_100_n_0;
  wire checkHitReg_reg_i_101_n_0;
  wire checkHitReg_reg_i_102_n_0;
  wire checkHitReg_reg_i_103_n_0;
  wire checkHitReg_reg_i_104_n_0;
  wire checkHitReg_reg_i_105_n_0;
  wire checkHitReg_reg_i_105_n_1;
  wire checkHitReg_reg_i_105_n_2;
  wire checkHitReg_reg_i_105_n_3;
  wire checkHitReg_reg_i_10_n_0;
  wire checkHitReg_reg_i_114_n_0;
  wire checkHitReg_reg_i_115_n_0;
  wire checkHitReg_reg_i_116_n_0;
  wire checkHitReg_reg_i_117_n_0;
  wire checkHitReg_reg_i_118_n_0;
  wire checkHitReg_reg_i_119_n_0;
  wire checkHitReg_reg_i_11_n_0;
  wire checkHitReg_reg_i_120_n_0;
  wire checkHitReg_reg_i_121_n_0;
  wire checkHitReg_reg_i_122_n_0;
  wire checkHitReg_reg_i_123_n_0;
  wire checkHitReg_reg_i_124_n_0;
  wire checkHitReg_reg_i_125_n_0;
  wire checkHitReg_reg_i_126_n_0;
  wire checkHitReg_reg_i_127_n_0;
  wire checkHitReg_reg_i_128_n_0;
  wire checkHitReg_reg_i_129_n_0;
  wire checkHitReg_reg_i_144_n_0;
  wire checkHitReg_reg_i_145_n_0;
  wire checkHitReg_reg_i_146_n_0;
  wire checkHitReg_reg_i_147_n_0;
  wire checkHitReg_reg_i_148_n_0;
  wire checkHitReg_reg_i_149_n_0;
  wire checkHitReg_reg_i_150_n_0;
  wire checkHitReg_reg_i_151_n_0;
  wire checkHitReg_reg_i_152_n_0;
  wire checkHitReg_reg_i_153_n_0;
  wire checkHitReg_reg_i_154_n_0;
  wire checkHitReg_reg_i_155_n_0;
  wire checkHitReg_reg_i_156_n_0;
  wire checkHitReg_reg_i_157_n_0;
  wire checkHitReg_reg_i_158_n_0;
  wire checkHitReg_reg_i_159_n_0;
  wire checkHitReg_reg_i_160_n_0;
  wire checkHitReg_reg_i_161_n_0;
  wire checkHitReg_reg_i_162_n_0;
  wire checkHitReg_reg_i_163_n_0;
  wire checkHitReg_reg_i_164_n_0;
  wire checkHitReg_reg_i_165_n_0;
  wire checkHitReg_reg_i_166_n_0;
  wire checkHitReg_reg_i_167_n_0;
  wire checkHitReg_reg_i_168_n_0;
  wire checkHitReg_reg_i_169_n_0;
  wire checkHitReg_reg_i_16_n_1;
  wire checkHitReg_reg_i_16_n_2;
  wire checkHitReg_reg_i_16_n_3;
  wire checkHitReg_reg_i_170_n_0;
  wire checkHitReg_reg_i_171_n_0;
  wire checkHitReg_reg_i_172_n_0;
  wire checkHitReg_reg_i_173_n_0;
  wire checkHitReg_reg_i_174_n_0;
  wire checkHitReg_reg_i_175_n_0;
  wire checkHitReg_reg_i_18_n_0;
  wire checkHitReg_reg_i_19_n_0;
  wire checkHitReg_reg_i_20_n_0;
  wire checkHitReg_reg_i_20_n_1;
  wire checkHitReg_reg_i_20_n_2;
  wire checkHitReg_reg_i_20_n_3;
  wire checkHitReg_reg_i_20_n_4;
  wire checkHitReg_reg_i_20_n_5;
  wire checkHitReg_reg_i_20_n_6;
  wire checkHitReg_reg_i_20_n_7;
  wire checkHitReg_reg_i_21_n_3;
  wire checkHitReg_reg_i_22_n_0;
  wire checkHitReg_reg_i_22_n_1;
  wire checkHitReg_reg_i_22_n_2;
  wire checkHitReg_reg_i_22_n_3;
  wire checkHitReg_reg_i_26_n_0;
  wire checkHitReg_reg_i_27_n_0;
  wire checkHitReg_reg_i_31_n_0;
  wire checkHitReg_reg_i_31_n_1;
  wire checkHitReg_reg_i_31_n_2;
  wire checkHitReg_reg_i_31_n_3;
  wire checkHitReg_reg_i_63_n_0;
  wire checkHitReg_reg_i_63_n_1;
  wire checkHitReg_reg_i_63_n_2;
  wire checkHitReg_reg_i_63_n_3;
  wire checkHitReg_reg_i_72_n_0;
  wire checkHitReg_reg_i_73_n_0;
  wire checkHitReg_reg_i_74_n_0;
  wire checkHitReg_reg_i_75_n_0;
  wire checkHitReg_reg_i_76_n_0;
  wire checkHitReg_reg_i_77_n_0;
  wire checkHitReg_reg_i_78_n_0;
  wire checkHitReg_reg_i_79_n_0;
  wire checkHitReg_reg_i_80_n_0;
  wire checkHitReg_reg_i_81_n_0;
  wire checkHitReg_reg_i_82_n_0;
  wire checkHitReg_reg_i_83_n_0;
  wire checkHitReg_reg_i_84_n_0;
  wire checkHitReg_reg_i_85_n_0;
  wire checkHitReg_reg_i_86_n_0;
  wire checkHitReg_reg_i_89_n_0;
  wire checkHitReg_reg_i_8_n_0;
  wire checkHitReg_reg_i_90_n_0;
  wire checkHitReg_reg_i_91_n_0;
  wire checkHitReg_reg_i_92_n_0;
  wire checkHitReg_reg_i_93_n_0;
  wire checkHitReg_reg_i_94_n_0;
  wire checkHitReg_reg_i_95_n_0;
  wire checkHitReg_reg_i_96_n_0;
  wire checkHitReg_reg_i_97_n_0;
  wire checkHitReg_reg_i_98_n_0;
  wire checkHitReg_reg_i_99_n_0;
  wire checkHitReg_reg_i_9_n_2;
  wire checkHitReg_reg_i_9_n_3;
  wire checkHitReg_reg_i_9_n_5;
  wire checkHitReg_reg_i_9_n_6;
  wire checkHitReg_reg_i_9_n_7;
  wire checkHitReg_reg_n_0;
  wire [0:0]checkIndexReg;
  wire \checkIndexReg[0]_i_1_n_0 ;
  wire \checkIndexReg[1]_i_1_n_0 ;
  wire \checkIndexReg[2]_i_1_n_0 ;
  wire \checkIndexReg[3]_i_2_n_0 ;
  wire \checkIndexReg[3]_i_3_n_0 ;
  wire \checkIndexReg[3]_i_4_n_0 ;
  wire \checkIndexReg_reg_n_0_[0] ;
  wire \checkIndexReg_reg_n_0_[1] ;
  wire \checkIndexReg_reg_n_0_[2] ;
  wire \checkIndexReg_reg_n_0_[3] ;
  wire [2:0]checkKindReg;
  wire \checkKindReg[0]_i_2_n_0 ;
  wire \checkKindReg[1]_i_2_n_0 ;
  wire \checkKindReg[2]_i_2_n_0 ;
  wire \checkKindReg_reg_n_0_[0] ;
  wire \checkKindReg_reg_n_0_[1] ;
  wire \checkKindReg_reg_n_0_[2] ;
  wire checkLockReg_i_1_n_0;
  wire checkLockReg_reg_n_0;
  wire [0:0]checkModeReg;
  wire \checkModeReg[0]_i_1_n_0 ;
  wire \checkModeReg[0]_i_2_n_0 ;
  wire \checkModeReg[0]_i_3_n_0 ;
  wire \checkModeReg[1]_i_1_n_0 ;
  wire \checkModeReg[2]_i_2_n_0 ;
  wire \checkModeReg[2]_i_3_n_0 ;
  wire \checkModeReg[2]_i_4_n_0 ;
  wire \checkModeReg_reg_n_0_[0] ;
  wire \checkModeReg_reg_n_0_[1] ;
  wire \checkModeReg_reg_n_0_[2] ;
  wire [1:0]checkRotationReg;
  wire \checkRotationReg[1]_i_2_n_0 ;
  wire \checkRotationReg_reg_n_0_[0] ;
  wire \checkRotationReg_reg_n_0_[1] ;
  wire checkSoftReg;
  wire checkSoftReg_reg_n_0;
  wire \checkXReg[0]_i_1_n_0 ;
  wire \checkXReg[0]_i_2_n_0 ;
  wire \checkXReg[0]_i_3_n_0 ;
  wire \checkXReg[0]_i_4_n_0 ;
  wire \checkXReg[1]_i_1_n_0 ;
  wire \checkXReg[1]_i_2_n_0 ;
  wire \checkXReg[1]_i_3_n_0 ;
  wire \checkXReg[1]_i_4_n_0 ;
  wire \checkXReg[2]_i_1_n_0 ;
  wire \checkXReg[2]_i_3_n_0 ;
  wire \checkXReg[2]_i_4_n_0 ;
  wire \checkXReg[3]_i_1_n_0 ;
  wire \checkXReg[3]_i_3_n_0 ;
  wire \checkXReg[3]_i_4_n_0 ;
  wire \checkXReg[3]_i_5_n_0 ;
  wire \checkXReg[3]_i_6_n_0 ;
  wire \checkXReg[4]_i_10_n_0 ;
  wire \checkXReg[4]_i_11_n_0 ;
  wire \checkXReg[4]_i_12_n_0 ;
  wire \checkXReg[4]_i_13_n_0 ;
  wire \checkXReg[4]_i_14_n_0 ;
  wire \checkXReg[4]_i_16_n_0 ;
  wire \checkXReg[4]_i_17_n_0 ;
  wire \checkXReg[4]_i_18_n_0 ;
  wire \checkXReg[4]_i_19_n_0 ;
  wire \checkXReg[4]_i_1_n_0 ;
  wire \checkXReg[4]_i_20_n_0 ;
  wire \checkXReg[4]_i_21_n_0 ;
  wire \checkXReg[4]_i_22_n_0 ;
  wire \checkXReg[4]_i_23_n_0 ;
  wire \checkXReg[4]_i_24_n_0 ;
  wire \checkXReg[4]_i_25_n_0 ;
  wire \checkXReg[4]_i_26_n_0 ;
  wire \checkXReg[4]_i_27_n_0 ;
  wire \checkXReg[4]_i_28_n_0 ;
  wire \checkXReg[4]_i_29_n_0 ;
  wire \checkXReg[4]_i_2_n_0 ;
  wire \checkXReg[4]_i_30_n_0 ;
  wire \checkXReg[4]_i_31_n_0 ;
  wire \checkXReg[4]_i_32_n_0 ;
  wire \checkXReg[4]_i_3_n_0 ;
  wire \checkXReg[4]_i_4_n_0 ;
  wire \checkXReg[4]_i_6_n_0 ;
  wire \checkXReg[4]_i_7_n_0 ;
  wire \checkXReg[4]_i_8_n_0 ;
  wire \checkXReg_reg[2]_i_2_n_0 ;
  wire \checkXReg_reg[3]_i_2_n_0 ;
  wire \checkXReg_reg[4]_i_15_n_0 ;
  wire \checkXReg_reg[4]_i_15_n_1 ;
  wire \checkXReg_reg[4]_i_15_n_2 ;
  wire \checkXReg_reg[4]_i_15_n_3 ;
  wire \checkXReg_reg[4]_i_5_n_3 ;
  wire \checkXReg_reg[4]_i_9_n_0 ;
  wire \checkXReg_reg[4]_i_9_n_1 ;
  wire \checkXReg_reg[4]_i_9_n_2 ;
  wire \checkXReg_reg[4]_i_9_n_3 ;
  wire \checkXReg_reg_n_0_[0] ;
  wire \checkXReg_reg_n_0_[1] ;
  wire \checkXReg_reg_n_0_[2] ;
  wire \checkXReg_reg_n_0_[3] ;
  wire \checkXReg_reg_n_0_[4] ;
  wire [0:0]checkYReg;
  wire \checkYReg[0]_i_1_n_0 ;
  wire \checkYReg[0]_i_2_n_0 ;
  wire \checkYReg[1]_i_1_n_0 ;
  wire \checkYReg[1]_i_2_n_0 ;
  wire \checkYReg[2]_i_1_n_0 ;
  wire \checkYReg[2]_i_2_n_0 ;
  wire \checkYReg[2]_i_3_n_0 ;
  wire \checkYReg[3]_i_1_n_0 ;
  wire \checkYReg[3]_i_2_n_0 ;
  wire \checkYReg[4]_i_2_n_0 ;
  wire \checkYReg[4]_i_3_n_0 ;
  wire \checkYReg[4]_i_4_n_0 ;
  wire \checkYReg[4]_i_5_n_0 ;
  wire \checkYReg[4]_i_6_n_0 ;
  wire \checkYReg[4]_i_7_n_0 ;
  wire \checkYReg_reg_n_0_[0] ;
  wire \checkYReg_reg_n_0_[1] ;
  wire \checkYReg_reg_n_0_[2] ;
  wire \checkYReg_reg_n_0_[3] ;
  wire \checkYReg_reg_n_0_[4] ;
  wire clamp_piece_x1;
  wire [219:0]clearBoardReg;
  wire \clearBoardReg[109]_i_1_n_0 ;
  wire \clearBoardReg[119]_i_1_n_0 ;
  wire \clearBoardReg[119]_i_2_n_0 ;
  wire \clearBoardReg[129]_i_1_n_0 ;
  wire \clearBoardReg[139]_i_1_n_0 ;
  wire \clearBoardReg[139]_i_2_n_0 ;
  wire \clearBoardReg[139]_i_3_n_0 ;
  wire \clearBoardReg[149]_i_1_n_0 ;
  wire \clearBoardReg[149]_i_2_n_0 ;
  wire \clearBoardReg[159]_i_1_n_0 ;
  wire \clearBoardReg[159]_i_2_n_0 ;
  wire \clearBoardReg[159]_i_3_n_0 ;
  wire \clearBoardReg[169]_i_1_n_0 ;
  wire \clearBoardReg[179]_i_1_n_0 ;
  wire \clearBoardReg[179]_i_2_n_0 ;
  wire \clearBoardReg[189]_i_1_n_0 ;
  wire \clearBoardReg[189]_i_2_n_0 ;
  wire \clearBoardReg[189]_i_3_n_0 ;
  wire \clearBoardReg[199]_i_1_n_0 ;
  wire \clearBoardReg[199]_i_2_n_0 ;
  wire \clearBoardReg[19]_i_1_n_0 ;
  wire \clearBoardReg[209]_i_1_n_0 ;
  wire \clearBoardReg[209]_i_2_n_0 ;
  wire \clearBoardReg[210]_i_10_n_0 ;
  wire \clearBoardReg[210]_i_11_n_0 ;
  wire \clearBoardReg[210]_i_12_n_0 ;
  wire \clearBoardReg[210]_i_13_n_0 ;
  wire \clearBoardReg[210]_i_14_n_0 ;
  wire \clearBoardReg[210]_i_15_n_0 ;
  wire \clearBoardReg[210]_i_1_n_0 ;
  wire \clearBoardReg[210]_i_2_n_0 ;
  wire \clearBoardReg[210]_i_3_n_0 ;
  wire \clearBoardReg[210]_i_7_n_0 ;
  wire \clearBoardReg[210]_i_8_n_0 ;
  wire \clearBoardReg[210]_i_9_n_0 ;
  wire \clearBoardReg[211]_i_10_n_0 ;
  wire \clearBoardReg[211]_i_11_n_0 ;
  wire \clearBoardReg[211]_i_12_n_0 ;
  wire \clearBoardReg[211]_i_13_n_0 ;
  wire \clearBoardReg[211]_i_14_n_0 ;
  wire \clearBoardReg[211]_i_15_n_0 ;
  wire \clearBoardReg[211]_i_1_n_0 ;
  wire \clearBoardReg[211]_i_2_n_0 ;
  wire \clearBoardReg[211]_i_3_n_0 ;
  wire \clearBoardReg[211]_i_7_n_0 ;
  wire \clearBoardReg[211]_i_8_n_0 ;
  wire \clearBoardReg[211]_i_9_n_0 ;
  wire \clearBoardReg[212]_i_10_n_0 ;
  wire \clearBoardReg[212]_i_11_n_0 ;
  wire \clearBoardReg[212]_i_12_n_0 ;
  wire \clearBoardReg[212]_i_13_n_0 ;
  wire \clearBoardReg[212]_i_1_n_0 ;
  wire \clearBoardReg[212]_i_2_n_0 ;
  wire \clearBoardReg[212]_i_3_n_0 ;
  wire \clearBoardReg[212]_i_4_n_0 ;
  wire \clearBoardReg[212]_i_5_n_0 ;
  wire \clearBoardReg[212]_i_6_n_0 ;
  wire \clearBoardReg[212]_i_7_n_0 ;
  wire \clearBoardReg[212]_i_8_n_0 ;
  wire \clearBoardReg[212]_i_9_n_0 ;
  wire \clearBoardReg[213]_i_10_n_0 ;
  wire \clearBoardReg[213]_i_11_n_0 ;
  wire \clearBoardReg[213]_i_1_n_0 ;
  wire \clearBoardReg[213]_i_2_n_0 ;
  wire \clearBoardReg[213]_i_3_n_0 ;
  wire \clearBoardReg[213]_i_4_n_0 ;
  wire \clearBoardReg[213]_i_5_n_0 ;
  wire \clearBoardReg[213]_i_6_n_0 ;
  wire \clearBoardReg[213]_i_7_n_0 ;
  wire \clearBoardReg[213]_i_8_n_0 ;
  wire \clearBoardReg[213]_i_9_n_0 ;
  wire \clearBoardReg[214]_i_10_n_0 ;
  wire \clearBoardReg[214]_i_11_n_0 ;
  wire \clearBoardReg[214]_i_12_n_0 ;
  wire \clearBoardReg[214]_i_13_n_0 ;
  wire \clearBoardReg[214]_i_1_n_0 ;
  wire \clearBoardReg[214]_i_3_n_0 ;
  wire \clearBoardReg[214]_i_4_n_0 ;
  wire \clearBoardReg[214]_i_5_n_0 ;
  wire \clearBoardReg[214]_i_6_n_0 ;
  wire \clearBoardReg[214]_i_7_n_0 ;
  wire \clearBoardReg[214]_i_8_n_0 ;
  wire \clearBoardReg[214]_i_9_n_0 ;
  wire \clearBoardReg[215]_i_10_n_0 ;
  wire \clearBoardReg[215]_i_11_n_0 ;
  wire \clearBoardReg[215]_i_12_n_0 ;
  wire \clearBoardReg[215]_i_13_n_0 ;
  wire \clearBoardReg[215]_i_14_n_0 ;
  wire \clearBoardReg[215]_i_15_n_0 ;
  wire \clearBoardReg[215]_i_1_n_0 ;
  wire \clearBoardReg[215]_i_2_n_0 ;
  wire \clearBoardReg[215]_i_3_n_0 ;
  wire \clearBoardReg[215]_i_7_n_0 ;
  wire \clearBoardReg[215]_i_8_n_0 ;
  wire \clearBoardReg[215]_i_9_n_0 ;
  wire \clearBoardReg[216]_i_10_n_0 ;
  wire \clearBoardReg[216]_i_11_n_0 ;
  wire \clearBoardReg[216]_i_12_n_0 ;
  wire \clearBoardReg[216]_i_13_n_0 ;
  wire \clearBoardReg[216]_i_14_n_0 ;
  wire \clearBoardReg[216]_i_1_n_0 ;
  wire \clearBoardReg[216]_i_2_n_0 ;
  wire \clearBoardReg[216]_i_7_n_0 ;
  wire \clearBoardReg[216]_i_8_n_0 ;
  wire \clearBoardReg[216]_i_9_n_0 ;
  wire \clearBoardReg[217]_i_10_n_0 ;
  wire \clearBoardReg[217]_i_11_n_0 ;
  wire \clearBoardReg[217]_i_12_n_0 ;
  wire \clearBoardReg[217]_i_1_n_0 ;
  wire \clearBoardReg[217]_i_3_n_0 ;
  wire \clearBoardReg[217]_i_4_n_0 ;
  wire \clearBoardReg[217]_i_5_n_0 ;
  wire \clearBoardReg[217]_i_6_n_0 ;
  wire \clearBoardReg[217]_i_7_n_0 ;
  wire \clearBoardReg[217]_i_8_n_0 ;
  wire \clearBoardReg[217]_i_9_n_0 ;
  wire \clearBoardReg[218]_i_10_n_0 ;
  wire \clearBoardReg[218]_i_11_n_0 ;
  wire \clearBoardReg[218]_i_12_n_0 ;
  wire \clearBoardReg[218]_i_13_n_0 ;
  wire \clearBoardReg[218]_i_1_n_0 ;
  wire \clearBoardReg[218]_i_2_n_0 ;
  wire \clearBoardReg[218]_i_6_n_0 ;
  wire \clearBoardReg[218]_i_7_n_0 ;
  wire \clearBoardReg[218]_i_8_n_0 ;
  wire \clearBoardReg[218]_i_9_n_0 ;
  wire \clearBoardReg[219]_i_11_n_0 ;
  wire \clearBoardReg[219]_i_14_n_0 ;
  wire \clearBoardReg[219]_i_15_n_0 ;
  wire \clearBoardReg[219]_i_16_n_0 ;
  wire \clearBoardReg[219]_i_17_n_0 ;
  wire \clearBoardReg[219]_i_18_n_0 ;
  wire \clearBoardReg[219]_i_19_n_0 ;
  wire \clearBoardReg[219]_i_1_n_0 ;
  wire \clearBoardReg[219]_i_20_n_0 ;
  wire \clearBoardReg[219]_i_2_n_0 ;
  wire \clearBoardReg[219]_i_3_n_0 ;
  wire \clearBoardReg[219]_i_4_n_0 ;
  wire \clearBoardReg[219]_i_5_n_0 ;
  wire \clearBoardReg[219]_i_6_n_0 ;
  wire \clearBoardReg[219]_i_7_n_0 ;
  wire \clearBoardReg[219]_i_8_n_0 ;
  wire \clearBoardReg[219]_i_9_n_0 ;
  wire \clearBoardReg[29]_i_1_n_0 ;
  wire \clearBoardReg[39]_i_1_n_0 ;
  wire \clearBoardReg[49]_i_1_n_0 ;
  wire \clearBoardReg[59]_i_1_n_0 ;
  wire \clearBoardReg[69]_i_1_n_0 ;
  wire \clearBoardReg[79]_i_1_n_0 ;
  wire \clearBoardReg[89]_i_1_n_0 ;
  wire \clearBoardReg[89]_i_2_n_0 ;
  wire \clearBoardReg[99]_i_1_n_0 ;
  wire \clearBoardReg[9]_i_1_n_0 ;
  wire \clearBoardReg[9]_i_2_n_0 ;
  wire \clearBoardReg[9]_i_3_n_0 ;
  wire \clearBoardReg_reg[210]_i_4_n_0 ;
  wire \clearBoardReg_reg[210]_i_5_n_0 ;
  wire \clearBoardReg_reg[210]_i_6_n_0 ;
  wire \clearBoardReg_reg[211]_i_4_n_0 ;
  wire \clearBoardReg_reg[211]_i_5_n_0 ;
  wire \clearBoardReg_reg[211]_i_6_n_0 ;
  wire \clearBoardReg_reg[214]_i_2_n_0 ;
  wire \clearBoardReg_reg[215]_i_4_n_0 ;
  wire \clearBoardReg_reg[215]_i_5_n_0 ;
  wire \clearBoardReg_reg[215]_i_6_n_0 ;
  wire \clearBoardReg_reg[216]_i_3_n_0 ;
  wire \clearBoardReg_reg[216]_i_4_n_0 ;
  wire \clearBoardReg_reg[216]_i_5_n_0 ;
  wire \clearBoardReg_reg[216]_i_6_n_0 ;
  wire \clearBoardReg_reg[217]_i_2_n_0 ;
  wire \clearBoardReg_reg[218]_i_3_n_0 ;
  wire \clearBoardReg_reg[218]_i_4_n_0 ;
  wire \clearBoardReg_reg[218]_i_5_n_0 ;
  wire \clearBoardReg_reg[219]_i_10_n_0 ;
  wire \clearBoardReg_reg[219]_i_12_n_0 ;
  wire \clearBoardReg_reg[219]_i_13_n_0 ;
  wire [0:0]clearFlashCountReg;
  wire [25:1]clearFlashCountReg0;
  wire \clearFlashCountReg[0]_i_1_n_0 ;
  wire \clearFlashCountReg[10]_i_1_n_0 ;
  wire \clearFlashCountReg[11]_i_1_n_0 ;
  wire \clearFlashCountReg[12]_i_1_n_0 ;
  wire \clearFlashCountReg[13]_i_1_n_0 ;
  wire \clearFlashCountReg[14]_i_1_n_0 ;
  wire \clearFlashCountReg[15]_i_1_n_0 ;
  wire \clearFlashCountReg[16]_i_1_n_0 ;
  wire \clearFlashCountReg[17]_i_1_n_0 ;
  wire \clearFlashCountReg[18]_i_1_n_0 ;
  wire \clearFlashCountReg[19]_i_1_n_0 ;
  wire \clearFlashCountReg[1]_i_1_n_0 ;
  wire \clearFlashCountReg[20]_i_1_n_0 ;
  wire \clearFlashCountReg[21]_i_1_n_0 ;
  wire \clearFlashCountReg[22]_i_1_n_0 ;
  wire \clearFlashCountReg[23]_i_1_n_0 ;
  wire \clearFlashCountReg[24]_i_1_n_0 ;
  wire \clearFlashCountReg[25]_i_10_n_0 ;
  wire \clearFlashCountReg[25]_i_11_n_0 ;
  wire \clearFlashCountReg[25]_i_12_n_0 ;
  wire \clearFlashCountReg[25]_i_13_n_0 ;
  wire \clearFlashCountReg[25]_i_15_n_0 ;
  wire \clearFlashCountReg[25]_i_16_n_0 ;
  wire \clearFlashCountReg[25]_i_17_n_0 ;
  wire \clearFlashCountReg[25]_i_18_n_0 ;
  wire \clearFlashCountReg[25]_i_19_n_0 ;
  wire \clearFlashCountReg[25]_i_20_n_0 ;
  wire \clearFlashCountReg[25]_i_21_n_0 ;
  wire \clearFlashCountReg[25]_i_22_n_0 ;
  wire \clearFlashCountReg[25]_i_23_n_0 ;
  wire \clearFlashCountReg[25]_i_24_n_0 ;
  wire \clearFlashCountReg[25]_i_25_n_0 ;
  wire \clearFlashCountReg[25]_i_26_n_0 ;
  wire \clearFlashCountReg[25]_i_27_n_0 ;
  wire \clearFlashCountReg[25]_i_28_n_0 ;
  wire \clearFlashCountReg[25]_i_29_n_0 ;
  wire \clearFlashCountReg[25]_i_2_n_0 ;
  wire \clearFlashCountReg[25]_i_3_n_0 ;
  wire \clearFlashCountReg[25]_i_4_n_0 ;
  wire \clearFlashCountReg[25]_i_8_n_0 ;
  wire \clearFlashCountReg[25]_i_9_n_0 ;
  wire \clearFlashCountReg[2]_i_1_n_0 ;
  wire \clearFlashCountReg[3]_i_1_n_0 ;
  wire \clearFlashCountReg[4]_i_1_n_0 ;
  wire \clearFlashCountReg[5]_i_1_n_0 ;
  wire \clearFlashCountReg[6]_i_1_n_0 ;
  wire \clearFlashCountReg[7]_i_1_n_0 ;
  wire \clearFlashCountReg[8]_i_1_n_0 ;
  wire \clearFlashCountReg[9]_i_1_n_0 ;
  wire \clearFlashCountReg_reg[12]_i_2_n_0 ;
  wire \clearFlashCountReg_reg[12]_i_2_n_1 ;
  wire \clearFlashCountReg_reg[12]_i_2_n_2 ;
  wire \clearFlashCountReg_reg[12]_i_2_n_3 ;
  wire \clearFlashCountReg_reg[16]_i_2_n_0 ;
  wire \clearFlashCountReg_reg[16]_i_2_n_1 ;
  wire \clearFlashCountReg_reg[16]_i_2_n_2 ;
  wire \clearFlashCountReg_reg[16]_i_2_n_3 ;
  wire \clearFlashCountReg_reg[20]_i_2_n_0 ;
  wire \clearFlashCountReg_reg[20]_i_2_n_1 ;
  wire \clearFlashCountReg_reg[20]_i_2_n_2 ;
  wire \clearFlashCountReg_reg[20]_i_2_n_3 ;
  wire \clearFlashCountReg_reg[24]_i_2_n_0 ;
  wire \clearFlashCountReg_reg[24]_i_2_n_1 ;
  wire \clearFlashCountReg_reg[24]_i_2_n_2 ;
  wire \clearFlashCountReg_reg[24]_i_2_n_3 ;
  wire \clearFlashCountReg_reg[25]_i_14_n_0 ;
  wire \clearFlashCountReg_reg[25]_i_14_n_1 ;
  wire \clearFlashCountReg_reg[25]_i_14_n_2 ;
  wire \clearFlashCountReg_reg[25]_i_14_n_3 ;
  wire \clearFlashCountReg_reg[25]_i_5_n_2 ;
  wire \clearFlashCountReg_reg[25]_i_5_n_3 ;
  wire \clearFlashCountReg_reg[25]_i_7_n_0 ;
  wire \clearFlashCountReg_reg[25]_i_7_n_1 ;
  wire \clearFlashCountReg_reg[25]_i_7_n_2 ;
  wire \clearFlashCountReg_reg[25]_i_7_n_3 ;
  wire \clearFlashCountReg_reg[4]_i_2_n_0 ;
  wire \clearFlashCountReg_reg[4]_i_2_n_1 ;
  wire \clearFlashCountReg_reg[4]_i_2_n_2 ;
  wire \clearFlashCountReg_reg[4]_i_2_n_3 ;
  wire \clearFlashCountReg_reg[8]_i_2_n_0 ;
  wire \clearFlashCountReg_reg[8]_i_2_n_1 ;
  wire \clearFlashCountReg_reg[8]_i_2_n_2 ;
  wire \clearFlashCountReg_reg[8]_i_2_n_3 ;
  wire \clearFlashCountReg_reg_n_0_[0] ;
  wire \clearFlashCountReg_reg_n_0_[10] ;
  wire \clearFlashCountReg_reg_n_0_[11] ;
  wire \clearFlashCountReg_reg_n_0_[12] ;
  wire \clearFlashCountReg_reg_n_0_[13] ;
  wire \clearFlashCountReg_reg_n_0_[14] ;
  wire \clearFlashCountReg_reg_n_0_[15] ;
  wire \clearFlashCountReg_reg_n_0_[16] ;
  wire \clearFlashCountReg_reg_n_0_[17] ;
  wire \clearFlashCountReg_reg_n_0_[18] ;
  wire \clearFlashCountReg_reg_n_0_[19] ;
  wire \clearFlashCountReg_reg_n_0_[1] ;
  wire \clearFlashCountReg_reg_n_0_[20] ;
  wire \clearFlashCountReg_reg_n_0_[21] ;
  wire \clearFlashCountReg_reg_n_0_[22] ;
  wire \clearFlashCountReg_reg_n_0_[23] ;
  wire \clearFlashCountReg_reg_n_0_[24] ;
  wire \clearFlashCountReg_reg_n_0_[25] ;
  wire \clearFlashCountReg_reg_n_0_[2] ;
  wire \clearFlashCountReg_reg_n_0_[3] ;
  wire \clearFlashCountReg_reg_n_0_[4] ;
  wire \clearFlashCountReg_reg_n_0_[5] ;
  wire \clearFlashCountReg_reg_n_0_[6] ;
  wire \clearFlashCountReg_reg_n_0_[7] ;
  wire \clearFlashCountReg_reg_n_0_[8] ;
  wire \clearFlashCountReg_reg_n_0_[9] ;
  wire [0:0]clearedRowsReg;
  wire \clearedRowsReg[0]_i_1_n_0 ;
  wire \clearedRowsReg[0]_i_2_n_0 ;
  wire \clearedRowsReg[1]_i_1_n_0 ;
  wire \clearedRowsReg[1]_i_2_n_0 ;
  wire \clearedRowsReg[2]_i_1_n_0 ;
  wire \clearedRowsReg[2]_i_2_n_0 ;
  wire \clearedRowsReg[3]_i_1_n_0 ;
  wire \clearedRowsReg[3]_i_2_n_0 ;
  wire \clearedRowsReg[4]_i_2_n_0 ;
  wire \clearedRowsReg[4]_i_3_n_0 ;
  wire \clearedRowsReg[4]_i_4_n_0 ;
  wire \clearedRowsReg_reg_n_0_[0] ;
  wire \clearedRowsReg_reg_n_0_[1] ;
  wire \clearedRowsReg_reg_n_0_[2] ;
  wire \clearedRowsReg_reg_n_0_[3] ;
  wire \clearedRowsReg_reg_n_0_[4] ;
  wire clk;
  wire consume_piece;
  wire consume_piece_i_1_n_0;
  wire consume_piece_i_2_n_0;
  wire [0:0]gameOverCount;
  wire [28:1]gameOverCount0;
  wire \gameOverCount[0]_i_1_n_0 ;
  wire \gameOverCount[10]_i_1_n_0 ;
  wire \gameOverCount[11]_i_1_n_0 ;
  wire \gameOverCount[12]_i_1_n_0 ;
  wire \gameOverCount[13]_i_1_n_0 ;
  wire \gameOverCount[14]_i_1_n_0 ;
  wire \gameOverCount[15]_i_1_n_0 ;
  wire \gameOverCount[16]_i_1_n_0 ;
  wire \gameOverCount[17]_i_1_n_0 ;
  wire \gameOverCount[18]_i_1_n_0 ;
  wire \gameOverCount[19]_i_1_n_0 ;
  wire \gameOverCount[1]_i_1_n_0 ;
  wire \gameOverCount[20]_i_1_n_0 ;
  wire \gameOverCount[21]_i_1_n_0 ;
  wire \gameOverCount[22]_i_1_n_0 ;
  wire \gameOverCount[23]_i_1_n_0 ;
  wire \gameOverCount[24]_i_1_n_0 ;
  wire \gameOverCount[25]_i_1_n_0 ;
  wire \gameOverCount[26]_i_1_n_0 ;
  wire \gameOverCount[27]_i_1_n_0 ;
  wire \gameOverCount[28]_i_10_n_0 ;
  wire \gameOverCount[28]_i_11_n_0 ;
  wire \gameOverCount[28]_i_12_n_0 ;
  wire \gameOverCount[28]_i_14_n_0 ;
  wire \gameOverCount[28]_i_15_n_0 ;
  wire \gameOverCount[28]_i_16_n_0 ;
  wire \gameOverCount[28]_i_17_n_0 ;
  wire \gameOverCount[28]_i_18_n_0 ;
  wire \gameOverCount[28]_i_19_n_0 ;
  wire \gameOverCount[28]_i_20_n_0 ;
  wire \gameOverCount[28]_i_21_n_0 ;
  wire \gameOverCount[28]_i_22_n_0 ;
  wire \gameOverCount[28]_i_23_n_0 ;
  wire \gameOverCount[28]_i_24_n_0 ;
  wire \gameOverCount[28]_i_25_n_0 ;
  wire \gameOverCount[28]_i_26_n_0 ;
  wire \gameOverCount[28]_i_27_n_0 ;
  wire \gameOverCount[28]_i_2_n_0 ;
  wire \gameOverCount[28]_i_6_n_0 ;
  wire \gameOverCount[28]_i_7_n_0 ;
  wire \gameOverCount[28]_i_8_n_0 ;
  wire \gameOverCount[28]_i_9_n_0 ;
  wire \gameOverCount[2]_i_1_n_0 ;
  wire \gameOverCount[3]_i_1_n_0 ;
  wire \gameOverCount[4]_i_1_n_0 ;
  wire \gameOverCount[5]_i_1_n_0 ;
  wire \gameOverCount[6]_i_1_n_0 ;
  wire \gameOverCount[7]_i_1_n_0 ;
  wire \gameOverCount[8]_i_1_n_0 ;
  wire \gameOverCount[9]_i_1_n_0 ;
  wire \gameOverCount_reg[12]_i_2_n_0 ;
  wire \gameOverCount_reg[12]_i_2_n_1 ;
  wire \gameOverCount_reg[12]_i_2_n_2 ;
  wire \gameOverCount_reg[12]_i_2_n_3 ;
  wire \gameOverCount_reg[16]_i_2_n_0 ;
  wire \gameOverCount_reg[16]_i_2_n_1 ;
  wire \gameOverCount_reg[16]_i_2_n_2 ;
  wire \gameOverCount_reg[16]_i_2_n_3 ;
  wire \gameOverCount_reg[20]_i_2_n_0 ;
  wire \gameOverCount_reg[20]_i_2_n_1 ;
  wire \gameOverCount_reg[20]_i_2_n_2 ;
  wire \gameOverCount_reg[20]_i_2_n_3 ;
  wire \gameOverCount_reg[24]_i_2_n_0 ;
  wire \gameOverCount_reg[24]_i_2_n_1 ;
  wire \gameOverCount_reg[24]_i_2_n_2 ;
  wire \gameOverCount_reg[24]_i_2_n_3 ;
  wire \gameOverCount_reg[28]_i_13_n_0 ;
  wire \gameOverCount_reg[28]_i_13_n_1 ;
  wire \gameOverCount_reg[28]_i_13_n_2 ;
  wire \gameOverCount_reg[28]_i_13_n_3 ;
  wire \gameOverCount_reg[28]_i_3_n_1 ;
  wire \gameOverCount_reg[28]_i_3_n_2 ;
  wire \gameOverCount_reg[28]_i_3_n_3 ;
  wire \gameOverCount_reg[28]_i_4_n_0 ;
  wire \gameOverCount_reg[28]_i_4_n_1 ;
  wire \gameOverCount_reg[28]_i_4_n_2 ;
  wire \gameOverCount_reg[28]_i_4_n_3 ;
  wire \gameOverCount_reg[28]_i_5_n_0 ;
  wire \gameOverCount_reg[28]_i_5_n_1 ;
  wire \gameOverCount_reg[28]_i_5_n_2 ;
  wire \gameOverCount_reg[28]_i_5_n_3 ;
  wire \gameOverCount_reg[4]_i_2_n_0 ;
  wire \gameOverCount_reg[4]_i_2_n_1 ;
  wire \gameOverCount_reg[4]_i_2_n_2 ;
  wire \gameOverCount_reg[4]_i_2_n_3 ;
  wire \gameOverCount_reg[8]_i_2_n_0 ;
  wire \gameOverCount_reg[8]_i_2_n_1 ;
  wire \gameOverCount_reg[8]_i_2_n_2 ;
  wire \gameOverCount_reg[8]_i_2_n_3 ;
  wire \gameOverCount_reg_n_0_[0] ;
  wire \gameOverCount_reg_n_0_[10] ;
  wire \gameOverCount_reg_n_0_[11] ;
  wire \gameOverCount_reg_n_0_[12] ;
  wire \gameOverCount_reg_n_0_[13] ;
  wire \gameOverCount_reg_n_0_[14] ;
  wire \gameOverCount_reg_n_0_[15] ;
  wire \gameOverCount_reg_n_0_[16] ;
  wire \gameOverCount_reg_n_0_[17] ;
  wire \gameOverCount_reg_n_0_[18] ;
  wire \gameOverCount_reg_n_0_[19] ;
  wire \gameOverCount_reg_n_0_[1] ;
  wire \gameOverCount_reg_n_0_[20] ;
  wire \gameOverCount_reg_n_0_[21] ;
  wire \gameOverCount_reg_n_0_[22] ;
  wire \gameOverCount_reg_n_0_[23] ;
  wire \gameOverCount_reg_n_0_[24] ;
  wire \gameOverCount_reg_n_0_[25] ;
  wire \gameOverCount_reg_n_0_[26] ;
  wire \gameOverCount_reg_n_0_[27] ;
  wire \gameOverCount_reg_n_0_[28] ;
  wire \gameOverCount_reg_n_0_[2] ;
  wire \gameOverCount_reg_n_0_[3] ;
  wire \gameOverCount_reg_n_0_[4] ;
  wire \gameOverCount_reg_n_0_[5] ;
  wire \gameOverCount_reg_n_0_[6] ;
  wire \gameOverCount_reg_n_0_[7] ;
  wire \gameOverCount_reg_n_0_[8] ;
  wire \gameOverCount_reg_n_0_[9] ;
  wire [4:0]gamePhaseReg;
  wire [4:0]gamePhaseReg__0;
  wire get_occ3;
  wire [0:0]hardDropBonusReg;
  wire [15:0]hardDropBonusReg0;
  wire \hardDropBonusReg[0]_i_1_n_0 ;
  wire \hardDropBonusReg[10]_i_1_n_0 ;
  wire \hardDropBonusReg[11]_i_1_n_0 ;
  wire \hardDropBonusReg[12]_i_1_n_0 ;
  wire \hardDropBonusReg[13]_i_1_n_0 ;
  wire \hardDropBonusReg[14]_i_1_n_0 ;
  wire \hardDropBonusReg[15]_i_2_n_0 ;
  wire \hardDropBonusReg[15]_i_3_n_0 ;
  wire \hardDropBonusReg[15]_i_4_n_0 ;
  wire \hardDropBonusReg[15]_i_6_n_0 ;
  wire \hardDropBonusReg[15]_i_7_n_0 ;
  wire \hardDropBonusReg[15]_i_8_n_0 ;
  wire \hardDropBonusReg[1]_i_1_n_0 ;
  wire \hardDropBonusReg[2]_i_1_n_0 ;
  wire \hardDropBonusReg[3]_i_1_n_0 ;
  wire \hardDropBonusReg[3]_i_3_n_0 ;
  wire \hardDropBonusReg[4]_i_1_n_0 ;
  wire \hardDropBonusReg[5]_i_1_n_0 ;
  wire \hardDropBonusReg[6]_i_1_n_0 ;
  wire \hardDropBonusReg[7]_i_1_n_0 ;
  wire \hardDropBonusReg[8]_i_1_n_0 ;
  wire \hardDropBonusReg[9]_i_1_n_0 ;
  wire \hardDropBonusReg_reg[11]_i_2_n_0 ;
  wire \hardDropBonusReg_reg[11]_i_2_n_1 ;
  wire \hardDropBonusReg_reg[11]_i_2_n_2 ;
  wire \hardDropBonusReg_reg[11]_i_2_n_3 ;
  wire \hardDropBonusReg_reg[15]_i_5_n_1 ;
  wire \hardDropBonusReg_reg[15]_i_5_n_2 ;
  wire \hardDropBonusReg_reg[15]_i_5_n_3 ;
  wire \hardDropBonusReg_reg[3]_i_2_n_0 ;
  wire \hardDropBonusReg_reg[3]_i_2_n_1 ;
  wire \hardDropBonusReg_reg[3]_i_2_n_2 ;
  wire \hardDropBonusReg_reg[3]_i_2_n_3 ;
  wire \hardDropBonusReg_reg[7]_i_2_n_0 ;
  wire \hardDropBonusReg_reg[7]_i_2_n_1 ;
  wire \hardDropBonusReg_reg[7]_i_2_n_2 ;
  wire \hardDropBonusReg_reg[7]_i_2_n_3 ;
  wire \hardDropBonusReg_reg_n_0_[0] ;
  wire \hardDropBonusReg_reg_n_0_[10] ;
  wire \hardDropBonusReg_reg_n_0_[11] ;
  wire \hardDropBonusReg_reg_n_0_[12] ;
  wire \hardDropBonusReg_reg_n_0_[13] ;
  wire \hardDropBonusReg_reg_n_0_[14] ;
  wire \hardDropBonusReg_reg_n_0_[15] ;
  wire \hardDropBonusReg_reg_n_0_[1] ;
  wire \hardDropBonusReg_reg_n_0_[2] ;
  wire \hardDropBonusReg_reg_n_0_[3] ;
  wire \hardDropBonusReg_reg_n_0_[4] ;
  wire \hardDropBonusReg_reg_n_0_[5] ;
  wire \hardDropBonusReg_reg_n_0_[6] ;
  wire \hardDropBonusReg_reg_n_0_[7] ;
  wire \hardDropBonusReg_reg_n_0_[8] ;
  wire \hardDropBonusReg_reg_n_0_[9] ;
  wire hardDropPendingReg_i_1_n_0;
  wire hardDropPendingReg_i_2_n_0;
  wire hardDropPendingReg_i_3_n_0;
  wire hardDropPendingReg_i_4_n_0;
  wire hardDropPendingReg_i_5_n_0;
  wire hardDropPendingReg_reg_n_0;
  wire [0:0]hardDropYReg;
  wire \hardDropYReg[0]_i_1_n_0 ;
  wire \hardDropYReg[1]_i_1_n_0 ;
  wire \hardDropYReg[2]_i_1_n_0 ;
  wire \hardDropYReg[3]_i_1_n_0 ;
  wire \hardDropYReg[3]_i_2_n_0 ;
  wire \hardDropYReg[4]_i_2_n_0 ;
  wire \hardDropYReg[4]_i_3_n_0 ;
  wire \hardDropYReg[4]_i_4_n_0 ;
  wire \hardDropYReg[4]_i_5_n_0 ;
  wire \hardDropYReg_reg_n_0_[0] ;
  wire \hardDropYReg_reg_n_0_[1] ;
  wire \hardDropYReg_reg_n_0_[2] ;
  wire \hardDropYReg_reg_n_0_[3] ;
  wire \hardDropYReg_reg_n_0_[4] ;
  wire hard_drop;
  wire [0:0]heldPieceReg;
  wire \heldPieceReg[0]_i_1_n_0 ;
  wire \heldPieceReg[1]_i_1_n_0 ;
  wire \heldPieceReg[2]_i_1_n_0 ;
  wire \heldPieceReg_reg[0]_0 ;
  wire \heldPieceReg_reg[1]_0 ;
  wire \heldPieceReg_reg[2]_0 ;
  wire \highScoreReg[15]_i_10_n_0 ;
  wire \highScoreReg[15]_i_11_n_0 ;
  wire \highScoreReg[15]_i_12_n_0 ;
  wire \highScoreReg[15]_i_13_n_0 ;
  wire \highScoreReg[15]_i_14_n_0 ;
  wire \highScoreReg[15]_i_15_n_0 ;
  wire \highScoreReg[15]_i_16_n_0 ;
  wire \highScoreReg[15]_i_17_n_0 ;
  wire \highScoreReg[15]_i_18_n_0 ;
  wire \highScoreReg[15]_i_19_n_0 ;
  wire \highScoreReg[15]_i_1_n_0 ;
  wire \highScoreReg[15]_i_4_n_0 ;
  wire \highScoreReg[15]_i_5_n_0 ;
  wire \highScoreReg[15]_i_6_n_0 ;
  wire \highScoreReg[15]_i_7_n_0 ;
  wire \highScoreReg[15]_i_8_n_0 ;
  wire \highScoreReg[15]_i_9_n_0 ;
  wire \highScoreReg_reg[15]_i_2_n_0 ;
  wire \highScoreReg_reg[15]_i_2_n_1 ;
  wire \highScoreReg_reg[15]_i_2_n_2 ;
  wire \highScoreReg_reg[15]_i_2_n_3 ;
  wire \highScoreReg_reg[15]_i_3_n_0 ;
  wire \highScoreReg_reg[15]_i_3_n_1 ;
  wire \highScoreReg_reg[15]_i_3_n_2 ;
  wire \highScoreReg_reg[15]_i_3_n_3 ;
  wire [15:0]high_score_out;
  wire holdSwapPendingReg_i_1_n_0;
  wire holdSwapPendingReg_i_2_n_0;
  wire holdSwapPendingReg_i_3_n_0;
  wire holdSwapPendingReg_i_4_n_0;
  wire holdSwapPendingReg_i_5_n_0;
  wire holdSwapPendingReg_i_6_n_0;
  wire holdSwapPendingReg_reg_n_0;
  wire holdUsedReg_i_1_n_0;
  wire holdUsedReg_reg_0;
  wire hold_swap;
  wire [15:1]in110;
  wire \lastScoreReg[15]_i_1_n_0 ;
  wire \lastScoreReg[15]_i_2_n_0 ;
  wire [15:0]last_score_out;
  wire [0:0]levelReg;
  wire \levelReg[0]_i_1_n_0 ;
  wire \levelReg[1]_i_1_n_0 ;
  wire \levelReg[2]_i_1_n_0 ;
  wire \levelReg[3]_i_2_n_0 ;
  wire \levelReg[3]_i_3_n_0 ;
  wire \levelReg[3]_i_4_n_0 ;
  wire \levelReg[3]_i_5_n_0 ;
  wire \levelReg[3]_i_6_n_0 ;
  wire \levelReg[3]_i_7_n_0 ;
  wire [3:0]level_out;
  wire [0:0]linesReg;
  wire \linesReg[0]_i_1_n_0 ;
  wire \linesReg[1]_i_1_n_0 ;
  wire \linesReg[2]_i_1_n_0 ;
  wire \linesReg[3]_i_1_n_0 ;
  wire \linesReg[3]_i_3_n_0 ;
  wire \linesReg[3]_i_4_n_0 ;
  wire \linesReg[3]_i_5_n_0 ;
  wire \linesReg[3]_i_6_n_0 ;
  wire \linesReg[4]_i_1_n_0 ;
  wire \linesReg[5]_i_1_n_0 ;
  wire \linesReg[6]_i_1_n_0 ;
  wire \linesReg[7]_i_1_n_0 ;
  wire \linesReg[7]_i_3_n_0 ;
  wire \linesReg[8]_i_1_n_0 ;
  wire \linesReg[9]_i_2_n_0 ;
  wire \linesReg[9]_i_3_n_0 ;
  wire \linesReg_reg[3]_i_2_n_0 ;
  wire \linesReg_reg[3]_i_2_n_1 ;
  wire \linesReg_reg[3]_i_2_n_2 ;
  wire \linesReg_reg[3]_i_2_n_3 ;
  wire \linesReg_reg[3]_i_2_n_4 ;
  wire \linesReg_reg[3]_i_2_n_5 ;
  wire \linesReg_reg[3]_i_2_n_6 ;
  wire \linesReg_reg[3]_i_2_n_7 ;
  wire \linesReg_reg[7]_i_2_n_0 ;
  wire \linesReg_reg[7]_i_2_n_1 ;
  wire \linesReg_reg[7]_i_2_n_2 ;
  wire \linesReg_reg[7]_i_2_n_3 ;
  wire \linesReg_reg[7]_i_2_n_4 ;
  wire \linesReg_reg[7]_i_2_n_5 ;
  wire \linesReg_reg[7]_i_2_n_6 ;
  wire \linesReg_reg[7]_i_2_n_7 ;
  wire \linesReg_reg[9]_i_4_n_1 ;
  wire \linesReg_reg[9]_i_4_n_3 ;
  wire \linesReg_reg[9]_i_4_n_6 ;
  wire \linesReg_reg[9]_i_4_n_7 ;
  wire [3:0]linesToNextReg;
  wire \linesToNextReg[1]_i_2_n_0 ;
  wire \linesToNextReg[2]_i_2_n_0 ;
  wire \linesToNextReg[2]_i_3_n_0 ;
  wire \linesToNextReg[3]_i_2_n_0 ;
  wire \linesToNextReg[3]_i_3_n_0 ;
  wire \linesToNextReg[3]_i_4_n_0 ;
  wire \linesToNextReg[3]_i_5_n_0 ;
  wire \linesToNextReg_reg_n_0_[0] ;
  wire \linesToNextReg_reg_n_0_[1] ;
  wire \linesToNextReg_reg_n_0_[2] ;
  wire \linesToNextReg_reg_n_0_[3] ;
  wire [9:0]lines_out;
  wire [0:0]lockBitReg;
  wire \lockBitReg[0]_i_1_n_0 ;
  wire \lockBitReg[1]_i_1_n_0 ;
  wire \lockBitReg[2]_i_1_n_0 ;
  wire \lockBitReg[3]_i_1_n_0 ;
  wire \lockBitReg[4]_i_10_n_0 ;
  wire \lockBitReg[4]_i_11_n_0 ;
  wire \lockBitReg[4]_i_12_n_0 ;
  wire \lockBitReg[4]_i_13_n_0 ;
  wire \lockBitReg[4]_i_14_n_0 ;
  wire \lockBitReg[4]_i_15_n_0 ;
  wire \lockBitReg[4]_i_17_n_0 ;
  wire \lockBitReg[4]_i_1_n_0 ;
  wire \lockBitReg[4]_i_5_n_0 ;
  wire \lockBitReg[4]_i_6_n_0 ;
  wire \lockBitReg[4]_i_7_n_0 ;
  wire \lockBitReg[4]_i_8_n_0 ;
  wire \lockBitReg[4]_i_9_n_0 ;
  wire \lockBitReg[5]_i_1_n_0 ;
  wire \lockBitReg[6]_i_1_n_0 ;
  wire \lockBitReg[7]_i_10_n_0 ;
  wire \lockBitReg[7]_i_11_n_0 ;
  wire \lockBitReg[7]_i_1_n_0 ;
  wire \lockBitReg[7]_i_3_n_0 ;
  wire \lockBitReg[7]_i_4_n_0 ;
  wire \lockBitReg[7]_i_5_n_0 ;
  wire \lockBitReg[7]_i_6_n_0 ;
  wire \lockBitReg[7]_i_7_n_0 ;
  wire \lockBitReg[7]_i_9_n_0 ;
  wire \lockBitReg_reg[4]_i_2_n_0 ;
  wire \lockBitReg_reg[4]_i_2_n_1 ;
  wire \lockBitReg_reg[4]_i_2_n_2 ;
  wire \lockBitReg_reg[4]_i_2_n_3 ;
  wire \lockBitReg_reg[4]_i_3_n_0 ;
  wire \lockBitReg_reg[4]_i_3_n_1 ;
  wire \lockBitReg_reg[4]_i_3_n_2 ;
  wire \lockBitReg_reg[4]_i_3_n_3 ;
  wire \lockBitReg_reg[4]_i_3_n_4 ;
  wire \lockBitReg_reg[4]_i_3_n_5 ;
  wire \lockBitReg_reg[4]_i_3_n_6 ;
  wire \lockBitReg_reg[4]_i_3_n_7 ;
  wire \lockBitReg_reg[7]_i_2_n_2 ;
  wire \lockBitReg_reg[7]_i_2_n_3 ;
  wire \lockBitReg_reg[7]_i_8_n_3 ;
  wire \lockBitReg_reg[7]_i_8_n_6 ;
  wire \lockBitReg_reg[7]_i_8_n_7 ;
  wire \lockBitReg_reg_n_0_[0] ;
  wire \lockBitReg_reg_n_0_[1] ;
  wire \lockBitReg_reg_n_0_[2] ;
  wire \lockBitReg_reg_n_0_[3] ;
  wire \lockBitReg_reg_n_0_[4] ;
  wire \lockBitReg_reg_n_0_[5] ;
  wire \lockBitReg_reg_n_0_[6] ;
  wire \lockBitReg_reg_n_0_[7] ;
  wire [219:0]lockBoardReg;
  wire \lockBoardReg[0]_i_1_n_0 ;
  wire \lockBoardReg[0]_i_2_n_0 ;
  wire \lockBoardReg[0]_i_3_n_0 ;
  wire \lockBoardReg[100]_i_1_n_0 ;
  wire \lockBoardReg[100]_i_2_n_0 ;
  wire \lockBoardReg[100]_i_3_n_0 ;
  wire \lockBoardReg[101]_i_1_n_0 ;
  wire \lockBoardReg[101]_i_2_n_0 ;
  wire \lockBoardReg[101]_i_3_n_0 ;
  wire \lockBoardReg[102]_i_1_n_0 ;
  wire \lockBoardReg[102]_i_2_n_0 ;
  wire \lockBoardReg[102]_i_3_n_0 ;
  wire \lockBoardReg[103]_i_1_n_0 ;
  wire \lockBoardReg[103]_i_2_n_0 ;
  wire \lockBoardReg[103]_i_3_n_0 ;
  wire \lockBoardReg[104]_i_1_n_0 ;
  wire \lockBoardReg[104]_i_2_n_0 ;
  wire \lockBoardReg[104]_i_3_n_0 ;
  wire \lockBoardReg[105]_i_1_n_0 ;
  wire \lockBoardReg[105]_i_2_n_0 ;
  wire \lockBoardReg[105]_i_3_n_0 ;
  wire \lockBoardReg[106]_i_1_n_0 ;
  wire \lockBoardReg[106]_i_2_n_0 ;
  wire \lockBoardReg[106]_i_3_n_0 ;
  wire \lockBoardReg[107]_i_1_n_0 ;
  wire \lockBoardReg[107]_i_2_n_0 ;
  wire \lockBoardReg[107]_i_3_n_0 ;
  wire \lockBoardReg[108]_i_1_n_0 ;
  wire \lockBoardReg[108]_i_2_n_0 ;
  wire \lockBoardReg[108]_i_3_n_0 ;
  wire \lockBoardReg[109]_i_1_n_0 ;
  wire \lockBoardReg[109]_i_2_n_0 ;
  wire \lockBoardReg[109]_i_3_n_0 ;
  wire \lockBoardReg[109]_i_4_n_0 ;
  wire \lockBoardReg[109]_i_5_n_0 ;
  wire \lockBoardReg[10]_i_1_n_0 ;
  wire \lockBoardReg[10]_i_2_n_0 ;
  wire \lockBoardReg[10]_i_3_n_0 ;
  wire \lockBoardReg[110]_i_1_n_0 ;
  wire \lockBoardReg[110]_i_2_n_0 ;
  wire \lockBoardReg[110]_i_3_n_0 ;
  wire \lockBoardReg[111]_i_1_n_0 ;
  wire \lockBoardReg[111]_i_2_n_0 ;
  wire \lockBoardReg[111]_i_3_n_0 ;
  wire \lockBoardReg[111]_i_4_n_0 ;
  wire \lockBoardReg[112]_i_1_n_0 ;
  wire \lockBoardReg[112]_i_2_n_0 ;
  wire \lockBoardReg[112]_i_3_n_0 ;
  wire \lockBoardReg[113]_i_1_n_0 ;
  wire \lockBoardReg[113]_i_2_n_0 ;
  wire \lockBoardReg[113]_i_3_n_0 ;
  wire \lockBoardReg[114]_i_1_n_0 ;
  wire \lockBoardReg[114]_i_2_n_0 ;
  wire \lockBoardReg[114]_i_3_n_0 ;
  wire \lockBoardReg[115]_i_1_n_0 ;
  wire \lockBoardReg[115]_i_2_n_0 ;
  wire \lockBoardReg[115]_i_3_n_0 ;
  wire \lockBoardReg[116]_i_1_n_0 ;
  wire \lockBoardReg[116]_i_2_n_0 ;
  wire \lockBoardReg[116]_i_3_n_0 ;
  wire \lockBoardReg[117]_i_1_n_0 ;
  wire \lockBoardReg[117]_i_2_n_0 ;
  wire \lockBoardReg[117]_i_3_n_0 ;
  wire \lockBoardReg[118]_i_1_n_0 ;
  wire \lockBoardReg[118]_i_2_n_0 ;
  wire \lockBoardReg[118]_i_3_n_0 ;
  wire \lockBoardReg[119]_i_1_n_0 ;
  wire \lockBoardReg[119]_i_2_n_0 ;
  wire \lockBoardReg[119]_i_3_n_0 ;
  wire \lockBoardReg[119]_i_4_n_0 ;
  wire \lockBoardReg[11]_i_1_n_0 ;
  wire \lockBoardReg[11]_i_2_n_0 ;
  wire \lockBoardReg[11]_i_3_n_0 ;
  wire \lockBoardReg[120]_i_1_n_0 ;
  wire \lockBoardReg[120]_i_2_n_0 ;
  wire \lockBoardReg[120]_i_3_n_0 ;
  wire \lockBoardReg[121]_i_1_n_0 ;
  wire \lockBoardReg[121]_i_2_n_0 ;
  wire \lockBoardReg[121]_i_3_n_0 ;
  wire \lockBoardReg[122]_i_1_n_0 ;
  wire \lockBoardReg[122]_i_2_n_0 ;
  wire \lockBoardReg[122]_i_3_n_0 ;
  wire \lockBoardReg[123]_i_1_n_0 ;
  wire \lockBoardReg[123]_i_2_n_0 ;
  wire \lockBoardReg[123]_i_3_n_0 ;
  wire \lockBoardReg[124]_i_1_n_0 ;
  wire \lockBoardReg[124]_i_2_n_0 ;
  wire \lockBoardReg[124]_i_3_n_0 ;
  wire \lockBoardReg[125]_i_1_n_0 ;
  wire \lockBoardReg[125]_i_2_n_0 ;
  wire \lockBoardReg[125]_i_3_n_0 ;
  wire \lockBoardReg[126]_i_1_n_0 ;
  wire \lockBoardReg[126]_i_2_n_0 ;
  wire \lockBoardReg[126]_i_3_n_0 ;
  wire \lockBoardReg[127]_i_1_n_0 ;
  wire \lockBoardReg[127]_i_2_n_0 ;
  wire \lockBoardReg[127]_i_3_n_0 ;
  wire \lockBoardReg[127]_i_4_n_0 ;
  wire \lockBoardReg[128]_i_1_n_0 ;
  wire \lockBoardReg[128]_i_2_n_0 ;
  wire \lockBoardReg[128]_i_3_n_0 ;
  wire \lockBoardReg[129]_i_1_n_0 ;
  wire \lockBoardReg[129]_i_2_n_0 ;
  wire \lockBoardReg[129]_i_3_n_0 ;
  wire \lockBoardReg[129]_i_4_n_0 ;
  wire \lockBoardReg[12]_i_1_n_0 ;
  wire \lockBoardReg[12]_i_2_n_0 ;
  wire \lockBoardReg[12]_i_3_n_0 ;
  wire \lockBoardReg[130]_i_1_n_0 ;
  wire \lockBoardReg[130]_i_2_n_0 ;
  wire \lockBoardReg[130]_i_3_n_0 ;
  wire \lockBoardReg[131]_i_1_n_0 ;
  wire \lockBoardReg[131]_i_2_n_0 ;
  wire \lockBoardReg[131]_i_3_n_0 ;
  wire \lockBoardReg[132]_i_1_n_0 ;
  wire \lockBoardReg[132]_i_2_n_0 ;
  wire \lockBoardReg[132]_i_3_n_0 ;
  wire \lockBoardReg[133]_i_1_n_0 ;
  wire \lockBoardReg[133]_i_2_n_0 ;
  wire \lockBoardReg[133]_i_3_n_0 ;
  wire \lockBoardReg[134]_i_1_n_0 ;
  wire \lockBoardReg[134]_i_2_n_0 ;
  wire \lockBoardReg[134]_i_3_n_0 ;
  wire \lockBoardReg[135]_i_1_n_0 ;
  wire \lockBoardReg[135]_i_2_n_0 ;
  wire \lockBoardReg[135]_i_3_n_0 ;
  wire \lockBoardReg[136]_i_1_n_0 ;
  wire \lockBoardReg[136]_i_2_n_0 ;
  wire \lockBoardReg[136]_i_3_n_0 ;
  wire \lockBoardReg[137]_i_1_n_0 ;
  wire \lockBoardReg[137]_i_2_n_0 ;
  wire \lockBoardReg[137]_i_3_n_0 ;
  wire \lockBoardReg[138]_i_1_n_0 ;
  wire \lockBoardReg[138]_i_2_n_0 ;
  wire \lockBoardReg[138]_i_3_n_0 ;
  wire \lockBoardReg[139]_i_1_n_0 ;
  wire \lockBoardReg[139]_i_2_n_0 ;
  wire \lockBoardReg[139]_i_3_n_0 ;
  wire \lockBoardReg[139]_i_4_n_0 ;
  wire \lockBoardReg[13]_i_1_n_0 ;
  wire \lockBoardReg[13]_i_2_n_0 ;
  wire \lockBoardReg[13]_i_3_n_0 ;
  wire \lockBoardReg[140]_i_1_n_0 ;
  wire \lockBoardReg[140]_i_2_n_0 ;
  wire \lockBoardReg[140]_i_3_n_0 ;
  wire \lockBoardReg[141]_i_1_n_0 ;
  wire \lockBoardReg[141]_i_2_n_0 ;
  wire \lockBoardReg[141]_i_3_n_0 ;
  wire \lockBoardReg[142]_i_1_n_0 ;
  wire \lockBoardReg[142]_i_2_n_0 ;
  wire \lockBoardReg[142]_i_3_n_0 ;
  wire \lockBoardReg[143]_i_1_n_0 ;
  wire \lockBoardReg[143]_i_2_n_0 ;
  wire \lockBoardReg[143]_i_3_n_0 ;
  wire \lockBoardReg[143]_i_4_n_0 ;
  wire \lockBoardReg[144]_i_1_n_0 ;
  wire \lockBoardReg[144]_i_2_n_0 ;
  wire \lockBoardReg[144]_i_3_n_0 ;
  wire \lockBoardReg[145]_i_1_n_0 ;
  wire \lockBoardReg[145]_i_2_n_0 ;
  wire \lockBoardReg[145]_i_3_n_0 ;
  wire \lockBoardReg[146]_i_1_n_0 ;
  wire \lockBoardReg[146]_i_2_n_0 ;
  wire \lockBoardReg[146]_i_3_n_0 ;
  wire \lockBoardReg[147]_i_1_n_0 ;
  wire \lockBoardReg[147]_i_2_n_0 ;
  wire \lockBoardReg[147]_i_3_n_0 ;
  wire \lockBoardReg[148]_i_1_n_0 ;
  wire \lockBoardReg[148]_i_2_n_0 ;
  wire \lockBoardReg[148]_i_3_n_0 ;
  wire \lockBoardReg[149]_i_1_n_0 ;
  wire \lockBoardReg[149]_i_2_n_0 ;
  wire \lockBoardReg[149]_i_3_n_0 ;
  wire \lockBoardReg[149]_i_4_n_0 ;
  wire \lockBoardReg[149]_i_5_n_0 ;
  wire \lockBoardReg[14]_i_1_n_0 ;
  wire \lockBoardReg[14]_i_2_n_0 ;
  wire \lockBoardReg[14]_i_3_n_0 ;
  wire \lockBoardReg[150]_i_1_n_0 ;
  wire \lockBoardReg[150]_i_2_n_0 ;
  wire \lockBoardReg[150]_i_3_n_0 ;
  wire \lockBoardReg[151]_i_1_n_0 ;
  wire \lockBoardReg[151]_i_2_n_0 ;
  wire \lockBoardReg[151]_i_3_n_0 ;
  wire \lockBoardReg[152]_i_1_n_0 ;
  wire \lockBoardReg[152]_i_2_n_0 ;
  wire \lockBoardReg[152]_i_3_n_0 ;
  wire \lockBoardReg[153]_i_1_n_0 ;
  wire \lockBoardReg[153]_i_2_n_0 ;
  wire \lockBoardReg[153]_i_3_n_0 ;
  wire \lockBoardReg[154]_i_1_n_0 ;
  wire \lockBoardReg[154]_i_2_n_0 ;
  wire \lockBoardReg[154]_i_3_n_0 ;
  wire \lockBoardReg[155]_i_1_n_0 ;
  wire \lockBoardReg[155]_i_2_n_0 ;
  wire \lockBoardReg[155]_i_3_n_0 ;
  wire \lockBoardReg[156]_i_1_n_0 ;
  wire \lockBoardReg[156]_i_2_n_0 ;
  wire \lockBoardReg[156]_i_3_n_0 ;
  wire \lockBoardReg[157]_i_1_n_0 ;
  wire \lockBoardReg[157]_i_2_n_0 ;
  wire \lockBoardReg[157]_i_3_n_0 ;
  wire \lockBoardReg[158]_i_1_n_0 ;
  wire \lockBoardReg[158]_i_2_n_0 ;
  wire \lockBoardReg[158]_i_3_n_0 ;
  wire \lockBoardReg[159]_i_1_n_0 ;
  wire \lockBoardReg[159]_i_2_n_0 ;
  wire \lockBoardReg[159]_i_3_n_0 ;
  wire \lockBoardReg[159]_i_4_n_0 ;
  wire \lockBoardReg[159]_i_5_n_0 ;
  wire \lockBoardReg[159]_i_6_n_0 ;
  wire \lockBoardReg[15]_i_1_n_0 ;
  wire \lockBoardReg[15]_i_2_n_0 ;
  wire \lockBoardReg[15]_i_3_n_0 ;
  wire \lockBoardReg[15]_i_4_n_0 ;
  wire \lockBoardReg[160]_i_1_n_0 ;
  wire \lockBoardReg[160]_i_2_n_0 ;
  wire \lockBoardReg[160]_i_3_n_0 ;
  wire \lockBoardReg[161]_i_1_n_0 ;
  wire \lockBoardReg[161]_i_2_n_0 ;
  wire \lockBoardReg[161]_i_3_n_0 ;
  wire \lockBoardReg[162]_i_1_n_0 ;
  wire \lockBoardReg[162]_i_2_n_0 ;
  wire \lockBoardReg[162]_i_3_n_0 ;
  wire \lockBoardReg[163]_i_1_n_0 ;
  wire \lockBoardReg[163]_i_2_n_0 ;
  wire \lockBoardReg[163]_i_3_n_0 ;
  wire \lockBoardReg[164]_i_1_n_0 ;
  wire \lockBoardReg[164]_i_2_n_0 ;
  wire \lockBoardReg[164]_i_3_n_0 ;
  wire \lockBoardReg[165]_i_1_n_0 ;
  wire \lockBoardReg[165]_i_2_n_0 ;
  wire \lockBoardReg[165]_i_3_n_0 ;
  wire \lockBoardReg[166]_i_1_n_0 ;
  wire \lockBoardReg[166]_i_2_n_0 ;
  wire \lockBoardReg[166]_i_3_n_0 ;
  wire \lockBoardReg[167]_i_1_n_0 ;
  wire \lockBoardReg[167]_i_2_n_0 ;
  wire \lockBoardReg[167]_i_3_n_0 ;
  wire \lockBoardReg[168]_i_1_n_0 ;
  wire \lockBoardReg[168]_i_2_n_0 ;
  wire \lockBoardReg[168]_i_3_n_0 ;
  wire \lockBoardReg[169]_i_1_n_0 ;
  wire \lockBoardReg[169]_i_2_n_0 ;
  wire \lockBoardReg[169]_i_3_n_0 ;
  wire \lockBoardReg[169]_i_4_n_0 ;
  wire \lockBoardReg[16]_i_1_n_0 ;
  wire \lockBoardReg[16]_i_2_n_0 ;
  wire \lockBoardReg[16]_i_3_n_0 ;
  wire \lockBoardReg[170]_i_1_n_0 ;
  wire \lockBoardReg[170]_i_2_n_0 ;
  wire \lockBoardReg[170]_i_3_n_0 ;
  wire \lockBoardReg[171]_i_1_n_0 ;
  wire \lockBoardReg[171]_i_2_n_0 ;
  wire \lockBoardReg[171]_i_3_n_0 ;
  wire \lockBoardReg[172]_i_1_n_0 ;
  wire \lockBoardReg[172]_i_2_n_0 ;
  wire \lockBoardReg[172]_i_3_n_0 ;
  wire \lockBoardReg[173]_i_1_n_0 ;
  wire \lockBoardReg[173]_i_2_n_0 ;
  wire \lockBoardReg[173]_i_3_n_0 ;
  wire \lockBoardReg[174]_i_1_n_0 ;
  wire \lockBoardReg[174]_i_2_n_0 ;
  wire \lockBoardReg[174]_i_3_n_0 ;
  wire \lockBoardReg[175]_i_1_n_0 ;
  wire \lockBoardReg[175]_i_2_n_0 ;
  wire \lockBoardReg[175]_i_3_n_0 ;
  wire \lockBoardReg[175]_i_4_n_0 ;
  wire \lockBoardReg[176]_i_1_n_0 ;
  wire \lockBoardReg[176]_i_2_n_0 ;
  wire \lockBoardReg[176]_i_3_n_0 ;
  wire \lockBoardReg[177]_i_1_n_0 ;
  wire \lockBoardReg[177]_i_2_n_0 ;
  wire \lockBoardReg[177]_i_3_n_0 ;
  wire \lockBoardReg[178]_i_1_n_0 ;
  wire \lockBoardReg[178]_i_2_n_0 ;
  wire \lockBoardReg[178]_i_3_n_0 ;
  wire \lockBoardReg[179]_i_1_n_0 ;
  wire \lockBoardReg[179]_i_2_n_0 ;
  wire \lockBoardReg[179]_i_3_n_0 ;
  wire \lockBoardReg[179]_i_4_n_0 ;
  wire \lockBoardReg[179]_i_5_n_0 ;
  wire \lockBoardReg[17]_i_1_n_0 ;
  wire \lockBoardReg[17]_i_2_n_0 ;
  wire \lockBoardReg[17]_i_3_n_0 ;
  wire \lockBoardReg[180]_i_1_n_0 ;
  wire \lockBoardReg[180]_i_2_n_0 ;
  wire \lockBoardReg[180]_i_3_n_0 ;
  wire \lockBoardReg[181]_i_1_n_0 ;
  wire \lockBoardReg[181]_i_2_n_0 ;
  wire \lockBoardReg[181]_i_3_n_0 ;
  wire \lockBoardReg[182]_i_1_n_0 ;
  wire \lockBoardReg[182]_i_2_n_0 ;
  wire \lockBoardReg[182]_i_3_n_0 ;
  wire \lockBoardReg[183]_i_1_n_0 ;
  wire \lockBoardReg[183]_i_2_n_0 ;
  wire \lockBoardReg[183]_i_3_n_0 ;
  wire \lockBoardReg[184]_i_1_n_0 ;
  wire \lockBoardReg[184]_i_2_n_0 ;
  wire \lockBoardReg[184]_i_3_n_0 ;
  wire \lockBoardReg[185]_i_1_n_0 ;
  wire \lockBoardReg[185]_i_2_n_0 ;
  wire \lockBoardReg[185]_i_3_n_0 ;
  wire \lockBoardReg[186]_i_1_n_0 ;
  wire \lockBoardReg[186]_i_2_n_0 ;
  wire \lockBoardReg[186]_i_3_n_0 ;
  wire \lockBoardReg[187]_i_1_n_0 ;
  wire \lockBoardReg[187]_i_2_n_0 ;
  wire \lockBoardReg[187]_i_3_n_0 ;
  wire \lockBoardReg[188]_i_1_n_0 ;
  wire \lockBoardReg[188]_i_2_n_0 ;
  wire \lockBoardReg[188]_i_3_n_0 ;
  wire \lockBoardReg[189]_i_1_n_0 ;
  wire \lockBoardReg[189]_i_2_n_0 ;
  wire \lockBoardReg[189]_i_3_n_0 ;
  wire \lockBoardReg[189]_i_4_n_0 ;
  wire \lockBoardReg[189]_i_5_n_0 ;
  wire \lockBoardReg[18]_i_1_n_0 ;
  wire \lockBoardReg[18]_i_2_n_0 ;
  wire \lockBoardReg[18]_i_3_n_0 ;
  wire \lockBoardReg[190]_i_1_n_0 ;
  wire \lockBoardReg[190]_i_2_n_0 ;
  wire \lockBoardReg[190]_i_3_n_0 ;
  wire \lockBoardReg[191]_i_1_n_0 ;
  wire \lockBoardReg[191]_i_2_n_0 ;
  wire \lockBoardReg[191]_i_3_n_0 ;
  wire \lockBoardReg[191]_i_4_n_0 ;
  wire \lockBoardReg[192]_i_1_n_0 ;
  wire \lockBoardReg[192]_i_2_n_0 ;
  wire \lockBoardReg[192]_i_3_n_0 ;
  wire \lockBoardReg[193]_i_1_n_0 ;
  wire \lockBoardReg[193]_i_2_n_0 ;
  wire \lockBoardReg[193]_i_3_n_0 ;
  wire \lockBoardReg[194]_i_1_n_0 ;
  wire \lockBoardReg[194]_i_2_n_0 ;
  wire \lockBoardReg[194]_i_3_n_0 ;
  wire \lockBoardReg[195]_i_1_n_0 ;
  wire \lockBoardReg[195]_i_2_n_0 ;
  wire \lockBoardReg[195]_i_3_n_0 ;
  wire \lockBoardReg[196]_i_1_n_0 ;
  wire \lockBoardReg[196]_i_2_n_0 ;
  wire \lockBoardReg[196]_i_3_n_0 ;
  wire \lockBoardReg[197]_i_1_n_0 ;
  wire \lockBoardReg[197]_i_2_n_0 ;
  wire \lockBoardReg[197]_i_3_n_0 ;
  wire \lockBoardReg[198]_i_1_n_0 ;
  wire \lockBoardReg[198]_i_2_n_0 ;
  wire \lockBoardReg[198]_i_3_n_0 ;
  wire \lockBoardReg[199]_i_1_n_0 ;
  wire \lockBoardReg[199]_i_2_n_0 ;
  wire \lockBoardReg[199]_i_3_n_0 ;
  wire \lockBoardReg[199]_i_4_n_0 ;
  wire \lockBoardReg[199]_i_5_n_0 ;
  wire \lockBoardReg[19]_i_1_n_0 ;
  wire \lockBoardReg[19]_i_2_n_0 ;
  wire \lockBoardReg[19]_i_3_n_0 ;
  wire \lockBoardReg[19]_i_4_n_0 ;
  wire \lockBoardReg[1]_i_1_n_0 ;
  wire \lockBoardReg[1]_i_2_n_0 ;
  wire \lockBoardReg[1]_i_3_n_0 ;
  wire \lockBoardReg[200]_i_1_n_0 ;
  wire \lockBoardReg[200]_i_2_n_0 ;
  wire \lockBoardReg[200]_i_3_n_0 ;
  wire \lockBoardReg[201]_i_1_n_0 ;
  wire \lockBoardReg[201]_i_2_n_0 ;
  wire \lockBoardReg[201]_i_3_n_0 ;
  wire \lockBoardReg[202]_i_1_n_0 ;
  wire \lockBoardReg[202]_i_2_n_0 ;
  wire \lockBoardReg[202]_i_3_n_0 ;
  wire \lockBoardReg[203]_i_1_n_0 ;
  wire \lockBoardReg[203]_i_2_n_0 ;
  wire \lockBoardReg[203]_i_3_n_0 ;
  wire \lockBoardReg[204]_i_1_n_0 ;
  wire \lockBoardReg[204]_i_2_n_0 ;
  wire \lockBoardReg[204]_i_3_n_0 ;
  wire \lockBoardReg[205]_i_1_n_0 ;
  wire \lockBoardReg[205]_i_2_n_0 ;
  wire \lockBoardReg[205]_i_3_n_0 ;
  wire \lockBoardReg[206]_i_1_n_0 ;
  wire \lockBoardReg[206]_i_2_n_0 ;
  wire \lockBoardReg[206]_i_3_n_0 ;
  wire \lockBoardReg[207]_i_1_n_0 ;
  wire \lockBoardReg[207]_i_2_n_0 ;
  wire \lockBoardReg[207]_i_3_n_0 ;
  wire \lockBoardReg[207]_i_4_n_0 ;
  wire \lockBoardReg[208]_i_1_n_0 ;
  wire \lockBoardReg[208]_i_2_n_0 ;
  wire \lockBoardReg[208]_i_3_n_0 ;
  wire \lockBoardReg[209]_i_1_n_0 ;
  wire \lockBoardReg[209]_i_2_n_0 ;
  wire \lockBoardReg[209]_i_3_n_0 ;
  wire \lockBoardReg[209]_i_4_n_0 ;
  wire \lockBoardReg[20]_i_1_n_0 ;
  wire \lockBoardReg[20]_i_2_n_0 ;
  wire \lockBoardReg[20]_i_3_n_0 ;
  wire \lockBoardReg[210]_i_1_n_0 ;
  wire \lockBoardReg[210]_i_2_n_0 ;
  wire \lockBoardReg[210]_i_3_n_0 ;
  wire \lockBoardReg[211]_i_1_n_0 ;
  wire \lockBoardReg[211]_i_2_n_0 ;
  wire \lockBoardReg[211]_i_3_n_0 ;
  wire \lockBoardReg[212]_i_1_n_0 ;
  wire \lockBoardReg[212]_i_2_n_0 ;
  wire \lockBoardReg[212]_i_3_n_0 ;
  wire \lockBoardReg[213]_i_1_n_0 ;
  wire \lockBoardReg[213]_i_2_n_0 ;
  wire \lockBoardReg[213]_i_3_n_0 ;
  wire \lockBoardReg[214]_i_1_n_0 ;
  wire \lockBoardReg[214]_i_2_n_0 ;
  wire \lockBoardReg[214]_i_3_n_0 ;
  wire \lockBoardReg[215]_i_1_n_0 ;
  wire \lockBoardReg[215]_i_2_n_0 ;
  wire \lockBoardReg[215]_i_3_n_0 ;
  wire \lockBoardReg[216]_i_1_n_0 ;
  wire \lockBoardReg[216]_i_2_n_0 ;
  wire \lockBoardReg[216]_i_3_n_0 ;
  wire \lockBoardReg[217]_i_1_n_0 ;
  wire \lockBoardReg[217]_i_2_n_0 ;
  wire \lockBoardReg[217]_i_3_n_0 ;
  wire \lockBoardReg[218]_i_1_n_0 ;
  wire \lockBoardReg[218]_i_2_n_0 ;
  wire \lockBoardReg[218]_i_3_n_0 ;
  wire \lockBoardReg[219]_i_10_n_0 ;
  wire \lockBoardReg[219]_i_1_n_0 ;
  wire \lockBoardReg[219]_i_2_n_0 ;
  wire \lockBoardReg[219]_i_3_n_0 ;
  wire \lockBoardReg[219]_i_4_n_0 ;
  wire \lockBoardReg[219]_i_5_n_0 ;
  wire \lockBoardReg[219]_i_6_n_0 ;
  wire \lockBoardReg[219]_i_7_n_0 ;
  wire \lockBoardReg[219]_i_8_n_0 ;
  wire \lockBoardReg[219]_i_9_n_0 ;
  wire \lockBoardReg[21]_i_1_n_0 ;
  wire \lockBoardReg[21]_i_2_n_0 ;
  wire \lockBoardReg[21]_i_3_n_0 ;
  wire \lockBoardReg[22]_i_1_n_0 ;
  wire \lockBoardReg[22]_i_2_n_0 ;
  wire \lockBoardReg[22]_i_3_n_0 ;
  wire \lockBoardReg[23]_i_1_n_0 ;
  wire \lockBoardReg[23]_i_2_n_0 ;
  wire \lockBoardReg[23]_i_3_n_0 ;
  wire \lockBoardReg[24]_i_1_n_0 ;
  wire \lockBoardReg[24]_i_2_n_0 ;
  wire \lockBoardReg[24]_i_3_n_0 ;
  wire \lockBoardReg[25]_i_1_n_0 ;
  wire \lockBoardReg[25]_i_2_n_0 ;
  wire \lockBoardReg[25]_i_3_n_0 ;
  wire \lockBoardReg[26]_i_1_n_0 ;
  wire \lockBoardReg[26]_i_2_n_0 ;
  wire \lockBoardReg[26]_i_3_n_0 ;
  wire \lockBoardReg[27]_i_1_n_0 ;
  wire \lockBoardReg[27]_i_2_n_0 ;
  wire \lockBoardReg[27]_i_3_n_0 ;
  wire \lockBoardReg[28]_i_1_n_0 ;
  wire \lockBoardReg[28]_i_2_n_0 ;
  wire \lockBoardReg[28]_i_3_n_0 ;
  wire \lockBoardReg[29]_i_1_n_0 ;
  wire \lockBoardReg[29]_i_2_n_0 ;
  wire \lockBoardReg[29]_i_3_n_0 ;
  wire \lockBoardReg[29]_i_4_n_0 ;
  wire \lockBoardReg[2]_i_1_n_0 ;
  wire \lockBoardReg[2]_i_2_n_0 ;
  wire \lockBoardReg[2]_i_3_n_0 ;
  wire \lockBoardReg[30]_i_1_n_0 ;
  wire \lockBoardReg[30]_i_2_n_0 ;
  wire \lockBoardReg[30]_i_3_n_0 ;
  wire \lockBoardReg[31]_i_1_n_0 ;
  wire \lockBoardReg[31]_i_2_n_0 ;
  wire \lockBoardReg[31]_i_3_n_0 ;
  wire \lockBoardReg[31]_i_4_n_0 ;
  wire \lockBoardReg[32]_i_1_n_0 ;
  wire \lockBoardReg[32]_i_2_n_0 ;
  wire \lockBoardReg[32]_i_3_n_0 ;
  wire \lockBoardReg[33]_i_1_n_0 ;
  wire \lockBoardReg[33]_i_2_n_0 ;
  wire \lockBoardReg[33]_i_3_n_0 ;
  wire \lockBoardReg[34]_i_1_n_0 ;
  wire \lockBoardReg[34]_i_2_n_0 ;
  wire \lockBoardReg[34]_i_3_n_0 ;
  wire \lockBoardReg[35]_i_1_n_0 ;
  wire \lockBoardReg[35]_i_2_n_0 ;
  wire \lockBoardReg[35]_i_3_n_0 ;
  wire \lockBoardReg[36]_i_1_n_0 ;
  wire \lockBoardReg[36]_i_2_n_0 ;
  wire \lockBoardReg[36]_i_3_n_0 ;
  wire \lockBoardReg[37]_i_1_n_0 ;
  wire \lockBoardReg[37]_i_2_n_0 ;
  wire \lockBoardReg[37]_i_3_n_0 ;
  wire \lockBoardReg[38]_i_1_n_0 ;
  wire \lockBoardReg[38]_i_2_n_0 ;
  wire \lockBoardReg[38]_i_3_n_0 ;
  wire \lockBoardReg[39]_i_1_n_0 ;
  wire \lockBoardReg[39]_i_2_n_0 ;
  wire \lockBoardReg[39]_i_3_n_0 ;
  wire \lockBoardReg[39]_i_4_n_0 ;
  wire \lockBoardReg[3]_i_1_n_0 ;
  wire \lockBoardReg[3]_i_2_n_0 ;
  wire \lockBoardReg[3]_i_3_n_0 ;
  wire \lockBoardReg[40]_i_1_n_0 ;
  wire \lockBoardReg[40]_i_2_n_0 ;
  wire \lockBoardReg[40]_i_3_n_0 ;
  wire \lockBoardReg[41]_i_1_n_0 ;
  wire \lockBoardReg[41]_i_2_n_0 ;
  wire \lockBoardReg[41]_i_3_n_0 ;
  wire \lockBoardReg[42]_i_1_n_0 ;
  wire \lockBoardReg[42]_i_2_n_0 ;
  wire \lockBoardReg[42]_i_3_n_0 ;
  wire \lockBoardReg[43]_i_1_n_0 ;
  wire \lockBoardReg[43]_i_2_n_0 ;
  wire \lockBoardReg[43]_i_3_n_0 ;
  wire \lockBoardReg[44]_i_1_n_0 ;
  wire \lockBoardReg[44]_i_2_n_0 ;
  wire \lockBoardReg[44]_i_3_n_0 ;
  wire \lockBoardReg[45]_i_1_n_0 ;
  wire \lockBoardReg[45]_i_2_n_0 ;
  wire \lockBoardReg[45]_i_3_n_0 ;
  wire \lockBoardReg[46]_i_1_n_0 ;
  wire \lockBoardReg[46]_i_2_n_0 ;
  wire \lockBoardReg[46]_i_3_n_0 ;
  wire \lockBoardReg[47]_i_1_n_0 ;
  wire \lockBoardReg[47]_i_2_n_0 ;
  wire \lockBoardReg[47]_i_3_n_0 ;
  wire \lockBoardReg[47]_i_4_n_0 ;
  wire \lockBoardReg[48]_i_1_n_0 ;
  wire \lockBoardReg[48]_i_2_n_0 ;
  wire \lockBoardReg[48]_i_3_n_0 ;
  wire \lockBoardReg[49]_i_1_n_0 ;
  wire \lockBoardReg[49]_i_2_n_0 ;
  wire \lockBoardReg[49]_i_3_n_0 ;
  wire \lockBoardReg[49]_i_4_n_0 ;
  wire \lockBoardReg[4]_i_1_n_0 ;
  wire \lockBoardReg[4]_i_2_n_0 ;
  wire \lockBoardReg[4]_i_3_n_0 ;
  wire \lockBoardReg[50]_i_1_n_0 ;
  wire \lockBoardReg[50]_i_2_n_0 ;
  wire \lockBoardReg[50]_i_3_n_0 ;
  wire \lockBoardReg[51]_i_1_n_0 ;
  wire \lockBoardReg[51]_i_2_n_0 ;
  wire \lockBoardReg[51]_i_3_n_0 ;
  wire \lockBoardReg[52]_i_1_n_0 ;
  wire \lockBoardReg[52]_i_2_n_0 ;
  wire \lockBoardReg[52]_i_3_n_0 ;
  wire \lockBoardReg[53]_i_1_n_0 ;
  wire \lockBoardReg[53]_i_2_n_0 ;
  wire \lockBoardReg[53]_i_3_n_0 ;
  wire \lockBoardReg[54]_i_1_n_0 ;
  wire \lockBoardReg[54]_i_2_n_0 ;
  wire \lockBoardReg[54]_i_3_n_0 ;
  wire \lockBoardReg[55]_i_1_n_0 ;
  wire \lockBoardReg[55]_i_2_n_0 ;
  wire \lockBoardReg[55]_i_3_n_0 ;
  wire \lockBoardReg[56]_i_1_n_0 ;
  wire \lockBoardReg[56]_i_2_n_0 ;
  wire \lockBoardReg[56]_i_3_n_0 ;
  wire \lockBoardReg[57]_i_1_n_0 ;
  wire \lockBoardReg[57]_i_2_n_0 ;
  wire \lockBoardReg[57]_i_3_n_0 ;
  wire \lockBoardReg[58]_i_1_n_0 ;
  wire \lockBoardReg[58]_i_2_n_0 ;
  wire \lockBoardReg[58]_i_3_n_0 ;
  wire \lockBoardReg[59]_i_1_n_0 ;
  wire \lockBoardReg[59]_i_2_n_0 ;
  wire \lockBoardReg[59]_i_3_n_0 ;
  wire \lockBoardReg[59]_i_4_n_0 ;
  wire \lockBoardReg[5]_i_1_n_0 ;
  wire \lockBoardReg[5]_i_2_n_0 ;
  wire \lockBoardReg[5]_i_3_n_0 ;
  wire \lockBoardReg[60]_i_1_n_0 ;
  wire \lockBoardReg[60]_i_2_n_0 ;
  wire \lockBoardReg[60]_i_3_n_0 ;
  wire \lockBoardReg[61]_i_1_n_0 ;
  wire \lockBoardReg[61]_i_2_n_0 ;
  wire \lockBoardReg[61]_i_3_n_0 ;
  wire \lockBoardReg[62]_i_1_n_0 ;
  wire \lockBoardReg[62]_i_2_n_0 ;
  wire \lockBoardReg[62]_i_3_n_0 ;
  wire \lockBoardReg[63]_i_1_n_0 ;
  wire \lockBoardReg[63]_i_2_n_0 ;
  wire \lockBoardReg[63]_i_3_n_0 ;
  wire \lockBoardReg[63]_i_4_n_0 ;
  wire \lockBoardReg[64]_i_1_n_0 ;
  wire \lockBoardReg[64]_i_2_n_0 ;
  wire \lockBoardReg[64]_i_3_n_0 ;
  wire \lockBoardReg[65]_i_1_n_0 ;
  wire \lockBoardReg[65]_i_2_n_0 ;
  wire \lockBoardReg[65]_i_3_n_0 ;
  wire \lockBoardReg[66]_i_1_n_0 ;
  wire \lockBoardReg[66]_i_2_n_0 ;
  wire \lockBoardReg[66]_i_3_n_0 ;
  wire \lockBoardReg[67]_i_1_n_0 ;
  wire \lockBoardReg[67]_i_2_n_0 ;
  wire \lockBoardReg[67]_i_3_n_0 ;
  wire \lockBoardReg[68]_i_1_n_0 ;
  wire \lockBoardReg[68]_i_2_n_0 ;
  wire \lockBoardReg[68]_i_3_n_0 ;
  wire \lockBoardReg[69]_i_1_n_0 ;
  wire \lockBoardReg[69]_i_2_n_0 ;
  wire \lockBoardReg[69]_i_3_n_0 ;
  wire \lockBoardReg[69]_i_4_n_0 ;
  wire \lockBoardReg[69]_i_5_n_0 ;
  wire \lockBoardReg[6]_i_1_n_0 ;
  wire \lockBoardReg[6]_i_2_n_0 ;
  wire \lockBoardReg[6]_i_3_n_0 ;
  wire \lockBoardReg[70]_i_1_n_0 ;
  wire \lockBoardReg[70]_i_2_n_0 ;
  wire \lockBoardReg[70]_i_3_n_0 ;
  wire \lockBoardReg[71]_i_1_n_0 ;
  wire \lockBoardReg[71]_i_2_n_0 ;
  wire \lockBoardReg[71]_i_3_n_0 ;
  wire \lockBoardReg[72]_i_1_n_0 ;
  wire \lockBoardReg[72]_i_2_n_0 ;
  wire \lockBoardReg[72]_i_3_n_0 ;
  wire \lockBoardReg[73]_i_1_n_0 ;
  wire \lockBoardReg[73]_i_2_n_0 ;
  wire \lockBoardReg[73]_i_3_n_0 ;
  wire \lockBoardReg[74]_i_1_n_0 ;
  wire \lockBoardReg[74]_i_2_n_0 ;
  wire \lockBoardReg[74]_i_3_n_0 ;
  wire \lockBoardReg[75]_i_1_n_0 ;
  wire \lockBoardReg[75]_i_2_n_0 ;
  wire \lockBoardReg[75]_i_3_n_0 ;
  wire \lockBoardReg[76]_i_1_n_0 ;
  wire \lockBoardReg[76]_i_2_n_0 ;
  wire \lockBoardReg[76]_i_3_n_0 ;
  wire \lockBoardReg[77]_i_1_n_0 ;
  wire \lockBoardReg[77]_i_2_n_0 ;
  wire \lockBoardReg[77]_i_3_n_0 ;
  wire \lockBoardReg[78]_i_1_n_0 ;
  wire \lockBoardReg[78]_i_2_n_0 ;
  wire \lockBoardReg[78]_i_3_n_0 ;
  wire \lockBoardReg[79]_i_1_n_0 ;
  wire \lockBoardReg[79]_i_2_n_0 ;
  wire \lockBoardReg[79]_i_3_n_0 ;
  wire \lockBoardReg[79]_i_4_n_0 ;
  wire \lockBoardReg[79]_i_5_n_0 ;
  wire \lockBoardReg[79]_i_6_n_0 ;
  wire \lockBoardReg[7]_i_1_n_0 ;
  wire \lockBoardReg[7]_i_2_n_0 ;
  wire \lockBoardReg[7]_i_3_n_0 ;
  wire \lockBoardReg[80]_i_1_n_0 ;
  wire \lockBoardReg[80]_i_2_n_0 ;
  wire \lockBoardReg[80]_i_3_n_0 ;
  wire \lockBoardReg[81]_i_1_n_0 ;
  wire \lockBoardReg[81]_i_2_n_0 ;
  wire \lockBoardReg[81]_i_3_n_0 ;
  wire \lockBoardReg[82]_i_1_n_0 ;
  wire \lockBoardReg[82]_i_2_n_0 ;
  wire \lockBoardReg[82]_i_3_n_0 ;
  wire \lockBoardReg[83]_i_1_n_0 ;
  wire \lockBoardReg[83]_i_2_n_0 ;
  wire \lockBoardReg[83]_i_3_n_0 ;
  wire \lockBoardReg[84]_i_1_n_0 ;
  wire \lockBoardReg[84]_i_2_n_0 ;
  wire \lockBoardReg[84]_i_3_n_0 ;
  wire \lockBoardReg[85]_i_1_n_0 ;
  wire \lockBoardReg[85]_i_2_n_0 ;
  wire \lockBoardReg[85]_i_3_n_0 ;
  wire \lockBoardReg[86]_i_1_n_0 ;
  wire \lockBoardReg[86]_i_2_n_0 ;
  wire \lockBoardReg[86]_i_3_n_0 ;
  wire \lockBoardReg[87]_i_1_n_0 ;
  wire \lockBoardReg[87]_i_2_n_0 ;
  wire \lockBoardReg[87]_i_3_n_0 ;
  wire \lockBoardReg[88]_i_1_n_0 ;
  wire \lockBoardReg[88]_i_2_n_0 ;
  wire \lockBoardReg[88]_i_3_n_0 ;
  wire \lockBoardReg[89]_i_1_n_0 ;
  wire \lockBoardReg[89]_i_2_n_0 ;
  wire \lockBoardReg[89]_i_3_n_0 ;
  wire \lockBoardReg[89]_i_4_n_0 ;
  wire \lockBoardReg[8]_i_1_n_0 ;
  wire \lockBoardReg[8]_i_2_n_0 ;
  wire \lockBoardReg[8]_i_3_n_0 ;
  wire \lockBoardReg[90]_i_1_n_0 ;
  wire \lockBoardReg[90]_i_2_n_0 ;
  wire \lockBoardReg[90]_i_3_n_0 ;
  wire \lockBoardReg[91]_i_1_n_0 ;
  wire \lockBoardReg[91]_i_2_n_0 ;
  wire \lockBoardReg[91]_i_3_n_0 ;
  wire \lockBoardReg[92]_i_1_n_0 ;
  wire \lockBoardReg[92]_i_2_n_0 ;
  wire \lockBoardReg[92]_i_3_n_0 ;
  wire \lockBoardReg[93]_i_1_n_0 ;
  wire \lockBoardReg[93]_i_2_n_0 ;
  wire \lockBoardReg[93]_i_3_n_0 ;
  wire \lockBoardReg[94]_i_1_n_0 ;
  wire \lockBoardReg[94]_i_2_n_0 ;
  wire \lockBoardReg[94]_i_3_n_0 ;
  wire \lockBoardReg[95]_i_1_n_0 ;
  wire \lockBoardReg[95]_i_2_n_0 ;
  wire \lockBoardReg[95]_i_3_n_0 ;
  wire \lockBoardReg[95]_i_4_n_0 ;
  wire \lockBoardReg[96]_i_1_n_0 ;
  wire \lockBoardReg[96]_i_2_n_0 ;
  wire \lockBoardReg[96]_i_3_n_0 ;
  wire \lockBoardReg[97]_i_1_n_0 ;
  wire \lockBoardReg[97]_i_2_n_0 ;
  wire \lockBoardReg[97]_i_3_n_0 ;
  wire \lockBoardReg[98]_i_1_n_0 ;
  wire \lockBoardReg[98]_i_2_n_0 ;
  wire \lockBoardReg[98]_i_3_n_0 ;
  wire \lockBoardReg[99]_i_1_n_0 ;
  wire \lockBoardReg[99]_i_2_n_0 ;
  wire \lockBoardReg[99]_i_3_n_0 ;
  wire \lockBoardReg[99]_i_4_n_0 ;
  wire \lockBoardReg[9]_i_1_n_0 ;
  wire \lockBoardReg[9]_i_2_n_0 ;
  wire \lockBoardReg[9]_i_3_n_0 ;
  wire \lockBoardReg[9]_i_4_n_0 ;
  wire lockFilledReg_i_10_n_0;
  wire lockFilledReg_i_11_n_0;
  wire lockFilledReg_i_12_n_0;
  wire lockFilledReg_i_13_n_0;
  wire lockFilledReg_i_14_n_0;
  wire lockFilledReg_i_15_n_0;
  wire lockFilledReg_i_16_n_0;
  wire lockFilledReg_i_17_n_0;
  wire lockFilledReg_i_18_n_0;
  wire lockFilledReg_i_19_n_0;
  wire lockFilledReg_i_20_n_0;
  wire lockFilledReg_i_21_n_0;
  wire lockFilledReg_i_22_n_0;
  wire lockFilledReg_i_23_n_0;
  wire lockFilledReg_i_24_n_0;
  wire lockFilledReg_i_25_n_0;
  wire lockFilledReg_i_26_n_0;
  wire lockFilledReg_i_27_n_0;
  wire lockFilledReg_i_2_n_0;
  wire lockFilledReg_i_3_n_0;
  wire lockFilledReg_i_5_n_0;
  wire lockFilledReg_i_7_n_0;
  wire lockFilledReg_i_8_n_0;
  wire lockFilledReg_i_9_n_0;
  wire lockFilledReg_reg_i_6_n_0;
  wire lockFilledReg_reg_n_0;
  wire [0:0]lockIndexReg;
  wire \lockIndexReg[0]_i_1_n_0 ;
  wire \lockIndexReg[1]_i_1_n_0 ;
  wire \lockIndexReg[2]_i_1_n_0 ;
  wire \lockIndexReg[3]_i_2_n_0 ;
  wire \lockIndexReg[3]_i_3_n_0 ;
  wire \lockIndexReg_reg_n_0_[0] ;
  wire \lockIndexReg_reg_n_0_[1] ;
  wire \lockIndexReg_reg_n_0_[2] ;
  wire \lockIndexReg_reg_n_0_[3] ;
  wire \lockPieceReg_reg_n_0_[0] ;
  wire \lockPieceReg_reg_n_0_[1] ;
  wire \lockPieceReg_reg_n_0_[2] ;
  wire \lockRotationReg[1]_i_2_n_0 ;
  wire \lockRotationReg_reg_n_0_[0] ;
  wire \lockRotationReg_reg_n_0_[1] ;
  wire [0:0]lockXReg;
  wire \lockXReg_reg_n_0_[0] ;
  wire \lockXReg_reg_n_0_[1] ;
  wire \lockXReg_reg_n_0_[2] ;
  wire \lockXReg_reg_n_0_[3] ;
  wire \lockXReg_reg_n_0_[4] ;
  wire [0:0]lockYReg;
  wire \lockYReg[0]_i_1_n_0 ;
  wire \lockYReg[1]_i_1_n_0 ;
  wire \lockYReg[2]_i_1_n_0 ;
  wire \lockYReg[3]_i_1_n_0 ;
  wire \lockYReg[4]_i_2_n_0 ;
  wire \lockYReg[4]_i_3_n_0 ;
  wire \lockYReg_reg_n_0_[0] ;
  wire \lockYReg_reg_n_0_[1] ;
  wire \lockYReg_reg_n_0_[2] ;
  wire \lockYReg_reg_n_0_[3] ;
  wire \lockYReg_reg_n_0_[4] ;
  wire menuChoiceReg;
  wire menuChoiceReg_i_1_n_0;
  wire menuChoiceReg_i_2_n_0;
  wire menuChoiceReg_i_4_n_0;
  wire menuChoiceReg_i_5_n_0;
  wire menuChoiceReg_reg_0;
  wire menuLeftPendingReg_i_1_n_0;
  wire menuLeftPendingReg_reg_n_0;
  wire menuRightPendingReg_i_1_n_0;
  wire menuRightPendingReg_i_2_n_0;
  wire menuRightPendingReg_i_3_n_0;
  wire menuRightPendingReg_i_4_n_0;
  wire menuRightPendingReg_i_5_n_0;
  wire menuRightPendingReg_i_6_n_0;
  wire menuRightPendingReg_i_7_n_0;
  wire menuRightPendingReg_i_8_n_0;
  wire menuRightPendingReg_i_9_n_0;
  wire menuRightPendingReg_reg_n_0;
  wire menuSelectPendingReg_i_1_n_0;
  wire menuSelectPendingReg_i_2_n_0;
  wire menuSelectPendingReg_i_3_n_0;
  wire menuSelectPendingReg_i_4_n_0;
  wire menuSelectPendingReg_i_5_n_0;
  wire menuSelectPendingReg_i_6_n_0;
  wire menuSelectPendingReg_i_7_n_0;
  wire menuSelectPendingReg_i_8_n_0;
  wire menuSelectPendingReg_i_9_n_0;
  wire menuSelectPendingReg_reg_n_0;
  wire menu_left;
  wire menu_right;
  wire menu_select;
  wire moveLeftPendingReg;
  wire moveLeftPendingReg_i_1_n_0;
  wire moveLeftPendingReg_i_2_n_0;
  wire moveLeftPendingReg_reg_n_0;
  wire moveRightPendingReg;
  wire moveRightPendingReg_i_1_n_0;
  wire moveRightPendingReg_i_2_n_0;
  wire moveRightPendingReg_reg_n_0;
  wire move_left;
  wire move_right;
  wire [7:1]occ_index;
  wire [7:2]occ_index0;
  wire p_0_in;
  wire pauseTogglePendingReg_i_1_n_0;
  wire pauseTogglePendingReg_i_2_n_0;
  wire pauseTogglePendingReg_i_3_n_0;
  wire pauseTogglePendingReg_i_4_n_0;
  wire pauseTogglePendingReg_i_5_n_0;
  wire pauseTogglePendingReg_i_6_n_0;
  wire pauseTogglePendingReg_i_7_n_0;
  wire pauseTogglePendingReg_i_8_n_0;
  wire pauseTogglePendingReg_reg_n_0;
  wire pause_toggle;
  wire [2:0]queue_current;
  wire rotateCwPendingReg_i_1_n_0;
  wire rotateCwPendingReg_i_2_n_0;
  wire rotateCwPendingReg_i_3_n_0;
  wire rotateCwPendingReg_i_4_n_0;
  wire rotateCwPendingReg_i_5_n_0;
  wire rotateCwPendingReg_i_6_n_0;
  wire rotateCwPendingReg_reg_n_0;
  wire rotate_cw;
  wire \rowKeepReg[0]_i_1_n_0 ;
  wire \rowKeepReg[0]_i_2_n_0 ;
  wire \rowKeepReg[0]_i_3_n_0 ;
  wire \rowKeepReg[0]_i_4_n_0 ;
  wire \rowKeepReg[0]_i_5_n_0 ;
  wire \rowKeepReg[0]_i_6_n_0 ;
  wire \rowKeepReg[10]_i_1_n_0 ;
  wire \rowKeepReg[10]_i_2_n_0 ;
  wire \rowKeepReg[11]_i_1_n_0 ;
  wire \rowKeepReg[11]_i_2_n_0 ;
  wire \rowKeepReg[12]_i_1_n_0 ;
  wire \rowKeepReg[12]_i_2_n_0 ;
  wire \rowKeepReg[13]_i_1_n_0 ;
  wire \rowKeepReg[13]_i_2_n_0 ;
  wire \rowKeepReg[14]_i_1_n_0 ;
  wire \rowKeepReg[14]_i_2_n_0 ;
  wire \rowKeepReg[14]_i_3_n_0 ;
  wire \rowKeepReg[15]_i_1_n_0 ;
  wire \rowKeepReg[15]_i_2_n_0 ;
  wire \rowKeepReg[16]_i_1_n_0 ;
  wire \rowKeepReg[16]_i_2_n_0 ;
  wire \rowKeepReg[17]_i_1_n_0 ;
  wire \rowKeepReg[17]_i_2_n_0 ;
  wire \rowKeepReg[18]_i_1_n_0 ;
  wire \rowKeepReg[18]_i_2_n_0 ;
  wire \rowKeepReg[19]_i_1_n_0 ;
  wire \rowKeepReg[19]_i_2_n_0 ;
  wire \rowKeepReg[1]_i_1_n_0 ;
  wire \rowKeepReg[1]_i_2_n_0 ;
  wire \rowKeepReg[20]_i_1_n_0 ;
  wire \rowKeepReg[20]_i_2_n_0 ;
  wire \rowKeepReg[21]_i_1_n_0 ;
  wire \rowKeepReg[21]_i_2_n_0 ;
  wire \rowKeepReg[2]_i_1_n_0 ;
  wire \rowKeepReg[2]_i_2_n_0 ;
  wire \rowKeepReg[3]_i_1_n_0 ;
  wire \rowKeepReg[3]_i_2_n_0 ;
  wire \rowKeepReg[4]_i_1_n_0 ;
  wire \rowKeepReg[4]_i_2_n_0 ;
  wire \rowKeepReg[5]_i_1_n_0 ;
  wire \rowKeepReg[5]_i_2_n_0 ;
  wire \rowKeepReg[6]_i_1_n_0 ;
  wire \rowKeepReg[6]_i_2_n_0 ;
  wire \rowKeepReg[6]_i_3_n_0 ;
  wire \rowKeepReg[7]_i_1_n_0 ;
  wire \rowKeepReg[7]_i_2_n_0 ;
  wire \rowKeepReg[8]_i_1_n_0 ;
  wire \rowKeepReg[8]_i_2_n_0 ;
  wire \rowKeepReg[9]_i_1_n_0 ;
  wire \rowKeepReg[9]_i_2_n_0 ;
  wire \rowKeepReg_reg_n_0_[0] ;
  wire \rowKeepReg_reg_n_0_[10] ;
  wire \rowKeepReg_reg_n_0_[11] ;
  wire \rowKeepReg_reg_n_0_[12] ;
  wire \rowKeepReg_reg_n_0_[13] ;
  wire \rowKeepReg_reg_n_0_[14] ;
  wire \rowKeepReg_reg_n_0_[15] ;
  wire \rowKeepReg_reg_n_0_[16] ;
  wire \rowKeepReg_reg_n_0_[17] ;
  wire \rowKeepReg_reg_n_0_[18] ;
  wire \rowKeepReg_reg_n_0_[19] ;
  wire \rowKeepReg_reg_n_0_[1] ;
  wire \rowKeepReg_reg_n_0_[20] ;
  wire \rowKeepReg_reg_n_0_[21] ;
  wire \rowKeepReg_reg_n_0_[2] ;
  wire \rowKeepReg_reg_n_0_[3] ;
  wire \rowKeepReg_reg_n_0_[4] ;
  wire \rowKeepReg_reg_n_0_[5] ;
  wire \rowKeepReg_reg_n_0_[6] ;
  wire \rowKeepReg_reg_n_0_[7] ;
  wire \rowKeepReg_reg_n_0_[8] ;
  wire \rowKeepReg_reg_n_0_[9] ;
  wire [0:0]rowScanReg;
  wire \rowScanReg[0]_i_1_n_0 ;
  wire \rowScanReg[1]_i_1_n_0 ;
  wire \rowScanReg[2]_i_1_n_0 ;
  wire \rowScanReg[3]_i_1_n_0 ;
  wire \rowScanReg[3]_i_2_n_0 ;
  wire \rowScanReg[4]_i_2_n_0 ;
  wire \rowScanReg[4]_i_3_n_0 ;
  wire \rowScanReg[4]_i_4_n_0 ;
  wire \rowScanReg[4]_i_5_n_0 ;
  wire \rowScanReg_reg_n_0_[0] ;
  wire \rowScanReg_reg_n_0_[1] ;
  wire \rowScanReg_reg_n_0_[2] ;
  wire \rowScanReg_reg_n_0_[3] ;
  wire \rowScanReg_reg_n_0_[4] ;
  wire [0:0]rowWriteReg;
  wire \rowWriteReg[0]_i_1_n_0 ;
  wire \rowWriteReg[0]_i_2_n_0 ;
  wire \rowWriteReg[1]_i_1_n_0 ;
  wire \rowWriteReg[2]_i_1_n_0 ;
  wire \rowWriteReg[3]_i_1_n_0 ;
  wire \rowWriteReg[4]_i_10_n_0 ;
  wire \rowWriteReg[4]_i_11_n_0 ;
  wire \rowWriteReg[4]_i_12_n_0 ;
  wire \rowWriteReg[4]_i_13_n_0 ;
  wire \rowWriteReg[4]_i_14_n_0 ;
  wire \rowWriteReg[4]_i_2_n_0 ;
  wire \rowWriteReg[4]_i_3_n_0 ;
  wire \rowWriteReg[4]_i_4_n_0 ;
  wire \rowWriteReg[4]_i_5_n_0 ;
  wire \rowWriteReg[4]_i_6_n_0 ;
  wire \rowWriteReg[4]_i_9_n_0 ;
  wire \rowWriteReg_reg[4]_i_7_n_0 ;
  wire \rowWriteReg_reg[4]_i_8_n_0 ;
  wire \rowWriteReg_reg_n_0_[0] ;
  wire \rowWriteReg_reg_n_0_[1] ;
  wire \rowWriteReg_reg_n_0_[2] ;
  wire \rowWriteReg_reg_n_0_[3] ;
  wire \rowWriteReg_reg_n_0_[4] ;
  wire rst;
  wire [0:0]scoreAddReg;
  wire [15:0]scoreAddReg0;
  wire scoreAddReg1;
  wire \scoreAddReg[0]_i_1_n_0 ;
  wire \scoreAddReg[10]_i_1_n_0 ;
  wire \scoreAddReg[11]_i_1_n_0 ;
  wire \scoreAddReg[11]_i_3_n_0 ;
  wire \scoreAddReg[11]_i_4_n_0 ;
  wire \scoreAddReg[12]_i_1_n_0 ;
  wire \scoreAddReg[13]_i_1_n_0 ;
  wire \scoreAddReg[14]_i_1_n_0 ;
  wire \scoreAddReg[15]_i_11_n_0 ;
  wire \scoreAddReg[15]_i_12_n_0 ;
  wire \scoreAddReg[15]_i_13_n_0 ;
  wire \scoreAddReg[15]_i_14_n_0 ;
  wire \scoreAddReg[15]_i_15_n_0 ;
  wire \scoreAddReg[15]_i_16_n_0 ;
  wire \scoreAddReg[15]_i_17_n_0 ;
  wire \scoreAddReg[15]_i_18_n_0 ;
  wire \scoreAddReg[15]_i_19_n_0 ;
  wire \scoreAddReg[15]_i_20_n_0 ;
  wire \scoreAddReg[15]_i_21_n_0 ;
  wire \scoreAddReg[15]_i_22_n_0 ;
  wire \scoreAddReg[15]_i_23_n_0 ;
  wire \scoreAddReg[15]_i_24_n_0 ;
  wire \scoreAddReg[15]_i_25_n_0 ;
  wire \scoreAddReg[15]_i_26_n_0 ;
  wire \scoreAddReg[15]_i_2_n_0 ;
  wire \scoreAddReg[15]_i_3_n_0 ;
  wire \scoreAddReg[15]_i_4_n_0 ;
  wire \scoreAddReg[15]_i_5_n_0 ;
  wire \scoreAddReg[15]_i_8_n_0 ;
  wire \scoreAddReg[15]_i_9_n_0 ;
  wire \scoreAddReg[1]_i_1_n_0 ;
  wire \scoreAddReg[2]_i_1_n_0 ;
  wire \scoreAddReg[3]_i_1_n_0 ;
  wire \scoreAddReg[3]_i_3_n_0 ;
  wire \scoreAddReg[3]_i_4_n_0 ;
  wire \scoreAddReg[3]_i_5_n_0 ;
  wire \scoreAddReg[3]_i_6_n_0 ;
  wire \scoreAddReg[4]_i_1_n_0 ;
  wire \scoreAddReg[5]_i_1_n_0 ;
  wire \scoreAddReg[6]_i_1_n_0 ;
  wire \scoreAddReg[7]_i_1_n_0 ;
  wire \scoreAddReg[7]_i_3_n_0 ;
  wire \scoreAddReg[7]_i_4_n_0 ;
  wire \scoreAddReg[7]_i_5_n_0 ;
  wire \scoreAddReg[7]_i_6_n_0 ;
  wire \scoreAddReg[8]_i_1_n_0 ;
  wire \scoreAddReg[9]_i_1_n_0 ;
  wire \scoreAddReg_reg[11]_i_2_n_0 ;
  wire \scoreAddReg_reg[11]_i_2_n_1 ;
  wire \scoreAddReg_reg[11]_i_2_n_2 ;
  wire \scoreAddReg_reg[11]_i_2_n_3 ;
  wire \scoreAddReg_reg[15]_i_10_n_0 ;
  wire \scoreAddReg_reg[15]_i_10_n_1 ;
  wire \scoreAddReg_reg[15]_i_10_n_2 ;
  wire \scoreAddReg_reg[15]_i_10_n_3 ;
  wire \scoreAddReg_reg[15]_i_6_n_1 ;
  wire \scoreAddReg_reg[15]_i_6_n_2 ;
  wire \scoreAddReg_reg[15]_i_6_n_3 ;
  wire \scoreAddReg_reg[15]_i_7_n_1 ;
  wire \scoreAddReg_reg[15]_i_7_n_2 ;
  wire \scoreAddReg_reg[15]_i_7_n_3 ;
  wire \scoreAddReg_reg[3]_i_2_n_0 ;
  wire \scoreAddReg_reg[3]_i_2_n_1 ;
  wire \scoreAddReg_reg[3]_i_2_n_2 ;
  wire \scoreAddReg_reg[3]_i_2_n_3 ;
  wire \scoreAddReg_reg[7]_i_2_n_0 ;
  wire \scoreAddReg_reg[7]_i_2_n_1 ;
  wire \scoreAddReg_reg[7]_i_2_n_2 ;
  wire \scoreAddReg_reg[7]_i_2_n_3 ;
  wire \scoreAddReg_reg_n_0_[0] ;
  wire \scoreAddReg_reg_n_0_[10] ;
  wire \scoreAddReg_reg_n_0_[11] ;
  wire \scoreAddReg_reg_n_0_[12] ;
  wire \scoreAddReg_reg_n_0_[13] ;
  wire \scoreAddReg_reg_n_0_[14] ;
  wire \scoreAddReg_reg_n_0_[15] ;
  wire \scoreAddReg_reg_n_0_[1] ;
  wire \scoreAddReg_reg_n_0_[2] ;
  wire \scoreAddReg_reg_n_0_[3] ;
  wire \scoreAddReg_reg_n_0_[4] ;
  wire \scoreAddReg_reg_n_0_[5] ;
  wire \scoreAddReg_reg_n_0_[6] ;
  wire \scoreAddReg_reg_n_0_[7] ;
  wire \scoreAddReg_reg_n_0_[8] ;
  wire \scoreAddReg_reg_n_0_[9] ;
  wire \scoreBaseReg[0]_i_1_n_0 ;
  wire \scoreBaseReg[2]_i_1_n_0 ;
  wire \scoreBaseReg[3]_i_1_n_0 ;
  wire \scoreBaseReg[5]_i_1_n_0 ;
  wire \scoreBaseReg[5]_i_2_n_0 ;
  wire \scoreBaseReg[6]_i_1_n_0 ;
  wire \scoreBaseReg[7]_i_1_n_0 ;
  wire \scoreBaseReg[7]_i_2_n_0 ;
  wire \scoreBaseReg[8]_i_1_n_0 ;
  wire \scoreBaseReg[8]_i_2_n_0 ;
  wire \scoreBaseReg[9]_i_1_n_0 ;
  wire \scoreBaseReg[9]_i_2_n_0 ;
  wire \scoreBaseReg_reg_n_0_[0] ;
  wire \scoreBaseReg_reg_n_0_[2] ;
  wire \scoreBaseReg_reg_n_0_[3] ;
  wire \scoreBaseReg_reg_n_0_[5] ;
  wire \scoreBaseReg_reg_n_0_[6] ;
  wire \scoreBaseReg_reg_n_0_[7] ;
  wire \scoreBaseReg_reg_n_0_[8] ;
  wire \scoreBaseReg_reg_n_0_[9] ;
  wire [0:0]scoreReg;
  wire [15:0]scoreReg0;
  wire scoreReg1;
  wire \scoreReg[0]_i_1_n_0 ;
  wire \scoreReg[10]_i_1_n_0 ;
  wire \scoreReg[11]_i_1_n_0 ;
  wire \scoreReg[11]_i_3_n_0 ;
  wire \scoreReg[11]_i_4_n_0 ;
  wire \scoreReg[11]_i_5_n_0 ;
  wire \scoreReg[11]_i_6_n_0 ;
  wire \scoreReg[12]_i_1_n_0 ;
  wire \scoreReg[13]_i_1_n_0 ;
  wire \scoreReg[14]_i_1_n_0 ;
  wire \scoreReg[15]_i_11_n_0 ;
  wire \scoreReg[15]_i_12_n_0 ;
  wire \scoreReg[15]_i_13_n_0 ;
  wire \scoreReg[15]_i_14_n_0 ;
  wire \scoreReg[15]_i_15_n_0 ;
  wire \scoreReg[15]_i_16_n_0 ;
  wire \scoreReg[15]_i_17_n_0 ;
  wire \scoreReg[15]_i_18_n_0 ;
  wire \scoreReg[15]_i_19_n_0 ;
  wire \scoreReg[15]_i_20_n_0 ;
  wire \scoreReg[15]_i_21_n_0 ;
  wire \scoreReg[15]_i_22_n_0 ;
  wire \scoreReg[15]_i_23_n_0 ;
  wire \scoreReg[15]_i_24_n_0 ;
  wire \scoreReg[15]_i_25_n_0 ;
  wire \scoreReg[15]_i_26_n_0 ;
  wire \scoreReg[15]_i_27_n_0 ;
  wire \scoreReg[15]_i_28_n_0 ;
  wire \scoreReg[15]_i_29_n_0 ;
  wire \scoreReg[15]_i_2_n_0 ;
  wire \scoreReg[15]_i_30_n_0 ;
  wire \scoreReg[15]_i_31_n_0 ;
  wire \scoreReg[15]_i_3_n_0 ;
  wire \scoreReg[15]_i_4_n_0 ;
  wire \scoreReg[15]_i_8_n_0 ;
  wire \scoreReg[15]_i_9_n_0 ;
  wire \scoreReg[1]_i_1_n_0 ;
  wire \scoreReg[2]_i_1_n_0 ;
  wire \scoreReg[3]_i_1_n_0 ;
  wire \scoreReg[3]_i_3_n_0 ;
  wire \scoreReg[3]_i_4_n_0 ;
  wire \scoreReg[3]_i_5_n_0 ;
  wire \scoreReg[3]_i_6_n_0 ;
  wire \scoreReg[4]_i_1_n_0 ;
  wire \scoreReg[5]_i_1_n_0 ;
  wire \scoreReg[6]_i_1_n_0 ;
  wire \scoreReg[7]_i_1_n_0 ;
  wire \scoreReg[7]_i_3_n_0 ;
  wire \scoreReg[7]_i_4_n_0 ;
  wire \scoreReg[7]_i_5_n_0 ;
  wire \scoreReg[7]_i_6_n_0 ;
  wire \scoreReg[8]_i_1_n_0 ;
  wire \scoreReg[9]_i_1_n_0 ;
  wire \scoreReg_reg[11]_i_2_n_0 ;
  wire \scoreReg_reg[11]_i_2_n_1 ;
  wire \scoreReg_reg[11]_i_2_n_2 ;
  wire \scoreReg_reg[11]_i_2_n_3 ;
  wire \scoreReg_reg[12]_i_2_n_0 ;
  wire \scoreReg_reg[12]_i_2_n_1 ;
  wire \scoreReg_reg[12]_i_2_n_2 ;
  wire \scoreReg_reg[12]_i_2_n_3 ;
  wire \scoreReg_reg[15]_i_10_n_0 ;
  wire \scoreReg_reg[15]_i_10_n_1 ;
  wire \scoreReg_reg[15]_i_10_n_2 ;
  wire \scoreReg_reg[15]_i_10_n_3 ;
  wire \scoreReg_reg[15]_i_5_n_1 ;
  wire \scoreReg_reg[15]_i_5_n_2 ;
  wire \scoreReg_reg[15]_i_5_n_3 ;
  wire \scoreReg_reg[15]_i_6_n_1 ;
  wire \scoreReg_reg[15]_i_6_n_2 ;
  wire \scoreReg_reg[15]_i_6_n_3 ;
  wire \scoreReg_reg[15]_i_7_n_2 ;
  wire \scoreReg_reg[15]_i_7_n_3 ;
  wire \scoreReg_reg[3]_i_2_n_0 ;
  wire \scoreReg_reg[3]_i_2_n_1 ;
  wire \scoreReg_reg[3]_i_2_n_2 ;
  wire \scoreReg_reg[3]_i_2_n_3 ;
  wire \scoreReg_reg[4]_i_2_n_0 ;
  wire \scoreReg_reg[4]_i_2_n_1 ;
  wire \scoreReg_reg[4]_i_2_n_2 ;
  wire \scoreReg_reg[4]_i_2_n_3 ;
  wire \scoreReg_reg[7]_i_2_n_0 ;
  wire \scoreReg_reg[7]_i_2_n_1 ;
  wire \scoreReg_reg[7]_i_2_n_2 ;
  wire \scoreReg_reg[7]_i_2_n_3 ;
  wire \scoreReg_reg[8]_i_2_n_0 ;
  wire \scoreReg_reg[8]_i_2_n_1 ;
  wire \scoreReg_reg[8]_i_2_n_2 ;
  wire \scoreReg_reg[8]_i_2_n_3 ;
  wire [4:0]scoreRepeatReg;
  wire \scoreRepeatReg[0]_i_1_n_0 ;
  wire \scoreRepeatReg[1]_i_1_n_0 ;
  wire \scoreRepeatReg[2]_i_1_n_0 ;
  wire \scoreRepeatReg[3]_i_1_n_0 ;
  wire \scoreRepeatReg[3]_i_2_n_0 ;
  wire \scoreRepeatReg[3]_i_3_n_0 ;
  wire \scoreRepeatReg[4]_i_1_n_0 ;
  wire \scoreRepeatReg[4]_i_2_n_0 ;
  wire \scoreRepeatReg[4]_i_3_n_0 ;
  wire \scoreRepeatReg[4]_i_4_n_0 ;
  wire \scoreRepeatReg[4]_i_5_n_0 ;
  wire \scoreRepeatReg[4]_i_6_n_0 ;
  wire [15:0]score_out;
  wire softDropPendingReg;
  wire softDropPendingReg_i_1_n_0;
  wire softDropPendingReg_i_2_n_0;
  wire softDropPendingReg_i_4_n_0;
  wire softDropPendingReg_reg_n_0;
  wire soft_drop;
  wire [2:0]stateCodeReg;
  wire \stateCodeReg[0]_i_2_n_0 ;
  wire \stateCodeReg[0]_i_3_n_0 ;
  wire \stateCodeReg[0]_i_4_n_0 ;
  wire \stateCodeReg[0]_i_5_n_0 ;
  wire \stateCodeReg[1]_i_1_n_0 ;
  wire \stateCodeReg[1]_i_2_n_0 ;
  wire \stateCodeReg[1]_i_3_n_0 ;
  wire \stateCodeReg[2]_i_2_n_0 ;
  wire \stateCodeReg[2]_i_3_n_0 ;
  wire \stateCodeReg[2]_i_4_n_0 ;
  wire \stateCodeReg[2]_i_5_n_0 ;
  wire [2:0]state_code;
  wire tickGamePendingReg;
  wire tickGamePendingReg_i_1_n_0;
  wire tickGamePendingReg_i_2_n_0;
  wire tickGamePendingReg_i_3_n_0;
  wire tickGamePendingReg_i_5_n_0;
  wire tickGamePendingReg_reg_n_0;
  wire tick_game;
  wire [4:0]y;
  wire [3:0]NLW_checkHitReg_reg_i_105_O_UNCONNECTED;
  wire [3:0]NLW_checkHitReg_reg_i_16_O_UNCONNECTED;
  wire [3:1]NLW_checkHitReg_reg_i_21_CO_UNCONNECTED;
  wire [3:2]NLW_checkHitReg_reg_i_21_O_UNCONNECTED;
  wire [3:0]NLW_checkHitReg_reg_i_31_O_UNCONNECTED;
  wire [3:0]NLW_checkHitReg_reg_i_63_O_UNCONNECTED;
  wire [3:2]NLW_checkHitReg_reg_i_9_CO_UNCONNECTED;
  wire [3:3]NLW_checkHitReg_reg_i_9_O_UNCONNECTED;
  wire [3:0]\NLW_checkXReg_reg[4]_i_15_O_UNCONNECTED ;
  wire [3:2]\NLW_checkXReg_reg[4]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_checkXReg_reg[4]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_checkXReg_reg[4]_i_9_O_UNCONNECTED ;
  wire [3:0]\NLW_clearFlashCountReg_reg[25]_i_14_O_UNCONNECTED ;
  wire [3:3]\NLW_clearFlashCountReg_reg[25]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_clearFlashCountReg_reg[25]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_clearFlashCountReg_reg[25]_i_6_CO_UNCONNECTED ;
  wire [3:1]\NLW_clearFlashCountReg_reg[25]_i_6_O_UNCONNECTED ;
  wire [3:0]\NLW_clearFlashCountReg_reg[25]_i_7_O_UNCONNECTED ;
  wire [3:0]\NLW_gameOverCount_reg[28]_i_13_O_UNCONNECTED ;
  wire [3:3]\NLW_gameOverCount_reg[28]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_gameOverCount_reg[28]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_gameOverCount_reg[28]_i_5_O_UNCONNECTED ;
  wire [3:3]\NLW_hardDropBonusReg_reg[15]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_highScoreReg_reg[15]_i_2_O_UNCONNECTED ;
  wire [3:0]\NLW_highScoreReg_reg[15]_i_3_O_UNCONNECTED ;
  wire [3:1]\NLW_linesReg_reg[9]_i_4_CO_UNCONNECTED ;
  wire [3:2]\NLW_linesReg_reg[9]_i_4_O_UNCONNECTED ;
  wire [3:2]\NLW_lockBitReg_reg[7]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_lockBitReg_reg[7]_i_2_O_UNCONNECTED ;
  wire [3:1]\NLW_lockBitReg_reg[7]_i_8_CO_UNCONNECTED ;
  wire [3:2]\NLW_lockBitReg_reg[7]_i_8_O_UNCONNECTED ;
  wire [3:0]\NLW_scoreAddReg_reg[15]_i_10_O_UNCONNECTED ;
  wire [3:3]\NLW_scoreAddReg_reg[15]_i_6_CO_UNCONNECTED ;
  wire [3:0]\NLW_scoreAddReg_reg[15]_i_7_O_UNCONNECTED ;
  wire [3:0]\NLW_scoreReg_reg[15]_i_10_O_UNCONNECTED ;
  wire [3:0]\NLW_scoreReg_reg[15]_i_5_O_UNCONNECTED ;
  wire [3:3]\NLW_scoreReg_reg[15]_i_6_CO_UNCONNECTED ;
  wire [3:2]\NLW_scoreReg_reg[15]_i_7_CO_UNCONNECTED ;
  wire [3:3]\NLW_scoreReg_reg[15]_i_7_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h1030000010FF1133)) 
    \FSM_sequential_gamePhaseReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[0]_i_3_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(gamePhaseReg[0]),
        .O(gamePhaseReg__0[0]));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_gamePhaseReg[0]_i_2 
       (.I0(gamePhaseReg[2]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1001110110011001)) 
    \FSM_sequential_gamePhaseReg[0]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(\checkModeReg_reg_n_0_[2] ),
        .I3(checkHitReg_reg_n_0),
        .I4(\checkModeReg_reg_n_0_[1] ),
        .I5(\checkModeReg_reg_n_0_[0] ),
        .O(\FSM_sequential_gamePhaseReg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4544454545454545)) 
    \FSM_sequential_gamePhaseReg[1]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[1]_i_2_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[1]_i_3_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_4_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_5_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_6_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h01010101FFCF0000)) 
    \FSM_sequential_gamePhaseReg[1]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg[1]_i_4_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I3(\lockIndexReg[3]_i_3_n_0 ),
        .I4(gamePhaseReg[0]),
        .I5(gamePhaseReg[1]),
        .O(\FSM_sequential_gamePhaseReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair288" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    \FSM_sequential_gamePhaseReg[1]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .O(\FSM_sequential_gamePhaseReg[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h45555555)) 
    \FSM_sequential_gamePhaseReg[1]_i_4 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(\checkModeReg_reg_n_0_[0] ),
        .I3(checkLockReg_reg_n_0),
        .I4(checkHitReg_reg_n_0),
        .O(\FSM_sequential_gamePhaseReg[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBFBBBBBBAAAAAAAA)) 
    \FSM_sequential_gamePhaseReg[2]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_3_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_4_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_5_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_6_n_0 ),
        .I5(\levelReg[3]_i_6_n_0 ),
        .O(gamePhaseReg__0[2]));
  LUT5 #(
    .INIT(32'hCCA000A0)) 
    \FSM_sequential_gamePhaseReg[2]_i_10 
       (.I0(\FSM_sequential_gamePhaseReg_reg[2]_i_17_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_18_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[2]_i_19_n_0 ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_20_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hBABFFFFF)) 
    \FSM_sequential_gamePhaseReg[2]_i_11 
       (.I0(\clearBoardReg_reg[217]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_21_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\FSM_sequential_gamePhaseReg_reg[2]_i_22_n_0 ),
        .I4(\clearBoardReg[216]_i_2_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h553FFF3F)) 
    \FSM_sequential_gamePhaseReg[2]_i_12 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_23_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[2]_i_24_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[2]_i_25_n_0 ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_26_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \FSM_sequential_gamePhaseReg[2]_i_13 
       (.I0(\FSM_sequential_gamePhaseReg_reg[2]_i_22_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_21_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[2]_i_17_n_0 ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_18_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hEE2E2222FFFFFFFF)) 
    \FSM_sequential_gamePhaseReg[2]_i_14 
       (.I0(\clearBoardReg[214]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[4] ),
        .I2(\clearBoardReg[214]_i_11_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_27_n_0 ),
        .I5(\clearBoardReg[216]_i_2_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF111DDD1D)) 
    \FSM_sequential_gamePhaseReg[2]_i_15 
       (.I0(\FSM_sequential_gamePhaseReg_reg[2]_i_25_n_0 ),
        .I1(\rowScanReg_reg_n_0_[4] ),
        .I2(\clearBoardReg[219]_i_11_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\clearBoardReg_reg[219]_i_10_n_0 ),
        .I5(\clearBoardReg_reg[217]_i_2_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hCFAACFFF)) 
    \FSM_sequential_gamePhaseReg[2]_i_16 
       (.I0(\clearBoardReg[213]_i_5_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_28_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_23_n_0 ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[2]_i_24_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hEEFEFFFFEEFE0000)) 
    \FSM_sequential_gamePhaseReg[2]_i_18 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_29_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_30_n_0 ),
        .I2(\clearBoardReg[210]_i_9_n_0 ),
        .I3(\lockBoardReg[149]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[210]_i_4_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h0000000077002000)) 
    \FSM_sequential_gamePhaseReg[2]_i_2 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[1]),
        .I2(pauseTogglePendingReg_reg_n_0),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEEFEFFFFEEFE0000)) 
    \FSM_sequential_gamePhaseReg[2]_i_20 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_31_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_32_n_0 ),
        .I2(\clearBoardReg[211]_i_9_n_0 ),
        .I3(\lockBoardReg[149]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[211]_i_4_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hFFF4FFFFFFF40000)) 
    \FSM_sequential_gamePhaseReg[2]_i_21 
       (.I0(\lockBoardReg[149]_i_5_n_0 ),
        .I1(\clearBoardReg[215]_i_7_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_33_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_34_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[215]_i_4_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \FSM_sequential_gamePhaseReg[2]_i_23 
       (.I0(\clearBoardReg[218]_i_12_n_0 ),
        .I1(\clearBoardReg[218]_i_11_n_0 ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_35_n_0 ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[218]_i_13_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \FSM_sequential_gamePhaseReg[2]_i_26 
       (.I0(\clearBoardReg[219]_i_15_n_0 ),
        .I1(\clearBoardReg[219]_i_14_n_0 ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_36_n_0 ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[219]_i_16_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h07C737F7FFFFFFFF)) 
    \FSM_sequential_gamePhaseReg[2]_i_27 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_37_n_0 ),
        .I1(\rowScanReg_reg_n_0_[1] ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\clearBoardReg[214]_i_12_n_0 ),
        .I4(\clearBoardReg[214]_i_9_n_0 ),
        .I5(\rowScanReg_reg_n_0_[3] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h05F5030305F5F3F3)) 
    \FSM_sequential_gamePhaseReg[2]_i_28 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_38_n_0 ),
        .I1(\clearBoardReg[213]_i_6_n_0 ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\clearBoardReg[213]_i_7_n_0 ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_39_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'h0000E200)) 
    \FSM_sequential_gamePhaseReg[2]_i_29 
       (.I0(lockBoardReg[4]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[14]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_29_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT5 #(
    .INIT(32'hFF0004FF)) 
    \FSM_sequential_gamePhaseReg[2]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(\checkModeReg_reg_n_0_[2] ),
        .I2(checkHitReg_reg_n_0),
        .I3(gamePhaseReg[0]),
        .I4(gamePhaseReg[2]),
        .O(\FSM_sequential_gamePhaseReg[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT5 #(
    .INIT(32'h0000E200)) 
    \FSM_sequential_gamePhaseReg[2]_i_30 
       (.I0(lockBoardReg[24]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[34]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'h0000E200)) 
    \FSM_sequential_gamePhaseReg[2]_i_31 
       (.I0(lockBoardReg[5]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[15]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT5 #(
    .INIT(32'h0000E200)) 
    \FSM_sequential_gamePhaseReg[2]_i_32 
       (.I0(lockBoardReg[25]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[35]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'h0000E200)) 
    \FSM_sequential_gamePhaseReg[2]_i_33 
       (.I0(lockBoardReg[9]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[19]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_33_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT5 #(
    .INIT(32'h0000E200)) 
    \FSM_sequential_gamePhaseReg[2]_i_34 
       (.I0(lockBoardReg[29]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[39]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \FSM_sequential_gamePhaseReg[2]_i_35 
       (.I0(lockBoardReg[208]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[218]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \FSM_sequential_gamePhaseReg[2]_i_36 
       (.I0(lockBoardReg[209]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[219]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair319" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_sequential_gamePhaseReg[2]_i_37 
       (.I0(lockBoardReg[18]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[8]),
        .O(\FSM_sequential_gamePhaseReg[2]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \FSM_sequential_gamePhaseReg[2]_i_38 
       (.I0(lockBoardReg[203]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[213]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'hE200)) 
    \FSM_sequential_gamePhaseReg[2]_i_39 
       (.I0(lockBoardReg[7]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[17]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'hFFF0FFF0FFF25FFA)) 
    \FSM_sequential_gamePhaseReg[2]_i_4 
       (.I0(\clearedRowsReg_reg_n_0_[0] ),
        .I1(\clearedRowsReg_reg_n_0_[3] ),
        .I2(\clearedRowsReg_reg_n_0_[2] ),
        .I3(\clearedRowsReg_reg_n_0_[1] ),
        .I4(\clearedRowsReg_reg_n_0_[4] ),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000040500000A0A)) 
    \FSM_sequential_gamePhaseReg[2]_i_5 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ),
        .I2(\clearedRowsReg_reg_n_0_[4] ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_9_n_0 ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_gamePhaseReg[2]_i_6 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(gamePhaseReg[2]),
        .O(\FSM_sequential_gamePhaseReg[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEFFF)) 
    \FSM_sequential_gamePhaseReg[2]_i_7 
       (.I0(\clearBoardReg_reg[214]_i_2_n_0 ),
        .I1(\clearBoardReg[213]_i_2_n_0 ),
        .I2(\clearBoardReg[212]_i_2_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_10_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_11_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_12_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFFFFFF)) 
    \FSM_sequential_gamePhaseReg[2]_i_8 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_13_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_14_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_15_n_0 ),
        .I3(\clearBoardReg[211]_i_2_n_0 ),
        .I4(\clearBoardReg[212]_i_2_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_16_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair346" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \FSM_sequential_gamePhaseReg[2]_i_9 
       (.I0(\clearedRowsReg_reg_n_0_[1] ),
        .I1(\clearedRowsReg_reg_n_0_[2] ),
        .O(\FSM_sequential_gamePhaseReg[2]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \FSM_sequential_gamePhaseReg[3]_i_1 
       (.I0(gamePhaseReg[3]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(gamePhaseReg__0[3]));
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \FSM_sequential_gamePhaseReg[3]_rep_i_1 
       (.I0(gamePhaseReg[3]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[3]_rep_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \FSM_sequential_gamePhaseReg[3]_rep_i_1__0 
       (.I0(gamePhaseReg[3]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[3]_rep_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \FSM_sequential_gamePhaseReg[3]_rep_i_1__1 
       (.I0(gamePhaseReg[3]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[3]_rep_i_1__1_n_0 ));
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \FSM_sequential_gamePhaseReg[3]_rep_i_1__2 
       (.I0(gamePhaseReg[3]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[3]_rep_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAFFFFBBAB)) 
    \FSM_sequential_gamePhaseReg[4]_i_1 
       (.I0(\stateCodeReg[0]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg[4]_i_3_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[4]_i_4_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[4]_i_5_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg[4]_i_6_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'h40000000)) 
    \FSM_sequential_gamePhaseReg[4]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[3]),
        .I4(gamePhaseReg[1]),
        .O(gamePhaseReg__0[4]));
  LUT6 #(
    .INIT(64'hC2000000F2CC0000)) 
    \FSM_sequential_gamePhaseReg[4]_i_3 
       (.I0(p_0_in),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(\rowScanReg[4]_i_4_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0001FFFF)) 
    \FSM_sequential_gamePhaseReg[4]_i_4 
       (.I0(softDropPendingReg_reg_n_0),
        .I1(tickGamePendingReg_reg_n_0),
        .I2(\FSM_sequential_gamePhaseReg[4]_i_7_n_0 ),
        .I3(pauseTogglePendingReg_reg_n_0),
        .I4(gamePhaseReg[0]),
        .O(\FSM_sequential_gamePhaseReg[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCC08CC38)) 
    \FSM_sequential_gamePhaseReg[4]_i_5 
       (.I0(\checkIndexReg[3]_i_4_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[0]),
        .I4(\gameOverCount_reg[28]_i_4_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\FSM_sequential_gamePhaseReg[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00F0FFFFE0E00000)) 
    \FSM_sequential_gamePhaseReg[4]_i_6 
       (.I0(menuSelectPendingReg_reg_n_0),
        .I1(pauseTogglePendingReg_reg_n_0),
        .I2(gamePhaseReg[1]),
        .I3(\scoreAddReg[15]_i_5_n_0 ),
        .I4(gamePhaseReg[2]),
        .I5(gamePhaseReg[0]),
        .O(\FSM_sequential_gamePhaseReg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFEFFFE)) 
    \FSM_sequential_gamePhaseReg[4]_i_7 
       (.I0(rotateCwPendingReg_reg_n_0),
        .I1(moveRightPendingReg_reg_n_0),
        .I2(moveLeftPendingReg_reg_n_0),
        .I3(holdSwapPendingReg_reg_n_0),
        .I4(holdUsedReg_reg_0),
        .I5(hardDropPendingReg_reg_n_0),
        .O(\FSM_sequential_gamePhaseReg[4]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \FSM_sequential_gamePhaseReg[4]_rep_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[3]),
        .I4(gamePhaseReg[1]),
        .O(\FSM_sequential_gamePhaseReg[4]_rep_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \FSM_sequential_gamePhaseReg[4]_rep_i_1__0 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[3]),
        .I4(gamePhaseReg[1]),
        .O(\FSM_sequential_gamePhaseReg[4]_rep_i_1__0_n_0 ));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[0] 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(gamePhaseReg__0[0]),
        .Q(gamePhaseReg[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[1] 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[1]_i_1_n_0 ),
        .Q(gamePhaseReg[1]),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[2] 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(gamePhaseReg__0[2]),
        .Q(gamePhaseReg[2]),
        .R(rst));
  MUXF8 \FSM_sequential_gamePhaseReg_reg[2]_i_17 
       (.I0(\clearBoardReg_reg[210]_i_6_n_0 ),
        .I1(\clearBoardReg_reg[210]_i_5_n_0 ),
        .O(\FSM_sequential_gamePhaseReg_reg[2]_i_17_n_0 ),
        .S(\rowScanReg_reg_n_0_[3] ));
  MUXF8 \FSM_sequential_gamePhaseReg_reg[2]_i_19 
       (.I0(\clearBoardReg_reg[211]_i_6_n_0 ),
        .I1(\clearBoardReg_reg[211]_i_5_n_0 ),
        .O(\FSM_sequential_gamePhaseReg_reg[2]_i_19_n_0 ),
        .S(\rowScanReg_reg_n_0_[3] ));
  MUXF8 \FSM_sequential_gamePhaseReg_reg[2]_i_22 
       (.I0(\clearBoardReg_reg[215]_i_6_n_0 ),
        .I1(\clearBoardReg_reg[215]_i_5_n_0 ),
        .O(\FSM_sequential_gamePhaseReg_reg[2]_i_22_n_0 ),
        .S(\rowScanReg_reg_n_0_[3] ));
  MUXF8 \FSM_sequential_gamePhaseReg_reg[2]_i_24 
       (.I0(\clearBoardReg_reg[218]_i_4_n_0 ),
        .I1(\clearBoardReg_reg[218]_i_3_n_0 ),
        .O(\FSM_sequential_gamePhaseReg_reg[2]_i_24_n_0 ),
        .S(\rowScanReg_reg_n_0_[3] ));
  MUXF8 \FSM_sequential_gamePhaseReg_reg[2]_i_25 
       (.I0(\clearBoardReg_reg[219]_i_13_n_0 ),
        .I1(\clearBoardReg_reg[219]_i_12_n_0 ),
        .O(\FSM_sequential_gamePhaseReg_reg[2]_i_25_n_0 ),
        .S(\rowScanReg_reg_n_0_[3] ));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[3]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[3] 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(gamePhaseReg__0[3]),
        .Q(gamePhaseReg[3]),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[3]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[3]_rep 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[3]_rep_i_1_n_0 ),
        .Q(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[3]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[3]_rep__0 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[3]_rep_i_1__0_n_0 ),
        .Q(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[3]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[3]_rep__1 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[3]_rep_i_1__1_n_0 ),
        .Q(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[3]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[3]_rep__2 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[3]_rep_i_1__2_n_0 ),
        .Q(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[4]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[4] 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(gamePhaseReg__0[4]),
        .Q(gamePhaseReg[4]),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[4]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[4]_rep 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[4]_rep_i_1_n_0 ),
        .Q(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .R(rst));
  (* FSM_ENCODED_STATES = "ph_score_done:10000,ph_score_add:01111,ph_clear_done:01110,ph_check_run:00010,ph_play:00101,ph_gameovr:00100,ph_spawn:00001,ph_clear_copy:01101,ph_title:00000,ph_clear_flash_wait:01100,ph_lock_write:01001,ph_lock_apply:01000,ph_clear_flash_prep:01011,ph_clear_scan:01010,ph_lock_init:00111,ph_check_done:00011,ph_pause:00110" *) 
  (* ORIG_CELL_NAME = "FSM_sequential_gamePhaseReg_reg[4]" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_gamePhaseReg_reg[4]_rep__0 
       (.C(clk),
        .CE(\FSM_sequential_gamePhaseReg[4]_i_1_n_0 ),
        .D(\FSM_sequential_gamePhaseReg[4]_rep_i_1__0_n_0 ),
        .Q(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .R(rst));
  LUT2 #(
    .INIT(4'h2)) 
    \activePieceReg[0]_i_1 
       (.I0(\activePieceReg[0]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\activePieceReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBF80BF8FBF80B080)) 
    \activePieceReg[0]_i_2 
       (.I0(\heldPieceReg_reg[0]_0 ),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(gamePhaseReg[1]),
        .I3(queue_current[0]),
        .I4(gamePhaseReg[0]),
        .I5(menuChoiceReg_reg_0),
        .O(\activePieceReg[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair349" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \activePieceReg[1]_i_1 
       (.I0(\activePieceReg[1]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\activePieceReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBF80BF8FBF80B080)) 
    \activePieceReg[1]_i_2 
       (.I0(\heldPieceReg_reg[1]_0 ),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(gamePhaseReg[1]),
        .I3(queue_current[1]),
        .I4(gamePhaseReg[0]),
        .I5(menuChoiceReg_reg_0),
        .O(\activePieceReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h88A8AAAA88888888)) 
    \activePieceReg[2]_i_1 
       (.I0(consume_piece_i_2_n_0),
        .I1(\activePieceReg[2]_i_3_n_0 ),
        .I2(\checkModeReg_reg_n_0_[1] ),
        .I3(checkHitReg_reg_n_0),
        .I4(gamePhaseReg[1]),
        .I5(gamePhaseReg[0]),
        .O(activePieceReg));
  (* SOFT_HLUTNM = "soft_lutpair349" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \activePieceReg[2]_i_2 
       (.I0(\activePieceReg[2]_i_4_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\activePieceReg[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \activePieceReg[2]_i_3 
       (.I0(menuChoiceReg_reg_0),
        .I1(menuLeftPendingReg_reg_n_0),
        .I2(menuRightPendingReg_reg_n_0),
        .I3(menuSelectPendingReg_reg_n_0),
        .I4(gamePhaseReg[1]),
        .O(\activePieceReg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBF80BF8FBF80B080)) 
    \activePieceReg[2]_i_4 
       (.I0(\heldPieceReg_reg[2]_0 ),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(gamePhaseReg[1]),
        .I3(queue_current[2]),
        .I4(gamePhaseReg[0]),
        .I5(menuChoiceReg_reg_0),
        .O(\activePieceReg[2]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \activePieceReg_reg[0] 
       (.C(clk),
        .CE(activePieceReg),
        .D(\activePieceReg[0]_i_1_n_0 ),
        .Q(active_kind[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activePieceReg_reg[1] 
       (.C(clk),
        .CE(activePieceReg),
        .D(\activePieceReg[1]_i_1_n_0 ),
        .Q(active_kind[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activePieceReg_reg[2] 
       (.C(clk),
        .CE(activePieceReg),
        .D(\activePieceReg[2]_i_2_n_0 ),
        .Q(active_kind[2]),
        .R(rst));
  LUT6 #(
    .INIT(64'h0022002200E20022)) 
    \activeRotationReg[0]_i_1 
       (.I0(menuChoiceReg_reg_0),
        .I1(gamePhaseReg[0]),
        .I2(\checkRotationReg_reg_n_0_[0] ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(\checkModeReg_reg_n_0_[1] ),
        .O(\activeRotationReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000400044444444)) 
    \activeRotationReg[1]_i_1 
       (.I0(gamePhaseReg[2]),
        .I1(\activeRotationReg[1]_i_3_n_0 ),
        .I2(\checkModeReg_reg_n_0_[0] ),
        .I3(gamePhaseReg[0]),
        .I4(checkHitReg_reg_n_0),
        .I5(\activeRotationReg[1]_i_4_n_0 ),
        .O(activeRotationReg));
  LUT6 #(
    .INIT(64'h0022002200E20022)) 
    \activeRotationReg[1]_i_2 
       (.I0(menuChoiceReg_reg_0),
        .I1(gamePhaseReg[0]),
        .I2(\checkRotationReg_reg_n_0_[1] ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(\checkModeReg_reg_n_0_[1] ),
        .O(\activeRotationReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair344" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \activeRotationReg[1]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\activeRotationReg[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT5 #(
    .INIT(32'h0000D5DD)) 
    \activeRotationReg[1]_i_4 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[1]),
        .I2(checkHitReg_reg_n_0),
        .I3(\checkModeReg_reg_n_0_[1] ),
        .I4(\activePieceReg[2]_i_3_n_0 ),
        .O(\activeRotationReg[1]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \activeRotationReg_reg[0] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeRotationReg[0]_i_1_n_0 ),
        .Q(active_rot[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeRotationReg_reg[1] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeRotationReg[1]_i_2_n_0 ),
        .Q(active_rot[1]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT4 #(
    .INIT(16'h5545)) 
    \activeXReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(gamePhaseReg[1]),
        .I3(\checkXReg_reg_n_0_[0] ),
        .O(\activeXReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT4 #(
    .INIT(16'h5545)) 
    \activeXReg[1]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(gamePhaseReg[1]),
        .I3(\checkXReg_reg_n_0_[1] ),
        .O(\activeXReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \activeXReg[2]_i_1 
       (.I0(\checkModeReg_reg_n_0_[1] ),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I3(\checkXReg_reg_n_0_[2] ),
        .O(\activeXReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT4 #(
    .INIT(16'h0020)) 
    \activeXReg[3]_i_1 
       (.I0(\checkXReg_reg_n_0_[3] ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\activeXReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair287" *) 
  LUT4 #(
    .INIT(16'h0020)) 
    \activeXReg[4]_i_1 
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\activeXReg[4]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \activeXReg_reg[0] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeXReg[0]_i_1_n_0 ),
        .Q(active_x[0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \activeXReg_reg[1] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeXReg[1]_i_1_n_0 ),
        .Q(active_x[1]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeXReg_reg[2] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeXReg[2]_i_1_n_0 ),
        .Q(active_x[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeXReg_reg[3] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeXReg[3]_i_1_n_0 ),
        .Q(active_x[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeXReg_reg[4] 
       (.C(clk),
        .CE(activeRotationReg),
        .D(\activeXReg[4]_i_1_n_0 ),
        .Q(active_x[4]),
        .R(rst));
  LUT5 #(
    .INIT(32'h54445555)) 
    \activeYReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\activeYReg[4]_i_3_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\lockYReg_reg_n_0_[0] ),
        .I4(\activeYReg[0]_i_2_n_0 ),
        .O(\activeYReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEA00FFFF)) 
    \activeYReg[0]_i_2 
       (.I0(\checkYReg_reg_n_0_[3] ),
        .I1(\checkYReg_reg_n_0_[1] ),
        .I2(\checkYReg_reg_n_0_[2] ),
        .I3(\checkYReg_reg_n_0_[4] ),
        .I4(\checkYReg_reg_n_0_[0] ),
        .I5(\activeYReg[4]_i_4_n_0 ),
        .O(\activeYReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5444544454445555)) 
    \activeYReg[1]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\activeYReg[4]_i_3_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\lockYReg_reg_n_0_[1] ),
        .I4(\activeYReg[4]_i_4_n_0 ),
        .I5(\activeYReg[1]_i_2_n_0 ),
        .O(\activeYReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair310" *) 
  LUT3 #(
    .INIT(8'h13)) 
    \activeYReg[1]_i_2 
       (.I0(\checkYReg_reg_n_0_[3] ),
        .I1(\checkYReg_reg_n_0_[1] ),
        .I2(\checkYReg_reg_n_0_[4] ),
        .O(\activeYReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5444544454445555)) 
    \activeYReg[2]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\activeYReg[4]_i_3_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\lockYReg_reg_n_0_[2] ),
        .I4(\activeYReg[4]_i_4_n_0 ),
        .I5(\activeYReg[2]_i_2_n_0 ),
        .O(\activeYReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair310" *) 
  LUT3 #(
    .INIT(8'h13)) 
    \activeYReg[2]_i_2 
       (.I0(\checkYReg_reg_n_0_[3] ),
        .I1(\checkYReg_reg_n_0_[2] ),
        .I2(\checkYReg_reg_n_0_[4] ),
        .O(\activeYReg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4444444444544444)) 
    \activeYReg[3]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\activeYReg[3]_i_2_n_0 ),
        .I2(\activeYReg[3]_i_3_n_0 ),
        .I3(\checkModeReg_reg_n_0_[1] ),
        .I4(\checkYReg_reg_n_0_[3] ),
        .I5(\checkYReg_reg_n_0_[4] ),
        .O(\activeYReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT5 #(
    .INIT(32'hFF040404)) 
    \activeYReg[3]_i_2 
       (.I0(gamePhaseReg[0]),
        .I1(menuChoiceReg_reg_0),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(\lockYReg_reg_n_0_[3] ),
        .O(\activeYReg[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair324" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \activeYReg[3]_i_3 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .O(\activeYReg[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAEAAAAAA)) 
    \activeYReg[4]_i_1 
       (.I0(activeRotationReg),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(gamePhaseReg[1]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(activeYReg));
  LUT6 #(
    .INIT(64'h5540555555405540)) 
    \activeYReg[4]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(\lockYReg_reg_n_0_[4] ),
        .I3(\activeYReg[4]_i_3_n_0 ),
        .I4(\activeYReg[4]_i_4_n_0 ),
        .I5(\checkYReg_reg_n_0_[4] ),
        .O(\activeYReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \activeYReg[4]_i_3 
       (.I0(gamePhaseReg[1]),
        .I1(menuChoiceReg_reg_0),
        .I2(gamePhaseReg[0]),
        .O(\activeYReg[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hBF)) 
    \activeYReg[4]_i_4 
       (.I0(\checkModeReg_reg_n_0_[1] ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .O(\activeYReg[4]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \activeYReg_reg[0] 
       (.C(clk),
        .CE(activeYReg),
        .D(\activeYReg[0]_i_1_n_0 ),
        .Q(active_y[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeYReg_reg[1] 
       (.C(clk),
        .CE(activeYReg),
        .D(\activeYReg[1]_i_1_n_0 ),
        .Q(active_y[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeYReg_reg[2] 
       (.C(clk),
        .CE(activeYReg),
        .D(\activeYReg[2]_i_1_n_0 ),
        .Q(active_y[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeYReg_reg[3] 
       (.C(clk),
        .CE(activeYReg),
        .D(\activeYReg[3]_i_1_n_0 ),
        .Q(active_y[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \activeYReg_reg[4] 
       (.C(clk),
        .CE(activeYReg),
        .D(\activeYReg[4]_i_2_n_0 ),
        .Q(active_y[4]),
        .R(rst));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[0]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[0]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[0]),
        .O(\boardReg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[100]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[100]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[100]),
        .O(\boardReg[100]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[101]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[101]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[101]),
        .O(\boardReg[101]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[102]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[102]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[102]),
        .O(\boardReg[102]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[103]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[103]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[103]),
        .O(\boardReg[103]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[104]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[104]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[104]),
        .O(\boardReg[104]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[105]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[105]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[105]),
        .O(\boardReg[105]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[106]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[106]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[106]),
        .O(\boardReg[106]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[107]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[107]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[107]),
        .O(\boardReg[107]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[108]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[108]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[108]),
        .O(\boardReg[108]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[109]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[109]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[109]),
        .O(\boardReg[109]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[10]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[10]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[10]),
        .O(\boardReg[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[110]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[110]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[110]),
        .O(\boardReg[110]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[111]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[111]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[111]),
        .O(\boardReg[111]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[112]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[112]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[112]),
        .O(\boardReg[112]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[113]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[113]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[113]),
        .O(\boardReg[113]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[114]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[114]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[114]),
        .O(\boardReg[114]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[115]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[115]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[115]),
        .O(\boardReg[115]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[116]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[116]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[116]),
        .O(\boardReg[116]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[117]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[117]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[117]),
        .O(\boardReg[117]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[118]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[118]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[118]),
        .O(\boardReg[118]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[119]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[119]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[119]),
        .O(\boardReg[119]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[11]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[11]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[11]),
        .O(\boardReg[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[120]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[120]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[120]),
        .O(\boardReg[120]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[121]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[121]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[121]),
        .O(\boardReg[121]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[122]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[122]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[122]),
        .O(\boardReg[122]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[123]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[123]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[123]),
        .O(\boardReg[123]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[124]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[124]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[124]),
        .O(\boardReg[124]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[125]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[125]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[125]),
        .O(\boardReg[125]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[126]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[126]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[126]),
        .O(\boardReg[126]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[127]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[127]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[127]),
        .O(\boardReg[127]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[128]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[128]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[128]),
        .O(\boardReg[128]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[129]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[129]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[129]),
        .O(\boardReg[129]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[12]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[12]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[12]),
        .O(\boardReg[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[130]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[130]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[130]),
        .O(\boardReg[130]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[131]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[131]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[131]),
        .O(\boardReg[131]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[132]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[132]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[132]),
        .O(\boardReg[132]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[133]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[133]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[133]),
        .O(\boardReg[133]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[134]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[134]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[134]),
        .O(\boardReg[134]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[135]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[135]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[135]),
        .O(\boardReg[135]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[136]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[136]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[136]),
        .O(\boardReg[136]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[137]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[137]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[137]),
        .O(\boardReg[137]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[138]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[138]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[138]),
        .O(\boardReg[138]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[139]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[139]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[139]),
        .O(\boardReg[139]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[13]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[13]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[13]),
        .O(\boardReg[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[140]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[140]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[140]),
        .O(\boardReg[140]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[141]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[141]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[141]),
        .O(\boardReg[141]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[142]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[142]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[142]),
        .O(\boardReg[142]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[143]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[143]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[143]),
        .O(\boardReg[143]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[144]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[144]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[144]),
        .O(\boardReg[144]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[145]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[145]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[145]),
        .O(\boardReg[145]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[146]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[146]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[146]),
        .O(\boardReg[146]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[147]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[147]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[147]),
        .O(\boardReg[147]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[148]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[148]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[148]),
        .O(\boardReg[148]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[149]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[149]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[149]),
        .O(\boardReg[149]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[14]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[14]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[14]),
        .O(\boardReg[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[150]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[150]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[150]),
        .O(\boardReg[150]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[151]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[151]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[151]),
        .O(\boardReg[151]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[152]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[152]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[152]),
        .O(\boardReg[152]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[153]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[153]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[153]),
        .O(\boardReg[153]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[154]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[154]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[154]),
        .O(\boardReg[154]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[155]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[155]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[155]),
        .O(\boardReg[155]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[156]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[156]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[156]),
        .O(\boardReg[156]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[157]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[157]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[157]),
        .O(\boardReg[157]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[158]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[158]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[158]),
        .O(\boardReg[158]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[159]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[159]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[159]),
        .O(\boardReg[159]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[15]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[15]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[15]),
        .O(\boardReg[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[160]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[160]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[160]),
        .O(\boardReg[160]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[161]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[161]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[161]),
        .O(\boardReg[161]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[162]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[162]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[162]),
        .O(\boardReg[162]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[163]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[163]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[163]),
        .O(\boardReg[163]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[164]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[164]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[164]),
        .O(\boardReg[164]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[165]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[165]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[165]),
        .O(\boardReg[165]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[166]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[166]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[166]),
        .O(\boardReg[166]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[167]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[167]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[167]),
        .O(\boardReg[167]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[168]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[168]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[168]),
        .O(\boardReg[168]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[169]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[169]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[169]),
        .O(\boardReg[169]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[16]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[16]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[16]),
        .O(\boardReg[16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[170]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[170]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[170]),
        .O(\boardReg[170]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[171]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[171]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[171]),
        .O(\boardReg[171]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[172]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[172]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[172]),
        .O(\boardReg[172]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[173]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[173]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[173]),
        .O(\boardReg[173]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[174]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[174]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[174]),
        .O(\boardReg[174]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[175]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[175]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[175]),
        .O(\boardReg[175]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[176]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[176]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[176]),
        .O(\boardReg[176]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[177]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[177]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[177]),
        .O(\boardReg[177]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[178]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[178]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[178]),
        .O(\boardReg[178]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[179]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[179]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[179]),
        .O(\boardReg[179]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[17]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[17]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[17]),
        .O(\boardReg[17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[180]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[180]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[180]),
        .O(\boardReg[180]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[181]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[181]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[181]),
        .O(\boardReg[181]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[182]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[182]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[182]),
        .O(\boardReg[182]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[183]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[183]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[183]),
        .O(\boardReg[183]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[184]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[184]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[184]),
        .O(\boardReg[184]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[185]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[185]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[185]),
        .O(\boardReg[185]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[186]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[186]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[186]),
        .O(\boardReg[186]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[187]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[187]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[187]),
        .O(\boardReg[187]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[188]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[188]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[188]),
        .O(\boardReg[188]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[189]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[189]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[189]),
        .O(\boardReg[189]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[18]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[18]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[18]),
        .O(\boardReg[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[190]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[190]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[190]),
        .O(\boardReg[190]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[191]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[191]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[191]),
        .O(\boardReg[191]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[192]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[192]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[192]),
        .O(\boardReg[192]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[193]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[193]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[193]),
        .O(\boardReg[193]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[194]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[194]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[194]),
        .O(\boardReg[194]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[195]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[195]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[195]),
        .O(\boardReg[195]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[196]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[196]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[196]),
        .O(\boardReg[196]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[197]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[197]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[197]),
        .O(\boardReg[197]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[198]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[198]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[198]),
        .O(\boardReg[198]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[199]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[199]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[199]),
        .O(\boardReg[199]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[19]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[19]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[19]),
        .O(\boardReg[19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[1]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[1]),
        .O(\boardReg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[200]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[200]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[200]),
        .O(\boardReg[200]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[201]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[201]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[201]),
        .O(\boardReg[201]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[202]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[202]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__1_n_0 ),
        .I4(clearBoardReg[202]),
        .O(\boardReg[202]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[203]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[203]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[203]),
        .O(\boardReg[203]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[204]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[204]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[204]),
        .O(\boardReg[204]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[205]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[205]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[205]),
        .O(\boardReg[205]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[206]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[206]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[206]),
        .O(\boardReg[206]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[207]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[207]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[207]),
        .O(\boardReg[207]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[208]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[208]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[208]),
        .O(\boardReg[208]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[209]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[209]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[209]),
        .O(\boardReg[209]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[20]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[20]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[20]),
        .O(\boardReg[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[210]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[210]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[210]),
        .O(\boardReg[210]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[211]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[211]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[211]),
        .O(\boardReg[211]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[212]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[212]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[212]),
        .O(\boardReg[212]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[213]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[213]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[213]),
        .O(\boardReg[213]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[214]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[214]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[214]),
        .O(\boardReg[214]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[215]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[215]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[215]),
        .O(\boardReg[215]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \boardReg[215]_i_2 
       (.I0(menuChoiceReg_reg_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\boardReg[215]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[216]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[216]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[216]),
        .O(\boardReg[216]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[217]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[217]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[217]),
        .O(\boardReg[217]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[218]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[218]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[218]),
        .O(\boardReg[218]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000800)) 
    \boardReg[219]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[0]),
        .I4(gamePhaseReg[2]),
        .I5(linesReg),
        .O(boardReg));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[219]_i_2 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[219]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(clearBoardReg[219]),
        .O(\boardReg[219]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \boardReg[219]_i_3 
       (.I0(menuChoiceReg_reg_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\boardReg[219]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \boardReg[219]_i_4 
       (.I0(gamePhaseReg[2]),
        .I1(\clearedRowsReg_reg_n_0_[2] ),
        .I2(\clearedRowsReg_reg_n_0_[4] ),
        .I3(\clearedRowsReg_reg_n_0_[3] ),
        .I4(\clearedRowsReg_reg_n_0_[1] ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\boardReg[219]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[21]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[21]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[21]),
        .O(\boardReg[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[22]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[22]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[22]),
        .O(\boardReg[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[23]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[23]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[23]),
        .O(\boardReg[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[24]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[24]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[24]),
        .O(\boardReg[24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[25]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[25]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[25]),
        .O(\boardReg[25]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[26]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[26]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[26]),
        .O(\boardReg[26]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[27]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[27]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[27]),
        .O(\boardReg[27]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[28]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[28]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[28]),
        .O(\boardReg[28]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[29]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[29]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[29]),
        .O(\boardReg[29]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[2]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[2]),
        .O(\boardReg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[30]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[30]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[30]),
        .O(\boardReg[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[31]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[31]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[31]),
        .O(\boardReg[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[32]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[32]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[32]),
        .O(\boardReg[32]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[33]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[33]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[33]),
        .O(\boardReg[33]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[34]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[34]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[34]),
        .O(\boardReg[34]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[35]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[35]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[35]),
        .O(\boardReg[35]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[36]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[36]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[36]),
        .O(\boardReg[36]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[37]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[37]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[37]),
        .O(\boardReg[37]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[38]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[38]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[38]),
        .O(\boardReg[38]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[39]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[39]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[39]),
        .O(\boardReg[39]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[3]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[3]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[3]),
        .O(\boardReg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[40]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[40]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[40]),
        .O(\boardReg[40]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[41]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[41]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[41]),
        .O(\boardReg[41]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[42]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[42]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[42]),
        .O(\boardReg[42]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[43]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[43]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[43]),
        .O(\boardReg[43]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[44]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[44]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[44]),
        .O(\boardReg[44]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[45]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[45]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[45]),
        .O(\boardReg[45]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[46]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[46]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[46]),
        .O(\boardReg[46]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[47]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[47]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[47]),
        .O(\boardReg[47]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[48]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[48]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[48]),
        .O(\boardReg[48]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[49]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[49]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[49]),
        .O(\boardReg[49]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[4]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[4]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[4]),
        .O(\boardReg[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[50]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[50]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[50]),
        .O(\boardReg[50]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[51]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[51]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[51]),
        .O(\boardReg[51]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[52]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[52]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[52]),
        .O(\boardReg[52]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[53]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[53]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[53]),
        .O(\boardReg[53]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[54]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[54]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[54]),
        .O(\boardReg[54]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[55]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[55]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[55]),
        .O(\boardReg[55]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[56]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[56]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[56]),
        .O(\boardReg[56]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[57]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[57]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[57]),
        .O(\boardReg[57]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[58]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[58]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[58]),
        .O(\boardReg[58]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[59]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[59]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[59]),
        .O(\boardReg[59]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[5]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[5]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[5]),
        .O(\boardReg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[60]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[60]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[60]),
        .O(\boardReg[60]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[61]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[61]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[61]),
        .O(\boardReg[61]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[62]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[62]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[62]),
        .O(\boardReg[62]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[63]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[63]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[63]),
        .O(\boardReg[63]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[64]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[64]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[64]),
        .O(\boardReg[64]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[65]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[65]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[65]),
        .O(\boardReg[65]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[66]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[66]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[66]),
        .O(\boardReg[66]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[67]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[67]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[67]),
        .O(\boardReg[67]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[68]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[68]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[68]),
        .O(\boardReg[68]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[69]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[69]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[69]),
        .O(\boardReg[69]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[6]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[6]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[6]),
        .O(\boardReg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[70]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[70]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[70]),
        .O(\boardReg[70]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[71]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[71]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[71]),
        .O(\boardReg[71]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[72]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[72]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[72]),
        .O(\boardReg[72]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[73]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[73]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[73]),
        .O(\boardReg[73]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[74]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[74]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[74]),
        .O(\boardReg[74]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[75]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[75]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[75]),
        .O(\boardReg[75]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[76]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[76]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[76]),
        .O(\boardReg[76]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[77]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[77]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[77]),
        .O(\boardReg[77]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[78]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[78]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[78]),
        .O(\boardReg[78]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[79]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[79]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[79]),
        .O(\boardReg[79]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[7]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[7]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[7]),
        .O(\boardReg[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[80]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[80]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[80]),
        .O(\boardReg[80]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[81]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[81]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[81]),
        .O(\boardReg[81]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[82]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[82]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[82]),
        .O(\boardReg[82]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[83]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[83]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[83]),
        .O(\boardReg[83]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[84]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[84]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[84]),
        .O(\boardReg[84]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[85]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[85]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[85]),
        .O(\boardReg[85]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[86]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[86]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[86]),
        .O(\boardReg[86]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[87]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[87]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[87]),
        .O(\boardReg[87]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[88]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[88]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[88]),
        .O(\boardReg[88]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[89]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[89]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[89]),
        .O(\boardReg[89]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[8]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[8]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(clearBoardReg[8]),
        .O(\boardReg[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[90]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[90]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[90]),
        .O(\boardReg[90]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[91]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[91]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[91]),
        .O(\boardReg[91]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[92]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[92]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[92]),
        .O(\boardReg[92]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[93]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[93]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[93]),
        .O(\boardReg[93]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[94]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[94]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[94]),
        .O(\boardReg[94]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[95]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[95]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[95]),
        .O(\boardReg[95]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[96]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[96]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[96]),
        .O(\boardReg[96]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[97]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[97]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[97]),
        .O(\boardReg[97]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[98]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[98]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[98]),
        .O(\boardReg[98]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[99]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[99]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[99]),
        .O(\boardReg[99]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAABAAA)) 
    \boardReg[9]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(\boardReg[219]_i_4_n_0 ),
        .I2(lockBoardReg[9]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__0_n_0 ),
        .I4(clearBoardReg[9]),
        .O(\boardReg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[0] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[0]_i_1_n_0 ),
        .Q(board_out[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[100] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[100]_i_1_n_0 ),
        .Q(board_out[100]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[101] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[101]_i_1_n_0 ),
        .Q(board_out[101]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[102] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[102]_i_1_n_0 ),
        .Q(board_out[102]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[103] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[103]_i_1_n_0 ),
        .Q(board_out[103]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[104] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[104]_i_1_n_0 ),
        .Q(board_out[104]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[105] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[105]_i_1_n_0 ),
        .Q(board_out[105]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[106] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[106]_i_1_n_0 ),
        .Q(board_out[106]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[107] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[107]_i_1_n_0 ),
        .Q(board_out[107]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[108] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[108]_i_1_n_0 ),
        .Q(board_out[108]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[109] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[109]_i_1_n_0 ),
        .Q(board_out[109]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[10] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[10]_i_1_n_0 ),
        .Q(board_out[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[110] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[110]_i_1_n_0 ),
        .Q(board_out[110]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[111] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[111]_i_1_n_0 ),
        .Q(board_out[111]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[112] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[112]_i_1_n_0 ),
        .Q(board_out[112]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[113] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[113]_i_1_n_0 ),
        .Q(board_out[113]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[114] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[114]_i_1_n_0 ),
        .Q(board_out[114]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[115] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[115]_i_1_n_0 ),
        .Q(board_out[115]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[116] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[116]_i_1_n_0 ),
        .Q(board_out[116]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[117] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[117]_i_1_n_0 ),
        .Q(board_out[117]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[118] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[118]_i_1_n_0 ),
        .Q(board_out[118]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[119] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[119]_i_1_n_0 ),
        .Q(board_out[119]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[11] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[11]_i_1_n_0 ),
        .Q(board_out[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[120] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[120]_i_1_n_0 ),
        .Q(board_out[120]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[121] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[121]_i_1_n_0 ),
        .Q(board_out[121]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[122] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[122]_i_1_n_0 ),
        .Q(board_out[122]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[123] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[123]_i_1_n_0 ),
        .Q(board_out[123]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[124] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[124]_i_1_n_0 ),
        .Q(board_out[124]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[125] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[125]_i_1_n_0 ),
        .Q(board_out[125]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[126] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[126]_i_1_n_0 ),
        .Q(board_out[126]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[127] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[127]_i_1_n_0 ),
        .Q(board_out[127]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[128] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[128]_i_1_n_0 ),
        .Q(board_out[128]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[129] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[129]_i_1_n_0 ),
        .Q(board_out[129]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[12] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[12]_i_1_n_0 ),
        .Q(board_out[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[130] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[130]_i_1_n_0 ),
        .Q(board_out[130]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[131] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[131]_i_1_n_0 ),
        .Q(board_out[131]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[132] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[132]_i_1_n_0 ),
        .Q(board_out[132]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[133] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[133]_i_1_n_0 ),
        .Q(board_out[133]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[134] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[134]_i_1_n_0 ),
        .Q(board_out[134]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[135] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[135]_i_1_n_0 ),
        .Q(board_out[135]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[136] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[136]_i_1_n_0 ),
        .Q(board_out[136]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[137] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[137]_i_1_n_0 ),
        .Q(board_out[137]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[138] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[138]_i_1_n_0 ),
        .Q(board_out[138]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[139] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[139]_i_1_n_0 ),
        .Q(board_out[139]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[13] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[13]_i_1_n_0 ),
        .Q(board_out[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[140] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[140]_i_1_n_0 ),
        .Q(board_out[140]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[141] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[141]_i_1_n_0 ),
        .Q(board_out[141]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[142] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[142]_i_1_n_0 ),
        .Q(board_out[142]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[143] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[143]_i_1_n_0 ),
        .Q(board_out[143]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[144] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[144]_i_1_n_0 ),
        .Q(board_out[144]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[145] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[145]_i_1_n_0 ),
        .Q(board_out[145]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[146] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[146]_i_1_n_0 ),
        .Q(board_out[146]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[147] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[147]_i_1_n_0 ),
        .Q(board_out[147]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[148] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[148]_i_1_n_0 ),
        .Q(board_out[148]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[149] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[149]_i_1_n_0 ),
        .Q(board_out[149]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[14] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[14]_i_1_n_0 ),
        .Q(board_out[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[150] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[150]_i_1_n_0 ),
        .Q(board_out[150]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[151] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[151]_i_1_n_0 ),
        .Q(board_out[151]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[152] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[152]_i_1_n_0 ),
        .Q(board_out[152]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[153] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[153]_i_1_n_0 ),
        .Q(board_out[153]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[154] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[154]_i_1_n_0 ),
        .Q(board_out[154]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[155] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[155]_i_1_n_0 ),
        .Q(board_out[155]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[156] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[156]_i_1_n_0 ),
        .Q(board_out[156]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[157] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[157]_i_1_n_0 ),
        .Q(board_out[157]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[158] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[158]_i_1_n_0 ),
        .Q(board_out[158]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[159] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[159]_i_1_n_0 ),
        .Q(board_out[159]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[15] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[15]_i_1_n_0 ),
        .Q(board_out[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[160] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[160]_i_1_n_0 ),
        .Q(board_out[160]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[161] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[161]_i_1_n_0 ),
        .Q(board_out[161]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[162] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[162]_i_1_n_0 ),
        .Q(board_out[162]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[163] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[163]_i_1_n_0 ),
        .Q(board_out[163]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[164] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[164]_i_1_n_0 ),
        .Q(board_out[164]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[165] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[165]_i_1_n_0 ),
        .Q(board_out[165]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[166] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[166]_i_1_n_0 ),
        .Q(board_out[166]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[167] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[167]_i_1_n_0 ),
        .Q(board_out[167]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[168] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[168]_i_1_n_0 ),
        .Q(board_out[168]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[169] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[169]_i_1_n_0 ),
        .Q(board_out[169]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[16] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[16]_i_1_n_0 ),
        .Q(board_out[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[170] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[170]_i_1_n_0 ),
        .Q(board_out[170]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[171] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[171]_i_1_n_0 ),
        .Q(board_out[171]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[172] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[172]_i_1_n_0 ),
        .Q(board_out[172]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[173] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[173]_i_1_n_0 ),
        .Q(board_out[173]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[174] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[174]_i_1_n_0 ),
        .Q(board_out[174]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[175] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[175]_i_1_n_0 ),
        .Q(board_out[175]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[176] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[176]_i_1_n_0 ),
        .Q(board_out[176]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[177] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[177]_i_1_n_0 ),
        .Q(board_out[177]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[178] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[178]_i_1_n_0 ),
        .Q(board_out[178]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[179] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[179]_i_1_n_0 ),
        .Q(board_out[179]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[17] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[17]_i_1_n_0 ),
        .Q(board_out[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[180] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[180]_i_1_n_0 ),
        .Q(board_out[180]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[181] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[181]_i_1_n_0 ),
        .Q(board_out[181]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[182] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[182]_i_1_n_0 ),
        .Q(board_out[182]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[183] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[183]_i_1_n_0 ),
        .Q(board_out[183]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[184] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[184]_i_1_n_0 ),
        .Q(board_out[184]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[185] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[185]_i_1_n_0 ),
        .Q(board_out[185]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[186] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[186]_i_1_n_0 ),
        .Q(board_out[186]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[187] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[187]_i_1_n_0 ),
        .Q(board_out[187]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[188] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[188]_i_1_n_0 ),
        .Q(board_out[188]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[189] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[189]_i_1_n_0 ),
        .Q(board_out[189]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[18] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[18]_i_1_n_0 ),
        .Q(board_out[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[190] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[190]_i_1_n_0 ),
        .Q(board_out[190]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[191] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[191]_i_1_n_0 ),
        .Q(board_out[191]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[192] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[192]_i_1_n_0 ),
        .Q(board_out[192]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[193] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[193]_i_1_n_0 ),
        .Q(board_out[193]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[194] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[194]_i_1_n_0 ),
        .Q(board_out[194]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[195] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[195]_i_1_n_0 ),
        .Q(board_out[195]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[196] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[196]_i_1_n_0 ),
        .Q(board_out[196]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[197] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[197]_i_1_n_0 ),
        .Q(board_out[197]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[198] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[198]_i_1_n_0 ),
        .Q(board_out[198]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[199] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[199]_i_1_n_0 ),
        .Q(board_out[199]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[19] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[19]_i_1_n_0 ),
        .Q(board_out[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[1] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[1]_i_1_n_0 ),
        .Q(board_out[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[200] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[200]_i_1_n_0 ),
        .Q(board_out[200]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[201] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[201]_i_1_n_0 ),
        .Q(board_out[201]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[202] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[202]_i_1_n_0 ),
        .Q(board_out[202]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[203] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[203]_i_1_n_0 ),
        .Q(board_out[203]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[204] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[204]_i_1_n_0 ),
        .Q(board_out[204]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[205] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[205]_i_1_n_0 ),
        .Q(board_out[205]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[206] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[206]_i_1_n_0 ),
        .Q(board_out[206]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[207] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[207]_i_1_n_0 ),
        .Q(board_out[207]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[208] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[208]_i_1_n_0 ),
        .Q(board_out[208]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[209] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[209]_i_1_n_0 ),
        .Q(board_out[209]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[20] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[20]_i_1_n_0 ),
        .Q(board_out[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[210] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[210]_i_1_n_0 ),
        .Q(board_out[210]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[211] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[211]_i_1_n_0 ),
        .Q(board_out[211]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[212] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[212]_i_1_n_0 ),
        .Q(board_out[212]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[213] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[213]_i_1_n_0 ),
        .Q(board_out[213]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[214] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[214]_i_1_n_0 ),
        .Q(board_out[214]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[215] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[215]_i_1_n_0 ),
        .Q(board_out[215]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[216] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[216]_i_1_n_0 ),
        .Q(board_out[216]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[217] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[217]_i_1_n_0 ),
        .Q(board_out[217]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[218] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[218]_i_1_n_0 ),
        .Q(board_out[218]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[219] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[219]_i_2_n_0 ),
        .Q(board_out[219]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[21] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[21]_i_1_n_0 ),
        .Q(board_out[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[22] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[22]_i_1_n_0 ),
        .Q(board_out[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[23] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[23]_i_1_n_0 ),
        .Q(board_out[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[24] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[24]_i_1_n_0 ),
        .Q(board_out[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[25] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[25]_i_1_n_0 ),
        .Q(board_out[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[26] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[26]_i_1_n_0 ),
        .Q(board_out[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[27] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[27]_i_1_n_0 ),
        .Q(board_out[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[28] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[28]_i_1_n_0 ),
        .Q(board_out[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[29] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[29]_i_1_n_0 ),
        .Q(board_out[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[2] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[2]_i_1_n_0 ),
        .Q(board_out[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[30] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[30]_i_1_n_0 ),
        .Q(board_out[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[31] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[31]_i_1_n_0 ),
        .Q(board_out[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[32] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[32]_i_1_n_0 ),
        .Q(board_out[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[33] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[33]_i_1_n_0 ),
        .Q(board_out[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[34] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[34]_i_1_n_0 ),
        .Q(board_out[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[35] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[35]_i_1_n_0 ),
        .Q(board_out[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[36] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[36]_i_1_n_0 ),
        .Q(board_out[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[37] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[37]_i_1_n_0 ),
        .Q(board_out[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[38] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[38]_i_1_n_0 ),
        .Q(board_out[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[39] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[39]_i_1_n_0 ),
        .Q(board_out[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[3] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[3]_i_1_n_0 ),
        .Q(board_out[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[40] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[40]_i_1_n_0 ),
        .Q(board_out[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[41] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[41]_i_1_n_0 ),
        .Q(board_out[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[42] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[42]_i_1_n_0 ),
        .Q(board_out[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[43] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[43]_i_1_n_0 ),
        .Q(board_out[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[44] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[44]_i_1_n_0 ),
        .Q(board_out[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[45] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[45]_i_1_n_0 ),
        .Q(board_out[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[46] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[46]_i_1_n_0 ),
        .Q(board_out[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[47] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[47]_i_1_n_0 ),
        .Q(board_out[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[48] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[48]_i_1_n_0 ),
        .Q(board_out[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[49] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[49]_i_1_n_0 ),
        .Q(board_out[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[4] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[4]_i_1_n_0 ),
        .Q(board_out[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[50] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[50]_i_1_n_0 ),
        .Q(board_out[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[51] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[51]_i_1_n_0 ),
        .Q(board_out[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[52] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[52]_i_1_n_0 ),
        .Q(board_out[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[53] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[53]_i_1_n_0 ),
        .Q(board_out[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[54] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[54]_i_1_n_0 ),
        .Q(board_out[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[55] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[55]_i_1_n_0 ),
        .Q(board_out[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[56] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[56]_i_1_n_0 ),
        .Q(board_out[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[57] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[57]_i_1_n_0 ),
        .Q(board_out[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[58] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[58]_i_1_n_0 ),
        .Q(board_out[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[59] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[59]_i_1_n_0 ),
        .Q(board_out[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[5] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[5]_i_1_n_0 ),
        .Q(board_out[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[60] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[60]_i_1_n_0 ),
        .Q(board_out[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[61] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[61]_i_1_n_0 ),
        .Q(board_out[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[62] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[62]_i_1_n_0 ),
        .Q(board_out[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[63] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[63]_i_1_n_0 ),
        .Q(board_out[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[64] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[64]_i_1_n_0 ),
        .Q(board_out[64]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[65] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[65]_i_1_n_0 ),
        .Q(board_out[65]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[66] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[66]_i_1_n_0 ),
        .Q(board_out[66]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[67] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[67]_i_1_n_0 ),
        .Q(board_out[67]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[68] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[68]_i_1_n_0 ),
        .Q(board_out[68]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[69] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[69]_i_1_n_0 ),
        .Q(board_out[69]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[6] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[6]_i_1_n_0 ),
        .Q(board_out[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[70] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[70]_i_1_n_0 ),
        .Q(board_out[70]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[71] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[71]_i_1_n_0 ),
        .Q(board_out[71]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[72] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[72]_i_1_n_0 ),
        .Q(board_out[72]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[73] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[73]_i_1_n_0 ),
        .Q(board_out[73]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[74] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[74]_i_1_n_0 ),
        .Q(board_out[74]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[75] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[75]_i_1_n_0 ),
        .Q(board_out[75]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[76] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[76]_i_1_n_0 ),
        .Q(board_out[76]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[77] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[77]_i_1_n_0 ),
        .Q(board_out[77]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[78] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[78]_i_1_n_0 ),
        .Q(board_out[78]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[79] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[79]_i_1_n_0 ),
        .Q(board_out[79]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[7] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[7]_i_1_n_0 ),
        .Q(board_out[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[80] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[80]_i_1_n_0 ),
        .Q(board_out[80]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[81] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[81]_i_1_n_0 ),
        .Q(board_out[81]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[82] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[82]_i_1_n_0 ),
        .Q(board_out[82]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[83] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[83]_i_1_n_0 ),
        .Q(board_out[83]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[84] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[84]_i_1_n_0 ),
        .Q(board_out[84]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[85] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[85]_i_1_n_0 ),
        .Q(board_out[85]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[86] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[86]_i_1_n_0 ),
        .Q(board_out[86]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[87] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[87]_i_1_n_0 ),
        .Q(board_out[87]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[88] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[88]_i_1_n_0 ),
        .Q(board_out[88]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[89] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[89]_i_1_n_0 ),
        .Q(board_out[89]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[8] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[8]_i_1_n_0 ),
        .Q(board_out[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[90] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[90]_i_1_n_0 ),
        .Q(board_out[90]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[91] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[91]_i_1_n_0 ),
        .Q(board_out[91]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[92] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[92]_i_1_n_0 ),
        .Q(board_out[92]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[93] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[93]_i_1_n_0 ),
        .Q(board_out[93]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[94] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[94]_i_1_n_0 ),
        .Q(board_out[94]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[95] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[95]_i_1_n_0 ),
        .Q(board_out[95]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[96] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[96]_i_1_n_0 ),
        .Q(board_out[96]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[97] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[97]_i_1_n_0 ),
        .Q(board_out[97]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[98] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[98]_i_1_n_0 ),
        .Q(board_out[98]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[99] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[99]_i_1_n_0 ),
        .Q(board_out[99]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \boardReg_reg[9] 
       (.C(clk),
        .CE(boardReg),
        .D(\boardReg[9]_i_1_n_0 ),
        .Q(board_out[9]),
        .R(rst));
  LUT6 #(
    .INIT(64'h00000000000000E0)) 
    checkDownReg_i_1
       (.I0(softDropPendingReg_reg_n_0),
        .I1(tickGamePendingReg_reg_n_0),
        .I2(\checkXReg[4]_i_4_n_0 ),
        .I3(moveLeftPendingReg_reg_n_0),
        .I4(moveRightPendingReg_reg_n_0),
        .I5(rotateCwPendingReg_reg_n_0),
        .O(checkDownReg));
  FDRE #(
    .INIT(1'b0)) 
    checkDownReg_reg
       (.C(clk),
        .CE(checkModeReg),
        .D(checkDownReg),
        .Q(checkDownReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hF3BBF3FB00880008)) 
    checkHitReg_i_1
       (.I0(checkHitReg_i_2_n_0),
        .I1(\checkIndexReg[3]_i_3_n_0 ),
        .I2(checkHitReg_i_3_n_0),
        .I3(checkHitReg_i_4_n_0),
        .I4(checkHitReg_i_5_n_0),
        .I5(checkHitReg_reg_n_0),
        .O(checkHitReg_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_106
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_106_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_107
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_107_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_108
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_108_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_109
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_109_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_110
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_110_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_111
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_111_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_112
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_112_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_113
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_113_n_0));
  LUT6 #(
    .INIT(64'hFFFFFB7FF10EF68D)) 
    checkHitReg_i_12
       (.I0(\checkKindReg_reg_n_0_[0] ),
        .I1(\checkRotationReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .I4(\checkIndexReg_reg_n_0_[2] ),
        .I5(\checkIndexReg_reg_n_0_[3] ),
        .O(checkHitReg_i_12_n_0));
  LUT5 #(
    .INIT(32'hBBB8B8BB)) 
    checkHitReg_i_13
       (.I0(checkHitReg_i_30_n_0),
        .I1(\checkKindReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[3] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .I4(\checkIndexReg_reg_n_0_[0] ),
        .O(checkHitReg_i_13_n_0));
  LUT4 #(
    .INIT(16'hF960)) 
    checkHitReg_i_130
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[205]),
        .I3(board_out[204]),
        .O(checkHitReg_i_130_n_0));
  LUT4 #(
    .INIT(16'hF960)) 
    checkHitReg_i_131
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[207]),
        .I3(board_out[206]),
        .O(checkHitReg_i_131_n_0));
  LUT4 #(
    .INIT(16'hF960)) 
    checkHitReg_i_132
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[201]),
        .I3(board_out[200]),
        .O(checkHitReg_i_132_n_0));
  LUT4 #(
    .INIT(16'hF960)) 
    checkHitReg_i_133
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[203]),
        .I3(board_out[202]),
        .O(checkHitReg_i_133_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_134
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[197]),
        .I3(board_out[196]),
        .O(checkHitReg_i_134_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_135
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[199]),
        .I3(board_out[198]),
        .O(checkHitReg_i_135_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_136
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[193]),
        .I3(board_out[192]),
        .O(checkHitReg_i_136_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_137
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[195]),
        .I3(board_out[194]),
        .O(checkHitReg_i_137_n_0));
  LUT4 #(
    .INIT(16'hF960)) 
    checkHitReg_i_138
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[217]),
        .I3(board_out[216]),
        .O(checkHitReg_i_138_n_0));
  LUT4 #(
    .INIT(16'hF960)) 
    checkHitReg_i_139
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[219]),
        .I3(board_out[218]),
        .O(checkHitReg_i_139_n_0));
  LUT6 #(
    .INIT(64'hEF45EFEFFFFFFFFF)) 
    checkHitReg_i_14
       (.I0(\checkRotationReg_reg_n_0_[0] ),
        .I1(\checkIndexReg_reg_n_0_[3] ),
        .I2(\checkIndexReg_reg_n_0_[2] ),
        .I3(\checkIndexReg_reg_n_0_[0] ),
        .I4(\checkIndexReg_reg_n_0_[1] ),
        .I5(\checkKindReg_reg_n_0_[0] ),
        .O(checkHitReg_i_14_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_140
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[213]),
        .I3(board_out[212]),
        .O(checkHitReg_i_140_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_141
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[215]),
        .I3(board_out[214]),
        .O(checkHitReg_i_141_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_142
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[209]),
        .I3(board_out[208]),
        .O(checkHitReg_i_142_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_143
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[211]),
        .I3(board_out[210]),
        .O(checkHitReg_i_143_n_0));
  LUT6 #(
    .INIT(64'h8888800080000000)) 
    checkHitReg_i_15
       (.I0(\checkXReg_reg_n_0_[3] ),
        .I1(\checkXReg_reg_n_0_[2] ),
        .I2(\checkIndexReg_reg_n_0_[0] ),
        .I3(\checkXReg_reg_n_0_[0] ),
        .I4(\checkIndexReg_reg_n_0_[1] ),
        .I5(\checkXReg_reg_n_0_[1] ),
        .O(checkHitReg_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFE8000000000)) 
    checkHitReg_i_17
       (.I0(\checkYReg_reg_n_0_[1] ),
        .I1(\checkIndexReg_reg_n_0_[3] ),
        .I2(checkHitReg_i_39_n_0),
        .I3(\checkYReg_reg_n_0_[2] ),
        .I4(\checkYReg_reg_n_0_[3] ),
        .I5(\checkYReg_reg_n_0_[4] ),
        .O(checkHitReg_i_17_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_176
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_176_n_0));
  LUT6 #(
    .INIT(64'h002A2AAAAA808000)) 
    checkHitReg_i_177
       (.I0(\checkXReg_reg_n_0_[3] ),
        .I1(\checkIndexReg_reg_n_0_[0] ),
        .I2(\checkXReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .I4(\checkXReg_reg_n_0_[1] ),
        .I5(\checkXReg_reg_n_0_[2] ),
        .O(checkHitReg_i_177_n_0));
  LUT4 #(
    .INIT(16'h0660)) 
    checkHitReg_i_178
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(\checkXReg_reg_n_0_[1] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .O(checkHitReg_i_178_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_179
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_179_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    checkHitReg_i_180
       (.I0(checkHitReg_i_15_n_0),
        .I1(\checkXReg_reg_n_0_[4] ),
        .O(checkHitReg_i_180_n_0));
  LUT6 #(
    .INIT(64'h55404000002A2AAA)) 
    checkHitReg_i_181
       (.I0(\checkXReg_reg_n_0_[3] ),
        .I1(\checkIndexReg_reg_n_0_[0] ),
        .I2(\checkXReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .I4(\checkXReg_reg_n_0_[1] ),
        .I5(\checkXReg_reg_n_0_[2] ),
        .O(checkHitReg_i_181_n_0));
  LUT4 #(
    .INIT(16'h8118)) 
    checkHitReg_i_182
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[1] ),
        .I3(\checkXReg_reg_n_0_[1] ),
        .O(checkHitReg_i_182_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_183
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[145]),
        .I3(board_out[144]),
        .O(checkHitReg_i_183_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_184
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[147]),
        .I3(board_out[146]),
        .O(checkHitReg_i_184_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_185
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[149]),
        .I3(board_out[148]),
        .O(checkHitReg_i_185_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_186
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[151]),
        .I3(board_out[150]),
        .O(checkHitReg_i_186_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_187
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[153]),
        .I3(board_out[152]),
        .O(checkHitReg_i_187_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_188
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[155]),
        .I3(board_out[154]),
        .O(checkHitReg_i_188_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_189
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[157]),
        .I3(board_out[156]),
        .O(checkHitReg_i_189_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_190
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[159]),
        .I3(board_out[158]),
        .O(checkHitReg_i_190_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_191
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[129]),
        .I3(board_out[128]),
        .O(checkHitReg_i_191_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_192
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[131]),
        .I3(board_out[130]),
        .O(checkHitReg_i_192_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_193
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[133]),
        .I3(board_out[132]),
        .O(checkHitReg_i_193_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_194
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[135]),
        .I3(board_out[134]),
        .O(checkHitReg_i_194_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_195
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[137]),
        .I3(board_out[136]),
        .O(checkHitReg_i_195_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_196
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[139]),
        .I3(board_out[138]),
        .O(checkHitReg_i_196_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_197
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[141]),
        .I3(board_out[140]),
        .O(checkHitReg_i_197_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_198
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[143]),
        .I3(board_out[142]),
        .O(checkHitReg_i_198_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_199
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[177]),
        .I3(board_out[176]),
        .O(checkHitReg_i_199_n_0));
  (* SOFT_HLUTNM = "soft_lutpair321" *) 
  LUT2 #(
    .INIT(4'h1)) 
    checkHitReg_i_2
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[0]),
        .O(checkHitReg_i_2_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_200
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[179]),
        .I3(board_out[178]),
        .O(checkHitReg_i_200_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_201
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[181]),
        .I3(board_out[180]),
        .O(checkHitReg_i_201_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_202
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[183]),
        .I3(board_out[182]),
        .O(checkHitReg_i_202_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_203
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[185]),
        .I3(board_out[184]),
        .O(checkHitReg_i_203_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_204
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[187]),
        .I3(board_out[186]),
        .O(checkHitReg_i_204_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_205
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[189]),
        .I3(board_out[188]),
        .O(checkHitReg_i_205_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_206
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[191]),
        .I3(board_out[190]),
        .O(checkHitReg_i_206_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_207
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[161]),
        .I3(board_out[160]),
        .O(checkHitReg_i_207_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_208
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[163]),
        .I3(board_out[162]),
        .O(checkHitReg_i_208_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_209
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[165]),
        .I3(board_out[164]),
        .O(checkHitReg_i_209_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_210
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[167]),
        .I3(board_out[166]),
        .O(checkHitReg_i_210_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_211
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[169]),
        .I3(board_out[168]),
        .O(checkHitReg_i_211_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_212
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[171]),
        .I3(board_out[170]),
        .O(checkHitReg_i_212_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_213
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[173]),
        .I3(board_out[172]),
        .O(checkHitReg_i_213_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_214
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[175]),
        .I3(board_out[174]),
        .O(checkHitReg_i_214_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_215
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[25]),
        .I3(board_out[24]),
        .O(checkHitReg_i_215_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_216
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[27]),
        .I3(board_out[26]),
        .O(checkHitReg_i_216_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_217
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[29]),
        .I3(board_out[28]),
        .O(checkHitReg_i_217_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_218
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[31]),
        .I3(board_out[30]),
        .O(checkHitReg_i_218_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_219
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[17]),
        .I3(board_out[16]),
        .O(checkHitReg_i_219_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_220
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[19]),
        .I3(board_out[18]),
        .O(checkHitReg_i_220_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_221
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[21]),
        .I3(board_out[20]),
        .O(checkHitReg_i_221_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_222
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[23]),
        .I3(board_out[22]),
        .O(checkHitReg_i_222_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_223
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[9]),
        .I3(board_out[8]),
        .O(checkHitReg_i_223_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_224
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[11]),
        .I3(board_out[10]),
        .O(checkHitReg_i_224_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_225
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[13]),
        .I3(board_out[12]),
        .O(checkHitReg_i_225_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_226
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[15]),
        .I3(board_out[14]),
        .O(checkHitReg_i_226_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_227
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[1]),
        .I3(board_out[0]),
        .O(checkHitReg_i_227_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_228
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[3]),
        .I3(board_out[2]),
        .O(checkHitReg_i_228_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_229
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[5]),
        .I3(board_out[4]),
        .O(checkHitReg_i_229_n_0));
  LUT3 #(
    .INIT(8'hD2)) 
    checkHitReg_i_23
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .I2(occ_index0[7]),
        .O(checkHitReg_i_23_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_230
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[7]),
        .I3(board_out[6]),
        .O(checkHitReg_i_230_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_231
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[57]),
        .I3(board_out[56]),
        .O(checkHitReg_i_231_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_232
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[59]),
        .I3(board_out[58]),
        .O(checkHitReg_i_232_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_233
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[61]),
        .I3(board_out[60]),
        .O(checkHitReg_i_233_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_234
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[63]),
        .I3(board_out[62]),
        .O(checkHitReg_i_234_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_235
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[49]),
        .I3(board_out[48]),
        .O(checkHitReg_i_235_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_236
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[51]),
        .I3(board_out[50]),
        .O(checkHitReg_i_236_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_237
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[53]),
        .I3(board_out[52]),
        .O(checkHitReg_i_237_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_238
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[55]),
        .I3(board_out[54]),
        .O(checkHitReg_i_238_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_239
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[41]),
        .I3(board_out[40]),
        .O(checkHitReg_i_239_n_0));
  LUT3 #(
    .INIT(8'hD2)) 
    checkHitReg_i_24
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .I2(occ_index0[6]),
        .O(checkHitReg_i_24_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_240
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[43]),
        .I3(board_out[42]),
        .O(checkHitReg_i_240_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_241
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[45]),
        .I3(board_out[44]),
        .O(checkHitReg_i_241_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_242
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[47]),
        .I3(board_out[46]),
        .O(checkHitReg_i_242_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_243
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[33]),
        .I3(board_out[32]),
        .O(checkHitReg_i_243_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_244
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[35]),
        .I3(board_out[34]),
        .O(checkHitReg_i_244_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_245
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[37]),
        .I3(board_out[36]),
        .O(checkHitReg_i_245_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_246
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[39]),
        .I3(board_out[38]),
        .O(checkHitReg_i_246_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_247
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[89]),
        .I3(board_out[88]),
        .O(checkHitReg_i_247_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_248
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[91]),
        .I3(board_out[90]),
        .O(checkHitReg_i_248_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_249
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[93]),
        .I3(board_out[92]),
        .O(checkHitReg_i_249_n_0));
  LUT3 #(
    .INIT(8'hD2)) 
    checkHitReg_i_25
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .I2(occ_index0[5]),
        .O(checkHitReg_i_25_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_250
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[95]),
        .I3(board_out[94]),
        .O(checkHitReg_i_250_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_251
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[81]),
        .I3(board_out[80]),
        .O(checkHitReg_i_251_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_252
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[83]),
        .I3(board_out[82]),
        .O(checkHitReg_i_252_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_253
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[85]),
        .I3(board_out[84]),
        .O(checkHitReg_i_253_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_254
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[87]),
        .I3(board_out[86]),
        .O(checkHitReg_i_254_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_255
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[73]),
        .I3(board_out[72]),
        .O(checkHitReg_i_255_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_256
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[75]),
        .I3(board_out[74]),
        .O(checkHitReg_i_256_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_257
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[77]),
        .I3(board_out[76]),
        .O(checkHitReg_i_257_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_258
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[79]),
        .I3(board_out[78]),
        .O(checkHitReg_i_258_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_259
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[65]),
        .I3(board_out[64]),
        .O(checkHitReg_i_259_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_260
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[67]),
        .I3(board_out[66]),
        .O(checkHitReg_i_260_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_261
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[69]),
        .I3(board_out[68]),
        .O(checkHitReg_i_261_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_262
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[71]),
        .I3(board_out[70]),
        .O(checkHitReg_i_262_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_263
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[121]),
        .I3(board_out[120]),
        .O(checkHitReg_i_263_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_264
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[123]),
        .I3(board_out[122]),
        .O(checkHitReg_i_264_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_265
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[125]),
        .I3(board_out[124]),
        .O(checkHitReg_i_265_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_266
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[127]),
        .I3(board_out[126]),
        .O(checkHitReg_i_266_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_267
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[113]),
        .I3(board_out[112]),
        .O(checkHitReg_i_267_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_268
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[115]),
        .I3(board_out[114]),
        .O(checkHitReg_i_268_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_269
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[117]),
        .I3(board_out[116]),
        .O(checkHitReg_i_269_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_270
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[119]),
        .I3(board_out[118]),
        .O(checkHitReg_i_270_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_271
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[105]),
        .I3(board_out[104]),
        .O(checkHitReg_i_271_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_272
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[107]),
        .I3(board_out[106]),
        .O(checkHitReg_i_272_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_273
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[109]),
        .I3(board_out[108]),
        .O(checkHitReg_i_273_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_274
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[111]),
        .I3(board_out[110]),
        .O(checkHitReg_i_274_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_275
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[97]),
        .I3(board_out[96]),
        .O(checkHitReg_i_275_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_276
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[99]),
        .I3(board_out[98]),
        .O(checkHitReg_i_276_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_277
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[101]),
        .I3(board_out[100]),
        .O(checkHitReg_i_277_n_0));
  LUT4 #(
    .INIT(16'h069F)) 
    checkHitReg_i_278
       (.I0(\checkIndexReg_reg_n_0_[0] ),
        .I1(\checkXReg_reg_n_0_[0] ),
        .I2(board_out[103]),
        .I3(board_out[102]),
        .O(checkHitReg_i_278_n_0));
  LUT6 #(
    .INIT(64'hFFFFF033FCDBFC7E)) 
    checkHitReg_i_28
       (.I0(\checkRotationReg_reg_n_0_[1] ),
        .I1(\checkRotationReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[3] ),
        .I3(\checkIndexReg_reg_n_0_[2] ),
        .I4(\checkIndexReg_reg_n_0_[1] ),
        .I5(\checkIndexReg_reg_n_0_[0] ),
        .O(checkHitReg_i_28_n_0));
  LUT6 #(
    .INIT(64'hFFFFFCBEF033FCD7)) 
    checkHitReg_i_29
       (.I0(\checkRotationReg_reg_n_0_[1] ),
        .I1(\checkRotationReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[3] ),
        .I3(\checkIndexReg_reg_n_0_[2] ),
        .I4(\checkIndexReg_reg_n_0_[0] ),
        .I5(\checkIndexReg_reg_n_0_[1] ),
        .O(checkHitReg_i_29_n_0));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT4 #(
    .INIT(16'hBB3B)) 
    checkHitReg_i_3
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .I2(\checkModeReg_reg_n_0_[2] ),
        .I3(checkHitReg_reg_n_0),
        .O(checkHitReg_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFFF8FFF012F4FF)) 
    checkHitReg_i_30
       (.I0(\checkRotationReg_reg_n_0_[1] ),
        .I1(\checkRotationReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[3] ),
        .I3(\checkIndexReg_reg_n_0_[2] ),
        .I4(\checkIndexReg_reg_n_0_[0] ),
        .I5(\checkIndexReg_reg_n_0_[1] ),
        .O(checkHitReg_i_30_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_32
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_32_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_33
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_33_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_34
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_34_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_35
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_35_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_36
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_36_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_37
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_37_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_38
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_38_n_0));
  (* SOFT_HLUTNM = "soft_lutpair297" *) 
  LUT2 #(
    .INIT(4'h8)) 
    checkHitReg_i_39
       (.I0(\checkYReg_reg_n_0_[0] ),
        .I1(\checkIndexReg_reg_n_0_[2] ),
        .O(checkHitReg_i_39_n_0));
  LUT5 #(
    .INIT(32'hABBBABAA)) 
    checkHitReg_i_4
       (.I0(checkHitReg_i_6_n_0),
        .I1(checkHitReg_i_7_n_0),
        .I2(checkHitReg_reg_i_8_n_0),
        .I3(checkHitReg_reg_i_9_n_5),
        .I4(checkHitReg_reg_i_10_n_0),
        .O(checkHitReg_i_4_n_0));
  LUT6 #(
    .INIT(64'h30303F3F505F505F)) 
    checkHitReg_i_40
       (.I0(checkHitReg_reg_i_72_n_0),
        .I1(checkHitReg_reg_i_73_n_0),
        .I2(checkHitReg_reg_i_20_n_4),
        .I3(checkHitReg_reg_i_74_n_0),
        .I4(checkHitReg_reg_i_75_n_0),
        .I5(checkHitReg_reg_i_20_n_5),
        .O(checkHitReg_i_40_n_0));
  LUT6 #(
    .INIT(64'h30303F3F505F505F)) 
    checkHitReg_i_41
       (.I0(checkHitReg_reg_i_76_n_0),
        .I1(checkHitReg_reg_i_77_n_0),
        .I2(checkHitReg_reg_i_20_n_4),
        .I3(checkHitReg_reg_i_78_n_0),
        .I4(checkHitReg_reg_i_79_n_0),
        .I5(checkHitReg_reg_i_20_n_5),
        .O(checkHitReg_i_41_n_0));
  LUT6 #(
    .INIT(64'hA0AFA0AFC0C0CFCF)) 
    checkHitReg_i_42
       (.I0(checkHitReg_reg_i_80_n_0),
        .I1(checkHitReg_reg_i_81_n_0),
        .I2(checkHitReg_reg_i_20_n_5),
        .I3(checkHitReg_reg_i_82_n_0),
        .I4(checkHitReg_reg_i_83_n_0),
        .I5(checkHitReg_reg_i_20_n_6),
        .O(checkHitReg_i_42_n_0));
  LUT5 #(
    .INIT(32'h8B8B88BB)) 
    checkHitReg_i_43
       (.I0(checkHitReg_reg_i_84_n_0),
        .I1(checkHitReg_reg_i_20_n_5),
        .I2(checkHitReg_reg_i_85_n_0),
        .I3(checkHitReg_reg_i_86_n_0),
        .I4(checkHitReg_reg_i_20_n_6),
        .O(checkHitReg_i_43_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    checkHitReg_i_44
       (.I0(\checkXReg_reg_n_0_[0] ),
        .I1(\checkIndexReg_reg_n_0_[0] ),
        .I2(\checkXReg_reg_n_0_[1] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .O(C[1]));
  LUT3 #(
    .INIT(8'h96)) 
    checkHitReg_i_45
       (.I0(occ_index0[4]),
        .I1(checkHitReg_i_15_n_0),
        .I2(\checkXReg_reg_n_0_[4] ),
        .O(checkHitReg_i_45_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    checkHitReg_i_46
       (.I0(occ_index0[3]),
        .I1(C[3]),
        .O(checkHitReg_i_46_n_0));
  LUT6 #(
    .INIT(64'hAA959555556A6AAA)) 
    checkHitReg_i_47
       (.I0(occ_index0[2]),
        .I1(\checkIndexReg_reg_n_0_[0] ),
        .I2(\checkXReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .I4(\checkXReg_reg_n_0_[1] ),
        .I5(\checkXReg_reg_n_0_[2] ),
        .O(checkHitReg_i_47_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    checkHitReg_i_48
       (.I0(\checkIndexReg_reg_n_0_[2] ),
        .I1(\checkYReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[1] ),
        .I3(\checkXReg_reg_n_0_[1] ),
        .I4(\checkIndexReg_reg_n_0_[0] ),
        .I5(\checkXReg_reg_n_0_[0] ),
        .O(checkHitReg_i_48_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    checkHitReg_i_49
       (.I0(checkHitReg_i_88_n_0),
        .I1(\checkYReg_reg_n_0_[4] ),
        .O(checkHitReg_i_49_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_5
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .O(checkHitReg_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    checkHitReg_i_50
       (.I0(\checkYReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_88_n_0),
        .O(checkHitReg_i_50_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    checkHitReg_i_51
       (.I0(\checkYReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_88_n_0),
        .I2(y[3]),
        .O(checkHitReg_i_51_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    checkHitReg_i_52
       (.I0(\checkYReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_88_n_0),
        .O(y[4]));
  LUT6 #(
    .INIT(64'h66666AAA6AAAAAAA)) 
    checkHitReg_i_53
       (.I0(\checkYReg_reg_n_0_[3] ),
        .I1(\checkYReg_reg_n_0_[2] ),
        .I2(\checkYReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[2] ),
        .I4(\checkIndexReg_reg_n_0_[3] ),
        .I5(\checkYReg_reg_n_0_[1] ),
        .O(y[3]));
  LUT2 #(
    .INIT(4'h6)) 
    checkHitReg_i_54
       (.I0(\checkYReg_reg_n_0_[0] ),
        .I1(\checkIndexReg_reg_n_0_[2] ),
        .O(y[0]));
  LUT6 #(
    .INIT(64'hAA959555556A6AAA)) 
    checkHitReg_i_55
       (.I0(\checkYReg_reg_n_0_[2] ),
        .I1(\checkYReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[2] ),
        .I3(\checkIndexReg_reg_n_0_[3] ),
        .I4(\checkYReg_reg_n_0_[1] ),
        .I5(y[4]),
        .O(checkHitReg_i_55_n_0));
  LUT5 #(
    .INIT(32'h69999666)) 
    checkHitReg_i_56
       (.I0(\checkIndexReg_reg_n_0_[3] ),
        .I1(\checkYReg_reg_n_0_[1] ),
        .I2(\checkYReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[2] ),
        .I4(y[3]),
        .O(checkHitReg_i_56_n_0));
  LUT5 #(
    .INIT(32'h69565696)) 
    checkHitReg_i_57
       (.I0(\checkYReg_reg_n_0_[2] ),
        .I1(\checkYReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[2] ),
        .I3(\checkIndexReg_reg_n_0_[3] ),
        .I4(\checkYReg_reg_n_0_[1] ),
        .O(checkHitReg_i_57_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    checkHitReg_i_58
       (.I0(\checkIndexReg_reg_n_0_[2] ),
        .I1(\checkYReg_reg_n_0_[0] ),
        .I2(\checkYReg_reg_n_0_[1] ),
        .I3(\checkIndexReg_reg_n_0_[3] ),
        .O(y[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    checkHitReg_i_59
       (.I0(checkHitReg_reg_i_89_n_0),
        .I1(checkHitReg_reg_i_90_n_0),
        .I2(checkHitReg_reg_i_20_n_4),
        .I3(checkHitReg_reg_i_91_n_0),
        .I4(checkHitReg_reg_i_20_n_5),
        .I5(checkHitReg_reg_i_92_n_0),
        .O(checkHitReg_i_59_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    checkHitReg_i_6
       (.I0(checkHitReg_reg_i_11_n_0),
        .I1(checkHitReg_i_12_n_0),
        .I2(\checkKindReg_reg_n_0_[2] ),
        .I3(checkHitReg_i_13_n_0),
        .I4(\checkKindReg_reg_n_0_[1] ),
        .I5(checkHitReg_i_14_n_0),
        .O(checkHitReg_i_6_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    checkHitReg_i_60
       (.I0(checkHitReg_reg_i_93_n_0),
        .I1(checkHitReg_reg_i_94_n_0),
        .I2(checkHitReg_reg_i_20_n_4),
        .I3(checkHitReg_reg_i_95_n_0),
        .I4(checkHitReg_reg_i_20_n_5),
        .I5(checkHitReg_reg_i_96_n_0),
        .O(checkHitReg_i_60_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    checkHitReg_i_61
       (.I0(checkHitReg_reg_i_97_n_0),
        .I1(checkHitReg_reg_i_98_n_0),
        .I2(checkHitReg_reg_i_20_n_4),
        .I3(checkHitReg_reg_i_99_n_0),
        .I4(checkHitReg_reg_i_20_n_5),
        .I5(checkHitReg_reg_i_100_n_0),
        .O(checkHitReg_i_61_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    checkHitReg_i_62
       (.I0(checkHitReg_reg_i_101_n_0),
        .I1(checkHitReg_reg_i_102_n_0),
        .I2(checkHitReg_reg_i_20_n_4),
        .I3(checkHitReg_reg_i_103_n_0),
        .I4(checkHitReg_reg_i_20_n_5),
        .I5(checkHitReg_reg_i_104_n_0),
        .O(checkHitReg_i_62_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_64
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_64_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_65
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_65_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_66
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_66_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    checkHitReg_i_67
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_67_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_68
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_68_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_69
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_69_n_0));
  LUT4 #(
    .INIT(16'hFFF2)) 
    checkHitReg_i_7
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .I2(get_occ3),
        .I3(checkHitReg_i_17_n_0),
        .O(checkHitReg_i_7_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_70
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_70_n_0));
  LUT2 #(
    .INIT(4'hD)) 
    checkHitReg_i_71
       (.I0(\checkXReg_reg_n_0_[4] ),
        .I1(checkHitReg_i_15_n_0),
        .O(checkHitReg_i_71_n_0));
  LUT6 #(
    .INIT(64'h66666AAA6AAAAAAA)) 
    checkHitReg_i_87
       (.I0(\checkXReg_reg_n_0_[3] ),
        .I1(\checkXReg_reg_n_0_[2] ),
        .I2(\checkIndexReg_reg_n_0_[0] ),
        .I3(\checkXReg_reg_n_0_[0] ),
        .I4(\checkIndexReg_reg_n_0_[1] ),
        .I5(\checkXReg_reg_n_0_[1] ),
        .O(C[3]));
  LUT6 #(
    .INIT(64'hAA80800000000000)) 
    checkHitReg_i_88
       (.I0(\checkYReg_reg_n_0_[2] ),
        .I1(\checkYReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[2] ),
        .I3(\checkIndexReg_reg_n_0_[3] ),
        .I4(\checkYReg_reg_n_0_[1] ),
        .I5(\checkYReg_reg_n_0_[3] ),
        .O(checkHitReg_i_88_n_0));
  FDRE #(
    .INIT(1'b0)) 
    checkHitReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(checkHitReg_i_1_n_0),
        .Q(checkHitReg_reg_n_0),
        .R(rst));
  MUXF8 checkHitReg_reg_i_10
       (.I0(checkHitReg_reg_i_26_n_0),
        .I1(checkHitReg_reg_i_27_n_0),
        .O(checkHitReg_reg_i_10_n_0),
        .S(checkHitReg_reg_i_9_n_6));
  MUXF8 checkHitReg_reg_i_100
       (.I0(checkHitReg_reg_i_166_n_0),
        .I1(checkHitReg_reg_i_167_n_0),
        .O(checkHitReg_reg_i_100_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_101
       (.I0(checkHitReg_reg_i_168_n_0),
        .I1(checkHitReg_reg_i_169_n_0),
        .O(checkHitReg_reg_i_101_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_102
       (.I0(checkHitReg_reg_i_170_n_0),
        .I1(checkHitReg_reg_i_171_n_0),
        .O(checkHitReg_reg_i_102_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_103
       (.I0(checkHitReg_reg_i_172_n_0),
        .I1(checkHitReg_reg_i_173_n_0),
        .O(checkHitReg_reg_i_103_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_104
       (.I0(checkHitReg_reg_i_174_n_0),
        .I1(checkHitReg_reg_i_175_n_0),
        .O(checkHitReg_reg_i_104_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 checkHitReg_reg_i_105
       (.CI(1'b0),
        .CO({checkHitReg_reg_i_105_n_0,checkHitReg_reg_i_105_n_1,checkHitReg_reg_i_105_n_2,checkHitReg_reg_i_105_n_3}),
        .CYINIT(1'b1),
        .DI({checkHitReg_i_176_n_0,1'b1,checkHitReg_i_177_n_0,checkHitReg_i_178_n_0}),
        .O(NLW_checkHitReg_reg_i_105_O_UNCONNECTED[3:0]),
        .S({checkHitReg_i_179_n_0,checkHitReg_i_180_n_0,checkHitReg_i_181_n_0,checkHitReg_i_182_n_0}));
  MUXF7 checkHitReg_reg_i_11
       (.I0(checkHitReg_i_28_n_0),
        .I1(checkHitReg_i_29_n_0),
        .O(checkHitReg_reg_i_11_n_0),
        .S(\checkKindReg_reg_n_0_[0] ));
  MUXF7 checkHitReg_reg_i_114
       (.I0(checkHitReg_i_183_n_0),
        .I1(checkHitReg_i_184_n_0),
        .O(checkHitReg_reg_i_114_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_115
       (.I0(checkHitReg_i_185_n_0),
        .I1(checkHitReg_i_186_n_0),
        .O(checkHitReg_reg_i_115_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_116
       (.I0(checkHitReg_i_187_n_0),
        .I1(checkHitReg_i_188_n_0),
        .O(checkHitReg_reg_i_116_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_117
       (.I0(checkHitReg_i_189_n_0),
        .I1(checkHitReg_i_190_n_0),
        .O(checkHitReg_reg_i_117_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_118
       (.I0(checkHitReg_i_191_n_0),
        .I1(checkHitReg_i_192_n_0),
        .O(checkHitReg_reg_i_118_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_119
       (.I0(checkHitReg_i_193_n_0),
        .I1(checkHitReg_i_194_n_0),
        .O(checkHitReg_reg_i_119_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_120
       (.I0(checkHitReg_i_195_n_0),
        .I1(checkHitReg_i_196_n_0),
        .O(checkHitReg_reg_i_120_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_121
       (.I0(checkHitReg_i_197_n_0),
        .I1(checkHitReg_i_198_n_0),
        .O(checkHitReg_reg_i_121_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_122
       (.I0(checkHitReg_i_199_n_0),
        .I1(checkHitReg_i_200_n_0),
        .O(checkHitReg_reg_i_122_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_123
       (.I0(checkHitReg_i_201_n_0),
        .I1(checkHitReg_i_202_n_0),
        .O(checkHitReg_reg_i_123_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_124
       (.I0(checkHitReg_i_203_n_0),
        .I1(checkHitReg_i_204_n_0),
        .O(checkHitReg_reg_i_124_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_125
       (.I0(checkHitReg_i_205_n_0),
        .I1(checkHitReg_i_206_n_0),
        .O(checkHitReg_reg_i_125_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_126
       (.I0(checkHitReg_i_207_n_0),
        .I1(checkHitReg_i_208_n_0),
        .O(checkHitReg_reg_i_126_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_127
       (.I0(checkHitReg_i_209_n_0),
        .I1(checkHitReg_i_210_n_0),
        .O(checkHitReg_reg_i_127_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_128
       (.I0(checkHitReg_i_211_n_0),
        .I1(checkHitReg_i_212_n_0),
        .O(checkHitReg_reg_i_128_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_129
       (.I0(checkHitReg_i_213_n_0),
        .I1(checkHitReg_i_214_n_0),
        .O(checkHitReg_reg_i_129_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_144
       (.I0(checkHitReg_i_215_n_0),
        .I1(checkHitReg_i_216_n_0),
        .O(checkHitReg_reg_i_144_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_145
       (.I0(checkHitReg_i_217_n_0),
        .I1(checkHitReg_i_218_n_0),
        .O(checkHitReg_reg_i_145_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_146
       (.I0(checkHitReg_i_219_n_0),
        .I1(checkHitReg_i_220_n_0),
        .O(checkHitReg_reg_i_146_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_147
       (.I0(checkHitReg_i_221_n_0),
        .I1(checkHitReg_i_222_n_0),
        .O(checkHitReg_reg_i_147_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_148
       (.I0(checkHitReg_i_223_n_0),
        .I1(checkHitReg_i_224_n_0),
        .O(checkHitReg_reg_i_148_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_149
       (.I0(checkHitReg_i_225_n_0),
        .I1(checkHitReg_i_226_n_0),
        .O(checkHitReg_reg_i_149_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_150
       (.I0(checkHitReg_i_227_n_0),
        .I1(checkHitReg_i_228_n_0),
        .O(checkHitReg_reg_i_150_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_151
       (.I0(checkHitReg_i_229_n_0),
        .I1(checkHitReg_i_230_n_0),
        .O(checkHitReg_reg_i_151_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_152
       (.I0(checkHitReg_i_231_n_0),
        .I1(checkHitReg_i_232_n_0),
        .O(checkHitReg_reg_i_152_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_153
       (.I0(checkHitReg_i_233_n_0),
        .I1(checkHitReg_i_234_n_0),
        .O(checkHitReg_reg_i_153_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_154
       (.I0(checkHitReg_i_235_n_0),
        .I1(checkHitReg_i_236_n_0),
        .O(checkHitReg_reg_i_154_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_155
       (.I0(checkHitReg_i_237_n_0),
        .I1(checkHitReg_i_238_n_0),
        .O(checkHitReg_reg_i_155_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_156
       (.I0(checkHitReg_i_239_n_0),
        .I1(checkHitReg_i_240_n_0),
        .O(checkHitReg_reg_i_156_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_157
       (.I0(checkHitReg_i_241_n_0),
        .I1(checkHitReg_i_242_n_0),
        .O(checkHitReg_reg_i_157_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_158
       (.I0(checkHitReg_i_243_n_0),
        .I1(checkHitReg_i_244_n_0),
        .O(checkHitReg_reg_i_158_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_159
       (.I0(checkHitReg_i_245_n_0),
        .I1(checkHitReg_i_246_n_0),
        .O(checkHitReg_reg_i_159_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 checkHitReg_reg_i_16
       (.CI(checkHitReg_reg_i_31_n_0),
        .CO({get_occ3,checkHitReg_reg_i_16_n_1,checkHitReg_reg_i_16_n_2,checkHitReg_reg_i_16_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,checkHitReg_i_32_n_0,checkHitReg_i_33_n_0,checkHitReg_i_34_n_0}),
        .O(NLW_checkHitReg_reg_i_16_O_UNCONNECTED[3:0]),
        .S({checkHitReg_i_35_n_0,checkHitReg_i_36_n_0,checkHitReg_i_37_n_0,checkHitReg_i_38_n_0}));
  MUXF7 checkHitReg_reg_i_160
       (.I0(checkHitReg_i_247_n_0),
        .I1(checkHitReg_i_248_n_0),
        .O(checkHitReg_reg_i_160_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_161
       (.I0(checkHitReg_i_249_n_0),
        .I1(checkHitReg_i_250_n_0),
        .O(checkHitReg_reg_i_161_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_162
       (.I0(checkHitReg_i_251_n_0),
        .I1(checkHitReg_i_252_n_0),
        .O(checkHitReg_reg_i_162_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_163
       (.I0(checkHitReg_i_253_n_0),
        .I1(checkHitReg_i_254_n_0),
        .O(checkHitReg_reg_i_163_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_164
       (.I0(checkHitReg_i_255_n_0),
        .I1(checkHitReg_i_256_n_0),
        .O(checkHitReg_reg_i_164_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_165
       (.I0(checkHitReg_i_257_n_0),
        .I1(checkHitReg_i_258_n_0),
        .O(checkHitReg_reg_i_165_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_166
       (.I0(checkHitReg_i_259_n_0),
        .I1(checkHitReg_i_260_n_0),
        .O(checkHitReg_reg_i_166_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_167
       (.I0(checkHitReg_i_261_n_0),
        .I1(checkHitReg_i_262_n_0),
        .O(checkHitReg_reg_i_167_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_168
       (.I0(checkHitReg_i_263_n_0),
        .I1(checkHitReg_i_264_n_0),
        .O(checkHitReg_reg_i_168_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_169
       (.I0(checkHitReg_i_265_n_0),
        .I1(checkHitReg_i_266_n_0),
        .O(checkHitReg_reg_i_169_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_170
       (.I0(checkHitReg_i_267_n_0),
        .I1(checkHitReg_i_268_n_0),
        .O(checkHitReg_reg_i_170_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_171
       (.I0(checkHitReg_i_269_n_0),
        .I1(checkHitReg_i_270_n_0),
        .O(checkHitReg_reg_i_171_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_172
       (.I0(checkHitReg_i_271_n_0),
        .I1(checkHitReg_i_272_n_0),
        .O(checkHitReg_reg_i_172_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_173
       (.I0(checkHitReg_i_273_n_0),
        .I1(checkHitReg_i_274_n_0),
        .O(checkHitReg_reg_i_173_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_174
       (.I0(checkHitReg_i_275_n_0),
        .I1(checkHitReg_i_276_n_0),
        .O(checkHitReg_reg_i_174_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_175
       (.I0(checkHitReg_i_277_n_0),
        .I1(checkHitReg_i_278_n_0),
        .O(checkHitReg_reg_i_175_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_18
       (.I0(checkHitReg_i_40_n_0),
        .I1(checkHitReg_i_41_n_0),
        .O(checkHitReg_reg_i_18_n_0),
        .S(checkHitReg_reg_i_9_n_7));
  MUXF7 checkHitReg_reg_i_19
       (.I0(checkHitReg_i_42_n_0),
        .I1(checkHitReg_i_43_n_0),
        .O(checkHitReg_reg_i_19_n_0),
        .S(checkHitReg_reg_i_20_n_4));
  CARRY4 checkHitReg_reg_i_20
       (.CI(1'b0),
        .CO({checkHitReg_reg_i_20_n_0,checkHitReg_reg_i_20_n_1,checkHitReg_reg_i_20_n_2,checkHitReg_reg_i_20_n_3}),
        .CYINIT(1'b0),
        .DI({occ_index0[4:2],C[1]}),
        .O({checkHitReg_reg_i_20_n_4,checkHitReg_reg_i_20_n_5,checkHitReg_reg_i_20_n_6,checkHitReg_reg_i_20_n_7}),
        .S({checkHitReg_i_45_n_0,checkHitReg_i_46_n_0,checkHitReg_i_47_n_0,checkHitReg_i_48_n_0}));
  CARRY4 checkHitReg_reg_i_21
       (.CI(checkHitReg_reg_i_22_n_0),
        .CO({NLW_checkHitReg_reg_i_21_CO_UNCONNECTED[3:1],checkHitReg_reg_i_21_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,checkHitReg_i_49_n_0}),
        .O({NLW_checkHitReg_reg_i_21_O_UNCONNECTED[3:2],occ_index0[7:6]}),
        .S({1'b0,1'b0,checkHitReg_i_50_n_0,checkHitReg_i_51_n_0}));
  CARRY4 checkHitReg_reg_i_22
       (.CI(1'b0),
        .CO({checkHitReg_reg_i_22_n_0,checkHitReg_reg_i_22_n_1,checkHitReg_reg_i_22_n_2,checkHitReg_reg_i_22_n_3}),
        .CYINIT(1'b0),
        .DI({y[4:3],y[0],1'b0}),
        .O(occ_index0[5:2]),
        .S({checkHitReg_i_55_n_0,checkHitReg_i_56_n_0,checkHitReg_i_57_n_0,y[1]}));
  MUXF7 checkHitReg_reg_i_26
       (.I0(checkHitReg_i_59_n_0),
        .I1(checkHitReg_i_60_n_0),
        .O(checkHitReg_reg_i_26_n_0),
        .S(checkHitReg_reg_i_9_n_7));
  MUXF7 checkHitReg_reg_i_27
       (.I0(checkHitReg_i_61_n_0),
        .I1(checkHitReg_i_62_n_0),
        .O(checkHitReg_reg_i_27_n_0),
        .S(checkHitReg_reg_i_9_n_7));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 checkHitReg_reg_i_31
       (.CI(checkHitReg_reg_i_63_n_0),
        .CO({checkHitReg_reg_i_31_n_0,checkHitReg_reg_i_31_n_1,checkHitReg_reg_i_31_n_2,checkHitReg_reg_i_31_n_3}),
        .CYINIT(1'b0),
        .DI({checkHitReg_i_64_n_0,checkHitReg_i_65_n_0,checkHitReg_i_66_n_0,checkHitReg_i_67_n_0}),
        .O(NLW_checkHitReg_reg_i_31_O_UNCONNECTED[3:0]),
        .S({checkHitReg_i_68_n_0,checkHitReg_i_69_n_0,checkHitReg_i_70_n_0,checkHitReg_i_71_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 checkHitReg_reg_i_63
       (.CI(checkHitReg_reg_i_105_n_0),
        .CO({checkHitReg_reg_i_63_n_0,checkHitReg_reg_i_63_n_1,checkHitReg_reg_i_63_n_2,checkHitReg_reg_i_63_n_3}),
        .CYINIT(1'b0),
        .DI({checkHitReg_i_106_n_0,checkHitReg_i_107_n_0,checkHitReg_i_108_n_0,checkHitReg_i_109_n_0}),
        .O(NLW_checkHitReg_reg_i_63_O_UNCONNECTED[3:0]),
        .S({checkHitReg_i_110_n_0,checkHitReg_i_111_n_0,checkHitReg_i_112_n_0,checkHitReg_i_113_n_0}));
  MUXF8 checkHitReg_reg_i_72
       (.I0(checkHitReg_reg_i_114_n_0),
        .I1(checkHitReg_reg_i_115_n_0),
        .O(checkHitReg_reg_i_72_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_73
       (.I0(checkHitReg_reg_i_116_n_0),
        .I1(checkHitReg_reg_i_117_n_0),
        .O(checkHitReg_reg_i_73_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_74
       (.I0(checkHitReg_reg_i_118_n_0),
        .I1(checkHitReg_reg_i_119_n_0),
        .O(checkHitReg_reg_i_74_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_75
       (.I0(checkHitReg_reg_i_120_n_0),
        .I1(checkHitReg_reg_i_121_n_0),
        .O(checkHitReg_reg_i_75_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_76
       (.I0(checkHitReg_reg_i_122_n_0),
        .I1(checkHitReg_reg_i_123_n_0),
        .O(checkHitReg_reg_i_76_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_77
       (.I0(checkHitReg_reg_i_124_n_0),
        .I1(checkHitReg_reg_i_125_n_0),
        .O(checkHitReg_reg_i_77_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_78
       (.I0(checkHitReg_reg_i_126_n_0),
        .I1(checkHitReg_reg_i_127_n_0),
        .O(checkHitReg_reg_i_78_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_79
       (.I0(checkHitReg_reg_i_128_n_0),
        .I1(checkHitReg_reg_i_129_n_0),
        .O(checkHitReg_reg_i_79_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_8
       (.I0(checkHitReg_reg_i_18_n_0),
        .I1(checkHitReg_reg_i_19_n_0),
        .O(checkHitReg_reg_i_8_n_0),
        .S(checkHitReg_reg_i_9_n_6));
  MUXF7 checkHitReg_reg_i_80
       (.I0(checkHitReg_i_130_n_0),
        .I1(checkHitReg_i_131_n_0),
        .O(checkHitReg_reg_i_80_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_81
       (.I0(checkHitReg_i_132_n_0),
        .I1(checkHitReg_i_133_n_0),
        .O(checkHitReg_reg_i_81_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_82
       (.I0(checkHitReg_i_134_n_0),
        .I1(checkHitReg_i_135_n_0),
        .O(checkHitReg_reg_i_82_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_83
       (.I0(checkHitReg_i_136_n_0),
        .I1(checkHitReg_i_137_n_0),
        .O(checkHitReg_reg_i_83_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_84
       (.I0(checkHitReg_i_138_n_0),
        .I1(checkHitReg_i_139_n_0),
        .O(checkHitReg_reg_i_84_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_85
       (.I0(checkHitReg_i_140_n_0),
        .I1(checkHitReg_i_141_n_0),
        .O(checkHitReg_reg_i_85_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF7 checkHitReg_reg_i_86
       (.I0(checkHitReg_i_142_n_0),
        .I1(checkHitReg_i_143_n_0),
        .O(checkHitReg_reg_i_86_n_0),
        .S(checkHitReg_reg_i_20_n_7));
  MUXF8 checkHitReg_reg_i_89
       (.I0(checkHitReg_reg_i_144_n_0),
        .I1(checkHitReg_reg_i_145_n_0),
        .O(checkHitReg_reg_i_89_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  CARRY4 checkHitReg_reg_i_9
       (.CI(checkHitReg_reg_i_20_n_0),
        .CO({NLW_checkHitReg_reg_i_9_CO_UNCONNECTED[3:2],checkHitReg_reg_i_9_n_2,checkHitReg_reg_i_9_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,occ_index0[6:5]}),
        .O({NLW_checkHitReg_reg_i_9_O_UNCONNECTED[3],checkHitReg_reg_i_9_n_5,checkHitReg_reg_i_9_n_6,checkHitReg_reg_i_9_n_7}),
        .S({1'b0,checkHitReg_i_23_n_0,checkHitReg_i_24_n_0,checkHitReg_i_25_n_0}));
  MUXF8 checkHitReg_reg_i_90
       (.I0(checkHitReg_reg_i_146_n_0),
        .I1(checkHitReg_reg_i_147_n_0),
        .O(checkHitReg_reg_i_90_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_91
       (.I0(checkHitReg_reg_i_148_n_0),
        .I1(checkHitReg_reg_i_149_n_0),
        .O(checkHitReg_reg_i_91_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_92
       (.I0(checkHitReg_reg_i_150_n_0),
        .I1(checkHitReg_reg_i_151_n_0),
        .O(checkHitReg_reg_i_92_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_93
       (.I0(checkHitReg_reg_i_152_n_0),
        .I1(checkHitReg_reg_i_153_n_0),
        .O(checkHitReg_reg_i_93_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_94
       (.I0(checkHitReg_reg_i_154_n_0),
        .I1(checkHitReg_reg_i_155_n_0),
        .O(checkHitReg_reg_i_94_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_95
       (.I0(checkHitReg_reg_i_156_n_0),
        .I1(checkHitReg_reg_i_157_n_0),
        .O(checkHitReg_reg_i_95_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_96
       (.I0(checkHitReg_reg_i_158_n_0),
        .I1(checkHitReg_reg_i_159_n_0),
        .O(checkHitReg_reg_i_96_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_97
       (.I0(checkHitReg_reg_i_160_n_0),
        .I1(checkHitReg_reg_i_161_n_0),
        .O(checkHitReg_reg_i_97_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_98
       (.I0(checkHitReg_reg_i_162_n_0),
        .I1(checkHitReg_reg_i_163_n_0),
        .O(checkHitReg_reg_i_98_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  MUXF8 checkHitReg_reg_i_99
       (.I0(checkHitReg_reg_i_164_n_0),
        .I1(checkHitReg_reg_i_165_n_0),
        .O(checkHitReg_reg_i_99_n_0),
        .S(checkHitReg_reg_i_20_n_6));
  (* SOFT_HLUTNM = "soft_lutpair321" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \checkIndexReg[0]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[4]),
        .I2(\checkIndexReg_reg_n_0_[0] ),
        .O(\checkIndexReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT4 #(
    .INIT(16'h0110)) 
    \checkIndexReg[1]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[4]),
        .I2(\checkIndexReg_reg_n_0_[1] ),
        .I3(\checkIndexReg_reg_n_0_[0] ),
        .O(\checkIndexReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT5 #(
    .INIT(32'h01111000)) 
    \checkIndexReg[2]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[4]),
        .I2(\checkIndexReg_reg_n_0_[0] ),
        .I3(\checkIndexReg_reg_n_0_[1] ),
        .I4(\checkIndexReg_reg_n_0_[2] ),
        .O(\checkIndexReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0828082888A80828)) 
    \checkIndexReg[3]_i_1 
       (.I0(\checkIndexReg[3]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(\checkIndexReg[3]_i_4_n_0 ),
        .I4(\checkModeReg_reg_n_0_[2] ),
        .I5(checkHitReg_reg_n_0),
        .O(checkIndexReg));
  LUT6 #(
    .INIT(64'h0111111110000000)) 
    \checkIndexReg[3]_i_2 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[4]),
        .I2(\checkIndexReg_reg_n_0_[1] ),
        .I3(\checkIndexReg_reg_n_0_[0] ),
        .I4(\checkIndexReg_reg_n_0_[2] ),
        .I5(\checkIndexReg_reg_n_0_[3] ),
        .O(\checkIndexReg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000002000F000F)) 
    \checkIndexReg[3]_i_3 
       (.I0(\checkModeReg[2]_i_3_n_0 ),
        .I1(pauseTogglePendingReg_reg_n_0),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(gamePhaseReg[2]),
        .O(\checkIndexReg[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair297" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \checkIndexReg[3]_i_4 
       (.I0(\checkIndexReg_reg_n_0_[1] ),
        .I1(\checkIndexReg_reg_n_0_[0] ),
        .I2(\checkIndexReg_reg_n_0_[3] ),
        .I3(\checkIndexReg_reg_n_0_[2] ),
        .O(\checkIndexReg[3]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \checkIndexReg_reg[0] 
       (.C(clk),
        .CE(checkIndexReg),
        .D(\checkIndexReg[0]_i_1_n_0 ),
        .Q(\checkIndexReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkIndexReg_reg[1] 
       (.C(clk),
        .CE(checkIndexReg),
        .D(\checkIndexReg[1]_i_1_n_0 ),
        .Q(\checkIndexReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkIndexReg_reg[2] 
       (.C(clk),
        .CE(checkIndexReg),
        .D(\checkIndexReg[2]_i_1_n_0 ),
        .Q(\checkIndexReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkIndexReg_reg[3] 
       (.C(clk),
        .CE(checkIndexReg),
        .D(\checkIndexReg[3]_i_2_n_0 ),
        .Q(\checkIndexReg_reg_n_0_[3] ),
        .R(rst));
  LUT4 #(
    .INIT(16'h003A)) 
    \checkKindReg[0]_i_1 
       (.I0(queue_current[0]),
        .I1(\checkKindReg[0]_i_2_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[4]),
        .O(checkKindReg[0]));
  LUT6 #(
    .INIT(64'h000000FFFBFB00FF)) 
    \checkKindReg[0]_i_2 
       (.I0(\heldPieceReg_reg[2]_0 ),
        .I1(queue_current[0]),
        .I2(\heldPieceReg_reg[1]_0 ),
        .I3(active_kind[0]),
        .I4(\checkModeReg[0]_i_3_n_0 ),
        .I5(\heldPieceReg_reg[0]_0 ),
        .O(\checkKindReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00FC00AA000000AA)) 
    \checkKindReg[1]_i_1 
       (.I0(queue_current[1]),
        .I1(\checkModeReg[0]_i_3_n_0 ),
        .I2(active_kind[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[2]),
        .I5(\checkKindReg[1]_i_2_n_0 ),
        .O(checkKindReg[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF10FF)) 
    \checkKindReg[1]_i_2 
       (.I0(\heldPieceReg_reg[0]_0 ),
        .I1(\heldPieceReg_reg[2]_0 ),
        .I2(queue_current[1]),
        .I3(holdSwapPendingReg_reg_n_0),
        .I4(holdUsedReg_reg_0),
        .I5(\heldPieceReg_reg[1]_0 ),
        .O(\checkKindReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00FC00AA000000AA)) 
    \checkKindReg[2]_i_1 
       (.I0(queue_current[2]),
        .I1(\checkModeReg[0]_i_3_n_0 ),
        .I2(active_kind[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[2]),
        .I5(\checkKindReg[2]_i_2_n_0 ),
        .O(checkKindReg[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF04FF)) 
    \checkKindReg[2]_i_2 
       (.I0(\heldPieceReg_reg[0]_0 ),
        .I1(queue_current[2]),
        .I2(\heldPieceReg_reg[1]_0 ),
        .I3(holdSwapPendingReg_reg_n_0),
        .I4(holdUsedReg_reg_0),
        .I5(\heldPieceReg_reg[2]_0 ),
        .O(\checkKindReg[2]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \checkKindReg_reg[0] 
       (.C(clk),
        .CE(checkModeReg),
        .D(checkKindReg[0]),
        .Q(\checkKindReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkKindReg_reg[1] 
       (.C(clk),
        .CE(checkModeReg),
        .D(checkKindReg[1]),
        .Q(\checkKindReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkKindReg_reg[2] 
       (.C(clk),
        .CE(checkModeReg),
        .D(checkKindReg[2]),
        .Q(\checkKindReg_reg_n_0_[2] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    checkLockReg_i_1
       (.I0(\checkXReg[4]_i_4_n_0 ),
        .I1(moveLeftPendingReg_reg_n_0),
        .I2(moveRightPendingReg_reg_n_0),
        .I3(rotateCwPendingReg_reg_n_0),
        .I4(softDropPendingReg_reg_n_0),
        .I5(tickGamePendingReg_reg_n_0),
        .O(checkLockReg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    checkLockReg_reg
       (.C(clk),
        .CE(checkModeReg),
        .D(checkLockReg_i_1_n_0),
        .Q(checkLockReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hFE00FE000000FF00)) 
    \checkModeReg[0]_i_1 
       (.I0(\heldPieceReg_reg[1]_0 ),
        .I1(\heldPieceReg_reg[0]_0 ),
        .I2(\heldPieceReg_reg[2]_0 ),
        .I3(\checkModeReg[0]_i_2_n_0 ),
        .I4(hardDropPendingReg_reg_n_0),
        .I5(\checkModeReg[0]_i_3_n_0 ),
        .O(\checkModeReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \checkModeReg[0]_i_2 
       (.I0(gamePhaseReg[2]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\checkModeReg[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \checkModeReg[0]_i_3 
       (.I0(holdSwapPendingReg_reg_n_0),
        .I1(holdUsedReg_reg_0),
        .O(\checkModeReg[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \checkModeReg[1]_i_1 
       (.I0(holdUsedReg_reg_0),
        .I1(holdSwapPendingReg_reg_n_0),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[2]),
        .O(\checkModeReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000080008080808)) 
    \checkModeReg[2]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(\activeRotationReg[1]_i_3_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\checkModeReg[2]_i_3_n_0 ),
        .I4(pauseTogglePendingReg_reg_n_0),
        .I5(gamePhaseReg[2]),
        .O(checkModeReg));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h40440000)) 
    \checkModeReg[2]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(holdUsedReg_reg_0),
        .I3(holdSwapPendingReg_reg_n_0),
        .I4(hardDropPendingReg_reg_n_0),
        .O(\checkModeReg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEF)) 
    \checkModeReg[2]_i_3 
       (.I0(softDropPendingReg_reg_n_0),
        .I1(tickGamePendingReg_reg_n_0),
        .I2(\checkModeReg[2]_i_4_n_0 ),
        .I3(moveLeftPendingReg_reg_n_0),
        .I4(moveRightPendingReg_reg_n_0),
        .I5(rotateCwPendingReg_reg_n_0),
        .O(\checkModeReg[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT3 #(
    .INIT(8'h45)) 
    \checkModeReg[2]_i_4 
       (.I0(hardDropPendingReg_reg_n_0),
        .I1(holdUsedReg_reg_0),
        .I2(holdSwapPendingReg_reg_n_0),
        .O(\checkModeReg[2]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \checkModeReg_reg[0] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkModeReg[0]_i_1_n_0 ),
        .Q(\checkModeReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkModeReg_reg[1] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkModeReg[1]_i_1_n_0 ),
        .Q(\checkModeReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkModeReg_reg[2] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkModeReg[2]_i_2_n_0 ),
        .Q(\checkModeReg_reg_n_0_[2] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h0404000400000400)) 
    \checkRotationReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(\checkModeReg[0]_i_3_n_0 ),
        .I3(rotateCwPendingReg_reg_n_0),
        .I4(hardDropPendingReg_reg_n_0),
        .I5(active_rot[0]),
        .O(checkRotationReg[0]));
  LUT6 #(
    .INIT(64'h4404444400400000)) 
    \checkRotationReg[1]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\checkRotationReg[1]_i_2_n_0 ),
        .I2(active_rot[0]),
        .I3(hardDropPendingReg_reg_n_0),
        .I4(rotateCwPendingReg_reg_n_0),
        .I5(active_rot[1]),
        .O(checkRotationReg[1]));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \checkRotationReg[1]_i_2 
       (.I0(gamePhaseReg[2]),
        .I1(holdUsedReg_reg_0),
        .I2(holdSwapPendingReg_reg_n_0),
        .O(\checkRotationReg[1]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \checkRotationReg_reg[0] 
       (.C(clk),
        .CE(checkModeReg),
        .D(checkRotationReg[0]),
        .Q(\checkRotationReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkRotationReg_reg[1] 
       (.C(clk),
        .CE(checkModeReg),
        .D(checkRotationReg[1]),
        .Q(\checkRotationReg_reg_n_0_[1] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    checkSoftReg_i_1
       (.I0(softDropPendingReg_reg_n_0),
        .I1(\checkXReg[4]_i_4_n_0 ),
        .I2(moveLeftPendingReg_reg_n_0),
        .I3(moveRightPendingReg_reg_n_0),
        .I4(rotateCwPendingReg_reg_n_0),
        .O(checkSoftReg));
  FDRE #(
    .INIT(1'b0)) 
    checkSoftReg_reg
       (.C(clk),
        .CE(checkModeReg),
        .D(checkSoftReg),
        .Q(checkSoftReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h3333313311111111)) 
    \checkXReg[0]_i_1 
       (.I0(gamePhaseReg[2]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(active_x[0]),
        .I3(hardDropPendingReg_reg_n_0),
        .I4(\checkModeReg[0]_i_3_n_0 ),
        .I5(\checkXReg[0]_i_2_n_0 ),
        .O(\checkXReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7373737F7F7F7F73)) 
    \checkXReg[0]_i_2 
       (.I0(\checkXReg[0]_i_3_n_0 ),
        .I1(\checkModeReg[2]_i_4_n_0 ),
        .I2(rotateCwPendingReg_reg_n_0),
        .I3(moveRightPendingReg_reg_n_0),
        .I4(moveLeftPendingReg_reg_n_0),
        .I5(active_x[0]),
        .O(\checkXReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h40EF00AA40EF55FF)) 
    \checkXReg[0]_i_3 
       (.I0(\checkXReg[4]_i_8_n_0 ),
        .I1(\checkXReg[0]_i_4_n_0 ),
        .I2(clamp_piece_x1),
        .I3(active_x[0]),
        .I4(\checkXReg[3]_i_6_n_0 ),
        .I5(\checkXReg[4]_i_13_n_0 ),
        .O(\checkXReg[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'h1100C080)) 
    \checkXReg[0]_i_4 
       (.I0(active_kind[2]),
        .I1(active_kind[1]),
        .I2(active_rot[1]),
        .I3(active_kind[0]),
        .I4(active_rot[0]),
        .O(\checkXReg[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3333313311111111)) 
    \checkXReg[1]_i_1 
       (.I0(gamePhaseReg[2]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(active_x[1]),
        .I3(hardDropPendingReg_reg_n_0),
        .I4(\checkModeReg[0]_i_3_n_0 ),
        .I5(\checkXReg[1]_i_2_n_0 ),
        .O(\checkXReg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFB000)) 
    \checkXReg[1]_i_2 
       (.I0(active_x[1]),
        .I1(\checkXReg[4]_i_8_n_0 ),
        .I2(rotateCwPendingReg_reg_n_0),
        .I3(\checkXReg[1]_i_3_n_0 ),
        .I4(\checkXReg[1]_i_4_n_0 ),
        .O(\checkXReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF11D1DDD1)) 
    \checkXReg[1]_i_3 
       (.I0(\checkXReg[4]_i_6_n_0 ),
        .I1(\checkXReg[3]_i_6_n_0 ),
        .I2(active_x[1]),
        .I3(clamp_piece_x1),
        .I4(\checkXReg[3]_i_5_n_0 ),
        .I5(\checkXReg[4]_i_8_n_0 ),
        .O(\checkXReg[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000C378FFFFFFFF)) 
    \checkXReg[1]_i_4 
       (.I0(moveRightPendingReg_reg_n_0),
        .I1(active_x[0]),
        .I2(active_x[1]),
        .I3(moveLeftPendingReg_reg_n_0),
        .I4(rotateCwPendingReg_reg_n_0),
        .I5(\checkModeReg[2]_i_4_n_0 ),
        .O(\checkXReg[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000C0000000500)) 
    \checkXReg[2]_i_1 
       (.I0(\checkXReg_reg[2]_i_2_n_0 ),
        .I1(active_x[2]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\checkModeReg[0]_i_3_n_0 ),
        .I5(hardDropPendingReg_reg_n_0),
        .O(\checkXReg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h59655565)) 
    \checkXReg[2]_i_3 
       (.I0(active_x[2]),
        .I1(active_x[0]),
        .I2(moveLeftPendingReg_reg_n_0),
        .I3(active_x[1]),
        .I4(moveRightPendingReg_reg_n_0),
        .O(\checkXReg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h40EF55FF40EF00AA)) 
    \checkXReg[2]_i_4 
       (.I0(\checkXReg[4]_i_8_n_0 ),
        .I1(\checkXReg[3]_i_5_n_0 ),
        .I2(clamp_piece_x1),
        .I3(active_x[2]),
        .I4(\checkXReg[3]_i_6_n_0 ),
        .I5(\checkXReg[4]_i_6_n_0 ),
        .O(\checkXReg[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000A0300000000)) 
    \checkXReg[3]_i_1 
       (.I0(active_x[3]),
        .I1(\checkXReg_reg[3]_i_2_n_0 ),
        .I2(\checkModeReg[0]_i_3_n_0 ),
        .I3(hardDropPendingReg_reg_n_0),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I5(gamePhaseReg[2]),
        .O(\checkXReg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2000DFFF0404FBFB)) 
    \checkXReg[3]_i_3 
       (.I0(active_x[1]),
        .I1(moveLeftPendingReg_reg_n_0),
        .I2(active_x[0]),
        .I3(moveRightPendingReg_reg_n_0),
        .I4(active_x[3]),
        .I5(active_x[2]),
        .O(\checkXReg[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2733777727332222)) 
    \checkXReg[3]_i_4 
       (.I0(\checkXReg[4]_i_8_n_0 ),
        .I1(active_x[3]),
        .I2(\checkXReg[3]_i_5_n_0 ),
        .I3(clamp_piece_x1),
        .I4(\checkXReg[3]_i_6_n_0 ),
        .I5(\checkXReg[4]_i_6_n_0 ),
        .O(\checkXReg[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'h0A000833)) 
    \checkXReg[3]_i_5 
       (.I0(active_rot[1]),
        .I1(active_kind[0]),
        .I2(active_rot[0]),
        .I3(active_kind[1]),
        .I4(active_kind[2]),
        .O(\checkXReg[3]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \checkXReg[3]_i_6 
       (.I0(\checkXReg[4]_i_7_n_0 ),
        .I1(active_x[4]),
        .O(\checkXReg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF470074004700)) 
    \checkXReg[4]_i_1 
       (.I0(\checkXReg[4]_i_2_n_0 ),
        .I1(rotateCwPendingReg_reg_n_0),
        .I2(\checkXReg[4]_i_3_n_0 ),
        .I3(\checkXReg[4]_i_4_n_0 ),
        .I4(active_x[4]),
        .I5(\checkModeReg[2]_i_2_n_0 ),
        .O(\checkXReg[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8AAA)) 
    \checkXReg[4]_i_10 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_11 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_12 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'h131310FF)) 
    \checkXReg[4]_i_13 
       (.I0(active_rot[1]),
        .I1(active_rot[0]),
        .I2(active_kind[1]),
        .I3(active_kind[0]),
        .I4(active_kind[2]),
        .O(\checkXReg[4]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT4 #(
    .INIT(16'h0111)) 
    \checkXReg[4]_i_14 
       (.I0(active_kind[1]),
        .I1(active_kind[2]),
        .I2(active_kind[0]),
        .I3(active_rot[0]),
        .O(\checkXReg[4]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h8AAA)) 
    \checkXReg[4]_i_16 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8AAA)) 
    \checkXReg[4]_i_17 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h8AAA)) 
    \checkXReg[4]_i_18 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h8AAA)) 
    \checkXReg[4]_i_19 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT5 #(
    .INIT(32'h0F0FAFCF)) 
    \checkXReg[4]_i_2 
       (.I0(clamp_piece_x1),
        .I1(\checkXReg[4]_i_6_n_0 ),
        .I2(active_x[4]),
        .I3(\checkXReg[4]_i_7_n_0 ),
        .I4(\checkXReg[4]_i_8_n_0 ),
        .O(\checkXReg[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_20 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_21 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_22 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_23 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h2BBB)) 
    \checkXReg[4]_i_24 
       (.I0(\checkXReg[3]_i_5_n_0 ),
        .I1(active_x[1]),
        .I2(\checkXReg[0]_i_4_n_0 ),
        .I3(active_x[0]),
        .O(\checkXReg[4]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h8AAA)) 
    \checkXReg[4]_i_25 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hF708)) 
    \checkXReg[4]_i_26 
       (.I0(active_x[3]),
        .I1(active_x[2]),
        .I2(\checkXReg[4]_i_24_n_0 ),
        .I3(active_x[4]),
        .O(\checkXReg[4]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h6AAA556A00000000)) 
    \checkXReg[4]_i_27 
       (.I0(active_x[2]),
        .I1(active_x[0]),
        .I2(\checkXReg[0]_i_4_n_0 ),
        .I3(active_x[1]),
        .I4(\checkXReg[3]_i_5_n_0 ),
        .I5(active_x[3]),
        .O(\checkXReg[4]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h0990)) 
    \checkXReg[4]_i_28 
       (.I0(active_x[1]),
        .I1(\checkXReg[3]_i_5_n_0 ),
        .I2(\checkXReg[0]_i_4_n_0 ),
        .I3(active_x[0]),
        .O(\checkXReg[4]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h7555)) 
    \checkXReg[4]_i_29 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF7FFFFFEEFFFF)) 
    \checkXReg[4]_i_3 
       (.I0(active_x[2]),
        .I1(active_x[3]),
        .I2(moveRightPendingReg_reg_n_0),
        .I3(active_x[0]),
        .I4(moveLeftPendingReg_reg_n_0),
        .I5(active_x[1]),
        .O(\checkXReg[4]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6555)) 
    \checkXReg[4]_i_30 
       (.I0(active_x[4]),
        .I1(\checkXReg[4]_i_24_n_0 ),
        .I2(active_x[2]),
        .I3(active_x[3]),
        .O(\checkXReg[4]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h155500158000AA80)) 
    \checkXReg[4]_i_31 
       (.I0(active_x[2]),
        .I1(active_x[0]),
        .I2(\checkXReg[0]_i_4_n_0 ),
        .I3(active_x[1]),
        .I4(\checkXReg[3]_i_5_n_0 ),
        .I5(active_x[3]),
        .O(\checkXReg[4]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h6009)) 
    \checkXReg[4]_i_32 
       (.I0(active_x[1]),
        .I1(\checkXReg[3]_i_5_n_0 ),
        .I2(\checkXReg[0]_i_4_n_0 ),
        .I3(active_x[0]),
        .O(\checkXReg[4]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h000D0000)) 
    \checkXReg[4]_i_4 
       (.I0(holdSwapPendingReg_reg_n_0),
        .I1(holdUsedReg_reg_0),
        .I2(hardDropPendingReg_reg_n_0),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\checkXReg[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'hEEE0EE00)) 
    \checkXReg[4]_i_6 
       (.I0(active_kind[2]),
        .I1(active_kind[0]),
        .I2(active_kind[1]),
        .I3(active_rot[0]),
        .I4(active_rot[1]),
        .O(\checkXReg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8888800080000000)) 
    \checkXReg[4]_i_7 
       (.I0(active_x[3]),
        .I1(active_x[2]),
        .I2(\checkXReg[4]_i_13_n_0 ),
        .I3(active_x[0]),
        .I4(active_x[1]),
        .I5(\checkXReg[4]_i_14_n_0 ),
        .O(\checkXReg[4]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \checkXReg[4]_i_8 
       (.I0(active_kind[0]),
        .I1(active_kind[2]),
        .I2(active_kind[1]),
        .O(\checkXReg[4]_i_8_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \checkXReg_reg[0] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkXReg[0]_i_1_n_0 ),
        .Q(\checkXReg_reg_n_0_[0] ),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \checkXReg_reg[1] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkXReg[1]_i_1_n_0 ),
        .Q(\checkXReg_reg_n_0_[1] ),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkXReg_reg[2] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkXReg[2]_i_1_n_0 ),
        .Q(\checkXReg_reg_n_0_[2] ),
        .R(rst));
  MUXF7 \checkXReg_reg[2]_i_2 
       (.I0(\checkXReg[2]_i_3_n_0 ),
        .I1(\checkXReg[2]_i_4_n_0 ),
        .O(\checkXReg_reg[2]_i_2_n_0 ),
        .S(rotateCwPendingReg_reg_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \checkXReg_reg[3] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkXReg[3]_i_1_n_0 ),
        .Q(\checkXReg_reg_n_0_[3] ),
        .R(rst));
  MUXF7 \checkXReg_reg[3]_i_2 
       (.I0(\checkXReg[3]_i_3_n_0 ),
        .I1(\checkXReg[3]_i_4_n_0 ),
        .O(\checkXReg_reg[3]_i_2_n_0 ),
        .S(rotateCwPendingReg_reg_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \checkXReg_reg[4] 
       (.C(clk),
        .CE(checkModeReg),
        .D(\checkXReg[4]_i_1_n_0 ),
        .Q(\checkXReg_reg_n_0_[4] ),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \checkXReg_reg[4]_i_15 
       (.CI(1'b0),
        .CO({\checkXReg_reg[4]_i_15_n_0 ,\checkXReg_reg[4]_i_15_n_1 ,\checkXReg_reg[4]_i_15_n_2 ,\checkXReg_reg[4]_i_15_n_3 }),
        .CYINIT(1'b1),
        .DI({\checkXReg[4]_i_25_n_0 ,\checkXReg[4]_i_26_n_0 ,\checkXReg[4]_i_27_n_0 ,\checkXReg[4]_i_28_n_0 }),
        .O(\NLW_checkXReg_reg[4]_i_15_O_UNCONNECTED [3:0]),
        .S({\checkXReg[4]_i_29_n_0 ,\checkXReg[4]_i_30_n_0 ,\checkXReg[4]_i_31_n_0 ,\checkXReg[4]_i_32_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \checkXReg_reg[4]_i_5 
       (.CI(\checkXReg_reg[4]_i_9_n_0 ),
        .CO({\NLW_checkXReg_reg[4]_i_5_CO_UNCONNECTED [3:2],clamp_piece_x1,\checkXReg_reg[4]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\checkXReg[4]_i_10_n_0 }),
        .O(\NLW_checkXReg_reg[4]_i_5_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,\checkXReg[4]_i_11_n_0 ,\checkXReg[4]_i_12_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \checkXReg_reg[4]_i_9 
       (.CI(\checkXReg_reg[4]_i_15_n_0 ),
        .CO({\checkXReg_reg[4]_i_9_n_0 ,\checkXReg_reg[4]_i_9_n_1 ,\checkXReg_reg[4]_i_9_n_2 ,\checkXReg_reg[4]_i_9_n_3 }),
        .CYINIT(1'b0),
        .DI({\checkXReg[4]_i_16_n_0 ,\checkXReg[4]_i_17_n_0 ,\checkXReg[4]_i_18_n_0 ,\checkXReg[4]_i_19_n_0 }),
        .O(\NLW_checkXReg_reg[4]_i_9_O_UNCONNECTED [3:0]),
        .S({\checkXReg[4]_i_20_n_0 ,\checkXReg[4]_i_21_n_0 ,\checkXReg[4]_i_22_n_0 ,\checkXReg[4]_i_23_n_0 }));
  LUT6 #(
    .INIT(64'h5540405540404040)) 
    \checkYReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\hardDropYReg_reg_n_0_[0] ),
        .I3(\checkYReg[0]_i_2_n_0 ),
        .I4(active_y[0]),
        .I5(\checkRotationReg[1]_i_2_n_0 ),
        .O(\checkYReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h5554)) 
    \checkYReg[0]_i_2 
       (.I0(hardDropPendingReg_reg_n_0),
        .I1(rotateCwPendingReg_reg_n_0),
        .I2(moveRightPendingReg_reg_n_0),
        .I3(moveLeftPendingReg_reg_n_0),
        .O(\checkYReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0455550404040404)) 
    \checkYReg[1]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\hardDropYReg_reg_n_0_[1] ),
        .I3(\checkYReg[1]_i_2_n_0 ),
        .I4(active_y[1]),
        .I5(\checkRotationReg[1]_i_2_n_0 ),
        .O(\checkYReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'hAAAA0002)) 
    \checkYReg[1]_i_2 
       (.I0(active_y[0]),
        .I1(moveLeftPendingReg_reg_n_0),
        .I2(moveRightPendingReg_reg_n_0),
        .I3(rotateCwPendingReg_reg_n_0),
        .I4(hardDropPendingReg_reg_n_0),
        .O(\checkYReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404550455040404)) 
    \checkYReg[2]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(\checkYReg[2]_i_2_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\hardDropYReg_reg_n_0_[2] ),
        .I5(\hardDropYReg_reg_n_0_[1] ),
        .O(\checkYReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFEAAAAAAABFFFFFF)) 
    \checkYReg[2]_i_2 
       (.I0(\checkModeReg[0]_i_3_n_0 ),
        .I1(hardDropPendingReg_reg_n_0),
        .I2(\checkYReg[2]_i_3_n_0 ),
        .I3(active_y[0]),
        .I4(active_y[1]),
        .I5(active_y[2]),
        .O(\checkYReg[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \checkYReg[2]_i_3 
       (.I0(moveLeftPendingReg_reg_n_0),
        .I1(moveRightPendingReg_reg_n_0),
        .I2(rotateCwPendingReg_reg_n_0),
        .O(\checkYReg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4555544444444444)) 
    \checkYReg[3]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\checkYReg[3]_i_2_n_0 ),
        .I2(\hardDropYReg_reg_n_0_[1] ),
        .I3(\hardDropYReg_reg_n_0_[2] ),
        .I4(\hardDropYReg_reg_n_0_[3] ),
        .I5(gamePhaseReg[1]),
        .O(\checkYReg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888288800002888)) 
    \checkYReg[3]_i_2 
       (.I0(gamePhaseReg[2]),
        .I1(active_y[3]),
        .I2(active_y[2]),
        .I3(\checkYReg[4]_i_7_n_0 ),
        .I4(holdSwapPendingReg_reg_n_0),
        .I5(holdUsedReg_reg_0),
        .O(\checkYReg[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0020AAAA)) 
    \checkYReg[4]_i_1 
       (.I0(\checkYReg[4]_i_3_n_0 ),
        .I1(checkHitReg_reg_n_0),
        .I2(\checkModeReg_reg_n_0_[2] ),
        .I3(gamePhaseReg[2]),
        .I4(\checkYReg[4]_i_4_n_0 ),
        .O(checkYReg));
  LUT6 #(
    .INIT(64'h4555544444444444)) 
    \checkYReg[4]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\checkYReg[4]_i_5_n_0 ),
        .I2(\checkYReg[4]_i_6_n_0 ),
        .I3(\hardDropYReg_reg_n_0_[3] ),
        .I4(\hardDropYReg_reg_n_0_[4] ),
        .I5(gamePhaseReg[1]),
        .O(\checkYReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair295" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \checkYReg[4]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\checkYReg[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFAAABAAAAAAAA)) 
    \checkYReg[4]_i_4 
       (.I0(gamePhaseReg[1]),
        .I1(\FSM_sequential_gamePhaseReg[4]_i_7_n_0 ),
        .I2(tickGamePendingReg_reg_n_0),
        .I3(softDropPendingReg_reg_n_0),
        .I4(pauseTogglePendingReg_reg_n_0),
        .I5(gamePhaseReg[2]),
        .O(\checkYReg[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0444444440000000)) 
    \checkYReg[4]_i_5 
       (.I0(\checkModeReg[0]_i_3_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(active_y[3]),
        .I3(active_y[2]),
        .I4(\checkYReg[4]_i_7_n_0 ),
        .I5(active_y[4]),
        .O(\checkYReg[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \checkYReg[4]_i_6 
       (.I0(\hardDropYReg_reg_n_0_[1] ),
        .I1(\hardDropYReg_reg_n_0_[2] ),
        .O(\checkYReg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAAAB000000000000)) 
    \checkYReg[4]_i_7 
       (.I0(hardDropPendingReg_reg_n_0),
        .I1(rotateCwPendingReg_reg_n_0),
        .I2(moveRightPendingReg_reg_n_0),
        .I3(moveLeftPendingReg_reg_n_0),
        .I4(active_y[0]),
        .I5(active_y[1]),
        .O(\checkYReg[4]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \checkYReg_reg[0] 
       (.C(clk),
        .CE(checkYReg),
        .D(\checkYReg[0]_i_1_n_0 ),
        .Q(\checkYReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkYReg_reg[1] 
       (.C(clk),
        .CE(checkYReg),
        .D(\checkYReg[1]_i_1_n_0 ),
        .Q(\checkYReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkYReg_reg[2] 
       (.C(clk),
        .CE(checkYReg),
        .D(\checkYReg[2]_i_1_n_0 ),
        .Q(\checkYReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkYReg_reg[3] 
       (.C(clk),
        .CE(checkYReg),
        .D(\checkYReg[3]_i_1_n_0 ),
        .Q(\checkYReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \checkYReg_reg[4] 
       (.C(clk),
        .CE(checkYReg),
        .D(\checkYReg[4]_i_2_n_0 ),
        .Q(\checkYReg_reg_n_0_[4] ),
        .R(rst));
  LUT5 #(
    .INIT(32'hB8BBB8B8)) 
    \clearBoardReg[109]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[119]_i_2_n_0 ),
        .I4(\clearBoardReg[149]_i_2_n_0 ),
        .O(\clearBoardReg[109]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB8B8)) 
    \clearBoardReg[119]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[119]_i_2_n_0 ),
        .I4(\clearBoardReg[159]_i_3_n_0 ),
        .O(\clearBoardReg[119]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair306" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \clearBoardReg[119]_i_2 
       (.I0(\clearBoardReg[9]_i_3_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[2] ),
        .I2(\rowWriteReg_reg_n_0_[3] ),
        .O(\clearBoardReg[119]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hBBB8B8B8B8B8B8B8)) 
    \clearBoardReg[129]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\rowWriteReg[4]_i_5_n_0 ),
        .I4(\clearBoardReg[159]_i_2_n_0 ),
        .I5(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[129]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB8B8B8B8B8B8)) 
    \clearBoardReg[139]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[139]_i_2_n_0 ),
        .I4(\clearBoardReg[159]_i_2_n_0 ),
        .I5(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[139]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair350" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \clearBoardReg[139]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[1] ),
        .I1(\rowWriteReg_reg_n_0_[0] ),
        .O(\clearBoardReg[139]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair345" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \clearBoardReg[139]_i_3 
       (.I0(\rowWriteReg[4]_i_3_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[4] ),
        .O(\clearBoardReg[139]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[149]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[159]_i_2_n_0 ),
        .I4(\clearBoardReg[149]_i_2_n_0 ),
        .O(\clearBoardReg[149]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair309" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \clearBoardReg[149]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[0] ),
        .I1(\rowWriteReg_reg_n_0_[1] ),
        .I2(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[149]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[159]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[159]_i_2_n_0 ),
        .I4(\clearBoardReg[159]_i_3_n_0 ),
        .O(\clearBoardReg[159]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair306" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \clearBoardReg[159]_i_2 
       (.I0(\clearBoardReg[9]_i_3_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[2] ),
        .I2(\rowWriteReg_reg_n_0_[3] ),
        .O(\clearBoardReg[159]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair309" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \clearBoardReg[159]_i_3 
       (.I0(\clearBoardReg[139]_i_3_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[1] ),
        .I2(\rowWriteReg_reg_n_0_[0] ),
        .O(\clearBoardReg[159]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B8B8BBB8B8B8)) 
    \clearBoardReg[169]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[189]_i_3_n_0 ),
        .I4(\rowWriteReg[4]_i_5_n_0 ),
        .I5(\rowWriteReg_reg_n_0_[2] ),
        .O(\clearBoardReg[169]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[179]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[179]_i_2_n_0 ),
        .I4(\clearBoardReg[219]_i_7_n_0 ),
        .O(\clearBoardReg[179]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair312" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \clearBoardReg[179]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[2] ),
        .I1(\rowWriteReg_reg_n_0_[3] ),
        .I2(\clearBoardReg[9]_i_3_n_0 ),
        .O(\clearBoardReg[179]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB8B8B8B8B8B8)) 
    \clearBoardReg[189]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\rowWriteReg_reg_n_0_[2] ),
        .I4(\clearBoardReg[189]_i_2_n_0 ),
        .I5(\clearBoardReg[189]_i_3_n_0 ),
        .O(\clearBoardReg[189]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair350" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \clearBoardReg[189]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[1] ),
        .I1(\rowWriteReg_reg_n_0_[0] ),
        .O(\clearBoardReg[189]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair312" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \clearBoardReg[189]_i_3 
       (.I0(\clearBoardReg[209]_i_2_n_0 ),
        .I1(\clearBoardReg[9]_i_3_n_0 ),
        .I2(\rowWriteReg_reg_n_0_[3] ),
        .O(\clearBoardReg[189]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[199]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[199]_i_2_n_0 ),
        .I4(\clearBoardReg[209]_i_2_n_0 ),
        .O(\clearBoardReg[199]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h02000000)) 
    \clearBoardReg[199]_i_2 
       (.I0(\clearBoardReg[9]_i_3_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[3] ),
        .I2(\rowWriteReg_reg_n_0_[2] ),
        .I3(\rowWriteReg_reg_n_0_[1] ),
        .I4(\rowWriteReg_reg_n_0_[0] ),
        .O(\clearBoardReg[199]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB8B8B8B8B8B8)) 
    \clearBoardReg[19]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[139]_i_2_n_0 ),
        .I4(\clearBoardReg[179]_i_2_n_0 ),
        .I5(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBB8B8B8B8B8B8B8)) 
    \clearBoardReg[209]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\rowWriteReg[4]_i_5_n_0 ),
        .I4(\clearBoardReg[219]_i_6_n_0 ),
        .I5(\clearBoardReg[209]_i_2_n_0 ),
        .O(\clearBoardReg[209]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair345" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \clearBoardReg[209]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[4] ),
        .I1(\rowWriteReg[4]_i_3_n_0 ),
        .O(\clearBoardReg[209]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearBoardReg[210]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[210]_i_2_n_0 ),
        .O(\clearBoardReg[210]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[210]_i_10 
       (.I0(lockBoardReg[190]),
        .I1(lockBoardReg[180]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[170]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[160]),
        .O(\clearBoardReg[210]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \clearBoardReg[210]_i_11 
       (.I0(lockBoardReg[200]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[210]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\clearBoardReg[210]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[210]_i_12 
       (.I0(lockBoardReg[110]),
        .I1(lockBoardReg[100]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[90]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[80]),
        .O(\clearBoardReg[210]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[210]_i_13 
       (.I0(lockBoardReg[150]),
        .I1(lockBoardReg[140]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[130]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[120]),
        .O(\clearBoardReg[210]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[210]_i_14 
       (.I0(lockBoardReg[30]),
        .I1(lockBoardReg[20]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[10]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[0]),
        .O(\clearBoardReg[210]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[210]_i_15 
       (.I0(lockBoardReg[70]),
        .I1(lockBoardReg[60]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[50]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[40]),
        .O(\clearBoardReg[210]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[210]_i_2 
       (.I0(\clearBoardReg[210]_i_3_n_0 ),
        .I1(\clearBoardReg_reg[210]_i_4_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\clearBoardReg_reg[210]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[210]_i_6_n_0 ),
        .O(\clearBoardReg[210]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFAC00AC0)) 
    \clearBoardReg[210]_i_3 
       (.I0(\clearBoardReg[210]_i_7_n_0 ),
        .I1(\clearBoardReg[210]_i_8_n_0 ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\clearBoardReg[210]_i_9_n_0 ),
        .O(\clearBoardReg[210]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[210]_i_7 
       (.I0(lockBoardReg[14]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[4]),
        .O(\clearBoardReg[210]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[210]_i_8 
       (.I0(lockBoardReg[34]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[24]),
        .O(\clearBoardReg[210]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[210]_i_9 
       (.I0(lockBoardReg[54]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[44]),
        .O(\clearBoardReg[210]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearBoardReg[211]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[211]_i_2_n_0 ),
        .O(\clearBoardReg[211]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[211]_i_10 
       (.I0(lockBoardReg[191]),
        .I1(lockBoardReg[181]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[171]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[161]),
        .O(\clearBoardReg[211]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \clearBoardReg[211]_i_11 
       (.I0(lockBoardReg[201]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[211]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\clearBoardReg[211]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[211]_i_12 
       (.I0(lockBoardReg[111]),
        .I1(lockBoardReg[101]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[91]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[81]),
        .O(\clearBoardReg[211]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[211]_i_13 
       (.I0(lockBoardReg[151]),
        .I1(lockBoardReg[141]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[131]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[121]),
        .O(\clearBoardReg[211]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[211]_i_14 
       (.I0(lockBoardReg[31]),
        .I1(lockBoardReg[21]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[11]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[1]),
        .O(\clearBoardReg[211]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[211]_i_15 
       (.I0(lockBoardReg[71]),
        .I1(lockBoardReg[61]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[51]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[41]),
        .O(\clearBoardReg[211]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[211]_i_2 
       (.I0(\clearBoardReg[211]_i_3_n_0 ),
        .I1(\clearBoardReg_reg[211]_i_4_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\clearBoardReg_reg[211]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[211]_i_6_n_0 ),
        .O(\clearBoardReg[211]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT5 #(
    .INIT(32'hFAC00AC0)) 
    \clearBoardReg[211]_i_3 
       (.I0(\clearBoardReg[211]_i_7_n_0 ),
        .I1(\clearBoardReg[211]_i_8_n_0 ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\clearBoardReg[211]_i_9_n_0 ),
        .O(\clearBoardReg[211]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[211]_i_7 
       (.I0(lockBoardReg[15]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[5]),
        .O(\clearBoardReg[211]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[211]_i_8 
       (.I0(lockBoardReg[35]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[25]),
        .O(\clearBoardReg[211]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair315" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[211]_i_9 
       (.I0(lockBoardReg[55]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[45]),
        .O(\clearBoardReg[211]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearBoardReg[212]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[212]_i_2_n_0 ),
        .O(\clearBoardReg[212]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[212]_i_10 
       (.I0(lockBoardReg[152]),
        .I1(lockBoardReg[142]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[132]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[122]),
        .O(\clearBoardReg[212]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[212]_i_11 
       (.I0(lockBoardReg[112]),
        .I1(lockBoardReg[102]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[92]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[82]),
        .O(\clearBoardReg[212]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[212]_i_12 
       (.I0(lockBoardReg[72]),
        .I1(lockBoardReg[62]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[52]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[42]),
        .O(\clearBoardReg[212]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[212]_i_13 
       (.I0(lockBoardReg[32]),
        .I1(lockBoardReg[22]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[12]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[2]),
        .O(\clearBoardReg[212]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \clearBoardReg[212]_i_2 
       (.I0(\clearBoardReg[212]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .I2(\clearBoardReg[212]_i_4_n_0 ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .I4(\clearBoardReg[212]_i_5_n_0 ),
        .O(\clearBoardReg[212]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \clearBoardReg[212]_i_3 
       (.I0(\clearBoardReg[212]_i_6_n_0 ),
        .I1(\clearBoardReg[212]_i_7_n_0 ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\clearBoardReg[212]_i_8_n_0 ),
        .O(\clearBoardReg[212]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00E2FFFF00E20000)) 
    \clearBoardReg[212]_i_4 
       (.I0(lockBoardReg[202]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[212]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[212]_i_9_n_0 ),
        .O(\clearBoardReg[212]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAACCAACCF0FFF000)) 
    \clearBoardReg[212]_i_5 
       (.I0(\clearBoardReg[212]_i_10_n_0 ),
        .I1(\clearBoardReg[212]_i_11_n_0 ),
        .I2(\clearBoardReg[212]_i_12_n_0 ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\clearBoardReg[212]_i_13_n_0 ),
        .I5(\rowScanReg_reg_n_0_[3] ),
        .O(\clearBoardReg[212]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair317" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[212]_i_6 
       (.I0(lockBoardReg[56]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[46]),
        .O(\clearBoardReg[212]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair318" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[212]_i_7 
       (.I0(lockBoardReg[16]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[6]),
        .O(\clearBoardReg[212]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair317" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[212]_i_8 
       (.I0(lockBoardReg[36]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[26]),
        .O(\clearBoardReg[212]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[212]_i_9 
       (.I0(lockBoardReg[192]),
        .I1(lockBoardReg[182]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[172]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[162]),
        .O(\clearBoardReg[212]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAEAAA)) 
    \clearBoardReg[213]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[213]_i_2_n_0 ),
        .O(\clearBoardReg[213]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[213]_i_10 
       (.I0(lockBoardReg[153]),
        .I1(lockBoardReg[143]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[133]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[123]),
        .O(\clearBoardReg[213]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[213]_i_11 
       (.I0(lockBoardReg[113]),
        .I1(lockBoardReg[103]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[93]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[83]),
        .O(\clearBoardReg[213]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT5 #(
    .INIT(32'h1DFF1D00)) 
    \clearBoardReg[213]_i_2 
       (.I0(\clearBoardReg[213]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .I2(\clearBoardReg[213]_i_4_n_0 ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .I4(\clearBoardReg[213]_i_5_n_0 ),
        .O(\clearBoardReg[213]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00E2FFFF00E20000)) 
    \clearBoardReg[213]_i_3 
       (.I0(lockBoardReg[203]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[213]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[213]_i_6_n_0 ),
        .O(\clearBoardReg[213]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBB888B888888888)) 
    \clearBoardReg[213]_i_4 
       (.I0(\clearBoardReg[213]_i_7_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(lockBoardReg[7]),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(lockBoardReg[17]),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\clearBoardReg[213]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0F5500330F55FF33)) 
    \clearBoardReg[213]_i_5 
       (.I0(\clearBoardReg[213]_i_8_n_0 ),
        .I1(\clearBoardReg[213]_i_9_n_0 ),
        .I2(\clearBoardReg[213]_i_10_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[213]_i_11_n_0 ),
        .O(\clearBoardReg[213]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[213]_i_6 
       (.I0(lockBoardReg[193]),
        .I1(lockBoardReg[183]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[173]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[163]),
        .O(\clearBoardReg[213]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[213]_i_7 
       (.I0(lockBoardReg[57]),
        .I1(lockBoardReg[47]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[37]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[27]),
        .O(\clearBoardReg[213]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[213]_i_8 
       (.I0(lockBoardReg[73]),
        .I1(lockBoardReg[63]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[53]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[43]),
        .O(\clearBoardReg[213]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[213]_i_9 
       (.I0(lockBoardReg[33]),
        .I1(lockBoardReg[23]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[13]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[3]),
        .O(\clearBoardReg[213]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAEAAA)) 
    \clearBoardReg[214]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg_reg[214]_i_2_n_0 ),
        .O(\clearBoardReg[214]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF00B8000000B800)) 
    \clearBoardReg[214]_i_10 
       (.I0(lockBoardReg[18]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[8]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[214]_i_12_n_0 ),
        .O(\clearBoardReg[214]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h00E2FFFF00E20000)) 
    \clearBoardReg[214]_i_11 
       (.I0(lockBoardReg[204]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[214]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[214]_i_13_n_0 ),
        .O(\clearBoardReg[214]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair318" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[214]_i_12 
       (.I0(lockBoardReg[58]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[48]),
        .O(\clearBoardReg[214]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[214]_i_13 
       (.I0(lockBoardReg[194]),
        .I1(lockBoardReg[184]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[174]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[164]),
        .O(\clearBoardReg[214]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h0F5500330F55FF33)) 
    \clearBoardReg[214]_i_3 
       (.I0(\clearBoardReg[214]_i_5_n_0 ),
        .I1(\clearBoardReg[214]_i_6_n_0 ),
        .I2(\clearBoardReg[214]_i_7_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[214]_i_8_n_0 ),
        .O(\clearBoardReg[214]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00DF000000DFFFFF)) 
    \clearBoardReg[214]_i_4 
       (.I0(\clearBoardReg[214]_i_9_n_0 ),
        .I1(\rowScanReg_reg_n_0_[1] ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\clearBoardReg[214]_i_10_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg[214]_i_11_n_0 ),
        .O(\clearBoardReg[214]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[214]_i_5 
       (.I0(lockBoardReg[74]),
        .I1(lockBoardReg[64]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[54]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[44]),
        .O(\clearBoardReg[214]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[214]_i_6 
       (.I0(lockBoardReg[34]),
        .I1(lockBoardReg[24]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[14]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[4]),
        .O(\clearBoardReg[214]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[214]_i_7 
       (.I0(lockBoardReg[154]),
        .I1(lockBoardReg[144]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[134]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[124]),
        .O(\clearBoardReg[214]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[214]_i_8 
       (.I0(lockBoardReg[114]),
        .I1(lockBoardReg[104]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[94]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[84]),
        .O(\clearBoardReg[214]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair319" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[214]_i_9 
       (.I0(lockBoardReg[38]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[28]),
        .O(\clearBoardReg[214]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearBoardReg[215]_i_1 
       (.I0(\boardReg[215]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[215]_i_2_n_0 ),
        .O(\clearBoardReg[215]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[215]_i_10 
       (.I0(lockBoardReg[195]),
        .I1(lockBoardReg[185]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[175]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[165]),
        .O(\clearBoardReg[215]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \clearBoardReg[215]_i_11 
       (.I0(lockBoardReg[205]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[215]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\clearBoardReg[215]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[215]_i_12 
       (.I0(lockBoardReg[115]),
        .I1(lockBoardReg[105]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[95]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[85]),
        .O(\clearBoardReg[215]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[215]_i_13 
       (.I0(lockBoardReg[155]),
        .I1(lockBoardReg[145]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[135]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[125]),
        .O(\clearBoardReg[215]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[215]_i_14 
       (.I0(lockBoardReg[35]),
        .I1(lockBoardReg[25]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[15]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[5]),
        .O(\clearBoardReg[215]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[215]_i_15 
       (.I0(lockBoardReg[75]),
        .I1(lockBoardReg[65]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[55]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[45]),
        .O(\clearBoardReg[215]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[215]_i_2 
       (.I0(\clearBoardReg[215]_i_3_n_0 ),
        .I1(\clearBoardReg_reg[215]_i_4_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\clearBoardReg_reg[215]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[215]_i_6_n_0 ),
        .O(\clearBoardReg[215]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \clearBoardReg[215]_i_3 
       (.I0(\clearBoardReg[215]_i_7_n_0 ),
        .I1(\clearBoardReg[215]_i_8_n_0 ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\clearBoardReg[215]_i_9_n_0 ),
        .O(\clearBoardReg[215]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair315" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[215]_i_7 
       (.I0(lockBoardReg[59]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[49]),
        .O(\clearBoardReg[215]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[215]_i_8 
       (.I0(lockBoardReg[19]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[9]),
        .O(\clearBoardReg[215]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \clearBoardReg[215]_i_9 
       (.I0(lockBoardReg[39]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[29]),
        .O(\clearBoardReg[215]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearBoardReg[216]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[216]_i_2_n_0 ),
        .O(\clearBoardReg[216]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \clearBoardReg[216]_i_10 
       (.I0(lockBoardReg[206]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[216]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\clearBoardReg[216]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_11 
       (.I0(lockBoardReg[116]),
        .I1(lockBoardReg[106]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[96]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[86]),
        .O(\clearBoardReg[216]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_12 
       (.I0(lockBoardReg[156]),
        .I1(lockBoardReg[146]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[136]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[126]),
        .O(\clearBoardReg[216]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_13 
       (.I0(lockBoardReg[36]),
        .I1(lockBoardReg[26]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[16]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[6]),
        .O(\clearBoardReg[216]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_14 
       (.I0(lockBoardReg[76]),
        .I1(lockBoardReg[66]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[56]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[46]),
        .O(\clearBoardReg[216]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_2 
       (.I0(\clearBoardReg_reg[216]_i_3_n_0 ),
        .I1(\clearBoardReg_reg[216]_i_4_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\clearBoardReg_reg[216]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[216]_i_6_n_0 ),
        .O(\clearBoardReg[216]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \clearBoardReg[216]_i_7 
       (.I0(lockBoardReg[20]),
        .I1(lockBoardReg[10]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(lockBoardReg[0]),
        .O(\clearBoardReg[216]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_8 
       (.I0(lockBoardReg[60]),
        .I1(lockBoardReg[50]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[40]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[30]),
        .O(\clearBoardReg[216]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[216]_i_9 
       (.I0(lockBoardReg[196]),
        .I1(lockBoardReg[186]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[176]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[166]),
        .O(\clearBoardReg[216]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAEAAA)) 
    \clearBoardReg[217]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg_reg[217]_i_2_n_0 ),
        .O(\clearBoardReg[217]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[217]_i_10 
       (.I0(lockBoardReg[197]),
        .I1(lockBoardReg[187]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[177]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[167]),
        .O(\clearBoardReg[217]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[217]_i_11 
       (.I0(lockBoardReg[61]),
        .I1(lockBoardReg[51]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[41]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[31]),
        .O(\clearBoardReg[217]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \clearBoardReg[217]_i_12 
       (.I0(lockBoardReg[21]),
        .I1(lockBoardReg[11]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(lockBoardReg[1]),
        .O(\clearBoardReg[217]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0F5500330F55FF33)) 
    \clearBoardReg[217]_i_3 
       (.I0(\clearBoardReg[217]_i_5_n_0 ),
        .I1(\clearBoardReg[217]_i_6_n_0 ),
        .I2(\clearBoardReg[217]_i_7_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[217]_i_8_n_0 ),
        .O(\clearBoardReg[217]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0F5500330F55FF33)) 
    \clearBoardReg[217]_i_4 
       (.I0(\clearBoardReg[217]_i_9_n_0 ),
        .I1(\clearBoardReg[217]_i_10_n_0 ),
        .I2(\clearBoardReg[217]_i_11_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[217]_i_12_n_0 ),
        .O(\clearBoardReg[217]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[217]_i_5 
       (.I0(lockBoardReg[77]),
        .I1(lockBoardReg[67]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[57]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[47]),
        .O(\clearBoardReg[217]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[217]_i_6 
       (.I0(lockBoardReg[37]),
        .I1(lockBoardReg[27]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[17]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[7]),
        .O(\clearBoardReg[217]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[217]_i_7 
       (.I0(lockBoardReg[157]),
        .I1(lockBoardReg[147]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[137]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[127]),
        .O(\clearBoardReg[217]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[217]_i_8 
       (.I0(lockBoardReg[117]),
        .I1(lockBoardReg[107]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[97]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[87]),
        .O(\clearBoardReg[217]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \clearBoardReg[217]_i_9 
       (.I0(lockBoardReg[207]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[217]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .O(\clearBoardReg[217]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAEAAA)) 
    \clearBoardReg[218]_i_1 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[218]_i_2_n_0 ),
        .O(\clearBoardReg[218]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[218]_i_10 
       (.I0(lockBoardReg[78]),
        .I1(lockBoardReg[68]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[58]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[48]),
        .O(\clearBoardReg[218]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \clearBoardReg[218]_i_11 
       (.I0(lockBoardReg[22]),
        .I1(lockBoardReg[12]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(lockBoardReg[2]),
        .O(\clearBoardReg[218]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[218]_i_12 
       (.I0(lockBoardReg[62]),
        .I1(lockBoardReg[52]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[42]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[32]),
        .O(\clearBoardReg[218]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[218]_i_13 
       (.I0(lockBoardReg[198]),
        .I1(lockBoardReg[188]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[178]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[168]),
        .O(\clearBoardReg[218]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h05F5030305F5F3F3)) 
    \clearBoardReg[218]_i_2 
       (.I0(\clearBoardReg_reg[218]_i_3_n_0 ),
        .I1(\clearBoardReg_reg[218]_i_4_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\clearBoardReg_reg[218]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg[218]_i_6_n_0 ),
        .O(\clearBoardReg[218]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00E2FFFF00E20000)) 
    \clearBoardReg[218]_i_6 
       (.I0(lockBoardReg[208]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[218]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[218]_i_13_n_0 ),
        .O(\clearBoardReg[218]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[218]_i_7 
       (.I0(lockBoardReg[118]),
        .I1(lockBoardReg[108]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[98]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[88]),
        .O(\clearBoardReg[218]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[218]_i_8 
       (.I0(lockBoardReg[158]),
        .I1(lockBoardReg[148]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[138]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[128]),
        .O(\clearBoardReg[218]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[218]_i_9 
       (.I0(lockBoardReg[38]),
        .I1(lockBoardReg[28]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[18]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[8]),
        .O(\clearBoardReg[218]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[219]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[219]_i_6_n_0 ),
        .I4(\clearBoardReg[219]_i_7_n_0 ),
        .O(\clearBoardReg[219]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00E2FFFF00E20000)) 
    \clearBoardReg[219]_i_11 
       (.I0(lockBoardReg[209]),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(lockBoardReg[219]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\clearBoardReg[219]_i_16_n_0 ),
        .O(\clearBoardReg[219]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \clearBoardReg[219]_i_14 
       (.I0(lockBoardReg[23]),
        .I1(lockBoardReg[13]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(lockBoardReg[3]),
        .O(\clearBoardReg[219]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[219]_i_15 
       (.I0(lockBoardReg[63]),
        .I1(lockBoardReg[53]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[43]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[33]),
        .O(\clearBoardReg[219]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[219]_i_16 
       (.I0(lockBoardReg[199]),
        .I1(lockBoardReg[189]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[179]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[169]),
        .O(\clearBoardReg[219]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[219]_i_17 
       (.I0(lockBoardReg[119]),
        .I1(lockBoardReg[109]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[99]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[89]),
        .O(\clearBoardReg[219]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[219]_i_18 
       (.I0(lockBoardReg[159]),
        .I1(lockBoardReg[149]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[139]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[129]),
        .O(\clearBoardReg[219]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[219]_i_19 
       (.I0(lockBoardReg[39]),
        .I1(lockBoardReg[29]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[19]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[9]),
        .O(\clearBoardReg[219]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAEAAA)) 
    \clearBoardReg[219]_i_2 
       (.I0(\boardReg[219]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(\clearBoardReg[219]_i_8_n_0 ),
        .O(\clearBoardReg[219]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \clearBoardReg[219]_i_20 
       (.I0(lockBoardReg[79]),
        .I1(lockBoardReg[69]),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(lockBoardReg[59]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(lockBoardReg[49]),
        .O(\clearBoardReg[219]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h202020202F202020)) 
    \clearBoardReg[219]_i_3 
       (.I0(\rowScanReg[4]_i_4_n_0 ),
        .I1(\clearBoardReg[219]_i_9_n_0 ),
        .I2(\clearBoardReg[9]_i_3_n_0 ),
        .I3(menuSelectPendingReg_reg_n_0),
        .I4(menuChoiceReg_i_2_n_0),
        .I5(menuChoiceReg_reg_0),
        .O(\clearBoardReg[219]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'hFBFF)) 
    \clearBoardReg[219]_i_4 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[2]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(\clearBoardReg[219]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5555555401000001)) 
    \clearBoardReg[219]_i_5 
       (.I0(p_0_in),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\clearBoardReg[219]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \clearBoardReg[219]_i_6 
       (.I0(\clearBoardReg[9]_i_3_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[2] ),
        .I2(\rowWriteReg_reg_n_0_[3] ),
        .O(\clearBoardReg[219]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair316" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \clearBoardReg[219]_i_7 
       (.I0(\clearBoardReg[209]_i_2_n_0 ),
        .I1(\rowWriteReg_reg_n_0_[0] ),
        .I2(\rowWriteReg_reg_n_0_[1] ),
        .O(\clearBoardReg[219]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \clearBoardReg[219]_i_8 
       (.I0(\clearBoardReg_reg[219]_i_10_n_0 ),
        .I1(\clearBoardReg[219]_i_11_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\clearBoardReg_reg[219]_i_12_n_0 ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\clearBoardReg_reg[219]_i_13_n_0 ),
        .O(\clearBoardReg[219]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'hFEFFF7FE)) 
    \clearBoardReg[219]_i_9 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[2]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(gamePhaseReg[1]),
        .O(\clearBoardReg[219]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[29]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[179]_i_2_n_0 ),
        .I4(\clearBoardReg[149]_i_2_n_0 ),
        .O(\clearBoardReg[29]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[39]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[139]_i_3_n_0 ),
        .I4(\clearBoardReg[199]_i_2_n_0 ),
        .O(\clearBoardReg[39]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBB8B8B8B8B8B8B8)) 
    \clearBoardReg[49]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[139]_i_3_n_0 ),
        .I4(\rowWriteReg[4]_i_5_n_0 ),
        .I5(\clearBoardReg[219]_i_6_n_0 ),
        .O(\clearBoardReg[49]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB8B8B8B8B8B8)) 
    \clearBoardReg[59]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[139]_i_2_n_0 ),
        .I4(\clearBoardReg[219]_i_6_n_0 ),
        .I5(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[59]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[69]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[219]_i_6_n_0 ),
        .I4(\clearBoardReg[149]_i_2_n_0 ),
        .O(\clearBoardReg[69]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB8B8B8)) 
    \clearBoardReg[79]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[219]_i_6_n_0 ),
        .I4(\clearBoardReg[159]_i_3_n_0 ),
        .O(\clearBoardReg[79]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB8B8)) 
    \clearBoardReg[89]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[89]_i_2_n_0 ),
        .I4(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[89]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFEFFFFFF)) 
    \clearBoardReg[89]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[2] ),
        .I1(\rowWriteReg_reg_n_0_[0] ),
        .I2(\rowWriteReg_reg_n_0_[1] ),
        .I3(\rowWriteReg_reg_n_0_[3] ),
        .I4(\clearBoardReg[9]_i_3_n_0 ),
        .O(\clearBoardReg[89]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B8BBB8B8B8B8)) 
    \clearBoardReg[99]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[219]_i_5_n_0 ),
        .I3(\clearBoardReg[139]_i_2_n_0 ),
        .I4(\clearBoardReg[119]_i_2_n_0 ),
        .I5(\clearBoardReg[139]_i_3_n_0 ),
        .O(\clearBoardReg[99]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8888888B888BBBB)) 
    \clearBoardReg[9]_i_1 
       (.I0(\clearBoardReg[219]_i_3_n_0 ),
        .I1(\clearBoardReg[219]_i_4_n_0 ),
        .I2(\clearBoardReg[9]_i_2_n_0 ),
        .I3(\clearBoardReg[139]_i_3_n_0 ),
        .I4(\clearBoardReg[9]_i_3_n_0 ),
        .I5(p_0_in),
        .O(\clearBoardReg[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \clearBoardReg[9]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[1] ),
        .I1(\rowWriteReg_reg_n_0_[0] ),
        .I2(\rowWriteReg_reg_n_0_[2] ),
        .I3(\rowWriteReg_reg_n_0_[3] ),
        .O(\clearBoardReg[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT5 #(
    .INIT(32'h55555516)) 
    \clearBoardReg[9]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[0]),
        .O(\clearBoardReg[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[0] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[100] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[100]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[101] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[101]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[102] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[102]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[103] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[103]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[104] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[104]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[105] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[105]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[106] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[106]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[107] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[107]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[108] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[108]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[109] 
       (.C(clk),
        .CE(\clearBoardReg[109]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[109]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[10] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[110] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[110]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[111] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[111]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[112] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[112]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[113] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[113]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[114] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[114]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[115] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[115]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[116] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[116]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[117] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[117]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[118] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[118]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[119] 
       (.C(clk),
        .CE(\clearBoardReg[119]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[119]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[11] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[120] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[120]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[121] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[121]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[122] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[122]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[123] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[123]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[124] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[124]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[125] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[125]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[126] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[126]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[127] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[127]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[128] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[128]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[129] 
       (.C(clk),
        .CE(\clearBoardReg[129]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[129]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[12] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[130] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[130]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[131] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[131]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[132] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[132]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[133] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[133]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[134] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[134]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[135] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[135]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[136] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[136]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[137] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[137]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[138] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[138]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[139] 
       (.C(clk),
        .CE(\clearBoardReg[139]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[139]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[13] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[140] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[140]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[141] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[141]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[142] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[142]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[143] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[143]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[144] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[144]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[145] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[145]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[146] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[146]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[147] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[147]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[148] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[148]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[149] 
       (.C(clk),
        .CE(\clearBoardReg[149]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[149]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[14] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[150] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[150]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[151] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[151]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[152] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[152]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[153] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[153]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[154] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[154]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[155] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[155]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[156] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[156]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[157] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[157]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[158] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[158]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[159] 
       (.C(clk),
        .CE(\clearBoardReg[159]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[159]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[15] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[160] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[160]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[161] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[161]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[162] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[162]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[163] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[163]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[164] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[164]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[165] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[165]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[166] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[166]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[167] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[167]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[168] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[168]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[169] 
       (.C(clk),
        .CE(\clearBoardReg[169]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[169]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[16] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[170] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[170]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[171] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[171]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[172] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[172]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[173] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[173]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[174] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[174]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[175] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[175]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[176] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[176]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[177] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[177]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[178] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[178]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[179] 
       (.C(clk),
        .CE(\clearBoardReg[179]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[179]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[17] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[180] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[180]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[181] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[181]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[182] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[182]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[183] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[183]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[184] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[184]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[185] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[185]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[186] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[186]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[187] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[187]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[188] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[188]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[189] 
       (.C(clk),
        .CE(\clearBoardReg[189]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[189]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[18] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[190] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[190]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[191] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[191]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[192] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[192]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[193] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[193]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[194] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[194]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[195] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[195]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[196] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[196]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[197] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[197]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[198] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[198]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[199] 
       (.C(clk),
        .CE(\clearBoardReg[199]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[199]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[19] 
       (.C(clk),
        .CE(\clearBoardReg[19]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[1] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[200] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[200]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[201] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[201]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[202] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[202]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[203] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[203]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[204] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[204]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[205] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[205]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[206] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[206]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[207] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[207]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[208] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[208]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[209] 
       (.C(clk),
        .CE(\clearBoardReg[209]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[209]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[20] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[210] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[210]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[210]_i_4 
       (.I0(\clearBoardReg[210]_i_10_n_0 ),
        .I1(\clearBoardReg[210]_i_11_n_0 ),
        .O(\clearBoardReg_reg[210]_i_4_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[210]_i_5 
       (.I0(\clearBoardReg[210]_i_12_n_0 ),
        .I1(\clearBoardReg[210]_i_13_n_0 ),
        .O(\clearBoardReg_reg[210]_i_5_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[210]_i_6 
       (.I0(\clearBoardReg[210]_i_14_n_0 ),
        .I1(\clearBoardReg[210]_i_15_n_0 ),
        .O(\clearBoardReg_reg[210]_i_6_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[211] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[211]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[211]_i_4 
       (.I0(\clearBoardReg[211]_i_10_n_0 ),
        .I1(\clearBoardReg[211]_i_11_n_0 ),
        .O(\clearBoardReg_reg[211]_i_4_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[211]_i_5 
       (.I0(\clearBoardReg[211]_i_12_n_0 ),
        .I1(\clearBoardReg[211]_i_13_n_0 ),
        .O(\clearBoardReg_reg[211]_i_5_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[211]_i_6 
       (.I0(\clearBoardReg[211]_i_14_n_0 ),
        .I1(\clearBoardReg[211]_i_15_n_0 ),
        .O(\clearBoardReg_reg[211]_i_6_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[212] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[212]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[213] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[213]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[214] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[214]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[214]_i_2 
       (.I0(\clearBoardReg[214]_i_3_n_0 ),
        .I1(\clearBoardReg[214]_i_4_n_0 ),
        .O(\clearBoardReg_reg[214]_i_2_n_0 ),
        .S(\rowScanReg_reg_n_0_[4] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[215] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[215]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[215]_i_4 
       (.I0(\clearBoardReg[215]_i_10_n_0 ),
        .I1(\clearBoardReg[215]_i_11_n_0 ),
        .O(\clearBoardReg_reg[215]_i_4_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[215]_i_5 
       (.I0(\clearBoardReg[215]_i_12_n_0 ),
        .I1(\clearBoardReg[215]_i_13_n_0 ),
        .O(\clearBoardReg_reg[215]_i_5_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[215]_i_6 
       (.I0(\clearBoardReg[215]_i_14_n_0 ),
        .I1(\clearBoardReg[215]_i_15_n_0 ),
        .O(\clearBoardReg_reg[215]_i_6_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[216] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[216]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[216]_i_3 
       (.I0(\clearBoardReg[216]_i_7_n_0 ),
        .I1(\clearBoardReg[216]_i_8_n_0 ),
        .O(\clearBoardReg_reg[216]_i_3_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[216]_i_4 
       (.I0(\clearBoardReg[216]_i_9_n_0 ),
        .I1(\clearBoardReg[216]_i_10_n_0 ),
        .O(\clearBoardReg_reg[216]_i_4_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[216]_i_5 
       (.I0(\clearBoardReg[216]_i_11_n_0 ),
        .I1(\clearBoardReg[216]_i_12_n_0 ),
        .O(\clearBoardReg_reg[216]_i_5_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[216]_i_6 
       (.I0(\clearBoardReg[216]_i_13_n_0 ),
        .I1(\clearBoardReg[216]_i_14_n_0 ),
        .O(\clearBoardReg_reg[216]_i_6_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[217] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[217]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[217]_i_2 
       (.I0(\clearBoardReg[217]_i_3_n_0 ),
        .I1(\clearBoardReg[217]_i_4_n_0 ),
        .O(\clearBoardReg_reg[217]_i_2_n_0 ),
        .S(\rowScanReg_reg_n_0_[4] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[218] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[218]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[218]_i_3 
       (.I0(\clearBoardReg[218]_i_7_n_0 ),
        .I1(\clearBoardReg[218]_i_8_n_0 ),
        .O(\clearBoardReg_reg[218]_i_3_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[218]_i_4 
       (.I0(\clearBoardReg[218]_i_9_n_0 ),
        .I1(\clearBoardReg[218]_i_10_n_0 ),
        .O(\clearBoardReg_reg[218]_i_4_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[218]_i_5 
       (.I0(\clearBoardReg[218]_i_11_n_0 ),
        .I1(\clearBoardReg[218]_i_12_n_0 ),
        .O(\clearBoardReg_reg[218]_i_5_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[219] 
       (.C(clk),
        .CE(\clearBoardReg[219]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[219]),
        .R(rst));
  MUXF7 \clearBoardReg_reg[219]_i_10 
       (.I0(\clearBoardReg[219]_i_14_n_0 ),
        .I1(\clearBoardReg[219]_i_15_n_0 ),
        .O(\clearBoardReg_reg[219]_i_10_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[219]_i_12 
       (.I0(\clearBoardReg[219]_i_17_n_0 ),
        .I1(\clearBoardReg[219]_i_18_n_0 ),
        .O(\clearBoardReg_reg[219]_i_12_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  MUXF7 \clearBoardReg_reg[219]_i_13 
       (.I0(\clearBoardReg[219]_i_19_n_0 ),
        .I1(\clearBoardReg[219]_i_20_n_0 ),
        .O(\clearBoardReg_reg[219]_i_13_n_0 ),
        .S(\rowScanReg_reg_n_0_[2] ));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[21] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[22] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[23] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[24] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[25] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[26] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[27] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[28] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[29] 
       (.C(clk),
        .CE(\clearBoardReg[29]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[2] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[30] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[31] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[32] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[33] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[34] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[35] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[36] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[37] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[38] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[39] 
       (.C(clk),
        .CE(\clearBoardReg[39]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[3] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[40] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[41] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[42] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[43] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[44] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[45] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[46] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[47] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[48] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[49] 
       (.C(clk),
        .CE(\clearBoardReg[49]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[4] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[50] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[51] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[52] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[53] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[54] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[55] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[56] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[57] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[58] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[59] 
       (.C(clk),
        .CE(\clearBoardReg[59]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[5] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[60] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[61] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[62] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[63] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[64] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[64]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[65] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[65]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[66] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[66]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[67] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[67]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[68] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[68]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[69] 
       (.C(clk),
        .CE(\clearBoardReg[69]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[69]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[6] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[70] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[70]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[71] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[71]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[72] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[72]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[73] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[73]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[74] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[74]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[75] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[75]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[76] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[76]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[77] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[77]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[78] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[78]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[79] 
       (.C(clk),
        .CE(\clearBoardReg[79]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[79]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[7] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[80] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[80]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[81] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[81]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[82] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[82]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[83] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[83]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[84] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[84]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[85] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[85]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[86] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[86]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[87] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[87]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[88] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[88]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[89] 
       (.C(clk),
        .CE(\clearBoardReg[89]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[89]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[8] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[90] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[210]_i_1_n_0 ),
        .Q(clearBoardReg[90]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[91] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[211]_i_1_n_0 ),
        .Q(clearBoardReg[91]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[92] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[212]_i_1_n_0 ),
        .Q(clearBoardReg[92]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[93] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[213]_i_1_n_0 ),
        .Q(clearBoardReg[93]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[94] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[214]_i_1_n_0 ),
        .Q(clearBoardReg[94]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[95] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[215]_i_1_n_0 ),
        .Q(clearBoardReg[95]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[96] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[216]_i_1_n_0 ),
        .Q(clearBoardReg[96]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[97] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[217]_i_1_n_0 ),
        .Q(clearBoardReg[97]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[98] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[218]_i_1_n_0 ),
        .Q(clearBoardReg[98]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[99] 
       (.C(clk),
        .CE(\clearBoardReg[99]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[99]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearBoardReg_reg[9] 
       (.C(clk),
        .CE(\clearBoardReg[9]_i_1_n_0 ),
        .D(\clearBoardReg[219]_i_2_n_0 ),
        .Q(clearBoardReg[9]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT5 #(
    .INIT(32'hBAAAAAAA)) 
    \clearFlashCountReg[0]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\clearFlashCountReg_reg_n_0_[0] ),
        .I2(p_0_in),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[10]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[10]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[11]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[11]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[12]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[12]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[13]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[13]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[14]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[14]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[15]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[15]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[16]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[16]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[17]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[17]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[18]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[18]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[19]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[19]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[1]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[20]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[20]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[21]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[21]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[22]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[22]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[23]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[23]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[24]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[24]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF54554444)) 
    \clearFlashCountReg[25]_i_1 
       (.I0(\clearFlashCountReg[25]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_4_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_5_n_0 ),
        .I4(\rowScanReg[4]_i_4_n_0 ),
        .I5(\clearFlashCountReg[25]_i_4_n_0 ),
        .O(clearFlashCountReg));
  LUT2 #(
    .INIT(4'h7)) 
    \clearFlashCountReg[25]_i_10 
       (.I0(\clearFlashCountReg_reg_n_0_[21] ),
        .I1(\clearFlashCountReg_reg_n_0_[20] ),
        .O(\clearFlashCountReg[25]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \clearFlashCountReg[25]_i_11 
       (.I0(\clearFlashCountReg_reg_n_0_[24] ),
        .I1(\clearFlashCountReg_reg_n_0_[25] ),
        .O(\clearFlashCountReg[25]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_12 
       (.I0(\clearFlashCountReg_reg_n_0_[23] ),
        .I1(\clearFlashCountReg_reg_n_0_[22] ),
        .O(\clearFlashCountReg[25]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \clearFlashCountReg[25]_i_13 
       (.I0(\clearFlashCountReg_reg_n_0_[20] ),
        .I1(\clearFlashCountReg_reg_n_0_[21] ),
        .O(\clearFlashCountReg[25]_i_13_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clearFlashCountReg[25]_i_15 
       (.I0(\clearFlashCountReg_reg_n_0_[19] ),
        .O(\clearFlashCountReg[25]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \clearFlashCountReg[25]_i_16 
       (.I0(\clearFlashCountReg_reg_n_0_[16] ),
        .I1(\clearFlashCountReg_reg_n_0_[17] ),
        .O(\clearFlashCountReg[25]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clearFlashCountReg[25]_i_17 
       (.I0(\clearFlashCountReg_reg_n_0_[15] ),
        .O(\clearFlashCountReg[25]_i_17_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clearFlashCountReg[25]_i_18 
       (.I0(\clearFlashCountReg_reg_n_0_[13] ),
        .O(\clearFlashCountReg[25]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_19 
       (.I0(\clearFlashCountReg_reg_n_0_[19] ),
        .I1(\clearFlashCountReg_reg_n_0_[18] ),
        .O(\clearFlashCountReg[25]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[25]_i_2 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[25]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[25]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_20 
       (.I0(\clearFlashCountReg_reg_n_0_[16] ),
        .I1(\clearFlashCountReg_reg_n_0_[17] ),
        .O(\clearFlashCountReg[25]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_21 
       (.I0(\clearFlashCountReg_reg_n_0_[15] ),
        .I1(\clearFlashCountReg_reg_n_0_[14] ),
        .O(\clearFlashCountReg[25]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_22 
       (.I0(\clearFlashCountReg_reg_n_0_[13] ),
        .I1(\clearFlashCountReg_reg_n_0_[12] ),
        .O(\clearFlashCountReg[25]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \clearFlashCountReg[25]_i_23 
       (.I0(\clearFlashCountReg_reg_n_0_[11] ),
        .I1(\clearFlashCountReg_reg_n_0_[10] ),
        .O(\clearFlashCountReg[25]_i_23_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clearFlashCountReg[25]_i_24 
       (.I0(\clearFlashCountReg_reg_n_0_[7] ),
        .O(\clearFlashCountReg[25]_i_24_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clearFlashCountReg[25]_i_25 
       (.I0(\clearFlashCountReg_reg_n_0_[5] ),
        .O(\clearFlashCountReg[25]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \clearFlashCountReg[25]_i_26 
       (.I0(\clearFlashCountReg_reg_n_0_[10] ),
        .I1(\clearFlashCountReg_reg_n_0_[11] ),
        .O(\clearFlashCountReg[25]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \clearFlashCountReg[25]_i_27 
       (.I0(\clearFlashCountReg_reg_n_0_[9] ),
        .I1(\clearFlashCountReg_reg_n_0_[8] ),
        .O(\clearFlashCountReg[25]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_28 
       (.I0(\clearFlashCountReg_reg_n_0_[7] ),
        .I1(\clearFlashCountReg_reg_n_0_[6] ),
        .O(\clearFlashCountReg[25]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \clearFlashCountReg[25]_i_29 
       (.I0(\clearFlashCountReg_reg_n_0_[5] ),
        .I1(\clearFlashCountReg_reg_n_0_[4] ),
        .O(\clearFlashCountReg[25]_i_29_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hFBFF)) 
    \clearFlashCountReg[25]_i_3 
       (.I0(gamePhaseReg[2]),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\clearFlashCountReg[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000004030400)) 
    \clearFlashCountReg[25]_i_4 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[2]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(\activePieceReg[2]_i_3_n_0 ),
        .I5(gamePhaseReg[0]),
        .O(\clearFlashCountReg[25]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \clearFlashCountReg[25]_i_8 
       (.I0(\clearFlashCountReg_reg_n_0_[25] ),
        .I1(\clearFlashCountReg_reg_n_0_[24] ),
        .O(\clearFlashCountReg[25]_i_8_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clearFlashCountReg[25]_i_9 
       (.I0(\clearFlashCountReg_reg_n_0_[23] ),
        .O(\clearFlashCountReg[25]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[2]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[3]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[3]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[4]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[4]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[5]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[5]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[6]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[6]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[7]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[7]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[8]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[8]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \clearFlashCountReg[9]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(p_0_in),
        .I2(clearFlashCountReg0[9]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[2]),
        .O(\clearFlashCountReg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[0] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[0]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[10] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[10]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[11] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[11]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[12] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[12]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[12] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[12]_i_2 
       (.CI(\clearFlashCountReg_reg[8]_i_2_n_0 ),
        .CO({\clearFlashCountReg_reg[12]_i_2_n_0 ,\clearFlashCountReg_reg[12]_i_2_n_1 ,\clearFlashCountReg_reg[12]_i_2_n_2 ,\clearFlashCountReg_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(clearFlashCountReg0[12:9]),
        .S({\clearFlashCountReg_reg_n_0_[12] ,\clearFlashCountReg_reg_n_0_[11] ,\clearFlashCountReg_reg_n_0_[10] ,\clearFlashCountReg_reg_n_0_[9] }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[13] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[13]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[14] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[14]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[15] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[15]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[16] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[16]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[16] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[16]_i_2 
       (.CI(\clearFlashCountReg_reg[12]_i_2_n_0 ),
        .CO({\clearFlashCountReg_reg[16]_i_2_n_0 ,\clearFlashCountReg_reg[16]_i_2_n_1 ,\clearFlashCountReg_reg[16]_i_2_n_2 ,\clearFlashCountReg_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(clearFlashCountReg0[16:13]),
        .S({\clearFlashCountReg_reg_n_0_[16] ,\clearFlashCountReg_reg_n_0_[15] ,\clearFlashCountReg_reg_n_0_[14] ,\clearFlashCountReg_reg_n_0_[13] }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[17] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[17]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[17] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[18] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[18]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[18] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[19] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[19]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[19] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[1] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[1]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[20] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[20]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[20] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[20]_i_2 
       (.CI(\clearFlashCountReg_reg[16]_i_2_n_0 ),
        .CO({\clearFlashCountReg_reg[20]_i_2_n_0 ,\clearFlashCountReg_reg[20]_i_2_n_1 ,\clearFlashCountReg_reg[20]_i_2_n_2 ,\clearFlashCountReg_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(clearFlashCountReg0[20:17]),
        .S({\clearFlashCountReg_reg_n_0_[20] ,\clearFlashCountReg_reg_n_0_[19] ,\clearFlashCountReg_reg_n_0_[18] ,\clearFlashCountReg_reg_n_0_[17] }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[21] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[21]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[21] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[22] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[22]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[22] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[23] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[23]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[23] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[24] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[24]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[24] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[24]_i_2 
       (.CI(\clearFlashCountReg_reg[20]_i_2_n_0 ),
        .CO({\clearFlashCountReg_reg[24]_i_2_n_0 ,\clearFlashCountReg_reg[24]_i_2_n_1 ,\clearFlashCountReg_reg[24]_i_2_n_2 ,\clearFlashCountReg_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(clearFlashCountReg0[24:21]),
        .S({\clearFlashCountReg_reg_n_0_[24] ,\clearFlashCountReg_reg_n_0_[23] ,\clearFlashCountReg_reg_n_0_[22] ,\clearFlashCountReg_reg_n_0_[21] }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[25] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[25]_i_2_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[25] ),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \clearFlashCountReg_reg[25]_i_14 
       (.CI(1'b0),
        .CO({\clearFlashCountReg_reg[25]_i_14_n_0 ,\clearFlashCountReg_reg[25]_i_14_n_1 ,\clearFlashCountReg_reg[25]_i_14_n_2 ,\clearFlashCountReg_reg[25]_i_14_n_3 }),
        .CYINIT(1'b0),
        .DI({\clearFlashCountReg[25]_i_23_n_0 ,1'b0,\clearFlashCountReg[25]_i_24_n_0 ,\clearFlashCountReg[25]_i_25_n_0 }),
        .O(\NLW_clearFlashCountReg_reg[25]_i_14_O_UNCONNECTED [3:0]),
        .S({\clearFlashCountReg[25]_i_26_n_0 ,\clearFlashCountReg[25]_i_27_n_0 ,\clearFlashCountReg[25]_i_28_n_0 ,\clearFlashCountReg[25]_i_29_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \clearFlashCountReg_reg[25]_i_5 
       (.CI(\clearFlashCountReg_reg[25]_i_7_n_0 ),
        .CO({\NLW_clearFlashCountReg_reg[25]_i_5_CO_UNCONNECTED [3],p_0_in,\clearFlashCountReg_reg[25]_i_5_n_2 ,\clearFlashCountReg_reg[25]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\clearFlashCountReg[25]_i_8_n_0 ,\clearFlashCountReg[25]_i_9_n_0 ,\clearFlashCountReg[25]_i_10_n_0 }),
        .O(\NLW_clearFlashCountReg_reg[25]_i_5_O_UNCONNECTED [3:0]),
        .S({1'b0,\clearFlashCountReg[25]_i_11_n_0 ,\clearFlashCountReg[25]_i_12_n_0 ,\clearFlashCountReg[25]_i_13_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[25]_i_6 
       (.CI(\clearFlashCountReg_reg[24]_i_2_n_0 ),
        .CO(\NLW_clearFlashCountReg_reg[25]_i_6_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_clearFlashCountReg_reg[25]_i_6_O_UNCONNECTED [3:1],clearFlashCountReg0[25]}),
        .S({1'b0,1'b0,1'b0,\clearFlashCountReg_reg_n_0_[25] }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \clearFlashCountReg_reg[25]_i_7 
       (.CI(\clearFlashCountReg_reg[25]_i_14_n_0 ),
        .CO({\clearFlashCountReg_reg[25]_i_7_n_0 ,\clearFlashCountReg_reg[25]_i_7_n_1 ,\clearFlashCountReg_reg[25]_i_7_n_2 ,\clearFlashCountReg_reg[25]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({\clearFlashCountReg[25]_i_15_n_0 ,\clearFlashCountReg[25]_i_16_n_0 ,\clearFlashCountReg[25]_i_17_n_0 ,\clearFlashCountReg[25]_i_18_n_0 }),
        .O(\NLW_clearFlashCountReg_reg[25]_i_7_O_UNCONNECTED [3:0]),
        .S({\clearFlashCountReg[25]_i_19_n_0 ,\clearFlashCountReg[25]_i_20_n_0 ,\clearFlashCountReg[25]_i_21_n_0 ,\clearFlashCountReg[25]_i_22_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[2] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[2]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[3] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[3]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[4] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[4]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[4] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\clearFlashCountReg_reg[4]_i_2_n_0 ,\clearFlashCountReg_reg[4]_i_2_n_1 ,\clearFlashCountReg_reg[4]_i_2_n_2 ,\clearFlashCountReg_reg[4]_i_2_n_3 }),
        .CYINIT(\clearFlashCountReg_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(clearFlashCountReg0[4:1]),
        .S({\clearFlashCountReg_reg_n_0_[4] ,\clearFlashCountReg_reg_n_0_[3] ,\clearFlashCountReg_reg_n_0_[2] ,\clearFlashCountReg_reg_n_0_[1] }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[5] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[5]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[6] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[6]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[7] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[7]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[8] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[8]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[8] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \clearFlashCountReg_reg[8]_i_2 
       (.CI(\clearFlashCountReg_reg[4]_i_2_n_0 ),
        .CO({\clearFlashCountReg_reg[8]_i_2_n_0 ,\clearFlashCountReg_reg[8]_i_2_n_1 ,\clearFlashCountReg_reg[8]_i_2_n_2 ,\clearFlashCountReg_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(clearFlashCountReg0[8:5]),
        .S({\clearFlashCountReg_reg_n_0_[8] ,\clearFlashCountReg_reg_n_0_[7] ,\clearFlashCountReg_reg_n_0_[6] ,\clearFlashCountReg_reg_n_0_[5] }));
  FDRE #(
    .INIT(1'b0)) 
    \clearFlashCountReg_reg[9] 
       (.C(clk),
        .CE(clearFlashCountReg),
        .D(\clearFlashCountReg[9]_i_1_n_0 ),
        .Q(\clearFlashCountReg_reg_n_0_[9] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair314" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \clearedRowsReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\clearedRowsReg[0]_i_2_n_0 ),
        .O(\clearedRowsReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5555555566666AAA)) 
    \clearedRowsReg[0]_i_2 
       (.I0(\clearedRowsReg_reg_n_0_[0] ),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[2] ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .O(\clearedRowsReg[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair308" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \clearedRowsReg[1]_i_1 
       (.I0(\clearedRowsReg[1]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .O(\clearedRowsReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE1E1E5A5F0F0F0F0)) 
    \clearedRowsReg[1]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[2] ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\clearedRowsReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair308" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \clearedRowsReg[2]_i_1 
       (.I0(\clearedRowsReg[2]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .O(\clearedRowsReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEF10EF50FF00FF00)) 
    \clearedRowsReg[2]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[2] ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\clearedRowsReg[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair307" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \clearedRowsReg[3]_i_1 
       (.I0(\clearedRowsReg[3]_i_2_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .O(\clearedRowsReg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFF1000FFFF0000)) 
    \clearedRowsReg[3]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[2] ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\clearedRowsReg[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAEAA)) 
    \clearedRowsReg[4]_i_1 
       (.I0(\clearedRowsReg[4]_i_3_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .I3(\lockBoardReg[219]_i_6_n_0 ),
        .O(clearedRowsReg));
  (* SOFT_HLUTNM = "soft_lutpair307" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \clearedRowsReg[4]_i_2 
       (.I0(\clearedRowsReg[4]_i_4_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .O(\clearedRowsReg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \clearedRowsReg[4]_i_3 
       (.I0(\lockIndexReg[3]_i_3_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(\clearedRowsReg[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF40000000)) 
    \clearedRowsReg[4]_i_4 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_7_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[0] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[2] ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .I5(\clearedRowsReg_reg_n_0_[4] ),
        .O(\clearedRowsReg[4]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clearedRowsReg_reg[0] 
       (.C(clk),
        .CE(clearedRowsReg),
        .D(\clearedRowsReg[0]_i_1_n_0 ),
        .Q(\clearedRowsReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearedRowsReg_reg[1] 
       (.C(clk),
        .CE(clearedRowsReg),
        .D(\clearedRowsReg[1]_i_1_n_0 ),
        .Q(\clearedRowsReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearedRowsReg_reg[2] 
       (.C(clk),
        .CE(clearedRowsReg),
        .D(\clearedRowsReg[2]_i_1_n_0 ),
        .Q(\clearedRowsReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearedRowsReg_reg[3] 
       (.C(clk),
        .CE(clearedRowsReg),
        .D(\clearedRowsReg[3]_i_1_n_0 ),
        .Q(\clearedRowsReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \clearedRowsReg_reg[4] 
       (.C(clk),
        .CE(clearedRowsReg),
        .D(\clearedRowsReg[4]_i_2_n_0 ),
        .Q(\clearedRowsReg_reg_n_0_[4] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h00002000F000F000)) 
    consume_piece_i_1
       (.I0(\checkModeReg_reg_n_0_[1] ),
        .I1(checkHitReg_reg_n_0),
        .I2(gamePhaseReg[0]),
        .I3(consume_piece_i_2_n_0),
        .I4(\checkModeReg_reg_n_0_[0] ),
        .I5(gamePhaseReg[1]),
        .O(consume_piece_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h01)) 
    consume_piece_i_2
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[2]),
        .O(consume_piece_i_2_n_0));
  FDRE consume_piece_reg
       (.C(clk),
        .CE(1'b1),
        .D(consume_piece_i_1_n_0),
        .Q(consume_piece),
        .R(rst));
  LUT3 #(
    .INIT(8'h40)) 
    \gameOverCount[0]_i_1 
       (.I0(\gameOverCount_reg_n_0_[0] ),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair335" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[10]_i_1 
       (.I0(gameOverCount0[10]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair334" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[11]_i_1 
       (.I0(gameOverCount0[11]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair334" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[12]_i_1 
       (.I0(gameOverCount0[12]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair333" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[13]_i_1 
       (.I0(gameOverCount0[13]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair333" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[14]_i_1 
       (.I0(gameOverCount0[14]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair332" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[15]_i_1 
       (.I0(gameOverCount0[15]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair332" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[16]_i_1 
       (.I0(gameOverCount0[16]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair331" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[17]_i_1 
       (.I0(gameOverCount0[17]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair331" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[18]_i_1 
       (.I0(gameOverCount0[18]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair330" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[19]_i_1 
       (.I0(gameOverCount0[19]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair339" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[1]_i_1 
       (.I0(gameOverCount0[1]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair330" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[20]_i_1 
       (.I0(gameOverCount0[20]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair329" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[21]_i_1 
       (.I0(gameOverCount0[21]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair329" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[22]_i_1 
       (.I0(gameOverCount0[22]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair328" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[23]_i_1 
       (.I0(gameOverCount0[23]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair328" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[24]_i_1 
       (.I0(gameOverCount0[24]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair327" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[25]_i_1 
       (.I0(gameOverCount0[25]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair327" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[26]_i_1 
       (.I0(gameOverCount0[26]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair326" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[27]_i_1 
       (.I0(gameOverCount0[27]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0001000800010000)) 
    \gameOverCount[28]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(gamePhaseReg[2]),
        .I5(\stateCodeReg[2]_i_3_n_0 ),
        .O(gameOverCount));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_10 
       (.I0(\gameOverCount_reg_n_0_[26] ),
        .I1(\gameOverCount_reg_n_0_[27] ),
        .O(\gameOverCount[28]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_11 
       (.I0(\gameOverCount_reg_n_0_[25] ),
        .I1(\gameOverCount_reg_n_0_[24] ),
        .O(\gameOverCount[28]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_12 
       (.I0(\gameOverCount_reg_n_0_[22] ),
        .I1(\gameOverCount_reg_n_0_[23] ),
        .O(\gameOverCount[28]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gameOverCount[28]_i_14 
       (.I0(\gameOverCount_reg_n_0_[20] ),
        .I1(\gameOverCount_reg_n_0_[21] ),
        .O(\gameOverCount[28]_i_14_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gameOverCount[28]_i_15 
       (.I0(\gameOverCount_reg_n_0_[19] ),
        .O(\gameOverCount[28]_i_15_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gameOverCount[28]_i_16 
       (.I0(\gameOverCount_reg_n_0_[17] ),
        .O(\gameOverCount[28]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_17 
       (.I0(\gameOverCount_reg_n_0_[20] ),
        .I1(\gameOverCount_reg_n_0_[21] ),
        .O(\gameOverCount[28]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_18 
       (.I0(\gameOverCount_reg_n_0_[19] ),
        .I1(\gameOverCount_reg_n_0_[18] ),
        .O(\gameOverCount[28]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_19 
       (.I0(\gameOverCount_reg_n_0_[17] ),
        .I1(\gameOverCount_reg_n_0_[16] ),
        .O(\gameOverCount[28]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair326" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[28]_i_2 
       (.I0(gameOverCount0[28]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[28]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gameOverCount[28]_i_20 
       (.I0(\gameOverCount_reg_n_0_[15] ),
        .I1(\gameOverCount_reg_n_0_[14] ),
        .O(\gameOverCount[28]_i_20_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gameOverCount[28]_i_21 
       (.I0(\gameOverCount_reg_n_0_[11] ),
        .O(\gameOverCount[28]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \gameOverCount[28]_i_22 
       (.I0(\gameOverCount_reg_n_0_[9] ),
        .I1(\gameOverCount_reg_n_0_[8] ),
        .O(\gameOverCount[28]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \gameOverCount[28]_i_23 
       (.I0(\gameOverCount_reg_n_0_[7] ),
        .I1(\gameOverCount_reg_n_0_[6] ),
        .O(\gameOverCount[28]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gameOverCount[28]_i_24 
       (.I0(\gameOverCount_reg_n_0_[13] ),
        .I1(\gameOverCount_reg_n_0_[12] ),
        .O(\gameOverCount[28]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \gameOverCount[28]_i_25 
       (.I0(\gameOverCount_reg_n_0_[11] ),
        .I1(\gameOverCount_reg_n_0_[10] ),
        .O(\gameOverCount[28]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \gameOverCount[28]_i_26 
       (.I0(\gameOverCount_reg_n_0_[8] ),
        .I1(\gameOverCount_reg_n_0_[9] ),
        .O(\gameOverCount[28]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \gameOverCount[28]_i_27 
       (.I0(\gameOverCount_reg_n_0_[6] ),
        .I1(\gameOverCount_reg_n_0_[7] ),
        .O(\gameOverCount[28]_i_27_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gameOverCount[28]_i_6 
       (.I0(\gameOverCount_reg_n_0_[28] ),
        .O(\gameOverCount[28]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gameOverCount[28]_i_7 
       (.I0(\gameOverCount_reg_n_0_[26] ),
        .I1(\gameOverCount_reg_n_0_[27] ),
        .O(\gameOverCount[28]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gameOverCount[28]_i_8 
       (.I0(\gameOverCount_reg_n_0_[25] ),
        .O(\gameOverCount[28]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \gameOverCount[28]_i_9 
       (.I0(\gameOverCount_reg_n_0_[22] ),
        .I1(\gameOverCount_reg_n_0_[23] ),
        .O(\gameOverCount[28]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair339" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[2]_i_1 
       (.I0(gameOverCount0[2]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair338" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[3]_i_1 
       (.I0(gameOverCount0[3]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair338" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[4]_i_1 
       (.I0(gameOverCount0[4]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair337" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[5]_i_1 
       (.I0(gameOverCount0[5]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair337" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[6]_i_1 
       (.I0(gameOverCount0[6]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair336" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[7]_i_1 
       (.I0(gameOverCount0[7]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair336" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[8]_i_1 
       (.I0(gameOverCount0[8]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair335" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \gameOverCount[9]_i_1 
       (.I0(gameOverCount0[9]),
        .I1(gamePhaseReg[2]),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .O(\gameOverCount[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[0] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[0]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[10] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[10]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[11] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[11]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[12] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[12]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[12] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[12]_i_2 
       (.CI(\gameOverCount_reg[8]_i_2_n_0 ),
        .CO({\gameOverCount_reg[12]_i_2_n_0 ,\gameOverCount_reg[12]_i_2_n_1 ,\gameOverCount_reg[12]_i_2_n_2 ,\gameOverCount_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[12:9]),
        .S({\gameOverCount_reg_n_0_[12] ,\gameOverCount_reg_n_0_[11] ,\gameOverCount_reg_n_0_[10] ,\gameOverCount_reg_n_0_[9] }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[13] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[13]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[14] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[14]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[15] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[15]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[16] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[16]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[16] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[16]_i_2 
       (.CI(\gameOverCount_reg[12]_i_2_n_0 ),
        .CO({\gameOverCount_reg[16]_i_2_n_0 ,\gameOverCount_reg[16]_i_2_n_1 ,\gameOverCount_reg[16]_i_2_n_2 ,\gameOverCount_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[16:13]),
        .S({\gameOverCount_reg_n_0_[16] ,\gameOverCount_reg_n_0_[15] ,\gameOverCount_reg_n_0_[14] ,\gameOverCount_reg_n_0_[13] }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[17] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[17]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[17] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[18] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[18]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[18] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[19] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[19]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[19] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[1] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[1]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[20] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[20]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[20] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[20]_i_2 
       (.CI(\gameOverCount_reg[16]_i_2_n_0 ),
        .CO({\gameOverCount_reg[20]_i_2_n_0 ,\gameOverCount_reg[20]_i_2_n_1 ,\gameOverCount_reg[20]_i_2_n_2 ,\gameOverCount_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[20:17]),
        .S({\gameOverCount_reg_n_0_[20] ,\gameOverCount_reg_n_0_[19] ,\gameOverCount_reg_n_0_[18] ,\gameOverCount_reg_n_0_[17] }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[21] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[21]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[21] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[22] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[22]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[22] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[23] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[23]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[23] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[24] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[24]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[24] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[24]_i_2 
       (.CI(\gameOverCount_reg[20]_i_2_n_0 ),
        .CO({\gameOverCount_reg[24]_i_2_n_0 ,\gameOverCount_reg[24]_i_2_n_1 ,\gameOverCount_reg[24]_i_2_n_2 ,\gameOverCount_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[24:21]),
        .S({\gameOverCount_reg_n_0_[24] ,\gameOverCount_reg_n_0_[23] ,\gameOverCount_reg_n_0_[22] ,\gameOverCount_reg_n_0_[21] }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[25] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[25]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[25] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[26] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[26]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[26] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[27] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[27]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[27] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[28] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[28]_i_2_n_0 ),
        .Q(\gameOverCount_reg_n_0_[28] ),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \gameOverCount_reg[28]_i_13 
       (.CI(1'b0),
        .CO({\gameOverCount_reg[28]_i_13_n_0 ,\gameOverCount_reg[28]_i_13_n_1 ,\gameOverCount_reg[28]_i_13_n_2 ,\gameOverCount_reg[28]_i_13_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\gameOverCount[28]_i_21_n_0 ,\gameOverCount[28]_i_22_n_0 ,\gameOverCount[28]_i_23_n_0 }),
        .O(\NLW_gameOverCount_reg[28]_i_13_O_UNCONNECTED [3:0]),
        .S({\gameOverCount[28]_i_24_n_0 ,\gameOverCount[28]_i_25_n_0 ,\gameOverCount[28]_i_26_n_0 ,\gameOverCount[28]_i_27_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[28]_i_3 
       (.CI(\gameOverCount_reg[24]_i_2_n_0 ),
        .CO({\NLW_gameOverCount_reg[28]_i_3_CO_UNCONNECTED [3],\gameOverCount_reg[28]_i_3_n_1 ,\gameOverCount_reg[28]_i_3_n_2 ,\gameOverCount_reg[28]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[28:25]),
        .S({\gameOverCount_reg_n_0_[28] ,\gameOverCount_reg_n_0_[27] ,\gameOverCount_reg_n_0_[26] ,\gameOverCount_reg_n_0_[25] }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \gameOverCount_reg[28]_i_4 
       (.CI(\gameOverCount_reg[28]_i_5_n_0 ),
        .CO({\gameOverCount_reg[28]_i_4_n_0 ,\gameOverCount_reg[28]_i_4_n_1 ,\gameOverCount_reg[28]_i_4_n_2 ,\gameOverCount_reg[28]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({\gameOverCount[28]_i_6_n_0 ,\gameOverCount[28]_i_7_n_0 ,\gameOverCount[28]_i_8_n_0 ,\gameOverCount[28]_i_9_n_0 }),
        .O(\NLW_gameOverCount_reg[28]_i_4_O_UNCONNECTED [3:0]),
        .S({\gameOverCount_reg_n_0_[28] ,\gameOverCount[28]_i_10_n_0 ,\gameOverCount[28]_i_11_n_0 ,\gameOverCount[28]_i_12_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \gameOverCount_reg[28]_i_5 
       (.CI(\gameOverCount_reg[28]_i_13_n_0 ),
        .CO({\gameOverCount_reg[28]_i_5_n_0 ,\gameOverCount_reg[28]_i_5_n_1 ,\gameOverCount_reg[28]_i_5_n_2 ,\gameOverCount_reg[28]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({\gameOverCount[28]_i_14_n_0 ,\gameOverCount[28]_i_15_n_0 ,\gameOverCount[28]_i_16_n_0 ,1'b0}),
        .O(\NLW_gameOverCount_reg[28]_i_5_O_UNCONNECTED [3:0]),
        .S({\gameOverCount[28]_i_17_n_0 ,\gameOverCount[28]_i_18_n_0 ,\gameOverCount[28]_i_19_n_0 ,\gameOverCount[28]_i_20_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[2] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[2]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[3] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[3]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[4] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[4]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[4] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\gameOverCount_reg[4]_i_2_n_0 ,\gameOverCount_reg[4]_i_2_n_1 ,\gameOverCount_reg[4]_i_2_n_2 ,\gameOverCount_reg[4]_i_2_n_3 }),
        .CYINIT(\gameOverCount_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[4:1]),
        .S({\gameOverCount_reg_n_0_[4] ,\gameOverCount_reg_n_0_[3] ,\gameOverCount_reg_n_0_[2] ,\gameOverCount_reg_n_0_[1] }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[5] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[5]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[6] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[6]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[7] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[7]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[8] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[8]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[8] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \gameOverCount_reg[8]_i_2 
       (.CI(\gameOverCount_reg[4]_i_2_n_0 ),
        .CO({\gameOverCount_reg[8]_i_2_n_0 ,\gameOverCount_reg[8]_i_2_n_1 ,\gameOverCount_reg[8]_i_2_n_2 ,\gameOverCount_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(gameOverCount0[8:5]),
        .S({\gameOverCount_reg_n_0_[8] ,\gameOverCount_reg_n_0_[7] ,\gameOverCount_reg_n_0_[6] ,\gameOverCount_reg_n_0_[5] }));
  FDRE #(
    .INIT(1'b0)) 
    \gameOverCount_reg[9] 
       (.C(clk),
        .CE(gameOverCount),
        .D(\gameOverCount[9]_i_1_n_0 ),
        .Q(\gameOverCount_reg_n_0_[9] ),
        .R(rst));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[0]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[0]),
        .O(\hardDropBonusReg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[10]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[10]),
        .O(\hardDropBonusReg[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[11]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[11]),
        .O(\hardDropBonusReg[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[12]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[12]),
        .O(\hardDropBonusReg[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[13]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[13]),
        .O(\hardDropBonusReg[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[14]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[14]),
        .O(\hardDropBonusReg[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAEAAAAAAA)) 
    \hardDropBonusReg[15]_i_1 
       (.I0(lockXReg),
        .I1(\activeRotationReg[1]_i_3_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg[15]_i_3_n_0 ),
        .I4(\stateCodeReg[2]_i_4_n_0 ),
        .I5(\checkModeReg_reg_n_0_[1] ),
        .O(hardDropBonusReg));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[15]_i_2 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[15]),
        .O(\hardDropBonusReg[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \hardDropBonusReg[15]_i_3 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(checkHitReg_reg_n_0),
        .O(\hardDropBonusReg[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0400000000000000)) 
    \hardDropBonusReg[15]_i_4 
       (.I0(\hardDropBonusReg[15]_i_6_n_0 ),
        .I1(\hardDropBonusReg[15]_i_7_n_0 ),
        .I2(\hardDropBonusReg[15]_i_8_n_0 ),
        .I3(\hardDropBonusReg_reg_n_0_[13] ),
        .I4(\hardDropBonusReg_reg_n_0_[10] ),
        .I5(\hardDropBonusReg_reg_n_0_[12] ),
        .O(\hardDropBonusReg[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \hardDropBonusReg[15]_i_6 
       (.I0(\hardDropBonusReg_reg_n_0_[2] ),
        .I1(\hardDropBonusReg_reg_n_0_[3] ),
        .I2(\hardDropBonusReg_reg_n_0_[5] ),
        .I3(\hardDropBonusReg_reg_n_0_[7] ),
        .O(\hardDropBonusReg[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \hardDropBonusReg[15]_i_7 
       (.I0(\hardDropBonusReg_reg_n_0_[4] ),
        .I1(\hardDropBonusReg_reg_n_0_[6] ),
        .I2(\hardDropBonusReg_reg_n_0_[9] ),
        .I3(\hardDropBonusReg_reg_n_0_[11] ),
        .O(\hardDropBonusReg[15]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \hardDropBonusReg[15]_i_8 
       (.I0(\hardDropBonusReg_reg_n_0_[14] ),
        .I1(\hardDropBonusReg_reg_n_0_[15] ),
        .I2(\hardDropBonusReg_reg_n_0_[8] ),
        .I3(\hardDropBonusReg_reg_n_0_[1] ),
        .O(\hardDropBonusReg[15]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[1]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[1]),
        .O(\hardDropBonusReg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[2]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[2]),
        .O(\hardDropBonusReg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[3]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[3]),
        .O(\hardDropBonusReg[3]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \hardDropBonusReg[3]_i_3 
       (.I0(\hardDropBonusReg_reg_n_0_[1] ),
        .O(\hardDropBonusReg[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[4]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[4]),
        .O(\hardDropBonusReg[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[5]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[5]),
        .O(\hardDropBonusReg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[6]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[6]),
        .O(\hardDropBonusReg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[7]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[7]),
        .O(\hardDropBonusReg[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[8]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[8]),
        .O(\hardDropBonusReg[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02020200)) 
    \hardDropBonusReg[9]_i_1 
       (.I0(\checkModeReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\hardDropBonusReg[15]_i_4_n_0 ),
        .I4(hardDropBonusReg0[9]),
        .O(\hardDropBonusReg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[0] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[0]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[10] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[10]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[11] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[11]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[11] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \hardDropBonusReg_reg[11]_i_2 
       (.CI(\hardDropBonusReg_reg[7]_i_2_n_0 ),
        .CO({\hardDropBonusReg_reg[11]_i_2_n_0 ,\hardDropBonusReg_reg[11]_i_2_n_1 ,\hardDropBonusReg_reg[11]_i_2_n_2 ,\hardDropBonusReg_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(hardDropBonusReg0[11:8]),
        .S({\hardDropBonusReg_reg_n_0_[11] ,\hardDropBonusReg_reg_n_0_[10] ,\hardDropBonusReg_reg_n_0_[9] ,\hardDropBonusReg_reg_n_0_[8] }));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[12] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[12]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[12] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[13] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[13]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[14] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[14]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[15] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[15]_i_2_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[15] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \hardDropBonusReg_reg[15]_i_5 
       (.CI(\hardDropBonusReg_reg[11]_i_2_n_0 ),
        .CO({\NLW_hardDropBonusReg_reg[15]_i_5_CO_UNCONNECTED [3],\hardDropBonusReg_reg[15]_i_5_n_1 ,\hardDropBonusReg_reg[15]_i_5_n_2 ,\hardDropBonusReg_reg[15]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(hardDropBonusReg0[15:12]),
        .S({\hardDropBonusReg_reg_n_0_[15] ,\hardDropBonusReg_reg_n_0_[14] ,\hardDropBonusReg_reg_n_0_[13] ,\hardDropBonusReg_reg_n_0_[12] }));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[1] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[1]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[2] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[2]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[3] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[3]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[3] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \hardDropBonusReg_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\hardDropBonusReg_reg[3]_i_2_n_0 ,\hardDropBonusReg_reg[3]_i_2_n_1 ,\hardDropBonusReg_reg[3]_i_2_n_2 ,\hardDropBonusReg_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\hardDropBonusReg_reg_n_0_[1] ,1'b0}),
        .O(hardDropBonusReg0[3:0]),
        .S({\hardDropBonusReg_reg_n_0_[3] ,\hardDropBonusReg_reg_n_0_[2] ,\hardDropBonusReg[3]_i_3_n_0 ,\hardDropBonusReg_reg_n_0_[0] }));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[4] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[4]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[5] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[5]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[6] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[6]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[7] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[7]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[7] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \hardDropBonusReg_reg[7]_i_2 
       (.CI(\hardDropBonusReg_reg[3]_i_2_n_0 ),
        .CO({\hardDropBonusReg_reg[7]_i_2_n_0 ,\hardDropBonusReg_reg[7]_i_2_n_1 ,\hardDropBonusReg_reg[7]_i_2_n_2 ,\hardDropBonusReg_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(hardDropBonusReg0[7:4]),
        .S({\hardDropBonusReg_reg_n_0_[7] ,\hardDropBonusReg_reg_n_0_[6] ,\hardDropBonusReg_reg_n_0_[5] ,\hardDropBonusReg_reg_n_0_[4] }));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[8] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[8]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[8] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropBonusReg_reg[9] 
       (.C(clk),
        .CE(hardDropBonusReg),
        .D(\hardDropBonusReg[9]_i_1_n_0 ),
        .Q(\hardDropBonusReg_reg_n_0_[9] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h444447FF44444400)) 
    hardDropPendingReg_i_1
       (.I0(hardDropPendingReg_i_2_n_0),
        .I1(hard_drop),
        .I2(\hardDropYReg[4]_i_4_n_0 ),
        .I3(hardDropPendingReg_i_3_n_0),
        .I4(hardDropPendingReg_i_4_n_0),
        .I5(hardDropPendingReg_reg_n_0),
        .O(hardDropPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFC03200003)) 
    hardDropPendingReg_i_2
       (.I0(\hardDropYReg[4]_i_4_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[2]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(hardDropPendingReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair294" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    hardDropPendingReg_i_3
       (.I0(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(hardDropPendingReg_i_3_n_0));
  LUT6 #(
    .INIT(64'h02AB02AB022302AB)) 
    hardDropPendingReg_i_4
       (.I0(hard_drop),
        .I1(gamePhaseReg[0]),
        .I2(hardDropPendingReg_i_5_n_0),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I5(gamePhaseReg[1]),
        .O(hardDropPendingReg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT4 #(
    .INIT(16'hFFBC)) 
    hardDropPendingReg_i_5
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(hardDropPendingReg_i_5_n_0));
  FDRE #(
    .INIT(1'b0)) 
    hardDropPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(hardDropPendingReg_i_1_n_0),
        .Q(hardDropPendingReg_reg_n_0),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair289" *) 
  LUT4 #(
    .INIT(16'h0704)) 
    \hardDropYReg[0]_i_1 
       (.I0(\hardDropYReg_reg_n_0_[0] ),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(active_y[0]),
        .O(\hardDropYReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT5 #(
    .INIT(32'h00006F60)) 
    \hardDropYReg[1]_i_1 
       (.I0(\hardDropYReg_reg_n_0_[0] ),
        .I1(\hardDropYReg_reg_n_0_[1] ),
        .I2(gamePhaseReg[1]),
        .I3(active_y[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\hardDropYReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000078FF7800)) 
    \hardDropYReg[2]_i_1 
       (.I0(\hardDropYReg_reg_n_0_[1] ),
        .I1(\hardDropYReg_reg_n_0_[0] ),
        .I2(\hardDropYReg_reg_n_0_[2] ),
        .I3(gamePhaseReg[1]),
        .I4(active_y[2]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\hardDropYReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000078FF7800)) 
    \hardDropYReg[3]_i_1 
       (.I0(\hardDropYReg[3]_i_2_n_0 ),
        .I1(\hardDropYReg_reg_n_0_[2] ),
        .I2(\hardDropYReg_reg_n_0_[3] ),
        .I3(gamePhaseReg[1]),
        .I4(active_y[3]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\hardDropYReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \hardDropYReg[3]_i_2 
       (.I0(\hardDropYReg_reg_n_0_[1] ),
        .I1(\hardDropYReg_reg_n_0_[0] ),
        .O(\hardDropYReg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0080AA0000800000)) 
    \hardDropYReg[4]_i_1 
       (.I0(\checkYReg[4]_i_3_n_0 ),
        .I1(\hardDropYReg[4]_i_3_n_0 ),
        .I2(\hardDropBonusReg[15]_i_3_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(gamePhaseReg[1]),
        .I5(\hardDropYReg[4]_i_4_n_0 ),
        .O(hardDropYReg));
  LUT6 #(
    .INIT(64'h0000000078FF7800)) 
    \hardDropYReg[4]_i_2 
       (.I0(\hardDropYReg_reg_n_0_[0] ),
        .I1(\hardDropYReg[4]_i_5_n_0 ),
        .I2(\hardDropYReg_reg_n_0_[4] ),
        .I3(gamePhaseReg[1]),
        .I4(active_y[4]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\hardDropYReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT4 #(
    .INIT(16'h07FF)) 
    \hardDropYReg[4]_i_3 
       (.I0(\hardDropYReg_reg_n_0_[1] ),
        .I1(\hardDropYReg_reg_n_0_[2] ),
        .I2(\hardDropYReg_reg_n_0_[3] ),
        .I3(\hardDropYReg_reg_n_0_[4] ),
        .O(\hardDropYReg[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h00D0)) 
    \hardDropYReg[4]_i_4 
       (.I0(holdSwapPendingReg_reg_n_0),
        .I1(holdUsedReg_reg_0),
        .I2(hardDropPendingReg_reg_n_0),
        .I3(pauseTogglePendingReg_reg_n_0),
        .O(\hardDropYReg[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \hardDropYReg[4]_i_5 
       (.I0(\hardDropYReg_reg_n_0_[2] ),
        .I1(\hardDropYReg_reg_n_0_[1] ),
        .I2(\hardDropYReg_reg_n_0_[3] ),
        .O(\hardDropYReg[4]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropYReg_reg[0] 
       (.C(clk),
        .CE(hardDropYReg),
        .D(\hardDropYReg[0]_i_1_n_0 ),
        .Q(\hardDropYReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropYReg_reg[1] 
       (.C(clk),
        .CE(hardDropYReg),
        .D(\hardDropYReg[1]_i_1_n_0 ),
        .Q(\hardDropYReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropYReg_reg[2] 
       (.C(clk),
        .CE(hardDropYReg),
        .D(\hardDropYReg[2]_i_1_n_0 ),
        .Q(\hardDropYReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropYReg_reg[3] 
       (.C(clk),
        .CE(hardDropYReg),
        .D(\hardDropYReg[3]_i_1_n_0 ),
        .Q(\hardDropYReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \hardDropYReg_reg[4] 
       (.C(clk),
        .CE(hardDropYReg),
        .D(\hardDropYReg[4]_i_2_n_0 ),
        .Q(\hardDropYReg_reg_n_0_[4] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h00CAFFFF00CA0000)) 
    \heldPieceReg[0]_i_1 
       (.I0(menuChoiceReg_reg_0),
        .I1(active_kind[0]),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(heldPieceReg),
        .I5(\heldPieceReg_reg[0]_0 ),
        .O(\heldPieceReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00CAFFFF00CA0000)) 
    \heldPieceReg[1]_i_1 
       (.I0(menuChoiceReg_reg_0),
        .I1(active_kind[1]),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(heldPieceReg),
        .I5(\heldPieceReg_reg[1]_0 ),
        .O(\heldPieceReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00CAFFFF00CA0000)) 
    \heldPieceReg[2]_i_1 
       (.I0(menuChoiceReg_reg_0),
        .I1(active_kind[2]),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(heldPieceReg),
        .I5(\heldPieceReg_reg[2]_0 ),
        .O(\heldPieceReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h22A2222200800000)) 
    \heldPieceReg[2]_i_2 
       (.I0(consume_piece_i_2_n_0),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(checkHitReg_reg_n_0),
        .I4(\checkModeReg_reg_n_0_[1] ),
        .I5(\activePieceReg[2]_i_3_n_0 ),
        .O(heldPieceReg));
  FDRE #(
    .INIT(1'b0)) 
    \heldPieceReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\heldPieceReg[0]_i_1_n_0 ),
        .Q(\heldPieceReg_reg[0]_0 ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \heldPieceReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\heldPieceReg[1]_i_1_n_0 ),
        .Q(\heldPieceReg_reg[1]_0 ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \heldPieceReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\heldPieceReg[2]_i_1_n_0 ),
        .Q(\heldPieceReg_reg[2]_0 ),
        .R(rst));
  LUT2 #(
    .INIT(4'h8)) 
    \highScoreReg[15]_i_1 
       (.I0(\highScoreReg_reg[15]_i_2_n_0 ),
        .I1(\lastScoreReg[15]_i_1_n_0 ),
        .O(\highScoreReg[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_10 
       (.I0(high_score_out[11]),
        .I1(score_out[11]),
        .I2(high_score_out[10]),
        .I3(score_out[10]),
        .O(\highScoreReg[15]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_11 
       (.I0(high_score_out[9]),
        .I1(score_out[9]),
        .I2(high_score_out[8]),
        .I3(score_out[8]),
        .O(\highScoreReg[15]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_12 
       (.I0(score_out[7]),
        .I1(high_score_out[7]),
        .I2(score_out[6]),
        .I3(high_score_out[6]),
        .O(\highScoreReg[15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_13 
       (.I0(score_out[5]),
        .I1(high_score_out[5]),
        .I2(score_out[4]),
        .I3(high_score_out[4]),
        .O(\highScoreReg[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_14 
       (.I0(score_out[3]),
        .I1(high_score_out[3]),
        .I2(score_out[2]),
        .I3(high_score_out[2]),
        .O(\highScoreReg[15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_15 
       (.I0(score_out[1]),
        .I1(high_score_out[1]),
        .I2(score_out[0]),
        .I3(high_score_out[0]),
        .O(\highScoreReg[15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_16 
       (.I0(high_score_out[7]),
        .I1(score_out[7]),
        .I2(high_score_out[6]),
        .I3(score_out[6]),
        .O(\highScoreReg[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_17 
       (.I0(high_score_out[5]),
        .I1(score_out[5]),
        .I2(high_score_out[4]),
        .I3(score_out[4]),
        .O(\highScoreReg[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_18 
       (.I0(high_score_out[3]),
        .I1(score_out[3]),
        .I2(high_score_out[2]),
        .I3(score_out[2]),
        .O(\highScoreReg[15]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_19 
       (.I0(high_score_out[1]),
        .I1(score_out[1]),
        .I2(high_score_out[0]),
        .I3(score_out[0]),
        .O(\highScoreReg[15]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_4 
       (.I0(score_out[15]),
        .I1(high_score_out[15]),
        .I2(score_out[14]),
        .I3(high_score_out[14]),
        .O(\highScoreReg[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_5 
       (.I0(score_out[13]),
        .I1(high_score_out[13]),
        .I2(score_out[12]),
        .I3(high_score_out[12]),
        .O(\highScoreReg[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_6 
       (.I0(score_out[11]),
        .I1(high_score_out[11]),
        .I2(score_out[10]),
        .I3(high_score_out[10]),
        .O(\highScoreReg[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \highScoreReg[15]_i_7 
       (.I0(score_out[9]),
        .I1(high_score_out[9]),
        .I2(score_out[8]),
        .I3(high_score_out[8]),
        .O(\highScoreReg[15]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_8 
       (.I0(high_score_out[15]),
        .I1(score_out[15]),
        .I2(high_score_out[14]),
        .I3(score_out[14]),
        .O(\highScoreReg[15]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \highScoreReg[15]_i_9 
       (.I0(high_score_out[13]),
        .I1(score_out[13]),
        .I2(high_score_out[12]),
        .I3(score_out[12]),
        .O(\highScoreReg[15]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[0] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[0]),
        .Q(high_score_out[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[10] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[10]),
        .Q(high_score_out[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[11] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[11]),
        .Q(high_score_out[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[12] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[12]),
        .Q(high_score_out[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[13] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[13]),
        .Q(high_score_out[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[14] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[14]),
        .Q(high_score_out[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[15] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[15]),
        .Q(high_score_out[15]),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \highScoreReg_reg[15]_i_2 
       (.CI(\highScoreReg_reg[15]_i_3_n_0 ),
        .CO({\highScoreReg_reg[15]_i_2_n_0 ,\highScoreReg_reg[15]_i_2_n_1 ,\highScoreReg_reg[15]_i_2_n_2 ,\highScoreReg_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\highScoreReg[15]_i_4_n_0 ,\highScoreReg[15]_i_5_n_0 ,\highScoreReg[15]_i_6_n_0 ,\highScoreReg[15]_i_7_n_0 }),
        .O(\NLW_highScoreReg_reg[15]_i_2_O_UNCONNECTED [3:0]),
        .S({\highScoreReg[15]_i_8_n_0 ,\highScoreReg[15]_i_9_n_0 ,\highScoreReg[15]_i_10_n_0 ,\highScoreReg[15]_i_11_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \highScoreReg_reg[15]_i_3 
       (.CI(1'b0),
        .CO({\highScoreReg_reg[15]_i_3_n_0 ,\highScoreReg_reg[15]_i_3_n_1 ,\highScoreReg_reg[15]_i_3_n_2 ,\highScoreReg_reg[15]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({\highScoreReg[15]_i_12_n_0 ,\highScoreReg[15]_i_13_n_0 ,\highScoreReg[15]_i_14_n_0 ,\highScoreReg[15]_i_15_n_0 }),
        .O(\NLW_highScoreReg_reg[15]_i_3_O_UNCONNECTED [3:0]),
        .S({\highScoreReg[15]_i_16_n_0 ,\highScoreReg[15]_i_17_n_0 ,\highScoreReg[15]_i_18_n_0 ,\highScoreReg[15]_i_19_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[1] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[1]),
        .Q(high_score_out[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[2] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[2]),
        .Q(high_score_out[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[3] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[3]),
        .Q(high_score_out[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[4] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[4]),
        .Q(high_score_out[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[5] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[5]),
        .Q(high_score_out[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[6] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[6]),
        .Q(high_score_out[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[7] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[7]),
        .Q(high_score_out[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[8] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[8]),
        .Q(high_score_out[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \highScoreReg_reg[9] 
       (.C(clk),
        .CE(\highScoreReg[15]_i_1_n_0 ),
        .D(score_out[9]),
        .Q(high_score_out[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h5050507F50505040)) 
    holdSwapPendingReg_i_1
       (.I0(holdSwapPendingReg_i_2_n_0),
        .I1(holdSwapPendingReg_i_3_n_0),
        .I2(hold_swap),
        .I3(holdSwapPendingReg_i_4_n_0),
        .I4(holdSwapPendingReg_i_5_n_0),
        .I5(holdSwapPendingReg_reg_n_0),
        .O(holdSwapPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFEFFFE00000029)) 
    holdSwapPendingReg_i_2
       (.I0(gamePhaseReg[2]),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(holdSwapPendingReg_i_6_n_0),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(holdSwapPendingReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h00011001)) 
    holdSwapPendingReg_i_3
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(holdSwapPendingReg_i_3_n_0));
  LUT6 #(
    .INIT(64'h00FF00D000FF0000)) 
    holdSwapPendingReg_i_4
       (.I0(pauseTogglePendingReg_reg_n_0),
        .I1(holdUsedReg_reg_0),
        .I2(holdSwapPendingReg_reg_n_0),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(hold_swap),
        .I5(tickGamePendingReg_i_5_n_0),
        .O(holdSwapPendingReg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'h00001001)) 
    holdSwapPendingReg_i_5
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(holdSwapPendingReg_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT4 #(
    .INIT(16'h0A8A)) 
    holdSwapPendingReg_i_6
       (.I0(gamePhaseReg[0]),
        .I1(pauseTogglePendingReg_reg_n_0),
        .I2(holdSwapPendingReg_reg_n_0),
        .I3(holdUsedReg_reg_0),
        .O(holdSwapPendingReg_i_6_n_0));
  FDRE #(
    .INIT(1'b0)) 
    holdSwapPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(holdSwapPendingReg_i_1_n_0),
        .Q(holdSwapPendingReg_reg_n_0),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair288" *) 
  LUT4 #(
    .INIT(16'h00BA)) 
    holdUsedReg_i_1
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .I2(menuChoiceReg_reg_0),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(holdUsedReg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    holdUsedReg_reg
       (.C(clk),
        .CE(activePieceReg),
        .D(holdUsedReg_i_1_n_0),
        .Q(holdUsedReg_reg_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \lastScoreReg[15]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[2]),
        .I2(\stateCodeReg[2]_i_3_n_0 ),
        .I3(rst),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I5(\lastScoreReg[15]_i_2_n_0 ),
        .O(\lastScoreReg[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair287" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \lastScoreReg[15]_i_2 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[3]),
        .O(\lastScoreReg[15]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[0] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[0]),
        .Q(last_score_out[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[10] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[10]),
        .Q(last_score_out[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[11] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[11]),
        .Q(last_score_out[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[12] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[12]),
        .Q(last_score_out[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[13] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[13]),
        .Q(last_score_out[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[14] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[14]),
        .Q(last_score_out[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[15] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[15]),
        .Q(last_score_out[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[1] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[1]),
        .Q(last_score_out[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[2] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[2]),
        .Q(last_score_out[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[3] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[3]),
        .Q(last_score_out[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[4] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[4]),
        .Q(last_score_out[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[5] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[5]),
        .Q(last_score_out[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[6] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[6]),
        .Q(last_score_out[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[7] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[7]),
        .Q(last_score_out[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[8] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[8]),
        .Q(last_score_out[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lastScoreReg_reg[9] 
       (.C(clk),
        .CE(\lastScoreReg[15]_i_1_n_0 ),
        .D(score_out[9]),
        .Q(last_score_out[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hEAFFAAFFAAAAAAAA)) 
    \levelReg[0]_i_1 
       (.I0(\levelReg[3]_i_5_n_0 ),
        .I1(level_out[3]),
        .I2(level_out[1]),
        .I3(level_out[0]),
        .I4(level_out[2]),
        .I5(\levelReg[3]_i_6_n_0 ),
        .O(\levelReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEAFFFFAAAAAAAAAA)) 
    \levelReg[1]_i_1 
       (.I0(\levelReg[3]_i_5_n_0 ),
        .I1(level_out[3]),
        .I2(level_out[2]),
        .I3(level_out[1]),
        .I4(level_out[0]),
        .I5(\levelReg[3]_i_6_n_0 ),
        .O(\levelReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFEAAAAABFEAAAAA)) 
    \levelReg[2]_i_1 
       (.I0(\levelReg[3]_i_5_n_0 ),
        .I1(level_out[0]),
        .I2(level_out[1]),
        .I3(level_out[2]),
        .I4(\levelReg[3]_i_6_n_0 ),
        .I5(level_out[3]),
        .O(\levelReg[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA2AA)) 
    \levelReg[3]_i_1 
       (.I0(linesReg),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(\levelReg[3]_i_3_n_0 ),
        .I3(\levelReg[3]_i_4_n_0 ),
        .O(levelReg));
  LUT6 #(
    .INIT(64'hFEEEEEEEAAAAAAAA)) 
    \levelReg[3]_i_2 
       (.I0(\levelReg[3]_i_5_n_0 ),
        .I1(level_out[3]),
        .I2(level_out[2]),
        .I3(level_out[0]),
        .I4(level_out[1]),
        .I5(\levelReg[3]_i_6_n_0 ),
        .O(\levelReg[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \levelReg[3]_i_3 
       (.I0(level_out[2]),
        .I1(level_out[0]),
        .I2(level_out[1]),
        .I3(level_out[3]),
        .O(\levelReg[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT5 #(
    .INIT(32'hBCC0022B)) 
    \levelReg[3]_i_4 
       (.I0(\linesToNextReg[3]_i_3_n_0 ),
        .I1(\levelReg[3]_i_7_n_0 ),
        .I2(\clearedRowsReg_reg_n_0_[3] ),
        .I3(\linesToNextReg_reg_n_0_[3] ),
        .I4(\clearedRowsReg_reg_n_0_[4] ),
        .O(\levelReg[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair314" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \levelReg[3]_i_5 
       (.I0(menuChoiceReg_reg_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[1]),
        .O(\levelReg[3]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair289" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \levelReg[3]_i_6 
       (.I0(gamePhaseReg[1]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\levelReg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFEEAEAEAA8808080)) 
    \levelReg[3]_i_7 
       (.I0(\linesToNextReg_reg_n_0_[2] ),
        .I1(\linesToNextReg_reg_n_0_[1] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\linesToNextReg_reg_n_0_[0] ),
        .I4(\clearedRowsReg_reg_n_0_[0] ),
        .I5(\clearedRowsReg_reg_n_0_[2] ),
        .O(\levelReg[3]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \levelReg_reg[0] 
       (.C(clk),
        .CE(levelReg),
        .D(\levelReg[0]_i_1_n_0 ),
        .Q(level_out[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelReg_reg[1] 
       (.C(clk),
        .CE(levelReg),
        .D(\levelReg[1]_i_1_n_0 ),
        .Q(level_out[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelReg_reg[2] 
       (.C(clk),
        .CE(levelReg),
        .D(\levelReg[2]_i_1_n_0 ),
        .Q(level_out[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \levelReg_reg[3] 
       (.C(clk),
        .CE(levelReg),
        .D(\levelReg[3]_i_2_n_0 ),
        .Q(level_out[3]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair305" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[0]_i_1 
       (.I0(\linesReg_reg[3]_i_2_n_7 ),
        .I1(\linesReg_reg[9]_i_4_n_1 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair305" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[1]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[3]_i_2_n_6 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair304" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[2]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[3]_i_2_n_5 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair304" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[3]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[3]_i_2_n_4 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \linesReg[3]_i_3 
       (.I0(lines_out[3]),
        .I1(\clearedRowsReg_reg_n_0_[3] ),
        .O(\linesReg[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \linesReg[3]_i_4 
       (.I0(lines_out[2]),
        .I1(\clearedRowsReg_reg_n_0_[2] ),
        .O(\linesReg[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \linesReg[3]_i_5 
       (.I0(lines_out[1]),
        .I1(\clearedRowsReg_reg_n_0_[1] ),
        .O(\linesReg[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \linesReg[3]_i_6 
       (.I0(lines_out[0]),
        .I1(\clearedRowsReg_reg_n_0_[0] ),
        .O(\linesReg[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair303" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[4]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[7]_i_2_n_7 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair303" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[5]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[7]_i_2_n_6 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair302" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[6]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[7]_i_2_n_5 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair302" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[7]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[7]_i_2_n_4 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \linesReg[7]_i_3 
       (.I0(lines_out[4]),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .O(\linesReg[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair301" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[8]_i_1 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[9]_i_4_n_7 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0300000000000002)) 
    \linesReg[9]_i_1 
       (.I0(\linesReg[9]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(gamePhaseReg[2]),
        .O(linesReg));
  (* SOFT_HLUTNM = "soft_lutpair301" *) 
  LUT4 #(
    .INIT(16'hEFE0)) 
    \linesReg[9]_i_2 
       (.I0(\linesReg_reg[9]_i_4_n_1 ),
        .I1(\linesReg_reg[9]_i_4_n_6 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \linesReg[9]_i_3 
       (.I0(menuSelectPendingReg_reg_n_0),
        .I1(menuRightPendingReg_reg_n_0),
        .I2(menuLeftPendingReg_reg_n_0),
        .I3(menuChoiceReg_reg_0),
        .O(\linesReg[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[0] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[0]_i_1_n_0 ),
        .Q(lines_out[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[1] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[1]_i_1_n_0 ),
        .Q(lines_out[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[2] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[2]_i_1_n_0 ),
        .Q(lines_out[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[3] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[3]_i_1_n_0 ),
        .Q(lines_out[3]),
        .R(rst));
  CARRY4 \linesReg_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\linesReg_reg[3]_i_2_n_0 ,\linesReg_reg[3]_i_2_n_1 ,\linesReg_reg[3]_i_2_n_2 ,\linesReg_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(lines_out[3:0]),
        .O({\linesReg_reg[3]_i_2_n_4 ,\linesReg_reg[3]_i_2_n_5 ,\linesReg_reg[3]_i_2_n_6 ,\linesReg_reg[3]_i_2_n_7 }),
        .S({\linesReg[3]_i_3_n_0 ,\linesReg[3]_i_4_n_0 ,\linesReg[3]_i_5_n_0 ,\linesReg[3]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[4] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[4]_i_1_n_0 ),
        .Q(lines_out[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[5] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[5]_i_1_n_0 ),
        .Q(lines_out[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[6] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[6]_i_1_n_0 ),
        .Q(lines_out[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[7] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[7]_i_1_n_0 ),
        .Q(lines_out[7]),
        .R(rst));
  CARRY4 \linesReg_reg[7]_i_2 
       (.CI(\linesReg_reg[3]_i_2_n_0 ),
        .CO({\linesReg_reg[7]_i_2_n_0 ,\linesReg_reg[7]_i_2_n_1 ,\linesReg_reg[7]_i_2_n_2 ,\linesReg_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,lines_out[4]}),
        .O({\linesReg_reg[7]_i_2_n_4 ,\linesReg_reg[7]_i_2_n_5 ,\linesReg_reg[7]_i_2_n_6 ,\linesReg_reg[7]_i_2_n_7 }),
        .S({lines_out[7:5],\linesReg[7]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[8] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[8]_i_1_n_0 ),
        .Q(lines_out[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesReg_reg[9] 
       (.C(clk),
        .CE(linesReg),
        .D(\linesReg[9]_i_2_n_0 ),
        .Q(lines_out[9]),
        .R(rst));
  CARRY4 \linesReg_reg[9]_i_4 
       (.CI(\linesReg_reg[7]_i_2_n_0 ),
        .CO({\NLW_linesReg_reg[9]_i_4_CO_UNCONNECTED [3],\linesReg_reg[9]_i_4_n_1 ,\NLW_linesReg_reg[9]_i_4_CO_UNCONNECTED [1],\linesReg_reg[9]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_linesReg_reg[9]_i_4_O_UNCONNECTED [3:2],\linesReg_reg[9]_i_4_n_6 ,\linesReg_reg[9]_i_4_n_7 }),
        .S({1'b0,1'b1,lines_out[9:8]}));
  LUT6 #(
    .INIT(64'hBEFFBEBEAAAAAAAA)) 
    \linesToNextReg[0]_i_1 
       (.I0(\levelReg[3]_i_5_n_0 ),
        .I1(\linesToNextReg_reg_n_0_[0] ),
        .I2(\clearedRowsReg_reg_n_0_[0] ),
        .I3(\levelReg[3]_i_4_n_0 ),
        .I4(\levelReg[3]_i_3_n_0 ),
        .I5(\levelReg[3]_i_6_n_0 ),
        .O(linesToNextReg[0]));
  LUT5 #(
    .INIT(32'hF003AAAA)) 
    \linesToNextReg[1]_i_1 
       (.I0(menuChoiceReg_reg_0),
        .I1(\levelReg[3]_i_3_n_0 ),
        .I2(\levelReg[3]_i_4_n_0 ),
        .I3(\linesToNextReg[1]_i_2_n_0 ),
        .I4(gamePhaseReg[1]),
        .O(linesToNextReg[1]));
  (* SOFT_HLUTNM = "soft_lutpair298" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \linesToNextReg[1]_i_2 
       (.I0(\linesToNextReg_reg_n_0_[0] ),
        .I1(\clearedRowsReg_reg_n_0_[0] ),
        .I2(\linesToNextReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[1] ),
        .O(\linesToNextReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair324" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \linesToNextReg[2]_i_1 
       (.I0(gamePhaseReg[1]),
        .I1(menuChoiceReg_reg_0),
        .I2(\linesToNextReg[2]_i_2_n_0 ),
        .O(linesToNextReg[2]));
  LUT6 #(
    .INIT(64'h0010F0E0001000E0)) 
    \linesToNextReg[2]_i_2 
       (.I0(\linesToNextReg[1]_i_2_n_0 ),
        .I1(\levelReg[3]_i_4_n_0 ),
        .I2(\levelReg[3]_i_6_n_0 ),
        .I3(\levelReg[3]_i_3_n_0 ),
        .I4(\linesToNextReg[2]_i_3_n_0 ),
        .I5(\linesToNextReg[3]_i_2_n_0 ),
        .O(\linesToNextReg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1777E888E8881777)) 
    \linesToNextReg[2]_i_3 
       (.I0(\linesToNextReg_reg_n_0_[1] ),
        .I1(\clearedRowsReg_reg_n_0_[1] ),
        .I2(\linesToNextReg_reg_n_0_[0] ),
        .I3(\clearedRowsReg_reg_n_0_[0] ),
        .I4(\linesToNextReg_reg_n_0_[2] ),
        .I5(\clearedRowsReg_reg_n_0_[2] ),
        .O(\linesToNextReg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABABABABABAAA)) 
    \linesToNextReg[3]_i_1 
       (.I0(\levelReg[3]_i_5_n_0 ),
        .I1(\linesToNextReg[3]_i_2_n_0 ),
        .I2(\levelReg[3]_i_6_n_0 ),
        .I3(\levelReg[3]_i_3_n_0 ),
        .I4(\linesToNextReg[3]_i_3_n_0 ),
        .I5(\linesToNextReg[3]_i_4_n_0 ),
        .O(linesToNextReg[3]));
  LUT6 #(
    .INIT(64'h17E8E80000000017)) 
    \linesToNextReg[3]_i_2 
       (.I0(\linesToNextReg_reg_n_0_[2] ),
        .I1(\linesToNextReg[3]_i_5_n_0 ),
        .I2(\clearedRowsReg_reg_n_0_[2] ),
        .I3(\clearedRowsReg_reg_n_0_[3] ),
        .I4(\linesToNextReg_reg_n_0_[3] ),
        .I5(\clearedRowsReg_reg_n_0_[4] ),
        .O(\linesToNextReg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0660600960096009)) 
    \linesToNextReg[3]_i_3 
       (.I0(\clearedRowsReg_reg_n_0_[2] ),
        .I1(\linesToNextReg_reg_n_0_[2] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\linesToNextReg_reg_n_0_[1] ),
        .I4(\clearedRowsReg_reg_n_0_[0] ),
        .I5(\linesToNextReg_reg_n_0_[0] ),
        .O(\linesToNextReg[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h17E8E817)) 
    \linesToNextReg[3]_i_4 
       (.I0(\clearedRowsReg_reg_n_0_[2] ),
        .I1(\linesToNextReg[3]_i_5_n_0 ),
        .I2(\linesToNextReg_reg_n_0_[2] ),
        .I3(\linesToNextReg_reg_n_0_[3] ),
        .I4(\clearedRowsReg_reg_n_0_[3] ),
        .O(\linesToNextReg[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair298" *) 
  LUT4 #(
    .INIT(16'hF880)) 
    \linesToNextReg[3]_i_5 
       (.I0(\clearedRowsReg_reg_n_0_[0] ),
        .I1(\linesToNextReg_reg_n_0_[0] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\linesToNextReg_reg_n_0_[1] ),
        .O(\linesToNextReg[3]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \linesToNextReg_reg[0] 
       (.C(clk),
        .CE(linesReg),
        .D(linesToNextReg[0]),
        .Q(\linesToNextReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesToNextReg_reg[1] 
       (.C(clk),
        .CE(linesReg),
        .D(linesToNextReg[1]),
        .Q(\linesToNextReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesToNextReg_reg[2] 
       (.C(clk),
        .CE(linesReg),
        .D(linesToNextReg[2]),
        .Q(\linesToNextReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \linesToNextReg_reg[3] 
       (.C(clk),
        .CE(linesReg),
        .D(linesToNextReg[3]),
        .Q(\linesToNextReg_reg_n_0_[3] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair311" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \lockBitReg[0]_i_1 
       (.I0(lockFilledReg_i_2_n_0),
        .I1(\lockXReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[0] ),
        .O(\lockBitReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair340" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[1]_i_1 
       (.I0(occ_index[1]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair340" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[2]_i_1 
       (.I0(occ_index[2]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair341" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[3]_i_1 
       (.I0(occ_index[3]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair341" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[4]_i_1 
       (.I0(occ_index[4]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h556A6AAAAAAAAAAA)) 
    \lockBitReg[4]_i_10 
       (.I0(\lockYReg_reg_n_0_[3] ),
        .I1(\lockYReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockYReg_reg_n_0_[1] ),
        .I5(\lockYReg_reg_n_0_[2] ),
        .O(\lockBitReg[4]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \lockBitReg[4]_i_11 
       (.I0(\lockYReg_reg_n_0_[0] ),
        .I1(\lockIndexReg_reg_n_0_[2] ),
        .O(\lockBitReg[4]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAA959555556A6AAA)) 
    \lockBitReg[4]_i_12 
       (.I0(\lockYReg_reg_n_0_[2] ),
        .I1(\lockYReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockYReg_reg_n_0_[1] ),
        .I5(\lockBitReg[4]_i_9_n_0 ),
        .O(\lockBitReg[4]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h69999666)) 
    \lockBitReg[4]_i_13 
       (.I0(\lockIndexReg_reg_n_0_[3] ),
        .I1(\lockYReg_reg_n_0_[1] ),
        .I2(\lockYReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[2] ),
        .I4(\lockBitReg[4]_i_10_n_0 ),
        .O(\lockBitReg[4]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h69565696)) 
    \lockBitReg[4]_i_14 
       (.I0(\lockYReg_reg_n_0_[2] ),
        .I1(\lockYReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockYReg_reg_n_0_[1] ),
        .O(\lockBitReg[4]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \lockBitReg[4]_i_15 
       (.I0(\lockIndexReg_reg_n_0_[2] ),
        .I1(\lockYReg_reg_n_0_[0] ),
        .I2(\lockYReg_reg_n_0_[1] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .O(\lockBitReg[4]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h556A6AAAAAAAAAAA)) 
    \lockBitReg[4]_i_16 
       (.I0(\lockXReg_reg_n_0_[3] ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .I2(\lockXReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[1] ),
        .I4(\lockXReg_reg_n_0_[1] ),
        .I5(\lockXReg_reg_n_0_[2] ),
        .O(C__0[3]));
  LUT6 #(
    .INIT(64'hAA80800000000000)) 
    \lockBitReg[4]_i_17 
       (.I0(\lockYReg_reg_n_0_[3] ),
        .I1(\lockYReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockYReg_reg_n_0_[1] ),
        .I5(\lockYReg_reg_n_0_[2] ),
        .O(\lockBitReg[4]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \lockBitReg[4]_i_4 
       (.I0(\lockXReg_reg_n_0_[0] ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .I2(\lockXReg_reg_n_0_[1] ),
        .I3(\lockIndexReg_reg_n_0_[1] ),
        .O(C__0[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \lockBitReg[4]_i_5 
       (.I0(\lockBitReg_reg[4]_i_3_n_5 ),
        .I1(lockFilledReg_i_8_n_0),
        .I2(\lockXReg_reg_n_0_[4] ),
        .O(\lockBitReg[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \lockBitReg[4]_i_6 
       (.I0(\lockBitReg_reg[4]_i_3_n_6 ),
        .I1(C__0[3]),
        .O(\lockBitReg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAA959555556A6AAA)) 
    \lockBitReg[4]_i_7 
       (.I0(\lockBitReg_reg[4]_i_3_n_7 ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .I2(\lockXReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[1] ),
        .I4(\lockXReg_reg_n_0_[1] ),
        .I5(\lockXReg_reg_n_0_[2] ),
        .O(\lockBitReg[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    \lockBitReg[4]_i_8 
       (.I0(\lockIndexReg_reg_n_0_[2] ),
        .I1(\lockYReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[1] ),
        .I3(\lockXReg_reg_n_0_[1] ),
        .I4(\lockIndexReg_reg_n_0_[0] ),
        .I5(\lockXReg_reg_n_0_[0] ),
        .O(\lockBitReg[4]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \lockBitReg[4]_i_9 
       (.I0(\lockYReg_reg_n_0_[4] ),
        .I1(\lockBitReg[4]_i_17_n_0 ),
        .O(\lockBitReg[4]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair342" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[5]_i_1 
       (.I0(occ_index[5]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair342" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[6]_i_1 
       (.I0(occ_index[6]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[7]_i_1 
       (.I0(occ_index[7]),
        .I1(lockFilledReg_i_2_n_0),
        .O(\lockBitReg[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \lockBitReg[7]_i_10 
       (.I0(\lockYReg_reg_n_0_[4] ),
        .I1(\lockBitReg[4]_i_17_n_0 ),
        .O(\lockBitReg[7]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \lockBitReg[7]_i_11 
       (.I0(\lockBitReg[4]_i_17_n_0 ),
        .I1(\lockYReg_reg_n_0_[4] ),
        .I2(\lockBitReg[4]_i_10_n_0 ),
        .O(\lockBitReg[7]_i_11_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \lockBitReg[7]_i_3 
       (.I0(C__0[5]),
        .O(\lockBitReg[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \lockBitReg[7]_i_4 
       (.I0(\lockXReg_reg_n_0_[4] ),
        .I1(lockFilledReg_i_8_n_0),
        .O(\lockBitReg[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \lockBitReg[7]_i_5 
       (.I0(\lockBitReg_reg[7]_i_8_n_7 ),
        .I1(\lockBitReg_reg[7]_i_8_n_6 ),
        .O(\lockBitReg[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \lockBitReg[7]_i_6 
       (.I0(C__0[5]),
        .I1(\lockBitReg_reg[7]_i_8_n_7 ),
        .O(\lockBitReg[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \lockBitReg[7]_i_7 
       (.I0(C__0[5]),
        .I1(\lockBitReg_reg[4]_i_3_n_4 ),
        .O(\lockBitReg[7]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \lockBitReg[7]_i_9 
       (.I0(\lockYReg_reg_n_0_[4] ),
        .I1(\lockBitReg[4]_i_17_n_0 ),
        .O(\lockBitReg[7]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[0] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[0]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[1] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[1]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[2] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[2]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[3] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[3]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[4] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[4]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[4] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \lockBitReg_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\lockBitReg_reg[4]_i_2_n_0 ,\lockBitReg_reg[4]_i_2_n_1 ,\lockBitReg_reg[4]_i_2_n_2 ,\lockBitReg_reg[4]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\lockBitReg_reg[4]_i_3_n_5 ,\lockBitReg_reg[4]_i_3_n_6 ,\lockBitReg_reg[4]_i_3_n_7 ,C__0[1]}),
        .O(occ_index[4:1]),
        .S({\lockBitReg[4]_i_5_n_0 ,\lockBitReg[4]_i_6_n_0 ,\lockBitReg[4]_i_7_n_0 ,\lockBitReg[4]_i_8_n_0 }));
  CARRY4 \lockBitReg_reg[4]_i_3 
       (.CI(1'b0),
        .CO({\lockBitReg_reg[4]_i_3_n_0 ,\lockBitReg_reg[4]_i_3_n_1 ,\lockBitReg_reg[4]_i_3_n_2 ,\lockBitReg_reg[4]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({\lockBitReg[4]_i_9_n_0 ,\lockBitReg[4]_i_10_n_0 ,\lockBitReg[4]_i_11_n_0 ,1'b0}),
        .O({\lockBitReg_reg[4]_i_3_n_4 ,\lockBitReg_reg[4]_i_3_n_5 ,\lockBitReg_reg[4]_i_3_n_6 ,\lockBitReg_reg[4]_i_3_n_7 }),
        .S({\lockBitReg[4]_i_12_n_0 ,\lockBitReg[4]_i_13_n_0 ,\lockBitReg[4]_i_14_n_0 ,\lockBitReg[4]_i_15_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[5] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[5]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[6] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[6]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBitReg_reg[7] 
       (.C(clk),
        .CE(lockBitReg),
        .D(\lockBitReg[7]_i_1_n_0 ),
        .Q(\lockBitReg_reg_n_0_[7] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \lockBitReg_reg[7]_i_2 
       (.CI(\lockBitReg_reg[4]_i_2_n_0 ),
        .CO({\NLW_lockBitReg_reg[7]_i_2_CO_UNCONNECTED [3:2],\lockBitReg_reg[7]_i_2_n_2 ,\lockBitReg_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\lockBitReg[7]_i_3_n_0 ,\lockBitReg[7]_i_4_n_0 }),
        .O({\NLW_lockBitReg_reg[7]_i_2_O_UNCONNECTED [3],occ_index[7:5]}),
        .S({1'b0,\lockBitReg[7]_i_5_n_0 ,\lockBitReg[7]_i_6_n_0 ,\lockBitReg[7]_i_7_n_0 }));
  CARRY4 \lockBitReg_reg[7]_i_8 
       (.CI(\lockBitReg_reg[4]_i_3_n_0 ),
        .CO({\NLW_lockBitReg_reg[7]_i_8_CO_UNCONNECTED [3:1],\lockBitReg_reg[7]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\lockBitReg[7]_i_9_n_0 }),
        .O({\NLW_lockBitReg_reg[7]_i_8_O_UNCONNECTED [3:2],\lockBitReg_reg[7]_i_8_n_6 ,\lockBitReg_reg[7]_i_8_n_7 }),
        .S({1'b0,1'b0,\lockBitReg[7]_i_10_n_0 ,\lockBitReg[7]_i_11_n_0 }));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[0]_i_1 
       (.I0(\lockBoardReg[0]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[0]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[0]),
        .O(\lockBoardReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[0]_i_2 
       (.I0(board_out[0]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[0]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[100]_i_1 
       (.I0(\lockBoardReg[100]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[100]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[100]),
        .O(\lockBoardReg[100]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair227" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[100]_i_2 
       (.I0(board_out[100]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[100]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[100]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[100]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[101]_i_1 
       (.I0(\lockBoardReg[101]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[101]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[101]),
        .O(\lockBoardReg[101]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair227" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[101]_i_2 
       (.I0(board_out[101]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[101]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[101]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[101]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[102]_i_1 
       (.I0(\lockBoardReg[102]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[102]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[102]),
        .O(\lockBoardReg[102]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair228" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[102]_i_2 
       (.I0(board_out[102]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[102]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[102]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[102]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[103]_i_1 
       (.I0(\lockBoardReg[103]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[103]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[103]),
        .O(\lockBoardReg[103]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair228" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[103]_i_2 
       (.I0(board_out[103]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[103]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[103]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[103]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[104]_i_1 
       (.I0(\lockBoardReg[104]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[104]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[104]),
        .O(\lockBoardReg[104]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair229" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[104]_i_2 
       (.I0(board_out[104]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[104]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[104]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[104]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[105]_i_1 
       (.I0(\lockBoardReg[105]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[105]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[105]),
        .O(\lockBoardReg[105]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair229" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[105]_i_2 
       (.I0(board_out[105]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[105]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[105]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[105]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[106]_i_1 
       (.I0(\lockBoardReg[106]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[106]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[106]),
        .O(\lockBoardReg[106]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair230" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[106]_i_2 
       (.I0(board_out[106]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[106]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[106]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[106]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[107]_i_1 
       (.I0(\lockBoardReg[107]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[107]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[107]),
        .O(\lockBoardReg[107]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair230" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[107]_i_2 
       (.I0(board_out[107]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[107]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[107]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[107]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[108]_i_1 
       (.I0(\lockBoardReg[108]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[108]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[108]),
        .O(\lockBoardReg[108]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair231" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[108]_i_2 
       (.I0(board_out[108]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[108]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[108]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[108]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[109]_i_1 
       (.I0(\lockBoardReg[109]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[109]_i_3_n_0 ),
        .I3(\lockBoardReg[109]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[109]),
        .O(\lockBoardReg[109]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair231" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[109]_i_2 
       (.I0(board_out[109]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[109]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFBFF)) 
    \lockBoardReg[109]_i_3 
       (.I0(\lockBoardReg[109]_i_5_n_0 ),
        .I1(checkHitReg_i_5_n_0),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[4] ),
        .O(\lockBoardReg[109]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[109]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[109]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \lockBoardReg[109]_i_5 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .O(\lockBoardReg[109]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[10]_i_1 
       (.I0(\lockBoardReg[10]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[10]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[10]),
        .O(\lockBoardReg[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[10]_i_2 
       (.I0(board_out[10]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[10]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[110]_i_1 
       (.I0(\lockBoardReg[110]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[110]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[110]),
        .O(\lockBoardReg[110]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair232" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[110]_i_2 
       (.I0(board_out[110]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[110]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[110]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[110]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[111]_i_1 
       (.I0(\lockBoardReg[111]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[111]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[111]),
        .O(\lockBoardReg[111]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair232" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[111]_i_2 
       (.I0(board_out[111]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[111]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[111]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[111]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT5 #(
    .INIT(32'hFFDFFFFF)) 
    \lockBoardReg[111]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[7] ),
        .I2(\lockBitReg_reg_n_0_[6] ),
        .I3(\lockBitReg_reg_n_0_[4] ),
        .I4(\lockBitReg_reg_n_0_[5] ),
        .O(\lockBoardReg[111]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[112]_i_1 
       (.I0(\lockBoardReg[112]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[112]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[112]),
        .O(\lockBoardReg[112]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair233" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[112]_i_2 
       (.I0(board_out[112]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[112]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[112]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[112]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[113]_i_1 
       (.I0(\lockBoardReg[113]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[113]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[113]),
        .O(\lockBoardReg[113]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair233" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[113]_i_2 
       (.I0(board_out[113]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[113]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[113]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[113]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[114]_i_1 
       (.I0(\lockBoardReg[114]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[114]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[114]),
        .O(\lockBoardReg[114]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair234" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[114]_i_2 
       (.I0(board_out[114]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[114]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[114]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[114]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[115]_i_1 
       (.I0(\lockBoardReg[115]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[115]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[115]),
        .O(\lockBoardReg[115]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair234" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[115]_i_2 
       (.I0(board_out[115]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[115]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[115]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[115]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[116]_i_1 
       (.I0(\lockBoardReg[116]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[116]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[116]),
        .O(\lockBoardReg[116]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair235" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[116]_i_2 
       (.I0(board_out[116]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[116]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[116]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[116]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[117]_i_1 
       (.I0(\lockBoardReg[117]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[117]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[117]),
        .O(\lockBoardReg[117]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair235" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[117]_i_2 
       (.I0(board_out[117]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[117]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[117]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[117]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[118]_i_1 
       (.I0(\lockBoardReg[118]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[118]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[118]),
        .O(\lockBoardReg[118]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair236" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[118]_i_2 
       (.I0(board_out[118]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[118]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[118]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[118]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[119]_i_1 
       (.I0(\lockBoardReg[119]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[119]_i_3_n_0 ),
        .I3(\lockBoardReg[119]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[119]),
        .O(\lockBoardReg[119]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair236" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[119]_i_2 
       (.I0(board_out[119]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[119]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFBFFFFF)) 
    \lockBoardReg[119]_i_3 
       (.I0(\lockBoardReg[159]_i_5_n_0 ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I4(checkHitReg_i_5_n_0),
        .I5(\rowScanReg_reg_n_0_[2] ),
        .O(\lockBoardReg[119]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[119]_i_4 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[119]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[11]_i_1 
       (.I0(\lockBoardReg[11]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[11]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[11]),
        .O(\lockBoardReg[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[11]_i_2 
       (.I0(board_out[11]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[11]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[120]_i_1 
       (.I0(\lockBoardReg[120]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[120]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[120]),
        .O(\lockBoardReg[120]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[120]_i_2 
       (.I0(board_out[120]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[120]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[120]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[120]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[121]_i_1 
       (.I0(\lockBoardReg[121]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[121]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[121]),
        .O(\lockBoardReg[121]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair237" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[121]_i_2 
       (.I0(board_out[121]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[121]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[121]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[121]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[122]_i_1 
       (.I0(\lockBoardReg[122]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[122]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[122]),
        .O(\lockBoardReg[122]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair237" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[122]_i_2 
       (.I0(board_out[122]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[122]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[122]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[122]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[123]_i_1 
       (.I0(\lockBoardReg[123]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[123]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[123]),
        .O(\lockBoardReg[123]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair238" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[123]_i_2 
       (.I0(board_out[123]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[123]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[123]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[123]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[124]_i_1 
       (.I0(\lockBoardReg[124]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[124]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[124]),
        .O(\lockBoardReg[124]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair238" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[124]_i_2 
       (.I0(board_out[124]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[124]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[124]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[124]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[125]_i_1 
       (.I0(\lockBoardReg[125]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[125]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[125]),
        .O(\lockBoardReg[125]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair239" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[125]_i_2 
       (.I0(board_out[125]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[125]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[125]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[125]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[126]_i_1 
       (.I0(\lockBoardReg[126]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[126]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[126]),
        .O(\lockBoardReg[126]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair239" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[126]_i_2 
       (.I0(board_out[126]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[126]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[126]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[126]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[127]_i_1 
       (.I0(\lockBoardReg[127]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[127]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[127]),
        .O(\lockBoardReg[127]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair240" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[127]_i_2 
       (.I0(board_out[127]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[127]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[127]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[127]_i_4_n_0 ),
        .O(\lockBoardReg[127]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \lockBoardReg[127]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[7] ),
        .I2(\lockBitReg_reg_n_0_[6] ),
        .I3(\lockBitReg_reg_n_0_[4] ),
        .I4(\lockBitReg_reg_n_0_[5] ),
        .O(\lockBoardReg[127]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[128]_i_1 
       (.I0(\lockBoardReg[128]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[128]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[128]),
        .O(\lockBoardReg[128]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair240" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[128]_i_2 
       (.I0(board_out[128]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[128]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[128]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[128]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[129]_i_1 
       (.I0(\lockBoardReg[129]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[129]_i_3_n_0 ),
        .I3(\lockBoardReg[129]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[129]),
        .O(\lockBoardReg[129]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair241" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[129]_i_2 
       (.I0(board_out[129]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[129]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFDF)) 
    \lockBoardReg[129]_i_3 
       (.I0(checkHitReg_i_5_n_0),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[159]_i_5_n_0 ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[129]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[129]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[129]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[12]_i_1 
       (.I0(\lockBoardReg[12]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[12]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[12]),
        .O(\lockBoardReg[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[12]_i_2 
       (.I0(board_out[12]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[12]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[12]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[130]_i_1 
       (.I0(\lockBoardReg[130]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[130]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[130]),
        .O(\lockBoardReg[130]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair241" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[130]_i_2 
       (.I0(board_out[130]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[130]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[130]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[130]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[131]_i_1 
       (.I0(\lockBoardReg[131]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[131]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[131]),
        .O(\lockBoardReg[131]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair242" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[131]_i_2 
       (.I0(board_out[131]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[131]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[131]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[131]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[132]_i_1 
       (.I0(\lockBoardReg[132]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[132]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[132]),
        .O(\lockBoardReg[132]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair242" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[132]_i_2 
       (.I0(board_out[132]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[132]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[132]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[132]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[133]_i_1 
       (.I0(\lockBoardReg[133]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[133]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[133]),
        .O(\lockBoardReg[133]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair243" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[133]_i_2 
       (.I0(board_out[133]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[133]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[133]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[133]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[134]_i_1 
       (.I0(\lockBoardReg[134]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[134]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[134]),
        .O(\lockBoardReg[134]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair243" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[134]_i_2 
       (.I0(board_out[134]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[134]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[134]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[134]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[135]_i_1 
       (.I0(\lockBoardReg[135]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[135]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[135]),
        .O(\lockBoardReg[135]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair244" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[135]_i_2 
       (.I0(board_out[135]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[135]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[135]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[135]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[136]_i_1 
       (.I0(\lockBoardReg[136]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[136]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[136]),
        .O(\lockBoardReg[136]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair244" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[136]_i_2 
       (.I0(board_out[136]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[136]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[136]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[136]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[137]_i_1 
       (.I0(\lockBoardReg[137]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[137]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[137]),
        .O(\lockBoardReg[137]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair245" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[137]_i_2 
       (.I0(board_out[137]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[137]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[137]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[137]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[138]_i_1 
       (.I0(\lockBoardReg[138]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[138]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[138]),
        .O(\lockBoardReg[138]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair245" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[138]_i_2 
       (.I0(board_out[138]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[138]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[138]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[138]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[139]_i_1 
       (.I0(\lockBoardReg[139]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[139]_i_3_n_0 ),
        .I3(\lockBoardReg[139]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[139]),
        .O(\lockBoardReg[139]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair246" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[139]_i_2 
       (.I0(board_out[139]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[139]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF7FF)) 
    \lockBoardReg[139]_i_3 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(checkHitReg_i_5_n_0),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\lockBoardReg[159]_i_5_n_0 ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[139]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[139]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[139]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[13]_i_1 
       (.I0(\lockBoardReg[13]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[13]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[13]),
        .O(\lockBoardReg[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[13]_i_2 
       (.I0(board_out[13]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[13]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[13]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[140]_i_1 
       (.I0(\lockBoardReg[140]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[140]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[140]),
        .O(\lockBoardReg[140]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair246" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[140]_i_2 
       (.I0(board_out[140]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[140]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[140]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[140]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[141]_i_1 
       (.I0(\lockBoardReg[141]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[141]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[141]),
        .O(\lockBoardReg[141]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair247" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[141]_i_2 
       (.I0(board_out[141]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[141]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[141]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[141]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[142]_i_1 
       (.I0(\lockBoardReg[142]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[142]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[142]),
        .O(\lockBoardReg[142]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair247" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[142]_i_2 
       (.I0(board_out[142]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[142]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[142]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[142]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[143]_i_1 
       (.I0(\lockBoardReg[143]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[143]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[143]),
        .O(\lockBoardReg[143]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair248" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[143]_i_2 
       (.I0(board_out[143]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[143]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[143]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[143]_i_4_n_0 ),
        .O(\lockBoardReg[143]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT5 #(
    .INIT(32'hFFEFFFFF)) 
    \lockBoardReg[143]_i_4 
       (.I0(\lockBitReg_reg_n_0_[5] ),
        .I1(\lockBitReg_reg_n_0_[4] ),
        .I2(\lockBoardReg[219]_i_10_n_0 ),
        .I3(\lockBitReg_reg_n_0_[6] ),
        .I4(\lockBitReg_reg_n_0_[7] ),
        .O(\lockBoardReg[143]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[144]_i_1 
       (.I0(\lockBoardReg[144]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[144]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[144]),
        .O(\lockBoardReg[144]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair248" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[144]_i_2 
       (.I0(board_out[144]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[144]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[144]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[144]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[145]_i_1 
       (.I0(\lockBoardReg[145]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[145]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[145]),
        .O(\lockBoardReg[145]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair249" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[145]_i_2 
       (.I0(board_out[145]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[145]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[145]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[145]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[146]_i_1 
       (.I0(\lockBoardReg[146]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[146]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[146]),
        .O(\lockBoardReg[146]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair249" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[146]_i_2 
       (.I0(board_out[146]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[146]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[146]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[146]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[147]_i_1 
       (.I0(\lockBoardReg[147]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[147]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[147]),
        .O(\lockBoardReg[147]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair250" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[147]_i_2 
       (.I0(board_out[147]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[147]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[147]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[147]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[148]_i_1 
       (.I0(\lockBoardReg[148]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_4_n_0 ),
        .I3(\lockBoardReg[148]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[148]),
        .O(\lockBoardReg[148]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair250" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[148]_i_2 
       (.I0(board_out[148]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[148]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[148]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[148]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[149]_i_1 
       (.I0(\lockBoardReg[149]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[149]_i_3_n_0 ),
        .I3(\lockBoardReg[149]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[149]),
        .O(\lockBoardReg[149]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair251" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[149]_i_2 
       (.I0(board_out[149]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[149]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hFFEFFFFF)) 
    \lockBoardReg[149]_i_3 
       (.I0(\lockBoardReg[159]_i_6_n_0 ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[149]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFBFFFF)) 
    \lockBoardReg[149]_i_4 
       (.I0(\lockBoardReg[149]_i_5_n_0 ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(checkHitReg_i_5_n_0),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .O(\lockBoardReg[149]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \lockBoardReg[149]_i_5 
       (.I0(\rowScanReg_reg_n_0_[1] ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .O(\lockBoardReg[149]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[14]_i_1 
       (.I0(\lockBoardReg[14]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[14]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[14]),
        .O(\lockBoardReg[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[14]_i_2 
       (.I0(board_out[14]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[14]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[150]_i_1 
       (.I0(\lockBoardReg[150]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[150]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[150]),
        .O(\lockBoardReg[150]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair251" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[150]_i_2 
       (.I0(board_out[150]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[150]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[150]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[150]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[151]_i_1 
       (.I0(\lockBoardReg[151]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[151]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[151]),
        .O(\lockBoardReg[151]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair252" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[151]_i_2 
       (.I0(board_out[151]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[151]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[151]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[151]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[152]_i_1 
       (.I0(\lockBoardReg[152]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[152]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[152]),
        .O(\lockBoardReg[152]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair252" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[152]_i_2 
       (.I0(board_out[152]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[152]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[152]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[152]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[153]_i_1 
       (.I0(\lockBoardReg[153]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[153]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[153]),
        .O(\lockBoardReg[153]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair253" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[153]_i_2 
       (.I0(board_out[153]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[153]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[153]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[153]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[154]_i_1 
       (.I0(\lockBoardReg[154]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[154]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[154]),
        .O(\lockBoardReg[154]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair253" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[154]_i_2 
       (.I0(board_out[154]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[154]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[154]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[154]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[155]_i_1 
       (.I0(\lockBoardReg[155]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[155]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[155]),
        .O(\lockBoardReg[155]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair254" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[155]_i_2 
       (.I0(board_out[155]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[155]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[155]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[155]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[156]_i_1 
       (.I0(\lockBoardReg[156]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[156]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[156]),
        .O(\lockBoardReg[156]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair254" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[156]_i_2 
       (.I0(board_out[156]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[156]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[156]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[156]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[157]_i_1 
       (.I0(\lockBoardReg[157]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[157]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[157]),
        .O(\lockBoardReg[157]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair255" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[157]_i_2 
       (.I0(board_out[157]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[157]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[157]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[157]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[158]_i_1 
       (.I0(\lockBoardReg[158]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[158]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[158]),
        .O(\lockBoardReg[158]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair255" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[158]_i_2 
       (.I0(board_out[158]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[158]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[158]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[158]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[159]_i_1 
       (.I0(\lockBoardReg[159]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[159]_i_3_n_0 ),
        .I3(\lockBoardReg[159]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[159]),
        .O(\lockBoardReg[159]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair256" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[159]_i_2 
       (.I0(board_out[159]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[159]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFFFFFFFFFF)) 
    \lockBoardReg[159]_i_3 
       (.I0(\lockBoardReg[159]_i_5_n_0 ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I5(checkHitReg_i_5_n_0),
        .O(\lockBoardReg[159]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[159]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[159]_i_6_n_0 ),
        .O(\lockBoardReg[159]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \lockBoardReg[159]_i_5 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .O(\lockBoardReg[159]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT5 #(
    .INIT(32'hFFDFFFFF)) 
    \lockBoardReg[159]_i_6 
       (.I0(\lockBitReg_reg_n_0_[4] ),
        .I1(\lockBitReg_reg_n_0_[5] ),
        .I2(\lockBoardReg[219]_i_10_n_0 ),
        .I3(\lockBitReg_reg_n_0_[6] ),
        .I4(\lockBitReg_reg_n_0_[7] ),
        .O(\lockBoardReg[159]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[15]_i_1 
       (.I0(\lockBoardReg[15]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[15]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[15]),
        .O(\lockBoardReg[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[15]_i_2 
       (.I0(board_out[15]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[15]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFD)) 
    \lockBoardReg[15]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[6] ),
        .I2(\lockBitReg_reg_n_0_[7] ),
        .I3(\lockBitReg_reg_n_0_[4] ),
        .I4(\lockBitReg_reg_n_0_[5] ),
        .O(\lockBoardReg[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[160]_i_1 
       (.I0(\lockBoardReg[160]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[160]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[160]),
        .O(\lockBoardReg[160]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair256" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[160]_i_2 
       (.I0(board_out[160]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[160]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[160]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[160]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[161]_i_1 
       (.I0(\lockBoardReg[161]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[161]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[161]),
        .O(\lockBoardReg[161]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair257" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[161]_i_2 
       (.I0(board_out[161]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[161]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[161]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[161]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[162]_i_1 
       (.I0(\lockBoardReg[162]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[162]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[162]),
        .O(\lockBoardReg[162]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair257" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[162]_i_2 
       (.I0(board_out[162]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[162]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[162]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[162]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[163]_i_1 
       (.I0(\lockBoardReg[163]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[163]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[163]),
        .O(\lockBoardReg[163]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair258" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[163]_i_2 
       (.I0(board_out[163]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[163]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[163]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[163]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[164]_i_1 
       (.I0(\lockBoardReg[164]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[164]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[164]),
        .O(\lockBoardReg[164]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair258" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[164]_i_2 
       (.I0(board_out[164]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[164]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[164]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[164]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[165]_i_1 
       (.I0(\lockBoardReg[165]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[165]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[165]),
        .O(\lockBoardReg[165]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair259" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[165]_i_2 
       (.I0(board_out[165]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[165]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[165]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[165]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[166]_i_1 
       (.I0(\lockBoardReg[166]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[166]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[166]),
        .O(\lockBoardReg[166]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair259" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[166]_i_2 
       (.I0(board_out[166]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[166]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[166]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[166]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[167]_i_1 
       (.I0(\lockBoardReg[167]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[167]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[167]),
        .O(\lockBoardReg[167]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair260" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[167]_i_2 
       (.I0(board_out[167]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[167]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[167]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[167]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[168]_i_1 
       (.I0(\lockBoardReg[168]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_4_n_0 ),
        .I3(\lockBoardReg[168]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[168]),
        .O(\lockBoardReg[168]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair260" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[168]_i_2 
       (.I0(board_out[168]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[168]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[168]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[168]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[169]_i_1 
       (.I0(\lockBoardReg[169]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[169]_i_3_n_0 ),
        .I3(\lockBoardReg[169]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[169]),
        .O(\lockBoardReg[169]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair261" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[169]_i_2 
       (.I0(board_out[169]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[169]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hFFEFFFFF)) 
    \lockBoardReg[169]_i_3 
       (.I0(\lockBoardReg[175]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[169]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFFFF)) 
    \lockBoardReg[169]_i_4 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .I2(\lockBoardReg[189]_i_5_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I4(checkHitReg_i_5_n_0),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[169]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[16]_i_1 
       (.I0(\lockBoardReg[16]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[16]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[16]),
        .O(\lockBoardReg[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[16]_i_2 
       (.I0(board_out[16]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[16]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[16]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[170]_i_1 
       (.I0(\lockBoardReg[170]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[170]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[170]),
        .O(\lockBoardReg[170]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair261" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[170]_i_2 
       (.I0(board_out[170]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[170]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[170]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[170]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[171]_i_1 
       (.I0(\lockBoardReg[171]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[171]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[171]),
        .O(\lockBoardReg[171]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair262" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[171]_i_2 
       (.I0(board_out[171]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[171]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[171]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[171]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[172]_i_1 
       (.I0(\lockBoardReg[172]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[172]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[172]),
        .O(\lockBoardReg[172]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair262" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[172]_i_2 
       (.I0(board_out[172]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[172]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[172]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[172]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[173]_i_1 
       (.I0(\lockBoardReg[173]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[173]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[173]),
        .O(\lockBoardReg[173]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair263" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[173]_i_2 
       (.I0(board_out[173]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[173]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[173]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[173]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[174]_i_1 
       (.I0(\lockBoardReg[174]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[174]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[174]),
        .O(\lockBoardReg[174]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair263" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[174]_i_2 
       (.I0(board_out[174]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[174]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[174]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[174]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[175]_i_1 
       (.I0(\lockBoardReg[175]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[175]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[175]),
        .O(\lockBoardReg[175]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair264" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[175]_i_2 
       (.I0(board_out[175]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[175]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[175]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[175]_i_4_n_0 ),
        .O(\lockBoardReg[175]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT5 #(
    .INIT(32'hFFFFDFFF)) 
    \lockBoardReg[175]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[6] ),
        .I2(\lockBitReg_reg_n_0_[7] ),
        .I3(\lockBitReg_reg_n_0_[5] ),
        .I4(\lockBitReg_reg_n_0_[4] ),
        .O(\lockBoardReg[175]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[176]_i_1 
       (.I0(\lockBoardReg[176]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[176]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[176]),
        .O(\lockBoardReg[176]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair264" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[176]_i_2 
       (.I0(board_out[176]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[176]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[176]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[176]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[177]_i_1 
       (.I0(\lockBoardReg[177]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[177]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[177]),
        .O(\lockBoardReg[177]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair265" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[177]_i_2 
       (.I0(board_out[177]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[177]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[177]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[177]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[178]_i_1 
       (.I0(\lockBoardReg[178]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_4_n_0 ),
        .I3(\lockBoardReg[178]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[178]),
        .O(\lockBoardReg[178]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair265" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[178]_i_2 
       (.I0(board_out[178]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[178]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[178]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[178]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[179]_i_1 
       (.I0(\lockBoardReg[179]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[179]_i_3_n_0 ),
        .I3(\lockBoardReg[179]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[179]),
        .O(\lockBoardReg[179]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair266" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[179]_i_2 
       (.I0(board_out[179]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[179]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hFEFFFFFF)) 
    \lockBoardReg[179]_i_3 
       (.I0(\lockBoardReg[191]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[179]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEF)) 
    \lockBoardReg[179]_i_4 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(\lockBoardReg[179]_i_5_n_0 ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[179]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \lockBoardReg[179]_i_5 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .O(\lockBoardReg[179]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[17]_i_1 
       (.I0(\lockBoardReg[17]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[17]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[17]),
        .O(\lockBoardReg[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[17]_i_2 
       (.I0(board_out[17]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[17]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[17]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[180]_i_1 
       (.I0(\lockBoardReg[180]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[180]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[180]),
        .O(\lockBoardReg[180]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair266" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[180]_i_2 
       (.I0(board_out[180]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[180]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[180]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[180]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[181]_i_1 
       (.I0(\lockBoardReg[181]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[181]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[181]),
        .O(\lockBoardReg[181]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair267" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[181]_i_2 
       (.I0(board_out[181]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[181]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[181]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[181]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[182]_i_1 
       (.I0(\lockBoardReg[182]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[182]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[182]),
        .O(\lockBoardReg[182]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair267" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[182]_i_2 
       (.I0(board_out[182]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[182]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[182]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[182]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[183]_i_1 
       (.I0(\lockBoardReg[183]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[183]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[183]),
        .O(\lockBoardReg[183]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair268" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[183]_i_2 
       (.I0(board_out[183]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[183]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[183]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[183]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[184]_i_1 
       (.I0(\lockBoardReg[184]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[184]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[184]),
        .O(\lockBoardReg[184]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair268" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[184]_i_2 
       (.I0(board_out[184]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[184]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[184]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[184]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[185]_i_1 
       (.I0(\lockBoardReg[185]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[185]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[185]),
        .O(\lockBoardReg[185]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair269" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[185]_i_2 
       (.I0(board_out[185]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[185]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[185]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[185]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[186]_i_1 
       (.I0(\lockBoardReg[186]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[186]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[186]),
        .O(\lockBoardReg[186]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair269" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[186]_i_2 
       (.I0(board_out[186]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[186]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[186]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[186]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[187]_i_1 
       (.I0(\lockBoardReg[187]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[187]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[187]),
        .O(\lockBoardReg[187]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair270" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[187]_i_2 
       (.I0(board_out[187]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[187]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[187]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[187]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[188]_i_1 
       (.I0(\lockBoardReg[188]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[188]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[188]),
        .O(\lockBoardReg[188]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair270" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[188]_i_2 
       (.I0(board_out[188]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[188]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[188]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[188]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[189]_i_1 
       (.I0(\lockBoardReg[189]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[189]_i_3_n_0 ),
        .I3(\lockBoardReg[189]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[189]),
        .O(\lockBoardReg[189]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair271" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[189]_i_2 
       (.I0(board_out[189]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[189]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEFFFFFFFFFF)) 
    \lockBoardReg[189]_i_3 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .I2(\lockBoardReg[189]_i_5_n_0 ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I5(checkHitReg_i_5_n_0),
        .O(\lockBoardReg[189]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[189]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[189]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair351" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \lockBoardReg[189]_i_5 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\rowScanReg_reg_n_0_[4] ),
        .O(\lockBoardReg[189]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[18]_i_1 
       (.I0(\lockBoardReg[18]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_4_n_0 ),
        .I3(\lockBoardReg[18]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[18]),
        .O(\lockBoardReg[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair186" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[18]_i_2 
       (.I0(board_out[18]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[18]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[18]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[190]_i_1 
       (.I0(\lockBoardReg[190]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[190]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[190]),
        .O(\lockBoardReg[190]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair271" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[190]_i_2 
       (.I0(board_out[190]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[190]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[190]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[190]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[191]_i_1 
       (.I0(\lockBoardReg[191]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[191]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[191]),
        .O(\lockBoardReg[191]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair272" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[191]_i_2 
       (.I0(board_out[191]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[191]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[191]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[191]_i_4_n_0 ),
        .O(\lockBoardReg[191]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT5 #(
    .INIT(32'hFF7FFFFF)) 
    \lockBoardReg[191]_i_4 
       (.I0(\lockBitReg_reg_n_0_[5] ),
        .I1(\lockBitReg_reg_n_0_[4] ),
        .I2(\lockBoardReg[219]_i_10_n_0 ),
        .I3(\lockBitReg_reg_n_0_[6] ),
        .I4(\lockBitReg_reg_n_0_[7] ),
        .O(\lockBoardReg[191]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[192]_i_1 
       (.I0(\lockBoardReg[192]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[192]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[192]),
        .O(\lockBoardReg[192]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair272" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[192]_i_2 
       (.I0(board_out[192]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[192]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h00010000)) 
    \lockBoardReg[192]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[192]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[193]_i_1 
       (.I0(\lockBoardReg[193]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[193]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[193]),
        .O(\lockBoardReg[193]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair273" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[193]_i_2 
       (.I0(board_out[193]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[193]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h00020000)) 
    \lockBoardReg[193]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[193]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[194]_i_1 
       (.I0(\lockBoardReg[194]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[194]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[194]),
        .O(\lockBoardReg[194]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair273" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[194]_i_2 
       (.I0(board_out[194]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[194]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT5 #(
    .INIT(32'h01000000)) 
    \lockBoardReg[194]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[194]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[195]_i_1 
       (.I0(\lockBoardReg[195]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[195]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[195]),
        .O(\lockBoardReg[195]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair274" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[195]_i_2 
       (.I0(board_out[195]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[195]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h02000000)) 
    \lockBoardReg[195]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[195]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[196]_i_1 
       (.I0(\lockBoardReg[196]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[196]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[196]),
        .O(\lockBoardReg[196]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair274" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[196]_i_2 
       (.I0(board_out[196]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[196]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT5 #(
    .INIT(32'h00040000)) 
    \lockBoardReg[196]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[196]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[197]_i_1 
       (.I0(\lockBoardReg[197]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[197]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[197]),
        .O(\lockBoardReg[197]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair275" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[197]_i_2 
       (.I0(board_out[197]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[197]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \lockBoardReg[197]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[197]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[198]_i_1 
       (.I0(\lockBoardReg[198]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_4_n_0 ),
        .I3(\lockBoardReg[198]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[198]),
        .O(\lockBoardReg[198]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair275" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[198]_i_2 
       (.I0(board_out[198]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[198]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT5 #(
    .INIT(32'h04000000)) 
    \lockBoardReg[198]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[198]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[199]_i_1 
       (.I0(\lockBoardReg[199]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[199]_i_3_n_0 ),
        .I3(\lockBoardReg[199]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[199]),
        .O(\lockBoardReg[199]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair276" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[199]_i_2 
       (.I0(board_out[199]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[199]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \lockBoardReg[199]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[199]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFDFFFF)) 
    \lockBoardReg[199]_i_4 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\lockBoardReg[199]_i_5_n_0 ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(checkHitReg_i_5_n_0),
        .I5(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .O(\lockBoardReg[199]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \lockBoardReg[199]_i_5 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[199]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[19]_i_1 
       (.I0(\lockBoardReg[19]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[19]_i_3_n_0 ),
        .I3(\lockBoardReg[19]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[19]),
        .O(\lockBoardReg[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair186" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[19]_i_2 
       (.I0(board_out[19]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[19]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hFEFFFFFF)) 
    \lockBoardReg[19]_i_3 
       (.I0(\lockBoardReg[31]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \lockBoardReg[19]_i_4 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(\lockBoardReg[179]_i_5_n_0 ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\rowScanReg_reg_n_0_[4] ),
        .O(\lockBoardReg[19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[1]_i_1 
       (.I0(\lockBoardReg[1]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[1]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[1]),
        .O(\lockBoardReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[1]_i_2 
       (.I0(board_out[1]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[1]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[200]_i_1 
       (.I0(\lockBoardReg[200]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[200]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[200]),
        .O(\lockBoardReg[200]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair276" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[200]_i_2 
       (.I0(board_out[200]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[200]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT5 #(
    .INIT(32'h01000000)) 
    \lockBoardReg[200]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[200]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[201]_i_1 
       (.I0(\lockBoardReg[201]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[201]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[201]),
        .O(\lockBoardReg[201]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair277" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[201]_i_2 
       (.I0(board_out[201]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[201]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \lockBoardReg[201]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[201]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[202]_i_1 
       (.I0(\lockBoardReg[202]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[202]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[202]),
        .O(\lockBoardReg[202]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair277" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[202]_i_2 
       (.I0(board_out[202]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[202]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT5 #(
    .INIT(32'h04000000)) 
    \lockBoardReg[202]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[202]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[203]_i_1 
       (.I0(\lockBoardReg[203]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[203]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[203]),
        .O(\lockBoardReg[203]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair278" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[203]_i_2 
       (.I0(board_out[203]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[203]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h20000000)) 
    \lockBoardReg[203]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[203]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[204]_i_1 
       (.I0(\lockBoardReg[204]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[204]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[204]),
        .O(\lockBoardReg[204]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair278" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[204]_i_2 
       (.I0(board_out[204]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[204]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT5 #(
    .INIT(32'h00000080)) 
    \lockBoardReg[204]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[204]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[205]_i_1 
       (.I0(\lockBoardReg[205]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[205]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[205]),
        .O(\lockBoardReg[205]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair279" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[205]_i_2 
       (.I0(board_out[205]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[205]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT5 #(
    .INIT(32'h00800000)) 
    \lockBoardReg[205]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[205]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[206]_i_1 
       (.I0(\lockBoardReg[206]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[206]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[206]),
        .O(\lockBoardReg[206]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair279" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[206]_i_2 
       (.I0(board_out[206]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[206]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT5 #(
    .INIT(32'h00800000)) 
    \lockBoardReg[206]_i_3 
       (.I0(\lockBoardReg[207]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[206]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[207]_i_1 
       (.I0(\lockBoardReg[207]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[207]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[207]),
        .O(\lockBoardReg[207]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair280" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[207]_i_2 
       (.I0(board_out[207]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[207]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \lockBoardReg[207]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[207]_i_4_n_0 ),
        .O(\lockBoardReg[207]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT5 #(
    .INIT(32'h02000000)) 
    \lockBoardReg[207]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[4] ),
        .I2(\lockBitReg_reg_n_0_[5] ),
        .I3(\lockBitReg_reg_n_0_[6] ),
        .I4(\lockBitReg_reg_n_0_[7] ),
        .O(\lockBoardReg[207]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[208]_i_1 
       (.I0(\lockBoardReg[208]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[208]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[208]),
        .O(\lockBoardReg[208]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair280" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[208]_i_2 
       (.I0(board_out[208]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[208]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h00000002)) 
    \lockBoardReg[208]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[208]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[209]_i_1 
       (.I0(\lockBoardReg[209]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[209]_i_3_n_0 ),
        .I3(\lockBoardReg[209]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[209]),
        .O(\lockBoardReg[209]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair281" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[209]_i_2 
       (.I0(board_out[209]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[209]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFDFFFFFFFFFF)) 
    \lockBoardReg[209]_i_3 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\lockBoardReg[219]_i_8_n_0 ),
        .O(\lockBoardReg[209]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h00020000)) 
    \lockBoardReg[209]_i_4 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[209]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[20]_i_1 
       (.I0(\lockBoardReg[20]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[20]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[20]),
        .O(\lockBoardReg[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair187" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[20]_i_2 
       (.I0(board_out[20]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[20]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[20]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[210]_i_1 
       (.I0(\lockBoardReg[210]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[210]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[210]),
        .O(\lockBoardReg[210]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair281" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[210]_i_2 
       (.I0(board_out[210]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[210]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT5 #(
    .INIT(32'h00020000)) 
    \lockBoardReg[210]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[210]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[211]_i_1 
       (.I0(\lockBoardReg[211]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[211]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[211]),
        .O(\lockBoardReg[211]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair282" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[211]_i_2 
       (.I0(board_out[211]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[211]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h02000000)) 
    \lockBoardReg[211]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[211]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[212]_i_1 
       (.I0(\lockBoardReg[212]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[212]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[212]),
        .O(\lockBoardReg[212]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair282" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[212]_i_2 
       (.I0(board_out[212]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[212]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT5 #(
    .INIT(32'h00000020)) 
    \lockBoardReg[212]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[212]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[213]_i_1 
       (.I0(\lockBoardReg[213]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[213]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[213]),
        .O(\lockBoardReg[213]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair283" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[213]_i_2 
       (.I0(board_out[213]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[213]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \lockBoardReg[213]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[213]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[214]_i_1 
       (.I0(\lockBoardReg[214]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[214]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[214]),
        .O(\lockBoardReg[214]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair283" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[214]_i_2 
       (.I0(board_out[214]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[214]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \lockBoardReg[214]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[214]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[215]_i_1 
       (.I0(\lockBoardReg[215]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[215]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[215]),
        .O(\lockBoardReg[215]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair284" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[215]_i_2 
       (.I0(board_out[215]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[215]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT5 #(
    .INIT(32'h20000000)) 
    \lockBoardReg[215]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[215]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[216]_i_1 
       (.I0(\lockBoardReg[216]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[216]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[216]),
        .O(\lockBoardReg[216]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair284" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[216]_i_2 
       (.I0(board_out[216]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[216]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT5 #(
    .INIT(32'h00020000)) 
    \lockBoardReg[216]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[216]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[217]_i_1 
       (.I0(\lockBoardReg[217]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[217]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[217]),
        .O(\lockBoardReg[217]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair285" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[217]_i_2 
       (.I0(board_out[217]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[217]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \lockBoardReg[217]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[217]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[218]_i_1 
       (.I0(\lockBoardReg[218]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[218]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[218]),
        .O(\lockBoardReg[218]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair285" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[218]_i_2 
       (.I0(board_out[218]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[218]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \lockBoardReg[218]_i_3 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[218]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[219]_i_1 
       (.I0(\lockBoardReg[219]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[219]_i_4_n_0 ),
        .I3(\lockBoardReg[219]_i_5_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[219]),
        .O(\lockBoardReg[219]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair320" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \lockBoardReg[219]_i_10 
       (.I0(lockFilledReg_reg_n_0),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .O(\lockBoardReg[219]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h00EA)) 
    \lockBoardReg[219]_i_2 
       (.I0(\lockBoardReg[219]_i_7_n_0 ),
        .I1(board_out[219]),
        .I2(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep_n_0 ),
        .O(\lockBoardReg[219]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0200010102000000)) 
    \lockBoardReg[219]_i_3 
       (.I0(gamePhaseReg[2]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[0]),
        .I5(\activePieceReg[2]_i_3_n_0 ),
        .O(\lockBoardReg[219]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFF7FFFFFFFFFFFF)) 
    \lockBoardReg[219]_i_4 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\lockBoardReg[219]_i_8_n_0 ),
        .O(\lockBoardReg[219]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h20000000)) 
    \lockBoardReg[219]_i_5 
       (.I0(\lockBoardReg[219]_i_9_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[219]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \lockBoardReg[219]_i_6 
       (.I0(gamePhaseReg[2]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\lockBoardReg[219]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h4744)) 
    \lockBoardReg[219]_i_7 
       (.I0(gamePhaseReg[1]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(menuChoiceReg_reg_0),
        .O(\lockBoardReg[219]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair292" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \lockBoardReg[219]_i_8 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[219]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT5 #(
    .INIT(32'h00800000)) 
    \lockBoardReg[219]_i_9 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[6] ),
        .I2(\lockBitReg_reg_n_0_[7] ),
        .I3(\lockBitReg_reg_n_0_[5] ),
        .I4(\lockBitReg_reg_n_0_[4] ),
        .O(\lockBoardReg[219]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[21]_i_1 
       (.I0(\lockBoardReg[21]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[21]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[21]),
        .O(\lockBoardReg[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair187" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[21]_i_2 
       (.I0(board_out[21]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[21]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[21]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[22]_i_1 
       (.I0(\lockBoardReg[22]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[22]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[22]),
        .O(\lockBoardReg[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair188" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[22]_i_2 
       (.I0(board_out[22]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[22]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[22]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[23]_i_1 
       (.I0(\lockBoardReg[23]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[23]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[23]),
        .O(\lockBoardReg[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair188" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[23]_i_2 
       (.I0(board_out[23]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[23]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[23]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[24]_i_1 
       (.I0(\lockBoardReg[24]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[24]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[24]),
        .O(\lockBoardReg[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair189" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[24]_i_2 
       (.I0(board_out[24]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[24]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[24]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[25]_i_1 
       (.I0(\lockBoardReg[25]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[25]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[25]),
        .O(\lockBoardReg[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair189" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[25]_i_2 
       (.I0(board_out[25]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[25]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[25]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[26]_i_1 
       (.I0(\lockBoardReg[26]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[26]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[26]),
        .O(\lockBoardReg[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair190" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[26]_i_2 
       (.I0(board_out[26]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[26]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[26]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[26]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[27]_i_1 
       (.I0(\lockBoardReg[27]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[27]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[27]),
        .O(\lockBoardReg[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair190" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[27]_i_2 
       (.I0(board_out[27]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[27]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[27]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[28]_i_1 
       (.I0(\lockBoardReg[28]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[28]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[28]),
        .O(\lockBoardReg[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair191" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[28]_i_2 
       (.I0(board_out[28]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[28]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[28]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[29]_i_1 
       (.I0(\lockBoardReg[29]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[29]_i_3_n_0 ),
        .I3(\lockBoardReg[29]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[29]),
        .O(\lockBoardReg[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair191" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[29]_i_2 
       (.I0(board_out[29]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFBFFFFFFFF)) 
    \lockBoardReg[29]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(checkHitReg_i_5_n_0),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\lockBoardReg[79]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[29]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[29]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[29]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[2]_i_1 
       (.I0(\lockBoardReg[2]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[2]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[2]),
        .O(\lockBoardReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[2]_i_2 
       (.I0(board_out[2]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[2]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[30]_i_1 
       (.I0(\lockBoardReg[30]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[30]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[30]),
        .O(\lockBoardReg[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair192" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[30]_i_2 
       (.I0(board_out[30]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[30]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[30]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[30]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[31]_i_1 
       (.I0(\lockBoardReg[31]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[31]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[31]),
        .O(\lockBoardReg[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair192" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[31]_i_2 
       (.I0(board_out[31]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[31]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[31]_i_4_n_0 ),
        .O(\lockBoardReg[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT5 #(
    .INIT(32'hFFFDFFFF)) 
    \lockBoardReg[31]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[6] ),
        .I2(\lockBitReg_reg_n_0_[7] ),
        .I3(\lockBitReg_reg_n_0_[5] ),
        .I4(\lockBitReg_reg_n_0_[4] ),
        .O(\lockBoardReg[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[32]_i_1 
       (.I0(\lockBoardReg[32]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[32]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[32]),
        .O(\lockBoardReg[32]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair193" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[32]_i_2 
       (.I0(board_out[32]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[32]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[32]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[32]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[33]_i_1 
       (.I0(\lockBoardReg[33]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[33]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[33]),
        .O(\lockBoardReg[33]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair193" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[33]_i_2 
       (.I0(board_out[33]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[33]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[33]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[33]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[34]_i_1 
       (.I0(\lockBoardReg[34]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[34]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[34]),
        .O(\lockBoardReg[34]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair194" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[34]_i_2 
       (.I0(board_out[34]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[34]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[34]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[34]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[35]_i_1 
       (.I0(\lockBoardReg[35]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[35]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[35]),
        .O(\lockBoardReg[35]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair194" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[35]_i_2 
       (.I0(board_out[35]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[35]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[35]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[35]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[36]_i_1 
       (.I0(\lockBoardReg[36]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[36]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[36]),
        .O(\lockBoardReg[36]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair195" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[36]_i_2 
       (.I0(board_out[36]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[36]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[36]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[36]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[37]_i_1 
       (.I0(\lockBoardReg[37]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[37]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[37]),
        .O(\lockBoardReg[37]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair195" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[37]_i_2 
       (.I0(board_out[37]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[37]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[37]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[37]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[38]_i_1 
       (.I0(\lockBoardReg[38]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[38]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[38]),
        .O(\lockBoardReg[38]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair196" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[38]_i_2 
       (.I0(board_out[38]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[38]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[38]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[38]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[39]_i_1 
       (.I0(\lockBoardReg[39]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[39]_i_3_n_0 ),
        .I3(\lockBoardReg[39]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[39]),
        .O(\lockBoardReg[39]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair196" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[39]_i_2 
       (.I0(board_out[39]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[39]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFBFFFFFFFFFFFF)) 
    \lockBoardReg[39]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(checkHitReg_i_5_n_0),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\lockBoardReg[79]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[39]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[39]_i_4 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[39]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[3]_i_1 
       (.I0(\lockBoardReg[3]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[3]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[3]),
        .O(\lockBoardReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[3]_i_2 
       (.I0(board_out[3]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[3]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[40]_i_1 
       (.I0(\lockBoardReg[40]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[40]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[40]),
        .O(\lockBoardReg[40]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair197" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[40]_i_2 
       (.I0(board_out[40]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[40]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[40]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[40]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[41]_i_1 
       (.I0(\lockBoardReg[41]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[41]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[41]),
        .O(\lockBoardReg[41]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair197" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[41]_i_2 
       (.I0(board_out[41]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[41]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[41]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[41]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[42]_i_1 
       (.I0(\lockBoardReg[42]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[42]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[42]),
        .O(\lockBoardReg[42]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair198" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[42]_i_2 
       (.I0(board_out[42]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[42]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[42]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[42]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[43]_i_1 
       (.I0(\lockBoardReg[43]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[43]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[43]),
        .O(\lockBoardReg[43]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair198" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[43]_i_2 
       (.I0(board_out[43]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[43]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[43]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[43]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[44]_i_1 
       (.I0(\lockBoardReg[44]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[44]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[44]),
        .O(\lockBoardReg[44]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair199" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[44]_i_2 
       (.I0(board_out[44]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[44]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[44]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[44]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[45]_i_1 
       (.I0(\lockBoardReg[45]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[45]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[45]),
        .O(\lockBoardReg[45]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair199" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[45]_i_2 
       (.I0(board_out[45]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[45]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[45]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[45]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[46]_i_1 
       (.I0(\lockBoardReg[46]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[46]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[46]),
        .O(\lockBoardReg[46]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair200" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[46]_i_2 
       (.I0(board_out[46]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[46]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[46]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[46]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[47]_i_1 
       (.I0(\lockBoardReg[47]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[47]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[47]),
        .O(\lockBoardReg[47]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair200" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[47]_i_2 
       (.I0(board_out[47]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[47]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[47]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[47]_i_4_n_0 ),
        .O(\lockBoardReg[47]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT5 #(
    .INIT(32'hFFFDFFFF)) 
    \lockBoardReg[47]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[6] ),
        .I2(\lockBitReg_reg_n_0_[7] ),
        .I3(\lockBitReg_reg_n_0_[4] ),
        .I4(\lockBitReg_reg_n_0_[5] ),
        .O(\lockBoardReg[47]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[48]_i_1 
       (.I0(\lockBoardReg[48]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_4_n_0 ),
        .I3(\lockBoardReg[48]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[48]),
        .O(\lockBoardReg[48]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair201" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[48]_i_2 
       (.I0(board_out[48]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[48]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[48]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[48]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[49]_i_1 
       (.I0(\lockBoardReg[49]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[49]_i_3_n_0 ),
        .I3(\lockBoardReg[49]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[49]),
        .O(\lockBoardReg[49]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair201" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[49]_i_2 
       (.I0(board_out[49]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[49]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'hFFFEFFFF)) 
    \lockBoardReg[49]_i_3 
       (.I0(\lockBoardReg[63]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBitReg_reg_n_0_[0] ),
        .O(\lockBoardReg[49]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFDFFFF)) 
    \lockBoardReg[49]_i_4 
       (.I0(\lockBoardReg[69]_i_5_n_0 ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowScanReg_reg_n_0_[4] ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I4(checkHitReg_i_5_n_0),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[49]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[4]_i_1 
       (.I0(\lockBoardReg[4]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[4]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[4]),
        .O(\lockBoardReg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[4]_i_2 
       (.I0(board_out[4]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[4]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[50]_i_1 
       (.I0(\lockBoardReg[50]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[50]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[50]),
        .O(\lockBoardReg[50]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair202" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[50]_i_2 
       (.I0(board_out[50]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[50]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[50]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[50]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[51]_i_1 
       (.I0(\lockBoardReg[51]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[51]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[51]),
        .O(\lockBoardReg[51]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair202" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[51]_i_2 
       (.I0(board_out[51]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[51]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[51]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[51]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[52]_i_1 
       (.I0(\lockBoardReg[52]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[52]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[52]),
        .O(\lockBoardReg[52]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair203" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[52]_i_2 
       (.I0(board_out[52]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[52]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[52]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[52]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[53]_i_1 
       (.I0(\lockBoardReg[53]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[53]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[53]),
        .O(\lockBoardReg[53]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair203" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[53]_i_2 
       (.I0(board_out[53]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[53]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[53]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[53]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[54]_i_1 
       (.I0(\lockBoardReg[54]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[54]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[54]),
        .O(\lockBoardReg[54]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair204" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[54]_i_2 
       (.I0(board_out[54]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[54]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[54]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[54]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[55]_i_1 
       (.I0(\lockBoardReg[55]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[55]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[55]),
        .O(\lockBoardReg[55]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair204" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[55]_i_2 
       (.I0(board_out[55]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[55]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[55]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[55]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[56]_i_1 
       (.I0(\lockBoardReg[56]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[56]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[56]),
        .O(\lockBoardReg[56]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair205" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[56]_i_2 
       (.I0(board_out[56]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[56]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[56]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[56]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[57]_i_1 
       (.I0(\lockBoardReg[57]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[57]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[57]),
        .O(\lockBoardReg[57]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair205" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[57]_i_2 
       (.I0(board_out[57]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[57]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[57]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[57]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[58]_i_1 
       (.I0(\lockBoardReg[58]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_4_n_0 ),
        .I3(\lockBoardReg[58]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[58]),
        .O(\lockBoardReg[58]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair206" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[58]_i_2 
       (.I0(board_out[58]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[58]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[58]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[58]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[59]_i_1 
       (.I0(\lockBoardReg[59]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[59]_i_3_n_0 ),
        .I3(\lockBoardReg[59]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[59]),
        .O(\lockBoardReg[59]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair206" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[59]_i_2 
       (.I0(board_out[59]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[59]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'hEFFFFFFF)) 
    \lockBoardReg[59]_i_3 
       (.I0(\lockBoardReg[63]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[59]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEF)) 
    \lockBoardReg[59]_i_4 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(\lockBoardReg[179]_i_5_n_0 ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\rowScanReg_reg_n_0_[4] ),
        .O(\lockBoardReg[59]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[5]_i_1 
       (.I0(\lockBoardReg[5]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[5]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[5]),
        .O(\lockBoardReg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[5]_i_2 
       (.I0(board_out[5]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[5]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[60]_i_1 
       (.I0(\lockBoardReg[60]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[60]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[60]),
        .O(\lockBoardReg[60]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair207" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[60]_i_2 
       (.I0(board_out[60]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[60]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[60]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[60]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[61]_i_1 
       (.I0(\lockBoardReg[61]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[61]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[61]),
        .O(\lockBoardReg[61]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair207" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[61]_i_2 
       (.I0(board_out[61]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[61]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[61]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[61]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[62]_i_1 
       (.I0(\lockBoardReg[62]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[62]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[62]),
        .O(\lockBoardReg[62]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair208" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[62]_i_2 
       (.I0(board_out[62]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[62]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[62]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[62]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[63]_i_1 
       (.I0(\lockBoardReg[63]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[63]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[63]),
        .O(\lockBoardReg[63]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair208" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[63]_i_2 
       (.I0(board_out[63]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[63]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[63]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[63]_i_4_n_0 ),
        .O(\lockBoardReg[63]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT5 #(
    .INIT(32'hFDFFFFFF)) 
    \lockBoardReg[63]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[6] ),
        .I2(\lockBitReg_reg_n_0_[7] ),
        .I3(\lockBitReg_reg_n_0_[4] ),
        .I4(\lockBitReg_reg_n_0_[5] ),
        .O(\lockBoardReg[63]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[64]_i_1 
       (.I0(\lockBoardReg[64]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[64]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[64]),
        .O(\lockBoardReg[64]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair209" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[64]_i_2 
       (.I0(board_out[64]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[64]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[64]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[64]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[65]_i_1 
       (.I0(\lockBoardReg[65]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[65]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[65]),
        .O(\lockBoardReg[65]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair209" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[65]_i_2 
       (.I0(board_out[65]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[65]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[65]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[65]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[66]_i_1 
       (.I0(\lockBoardReg[66]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[66]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[66]),
        .O(\lockBoardReg[66]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair210" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[66]_i_2 
       (.I0(board_out[66]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[66]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[66]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[66]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[67]_i_1 
       (.I0(\lockBoardReg[67]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[67]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[67]),
        .O(\lockBoardReg[67]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair210" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[67]_i_2 
       (.I0(board_out[67]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[67]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[67]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[67]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[68]_i_1 
       (.I0(\lockBoardReg[68]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[68]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[68]),
        .O(\lockBoardReg[68]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair211" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[68]_i_2 
       (.I0(board_out[68]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[68]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[68]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[68]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[69]_i_1 
       (.I0(\lockBoardReg[69]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[69]_i_3_n_0 ),
        .I3(\lockBoardReg[69]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[69]),
        .O(\lockBoardReg[69]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair211" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[69]_i_2 
       (.I0(board_out[69]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[69]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFDFFFFFFFFF)) 
    \lockBoardReg[69]_i_3 
       (.I0(checkHitReg_i_5_n_0),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\rowScanReg_reg_n_0_[4] ),
        .I5(\lockBoardReg[69]_i_5_n_0 ),
        .O(\lockBoardReg[69]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[69]_i_4 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[69]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair351" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \lockBoardReg[69]_i_5 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .O(\lockBoardReg[69]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[6]_i_1 
       (.I0(\lockBoardReg[6]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[6]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[6]),
        .O(\lockBoardReg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[6]_i_2 
       (.I0(board_out[6]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[6]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[70]_i_1 
       (.I0(\lockBoardReg[70]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[70]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[70]),
        .O(\lockBoardReg[70]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair212" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[70]_i_2 
       (.I0(board_out[70]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[70]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[70]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[70]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[71]_i_1 
       (.I0(\lockBoardReg[71]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[71]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[71]),
        .O(\lockBoardReg[71]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair212" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[71]_i_2 
       (.I0(board_out[71]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[71]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[71]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[71]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[72]_i_1 
       (.I0(\lockBoardReg[72]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[72]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[72]),
        .O(\lockBoardReg[72]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair213" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[72]_i_2 
       (.I0(board_out[72]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[72]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[72]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[72]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[73]_i_1 
       (.I0(\lockBoardReg[73]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[73]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[73]),
        .O(\lockBoardReg[73]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair213" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[73]_i_2 
       (.I0(board_out[73]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[73]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[73]_i_3 
       (.I0(\lockBitReg_reg_n_0_[1] ),
        .I1(\lockBitReg_reg_n_0_[0] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[73]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[74]_i_1 
       (.I0(\lockBoardReg[74]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[74]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[74]),
        .O(\lockBoardReg[74]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair214" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[74]_i_2 
       (.I0(board_out[74]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[74]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[74]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[74]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[75]_i_1 
       (.I0(\lockBoardReg[75]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[75]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[75]),
        .O(\lockBoardReg[75]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair214" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[75]_i_2 
       (.I0(board_out[75]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[75]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[75]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[75]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[76]_i_1 
       (.I0(\lockBoardReg[76]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[76]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[76]),
        .O(\lockBoardReg[76]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair215" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[76]_i_2 
       (.I0(board_out[76]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[76]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[76]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[76]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[77]_i_1 
       (.I0(\lockBoardReg[77]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[77]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[77]),
        .O(\lockBoardReg[77]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair215" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[77]_i_2 
       (.I0(board_out[77]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[77]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[77]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[77]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[78]_i_1 
       (.I0(\lockBoardReg[78]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[78]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[78]),
        .O(\lockBoardReg[78]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair216" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[78]_i_2 
       (.I0(board_out[78]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[78]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[78]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[78]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[79]_i_1 
       (.I0(\lockBoardReg[79]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[79]_i_3_n_0 ),
        .I3(\lockBoardReg[79]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[79]),
        .O(\lockBoardReg[79]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair216" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[79]_i_2 
       (.I0(board_out[79]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[79]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFDFFFFFFFFFFFFF)) 
    \lockBoardReg[79]_i_3 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I2(checkHitReg_i_5_n_0),
        .I3(\lockBoardReg[79]_i_5_n_0 ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\lockBoardReg[79]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[79]_i_4 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[79]_i_6_n_0 ),
        .O(\lockBoardReg[79]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \lockBoardReg[79]_i_5 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[3] ),
        .O(\lockBoardReg[79]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT5 #(
    .INIT(32'hFFFFFFDF)) 
    \lockBoardReg[79]_i_6 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[7] ),
        .I2(\lockBitReg_reg_n_0_[6] ),
        .I3(\lockBitReg_reg_n_0_[4] ),
        .I4(\lockBitReg_reg_n_0_[5] ),
        .O(\lockBoardReg[79]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[7]_i_1 
       (.I0(\lockBoardReg[7]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[7]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[7]),
        .O(\lockBoardReg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[7]_i_2 
       (.I0(board_out[7]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[7]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[80]_i_1 
       (.I0(\lockBoardReg[80]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[80]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[80]),
        .O(\lockBoardReg[80]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair217" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[80]_i_2 
       (.I0(board_out[80]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[80]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[80]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[80]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[81]_i_1 
       (.I0(\lockBoardReg[81]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[81]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[81]),
        .O(\lockBoardReg[81]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair217" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[81]_i_2 
       (.I0(board_out[81]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[81]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[81]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[81]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[82]_i_1 
       (.I0(\lockBoardReg[82]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[82]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[82]),
        .O(\lockBoardReg[82]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair218" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[82]_i_2 
       (.I0(board_out[82]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[82]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[82]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[82]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[83]_i_1 
       (.I0(\lockBoardReg[83]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[83]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[83]),
        .O(\lockBoardReg[83]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair218" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[83]_i_2 
       (.I0(board_out[83]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[83]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \lockBoardReg[83]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[83]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[84]_i_1 
       (.I0(\lockBoardReg[84]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[84]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[84]),
        .O(\lockBoardReg[84]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair219" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[84]_i_2 
       (.I0(board_out[84]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[84]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    \lockBoardReg[84]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[84]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[85]_i_1 
       (.I0(\lockBoardReg[85]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[85]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[85]),
        .O(\lockBoardReg[85]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair219" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[85]_i_2 
       (.I0(board_out[85]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[85]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[85]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[85]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[86]_i_1 
       (.I0(\lockBoardReg[86]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[86]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[86]),
        .O(\lockBoardReg[86]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair220" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[86]_i_2 
       (.I0(board_out[86]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[86]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[86]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[86]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[87]_i_1 
       (.I0(\lockBoardReg[87]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[87]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[87]),
        .O(\lockBoardReg[87]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair220" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[87]_i_2 
       (.I0(board_out[87]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[87]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[87]_i_3 
       (.I0(\lockBitReg_reg_n_0_[3] ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[87]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[88]_i_1 
       (.I0(\lockBoardReg[88]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_4_n_0 ),
        .I3(\lockBoardReg[88]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[88]),
        .O(\lockBoardReg[88]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair221" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[88]_i_2 
       (.I0(board_out[88]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[88]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[88]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[88]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[89]_i_1 
       (.I0(\lockBoardReg[89]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[89]_i_3_n_0 ),
        .I3(\lockBoardReg[89]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[89]),
        .O(\lockBoardReg[89]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair221" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[89]_i_2 
       (.I0(board_out[89]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[89]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'hFFEFFFFF)) 
    \lockBoardReg[89]_i_3 
       (.I0(\lockBoardReg[95]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[89]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFFFFFF)) 
    \lockBoardReg[89]_i_4 
       (.I0(\lockBoardReg[159]_i_5_n_0 ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I5(checkHitReg_i_5_n_0),
        .O(\lockBoardReg[89]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[8]_i_1 
       (.I0(\lockBoardReg[8]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_4_n_0 ),
        .I3(\lockBoardReg[8]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[8]),
        .O(\lockBoardReg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[8]_i_2 
       (.I0(board_out[8]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[8]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[15]_i_4_n_0 ),
        .O(\lockBoardReg[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[90]_i_1 
       (.I0(\lockBoardReg[90]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[90]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[90]),
        .O(\lockBoardReg[90]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair222" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[90]_i_2 
       (.I0(board_out[90]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[90]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT5 #(
    .INIT(32'h00000400)) 
    \lockBoardReg[90]_i_3 
       (.I0(\lockBitReg_reg_n_0_[0] ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[2] ),
        .I3(\lockBitReg_reg_n_0_[3] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[90]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[91]_i_1 
       (.I0(\lockBoardReg[91]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[91]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[91]),
        .O(\lockBoardReg[91]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair222" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[91]_i_2 
       (.I0(board_out[91]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[91]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \lockBoardReg[91]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[91]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[92]_i_1 
       (.I0(\lockBoardReg[92]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[92]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[92]),
        .O(\lockBoardReg[92]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair223" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[92]_i_2 
       (.I0(board_out[92]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[92]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \lockBoardReg[92]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[92]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[93]_i_1 
       (.I0(\lockBoardReg[93]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[93]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[93]),
        .O(\lockBoardReg[93]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair223" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[93]_i_2 
       (.I0(board_out[93]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[93]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[93]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[93]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[94]_i_1 
       (.I0(\lockBoardReg[94]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[94]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[94]),
        .O(\lockBoardReg[94]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair224" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[94]_i_2 
       (.I0(board_out[94]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[94]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    \lockBoardReg[94]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[94]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[95]_i_1 
       (.I0(\lockBoardReg[95]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[95]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[95]),
        .O(\lockBoardReg[95]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair224" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[95]_i_2 
       (.I0(board_out[95]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[95]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    \lockBoardReg[95]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[95]_i_4_n_0 ),
        .O(\lockBoardReg[95]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT5 #(
    .INIT(32'hFFDFFFFF)) 
    \lockBoardReg[95]_i_4 
       (.I0(\lockBoardReg[219]_i_10_n_0 ),
        .I1(\lockBitReg_reg_n_0_[7] ),
        .I2(\lockBitReg_reg_n_0_[6] ),
        .I3(\lockBitReg_reg_n_0_[5] ),
        .I4(\lockBitReg_reg_n_0_[4] ),
        .O(\lockBoardReg[95]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[96]_i_1 
       (.I0(\lockBoardReg[96]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[96]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[96]),
        .O(\lockBoardReg[96]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair225" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[96]_i_2 
       (.I0(board_out[96]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[96]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \lockBoardReg[96]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[96]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[97]_i_1 
       (.I0(\lockBoardReg[97]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[97]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[97]),
        .O(\lockBoardReg[97]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair225" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[97]_i_2 
       (.I0(board_out[97]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[97]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[97]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[1] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[97]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \lockBoardReg[98]_i_1 
       (.I0(\lockBoardReg[98]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_4_n_0 ),
        .I3(\lockBoardReg[98]_i_3_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[98]),
        .O(\lockBoardReg[98]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair226" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[98]_i_2 
       (.I0(board_out[98]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[98]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    \lockBoardReg[98]_i_3 
       (.I0(\lockBitReg_reg_n_0_[2] ),
        .I1(\lockBitReg_reg_n_0_[3] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[1] ),
        .I4(\lockBoardReg[111]_i_4_n_0 ),
        .O(\lockBoardReg[98]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[99]_i_1 
       (.I0(\lockBoardReg[99]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[99]_i_3_n_0 ),
        .I3(\lockBoardReg[99]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[99]),
        .O(\lockBoardReg[99]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair226" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[99]_i_2 
       (.I0(board_out[99]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[99]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hFEFFFFFF)) 
    \lockBoardReg[99]_i_3 
       (.I0(\lockBoardReg[111]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[2] ),
        .I2(\lockBitReg_reg_n_0_[3] ),
        .I3(\lockBitReg_reg_n_0_[0] ),
        .I4(\lockBitReg_reg_n_0_[1] ),
        .O(\lockBoardReg[99]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFFFF)) 
    \lockBoardReg[99]_i_4 
       (.I0(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I1(\lockBoardReg[179]_i_5_n_0 ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[3] ),
        .I5(\rowScanReg_reg_n_0_[4] ),
        .O(\lockBoardReg[99]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBAAABBBB8AAA8888)) 
    \lockBoardReg[9]_i_1 
       (.I0(\lockBoardReg[9]_i_2_n_0 ),
        .I1(\lockBoardReg[219]_i_3_n_0 ),
        .I2(\lockBoardReg[9]_i_3_n_0 ),
        .I3(\lockBoardReg[9]_i_4_n_0 ),
        .I4(\lockBoardReg[219]_i_6_n_0 ),
        .I5(lockBoardReg[9]),
        .O(\lockBoardReg[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT4 #(
    .INIT(16'h00F8)) 
    \lockBoardReg[9]_i_2 
       (.I0(board_out[9]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(\lockBoardReg[219]_i_7_n_0 ),
        .I3(gamePhaseReg[4]),
        .O(\lockBoardReg[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hFFEFFFFF)) 
    \lockBoardReg[9]_i_3 
       (.I0(\lockBoardReg[15]_i_4_n_0 ),
        .I1(\lockBitReg_reg_n_0_[1] ),
        .I2(\lockBitReg_reg_n_0_[0] ),
        .I3(\lockBitReg_reg_n_0_[2] ),
        .I4(\lockBitReg_reg_n_0_[3] ),
        .O(\lockBoardReg[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFFFFFF)) 
    \lockBoardReg[9]_i_4 
       (.I0(\lockBoardReg[79]_i_5_n_0 ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .I5(checkHitReg_i_5_n_0),
        .O(\lockBoardReg[9]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[0]_i_1_n_0 ),
        .Q(lockBoardReg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[100] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[100]_i_1_n_0 ),
        .Q(lockBoardReg[100]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[101] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[101]_i_1_n_0 ),
        .Q(lockBoardReg[101]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[102] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[102]_i_1_n_0 ),
        .Q(lockBoardReg[102]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[103] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[103]_i_1_n_0 ),
        .Q(lockBoardReg[103]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[104] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[104]_i_1_n_0 ),
        .Q(lockBoardReg[104]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[105] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[105]_i_1_n_0 ),
        .Q(lockBoardReg[105]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[106] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[106]_i_1_n_0 ),
        .Q(lockBoardReg[106]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[107] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[107]_i_1_n_0 ),
        .Q(lockBoardReg[107]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[108] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[108]_i_1_n_0 ),
        .Q(lockBoardReg[108]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[109] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[109]_i_1_n_0 ),
        .Q(lockBoardReg[109]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[10]_i_1_n_0 ),
        .Q(lockBoardReg[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[110] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[110]_i_1_n_0 ),
        .Q(lockBoardReg[110]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[111] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[111]_i_1_n_0 ),
        .Q(lockBoardReg[111]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[112] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[112]_i_1_n_0 ),
        .Q(lockBoardReg[112]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[113] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[113]_i_1_n_0 ),
        .Q(lockBoardReg[113]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[114] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[114]_i_1_n_0 ),
        .Q(lockBoardReg[114]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[115] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[115]_i_1_n_0 ),
        .Q(lockBoardReg[115]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[116] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[116]_i_1_n_0 ),
        .Q(lockBoardReg[116]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[117] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[117]_i_1_n_0 ),
        .Q(lockBoardReg[117]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[118] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[118]_i_1_n_0 ),
        .Q(lockBoardReg[118]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[119] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[119]_i_1_n_0 ),
        .Q(lockBoardReg[119]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[11]_i_1_n_0 ),
        .Q(lockBoardReg[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[120] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[120]_i_1_n_0 ),
        .Q(lockBoardReg[120]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[121] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[121]_i_1_n_0 ),
        .Q(lockBoardReg[121]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[122] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[122]_i_1_n_0 ),
        .Q(lockBoardReg[122]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[123] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[123]_i_1_n_0 ),
        .Q(lockBoardReg[123]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[124] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[124]_i_1_n_0 ),
        .Q(lockBoardReg[124]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[125] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[125]_i_1_n_0 ),
        .Q(lockBoardReg[125]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[126] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[126]_i_1_n_0 ),
        .Q(lockBoardReg[126]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[127] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[127]_i_1_n_0 ),
        .Q(lockBoardReg[127]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[128] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[128]_i_1_n_0 ),
        .Q(lockBoardReg[128]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[129] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[129]_i_1_n_0 ),
        .Q(lockBoardReg[129]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[12]_i_1_n_0 ),
        .Q(lockBoardReg[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[130] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[130]_i_1_n_0 ),
        .Q(lockBoardReg[130]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[131] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[131]_i_1_n_0 ),
        .Q(lockBoardReg[131]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[132] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[132]_i_1_n_0 ),
        .Q(lockBoardReg[132]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[133] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[133]_i_1_n_0 ),
        .Q(lockBoardReg[133]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[134] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[134]_i_1_n_0 ),
        .Q(lockBoardReg[134]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[135] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[135]_i_1_n_0 ),
        .Q(lockBoardReg[135]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[136] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[136]_i_1_n_0 ),
        .Q(lockBoardReg[136]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[137] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[137]_i_1_n_0 ),
        .Q(lockBoardReg[137]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[138] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[138]_i_1_n_0 ),
        .Q(lockBoardReg[138]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[139] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[139]_i_1_n_0 ),
        .Q(lockBoardReg[139]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[13]_i_1_n_0 ),
        .Q(lockBoardReg[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[140] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[140]_i_1_n_0 ),
        .Q(lockBoardReg[140]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[141] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[141]_i_1_n_0 ),
        .Q(lockBoardReg[141]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[142] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[142]_i_1_n_0 ),
        .Q(lockBoardReg[142]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[143] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[143]_i_1_n_0 ),
        .Q(lockBoardReg[143]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[144] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[144]_i_1_n_0 ),
        .Q(lockBoardReg[144]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[145] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[145]_i_1_n_0 ),
        .Q(lockBoardReg[145]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[146] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[146]_i_1_n_0 ),
        .Q(lockBoardReg[146]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[147] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[147]_i_1_n_0 ),
        .Q(lockBoardReg[147]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[148] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[148]_i_1_n_0 ),
        .Q(lockBoardReg[148]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[149] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[149]_i_1_n_0 ),
        .Q(lockBoardReg[149]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[14]_i_1_n_0 ),
        .Q(lockBoardReg[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[150] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[150]_i_1_n_0 ),
        .Q(lockBoardReg[150]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[151] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[151]_i_1_n_0 ),
        .Q(lockBoardReg[151]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[152] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[152]_i_1_n_0 ),
        .Q(lockBoardReg[152]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[153] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[153]_i_1_n_0 ),
        .Q(lockBoardReg[153]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[154] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[154]_i_1_n_0 ),
        .Q(lockBoardReg[154]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[155] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[155]_i_1_n_0 ),
        .Q(lockBoardReg[155]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[156] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[156]_i_1_n_0 ),
        .Q(lockBoardReg[156]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[157] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[157]_i_1_n_0 ),
        .Q(lockBoardReg[157]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[158] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[158]_i_1_n_0 ),
        .Q(lockBoardReg[158]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[159] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[159]_i_1_n_0 ),
        .Q(lockBoardReg[159]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[15]_i_1_n_0 ),
        .Q(lockBoardReg[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[160] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[160]_i_1_n_0 ),
        .Q(lockBoardReg[160]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[161] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[161]_i_1_n_0 ),
        .Q(lockBoardReg[161]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[162] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[162]_i_1_n_0 ),
        .Q(lockBoardReg[162]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[163] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[163]_i_1_n_0 ),
        .Q(lockBoardReg[163]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[164] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[164]_i_1_n_0 ),
        .Q(lockBoardReg[164]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[165] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[165]_i_1_n_0 ),
        .Q(lockBoardReg[165]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[166] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[166]_i_1_n_0 ),
        .Q(lockBoardReg[166]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[167] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[167]_i_1_n_0 ),
        .Q(lockBoardReg[167]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[168] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[168]_i_1_n_0 ),
        .Q(lockBoardReg[168]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[169] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[169]_i_1_n_0 ),
        .Q(lockBoardReg[169]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[16]_i_1_n_0 ),
        .Q(lockBoardReg[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[170] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[170]_i_1_n_0 ),
        .Q(lockBoardReg[170]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[171] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[171]_i_1_n_0 ),
        .Q(lockBoardReg[171]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[172] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[172]_i_1_n_0 ),
        .Q(lockBoardReg[172]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[173] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[173]_i_1_n_0 ),
        .Q(lockBoardReg[173]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[174] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[174]_i_1_n_0 ),
        .Q(lockBoardReg[174]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[175] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[175]_i_1_n_0 ),
        .Q(lockBoardReg[175]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[176] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[176]_i_1_n_0 ),
        .Q(lockBoardReg[176]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[177] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[177]_i_1_n_0 ),
        .Q(lockBoardReg[177]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[178] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[178]_i_1_n_0 ),
        .Q(lockBoardReg[178]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[179] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[179]_i_1_n_0 ),
        .Q(lockBoardReg[179]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[17]_i_1_n_0 ),
        .Q(lockBoardReg[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[180] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[180]_i_1_n_0 ),
        .Q(lockBoardReg[180]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[181] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[181]_i_1_n_0 ),
        .Q(lockBoardReg[181]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[182] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[182]_i_1_n_0 ),
        .Q(lockBoardReg[182]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[183] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[183]_i_1_n_0 ),
        .Q(lockBoardReg[183]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[184] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[184]_i_1_n_0 ),
        .Q(lockBoardReg[184]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[185] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[185]_i_1_n_0 ),
        .Q(lockBoardReg[185]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[186] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[186]_i_1_n_0 ),
        .Q(lockBoardReg[186]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[187] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[187]_i_1_n_0 ),
        .Q(lockBoardReg[187]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[188] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[188]_i_1_n_0 ),
        .Q(lockBoardReg[188]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[189] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[189]_i_1_n_0 ),
        .Q(lockBoardReg[189]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[18]_i_1_n_0 ),
        .Q(lockBoardReg[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[190] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[190]_i_1_n_0 ),
        .Q(lockBoardReg[190]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[191] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[191]_i_1_n_0 ),
        .Q(lockBoardReg[191]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[192] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[192]_i_1_n_0 ),
        .Q(lockBoardReg[192]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[193] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[193]_i_1_n_0 ),
        .Q(lockBoardReg[193]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[194] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[194]_i_1_n_0 ),
        .Q(lockBoardReg[194]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[195] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[195]_i_1_n_0 ),
        .Q(lockBoardReg[195]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[196] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[196]_i_1_n_0 ),
        .Q(lockBoardReg[196]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[197] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[197]_i_1_n_0 ),
        .Q(lockBoardReg[197]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[198] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[198]_i_1_n_0 ),
        .Q(lockBoardReg[198]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[199] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[199]_i_1_n_0 ),
        .Q(lockBoardReg[199]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[19]_i_1_n_0 ),
        .Q(lockBoardReg[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[1]_i_1_n_0 ),
        .Q(lockBoardReg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[200] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[200]_i_1_n_0 ),
        .Q(lockBoardReg[200]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[201] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[201]_i_1_n_0 ),
        .Q(lockBoardReg[201]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[202] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[202]_i_1_n_0 ),
        .Q(lockBoardReg[202]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[203] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[203]_i_1_n_0 ),
        .Q(lockBoardReg[203]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[204] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[204]_i_1_n_0 ),
        .Q(lockBoardReg[204]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[205] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[205]_i_1_n_0 ),
        .Q(lockBoardReg[205]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[206] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[206]_i_1_n_0 ),
        .Q(lockBoardReg[206]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[207] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[207]_i_1_n_0 ),
        .Q(lockBoardReg[207]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[208] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[208]_i_1_n_0 ),
        .Q(lockBoardReg[208]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[209] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[209]_i_1_n_0 ),
        .Q(lockBoardReg[209]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[20]_i_1_n_0 ),
        .Q(lockBoardReg[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[210] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[210]_i_1_n_0 ),
        .Q(lockBoardReg[210]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[211] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[211]_i_1_n_0 ),
        .Q(lockBoardReg[211]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[212] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[212]_i_1_n_0 ),
        .Q(lockBoardReg[212]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[213] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[213]_i_1_n_0 ),
        .Q(lockBoardReg[213]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[214] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[214]_i_1_n_0 ),
        .Q(lockBoardReg[214]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[215] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[215]_i_1_n_0 ),
        .Q(lockBoardReg[215]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[216] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[216]_i_1_n_0 ),
        .Q(lockBoardReg[216]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[217] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[217]_i_1_n_0 ),
        .Q(lockBoardReg[217]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[218] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[218]_i_1_n_0 ),
        .Q(lockBoardReg[218]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[219] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[219]_i_1_n_0 ),
        .Q(lockBoardReg[219]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[21]_i_1_n_0 ),
        .Q(lockBoardReg[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[22]_i_1_n_0 ),
        .Q(lockBoardReg[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[23]_i_1_n_0 ),
        .Q(lockBoardReg[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[24]_i_1_n_0 ),
        .Q(lockBoardReg[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[25]_i_1_n_0 ),
        .Q(lockBoardReg[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[26]_i_1_n_0 ),
        .Q(lockBoardReg[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[27]_i_1_n_0 ),
        .Q(lockBoardReg[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[28]_i_1_n_0 ),
        .Q(lockBoardReg[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[29]_i_1_n_0 ),
        .Q(lockBoardReg[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[2]_i_1_n_0 ),
        .Q(lockBoardReg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[30]_i_1_n_0 ),
        .Q(lockBoardReg[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[31]_i_1_n_0 ),
        .Q(lockBoardReg[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[32]_i_1_n_0 ),
        .Q(lockBoardReg[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[33]_i_1_n_0 ),
        .Q(lockBoardReg[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[34]_i_1_n_0 ),
        .Q(lockBoardReg[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[35]_i_1_n_0 ),
        .Q(lockBoardReg[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[36]_i_1_n_0 ),
        .Q(lockBoardReg[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[37]_i_1_n_0 ),
        .Q(lockBoardReg[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[38]_i_1_n_0 ),
        .Q(lockBoardReg[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[39]_i_1_n_0 ),
        .Q(lockBoardReg[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[3]_i_1_n_0 ),
        .Q(lockBoardReg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[40]_i_1_n_0 ),
        .Q(lockBoardReg[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[41]_i_1_n_0 ),
        .Q(lockBoardReg[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[42]_i_1_n_0 ),
        .Q(lockBoardReg[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[43]_i_1_n_0 ),
        .Q(lockBoardReg[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[44]_i_1_n_0 ),
        .Q(lockBoardReg[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[45]_i_1_n_0 ),
        .Q(lockBoardReg[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[46]_i_1_n_0 ),
        .Q(lockBoardReg[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[47]_i_1_n_0 ),
        .Q(lockBoardReg[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[48]_i_1_n_0 ),
        .Q(lockBoardReg[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[49]_i_1_n_0 ),
        .Q(lockBoardReg[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[4]_i_1_n_0 ),
        .Q(lockBoardReg[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[50]_i_1_n_0 ),
        .Q(lockBoardReg[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[51]_i_1_n_0 ),
        .Q(lockBoardReg[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[52]_i_1_n_0 ),
        .Q(lockBoardReg[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[53]_i_1_n_0 ),
        .Q(lockBoardReg[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[54]_i_1_n_0 ),
        .Q(lockBoardReg[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[55]_i_1_n_0 ),
        .Q(lockBoardReg[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[56]_i_1_n_0 ),
        .Q(lockBoardReg[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[57]_i_1_n_0 ),
        .Q(lockBoardReg[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[58]_i_1_n_0 ),
        .Q(lockBoardReg[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[59]_i_1_n_0 ),
        .Q(lockBoardReg[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[5]_i_1_n_0 ),
        .Q(lockBoardReg[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[60]_i_1_n_0 ),
        .Q(lockBoardReg[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[61]_i_1_n_0 ),
        .Q(lockBoardReg[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[62]_i_1_n_0 ),
        .Q(lockBoardReg[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[63]_i_1_n_0 ),
        .Q(lockBoardReg[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[64] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[64]_i_1_n_0 ),
        .Q(lockBoardReg[64]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[65] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[65]_i_1_n_0 ),
        .Q(lockBoardReg[65]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[66] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[66]_i_1_n_0 ),
        .Q(lockBoardReg[66]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[67] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[67]_i_1_n_0 ),
        .Q(lockBoardReg[67]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[68] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[68]_i_1_n_0 ),
        .Q(lockBoardReg[68]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[69] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[69]_i_1_n_0 ),
        .Q(lockBoardReg[69]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[6]_i_1_n_0 ),
        .Q(lockBoardReg[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[70] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[70]_i_1_n_0 ),
        .Q(lockBoardReg[70]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[71] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[71]_i_1_n_0 ),
        .Q(lockBoardReg[71]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[72] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[72]_i_1_n_0 ),
        .Q(lockBoardReg[72]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[73] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[73]_i_1_n_0 ),
        .Q(lockBoardReg[73]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[74] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[74]_i_1_n_0 ),
        .Q(lockBoardReg[74]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[75] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[75]_i_1_n_0 ),
        .Q(lockBoardReg[75]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[76] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[76]_i_1_n_0 ),
        .Q(lockBoardReg[76]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[77] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[77]_i_1_n_0 ),
        .Q(lockBoardReg[77]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[78] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[78]_i_1_n_0 ),
        .Q(lockBoardReg[78]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[79] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[79]_i_1_n_0 ),
        .Q(lockBoardReg[79]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[7]_i_1_n_0 ),
        .Q(lockBoardReg[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[80] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[80]_i_1_n_0 ),
        .Q(lockBoardReg[80]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[81] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[81]_i_1_n_0 ),
        .Q(lockBoardReg[81]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[82] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[82]_i_1_n_0 ),
        .Q(lockBoardReg[82]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[83] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[83]_i_1_n_0 ),
        .Q(lockBoardReg[83]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[84] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[84]_i_1_n_0 ),
        .Q(lockBoardReg[84]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[85] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[85]_i_1_n_0 ),
        .Q(lockBoardReg[85]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[86] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[86]_i_1_n_0 ),
        .Q(lockBoardReg[86]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[87] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[87]_i_1_n_0 ),
        .Q(lockBoardReg[87]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[88] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[88]_i_1_n_0 ),
        .Q(lockBoardReg[88]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[89] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[89]_i_1_n_0 ),
        .Q(lockBoardReg[89]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[8]_i_1_n_0 ),
        .Q(lockBoardReg[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[90] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[90]_i_1_n_0 ),
        .Q(lockBoardReg[90]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[91] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[91]_i_1_n_0 ),
        .Q(lockBoardReg[91]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[92] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[92]_i_1_n_0 ),
        .Q(lockBoardReg[92]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[93] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[93]_i_1_n_0 ),
        .Q(lockBoardReg[93]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[94] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[94]_i_1_n_0 ),
        .Q(lockBoardReg[94]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[95] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[95]_i_1_n_0 ),
        .Q(lockBoardReg[95]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[96] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[96]_i_1_n_0 ),
        .Q(lockBoardReg[96]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[97] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[97]_i_1_n_0 ),
        .Q(lockBoardReg[97]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[98] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[98]_i_1_n_0 ),
        .Q(lockBoardReg[98]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[99] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[99]_i_1_n_0 ),
        .Q(lockBoardReg[99]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockBoardReg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\lockBoardReg[9]_i_1_n_0 ),
        .Q(lockBoardReg[9]),
        .R(rst));
  LUT5 #(
    .INIT(32'h10000002)) 
    lockFilledReg_i_1
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(gamePhaseReg[1]),
        .O(lockBitReg));
  LUT6 #(
    .INIT(64'hBABBBBBBFFFFBBBB)) 
    lockFilledReg_i_10
       (.I0(lockFilledReg_i_12_n_0),
        .I1(\lockPieceReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[3] ),
        .I3(lockFilledReg_i_13_n_0),
        .I4(\lockPieceReg_reg_n_0_[1] ),
        .I5(lockFilledReg_i_14_n_0),
        .O(lockFilledReg_i_10_n_0));
  LUT6 #(
    .INIT(64'h54FF54FFFFFF0000)) 
    lockFilledReg_i_11
       (.I0(lockFilledReg_i_15_n_0),
        .I1(lockFilledReg_i_16_n_0),
        .I2(lockFilledReg_i_17_n_0),
        .I3(lockFilledReg_i_18_n_0),
        .I4(lockFilledReg_i_19_n_0),
        .I5(\lockPieceReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_11_n_0));
  LUT6 #(
    .INIT(64'h00000000F0FFBBBB)) 
    lockFilledReg_i_12
       (.I0(\lockIndexReg_reg_n_0_[3] ),
        .I1(\lockIndexReg_reg_n_0_[2] ),
        .I2(\lockIndexReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[1] ),
        .I4(\lockRotationReg_reg_n_0_[0] ),
        .I5(\lockPieceReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair347" *) 
  LUT2 #(
    .INIT(4'h6)) 
    lockFilledReg_i_13
       (.I0(\lockIndexReg_reg_n_0_[0] ),
        .I1(\lockIndexReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_13_n_0));
  LUT6 #(
    .INIT(64'h0D0D0D0DDDDDDD0D)) 
    lockFilledReg_i_14
       (.I0(\lockPieceReg_reg_n_0_[0] ),
        .I1(lockFilledReg_i_20_n_0),
        .I2(\lockIndexReg_reg_n_0_[3] ),
        .I3(\lockRotationReg_reg_n_0_[1] ),
        .I4(\lockRotationReg_reg_n_0_[0] ),
        .I5(\lockIndexReg_reg_n_0_[2] ),
        .O(lockFilledReg_i_14_n_0));
  LUT6 #(
    .INIT(64'h00000000FFFFFFB0)) 
    lockFilledReg_i_15
       (.I0(lockFilledReg_i_21_n_0),
        .I1(\lockPieceReg_reg_n_0_[0] ),
        .I2(lockFilledReg_i_22_n_0),
        .I3(\lockRotationReg_reg_n_0_[0] ),
        .I4(\lockRotationReg_reg_n_0_[1] ),
        .I5(lockFilledReg_i_23_n_0),
        .O(lockFilledReg_i_15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair286" *) 
  LUT2 #(
    .INIT(4'h8)) 
    lockFilledReg_i_16
       (.I0(\lockIndexReg_reg_n_0_[0] ),
        .I1(\lockIndexReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair348" *) 
  LUT2 #(
    .INIT(4'hB)) 
    lockFilledReg_i_17
       (.I0(\lockIndexReg_reg_n_0_[3] ),
        .I1(\lockIndexReg_reg_n_0_[2] ),
        .O(lockFilledReg_i_17_n_0));
  LUT6 #(
    .INIT(64'h0444FFFF04440444)) 
    lockFilledReg_i_18
       (.I0(\lockIndexReg_reg_n_0_[1] ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(lockFilledReg_i_24_n_0),
        .I5(lockFilledReg_i_25_n_0),
        .O(lockFilledReg_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFF1FBF6FF0E7F8D)) 
    lockFilledReg_i_19
       (.I0(\lockPieceReg_reg_n_0_[0] ),
        .I1(\lockRotationReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockIndexReg_reg_n_0_[2] ),
        .I5(\lockIndexReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_19_n_0));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    lockFilledReg_i_2
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(lockFilledReg_i_3_n_0),
        .I3(C__0[5]),
        .I4(lockFilledReg_i_5_n_0),
        .I5(lockFilledReg_reg_i_6_n_0),
        .O(lockFilledReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h33303C303F203F30)) 
    lockFilledReg_i_20
       (.I0(\lockIndexReg_reg_n_0_[3] ),
        .I1(\lockIndexReg_reg_n_0_[1] ),
        .I2(\lockIndexReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[2] ),
        .I4(\lockRotationReg_reg_n_0_[1] ),
        .I5(\lockRotationReg_reg_n_0_[0] ),
        .O(lockFilledReg_i_20_n_0));
  (* SOFT_HLUTNM = "soft_lutpair347" *) 
  LUT2 #(
    .INIT(4'h2)) 
    lockFilledReg_i_21
       (.I0(\lockIndexReg_reg_n_0_[1] ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .O(lockFilledReg_i_21_n_0));
  (* SOFT_HLUTNM = "soft_lutpair343" *) 
  LUT2 #(
    .INIT(4'h1)) 
    lockFilledReg_i_22
       (.I0(\lockIndexReg_reg_n_0_[2] ),
        .I1(\lockIndexReg_reg_n_0_[3] ),
        .O(lockFilledReg_i_22_n_0));
  LUT6 #(
    .INIT(64'h3331000033133330)) 
    lockFilledReg_i_23
       (.I0(lockFilledReg_i_26_n_0),
        .I1(\lockRotationReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[1] ),
        .I3(\lockIndexReg_reg_n_0_[0] ),
        .I4(\lockRotationReg_reg_n_0_[1] ),
        .I5(\lockPieceReg_reg_n_0_[0] ),
        .O(lockFilledReg_i_23_n_0));
  LUT6 #(
    .INIT(64'hFDF7000000FC0000)) 
    lockFilledReg_i_24
       (.I0(lockFilledReg_i_27_n_0),
        .I1(\lockIndexReg_reg_n_0_[3] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockPieceReg_reg_n_0_[0] ),
        .I4(\lockRotationReg_reg_n_0_[0] ),
        .I5(\lockRotationReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_24_n_0));
  LUT6 #(
    .INIT(64'hBFBBFFFFBBBBBBBB)) 
    lockFilledReg_i_25
       (.I0(\lockRotationReg_reg_n_0_[1] ),
        .I1(\lockRotationReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[2] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockPieceReg_reg_n_0_[0] ),
        .I5(lockFilledReg_i_21_n_0),
        .O(lockFilledReg_i_25_n_0));
  (* SOFT_HLUTNM = "soft_lutpair348" *) 
  LUT2 #(
    .INIT(4'h2)) 
    lockFilledReg_i_26
       (.I0(\lockIndexReg_reg_n_0_[3] ),
        .I1(\lockIndexReg_reg_n_0_[2] ),
        .O(lockFilledReg_i_26_n_0));
  (* SOFT_HLUTNM = "soft_lutpair325" *) 
  LUT2 #(
    .INIT(4'h1)) 
    lockFilledReg_i_27
       (.I0(\lockIndexReg_reg_n_0_[0] ),
        .I1(\lockIndexReg_reg_n_0_[1] ),
        .O(lockFilledReg_i_27_n_0));
  LUT6 #(
    .INIT(64'hFFFFEAA800000000)) 
    lockFilledReg_i_3
       (.I0(\lockYReg_reg_n_0_[2] ),
        .I1(\lockYReg_reg_n_0_[1] ),
        .I2(\lockIndexReg_reg_n_0_[3] ),
        .I3(lockFilledReg_i_7_n_0),
        .I4(\lockYReg_reg_n_0_[3] ),
        .I5(\lockYReg_reg_n_0_[4] ),
        .O(lockFilledReg_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    lockFilledReg_i_4
       (.I0(\lockXReg_reg_n_0_[4] ),
        .I1(lockFilledReg_i_8_n_0),
        .O(C__0[5]));
  LUT6 #(
    .INIT(64'h5555555440000000)) 
    lockFilledReg_i_5
       (.I0(\lockXReg_reg_n_0_[4] ),
        .I1(\lockXReg_reg_n_0_[2] ),
        .I2(\lockXReg_reg_n_0_[1] ),
        .I3(\lockIndexReg_reg_n_0_[1] ),
        .I4(lockFilledReg_i_9_n_0),
        .I5(\lockXReg_reg_n_0_[3] ),
        .O(lockFilledReg_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair343" *) 
  LUT2 #(
    .INIT(4'h8)) 
    lockFilledReg_i_7
       (.I0(\lockYReg_reg_n_0_[0] ),
        .I1(\lockIndexReg_reg_n_0_[2] ),
        .O(lockFilledReg_i_7_n_0));
  LUT6 #(
    .INIT(64'hAA80800000000000)) 
    lockFilledReg_i_8
       (.I0(\lockXReg_reg_n_0_[3] ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .I2(\lockXReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[1] ),
        .I4(\lockXReg_reg_n_0_[1] ),
        .I5(\lockXReg_reg_n_0_[2] ),
        .O(lockFilledReg_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair311" *) 
  LUT2 #(
    .INIT(4'h8)) 
    lockFilledReg_i_9
       (.I0(\lockIndexReg_reg_n_0_[0] ),
        .I1(\lockXReg_reg_n_0_[0] ),
        .O(lockFilledReg_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    lockFilledReg_reg
       (.C(clk),
        .CE(lockBitReg),
        .D(lockFilledReg_i_2_n_0),
        .Q(lockFilledReg_reg_n_0),
        .R(rst));
  MUXF7 lockFilledReg_reg_i_6
       (.I0(lockFilledReg_i_10_n_0),
        .I1(lockFilledReg_i_11_n_0),
        .O(lockFilledReg_reg_i_6_n_0),
        .S(\lockPieceReg_reg_n_0_[2] ));
  LUT2 #(
    .INIT(4'h2)) 
    \lockIndexReg[0]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .O(\lockIndexReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair325" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \lockIndexReg[1]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(\lockIndexReg_reg_n_0_[1] ),
        .I2(\lockIndexReg_reg_n_0_[0] ),
        .O(\lockIndexReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \lockIndexReg[2]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(\lockIndexReg_reg_n_0_[2] ),
        .I2(\lockIndexReg_reg_n_0_[1] ),
        .I3(\lockIndexReg_reg_n_0_[0] ),
        .O(\lockIndexReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000300000100000)) 
    \lockIndexReg[3]_i_1 
       (.I0(\lockIndexReg[3]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I5(gamePhaseReg[1]),
        .O(lockIndexReg));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT5 #(
    .INIT(32'h2A80AA00)) 
    \lockIndexReg[3]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(\lockIndexReg_reg_n_0_[1] ),
        .I2(\lockIndexReg_reg_n_0_[0] ),
        .I3(\lockIndexReg_reg_n_0_[3] ),
        .I4(\lockIndexReg_reg_n_0_[2] ),
        .O(\lockIndexReg[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair286" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \lockIndexReg[3]_i_3 
       (.I0(\lockIndexReg_reg_n_0_[1] ),
        .I1(\lockIndexReg_reg_n_0_[0] ),
        .I2(\lockIndexReg_reg_n_0_[3] ),
        .I3(\lockIndexReg_reg_n_0_[2] ),
        .O(\lockIndexReg[3]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \lockIndexReg_reg[0] 
       (.C(clk),
        .CE(lockIndexReg),
        .D(\lockIndexReg[0]_i_1_n_0 ),
        .Q(\lockIndexReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockIndexReg_reg[1] 
       (.C(clk),
        .CE(lockIndexReg),
        .D(\lockIndexReg[1]_i_1_n_0 ),
        .Q(\lockIndexReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockIndexReg_reg[2] 
       (.C(clk),
        .CE(lockIndexReg),
        .D(\lockIndexReg[2]_i_1_n_0 ),
        .Q(\lockIndexReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockIndexReg_reg[3] 
       (.C(clk),
        .CE(lockIndexReg),
        .D(\lockIndexReg[3]_i_2_n_0 ),
        .Q(\lockIndexReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockPieceReg_reg[0] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_kind[0]),
        .Q(\lockPieceReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockPieceReg_reg[1] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_kind[1]),
        .Q(\lockPieceReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockPieceReg_reg[2] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_kind[2]),
        .Q(\lockPieceReg_reg_n_0_[2] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h00AA080000000800)) 
    \lockRotationReg[1]_i_1 
       (.I0(\checkYReg[4]_i_3_n_0 ),
        .I1(\lockRotationReg[1]_i_2_n_0 ),
        .I2(\checkModeReg_reg_n_0_[1] ),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[2]),
        .I5(\hardDropYReg[4]_i_4_n_0 ),
        .O(lockXReg));
  (* SOFT_HLUTNM = "soft_lutpair313" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \lockRotationReg[1]_i_2 
       (.I0(\checkModeReg_reg_n_0_[0] ),
        .I1(checkLockReg_reg_n_0),
        .I2(checkHitReg_reg_n_0),
        .O(\lockRotationReg[1]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \lockRotationReg_reg[0] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_rot[0]),
        .Q(\lockRotationReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockRotationReg_reg[1] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_rot[1]),
        .Q(\lockRotationReg_reg_n_0_[1] ),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \lockXReg_reg[0] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_x[0]),
        .Q(\lockXReg_reg_n_0_[0] ),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \lockXReg_reg[1] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_x[1]),
        .Q(\lockXReg_reg_n_0_[1] ),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockXReg_reg[2] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_x[2]),
        .Q(\lockXReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockXReg_reg[3] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_x[3]),
        .Q(\lockXReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockXReg_reg[4] 
       (.C(clk),
        .CE(lockXReg),
        .D(active_x[4]),
        .Q(\lockXReg_reg_n_0_[4] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair323" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \lockYReg[0]_i_1 
       (.I0(active_y[0]),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(\hardDropYReg_reg_n_0_[0] ),
        .O(\lockYReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair323" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \lockYReg[1]_i_1 
       (.I0(active_y[1]),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(\hardDropYReg_reg_n_0_[1] ),
        .O(\lockYReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair322" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \lockYReg[2]_i_1 
       (.I0(active_y[2]),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(\hardDropYReg_reg_n_0_[2] ),
        .O(\lockYReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair322" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \lockYReg[3]_i_1 
       (.I0(active_y[3]),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(\hardDropYReg_reg_n_0_[3] ),
        .O(\lockYReg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000A888)) 
    \lockYReg[4]_i_1 
       (.I0(checkHitReg_reg_n_0),
        .I1(\checkModeReg_reg_n_0_[2] ),
        .I2(\checkModeReg_reg_n_0_[0] ),
        .I3(checkLockReg_reg_n_0),
        .I4(\lockYReg[4]_i_3_n_0 ),
        .I5(\checkModeReg_reg_n_0_[1] ),
        .O(lockYReg));
  (* SOFT_HLUTNM = "soft_lutpair313" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \lockYReg[4]_i_2 
       (.I0(active_y[4]),
        .I1(\checkModeReg_reg_n_0_[0] ),
        .I2(\hardDropYReg_reg_n_0_[4] ),
        .O(\lockYReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFFFF7)) 
    \lockYReg[4]_i_3 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\lockYReg[4]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \lockYReg_reg[0] 
       (.C(clk),
        .CE(lockYReg),
        .D(\lockYReg[0]_i_1_n_0 ),
        .Q(\lockYReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockYReg_reg[1] 
       (.C(clk),
        .CE(lockYReg),
        .D(\lockYReg[1]_i_1_n_0 ),
        .Q(\lockYReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockYReg_reg[2] 
       (.C(clk),
        .CE(lockYReg),
        .D(\lockYReg[2]_i_1_n_0 ),
        .Q(\lockYReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockYReg_reg[3] 
       (.C(clk),
        .CE(lockYReg),
        .D(\lockYReg[3]_i_1_n_0 ),
        .Q(\lockYReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \lockYReg_reg[4] 
       (.C(clk),
        .CE(lockYReg),
        .D(\lockYReg[4]_i_2_n_0 ),
        .Q(\lockYReg_reg_n_0_[4] ),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000FFFF55010000)) 
    menuChoiceReg_i_1
       (.I0(gamePhaseReg[4]),
        .I1(gamePhaseReg[2]),
        .I2(menuChoiceReg_i_2_n_0),
        .I3(gamePhaseReg[1]),
        .I4(menuChoiceReg),
        .I5(menuChoiceReg_reg_0),
        .O(menuChoiceReg_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    menuChoiceReg_i_2
       (.I0(menuRightPendingReg_reg_n_0),
        .I1(menuLeftPendingReg_reg_n_0),
        .O(menuChoiceReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h2202000200020002)) 
    menuChoiceReg_i_3
       (.I0(checkHitReg_i_2_n_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(menuChoiceReg_i_4_n_0),
        .I3(gamePhaseReg[1]),
        .I4(menuChoiceReg_i_5_n_0),
        .I5(gamePhaseReg[2]),
        .O(menuChoiceReg));
  LUT6 #(
    .INIT(64'hF0F0F0F000000077)) 
    menuChoiceReg_i_4
       (.I0(menuChoiceReg_reg_0),
        .I1(menuSelectPendingReg_reg_n_0),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .I3(menuRightPendingReg_reg_n_0),
        .I4(menuLeftPendingReg_reg_n_0),
        .I5(gamePhaseReg[2]),
        .O(menuChoiceReg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT4 #(
    .INIT(16'h1110)) 
    menuChoiceReg_i_5
       (.I0(menuSelectPendingReg_reg_n_0),
        .I1(pauseTogglePendingReg_reg_n_0),
        .I2(menuLeftPendingReg_reg_n_0),
        .I3(menuRightPendingReg_reg_n_0),
        .O(menuChoiceReg_i_5_n_0));
  FDRE #(
    .INIT(1'b0)) 
    menuChoiceReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(menuChoiceReg_i_1_n_0),
        .Q(menuChoiceReg_reg_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h7530753345004500)) 
    menuLeftPendingReg_i_1
       (.I0(menuRightPendingReg_i_2_n_0),
        .I1(menuRightPendingReg_i_4_n_0),
        .I2(menuRightPendingReg_i_3_n_0),
        .I3(menu_left),
        .I4(menuRightPendingReg_i_5_n_0),
        .I5(menuLeftPendingReg_reg_n_0),
        .O(menuLeftPendingReg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    menuLeftPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(menuLeftPendingReg_i_1_n_0),
        .Q(menuLeftPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h5050DCDF50501010)) 
    menuRightPendingReg_i_1
       (.I0(menuRightPendingReg_i_2_n_0),
        .I1(menuRightPendingReg_i_3_n_0),
        .I2(menu_right),
        .I3(menuRightPendingReg_i_4_n_0),
        .I4(menuRightPendingReg_i_5_n_0),
        .I5(menuRightPendingReg_reg_n_0),
        .O(menuRightPendingReg_i_1_n_0));
  LUT5 #(
    .INIT(32'h008A0000)) 
    menuRightPendingReg_i_2
       (.I0(menuRightPendingReg_i_6_n_0),
        .I1(menuChoiceReg_i_5_n_0),
        .I2(menuRightPendingReg_i_7_n_0),
        .I3(menuRightPendingReg_i_8_n_0),
        .I4(menuRightPendingReg_i_9_n_0),
        .O(menuRightPendingReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    menuRightPendingReg_i_3
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(gamePhaseReg[1]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(gamePhaseReg[0]),
        .O(menuRightPendingReg_i_3_n_0));
  LUT6 #(
    .INIT(64'h0004000400040000)) 
    menuRightPendingReg_i_4
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(checkHitReg_i_2_n_0),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(menuLeftPendingReg_reg_n_0),
        .I5(menuRightPendingReg_reg_n_0),
        .O(menuRightPendingReg_i_4_n_0));
  LUT6 #(
    .INIT(64'h8080800000000000)) 
    menuRightPendingReg_i_5
       (.I0(gamePhaseReg[1]),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(checkHitReg_i_2_n_0),
        .I3(menuRightPendingReg_reg_n_0),
        .I4(menuLeftPendingReg_reg_n_0),
        .I5(pauseTogglePendingReg_i_7_n_0),
        .O(menuRightPendingReg_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFDC10F0F3)) 
    menuRightPendingReg_i_6
       (.I0(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(gamePhaseReg[0]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(menuRightPendingReg_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair294" *) 
  LUT4 #(
    .INIT(16'h1000)) 
    menuRightPendingReg_i_7
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I3(gamePhaseReg[1]),
        .O(menuRightPendingReg_i_7_n_0));
  LUT6 #(
    .INIT(64'h0020002000200030)) 
    menuRightPendingReg_i_8
       (.I0(gamePhaseReg[2]),
        .I1(gamePhaseReg[1]),
        .I2(checkHitReg_i_2_n_0),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(menuRightPendingReg_reg_n_0),
        .I5(menuLeftPendingReg_reg_n_0),
        .O(menuRightPendingReg_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'hFFFE575F)) 
    menuRightPendingReg_i_9
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(menuRightPendingReg_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    menuRightPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(menuRightPendingReg_i_1_n_0),
        .Q(menuRightPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hEF00FFFFEF000F00)) 
    menuSelectPendingReg_i_1
       (.I0(menuSelectPendingReg_i_2_n_0),
        .I1(menuSelectPendingReg_i_3_n_0),
        .I2(menuSelectPendingReg_i_4_n_0),
        .I3(menu_select),
        .I4(menuSelectPendingReg_i_5_n_0),
        .I5(menuSelectPendingReg_reg_n_0),
        .O(menuSelectPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000004000000440)) 
    menuSelectPendingReg_i_2
       (.I0(pauseTogglePendingReg_reg_n_0),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[1]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I5(menuSelectPendingReg_reg_n_0),
        .O(menuSelectPendingReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000000000030031)) 
    menuSelectPendingReg_i_3
       (.I0(menuSelectPendingReg_i_6_n_0),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I4(gamePhaseReg[0]),
        .I5(gamePhaseReg[3]),
        .O(menuSelectPendingReg_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'hABAAAFAD)) 
    menuSelectPendingReg_i_4
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(gamePhaseReg[1]),
        .O(menuSelectPendingReg_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF02030202)) 
    menuSelectPendingReg_i_5
       (.I0(menu_select),
        .I1(menuSelectPendingReg_i_7_n_0),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(menuSelectPendingReg_i_6_n_0),
        .I5(menuSelectPendingReg_i_8_n_0),
        .O(menuSelectPendingReg_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h10)) 
    menuSelectPendingReg_i_6
       (.I0(menuLeftPendingReg_reg_n_0),
        .I1(menuRightPendingReg_reg_n_0),
        .I2(menuSelectPendingReg_reg_n_0),
        .O(menuSelectPendingReg_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair293" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    menuSelectPendingReg_i_7
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(menuSelectPendingReg_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFEAFFEAFFE0F0E0)) 
    menuSelectPendingReg_i_8
       (.I0(hardDropPendingReg_i_3_n_0),
        .I1(menuSelectPendingReg_i_9_n_0),
        .I2(menu_select),
        .I3(menuRightPendingReg_i_7_n_0),
        .I4(menuSelectPendingReg_reg_n_0),
        .I5(pauseTogglePendingReg_reg_n_0),
        .O(menuSelectPendingReg_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h00000004)) 
    menuSelectPendingReg_i_9
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(gamePhaseReg[1]),
        .O(menuSelectPendingReg_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    menuSelectPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(menuSelectPendingReg_i_1_n_0),
        .Q(menuSelectPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h08AAFFFF08AA0000)) 
    moveLeftPendingReg_i_1
       (.I0(move_left),
        .I1(\stateCodeReg[0]_i_4_n_0 ),
        .I2(moveLeftPendingReg_i_2_n_0),
        .I3(tickGamePendingReg_i_3_n_0),
        .I4(moveLeftPendingReg),
        .I5(moveLeftPendingReg_reg_n_0),
        .O(moveLeftPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0002000000020002)) 
    moveLeftPendingReg_i_2
       (.I0(moveLeftPendingReg_reg_n_0),
        .I1(rotateCwPendingReg_reg_n_0),
        .I2(pauseTogglePendingReg_reg_n_0),
        .I3(hardDropPendingReg_reg_n_0),
        .I4(holdUsedReg_reg_0),
        .I5(holdSwapPendingReg_reg_n_0),
        .O(moveLeftPendingReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h303020203F3F2F20)) 
    moveLeftPendingReg_i_3
       (.I0(moveLeftPendingReg_i_2_n_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(tickGamePendingReg_i_5_n_0),
        .I3(holdSwapPendingReg_i_5_n_0),
        .I4(move_left),
        .I5(menuRightPendingReg_i_3_n_0),
        .O(moveLeftPendingReg));
  FDRE #(
    .INIT(1'b0)) 
    moveLeftPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(moveLeftPendingReg_i_1_n_0),
        .Q(moveLeftPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h08AAFFFF08AA0000)) 
    moveRightPendingReg_i_1
       (.I0(move_right),
        .I1(\stateCodeReg[0]_i_4_n_0 ),
        .I2(moveRightPendingReg_i_2_n_0),
        .I3(tickGamePendingReg_i_3_n_0),
        .I4(moveRightPendingReg),
        .I5(moveRightPendingReg_reg_n_0),
        .O(moveRightPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000010000)) 
    moveRightPendingReg_i_2
       (.I0(rotateCwPendingReg_reg_n_0),
        .I1(pauseTogglePendingReg_reg_n_0),
        .I2(hardDropPendingReg_reg_n_0),
        .I3(\checkModeReg[0]_i_3_n_0 ),
        .I4(moveRightPendingReg_reg_n_0),
        .I5(moveLeftPendingReg_reg_n_0),
        .O(moveRightPendingReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h00003232FFF03232)) 
    moveRightPendingReg_i_3
       (.I0(holdSwapPendingReg_i_5_n_0),
        .I1(menuRightPendingReg_i_3_n_0),
        .I2(move_right),
        .I3(moveRightPendingReg_i_2_n_0),
        .I4(tickGamePendingReg_i_5_n_0),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(moveRightPendingReg));
  FDRE #(
    .INIT(1'b0)) 
    moveRightPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(moveRightPendingReg_i_1_n_0),
        .Q(moveRightPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hFEAAFEFF02AA0200)) 
    pauseTogglePendingReg_i_1
       (.I0(pauseTogglePendingReg_i_2_n_0),
        .I1(pauseTogglePendingReg_i_3_n_0),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[0]),
        .I4(pauseTogglePendingReg_i_4_n_0),
        .I5(pauseTogglePendingReg_reg_n_0),
        .O(pauseTogglePendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h02020000A8FF0000)) 
    pauseTogglePendingReg_i_2
       (.I0(pauseTogglePendingReg_i_5_n_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(pauseTogglePendingReg_i_6_n_0),
        .I4(pause_toggle),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(pauseTogglePendingReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h55555155)) 
    pauseTogglePendingReg_i_3
       (.I0(pause_toggle),
        .I1(pauseTogglePendingReg_reg_n_0),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(pauseTogglePendingReg_i_3_n_0));
  LUT6 #(
    .INIT(64'h00030000FFFF1003)) 
    pauseTogglePendingReg_i_4
       (.I0(pauseTogglePendingReg_i_7_n_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(pause_toggle),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(pauseTogglePendingReg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair290" *) 
  LUT2 #(
    .INIT(4'h1)) 
    pauseTogglePendingReg_i_5
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .O(pauseTogglePendingReg_i_5_n_0));
  LUT6 #(
    .INIT(64'hACAFACAFACAFA0AF)) 
    pauseTogglePendingReg_i_6
       (.I0(pauseTogglePendingReg_i_8_n_0),
        .I1(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[1]),
        .I4(menuSelectPendingReg_reg_n_0),
        .I5(pauseTogglePendingReg_reg_n_0),
        .O(pauseTogglePendingReg_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT2 #(
    .INIT(4'h1)) 
    pauseTogglePendingReg_i_7
       (.I0(pauseTogglePendingReg_reg_n_0),
        .I1(menuSelectPendingReg_reg_n_0),
        .O(pauseTogglePendingReg_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    pauseTogglePendingReg_i_8
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(gamePhaseReg[2]),
        .I2(gamePhaseReg[1]),
        .I3(pauseTogglePendingReg_reg_n_0),
        .O(pauseTogglePendingReg_i_8_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pauseTogglePendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(pauseTogglePendingReg_i_1_n_0),
        .Q(pauseTogglePendingReg_reg_n_0),
        .R(rst));
  LUT5 #(
    .INIT(32'hF2220222)) 
    rotateCwPendingReg_i_1
       (.I0(rotate_cw),
        .I1(rotateCwPendingReg_i_2_n_0),
        .I2(rotateCwPendingReg_i_3_n_0),
        .I3(rotateCwPendingReg_i_4_n_0),
        .I4(rotateCwPendingReg_reg_n_0),
        .O(rotateCwPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFC03200003)) 
    rotateCwPendingReg_i_2
       (.I0(rotateCwPendingReg_i_5_n_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[2]),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(rotateCwPendingReg_i_2_n_0));
  LUT6 #(
    .INIT(64'hF0FFF0FFFFFFE0F6)) 
    rotateCwPendingReg_i_3
       (.I0(gamePhaseReg[2]),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(rotate_cw),
        .I4(gamePhaseReg[0]),
        .I5(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(rotateCwPendingReg_i_3_n_0));
  LUT6 #(
    .INIT(64'hF5F5F5F5FDFFFFFF)) 
    rotateCwPendingReg_i_4
       (.I0(rotateCwPendingReg_i_6_n_0),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[2]),
        .I4(rotateCwPendingReg_i_5_n_0),
        .I5(rotate_cw),
        .O(rotateCwPendingReg_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'h000D0000)) 
    rotateCwPendingReg_i_5
       (.I0(holdSwapPendingReg_reg_n_0),
        .I1(holdUsedReg_reg_0),
        .I2(pauseTogglePendingReg_reg_n_0),
        .I3(hardDropPendingReg_reg_n_0),
        .I4(rotateCwPendingReg_reg_n_0),
        .O(rotateCwPendingReg_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h2)) 
    rotateCwPendingReg_i_6
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(rotateCwPendingReg_i_6_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rotateCwPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(rotateCwPendingReg_i_1_n_0),
        .Q(rotateCwPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[0]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[0]_i_4_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[0] ),
        .O(\rowKeepReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair290" *) 
  LUT4 #(
    .INIT(16'hEAAA)) 
    \rowKeepReg[0]_i_2 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg[2]_i_8_n_0 ),
        .O(\rowKeepReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEF)) 
    \rowKeepReg[0]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(menuSelectPendingReg_reg_n_0),
        .I3(menuRightPendingReg_reg_n_0),
        .I4(menuLeftPendingReg_reg_n_0),
        .I5(menuChoiceReg_reg_0),
        .O(\rowKeepReg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    \rowKeepReg[0]_i_4 
       (.I0(\rowKeepReg[0]_i_6_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \rowKeepReg[0]_i_5 
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[2]),
        .O(\rowKeepReg[0]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair291" *) 
  LUT4 #(
    .INIT(16'h8015)) 
    \rowKeepReg[0]_i_6 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[1] ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .O(\rowKeepReg[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[10]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[10]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[10] ),
        .O(\rowKeepReg[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0040000000000000)) 
    \rowKeepReg[10]_i_2 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowKeepReg[6]_i_3_n_0 ),
        .O(\rowKeepReg[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[11]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[11]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[11] ),
        .O(\rowKeepReg[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \rowKeepReg[11]_i_2 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowKeepReg[6]_i_3_n_0 ),
        .O(\rowKeepReg[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[12]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[12]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[12] ),
        .O(\rowKeepReg[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \rowKeepReg[12]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowKeepReg[6]_i_3_n_0 ),
        .O(\rowKeepReg[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[13]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[13]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[13] ),
        .O(\rowKeepReg[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \rowKeepReg[13]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg[6]_i_3_n_0 ),
        .O(\rowKeepReg[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[14]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[14]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[14] ),
        .O(\rowKeepReg[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \rowKeepReg[14]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair292" *) 
  LUT4 #(
    .INIT(16'h402A)) 
    \rowKeepReg[14]_i_3 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[1] ),
        .I2(\rowScanReg_reg_n_0_[2] ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .O(\rowKeepReg[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[15]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[15]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[15] ),
        .O(\rowKeepReg[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rowKeepReg[15]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[16]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[16]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[16] ),
        .O(\rowKeepReg[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    \rowKeepReg[16]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[17]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[17]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[17] ),
        .O(\rowKeepReg[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    \rowKeepReg[17]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowScanReg_reg_n_0_[0] ),
        .O(\rowKeepReg[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[18]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[18]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[18] ),
        .O(\rowKeepReg[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    \rowKeepReg[18]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[19]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[19]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[19] ),
        .O(\rowKeepReg[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    \rowKeepReg[19]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[1]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[1]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[1] ),
        .O(\rowKeepReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    \rowKeepReg[1]_i_2 
       (.I0(\rowKeepReg[0]_i_6_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowScanReg_reg_n_0_[0] ),
        .O(\rowKeepReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[20]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[20]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[20] ),
        .O(\rowKeepReg[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \rowKeepReg[20]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[21]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[21]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[21] ),
        .O(\rowKeepReg[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \rowKeepReg[21]_i_2 
       (.I0(\rowKeepReg[14]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowScanReg_reg_n_0_[0] ),
        .O(\rowKeepReg[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[2]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[2]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[2] ),
        .O(\rowKeepReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    \rowKeepReg[2]_i_2 
       (.I0(\rowKeepReg[0]_i_6_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[3]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[3]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[3] ),
        .O(\rowKeepReg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    \rowKeepReg[3]_i_2 
       (.I0(\rowKeepReg[0]_i_6_n_0 ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[4]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[4]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[4] ),
        .O(\rowKeepReg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \rowKeepReg[4]_i_2 
       (.I0(\rowKeepReg[0]_i_6_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[5]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[5]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[5] ),
        .O(\rowKeepReg[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \rowKeepReg[5]_i_2 
       (.I0(\rowKeepReg[0]_i_6_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowScanReg_reg_n_0_[0] ),
        .O(\rowKeepReg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[6]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[6]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[6] ),
        .O(\rowKeepReg[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \rowKeepReg[6]_i_2 
       (.I0(\rowKeepReg[6]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair291" *) 
  LUT4 #(
    .INIT(16'h0078)) 
    \rowKeepReg[6]_i_3 
       (.I0(\rowScanReg_reg_n_0_[1] ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\rowScanReg_reg_n_0_[4] ),
        .O(\rowKeepReg[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[7]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[7]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[7] ),
        .O(\rowKeepReg[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rowKeepReg[7]_i_2 
       (.I0(\rowKeepReg[6]_i_3_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[2] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowScanReg_reg_n_0_[1] ),
        .O(\rowKeepReg[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[8]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[8]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[8] ),
        .O(\rowKeepReg[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000000)) 
    \rowKeepReg[8]_i_2 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowKeepReg[6]_i_3_n_0 ),
        .O(\rowKeepReg[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAABABBBBAA8A8888)) 
    \rowKeepReg[9]_i_1 
       (.I0(\rowKeepReg[0]_i_2_n_0 ),
        .I1(\clearedRowsReg[4]_i_3_n_0 ),
        .I2(\rowKeepReg[0]_i_3_n_0 ),
        .I3(\rowKeepReg[9]_i_2_n_0 ),
        .I4(\rowKeepReg[0]_i_5_n_0 ),
        .I5(\rowKeepReg_reg_n_0_[9] ),
        .O(\rowKeepReg[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0040000000000000)) 
    \rowKeepReg[9]_i_2 
       (.I0(\rowScanReg_reg_n_0_[2] ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg[6]_i_3_n_0 ),
        .O(\rowKeepReg[9]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[0]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[10]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[11]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[12]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[12] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[13]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[14]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[15]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[16]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[16] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[17]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[17] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[18]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[18] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[19]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[19] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[1]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[20]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[20] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[21]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[21] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[2]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[3]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[4]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[5]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[6]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[7]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[8]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[8] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowKeepReg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\rowKeepReg[9]_i_1_n_0 ),
        .Q(\rowKeepReg_reg_n_0_[9] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT4 #(
    .INIT(16'h07FF)) 
    \rowScanReg[0]_i_1 
       (.I0(gamePhaseReg[2]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .O(\rowScanReg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h90009009)) 
    \rowScanReg[1]_i_1 
       (.I0(\rowScanReg_reg_n_0_[1] ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(\rowScanReg[4]_i_4_n_0 ),
        .O(\rowScanReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF07070707FF)) 
    \rowScanReg[2]_i_1 
       (.I0(gamePhaseReg[2]),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(\rowScanReg_reg_n_0_[0] ),
        .I4(\rowScanReg_reg_n_0_[1] ),
        .I5(\rowScanReg_reg_n_0_[2] ),
        .O(\rowScanReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT5 #(
    .INIT(32'h0000FE01)) 
    \rowScanReg[3]_i_1 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowScanReg_reg_n_0_[3] ),
        .I4(\rowScanReg[3]_i_2_n_0 ),
        .O(\rowScanReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair293" *) 
  LUT4 #(
    .INIT(16'hCFFE)) 
    \rowScanReg[3]_i_2 
       (.I0(\rowScanReg[4]_i_4_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[0]),
        .O(\rowScanReg[3]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \rowScanReg[4]_i_1 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(\rowScanReg[4]_i_3_n_0 ),
        .O(rowScanReg));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'h0BBBFFFF)) 
    \rowScanReg[4]_i_2 
       (.I0(\rowScanReg[4]_i_4_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(\rowScanReg[4]_i_5_n_0 ),
        .O(\rowScanReg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFF3F0AFFF03F0AF)) 
    \rowScanReg[4]_i_3 
       (.I0(p_0_in),
        .I1(\lockIndexReg[3]_i_3_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[0]),
        .I5(\rowScanReg[4]_i_4_n_0 ),
        .O(\rowScanReg[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \rowScanReg[4]_i_4 
       (.I0(\rowScanReg_reg_n_0_[0] ),
        .I1(\rowScanReg_reg_n_0_[4] ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .O(\rowScanReg[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h55555556)) 
    \rowScanReg[4]_i_5 
       (.I0(\rowScanReg_reg_n_0_[4] ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .O(\rowScanReg[4]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rowScanReg_reg[0] 
       (.C(clk),
        .CE(rowScanReg),
        .D(\rowScanReg[0]_i_1_n_0 ),
        .Q(\rowScanReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowScanReg_reg[1] 
       (.C(clk),
        .CE(rowScanReg),
        .D(\rowScanReg[1]_i_1_n_0 ),
        .Q(\rowScanReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowScanReg_reg[2] 
       (.C(clk),
        .CE(rowScanReg),
        .D(\rowScanReg[2]_i_1_n_0 ),
        .Q(\rowScanReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowScanReg_reg[3] 
       (.C(clk),
        .CE(rowScanReg),
        .D(\rowScanReg[3]_i_1_n_0 ),
        .Q(\rowScanReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowScanReg_reg[4] 
       (.C(clk),
        .CE(rowScanReg),
        .D(\rowScanReg[4]_i_2_n_0 ),
        .Q(\rowScanReg_reg_n_0_[4] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair295" *) 
  LUT4 #(
    .INIT(16'h0507)) 
    \rowWriteReg[0]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(\rowWriteReg[0]_i_2_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(\rowWriteReg_reg_n_0_[0] ),
        .O(\rowWriteReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \rowWriteReg[0]_i_2 
       (.I0(\rowWriteReg_reg_n_0_[3] ),
        .I1(\rowWriteReg_reg_n_0_[2] ),
        .I2(\rowWriteReg_reg_n_0_[0] ),
        .I3(\rowWriteReg_reg_n_0_[1] ),
        .I4(\rowWriteReg_reg_n_0_[4] ),
        .O(\rowWriteReg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF0000000000FE00)) 
    \rowWriteReg[1]_i_1 
       (.I0(\rowWriteReg_reg_n_0_[3] ),
        .I1(\rowWriteReg_reg_n_0_[2] ),
        .I2(\rowWriteReg_reg_n_0_[4] ),
        .I3(\stateCodeReg[0]_i_4_n_0 ),
        .I4(\rowWriteReg_reg_n_0_[1] ),
        .I5(\rowWriteReg_reg_n_0_[0] ),
        .O(\rowWriteReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000005FF55DF5)) 
    \rowWriteReg[2]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(\rowWriteReg_reg_n_0_[3] ),
        .I2(\rowWriteReg_reg_n_0_[2] ),
        .I3(\rowWriteReg[4]_i_5_n_0 ),
        .I4(\rowWriteReg_reg_n_0_[4] ),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\rowWriteReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCCCCCCC000000008)) 
    \rowWriteReg[3]_i_1 
       (.I0(\rowWriteReg_reg_n_0_[4] ),
        .I1(\stateCodeReg[0]_i_4_n_0 ),
        .I2(\rowWriteReg_reg_n_0_[1] ),
        .I3(\rowWriteReg_reg_n_0_[0] ),
        .I4(\rowWriteReg_reg_n_0_[2] ),
        .I5(\rowWriteReg_reg_n_0_[3] ),
        .O(\rowWriteReg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00006745)) 
    \rowWriteReg[4]_i_1 
       (.I0(gamePhaseReg[0]),
        .I1(gamePhaseReg[1]),
        .I2(p_0_in),
        .I3(\rowWriteReg[4]_i_3_n_0 ),
        .I4(\rowWriteReg[4]_i_4_n_0 ),
        .O(rowWriteReg));
  LUT2 #(
    .INIT(4'h9)) 
    \rowWriteReg[4]_i_10 
       (.I0(\rowScanReg_reg_n_0_[1] ),
        .I1(\rowScanReg_reg_n_0_[2] ),
        .O(\rowWriteReg[4]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rowWriteReg[4]_i_11 
       (.I0(\rowKeepReg_reg_n_0_[11] ),
        .I1(\rowKeepReg_reg_n_0_[10] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowKeepReg_reg_n_0_[13] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg_reg_n_0_[12] ),
        .O(\rowWriteReg[4]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rowWriteReg[4]_i_12 
       (.I0(\rowKeepReg_reg_n_0_[7] ),
        .I1(\rowKeepReg_reg_n_0_[6] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowKeepReg_reg_n_0_[9] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg_reg_n_0_[8] ),
        .O(\rowWriteReg[4]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rowWriteReg[4]_i_13 
       (.I0(\rowKeepReg_reg_n_0_[19] ),
        .I1(\rowKeepReg_reg_n_0_[18] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowKeepReg_reg_n_0_[21] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg_reg_n_0_[20] ),
        .O(\rowWriteReg[4]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rowWriteReg[4]_i_14 
       (.I0(\rowKeepReg_reg_n_0_[15] ),
        .I1(\rowKeepReg_reg_n_0_[14] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowKeepReg_reg_n_0_[17] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg_reg_n_0_[16] ),
        .O(\rowWriteReg[4]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFF75555)) 
    \rowWriteReg[4]_i_2 
       (.I0(gamePhaseReg[0]),
        .I1(\rowWriteReg[4]_i_5_n_0 ),
        .I2(\rowWriteReg_reg_n_0_[2] ),
        .I3(\rowWriteReg_reg_n_0_[3] ),
        .I4(\rowWriteReg_reg_n_0_[4] ),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\rowWriteReg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hBEBB8EB8B28B8288)) 
    \rowWriteReg[4]_i_3 
       (.I0(\rowWriteReg[4]_i_6_n_0 ),
        .I1(\rowScanReg_reg_n_0_[4] ),
        .I2(\rowScanReg_reg_n_0_[3] ),
        .I3(\lockBoardReg[149]_i_5_n_0 ),
        .I4(\rowWriteReg_reg[4]_i_7_n_0 ),
        .I5(\rowWriteReg_reg[4]_i_8_n_0 ),
        .O(\rowWriteReg[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT5 #(
    .INIT(32'hFFF3F7FF)) 
    \rowWriteReg[4]_i_4 
       (.I0(\rowScanReg[4]_i_4_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[2]),
        .O(\rowWriteReg[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair316" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rowWriteReg[4]_i_5 
       (.I0(\rowWriteReg_reg_n_0_[0] ),
        .I1(\rowWriteReg_reg_n_0_[1] ),
        .O(\rowWriteReg[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB8FFFFB8B80000B8)) 
    \rowWriteReg[4]_i_6 
       (.I0(\rowKeepReg_reg_n_0_[1] ),
        .I1(\rowScanReg_reg_n_0_[0] ),
        .I2(\rowKeepReg_reg_n_0_[0] ),
        .I3(\rowScanReg_reg_n_0_[1] ),
        .I4(\rowScanReg_reg_n_0_[2] ),
        .I5(\rowWriteReg[4]_i_9_n_0 ),
        .O(\rowWriteReg[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rowWriteReg[4]_i_9 
       (.I0(\rowKeepReg_reg_n_0_[3] ),
        .I1(\rowKeepReg_reg_n_0_[2] ),
        .I2(\rowScanReg_reg_n_0_[1] ),
        .I3(\rowKeepReg_reg_n_0_[5] ),
        .I4(\rowScanReg_reg_n_0_[0] ),
        .I5(\rowKeepReg_reg_n_0_[4] ),
        .O(\rowWriteReg[4]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rowWriteReg_reg[0] 
       (.C(clk),
        .CE(rowWriteReg),
        .D(\rowWriteReg[0]_i_1_n_0 ),
        .Q(\rowWriteReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowWriteReg_reg[1] 
       (.C(clk),
        .CE(rowWriteReg),
        .D(\rowWriteReg[1]_i_1_n_0 ),
        .Q(\rowWriteReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowWriteReg_reg[2] 
       (.C(clk),
        .CE(rowWriteReg),
        .D(\rowWriteReg[2]_i_1_n_0 ),
        .Q(\rowWriteReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowWriteReg_reg[3] 
       (.C(clk),
        .CE(rowWriteReg),
        .D(\rowWriteReg[3]_i_1_n_0 ),
        .Q(\rowWriteReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rowWriteReg_reg[4] 
       (.C(clk),
        .CE(rowWriteReg),
        .D(\rowWriteReg[4]_i_2_n_0 ),
        .Q(\rowWriteReg_reg_n_0_[4] ),
        .R(rst));
  MUXF7 \rowWriteReg_reg[4]_i_7 
       (.I0(\rowWriteReg[4]_i_11_n_0 ),
        .I1(\rowWriteReg[4]_i_12_n_0 ),
        .O(\rowWriteReg_reg[4]_i_7_n_0 ),
        .S(\rowWriteReg[4]_i_10_n_0 ));
  MUXF7 \rowWriteReg_reg[4]_i_8 
       (.I0(\rowWriteReg[4]_i_13_n_0 ),
        .I1(\rowWriteReg[4]_i_14_n_0 ),
        .O(\rowWriteReg_reg[4]_i_8_n_0 ),
        .S(\rowWriteReg[4]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[0]_i_1 
       (.I0(scoreAddReg0[0]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[0] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[10]_i_1 
       (.I0(scoreAddReg0[10]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[10] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[11]_i_1 
       (.I0(scoreAddReg0[11]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[11] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[11]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[11]_i_3 
       (.I0(\scoreAddReg_reg_n_0_[9] ),
        .I1(\scoreBaseReg_reg_n_0_[9] ),
        .O(\scoreAddReg[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[11]_i_4 
       (.I0(\scoreAddReg_reg_n_0_[8] ),
        .I1(\scoreBaseReg_reg_n_0_[8] ),
        .O(\scoreAddReg[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[12]_i_1 
       (.I0(scoreAddReg0[12]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[12] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[13]_i_1 
       (.I0(scoreAddReg0[13]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[13] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[14]_i_1 
       (.I0(scoreAddReg0[14]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[14] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0100000001010101)) 
    \scoreAddReg[15]_i_1 
       (.I0(\scoreAddReg[15]_i_3_n_0 ),
        .I1(gamePhaseReg[4]),
        .I2(\scoreAddReg[15]_i_4_n_0 ),
        .I3(\scoreAddReg[15]_i_5_n_0 ),
        .I4(gamePhaseReg[1]),
        .I5(gamePhaseReg[0]),
        .O(scoreAddReg));
  LUT2 #(
    .INIT(4'h7)) 
    \scoreAddReg[15]_i_11 
       (.I0(\scoreAddReg_reg_n_0_[14] ),
        .I1(\scoreAddReg_reg_n_0_[15] ),
        .O(\scoreAddReg[15]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \scoreAddReg[15]_i_12 
       (.I0(\scoreAddReg_reg_n_0_[12] ),
        .I1(\scoreAddReg_reg_n_0_[13] ),
        .O(\scoreAddReg[15]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \scoreAddReg[15]_i_13 
       (.I0(\scoreAddReg_reg_n_0_[10] ),
        .I1(\scoreAddReg_reg_n_0_[11] ),
        .O(\scoreAddReg[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h1117)) 
    \scoreAddReg[15]_i_14 
       (.I0(\scoreAddReg_reg_n_0_[9] ),
        .I1(\scoreBaseReg_reg_n_0_[9] ),
        .I2(\scoreAddReg_reg_n_0_[8] ),
        .I3(\scoreBaseReg_reg_n_0_[8] ),
        .O(\scoreAddReg[15]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \scoreAddReg[15]_i_15 
       (.I0(\scoreAddReg_reg_n_0_[15] ),
        .I1(\scoreAddReg_reg_n_0_[14] ),
        .O(\scoreAddReg[15]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \scoreAddReg[15]_i_16 
       (.I0(\scoreAddReg_reg_n_0_[13] ),
        .I1(\scoreAddReg_reg_n_0_[12] ),
        .O(\scoreAddReg[15]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \scoreAddReg[15]_i_17 
       (.I0(\scoreAddReg_reg_n_0_[11] ),
        .I1(\scoreAddReg_reg_n_0_[10] ),
        .O(\scoreAddReg[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreAddReg[15]_i_18 
       (.I0(\scoreBaseReg_reg_n_0_[9] ),
        .I1(\scoreAddReg_reg_n_0_[9] ),
        .I2(\scoreBaseReg_reg_n_0_[8] ),
        .I3(\scoreAddReg_reg_n_0_[8] ),
        .O(\scoreAddReg[15]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h1117)) 
    \scoreAddReg[15]_i_19 
       (.I0(\scoreAddReg_reg_n_0_[7] ),
        .I1(\scoreBaseReg_reg_n_0_[7] ),
        .I2(\scoreAddReg_reg_n_0_[6] ),
        .I3(\scoreBaseReg_reg_n_0_[6] ),
        .O(\scoreAddReg[15]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[15]_i_2 
       (.I0(scoreAddReg0[15]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[15] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h1117)) 
    \scoreAddReg[15]_i_20 
       (.I0(\scoreAddReg_reg_n_0_[5] ),
        .I1(\scoreBaseReg_reg_n_0_[5] ),
        .I2(\scoreAddReg_reg_n_0_[4] ),
        .I3(\scoreBaseReg_reg_n_0_[7] ),
        .O(\scoreAddReg[15]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h1117)) 
    \scoreAddReg[15]_i_21 
       (.I0(\scoreAddReg_reg_n_0_[3] ),
        .I1(\scoreBaseReg_reg_n_0_[3] ),
        .I2(\scoreAddReg_reg_n_0_[2] ),
        .I3(\scoreBaseReg_reg_n_0_[2] ),
        .O(\scoreAddReg[15]_i_21_n_0 ));
  LUT3 #(
    .INIT(8'h07)) 
    \scoreAddReg[15]_i_22 
       (.I0(\scoreAddReg_reg_n_0_[1] ),
        .I1(\scoreAddReg_reg_n_0_[0] ),
        .I2(\scoreBaseReg_reg_n_0_[0] ),
        .O(\scoreAddReg[15]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreAddReg[15]_i_23 
       (.I0(\scoreBaseReg_reg_n_0_[7] ),
        .I1(\scoreAddReg_reg_n_0_[7] ),
        .I2(\scoreBaseReg_reg_n_0_[6] ),
        .I3(\scoreAddReg_reg_n_0_[6] ),
        .O(\scoreAddReg[15]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreAddReg[15]_i_24 
       (.I0(\scoreBaseReg_reg_n_0_[5] ),
        .I1(\scoreAddReg_reg_n_0_[5] ),
        .I2(\scoreBaseReg_reg_n_0_[7] ),
        .I3(\scoreAddReg_reg_n_0_[4] ),
        .O(\scoreAddReg[15]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreAddReg[15]_i_25 
       (.I0(\scoreBaseReg_reg_n_0_[3] ),
        .I1(\scoreAddReg_reg_n_0_[3] ),
        .I2(\scoreBaseReg_reg_n_0_[2] ),
        .I3(\scoreAddReg_reg_n_0_[2] ),
        .O(\scoreAddReg[15]_i_25_n_0 ));
  LUT3 #(
    .INIT(8'h24)) 
    \scoreAddReg[15]_i_26 
       (.I0(\scoreAddReg_reg_n_0_[1] ),
        .I1(\scoreBaseReg_reg_n_0_[0] ),
        .I2(\scoreAddReg_reg_n_0_[0] ),
        .O(\scoreAddReg[15]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT3 #(
    .INIT(8'h7E)) 
    \scoreAddReg[15]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[2]),
        .O(\scoreAddReg[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h55545555)) 
    \scoreAddReg[15]_i_4 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(menuChoiceReg_reg_0),
        .I2(menuLeftPendingReg_reg_n_0),
        .I3(menuRightPendingReg_reg_n_0),
        .I4(menuSelectPendingReg_reg_n_0),
        .O(\scoreAddReg[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5555555555555554)) 
    \scoreAddReg[15]_i_5 
       (.I0(\scoreAddReg[15]_i_8_n_0 ),
        .I1(\scoreAddReg[15]_i_9_n_0 ),
        .I2(\scoreBaseReg_reg_n_0_[7] ),
        .I3(\scoreBaseReg_reg_n_0_[8] ),
        .I4(\scoreBaseReg_reg_n_0_[5] ),
        .I5(\scoreBaseReg_reg_n_0_[6] ),
        .O(\scoreAddReg[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \scoreAddReg[15]_i_8 
       (.I0(scoreRepeatReg[3]),
        .I1(scoreRepeatReg[4]),
        .I2(scoreRepeatReg[2]),
        .I3(scoreRepeatReg[1]),
        .I4(scoreRepeatReg[0]),
        .O(\scoreAddReg[15]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \scoreAddReg[15]_i_9 
       (.I0(\scoreBaseReg_reg_n_0_[9] ),
        .I1(\scoreBaseReg_reg_n_0_[0] ),
        .I2(\scoreBaseReg_reg_n_0_[2] ),
        .I3(\scoreBaseReg_reg_n_0_[3] ),
        .O(\scoreAddReg[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[1]_i_1 
       (.I0(scoreAddReg0[1]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[1] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[2]_i_1 
       (.I0(scoreAddReg0[2]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[2] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[3]_i_1 
       (.I0(scoreAddReg0[3]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[3] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[3]_i_3 
       (.I0(\scoreAddReg_reg_n_0_[3] ),
        .I1(\scoreBaseReg_reg_n_0_[3] ),
        .O(\scoreAddReg[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[3]_i_4 
       (.I0(\scoreAddReg_reg_n_0_[2] ),
        .I1(\scoreBaseReg_reg_n_0_[2] ),
        .O(\scoreAddReg[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[3]_i_5 
       (.I0(\scoreAddReg_reg_n_0_[1] ),
        .I1(\scoreBaseReg_reg_n_0_[0] ),
        .O(\scoreAddReg[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[3]_i_6 
       (.I0(\scoreAddReg_reg_n_0_[0] ),
        .I1(\scoreBaseReg_reg_n_0_[0] ),
        .O(\scoreAddReg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[4]_i_1 
       (.I0(scoreAddReg0[4]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[4] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[5]_i_1 
       (.I0(scoreAddReg0[5]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[5] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[6]_i_1 
       (.I0(scoreAddReg0[6]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[6] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[7]_i_1 
       (.I0(scoreAddReg0[7]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[7] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[7]_i_3 
       (.I0(\scoreAddReg_reg_n_0_[7] ),
        .I1(\scoreBaseReg_reg_n_0_[7] ),
        .O(\scoreAddReg[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[7]_i_4 
       (.I0(\scoreAddReg_reg_n_0_[6] ),
        .I1(\scoreBaseReg_reg_n_0_[6] ),
        .O(\scoreAddReg[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[7]_i_5 
       (.I0(\scoreAddReg_reg_n_0_[5] ),
        .I1(\scoreBaseReg_reg_n_0_[5] ),
        .O(\scoreAddReg[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreAddReg[7]_i_6 
       (.I0(\scoreAddReg_reg_n_0_[4] ),
        .I1(\scoreBaseReg_reg_n_0_[7] ),
        .O(\scoreAddReg[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[8]_i_1 
       (.I0(scoreAddReg0[8]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[8] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0FFFFBFB00000)) 
    \scoreAddReg[9]_i_1 
       (.I0(scoreAddReg0[9]),
        .I1(scoreAddReg1),
        .I2(gamePhaseReg[0]),
        .I3(\hardDropBonusReg_reg_n_0_[9] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreAddReg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[0] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[0]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[10] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[10]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[11] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[11]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[11] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreAddReg_reg[11]_i_2 
       (.CI(\scoreAddReg_reg[7]_i_2_n_0 ),
        .CO({\scoreAddReg_reg[11]_i_2_n_0 ,\scoreAddReg_reg[11]_i_2_n_1 ,\scoreAddReg_reg[11]_i_2_n_2 ,\scoreAddReg_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\scoreAddReg_reg_n_0_[9] ,\scoreAddReg_reg_n_0_[8] }),
        .O(scoreAddReg0[11:8]),
        .S({\scoreAddReg_reg_n_0_[11] ,\scoreAddReg_reg_n_0_[10] ,\scoreAddReg[11]_i_3_n_0 ,\scoreAddReg[11]_i_4_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[12] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[12]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[12] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[13] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[13]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[14] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[14]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[15] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[15]_i_2_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[15] ),
        .R(rst));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \scoreAddReg_reg[15]_i_10 
       (.CI(1'b0),
        .CO({\scoreAddReg_reg[15]_i_10_n_0 ,\scoreAddReg_reg[15]_i_10_n_1 ,\scoreAddReg_reg[15]_i_10_n_2 ,\scoreAddReg_reg[15]_i_10_n_3 }),
        .CYINIT(1'b1),
        .DI({\scoreAddReg[15]_i_19_n_0 ,\scoreAddReg[15]_i_20_n_0 ,\scoreAddReg[15]_i_21_n_0 ,\scoreAddReg[15]_i_22_n_0 }),
        .O(\NLW_scoreAddReg_reg[15]_i_10_O_UNCONNECTED [3:0]),
        .S({\scoreAddReg[15]_i_23_n_0 ,\scoreAddReg[15]_i_24_n_0 ,\scoreAddReg[15]_i_25_n_0 ,\scoreAddReg[15]_i_26_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreAddReg_reg[15]_i_6 
       (.CI(\scoreAddReg_reg[11]_i_2_n_0 ),
        .CO({\NLW_scoreAddReg_reg[15]_i_6_CO_UNCONNECTED [3],\scoreAddReg_reg[15]_i_6_n_1 ,\scoreAddReg_reg[15]_i_6_n_2 ,\scoreAddReg_reg[15]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(scoreAddReg0[15:12]),
        .S({\scoreAddReg_reg_n_0_[15] ,\scoreAddReg_reg_n_0_[14] ,\scoreAddReg_reg_n_0_[13] ,\scoreAddReg_reg_n_0_[12] }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \scoreAddReg_reg[15]_i_7 
       (.CI(\scoreAddReg_reg[15]_i_10_n_0 ),
        .CO({scoreAddReg1,\scoreAddReg_reg[15]_i_7_n_1 ,\scoreAddReg_reg[15]_i_7_n_2 ,\scoreAddReg_reg[15]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({\scoreAddReg[15]_i_11_n_0 ,\scoreAddReg[15]_i_12_n_0 ,\scoreAddReg[15]_i_13_n_0 ,\scoreAddReg[15]_i_14_n_0 }),
        .O(\NLW_scoreAddReg_reg[15]_i_7_O_UNCONNECTED [3:0]),
        .S({\scoreAddReg[15]_i_15_n_0 ,\scoreAddReg[15]_i_16_n_0 ,\scoreAddReg[15]_i_17_n_0 ,\scoreAddReg[15]_i_18_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[1] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[1]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[2] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[2]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[3] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[3]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[3] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreAddReg_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\scoreAddReg_reg[3]_i_2_n_0 ,\scoreAddReg_reg[3]_i_2_n_1 ,\scoreAddReg_reg[3]_i_2_n_2 ,\scoreAddReg_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\scoreAddReg_reg_n_0_[3] ,\scoreAddReg_reg_n_0_[2] ,\scoreAddReg_reg_n_0_[1] ,\scoreAddReg_reg_n_0_[0] }),
        .O(scoreAddReg0[3:0]),
        .S({\scoreAddReg[3]_i_3_n_0 ,\scoreAddReg[3]_i_4_n_0 ,\scoreAddReg[3]_i_5_n_0 ,\scoreAddReg[3]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[4] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[4]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[4] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[5] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[5]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[6] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[6]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[7] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[7]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[7] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreAddReg_reg[7]_i_2 
       (.CI(\scoreAddReg_reg[3]_i_2_n_0 ),
        .CO({\scoreAddReg_reg[7]_i_2_n_0 ,\scoreAddReg_reg[7]_i_2_n_1 ,\scoreAddReg_reg[7]_i_2_n_2 ,\scoreAddReg_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\scoreAddReg_reg_n_0_[7] ,\scoreAddReg_reg_n_0_[6] ,\scoreAddReg_reg_n_0_[5] ,\scoreAddReg_reg_n_0_[4] }),
        .O(scoreAddReg0[7:4]),
        .S({\scoreAddReg[7]_i_3_n_0 ,\scoreAddReg[7]_i_4_n_0 ,\scoreAddReg[7]_i_5_n_0 ,\scoreAddReg[7]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[8] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[8]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[8] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreAddReg_reg[9] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreAddReg[9]_i_1_n_0 ),
        .Q(\scoreAddReg_reg_n_0_[9] ),
        .R(rst));
  LUT2 #(
    .INIT(4'h2)) 
    \scoreBaseReg[0]_i_1 
       (.I0(menuChoiceReg_reg_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\scoreBaseReg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair299" *) 
  LUT4 #(
    .INIT(16'hBBBA)) 
    \scoreBaseReg[2]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\scoreBaseReg[7]_i_2_n_0 ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[0] ),
        .O(\scoreBaseReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair300" *) 
  LUT4 #(
    .INIT(16'hAABA)) 
    \scoreBaseReg[3]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\scoreBaseReg[7]_i_2_n_0 ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[0] ),
        .O(\scoreBaseReg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAABBAAAAAABEAAAA)) 
    \scoreBaseReg[5]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[2] ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\scoreBaseReg[5]_i_2_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\scoreBaseReg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \scoreBaseReg[5]_i_2 
       (.I0(\clearedRowsReg_reg_n_0_[3] ),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .O(\scoreBaseReg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAABAAAAAAAAAAAA)) 
    \scoreBaseReg[6]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[3] ),
        .I2(\clearedRowsReg_reg_n_0_[4] ),
        .I3(\clearedRowsReg_reg_n_0_[2] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I5(\clearedRowsReg_reg_n_0_[0] ),
        .O(\scoreBaseReg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair299" *) 
  LUT4 #(
    .INIT(16'hF2F0)) 
    \scoreBaseReg[7]_i_1 
       (.I0(\clearedRowsReg_reg_n_0_[0] ),
        .I1(\scoreBaseReg[7]_i_2_n_0 ),
        .I2(\scoreBaseReg[0]_i_1_n_0 ),
        .I3(\clearedRowsReg_reg_n_0_[1] ),
        .O(\scoreBaseReg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT4 #(
    .INIT(16'hFEFF)) 
    \scoreBaseReg[7]_i_2 
       (.I0(\clearedRowsReg_reg_n_0_[3] ),
        .I1(\clearedRowsReg_reg_n_0_[4] ),
        .I2(\clearedRowsReg_reg_n_0_[2] ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(\scoreBaseReg[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair300" *) 
  LUT4 #(
    .INIT(16'hBABB)) 
    \scoreBaseReg[8]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\scoreBaseReg[8]_i_2_n_0 ),
        .I2(\clearedRowsReg_reg_n_0_[1] ),
        .I3(\clearedRowsReg_reg_n_0_[0] ),
        .O(\scoreBaseReg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT5 #(
    .INIT(32'hFFF9FFFF)) 
    \scoreBaseReg[8]_i_2 
       (.I0(\clearedRowsReg_reg_n_0_[2] ),
        .I1(\clearedRowsReg_reg_n_0_[1] ),
        .I2(\clearedRowsReg_reg_n_0_[3] ),
        .I3(\clearedRowsReg_reg_n_0_[4] ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .O(\scoreBaseReg[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAEAAA)) 
    \scoreBaseReg[9]_i_1 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\clearedRowsReg_reg_n_0_[2] ),
        .I2(\scoreBaseReg[9]_i_2_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I4(\clearedRowsReg_reg_n_0_[4] ),
        .I5(\clearedRowsReg_reg_n_0_[3] ),
        .O(\scoreBaseReg[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair346" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \scoreBaseReg[9]_i_2 
       (.I0(\clearedRowsReg_reg_n_0_[1] ),
        .I1(\clearedRowsReg_reg_n_0_[0] ),
        .O(\scoreBaseReg[9]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[0] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[0]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[2] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[2]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[3] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[3]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[5] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[5]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[6] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[6]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[7] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[7]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[8] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[8]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[8] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreBaseReg_reg[9] 
       (.C(clk),
        .CE(linesReg),
        .D(\scoreBaseReg[9]_i_1_n_0 ),
        .Q(\scoreBaseReg_reg_n_0_[9] ),
        .R(rst));
  LUT6 #(
    .INIT(64'hE0EFEFEFE0E0EFE0)) 
    \scoreReg[0]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(score_out[0]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[10]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[10]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[10]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[11]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[11]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[11]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[11]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[11]_i_3 
       (.I0(score_out[11]),
        .I1(\scoreAddReg_reg_n_0_[11] ),
        .O(\scoreReg[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[11]_i_4 
       (.I0(score_out[10]),
        .I1(\scoreAddReg_reg_n_0_[10] ),
        .O(\scoreReg[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[11]_i_5 
       (.I0(score_out[9]),
        .I1(\scoreAddReg_reg_n_0_[9] ),
        .O(\scoreReg[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[11]_i_6 
       (.I0(score_out[8]),
        .I1(\scoreAddReg_reg_n_0_[8] ),
        .O(\scoreReg[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[12]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[12]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[12]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[13]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[13]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[13]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[14]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[14]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[14]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAEAAAAAAAAAA)) 
    \scoreReg[15]_i_1 
       (.I0(\stateCodeReg[0]_i_2_n_0 ),
        .I1(\activeRotationReg[1]_i_3_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(\activeYReg[3]_i_3_n_0 ),
        .I4(\scoreReg[15]_i_3_n_0 ),
        .I5(\scoreReg[15]_i_4_n_0 ),
        .O(scoreReg));
  LUT4 #(
    .INIT(16'hF880)) 
    \scoreReg[15]_i_11 
       (.I0(\scoreAddReg_reg_n_0_[14] ),
        .I1(score_out[14]),
        .I2(\scoreAddReg_reg_n_0_[15] ),
        .I3(score_out[15]),
        .O(\scoreReg[15]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_12 
       (.I0(\scoreAddReg_reg_n_0_[13] ),
        .I1(score_out[13]),
        .I2(\scoreAddReg_reg_n_0_[12] ),
        .I3(score_out[12]),
        .O(\scoreReg[15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_13 
       (.I0(\scoreAddReg_reg_n_0_[11] ),
        .I1(score_out[11]),
        .I2(\scoreAddReg_reg_n_0_[10] ),
        .I3(score_out[10]),
        .O(\scoreReg[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_14 
       (.I0(\scoreAddReg_reg_n_0_[9] ),
        .I1(score_out[9]),
        .I2(\scoreAddReg_reg_n_0_[8] ),
        .I3(score_out[8]),
        .O(\scoreReg[15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_15 
       (.I0(score_out[15]),
        .I1(\scoreAddReg_reg_n_0_[15] ),
        .I2(score_out[14]),
        .I3(\scoreAddReg_reg_n_0_[14] ),
        .O(\scoreReg[15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_16 
       (.I0(score_out[13]),
        .I1(\scoreAddReg_reg_n_0_[13] ),
        .I2(score_out[12]),
        .I3(\scoreAddReg_reg_n_0_[12] ),
        .O(\scoreReg[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_17 
       (.I0(score_out[11]),
        .I1(\scoreAddReg_reg_n_0_[11] ),
        .I2(score_out[10]),
        .I3(\scoreAddReg_reg_n_0_[10] ),
        .O(\scoreReg[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_18 
       (.I0(score_out[9]),
        .I1(\scoreAddReg_reg_n_0_[9] ),
        .I2(score_out[8]),
        .I3(\scoreAddReg_reg_n_0_[8] ),
        .O(\scoreReg[15]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[15]_i_19 
       (.I0(\scoreAddReg_reg_n_0_[15] ),
        .I1(score_out[15]),
        .O(\scoreReg[15]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[15]_i_2 
       (.I0(scoreReg1),
        .I1(scoreReg0[15]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[15]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[15]_i_20 
       (.I0(score_out[14]),
        .I1(\scoreAddReg_reg_n_0_[14] ),
        .O(\scoreReg[15]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[15]_i_21 
       (.I0(score_out[13]),
        .I1(\scoreAddReg_reg_n_0_[13] ),
        .O(\scoreReg[15]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[15]_i_22 
       (.I0(score_out[12]),
        .I1(\scoreAddReg_reg_n_0_[12] ),
        .O(\scoreReg[15]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \scoreReg[15]_i_23 
       (.I0(score_out[10]),
        .I1(score_out[4]),
        .I2(score_out[8]),
        .I3(score_out[2]),
        .O(\scoreReg[15]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_24 
       (.I0(\scoreAddReg_reg_n_0_[7] ),
        .I1(score_out[7]),
        .I2(\scoreAddReg_reg_n_0_[6] ),
        .I3(score_out[6]),
        .O(\scoreReg[15]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_25 
       (.I0(\scoreAddReg_reg_n_0_[5] ),
        .I1(score_out[5]),
        .I2(\scoreAddReg_reg_n_0_[4] ),
        .I3(score_out[4]),
        .O(\scoreReg[15]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_26 
       (.I0(\scoreAddReg_reg_n_0_[3] ),
        .I1(score_out[3]),
        .I2(\scoreAddReg_reg_n_0_[2] ),
        .I3(score_out[2]),
        .O(\scoreReg[15]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \scoreReg[15]_i_27 
       (.I0(\scoreAddReg_reg_n_0_[1] ),
        .I1(score_out[1]),
        .I2(score_out[0]),
        .I3(\scoreAddReg_reg_n_0_[0] ),
        .O(\scoreReg[15]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_28 
       (.I0(score_out[7]),
        .I1(\scoreAddReg_reg_n_0_[7] ),
        .I2(score_out[6]),
        .I3(\scoreAddReg_reg_n_0_[6] ),
        .O(\scoreReg[15]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_29 
       (.I0(score_out[5]),
        .I1(\scoreAddReg_reg_n_0_[5] ),
        .I2(score_out[4]),
        .I3(\scoreAddReg_reg_n_0_[4] ),
        .O(\scoreReg[15]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'hFFDFFFFF)) 
    \scoreReg[15]_i_3 
       (.I0(\checkModeReg_reg_n_0_[0] ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(checkDownReg_reg_n_0),
        .I3(checkHitReg_reg_n_0),
        .I4(checkSoftReg_reg_n_0),
        .O(\scoreReg[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_30 
       (.I0(score_out[3]),
        .I1(\scoreAddReg_reg_n_0_[3] ),
        .I2(score_out[2]),
        .I3(\scoreAddReg_reg_n_0_[2] ),
        .O(\scoreReg[15]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \scoreReg[15]_i_31 
       (.I0(score_out[1]),
        .I1(\scoreAddReg_reg_n_0_[1] ),
        .I2(\scoreAddReg_reg_n_0_[0] ),
        .I3(score_out[0]),
        .O(\scoreReg[15]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    \scoreReg[15]_i_4 
       (.I0(\scoreReg[15]_i_8_n_0 ),
        .I1(score_out[11]),
        .I2(score_out[7]),
        .I3(score_out[15]),
        .I4(score_out[9]),
        .I5(\scoreReg[15]_i_9_n_0 ),
        .O(\scoreReg[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \scoreReg[15]_i_8 
       (.I0(score_out[13]),
        .I1(score_out[3]),
        .I2(score_out[6]),
        .I3(score_out[5]),
        .O(\scoreReg[15]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \scoreReg[15]_i_9 
       (.I0(score_out[1]),
        .I1(score_out[12]),
        .I2(score_out[0]),
        .I3(score_out[14]),
        .I4(\scoreReg[15]_i_23_n_0 ),
        .O(\scoreReg[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[1]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[1]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[1]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[2]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[2]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[2]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[3]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[3]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[3]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[3]_i_3 
       (.I0(score_out[3]),
        .I1(\scoreAddReg_reg_n_0_[3] ),
        .O(\scoreReg[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[3]_i_4 
       (.I0(score_out[2]),
        .I1(\scoreAddReg_reg_n_0_[2] ),
        .O(\scoreReg[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[3]_i_5 
       (.I0(score_out[1]),
        .I1(\scoreAddReg_reg_n_0_[1] ),
        .O(\scoreReg[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[3]_i_6 
       (.I0(score_out[0]),
        .I1(\scoreAddReg_reg_n_0_[0] ),
        .O(\scoreReg[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[4]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[4]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[4]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[5]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[5]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[5]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[6]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[6]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[6]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[7]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[7]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[7]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[7]_i_3 
       (.I0(score_out[7]),
        .I1(\scoreAddReg_reg_n_0_[7] ),
        .O(\scoreReg[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[7]_i_4 
       (.I0(score_out[6]),
        .I1(\scoreAddReg_reg_n_0_[6] ),
        .O(\scoreReg[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[7]_i_5 
       (.I0(score_out[5]),
        .I1(\scoreAddReg_reg_n_0_[5] ),
        .O(\scoreReg[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \scoreReg[7]_i_6 
       (.I0(score_out[4]),
        .I1(\scoreAddReg_reg_n_0_[4] ),
        .O(\scoreReg[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[8]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[8]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[8]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0EFEFEFE0E0E0)) 
    \scoreReg[9]_i_1 
       (.I0(scoreReg1),
        .I1(scoreReg0[9]),
        .I2(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I3(in110[9]),
        .I4(gamePhaseReg[1]),
        .I5(menuChoiceReg_reg_0),
        .O(\scoreReg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[0] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[0]_i_1_n_0 ),
        .Q(score_out[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[10] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[10]_i_1_n_0 ),
        .Q(score_out[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[11] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[11]_i_1_n_0 ),
        .Q(score_out[11]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[11]_i_2 
       (.CI(\scoreReg_reg[7]_i_2_n_0 ),
        .CO({\scoreReg_reg[11]_i_2_n_0 ,\scoreReg_reg[11]_i_2_n_1 ,\scoreReg_reg[11]_i_2_n_2 ,\scoreReg_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(score_out[11:8]),
        .O(scoreReg0[11:8]),
        .S({\scoreReg[11]_i_3_n_0 ,\scoreReg[11]_i_4_n_0 ,\scoreReg[11]_i_5_n_0 ,\scoreReg[11]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[12] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[12]_i_1_n_0 ),
        .Q(score_out[12]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[12]_i_2 
       (.CI(\scoreReg_reg[8]_i_2_n_0 ),
        .CO({\scoreReg_reg[12]_i_2_n_0 ,\scoreReg_reg[12]_i_2_n_1 ,\scoreReg_reg[12]_i_2_n_2 ,\scoreReg_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in110[12:9]),
        .S(score_out[12:9]));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[13] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[13]_i_1_n_0 ),
        .Q(score_out[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[14] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[14]_i_1_n_0 ),
        .Q(score_out[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[15] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[15]_i_2_n_0 ),
        .Q(score_out[15]),
        .R(rst));
  CARRY4 \scoreReg_reg[15]_i_10 
       (.CI(1'b0),
        .CO({\scoreReg_reg[15]_i_10_n_0 ,\scoreReg_reg[15]_i_10_n_1 ,\scoreReg_reg[15]_i_10_n_2 ,\scoreReg_reg[15]_i_10_n_3 }),
        .CYINIT(1'b0),
        .DI({\scoreReg[15]_i_24_n_0 ,\scoreReg[15]_i_25_n_0 ,\scoreReg[15]_i_26_n_0 ,\scoreReg[15]_i_27_n_0 }),
        .O(\NLW_scoreReg_reg[15]_i_10_O_UNCONNECTED [3:0]),
        .S({\scoreReg[15]_i_28_n_0 ,\scoreReg[15]_i_29_n_0 ,\scoreReg[15]_i_30_n_0 ,\scoreReg[15]_i_31_n_0 }));
  CARRY4 \scoreReg_reg[15]_i_5 
       (.CI(\scoreReg_reg[15]_i_10_n_0 ),
        .CO({scoreReg1,\scoreReg_reg[15]_i_5_n_1 ,\scoreReg_reg[15]_i_5_n_2 ,\scoreReg_reg[15]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({\scoreReg[15]_i_11_n_0 ,\scoreReg[15]_i_12_n_0 ,\scoreReg[15]_i_13_n_0 ,\scoreReg[15]_i_14_n_0 }),
        .O(\NLW_scoreReg_reg[15]_i_5_O_UNCONNECTED [3:0]),
        .S({\scoreReg[15]_i_15_n_0 ,\scoreReg[15]_i_16_n_0 ,\scoreReg[15]_i_17_n_0 ,\scoreReg[15]_i_18_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[15]_i_6 
       (.CI(\scoreReg_reg[11]_i_2_n_0 ),
        .CO({\NLW_scoreReg_reg[15]_i_6_CO_UNCONNECTED [3],\scoreReg_reg[15]_i_6_n_1 ,\scoreReg_reg[15]_i_6_n_2 ,\scoreReg_reg[15]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,score_out[14:12]}),
        .O(scoreReg0[15:12]),
        .S({\scoreReg[15]_i_19_n_0 ,\scoreReg[15]_i_20_n_0 ,\scoreReg[15]_i_21_n_0 ,\scoreReg[15]_i_22_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[15]_i_7 
       (.CI(\scoreReg_reg[12]_i_2_n_0 ),
        .CO({\NLW_scoreReg_reg[15]_i_7_CO_UNCONNECTED [3:2],\scoreReg_reg[15]_i_7_n_2 ,\scoreReg_reg[15]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_scoreReg_reg[15]_i_7_O_UNCONNECTED [3],in110[15:13]}),
        .S({1'b0,score_out[15:13]}));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[1] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[1]_i_1_n_0 ),
        .Q(score_out[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[2] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[2]_i_1_n_0 ),
        .Q(score_out[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[3] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[3]_i_1_n_0 ),
        .Q(score_out[3]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\scoreReg_reg[3]_i_2_n_0 ,\scoreReg_reg[3]_i_2_n_1 ,\scoreReg_reg[3]_i_2_n_2 ,\scoreReg_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(score_out[3:0]),
        .O(scoreReg0[3:0]),
        .S({\scoreReg[3]_i_3_n_0 ,\scoreReg[3]_i_4_n_0 ,\scoreReg[3]_i_5_n_0 ,\scoreReg[3]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[4] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[4]_i_1_n_0 ),
        .Q(score_out[4]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\scoreReg_reg[4]_i_2_n_0 ,\scoreReg_reg[4]_i_2_n_1 ,\scoreReg_reg[4]_i_2_n_2 ,\scoreReg_reg[4]_i_2_n_3 }),
        .CYINIT(score_out[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in110[4:1]),
        .S(score_out[4:1]));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[5] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[5]_i_1_n_0 ),
        .Q(score_out[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[6] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[6]_i_1_n_0 ),
        .Q(score_out[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[7] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[7]_i_1_n_0 ),
        .Q(score_out[7]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[7]_i_2 
       (.CI(\scoreReg_reg[3]_i_2_n_0 ),
        .CO({\scoreReg_reg[7]_i_2_n_0 ,\scoreReg_reg[7]_i_2_n_1 ,\scoreReg_reg[7]_i_2_n_2 ,\scoreReg_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(score_out[7:4]),
        .O(scoreReg0[7:4]),
        .S({\scoreReg[7]_i_3_n_0 ,\scoreReg[7]_i_4_n_0 ,\scoreReg[7]_i_5_n_0 ,\scoreReg[7]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[8] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[8]_i_1_n_0 ),
        .Q(score_out[8]),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \scoreReg_reg[8]_i_2 
       (.CI(\scoreReg_reg[4]_i_2_n_0 ),
        .CO({\scoreReg_reg[8]_i_2_n_0 ,\scoreReg_reg[8]_i_2_n_1 ,\scoreReg_reg[8]_i_2_n_2 ,\scoreReg_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in110[8:5]),
        .S(score_out[8:5]));
  FDRE #(
    .INIT(1'b0)) 
    \scoreReg_reg[9] 
       (.C(clk),
        .CE(scoreReg),
        .D(\scoreReg[9]_i_1_n_0 ),
        .Q(score_out[9]),
        .R(rst));
  LUT5 #(
    .INIT(32'h00FF1D00)) 
    \scoreRepeatReg[0]_i_1 
       (.I0(level_out[0]),
        .I1(gamePhaseReg[0]),
        .I2(scoreRepeatReg[0]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(\scoreBaseReg[0]_i_1_n_0 ),
        .O(\scoreRepeatReg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3FC0A05F)) 
    \scoreRepeatReg[1]_i_1 
       (.I0(level_out[0]),
        .I1(scoreRepeatReg[0]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I3(\scoreRepeatReg[4]_i_4_n_0 ),
        .I4(gamePhaseReg[0]),
        .O(\scoreRepeatReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair296" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \scoreRepeatReg[2]_i_1 
       (.I0(\scoreRepeatReg[4]_i_5_n_0 ),
        .I1(\scoreRepeatReg[3]_i_2_n_0 ),
        .I2(\scoreRepeatReg[4]_i_4_n_0 ),
        .O(\scoreRepeatReg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair296" *) 
  LUT4 #(
    .INIT(16'h817E)) 
    \scoreRepeatReg[3]_i_1 
       (.I0(\scoreRepeatReg[4]_i_4_n_0 ),
        .I1(\scoreRepeatReg[4]_i_5_n_0 ),
        .I2(\scoreRepeatReg[3]_i_2_n_0 ),
        .I3(\scoreRepeatReg[3]_i_3_n_0 ),
        .O(\scoreRepeatReg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h15111555)) 
    \scoreRepeatReg[3]_i_2 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(scoreRepeatReg[2]),
        .I3(gamePhaseReg[0]),
        .I4(level_out[2]),
        .O(\scoreRepeatReg[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h15111555)) 
    \scoreRepeatReg[3]_i_3 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(scoreRepeatReg[3]),
        .I3(gamePhaseReg[0]),
        .I4(level_out[3]),
        .O(\scoreRepeatReg[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h101111FDEFEEEE02)) 
    \scoreRepeatReg[4]_i_1 
       (.I0(\scoreRepeatReg[4]_i_2_n_0 ),
        .I1(\scoreBaseReg[0]_i_1_n_0 ),
        .I2(\scoreRepeatReg[4]_i_3_n_0 ),
        .I3(\scoreRepeatReg[4]_i_4_n_0 ),
        .I4(\scoreRepeatReg[4]_i_5_n_0 ),
        .I5(\scoreRepeatReg[4]_i_6_n_0 ),
        .O(\scoreRepeatReg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    \scoreRepeatReg[4]_i_2 
       (.I0(level_out[3]),
        .I1(gamePhaseReg[0]),
        .I2(scoreRepeatReg[3]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\scoreRepeatReg[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    \scoreRepeatReg[4]_i_3 
       (.I0(level_out[2]),
        .I1(gamePhaseReg[0]),
        .I2(scoreRepeatReg[2]),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\scoreRepeatReg[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h15111555)) 
    \scoreRepeatReg[4]_i_4 
       (.I0(\scoreBaseReg[0]_i_1_n_0 ),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(scoreRepeatReg[1]),
        .I3(gamePhaseReg[0]),
        .I4(level_out[1]),
        .O(\scoreRepeatReg[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0E4F4E4F0F4F4F4F)) 
    \scoreRepeatReg[4]_i_5 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(\scoreRepeatReg[4]_i_4_n_0 ),
        .I3(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I4(scoreRepeatReg[0]),
        .I5(level_out[0]),
        .O(\scoreRepeatReg[4]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h50C0A0C0)) 
    \scoreRepeatReg[4]_i_6 
       (.I0(scoreRepeatReg[3]),
        .I1(level_out[3]),
        .I2(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I3(gamePhaseReg[0]),
        .I4(scoreRepeatReg[4]),
        .O(\scoreRepeatReg[4]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \scoreRepeatReg_reg[0] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreRepeatReg[0]_i_1_n_0 ),
        .Q(scoreRepeatReg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreRepeatReg_reg[1] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreRepeatReg[1]_i_1_n_0 ),
        .Q(scoreRepeatReg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreRepeatReg_reg[2] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreRepeatReg[2]_i_1_n_0 ),
        .Q(scoreRepeatReg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreRepeatReg_reg[3] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreRepeatReg[3]_i_1_n_0 ),
        .Q(scoreRepeatReg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \scoreRepeatReg_reg[4] 
       (.C(clk),
        .CE(scoreAddReg),
        .D(\scoreRepeatReg[4]_i_1_n_0 ),
        .Q(scoreRepeatReg[4]),
        .R(rst));
  LUT6 #(
    .INIT(64'h80AAFFFF88AA0000)) 
    softDropPendingReg_i_1
       (.I0(soft_drop),
        .I1(\stateCodeReg[0]_i_4_n_0 ),
        .I2(softDropPendingReg_i_2_n_0),
        .I3(tickGamePendingReg_i_3_n_0),
        .I4(softDropPendingReg),
        .I5(softDropPendingReg_reg_n_0),
        .O(softDropPendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    softDropPendingReg_i_2
       (.I0(pauseTogglePendingReg_reg_n_0),
        .I1(hardDropPendingReg_reg_n_0),
        .I2(\checkModeReg[0]_i_3_n_0 ),
        .I3(moveLeftPendingReg_reg_n_0),
        .I4(moveRightPendingReg_reg_n_0),
        .I5(rotateCwPendingReg_reg_n_0),
        .O(softDropPendingReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h00003232FFF03232)) 
    softDropPendingReg_i_3
       (.I0(holdSwapPendingReg_i_5_n_0),
        .I1(menuRightPendingReg_i_3_n_0),
        .I2(soft_drop),
        .I3(softDropPendingReg_i_4_n_0),
        .I4(tickGamePendingReg_i_5_n_0),
        .I5(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(softDropPendingReg));
  LUT6 #(
    .INIT(64'h0000000000020000)) 
    softDropPendingReg_i_4
       (.I0(softDropPendingReg_reg_n_0),
        .I1(rotateCwPendingReg_reg_n_0),
        .I2(moveRightPendingReg_reg_n_0),
        .I3(moveLeftPendingReg_reg_n_0),
        .I4(\checkModeReg[2]_i_4_n_0 ),
        .I5(pauseTogglePendingReg_reg_n_0),
        .O(softDropPendingReg_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    softDropPendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(softDropPendingReg_i_1_n_0),
        .Q(softDropPendingReg_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'hFFFFFFFFFBAAAAAA)) 
    \stateCodeReg[0]_i_1 
       (.I0(\stateCodeReg[0]_i_2_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(\stateCodeReg[2]_i_3_n_0 ),
        .I3(\stateCodeReg[0]_i_3_n_0 ),
        .I4(\stateCodeReg[0]_i_4_n_0 ),
        .I5(\stateCodeReg[0]_i_5_n_0 ),
        .O(stateCodeReg[0]));
  LUT6 #(
    .INIT(64'h0000000000000F02)) 
    \stateCodeReg[0]_i_2 
       (.I0(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[0]),
        .I3(\activePieceReg[2]_i_3_n_0 ),
        .I4(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I5(gamePhaseReg[2]),
        .O(\stateCodeReg[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \stateCodeReg[0]_i_3 
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I1(gamePhaseReg[2]),
        .O(\stateCodeReg[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair344" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \stateCodeReg[0]_i_4 
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(\stateCodeReg[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3333330000100000)) 
    \stateCodeReg[0]_i_5 
       (.I0(gamePhaseReg[0]),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(\gameOverCount_reg[28]_i_4_n_0 ),
        .I3(gamePhaseReg[1]),
        .I4(gamePhaseReg[2]),
        .I5(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .O(\stateCodeReg[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h4444444455455555)) 
    \stateCodeReg[1]_i_1 
       (.I0(gamePhaseReg[4]),
        .I1(\stateCodeReg[1]_i_2_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(gamePhaseReg[2]),
        .I4(\stateCodeReg[2]_i_3_n_0 ),
        .I5(\stateCodeReg[1]_i_3_n_0 ),
        .O(\stateCodeReg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'h4C447C44)) 
    \stateCodeReg[1]_i_2 
       (.I0(gamePhaseReg[1]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(gamePhaseReg[2]),
        .I3(gamePhaseReg[0]),
        .I4(pauseTogglePendingReg_reg_n_0),
        .O(\stateCodeReg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hDDDD5555DDDF5555)) 
    \stateCodeReg[1]_i_3 
       (.I0(gamePhaseReg[1]),
        .I1(\FSM_sequential_gamePhaseReg_reg[3]_rep__2_n_0 ),
        .I2(pauseTogglePendingReg_reg_n_0),
        .I3(menuSelectPendingReg_reg_n_0),
        .I4(gamePhaseReg[2]),
        .I5(gamePhaseReg[0]),
        .O(\stateCodeReg[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA2020202A2A2A2A2)) 
    \stateCodeReg[2]_i_1 
       (.I0(\activeRotationReg[1]_i_3_n_0 ),
        .I1(\stateCodeReg[2]_i_2_n_0 ),
        .I2(gamePhaseReg[0]),
        .I3(\stateCodeReg[2]_i_3_n_0 ),
        .I4(\stateCodeReg[2]_i_4_n_0 ),
        .I5(\stateCodeReg[2]_i_5_n_0 ),
        .O(stateCodeReg[2]));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT5 #(
    .INIT(32'hF7F7F757)) 
    \stateCodeReg[2]_i_2 
       (.I0(gamePhaseReg[2]),
        .I1(\gameOverCount_reg[28]_i_4_n_0 ),
        .I2(gamePhaseReg[1]),
        .I3(menuSelectPendingReg_reg_n_0),
        .I4(pauseTogglePendingReg_reg_n_0),
        .O(\stateCodeReg[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h00D0)) 
    \stateCodeReg[2]_i_3 
       (.I0(\checkModeReg_reg_n_0_[0] ),
        .I1(\checkModeReg_reg_n_0_[1] ),
        .I2(checkHitReg_reg_n_0),
        .I3(\checkModeReg_reg_n_0_[2] ),
        .O(\stateCodeReg[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \stateCodeReg[2]_i_4 
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[2]),
        .O(\stateCodeReg[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \stateCodeReg[2]_i_5 
       (.I0(pauseTogglePendingReg_reg_n_0),
        .I1(gamePhaseReg[1]),
        .I2(gamePhaseReg[2]),
        .O(\stateCodeReg[2]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stateCodeReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(stateCodeReg[0]),
        .Q(state_code[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \stateCodeReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\stateCodeReg[1]_i_1_n_0 ),
        .Q(state_code[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \stateCodeReg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(stateCodeReg[2]),
        .Q(state_code[2]),
        .R(rst));
  LUT6 #(
    .INIT(64'h08AAFFFF08AA0000)) 
    tickGamePendingReg_i_1
       (.I0(tick_game),
        .I1(\stateCodeReg[0]_i_4_n_0 ),
        .I2(tickGamePendingReg_i_2_n_0),
        .I3(tickGamePendingReg_i_3_n_0),
        .I4(tickGamePendingReg),
        .I5(tickGamePendingReg_reg_n_0),
        .O(tickGamePendingReg_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    tickGamePendingReg_i_2
       (.I0(softDropPendingReg_reg_n_0),
        .I1(tickGamePendingReg_reg_n_0),
        .I2(\checkYReg[2]_i_3_n_0 ),
        .I3(\checkModeReg[0]_i_3_n_0 ),
        .I4(hardDropPendingReg_reg_n_0),
        .I5(pauseTogglePendingReg_reg_n_0),
        .O(tickGamePendingReg_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFE1401)) 
    tickGamePendingReg_i_3
       (.I0(\FSM_sequential_gamePhaseReg_reg[3]_rep_n_0 ),
        .I1(gamePhaseReg[0]),
        .I2(gamePhaseReg[1]),
        .I3(gamePhaseReg[2]),
        .I4(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .O(tickGamePendingReg_i_3_n_0));
  LUT6 #(
    .INIT(64'h3F303F3F2F202F20)) 
    tickGamePendingReg_i_4
       (.I0(tickGamePendingReg_i_2_n_0),
        .I1(\FSM_sequential_gamePhaseReg_reg[4]_rep__0_n_0 ),
        .I2(tickGamePendingReg_i_5_n_0),
        .I3(holdSwapPendingReg_i_5_n_0),
        .I4(menuRightPendingReg_i_3_n_0),
        .I5(tick_game),
        .O(tickGamePendingReg));
  (* SOFT_HLUTNM = "soft_lutpair320" *) 
  LUT3 #(
    .INIT(8'h40)) 
    tickGamePendingReg_i_5
       (.I0(gamePhaseReg[1]),
        .I1(gamePhaseReg[0]),
        .I2(\FSM_sequential_gamePhaseReg[0]_i_2_n_0 ),
        .O(tickGamePendingReg_i_5_n_0));
  FDRE #(
    .INIT(1'b0)) 
    tickGamePendingReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(tickGamePendingReg_i_1_n_0),
        .Q(tickGamePendingReg_reg_n_0),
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
