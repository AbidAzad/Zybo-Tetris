// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:18:28 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_input_0_0/tetris_game_tetris_input_0_0_sim_netlist.v}
// Design      : tetris_game_tetris_input_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_tetris_input_0_0,tetris_input,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "tetris_input,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_tetris_input_0_0
   (clk,
    rst,
    btn0_raw,
    btn1_raw,
    btn2_raw,
    btn3_raw,
    menu_left,
    menu_right,
    menu_select,
    rotate_cw,
    soft_drop,
    hard_drop,
    hold_swap,
    pause_toggle);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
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

  wire btn0_raw;
  wire btn1_raw;
  wire btn2_raw;
  wire btn3_raw;
  wire clk;
  wire hard_drop;
  wire hold_swap;
  wire pause_toggle;
  wire rotate_cw;
  wire rst;
  wire soft_drop;

  assign menu_left = rotate_cw;
  assign menu_right = soft_drop;
  assign menu_select = hold_swap;
  tetris_game_tetris_input_0_0_tetris_input U0
       (.btn0_raw(btn0_raw),
        .btn1_raw(btn1_raw),
        .btn2_raw(btn2_raw),
        .btn3_raw(btn3_raw),
        .clk(clk),
        .hard_drop(hard_drop),
        .hold_swap(hold_swap),
        .pause_toggle(pause_toggle),
        .rotate_cw(rotate_cw),
        .rst(rst),
        .soft_drop(soft_drop));
endmodule

(* ORIG_REF_NAME = "debounce" *) 
module tetris_game_tetris_input_0_0_debounce
   (dbnc,
    menu_left0,
    clk,
    btn0Prev,
    btn0_raw);
  output dbnc;
  output menu_left0;
  input clk;
  input btn0Prev;
  input btn0_raw;

  wire btn0Prev;
  wire btn0_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clear;
  wire clk;
  wire dbnc;
  wire menu_left0;
  wire menu_left_i_2_n_0;
  wire menu_left_i_3_n_0;
  wire menu_left_i_4_n_0;
  wire menu_left_i_5_n_0;
  wire menu_left_i_6_n_0;
  wire menu_left_i_7_n_0;
  wire menu_left_i_8_n_0;
  wire [1:1]p_0_in;
  wire sel;
  wire \stableCount[0]_i_4_n_0 ;
  wire \stableCount[0]_i_5_n_0 ;
  wire \stableCount[0]_i_6_n_0 ;
  wire \stableCount[0]_i_7_n_0 ;
  wire \stableCount[0]_i_8_n_0 ;
  wire \stableCount[0]_i_9_n_0 ;
  wire [21:0]stableCount_reg;
  wire \stableCount_reg[0]_i_3_n_0 ;
  wire \stableCount_reg[0]_i_3_n_1 ;
  wire \stableCount_reg[0]_i_3_n_2 ;
  wire \stableCount_reg[0]_i_3_n_3 ;
  wire \stableCount_reg[0]_i_3_n_4 ;
  wire \stableCount_reg[0]_i_3_n_5 ;
  wire \stableCount_reg[0]_i_3_n_6 ;
  wire \stableCount_reg[0]_i_3_n_7 ;
  wire \stableCount_reg[12]_i_1_n_0 ;
  wire \stableCount_reg[12]_i_1_n_1 ;
  wire \stableCount_reg[12]_i_1_n_2 ;
  wire \stableCount_reg[12]_i_1_n_3 ;
  wire \stableCount_reg[12]_i_1_n_4 ;
  wire \stableCount_reg[12]_i_1_n_5 ;
  wire \stableCount_reg[12]_i_1_n_6 ;
  wire \stableCount_reg[12]_i_1_n_7 ;
  wire \stableCount_reg[16]_i_1_n_0 ;
  wire \stableCount_reg[16]_i_1_n_1 ;
  wire \stableCount_reg[16]_i_1_n_2 ;
  wire \stableCount_reg[16]_i_1_n_3 ;
  wire \stableCount_reg[16]_i_1_n_4 ;
  wire \stableCount_reg[16]_i_1_n_5 ;
  wire \stableCount_reg[16]_i_1_n_6 ;
  wire \stableCount_reg[16]_i_1_n_7 ;
  wire \stableCount_reg[20]_i_1_n_3 ;
  wire \stableCount_reg[20]_i_1_n_6 ;
  wire \stableCount_reg[20]_i_1_n_7 ;
  wire \stableCount_reg[4]_i_1_n_0 ;
  wire \stableCount_reg[4]_i_1_n_1 ;
  wire \stableCount_reg[4]_i_1_n_2 ;
  wire \stableCount_reg[4]_i_1_n_3 ;
  wire \stableCount_reg[4]_i_1_n_4 ;
  wire \stableCount_reg[4]_i_1_n_5 ;
  wire \stableCount_reg[4]_i_1_n_6 ;
  wire \stableCount_reg[4]_i_1_n_7 ;
  wire \stableCount_reg[8]_i_1_n_0 ;
  wire \stableCount_reg[8]_i_1_n_1 ;
  wire \stableCount_reg[8]_i_1_n_2 ;
  wire \stableCount_reg[8]_i_1_n_3 ;
  wire \stableCount_reg[8]_i_1_n_4 ;
  wire \stableCount_reg[8]_i_1_n_5 ;
  wire \stableCount_reg[8]_i_1_n_6 ;
  wire \stableCount_reg[8]_i_1_n_7 ;
  wire [3:1]\NLW_stableCount_reg[20]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_stableCount_reg[20]_i_1_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0200)) 
    btn0Prev_i_1
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[20]),
        .I2(stableCount_reg[19]),
        .I3(menu_left_i_2_n_0),
        .O(dbnc));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(btn0_raw),
        .Q(p_0_in),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in),
        .Q(\buttonSync_reg_n_0_[1] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00100000)) 
    menu_left_i_1
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .I2(stableCount_reg[21]),
        .I3(btn0Prev),
        .I4(menu_left_i_2_n_0),
        .O(menu_left0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    menu_left_i_2
       (.I0(menu_left_i_3_n_0),
        .I1(menu_left_i_4_n_0),
        .I2(menu_left_i_5_n_0),
        .I3(menu_left_i_6_n_0),
        .I4(menu_left_i_7_n_0),
        .I5(menu_left_i_8_n_0),
        .O(menu_left_i_2_n_0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    menu_left_i_3
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[14]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[16]),
        .I4(stableCount_reg[7]),
        .I5(stableCount_reg[8]),
        .O(menu_left_i_3_n_0));
  LUT4 #(
    .INIT(16'h0400)) 
    menu_left_i_4
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[10]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[4]),
        .O(menu_left_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h80)) 
    menu_left_i_5
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(menu_left_i_5_n_0));
  LUT6 #(
    .INIT(64'h2A2A2A002A002A00)) 
    menu_left_i_6
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .I2(stableCount_reg[6]),
        .I3(stableCount_reg[5]),
        .I4(stableCount_reg[3]),
        .I5(stableCount_reg[4]),
        .O(menu_left_i_6_n_0));
  LUT6 #(
    .INIT(64'h0000001500150015)) 
    menu_left_i_7
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[13]),
        .I2(stableCount_reg[12]),
        .I3(stableCount_reg[11]),
        .I4(stableCount_reg[10]),
        .I5(stableCount_reg[9]),
        .O(menu_left_i_7_n_0));
  LUT6 #(
    .INIT(64'hAE000000AE00AE00)) 
    menu_left_i_8
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[17]),
        .I4(stableCount_reg[16]),
        .I5(stableCount_reg[15]),
        .O(menu_left_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(clear));
  LUT6 #(
    .INIT(64'hAAAEFFFFAAAAAAAA)) 
    \stableCount[0]_i_2 
       (.I0(\stableCount[0]_i_4_n_0 ),
        .I1(\stableCount[0]_i_5_n_0 ),
        .I2(stableCount_reg[11]),
        .I3(stableCount_reg[12]),
        .I4(stableCount_reg[13]),
        .I5(\stableCount[0]_i_6_n_0 ),
        .O(sel));
  LUT5 #(
    .INIT(32'h5555557F)) 
    \stableCount[0]_i_4 
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[20]),
        .I4(stableCount_reg[19]),
        .O(\stableCount[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h55550004FFFFFFFF)) 
    \stableCount[0]_i_5 
       (.I0(stableCount_reg[9]),
        .I1(\stableCount[0]_i_8_n_0 ),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[6]),
        .I4(\stableCount[0]_i_9_n_0 ),
        .I5(stableCount_reg[10]),
        .O(\stableCount[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \stableCount[0]_i_6 
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .I3(stableCount_reg[19]),
        .I4(stableCount_reg[20]),
        .O(\stableCount[0]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_7 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \stableCount[0]_i_8 
       (.I0(stableCount_reg[0]),
        .I1(stableCount_reg[3]),
        .I2(stableCount_reg[4]),
        .I3(stableCount_reg[2]),
        .I4(stableCount_reg[1]),
        .O(\stableCount[0]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \stableCount[0]_i_9 
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .O(\stableCount[0]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[0] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[0]_i_3_n_7 ),
        .Q(stableCount_reg[0]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\stableCount_reg[0]_i_3_n_0 ,\stableCount_reg[0]_i_3_n_1 ,\stableCount_reg[0]_i_3_n_2 ,\stableCount_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\stableCount_reg[0]_i_3_n_4 ,\stableCount_reg[0]_i_3_n_5 ,\stableCount_reg[0]_i_3_n_6 ,\stableCount_reg[0]_i_3_n_7 }),
        .S({stableCount_reg[3:1],\stableCount[0]_i_7_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[10] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[8]_i_1_n_5 ),
        .Q(stableCount_reg[10]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[11] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[8]_i_1_n_4 ),
        .Q(stableCount_reg[11]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[12] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[12]_i_1_n_7 ),
        .Q(stableCount_reg[12]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[12]_i_1 
       (.CI(\stableCount_reg[8]_i_1_n_0 ),
        .CO({\stableCount_reg[12]_i_1_n_0 ,\stableCount_reg[12]_i_1_n_1 ,\stableCount_reg[12]_i_1_n_2 ,\stableCount_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[12]_i_1_n_4 ,\stableCount_reg[12]_i_1_n_5 ,\stableCount_reg[12]_i_1_n_6 ,\stableCount_reg[12]_i_1_n_7 }),
        .S(stableCount_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[13] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[12]_i_1_n_6 ),
        .Q(stableCount_reg[13]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[14] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[12]_i_1_n_5 ),
        .Q(stableCount_reg[14]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[15] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[12]_i_1_n_4 ),
        .Q(stableCount_reg[15]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[16] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[16]_i_1_n_7 ),
        .Q(stableCount_reg[16]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[16]_i_1 
       (.CI(\stableCount_reg[12]_i_1_n_0 ),
        .CO({\stableCount_reg[16]_i_1_n_0 ,\stableCount_reg[16]_i_1_n_1 ,\stableCount_reg[16]_i_1_n_2 ,\stableCount_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[16]_i_1_n_4 ,\stableCount_reg[16]_i_1_n_5 ,\stableCount_reg[16]_i_1_n_6 ,\stableCount_reg[16]_i_1_n_7 }),
        .S(stableCount_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[17] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[16]_i_1_n_6 ),
        .Q(stableCount_reg[17]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[18] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[16]_i_1_n_5 ),
        .Q(stableCount_reg[18]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[19] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[16]_i_1_n_4 ),
        .Q(stableCount_reg[19]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[1] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[0]_i_3_n_6 ),
        .Q(stableCount_reg[1]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[20] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[20]_i_1_n_7 ),
        .Q(stableCount_reg[20]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[20]_i_1 
       (.CI(\stableCount_reg[16]_i_1_n_0 ),
        .CO({\NLW_stableCount_reg[20]_i_1_CO_UNCONNECTED [3:1],\stableCount_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_stableCount_reg[20]_i_1_O_UNCONNECTED [3:2],\stableCount_reg[20]_i_1_n_6 ,\stableCount_reg[20]_i_1_n_7 }),
        .S({1'b0,1'b0,stableCount_reg[21:20]}));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[21] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[20]_i_1_n_6 ),
        .Q(stableCount_reg[21]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[2] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[0]_i_3_n_5 ),
        .Q(stableCount_reg[2]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[3] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[0]_i_3_n_4 ),
        .Q(stableCount_reg[3]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[4] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[4]_i_1_n_7 ),
        .Q(stableCount_reg[4]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[4]_i_1 
       (.CI(\stableCount_reg[0]_i_3_n_0 ),
        .CO({\stableCount_reg[4]_i_1_n_0 ,\stableCount_reg[4]_i_1_n_1 ,\stableCount_reg[4]_i_1_n_2 ,\stableCount_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[4]_i_1_n_4 ,\stableCount_reg[4]_i_1_n_5 ,\stableCount_reg[4]_i_1_n_6 ,\stableCount_reg[4]_i_1_n_7 }),
        .S(stableCount_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[5] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[4]_i_1_n_6 ),
        .Q(stableCount_reg[5]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[6] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[4]_i_1_n_5 ),
        .Q(stableCount_reg[6]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[7] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[4]_i_1_n_4 ),
        .Q(stableCount_reg[7]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[8] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[8]_i_1_n_7 ),
        .Q(stableCount_reg[8]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[8]_i_1 
       (.CI(\stableCount_reg[4]_i_1_n_0 ),
        .CO({\stableCount_reg[8]_i_1_n_0 ,\stableCount_reg[8]_i_1_n_1 ,\stableCount_reg[8]_i_1_n_2 ,\stableCount_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[8]_i_1_n_4 ,\stableCount_reg[8]_i_1_n_5 ,\stableCount_reg[8]_i_1_n_6 ,\stableCount_reg[8]_i_1_n_7 }),
        .S(stableCount_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[9] 
       (.C(clk),
        .CE(sel),
        .D(\stableCount_reg[8]_i_1_n_6 ),
        .Q(stableCount_reg[9]),
        .R(clear));
endmodule

(* ORIG_REF_NAME = "debounce" *) 
module tetris_game_tetris_input_0_0_debounce_0
   (btn1Clean,
    menu_right0,
    clk,
    btn1Prev,
    btn1_raw);
  output btn1Clean;
  output menu_right0;
  input clk;
  input btn1Prev;
  input btn1_raw;

  wire btn1Clean;
  wire btn1Prev;
  wire btn1_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clk;
  wire menu_right0;
  wire menu_right_i_2_n_0;
  wire menu_right_i_3_n_0;
  wire menu_right_i_4_n_0;
  wire menu_right_i_5_n_0;
  wire menu_right_i_6_n_0;
  wire menu_right_i_7_n_0;
  wire menu_right_i_8_n_0;
  wire [1:1]p_0_in__0;
  wire \stableCount[0]_i_1__0_n_0 ;
  wire \stableCount[0]_i_2__0_n_0 ;
  wire \stableCount[0]_i_4__0_n_0 ;
  wire \stableCount[0]_i_5__0_n_0 ;
  wire \stableCount[0]_i_6__0_n_0 ;
  wire \stableCount[0]_i_7__0_n_0 ;
  wire \stableCount[0]_i_8__0_n_0 ;
  wire \stableCount[0]_i_9__0_n_0 ;
  wire [21:0]stableCount_reg;
  wire \stableCount_reg[0]_i_3__0_n_0 ;
  wire \stableCount_reg[0]_i_3__0_n_1 ;
  wire \stableCount_reg[0]_i_3__0_n_2 ;
  wire \stableCount_reg[0]_i_3__0_n_3 ;
  wire \stableCount_reg[0]_i_3__0_n_4 ;
  wire \stableCount_reg[0]_i_3__0_n_5 ;
  wire \stableCount_reg[0]_i_3__0_n_6 ;
  wire \stableCount_reg[0]_i_3__0_n_7 ;
  wire \stableCount_reg[12]_i_1__0_n_0 ;
  wire \stableCount_reg[12]_i_1__0_n_1 ;
  wire \stableCount_reg[12]_i_1__0_n_2 ;
  wire \stableCount_reg[12]_i_1__0_n_3 ;
  wire \stableCount_reg[12]_i_1__0_n_4 ;
  wire \stableCount_reg[12]_i_1__0_n_5 ;
  wire \stableCount_reg[12]_i_1__0_n_6 ;
  wire \stableCount_reg[12]_i_1__0_n_7 ;
  wire \stableCount_reg[16]_i_1__0_n_0 ;
  wire \stableCount_reg[16]_i_1__0_n_1 ;
  wire \stableCount_reg[16]_i_1__0_n_2 ;
  wire \stableCount_reg[16]_i_1__0_n_3 ;
  wire \stableCount_reg[16]_i_1__0_n_4 ;
  wire \stableCount_reg[16]_i_1__0_n_5 ;
  wire \stableCount_reg[16]_i_1__0_n_6 ;
  wire \stableCount_reg[16]_i_1__0_n_7 ;
  wire \stableCount_reg[20]_i_1__0_n_3 ;
  wire \stableCount_reg[20]_i_1__0_n_6 ;
  wire \stableCount_reg[20]_i_1__0_n_7 ;
  wire \stableCount_reg[4]_i_1__0_n_0 ;
  wire \stableCount_reg[4]_i_1__0_n_1 ;
  wire \stableCount_reg[4]_i_1__0_n_2 ;
  wire \stableCount_reg[4]_i_1__0_n_3 ;
  wire \stableCount_reg[4]_i_1__0_n_4 ;
  wire \stableCount_reg[4]_i_1__0_n_5 ;
  wire \stableCount_reg[4]_i_1__0_n_6 ;
  wire \stableCount_reg[4]_i_1__0_n_7 ;
  wire \stableCount_reg[8]_i_1__0_n_0 ;
  wire \stableCount_reg[8]_i_1__0_n_1 ;
  wire \stableCount_reg[8]_i_1__0_n_2 ;
  wire \stableCount_reg[8]_i_1__0_n_3 ;
  wire \stableCount_reg[8]_i_1__0_n_4 ;
  wire \stableCount_reg[8]_i_1__0_n_5 ;
  wire \stableCount_reg[8]_i_1__0_n_6 ;
  wire \stableCount_reg[8]_i_1__0_n_7 ;
  wire [3:1]\NLW_stableCount_reg[20]_i_1__0_CO_UNCONNECTED ;
  wire [3:2]\NLW_stableCount_reg[20]_i_1__0_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0200)) 
    btn1Prev_i_1
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[20]),
        .I2(stableCount_reg[19]),
        .I3(menu_right_i_2_n_0),
        .O(btn1Clean));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(btn1_raw),
        .Q(p_0_in__0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in__0),
        .Q(\buttonSync_reg_n_0_[1] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h00100000)) 
    menu_right_i_1
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .I2(stableCount_reg[21]),
        .I3(btn1Prev),
        .I4(menu_right_i_2_n_0),
        .O(menu_right0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    menu_right_i_2
       (.I0(menu_right_i_3_n_0),
        .I1(menu_right_i_4_n_0),
        .I2(menu_right_i_5_n_0),
        .I3(menu_right_i_6_n_0),
        .I4(menu_right_i_7_n_0),
        .I5(menu_right_i_8_n_0),
        .O(menu_right_i_2_n_0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    menu_right_i_3
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[14]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[16]),
        .I4(stableCount_reg[7]),
        .I5(stableCount_reg[8]),
        .O(menu_right_i_3_n_0));
  LUT4 #(
    .INIT(16'h0400)) 
    menu_right_i_4
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[10]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[4]),
        .O(menu_right_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h80)) 
    menu_right_i_5
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(menu_right_i_5_n_0));
  LUT6 #(
    .INIT(64'h2A2A2A002A002A00)) 
    menu_right_i_6
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .I2(stableCount_reg[6]),
        .I3(stableCount_reg[5]),
        .I4(stableCount_reg[3]),
        .I5(stableCount_reg[4]),
        .O(menu_right_i_6_n_0));
  LUT6 #(
    .INIT(64'h0000001500150015)) 
    menu_right_i_7
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[13]),
        .I2(stableCount_reg[12]),
        .I3(stableCount_reg[11]),
        .I4(stableCount_reg[10]),
        .I5(stableCount_reg[9]),
        .O(menu_right_i_7_n_0));
  LUT6 #(
    .INIT(64'hAE000000AE00AE00)) 
    menu_right_i_8
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[17]),
        .I4(stableCount_reg[16]),
        .I5(stableCount_reg[15]),
        .O(menu_right_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1__0 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(\stableCount[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEFFFFAAAAAAAA)) 
    \stableCount[0]_i_2__0 
       (.I0(\stableCount[0]_i_4__0_n_0 ),
        .I1(\stableCount[0]_i_5__0_n_0 ),
        .I2(stableCount_reg[11]),
        .I3(stableCount_reg[12]),
        .I4(stableCount_reg[13]),
        .I5(\stableCount[0]_i_6__0_n_0 ),
        .O(\stableCount[0]_i_2__0_n_0 ));
  LUT5 #(
    .INIT(32'h5555557F)) 
    \stableCount[0]_i_4__0 
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[20]),
        .I4(stableCount_reg[19]),
        .O(\stableCount[0]_i_4__0_n_0 ));
  LUT6 #(
    .INIT(64'h55550004FFFFFFFF)) 
    \stableCount[0]_i_5__0 
       (.I0(stableCount_reg[9]),
        .I1(\stableCount[0]_i_8__0_n_0 ),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[6]),
        .I4(\stableCount[0]_i_9__0_n_0 ),
        .I5(stableCount_reg[10]),
        .O(\stableCount[0]_i_5__0_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \stableCount[0]_i_6__0 
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .I3(stableCount_reg[19]),
        .I4(stableCount_reg[20]),
        .O(\stableCount[0]_i_6__0_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_7__0 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_7__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \stableCount[0]_i_8__0 
       (.I0(stableCount_reg[0]),
        .I1(stableCount_reg[3]),
        .I2(stableCount_reg[4]),
        .I3(stableCount_reg[2]),
        .I4(stableCount_reg[1]),
        .O(\stableCount[0]_i_8__0_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \stableCount[0]_i_9__0 
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .O(\stableCount[0]_i_9__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[0] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[0]_i_3__0_n_7 ),
        .Q(stableCount_reg[0]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[0]_i_3__0 
       (.CI(1'b0),
        .CO({\stableCount_reg[0]_i_3__0_n_0 ,\stableCount_reg[0]_i_3__0_n_1 ,\stableCount_reg[0]_i_3__0_n_2 ,\stableCount_reg[0]_i_3__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\stableCount_reg[0]_i_3__0_n_4 ,\stableCount_reg[0]_i_3__0_n_5 ,\stableCount_reg[0]_i_3__0_n_6 ,\stableCount_reg[0]_i_3__0_n_7 }),
        .S({stableCount_reg[3:1],\stableCount[0]_i_7__0_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[10] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[8]_i_1__0_n_5 ),
        .Q(stableCount_reg[10]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[11] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[8]_i_1__0_n_4 ),
        .Q(stableCount_reg[11]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[12] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[12]_i_1__0_n_7 ),
        .Q(stableCount_reg[12]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[12]_i_1__0 
       (.CI(\stableCount_reg[8]_i_1__0_n_0 ),
        .CO({\stableCount_reg[12]_i_1__0_n_0 ,\stableCount_reg[12]_i_1__0_n_1 ,\stableCount_reg[12]_i_1__0_n_2 ,\stableCount_reg[12]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[12]_i_1__0_n_4 ,\stableCount_reg[12]_i_1__0_n_5 ,\stableCount_reg[12]_i_1__0_n_6 ,\stableCount_reg[12]_i_1__0_n_7 }),
        .S(stableCount_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[13] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[12]_i_1__0_n_6 ),
        .Q(stableCount_reg[13]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[14] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[12]_i_1__0_n_5 ),
        .Q(stableCount_reg[14]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[15] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[12]_i_1__0_n_4 ),
        .Q(stableCount_reg[15]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[16] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[16]_i_1__0_n_7 ),
        .Q(stableCount_reg[16]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[16]_i_1__0 
       (.CI(\stableCount_reg[12]_i_1__0_n_0 ),
        .CO({\stableCount_reg[16]_i_1__0_n_0 ,\stableCount_reg[16]_i_1__0_n_1 ,\stableCount_reg[16]_i_1__0_n_2 ,\stableCount_reg[16]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[16]_i_1__0_n_4 ,\stableCount_reg[16]_i_1__0_n_5 ,\stableCount_reg[16]_i_1__0_n_6 ,\stableCount_reg[16]_i_1__0_n_7 }),
        .S(stableCount_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[17] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[16]_i_1__0_n_6 ),
        .Q(stableCount_reg[17]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[18] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[16]_i_1__0_n_5 ),
        .Q(stableCount_reg[18]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[19] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[16]_i_1__0_n_4 ),
        .Q(stableCount_reg[19]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[1] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[0]_i_3__0_n_6 ),
        .Q(stableCount_reg[1]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[20] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[20]_i_1__0_n_7 ),
        .Q(stableCount_reg[20]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[20]_i_1__0 
       (.CI(\stableCount_reg[16]_i_1__0_n_0 ),
        .CO({\NLW_stableCount_reg[20]_i_1__0_CO_UNCONNECTED [3:1],\stableCount_reg[20]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_stableCount_reg[20]_i_1__0_O_UNCONNECTED [3:2],\stableCount_reg[20]_i_1__0_n_6 ,\stableCount_reg[20]_i_1__0_n_7 }),
        .S({1'b0,1'b0,stableCount_reg[21:20]}));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[21] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[20]_i_1__0_n_6 ),
        .Q(stableCount_reg[21]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[2] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[0]_i_3__0_n_5 ),
        .Q(stableCount_reg[2]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[3] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[0]_i_3__0_n_4 ),
        .Q(stableCount_reg[3]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[4] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[4]_i_1__0_n_7 ),
        .Q(stableCount_reg[4]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[4]_i_1__0 
       (.CI(\stableCount_reg[0]_i_3__0_n_0 ),
        .CO({\stableCount_reg[4]_i_1__0_n_0 ,\stableCount_reg[4]_i_1__0_n_1 ,\stableCount_reg[4]_i_1__0_n_2 ,\stableCount_reg[4]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[4]_i_1__0_n_4 ,\stableCount_reg[4]_i_1__0_n_5 ,\stableCount_reg[4]_i_1__0_n_6 ,\stableCount_reg[4]_i_1__0_n_7 }),
        .S(stableCount_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[5] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[4]_i_1__0_n_6 ),
        .Q(stableCount_reg[5]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[6] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[4]_i_1__0_n_5 ),
        .Q(stableCount_reg[6]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[7] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[4]_i_1__0_n_4 ),
        .Q(stableCount_reg[7]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[8] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[8]_i_1__0_n_7 ),
        .Q(stableCount_reg[8]),
        .R(\stableCount[0]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[8]_i_1__0 
       (.CI(\stableCount_reg[4]_i_1__0_n_0 ),
        .CO({\stableCount_reg[8]_i_1__0_n_0 ,\stableCount_reg[8]_i_1__0_n_1 ,\stableCount_reg[8]_i_1__0_n_2 ,\stableCount_reg[8]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[8]_i_1__0_n_4 ,\stableCount_reg[8]_i_1__0_n_5 ,\stableCount_reg[8]_i_1__0_n_6 ,\stableCount_reg[8]_i_1__0_n_7 }),
        .S(stableCount_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[9] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__0_n_0 ),
        .D(\stableCount_reg[8]_i_1__0_n_6 ),
        .Q(stableCount_reg[9]),
        .R(\stableCount[0]_i_1__0_n_0 ));
endmodule

(* ORIG_REF_NAME = "debounce" *) 
module tetris_game_tetris_input_0_0_debounce_1
   (btn2Clean,
    menu_select0,
    clk,
    btn2Prev,
    btn2_raw);
  output btn2Clean;
  output menu_select0;
  input clk;
  input btn2Prev;
  input btn2_raw;

  wire btn2Clean;
  wire btn2Prev;
  wire btn2_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clk;
  wire menu_select0;
  wire menu_select_i_2_n_0;
  wire menu_select_i_3_n_0;
  wire menu_select_i_4_n_0;
  wire menu_select_i_5_n_0;
  wire menu_select_i_6_n_0;
  wire menu_select_i_7_n_0;
  wire menu_select_i_8_n_0;
  wire [1:1]p_0_in__1;
  wire \stableCount[0]_i_1__1_n_0 ;
  wire \stableCount[0]_i_2__1_n_0 ;
  wire \stableCount[0]_i_4__1_n_0 ;
  wire \stableCount[0]_i_5__1_n_0 ;
  wire \stableCount[0]_i_6__1_n_0 ;
  wire \stableCount[0]_i_7__1_n_0 ;
  wire \stableCount[0]_i_8__1_n_0 ;
  wire \stableCount[0]_i_9__1_n_0 ;
  wire [21:0]stableCount_reg;
  wire \stableCount_reg[0]_i_3__1_n_0 ;
  wire \stableCount_reg[0]_i_3__1_n_1 ;
  wire \stableCount_reg[0]_i_3__1_n_2 ;
  wire \stableCount_reg[0]_i_3__1_n_3 ;
  wire \stableCount_reg[0]_i_3__1_n_4 ;
  wire \stableCount_reg[0]_i_3__1_n_5 ;
  wire \stableCount_reg[0]_i_3__1_n_6 ;
  wire \stableCount_reg[0]_i_3__1_n_7 ;
  wire \stableCount_reg[12]_i_1__1_n_0 ;
  wire \stableCount_reg[12]_i_1__1_n_1 ;
  wire \stableCount_reg[12]_i_1__1_n_2 ;
  wire \stableCount_reg[12]_i_1__1_n_3 ;
  wire \stableCount_reg[12]_i_1__1_n_4 ;
  wire \stableCount_reg[12]_i_1__1_n_5 ;
  wire \stableCount_reg[12]_i_1__1_n_6 ;
  wire \stableCount_reg[12]_i_1__1_n_7 ;
  wire \stableCount_reg[16]_i_1__1_n_0 ;
  wire \stableCount_reg[16]_i_1__1_n_1 ;
  wire \stableCount_reg[16]_i_1__1_n_2 ;
  wire \stableCount_reg[16]_i_1__1_n_3 ;
  wire \stableCount_reg[16]_i_1__1_n_4 ;
  wire \stableCount_reg[16]_i_1__1_n_5 ;
  wire \stableCount_reg[16]_i_1__1_n_6 ;
  wire \stableCount_reg[16]_i_1__1_n_7 ;
  wire \stableCount_reg[20]_i_1__1_n_3 ;
  wire \stableCount_reg[20]_i_1__1_n_6 ;
  wire \stableCount_reg[20]_i_1__1_n_7 ;
  wire \stableCount_reg[4]_i_1__1_n_0 ;
  wire \stableCount_reg[4]_i_1__1_n_1 ;
  wire \stableCount_reg[4]_i_1__1_n_2 ;
  wire \stableCount_reg[4]_i_1__1_n_3 ;
  wire \stableCount_reg[4]_i_1__1_n_4 ;
  wire \stableCount_reg[4]_i_1__1_n_5 ;
  wire \stableCount_reg[4]_i_1__1_n_6 ;
  wire \stableCount_reg[4]_i_1__1_n_7 ;
  wire \stableCount_reg[8]_i_1__1_n_0 ;
  wire \stableCount_reg[8]_i_1__1_n_1 ;
  wire \stableCount_reg[8]_i_1__1_n_2 ;
  wire \stableCount_reg[8]_i_1__1_n_3 ;
  wire \stableCount_reg[8]_i_1__1_n_4 ;
  wire \stableCount_reg[8]_i_1__1_n_5 ;
  wire \stableCount_reg[8]_i_1__1_n_6 ;
  wire \stableCount_reg[8]_i_1__1_n_7 ;
  wire [3:1]\NLW_stableCount_reg[20]_i_1__1_CO_UNCONNECTED ;
  wire [3:2]\NLW_stableCount_reg[20]_i_1__1_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h0200)) 
    btn2Prev_i_1
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[20]),
        .I2(stableCount_reg[19]),
        .I3(menu_select_i_2_n_0),
        .O(btn2Clean));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(btn2_raw),
        .Q(p_0_in__1),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in__1),
        .Q(\buttonSync_reg_n_0_[1] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h00100000)) 
    menu_select_i_1
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .I2(stableCount_reg[21]),
        .I3(btn2Prev),
        .I4(menu_select_i_2_n_0),
        .O(menu_select0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    menu_select_i_2
       (.I0(menu_select_i_3_n_0),
        .I1(menu_select_i_4_n_0),
        .I2(menu_select_i_5_n_0),
        .I3(menu_select_i_6_n_0),
        .I4(menu_select_i_7_n_0),
        .I5(menu_select_i_8_n_0),
        .O(menu_select_i_2_n_0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    menu_select_i_3
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[14]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[16]),
        .I4(stableCount_reg[7]),
        .I5(stableCount_reg[8]),
        .O(menu_select_i_3_n_0));
  LUT4 #(
    .INIT(16'h0400)) 
    menu_select_i_4
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[10]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[4]),
        .O(menu_select_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h80)) 
    menu_select_i_5
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(menu_select_i_5_n_0));
  LUT6 #(
    .INIT(64'h2A2A2A002A002A00)) 
    menu_select_i_6
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .I2(stableCount_reg[6]),
        .I3(stableCount_reg[5]),
        .I4(stableCount_reg[3]),
        .I5(stableCount_reg[4]),
        .O(menu_select_i_6_n_0));
  LUT6 #(
    .INIT(64'h0000001500150015)) 
    menu_select_i_7
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[13]),
        .I2(stableCount_reg[12]),
        .I3(stableCount_reg[11]),
        .I4(stableCount_reg[10]),
        .I5(stableCount_reg[9]),
        .O(menu_select_i_7_n_0));
  LUT6 #(
    .INIT(64'hAE000000AE00AE00)) 
    menu_select_i_8
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[17]),
        .I4(stableCount_reg[16]),
        .I5(stableCount_reg[15]),
        .O(menu_select_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1__1 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(\stableCount[0]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEFFFFAAAAAAAA)) 
    \stableCount[0]_i_2__1 
       (.I0(\stableCount[0]_i_4__1_n_0 ),
        .I1(\stableCount[0]_i_5__1_n_0 ),
        .I2(stableCount_reg[11]),
        .I3(stableCount_reg[12]),
        .I4(stableCount_reg[13]),
        .I5(\stableCount[0]_i_6__1_n_0 ),
        .O(\stableCount[0]_i_2__1_n_0 ));
  LUT5 #(
    .INIT(32'h5555557F)) 
    \stableCount[0]_i_4__1 
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[20]),
        .I4(stableCount_reg[19]),
        .O(\stableCount[0]_i_4__1_n_0 ));
  LUT6 #(
    .INIT(64'h55550004FFFFFFFF)) 
    \stableCount[0]_i_5__1 
       (.I0(stableCount_reg[9]),
        .I1(\stableCount[0]_i_8__1_n_0 ),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[6]),
        .I4(\stableCount[0]_i_9__1_n_0 ),
        .I5(stableCount_reg[10]),
        .O(\stableCount[0]_i_5__1_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \stableCount[0]_i_6__1 
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .I3(stableCount_reg[19]),
        .I4(stableCount_reg[20]),
        .O(\stableCount[0]_i_6__1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_7__1 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_7__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \stableCount[0]_i_8__1 
       (.I0(stableCount_reg[0]),
        .I1(stableCount_reg[3]),
        .I2(stableCount_reg[4]),
        .I3(stableCount_reg[2]),
        .I4(stableCount_reg[1]),
        .O(\stableCount[0]_i_8__1_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \stableCount[0]_i_9__1 
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .O(\stableCount[0]_i_9__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[0] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[0]_i_3__1_n_7 ),
        .Q(stableCount_reg[0]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[0]_i_3__1 
       (.CI(1'b0),
        .CO({\stableCount_reg[0]_i_3__1_n_0 ,\stableCount_reg[0]_i_3__1_n_1 ,\stableCount_reg[0]_i_3__1_n_2 ,\stableCount_reg[0]_i_3__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\stableCount_reg[0]_i_3__1_n_4 ,\stableCount_reg[0]_i_3__1_n_5 ,\stableCount_reg[0]_i_3__1_n_6 ,\stableCount_reg[0]_i_3__1_n_7 }),
        .S({stableCount_reg[3:1],\stableCount[0]_i_7__1_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[10] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[8]_i_1__1_n_5 ),
        .Q(stableCount_reg[10]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[11] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[8]_i_1__1_n_4 ),
        .Q(stableCount_reg[11]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[12] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[12]_i_1__1_n_7 ),
        .Q(stableCount_reg[12]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[12]_i_1__1 
       (.CI(\stableCount_reg[8]_i_1__1_n_0 ),
        .CO({\stableCount_reg[12]_i_1__1_n_0 ,\stableCount_reg[12]_i_1__1_n_1 ,\stableCount_reg[12]_i_1__1_n_2 ,\stableCount_reg[12]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[12]_i_1__1_n_4 ,\stableCount_reg[12]_i_1__1_n_5 ,\stableCount_reg[12]_i_1__1_n_6 ,\stableCount_reg[12]_i_1__1_n_7 }),
        .S(stableCount_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[13] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[12]_i_1__1_n_6 ),
        .Q(stableCount_reg[13]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[14] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[12]_i_1__1_n_5 ),
        .Q(stableCount_reg[14]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[15] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[12]_i_1__1_n_4 ),
        .Q(stableCount_reg[15]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[16] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[16]_i_1__1_n_7 ),
        .Q(stableCount_reg[16]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[16]_i_1__1 
       (.CI(\stableCount_reg[12]_i_1__1_n_0 ),
        .CO({\stableCount_reg[16]_i_1__1_n_0 ,\stableCount_reg[16]_i_1__1_n_1 ,\stableCount_reg[16]_i_1__1_n_2 ,\stableCount_reg[16]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[16]_i_1__1_n_4 ,\stableCount_reg[16]_i_1__1_n_5 ,\stableCount_reg[16]_i_1__1_n_6 ,\stableCount_reg[16]_i_1__1_n_7 }),
        .S(stableCount_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[17] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[16]_i_1__1_n_6 ),
        .Q(stableCount_reg[17]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[18] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[16]_i_1__1_n_5 ),
        .Q(stableCount_reg[18]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[19] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[16]_i_1__1_n_4 ),
        .Q(stableCount_reg[19]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[1] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[0]_i_3__1_n_6 ),
        .Q(stableCount_reg[1]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[20] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[20]_i_1__1_n_7 ),
        .Q(stableCount_reg[20]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[20]_i_1__1 
       (.CI(\stableCount_reg[16]_i_1__1_n_0 ),
        .CO({\NLW_stableCount_reg[20]_i_1__1_CO_UNCONNECTED [3:1],\stableCount_reg[20]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_stableCount_reg[20]_i_1__1_O_UNCONNECTED [3:2],\stableCount_reg[20]_i_1__1_n_6 ,\stableCount_reg[20]_i_1__1_n_7 }),
        .S({1'b0,1'b0,stableCount_reg[21:20]}));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[21] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[20]_i_1__1_n_6 ),
        .Q(stableCount_reg[21]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[2] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[0]_i_3__1_n_5 ),
        .Q(stableCount_reg[2]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[3] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[0]_i_3__1_n_4 ),
        .Q(stableCount_reg[3]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[4] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[4]_i_1__1_n_7 ),
        .Q(stableCount_reg[4]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[4]_i_1__1 
       (.CI(\stableCount_reg[0]_i_3__1_n_0 ),
        .CO({\stableCount_reg[4]_i_1__1_n_0 ,\stableCount_reg[4]_i_1__1_n_1 ,\stableCount_reg[4]_i_1__1_n_2 ,\stableCount_reg[4]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[4]_i_1__1_n_4 ,\stableCount_reg[4]_i_1__1_n_5 ,\stableCount_reg[4]_i_1__1_n_6 ,\stableCount_reg[4]_i_1__1_n_7 }),
        .S(stableCount_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[5] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[4]_i_1__1_n_6 ),
        .Q(stableCount_reg[5]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[6] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[4]_i_1__1_n_5 ),
        .Q(stableCount_reg[6]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[7] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[4]_i_1__1_n_4 ),
        .Q(stableCount_reg[7]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[8] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[8]_i_1__1_n_7 ),
        .Q(stableCount_reg[8]),
        .R(\stableCount[0]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[8]_i_1__1 
       (.CI(\stableCount_reg[4]_i_1__1_n_0 ),
        .CO({\stableCount_reg[8]_i_1__1_n_0 ,\stableCount_reg[8]_i_1__1_n_1 ,\stableCount_reg[8]_i_1__1_n_2 ,\stableCount_reg[8]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[8]_i_1__1_n_4 ,\stableCount_reg[8]_i_1__1_n_5 ,\stableCount_reg[8]_i_1__1_n_6 ,\stableCount_reg[8]_i_1__1_n_7 }),
        .S(stableCount_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[9] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__1_n_0 ),
        .D(\stableCount_reg[8]_i_1__1_n_6 ),
        .Q(stableCount_reg[9]),
        .R(\stableCount[0]_i_1__1_n_0 ));
endmodule

(* ORIG_REF_NAME = "debounce" *) 
module tetris_game_tetris_input_0_0_debounce_2
   (btn3LongPressSent_reg,
    btn3LongPressSent_reg_0,
    rst_0,
    btn3Prev_reg,
    btn3Clean,
    clk,
    btn3LongPressSent_reg_1,
    btn3LongPressSent_reg_2,
    btn3LongPressSent_reg_3,
    rst,
    btn3Prev,
    btn3_raw);
  output btn3LongPressSent_reg;
  output btn3LongPressSent_reg_0;
  output rst_0;
  output btn3Prev_reg;
  output btn3Clean;
  input clk;
  input btn3LongPressSent_reg_1;
  input btn3LongPressSent_reg_2;
  input btn3LongPressSent_reg_3;
  input rst;
  input btn3Prev;
  input btn3_raw;

  wire btn3Clean;
  wire btn3LongPressSent_reg;
  wire btn3LongPressSent_reg_0;
  wire btn3LongPressSent_reg_1;
  wire btn3LongPressSent_reg_2;
  wire btn3LongPressSent_reg_3;
  wire btn3Prev;
  wire btn3Prev_i_2_n_0;
  wire btn3Prev_i_3_n_0;
  wire btn3Prev_i_4_n_0;
  wire btn3Prev_reg;
  wire btn3_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clk;
  wire hard_drop_i_2_n_0;
  wire hard_drop_i_3_n_0;
  wire hard_drop_i_4_n_0;
  wire hard_drop_i_5_n_0;
  wire hard_drop_i_6_n_0;
  wire hard_drop_i_7_n_0;
  wire [1:1]p_0_in__2;
  wire pause_toggle_i_2_n_0;
  wire rst;
  wire rst_0;
  wire \stableCount[0]_i_1__2_n_0 ;
  wire \stableCount[0]_i_2__2_n_0 ;
  wire \stableCount[0]_i_4__2_n_0 ;
  wire \stableCount[0]_i_5__2_n_0 ;
  wire \stableCount[0]_i_6__2_n_0 ;
  wire \stableCount[0]_i_7__2_n_0 ;
  wire \stableCount[0]_i_8__2_n_0 ;
  wire \stableCount[0]_i_9__2_n_0 ;
  wire [21:0]stableCount_reg;
  wire \stableCount_reg[0]_i_3__2_n_0 ;
  wire \stableCount_reg[0]_i_3__2_n_1 ;
  wire \stableCount_reg[0]_i_3__2_n_2 ;
  wire \stableCount_reg[0]_i_3__2_n_3 ;
  wire \stableCount_reg[0]_i_3__2_n_4 ;
  wire \stableCount_reg[0]_i_3__2_n_5 ;
  wire \stableCount_reg[0]_i_3__2_n_6 ;
  wire \stableCount_reg[0]_i_3__2_n_7 ;
  wire \stableCount_reg[12]_i_1__2_n_0 ;
  wire \stableCount_reg[12]_i_1__2_n_1 ;
  wire \stableCount_reg[12]_i_1__2_n_2 ;
  wire \stableCount_reg[12]_i_1__2_n_3 ;
  wire \stableCount_reg[12]_i_1__2_n_4 ;
  wire \stableCount_reg[12]_i_1__2_n_5 ;
  wire \stableCount_reg[12]_i_1__2_n_6 ;
  wire \stableCount_reg[12]_i_1__2_n_7 ;
  wire \stableCount_reg[16]_i_1__2_n_0 ;
  wire \stableCount_reg[16]_i_1__2_n_1 ;
  wire \stableCount_reg[16]_i_1__2_n_2 ;
  wire \stableCount_reg[16]_i_1__2_n_3 ;
  wire \stableCount_reg[16]_i_1__2_n_4 ;
  wire \stableCount_reg[16]_i_1__2_n_5 ;
  wire \stableCount_reg[16]_i_1__2_n_6 ;
  wire \stableCount_reg[16]_i_1__2_n_7 ;
  wire \stableCount_reg[20]_i_1__2_n_3 ;
  wire \stableCount_reg[20]_i_1__2_n_6 ;
  wire \stableCount_reg[20]_i_1__2_n_7 ;
  wire \stableCount_reg[4]_i_1__2_n_0 ;
  wire \stableCount_reg[4]_i_1__2_n_1 ;
  wire \stableCount_reg[4]_i_1__2_n_2 ;
  wire \stableCount_reg[4]_i_1__2_n_3 ;
  wire \stableCount_reg[4]_i_1__2_n_4 ;
  wire \stableCount_reg[4]_i_1__2_n_5 ;
  wire \stableCount_reg[4]_i_1__2_n_6 ;
  wire \stableCount_reg[4]_i_1__2_n_7 ;
  wire \stableCount_reg[8]_i_1__2_n_0 ;
  wire \stableCount_reg[8]_i_1__2_n_1 ;
  wire \stableCount_reg[8]_i_1__2_n_2 ;
  wire \stableCount_reg[8]_i_1__2_n_3 ;
  wire \stableCount_reg[8]_i_1__2_n_4 ;
  wire \stableCount_reg[8]_i_1__2_n_5 ;
  wire \stableCount_reg[8]_i_1__2_n_6 ;
  wire \stableCount_reg[8]_i_1__2_n_7 ;
  wire [3:1]\NLW_stableCount_reg[20]_i_1__2_CO_UNCONNECTED ;
  wire [3:2]\NLW_stableCount_reg[20]_i_1__2_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hBFFFFFFFFFFFFFFF)) 
    \btn3HoldCount[0]_i_1 
       (.I0(rst),
        .I1(btn3Prev_i_4_n_0),
        .I2(btn3Prev_i_3_n_0),
        .I3(btn3Prev_i_2_n_0),
        .I4(hard_drop_i_3_n_0),
        .I5(stableCount_reg[21]),
        .O(rst_0));
  LUT6 #(
    .INIT(64'h00000000AB000000)) 
    btn3LongPressSent_i_1
       (.I0(btn3LongPressSent_reg_1),
        .I1(btn3LongPressSent_reg_2),
        .I2(btn3LongPressSent_reg_3),
        .I3(pause_toggle_i_2_n_0),
        .I4(hard_drop_i_2_n_0),
        .I5(rst),
        .O(btn3LongPressSent_reg));
  LUT6 #(
    .INIT(64'h0200000000000000)) 
    btn3Prev_i_1
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[20]),
        .I2(stableCount_reg[19]),
        .I3(btn3Prev_i_2_n_0),
        .I4(btn3Prev_i_3_n_0),
        .I5(btn3Prev_i_4_n_0),
        .O(btn3Clean));
  LUT6 #(
    .INIT(64'hAE000000AE00AE00)) 
    btn3Prev_i_2
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[17]),
        .I4(stableCount_reg[16]),
        .I5(stableCount_reg[15]),
        .O(btn3Prev_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000001500150015)) 
    btn3Prev_i_3
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[13]),
        .I2(stableCount_reg[12]),
        .I3(stableCount_reg[11]),
        .I4(stableCount_reg[10]),
        .I5(stableCount_reg[9]),
        .O(btn3Prev_i_3_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    btn3Prev_i_4
       (.I0(hard_drop_i_7_n_0),
        .I1(stableCount_reg[0]),
        .I2(stableCount_reg[1]),
        .I3(stableCount_reg[2]),
        .I4(hard_drop_i_5_n_0),
        .I5(hard_drop_i_4_n_0),
        .O(btn3Prev_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(btn3_raw),
        .Q(p_0_in__2),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \buttonSync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in__2),
        .Q(\buttonSync_reg_n_0_[1] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0002020202020202)) 
    hard_drop_i_1
       (.I0(btn3Prev),
        .I1(btn3LongPressSent_reg_1),
        .I2(rst),
        .I3(hard_drop_i_2_n_0),
        .I4(hard_drop_i_3_n_0),
        .I5(stableCount_reg[21]),
        .O(btn3Prev_reg));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    hard_drop_i_2
       (.I0(hard_drop_i_4_n_0),
        .I1(hard_drop_i_5_n_0),
        .I2(hard_drop_i_6_n_0),
        .I3(hard_drop_i_7_n_0),
        .I4(btn3Prev_i_3_n_0),
        .I5(btn3Prev_i_2_n_0),
        .O(hard_drop_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h1)) 
    hard_drop_i_3
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .O(hard_drop_i_3_n_0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    hard_drop_i_4
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[14]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[16]),
        .I4(stableCount_reg[7]),
        .I5(stableCount_reg[8]),
        .O(hard_drop_i_4_n_0));
  LUT4 #(
    .INIT(16'h0400)) 
    hard_drop_i_5
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[10]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[4]),
        .O(hard_drop_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h80)) 
    hard_drop_i_6
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(hard_drop_i_6_n_0));
  LUT6 #(
    .INIT(64'h2A2A2A002A002A00)) 
    hard_drop_i_7
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .I2(stableCount_reg[6]),
        .I3(stableCount_reg[5]),
        .I4(stableCount_reg[3]),
        .I5(stableCount_reg[4]),
        .O(hard_drop_i_7_n_0));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    pause_toggle_i_1
       (.I0(btn3LongPressSent_reg_1),
        .I1(rst),
        .I2(hard_drop_i_2_n_0),
        .I3(pause_toggle_i_2_n_0),
        .I4(btn3LongPressSent_reg_3),
        .I5(btn3LongPressSent_reg_2),
        .O(btn3LongPressSent_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h10)) 
    pause_toggle_i_2
       (.I0(stableCount_reg[19]),
        .I1(stableCount_reg[20]),
        .I2(stableCount_reg[21]),
        .O(pause_toggle_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1__2 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(\stableCount[0]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEFFFFAAAAAAAA)) 
    \stableCount[0]_i_2__2 
       (.I0(\stableCount[0]_i_4__2_n_0 ),
        .I1(\stableCount[0]_i_5__2_n_0 ),
        .I2(stableCount_reg[11]),
        .I3(stableCount_reg[12]),
        .I4(stableCount_reg[13]),
        .I5(\stableCount[0]_i_6__2_n_0 ),
        .O(\stableCount[0]_i_2__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h5555557F)) 
    \stableCount[0]_i_4__2 
       (.I0(stableCount_reg[21]),
        .I1(stableCount_reg[18]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[20]),
        .I4(stableCount_reg[19]),
        .O(\stableCount[0]_i_4__2_n_0 ));
  LUT6 #(
    .INIT(64'h55550004FFFFFFFF)) 
    \stableCount[0]_i_5__2 
       (.I0(stableCount_reg[9]),
        .I1(\stableCount[0]_i_8__2_n_0 ),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[6]),
        .I4(\stableCount[0]_i_9__2_n_0 ),
        .I5(stableCount_reg[10]),
        .O(\stableCount[0]_i_5__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \stableCount[0]_i_6__2 
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .I3(stableCount_reg[19]),
        .I4(stableCount_reg[20]),
        .O(\stableCount[0]_i_6__2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_7__2 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_7__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \stableCount[0]_i_8__2 
       (.I0(stableCount_reg[0]),
        .I1(stableCount_reg[3]),
        .I2(stableCount_reg[4]),
        .I3(stableCount_reg[2]),
        .I4(stableCount_reg[1]),
        .O(\stableCount[0]_i_8__2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \stableCount[0]_i_9__2 
       (.I0(stableCount_reg[8]),
        .I1(stableCount_reg[7]),
        .O(\stableCount[0]_i_9__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[0] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[0]_i_3__2_n_7 ),
        .Q(stableCount_reg[0]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[0]_i_3__2 
       (.CI(1'b0),
        .CO({\stableCount_reg[0]_i_3__2_n_0 ,\stableCount_reg[0]_i_3__2_n_1 ,\stableCount_reg[0]_i_3__2_n_2 ,\stableCount_reg[0]_i_3__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\stableCount_reg[0]_i_3__2_n_4 ,\stableCount_reg[0]_i_3__2_n_5 ,\stableCount_reg[0]_i_3__2_n_6 ,\stableCount_reg[0]_i_3__2_n_7 }),
        .S({stableCount_reg[3:1],\stableCount[0]_i_7__2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[10] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[8]_i_1__2_n_5 ),
        .Q(stableCount_reg[10]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[11] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[8]_i_1__2_n_4 ),
        .Q(stableCount_reg[11]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[12] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[12]_i_1__2_n_7 ),
        .Q(stableCount_reg[12]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[12]_i_1__2 
       (.CI(\stableCount_reg[8]_i_1__2_n_0 ),
        .CO({\stableCount_reg[12]_i_1__2_n_0 ,\stableCount_reg[12]_i_1__2_n_1 ,\stableCount_reg[12]_i_1__2_n_2 ,\stableCount_reg[12]_i_1__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[12]_i_1__2_n_4 ,\stableCount_reg[12]_i_1__2_n_5 ,\stableCount_reg[12]_i_1__2_n_6 ,\stableCount_reg[12]_i_1__2_n_7 }),
        .S(stableCount_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[13] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[12]_i_1__2_n_6 ),
        .Q(stableCount_reg[13]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[14] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[12]_i_1__2_n_5 ),
        .Q(stableCount_reg[14]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[15] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[12]_i_1__2_n_4 ),
        .Q(stableCount_reg[15]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[16] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[16]_i_1__2_n_7 ),
        .Q(stableCount_reg[16]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[16]_i_1__2 
       (.CI(\stableCount_reg[12]_i_1__2_n_0 ),
        .CO({\stableCount_reg[16]_i_1__2_n_0 ,\stableCount_reg[16]_i_1__2_n_1 ,\stableCount_reg[16]_i_1__2_n_2 ,\stableCount_reg[16]_i_1__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[16]_i_1__2_n_4 ,\stableCount_reg[16]_i_1__2_n_5 ,\stableCount_reg[16]_i_1__2_n_6 ,\stableCount_reg[16]_i_1__2_n_7 }),
        .S(stableCount_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[17] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[16]_i_1__2_n_6 ),
        .Q(stableCount_reg[17]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[18] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[16]_i_1__2_n_5 ),
        .Q(stableCount_reg[18]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[19] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[16]_i_1__2_n_4 ),
        .Q(stableCount_reg[19]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[1] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[0]_i_3__2_n_6 ),
        .Q(stableCount_reg[1]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[20] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[20]_i_1__2_n_7 ),
        .Q(stableCount_reg[20]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[20]_i_1__2 
       (.CI(\stableCount_reg[16]_i_1__2_n_0 ),
        .CO({\NLW_stableCount_reg[20]_i_1__2_CO_UNCONNECTED [3:1],\stableCount_reg[20]_i_1__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_stableCount_reg[20]_i_1__2_O_UNCONNECTED [3:2],\stableCount_reg[20]_i_1__2_n_6 ,\stableCount_reg[20]_i_1__2_n_7 }),
        .S({1'b0,1'b0,stableCount_reg[21:20]}));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[21] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[20]_i_1__2_n_6 ),
        .Q(stableCount_reg[21]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[2] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[0]_i_3__2_n_5 ),
        .Q(stableCount_reg[2]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[3] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[0]_i_3__2_n_4 ),
        .Q(stableCount_reg[3]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[4] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[4]_i_1__2_n_7 ),
        .Q(stableCount_reg[4]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[4]_i_1__2 
       (.CI(\stableCount_reg[0]_i_3__2_n_0 ),
        .CO({\stableCount_reg[4]_i_1__2_n_0 ,\stableCount_reg[4]_i_1__2_n_1 ,\stableCount_reg[4]_i_1__2_n_2 ,\stableCount_reg[4]_i_1__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[4]_i_1__2_n_4 ,\stableCount_reg[4]_i_1__2_n_5 ,\stableCount_reg[4]_i_1__2_n_6 ,\stableCount_reg[4]_i_1__2_n_7 }),
        .S(stableCount_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[5] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[4]_i_1__2_n_6 ),
        .Q(stableCount_reg[5]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[6] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[4]_i_1__2_n_5 ),
        .Q(stableCount_reg[6]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[7] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[4]_i_1__2_n_4 ),
        .Q(stableCount_reg[7]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[8] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[8]_i_1__2_n_7 ),
        .Q(stableCount_reg[8]),
        .R(\stableCount[0]_i_1__2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \stableCount_reg[8]_i_1__2 
       (.CI(\stableCount_reg[4]_i_1__2_n_0 ),
        .CO({\stableCount_reg[8]_i_1__2_n_0 ,\stableCount_reg[8]_i_1__2_n_1 ,\stableCount_reg[8]_i_1__2_n_2 ,\stableCount_reg[8]_i_1__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\stableCount_reg[8]_i_1__2_n_4 ,\stableCount_reg[8]_i_1__2_n_5 ,\stableCount_reg[8]_i_1__2_n_6 ,\stableCount_reg[8]_i_1__2_n_7 }),
        .S(stableCount_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \stableCount_reg[9] 
       (.C(clk),
        .CE(\stableCount[0]_i_2__2_n_0 ),
        .D(\stableCount_reg[8]_i_1__2_n_6 ),
        .Q(stableCount_reg[9]),
        .R(\stableCount[0]_i_1__2_n_0 ));
endmodule

(* ORIG_REF_NAME = "tetris_input" *) 
module tetris_game_tetris_input_0_0_tetris_input
   (rotate_cw,
    soft_drop,
    hold_swap,
    hard_drop,
    pause_toggle,
    clk,
    btn0_raw,
    rst,
    btn1_raw,
    btn2_raw,
    btn3_raw);
  output rotate_cw;
  output soft_drop;
  output hold_swap;
  output hard_drop;
  output pause_toggle;
  input clk;
  input btn0_raw;
  input rst;
  input btn1_raw;
  input btn2_raw;
  input btn3_raw;

  wire btn0Prev;
  wire btn0_raw;
  wire btn1Clean;
  wire btn1Prev;
  wire btn1_raw;
  wire btn2Clean;
  wire btn2Prev;
  wire btn2_raw;
  wire btn3Clean;
  wire \btn3HoldCount[0]_i_4_n_0 ;
  wire \btn3HoldCount[0]_i_5_n_0 ;
  wire \btn3HoldCount[0]_i_6_n_0 ;
  wire [24:4]btn3HoldCount_reg;
  wire \btn3HoldCount_reg[0]_i_3_n_0 ;
  wire \btn3HoldCount_reg[0]_i_3_n_1 ;
  wire \btn3HoldCount_reg[0]_i_3_n_2 ;
  wire \btn3HoldCount_reg[0]_i_3_n_3 ;
  wire \btn3HoldCount_reg[0]_i_3_n_4 ;
  wire \btn3HoldCount_reg[0]_i_3_n_5 ;
  wire \btn3HoldCount_reg[0]_i_3_n_6 ;
  wire \btn3HoldCount_reg[0]_i_3_n_7 ;
  wire \btn3HoldCount_reg[12]_i_1_n_0 ;
  wire \btn3HoldCount_reg[12]_i_1_n_1 ;
  wire \btn3HoldCount_reg[12]_i_1_n_2 ;
  wire \btn3HoldCount_reg[12]_i_1_n_3 ;
  wire \btn3HoldCount_reg[12]_i_1_n_4 ;
  wire \btn3HoldCount_reg[12]_i_1_n_5 ;
  wire \btn3HoldCount_reg[12]_i_1_n_6 ;
  wire \btn3HoldCount_reg[12]_i_1_n_7 ;
  wire \btn3HoldCount_reg[16]_i_1_n_0 ;
  wire \btn3HoldCount_reg[16]_i_1_n_1 ;
  wire \btn3HoldCount_reg[16]_i_1_n_2 ;
  wire \btn3HoldCount_reg[16]_i_1_n_3 ;
  wire \btn3HoldCount_reg[16]_i_1_n_4 ;
  wire \btn3HoldCount_reg[16]_i_1_n_5 ;
  wire \btn3HoldCount_reg[16]_i_1_n_6 ;
  wire \btn3HoldCount_reg[16]_i_1_n_7 ;
  wire \btn3HoldCount_reg[20]_i_1_n_0 ;
  wire \btn3HoldCount_reg[20]_i_1_n_1 ;
  wire \btn3HoldCount_reg[20]_i_1_n_2 ;
  wire \btn3HoldCount_reg[20]_i_1_n_3 ;
  wire \btn3HoldCount_reg[20]_i_1_n_4 ;
  wire \btn3HoldCount_reg[20]_i_1_n_5 ;
  wire \btn3HoldCount_reg[20]_i_1_n_6 ;
  wire \btn3HoldCount_reg[20]_i_1_n_7 ;
  wire \btn3HoldCount_reg[24]_i_1_n_7 ;
  wire \btn3HoldCount_reg[4]_i_1_n_0 ;
  wire \btn3HoldCount_reg[4]_i_1_n_1 ;
  wire \btn3HoldCount_reg[4]_i_1_n_2 ;
  wire \btn3HoldCount_reg[4]_i_1_n_3 ;
  wire \btn3HoldCount_reg[4]_i_1_n_4 ;
  wire \btn3HoldCount_reg[4]_i_1_n_5 ;
  wire \btn3HoldCount_reg[4]_i_1_n_6 ;
  wire \btn3HoldCount_reg[4]_i_1_n_7 ;
  wire \btn3HoldCount_reg[8]_i_1_n_0 ;
  wire \btn3HoldCount_reg[8]_i_1_n_1 ;
  wire \btn3HoldCount_reg[8]_i_1_n_2 ;
  wire \btn3HoldCount_reg[8]_i_1_n_3 ;
  wire \btn3HoldCount_reg[8]_i_1_n_4 ;
  wire \btn3HoldCount_reg[8]_i_1_n_5 ;
  wire \btn3HoldCount_reg[8]_i_1_n_6 ;
  wire \btn3HoldCount_reg[8]_i_1_n_7 ;
  wire \btn3HoldCount_reg_n_0_[0] ;
  wire \btn3HoldCount_reg_n_0_[1] ;
  wire \btn3HoldCount_reg_n_0_[2] ;
  wire \btn3HoldCount_reg_n_0_[3] ;
  wire btn3LongPressSent_reg_n_0;
  wire btn3Prev;
  wire btn3_raw;
  wire clk;
  wire dbnc;
  wire hard_drop;
  wire hold_swap;
  wire menu_left0;
  wire menu_right0;
  wire menu_select0;
  wire pause_toggle;
  wire pause_toggle0;
  wire pause_toggle_i_3_n_0;
  wire pause_toggle_i_4_n_0;
  wire pause_toggle_i_5_n_0;
  wire pause_toggle_i_6_n_0;
  wire pause_toggle_i_7_n_0;
  wire pause_toggle_i_8_n_0;
  wire pause_toggle_i_9_n_0;
  wire rotate_cw;
  wire rst;
  wire soft_drop;
  wire \use_debounce_gen.db3_n_0 ;
  wire \use_debounce_gen.db3_n_1 ;
  wire \use_debounce_gen.db3_n_2 ;
  wire \use_debounce_gen.db3_n_3 ;
  wire [3:0]\NLW_btn3HoldCount_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_btn3HoldCount_reg[24]_i_1_O_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    btn0Prev_reg
       (.C(clk),
        .CE(1'b1),
        .D(dbnc),
        .Q(btn0Prev),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    btn1Prev_reg
       (.C(clk),
        .CE(1'b1),
        .D(btn1Clean),
        .Q(btn1Prev),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    btn2Prev_reg
       (.C(clk),
        .CE(1'b1),
        .D(btn2Clean),
        .Q(btn2Prev),
        .R(rst));
  LUT5 #(
    .INIT(32'hEAFFFFFF)) 
    \btn3HoldCount[0]_i_2 
       (.I0(pause_toggle_i_4_n_0),
        .I1(\btn3HoldCount[0]_i_4_n_0 ),
        .I2(\btn3HoldCount[0]_i_5_n_0 ),
        .I3(btn3HoldCount_reg[23]),
        .I4(btn3HoldCount_reg[24]),
        .O(pause_toggle0));
  LUT3 #(
    .INIT(8'h01)) 
    \btn3HoldCount[0]_i_4 
       (.I0(btn3HoldCount_reg[17]),
        .I1(btn3HoldCount_reg[16]),
        .I2(btn3HoldCount_reg[21]),
        .O(\btn3HoldCount[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAEFFF)) 
    \btn3HoldCount[0]_i_5 
       (.I0(pause_toggle_i_6_n_0),
        .I1(pause_toggle_i_7_n_0),
        .I2(btn3HoldCount_reg[10]),
        .I3(btn3HoldCount_reg[9]),
        .I4(btn3HoldCount_reg[13]),
        .I5(btn3HoldCount_reg[11]),
        .O(\btn3HoldCount[0]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \btn3HoldCount[0]_i_6 
       (.I0(\btn3HoldCount_reg_n_0_[0] ),
        .O(\btn3HoldCount[0]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[0] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[0]_i_3_n_7 ),
        .Q(\btn3HoldCount_reg_n_0_[0] ),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\btn3HoldCount_reg[0]_i_3_n_0 ,\btn3HoldCount_reg[0]_i_3_n_1 ,\btn3HoldCount_reg[0]_i_3_n_2 ,\btn3HoldCount_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\btn3HoldCount_reg[0]_i_3_n_4 ,\btn3HoldCount_reg[0]_i_3_n_5 ,\btn3HoldCount_reg[0]_i_3_n_6 ,\btn3HoldCount_reg[0]_i_3_n_7 }),
        .S({\btn3HoldCount_reg_n_0_[3] ,\btn3HoldCount_reg_n_0_[2] ,\btn3HoldCount_reg_n_0_[1] ,\btn3HoldCount[0]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[10] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[8]_i_1_n_5 ),
        .Q(btn3HoldCount_reg[10]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[11] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[8]_i_1_n_4 ),
        .Q(btn3HoldCount_reg[11]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[12] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[12]_i_1_n_7 ),
        .Q(btn3HoldCount_reg[12]),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[12]_i_1 
       (.CI(\btn3HoldCount_reg[8]_i_1_n_0 ),
        .CO({\btn3HoldCount_reg[12]_i_1_n_0 ,\btn3HoldCount_reg[12]_i_1_n_1 ,\btn3HoldCount_reg[12]_i_1_n_2 ,\btn3HoldCount_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\btn3HoldCount_reg[12]_i_1_n_4 ,\btn3HoldCount_reg[12]_i_1_n_5 ,\btn3HoldCount_reg[12]_i_1_n_6 ,\btn3HoldCount_reg[12]_i_1_n_7 }),
        .S(btn3HoldCount_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[13] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[12]_i_1_n_6 ),
        .Q(btn3HoldCount_reg[13]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[14] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[12]_i_1_n_5 ),
        .Q(btn3HoldCount_reg[14]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[15] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[12]_i_1_n_4 ),
        .Q(btn3HoldCount_reg[15]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[16] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[16]_i_1_n_7 ),
        .Q(btn3HoldCount_reg[16]),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[16]_i_1 
       (.CI(\btn3HoldCount_reg[12]_i_1_n_0 ),
        .CO({\btn3HoldCount_reg[16]_i_1_n_0 ,\btn3HoldCount_reg[16]_i_1_n_1 ,\btn3HoldCount_reg[16]_i_1_n_2 ,\btn3HoldCount_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\btn3HoldCount_reg[16]_i_1_n_4 ,\btn3HoldCount_reg[16]_i_1_n_5 ,\btn3HoldCount_reg[16]_i_1_n_6 ,\btn3HoldCount_reg[16]_i_1_n_7 }),
        .S(btn3HoldCount_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[17] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[16]_i_1_n_6 ),
        .Q(btn3HoldCount_reg[17]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[18] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[16]_i_1_n_5 ),
        .Q(btn3HoldCount_reg[18]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[19] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[16]_i_1_n_4 ),
        .Q(btn3HoldCount_reg[19]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[1] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[0]_i_3_n_6 ),
        .Q(\btn3HoldCount_reg_n_0_[1] ),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[20] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[20]_i_1_n_7 ),
        .Q(btn3HoldCount_reg[20]),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[20]_i_1 
       (.CI(\btn3HoldCount_reg[16]_i_1_n_0 ),
        .CO({\btn3HoldCount_reg[20]_i_1_n_0 ,\btn3HoldCount_reg[20]_i_1_n_1 ,\btn3HoldCount_reg[20]_i_1_n_2 ,\btn3HoldCount_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\btn3HoldCount_reg[20]_i_1_n_4 ,\btn3HoldCount_reg[20]_i_1_n_5 ,\btn3HoldCount_reg[20]_i_1_n_6 ,\btn3HoldCount_reg[20]_i_1_n_7 }),
        .S(btn3HoldCount_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[21] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[20]_i_1_n_6 ),
        .Q(btn3HoldCount_reg[21]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[22] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[20]_i_1_n_5 ),
        .Q(btn3HoldCount_reg[22]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[23] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[20]_i_1_n_4 ),
        .Q(btn3HoldCount_reg[23]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[24] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[24]_i_1_n_7 ),
        .Q(btn3HoldCount_reg[24]),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[24]_i_1 
       (.CI(\btn3HoldCount_reg[20]_i_1_n_0 ),
        .CO(\NLW_btn3HoldCount_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_btn3HoldCount_reg[24]_i_1_O_UNCONNECTED [3:1],\btn3HoldCount_reg[24]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,btn3HoldCount_reg[24]}));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[2] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[0]_i_3_n_5 ),
        .Q(\btn3HoldCount_reg_n_0_[2] ),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[3] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[0]_i_3_n_4 ),
        .Q(\btn3HoldCount_reg_n_0_[3] ),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[4] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[4]_i_1_n_7 ),
        .Q(btn3HoldCount_reg[4]),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[4]_i_1 
       (.CI(\btn3HoldCount_reg[0]_i_3_n_0 ),
        .CO({\btn3HoldCount_reg[4]_i_1_n_0 ,\btn3HoldCount_reg[4]_i_1_n_1 ,\btn3HoldCount_reg[4]_i_1_n_2 ,\btn3HoldCount_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\btn3HoldCount_reg[4]_i_1_n_4 ,\btn3HoldCount_reg[4]_i_1_n_5 ,\btn3HoldCount_reg[4]_i_1_n_6 ,\btn3HoldCount_reg[4]_i_1_n_7 }),
        .S(btn3HoldCount_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[5] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[4]_i_1_n_6 ),
        .Q(btn3HoldCount_reg[5]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[6] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[4]_i_1_n_5 ),
        .Q(btn3HoldCount_reg[6]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[7] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[4]_i_1_n_4 ),
        .Q(btn3HoldCount_reg[7]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[8] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[8]_i_1_n_7 ),
        .Q(btn3HoldCount_reg[8]),
        .R(\use_debounce_gen.db3_n_2 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \btn3HoldCount_reg[8]_i_1 
       (.CI(\btn3HoldCount_reg[4]_i_1_n_0 ),
        .CO({\btn3HoldCount_reg[8]_i_1_n_0 ,\btn3HoldCount_reg[8]_i_1_n_1 ,\btn3HoldCount_reg[8]_i_1_n_2 ,\btn3HoldCount_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\btn3HoldCount_reg[8]_i_1_n_4 ,\btn3HoldCount_reg[8]_i_1_n_5 ,\btn3HoldCount_reg[8]_i_1_n_6 ,\btn3HoldCount_reg[8]_i_1_n_7 }),
        .S(btn3HoldCount_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \btn3HoldCount_reg[9] 
       (.C(clk),
        .CE(pause_toggle0),
        .D(\btn3HoldCount_reg[8]_i_1_n_6 ),
        .Q(btn3HoldCount_reg[9]),
        .R(\use_debounce_gen.db3_n_2 ));
  FDRE #(
    .INIT(1'b0)) 
    btn3LongPressSent_reg
       (.C(clk),
        .CE(1'b1),
        .D(\use_debounce_gen.db3_n_0 ),
        .Q(btn3LongPressSent_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    btn3Prev_reg
       (.C(clk),
        .CE(1'b1),
        .D(btn3Clean),
        .Q(btn3Prev),
        .R(rst));
  FDRE hard_drop_reg
       (.C(clk),
        .CE(1'b1),
        .D(\use_debounce_gen.db3_n_3 ),
        .Q(hard_drop),
        .R(1'b0));
  FDRE menu_left_reg
       (.C(clk),
        .CE(1'b1),
        .D(menu_left0),
        .Q(rotate_cw),
        .R(rst));
  FDRE menu_right_reg
       (.C(clk),
        .CE(1'b1),
        .D(menu_right0),
        .Q(soft_drop),
        .R(rst));
  FDRE menu_select_reg
       (.C(clk),
        .CE(1'b1),
        .D(menu_select0),
        .Q(hold_swap),
        .R(rst));
  LUT6 #(
    .INIT(64'hFFFEEEEEAAAAAAAA)) 
    pause_toggle_i_3
       (.I0(pause_toggle_i_5_n_0),
        .I1(pause_toggle_i_6_n_0),
        .I2(pause_toggle_i_7_n_0),
        .I3(pause_toggle_i_8_n_0),
        .I4(pause_toggle_i_9_n_0),
        .I5(\btn3HoldCount[0]_i_4_n_0 ),
        .O(pause_toggle_i_3_n_0));
  LUT5 #(
    .INIT(32'h0F7F0FFF)) 
    pause_toggle_i_4
       (.I0(btn3HoldCount_reg[19]),
        .I1(btn3HoldCount_reg[18]),
        .I2(btn3HoldCount_reg[22]),
        .I3(btn3HoldCount_reg[21]),
        .I4(btn3HoldCount_reg[20]),
        .O(pause_toggle_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    pause_toggle_i_5
       (.I0(btn3HoldCount_reg[23]),
        .I1(btn3HoldCount_reg[24]),
        .O(pause_toggle_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h777F)) 
    pause_toggle_i_6
       (.I0(btn3HoldCount_reg[15]),
        .I1(btn3HoldCount_reg[14]),
        .I2(btn3HoldCount_reg[12]),
        .I3(btn3HoldCount_reg[13]),
        .O(pause_toggle_i_6_n_0));
  LUT5 #(
    .INIT(32'h01010111)) 
    pause_toggle_i_7
       (.I0(btn3HoldCount_reg[8]),
        .I1(btn3HoldCount_reg[7]),
        .I2(btn3HoldCount_reg[6]),
        .I3(btn3HoldCount_reg[5]),
        .I4(btn3HoldCount_reg[4]),
        .O(pause_toggle_i_7_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    pause_toggle_i_8
       (.I0(btn3HoldCount_reg[9]),
        .I1(btn3HoldCount_reg[10]),
        .O(pause_toggle_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h1)) 
    pause_toggle_i_9
       (.I0(btn3HoldCount_reg[13]),
        .I1(btn3HoldCount_reg[11]),
        .O(pause_toggle_i_9_n_0));
  FDRE pause_toggle_reg
       (.C(clk),
        .CE(1'b1),
        .D(\use_debounce_gen.db3_n_1 ),
        .Q(pause_toggle),
        .R(1'b0));
  tetris_game_tetris_input_0_0_debounce \use_debounce_gen.db0 
       (.btn0Prev(btn0Prev),
        .btn0_raw(btn0_raw),
        .clk(clk),
        .dbnc(dbnc),
        .menu_left0(menu_left0));
  tetris_game_tetris_input_0_0_debounce_0 \use_debounce_gen.db1 
       (.btn1Clean(btn1Clean),
        .btn1Prev(btn1Prev),
        .btn1_raw(btn1_raw),
        .clk(clk),
        .menu_right0(menu_right0));
  tetris_game_tetris_input_0_0_debounce_1 \use_debounce_gen.db2 
       (.btn2Clean(btn2Clean),
        .btn2Prev(btn2Prev),
        .btn2_raw(btn2_raw),
        .clk(clk),
        .menu_select0(menu_select0));
  tetris_game_tetris_input_0_0_debounce_2 \use_debounce_gen.db3 
       (.btn3Clean(btn3Clean),
        .btn3LongPressSent_reg(\use_debounce_gen.db3_n_0 ),
        .btn3LongPressSent_reg_0(\use_debounce_gen.db3_n_1 ),
        .btn3LongPressSent_reg_1(btn3LongPressSent_reg_n_0),
        .btn3LongPressSent_reg_2(pause_toggle_i_4_n_0),
        .btn3LongPressSent_reg_3(pause_toggle_i_3_n_0),
        .btn3Prev(btn3Prev),
        .btn3Prev_reg(\use_debounce_gen.db3_n_3 ),
        .btn3_raw(btn3_raw),
        .clk(clk),
        .rst(rst),
        .rst_0(\use_debounce_gen.db3_n_2 ));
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
