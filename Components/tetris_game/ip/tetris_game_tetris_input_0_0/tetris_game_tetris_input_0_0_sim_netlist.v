// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Fri May  1 19:53:05 2026
// Host        : Nexus running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/abill/Desktop/Code
//               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_input_0_0/tetris_game_tetris_input_0_0_sim_netlist.v}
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

  wire \<const0> ;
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

  assign menu_left = hold_swap;
  assign menu_right = rotate_cw;
  assign menu_select = pause_toggle;
  assign soft_drop = \<const0> ;
  GND GND
       (.G(\<const0> ));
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
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "debounce" *) 
module tetris_game_tetris_input_0_0_debounce
   (hard_drop0,
    dbnc,
    clk,
    btn0Prev,
    btn0_raw);
  output hard_drop0;
  output dbnc;
  input clk;
  input btn0Prev;
  input btn0_raw;

  wire btn0Prev;
  wire btn0Prev_i_2_n_0;
  wire btn0Prev_i_3_n_0;
  wire btn0Prev_i_4_n_0;
  wire btn0Prev_i_5_n_0;
  wire btn0Prev_i_6_n_0;
  wire btn0Prev_i_7_n_0;
  wire btn0_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clk;
  wire dbnc;
  wire hard_drop0;
  wire [1:1]p_0_in;
  wire \stableCount[0]_i_1__2_n_0 ;
  wire \stableCount[0]_i_2__2_n_0 ;
  wire \stableCount[0]_i_4__2_n_0 ;
  wire \stableCount[0]_i_5__2_n_0 ;
  wire \stableCount[0]_i_6__2_n_0 ;
  wire \stableCount[0]_i_7__2_n_0 ;
  wire \stableCount[0]_i_8__2_n_0 ;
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
    .INIT(64'h0000000000001000)) 
    btn0Prev_i_1
       (.I0(btn0Prev_i_2_n_0),
        .I1(btn0Prev_i_3_n_0),
        .I2(btn0Prev_i_4_n_0),
        .I3(btn0Prev_i_5_n_0),
        .I4(btn0Prev_i_6_n_0),
        .I5(btn0Prev_i_7_n_0),
        .O(dbnc));
  LUT3 #(
    .INIT(8'h7F)) 
    btn0Prev_i_2
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(btn0Prev_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    btn0Prev_i_3
       (.I0(stableCount_reg[7]),
        .I1(stableCount_reg[8]),
        .I2(stableCount_reg[3]),
        .I3(stableCount_reg[4]),
        .O(btn0Prev_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    btn0Prev_i_4
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .O(btn0Prev_i_4_n_0));
  LUT4 #(
    .INIT(16'h2000)) 
    btn0Prev_i_5
       (.I0(stableCount_reg[10]),
        .I1(stableCount_reg[9]),
        .I2(stableCount_reg[21]),
        .I3(stableCount_reg[13]),
        .O(btn0Prev_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    btn0Prev_i_6
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[12]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[20]),
        .O(btn0Prev_i_6_n_0));
  LUT4 #(
    .INIT(16'hEFFF)) 
    btn0Prev_i_7
       (.I0(stableCount_reg[5]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .O(btn0Prev_i_7_n_0));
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
  LUT2 #(
    .INIT(4'h2)) 
    hard_drop_i_1
       (.I0(dbnc),
        .I1(btn0Prev),
        .O(hard_drop0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1__2 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(\stableCount[0]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'h5DDDDDDD5DDD5DDD)) 
    \stableCount[0]_i_2__2 
       (.I0(stableCount_reg[21]),
        .I1(\stableCount[0]_i_4__2_n_0 ),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .I4(\stableCount[0]_i_5__2_n_0 ),
        .I5(btn0Prev_i_4_n_0),
        .O(\stableCount[0]_i_2__2_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_4__2 
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .O(\stableCount[0]_i_4__2_n_0 ));
  LUT6 #(
    .INIT(64'h80808088AAAAAAAA)) 
    \stableCount[0]_i_5__2 
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[10]),
        .I2(\stableCount[0]_i_7__2_n_0 ),
        .I3(btn0Prev_i_3_n_0),
        .I4(btn0Prev_i_2_n_0),
        .I5(\stableCount[0]_i_8__2_n_0 ),
        .O(\stableCount[0]_i_5__2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_6__2 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_6__2_n_0 ));
  LUT5 #(
    .INIT(32'hFEAAAAAA)) 
    \stableCount[0]_i_7__2 
       (.I0(stableCount_reg[9]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[8]),
        .I4(stableCount_reg[7]),
        .O(\stableCount[0]_i_7__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_8__2 
       (.I0(stableCount_reg[12]),
        .I1(stableCount_reg[11]),
        .O(\stableCount[0]_i_8__2_n_0 ));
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
        .S({stableCount_reg[3:1],\stableCount[0]_i_6__2_n_0 }));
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

(* ORIG_REF_NAME = "debounce" *) 
module tetris_game_tetris_input_0_0_debounce_0
   (menu_left0,
    btn1Clean,
    clk,
    btn1Prev,
    btn1_raw);
  output menu_left0;
  output btn1Clean;
  input clk;
  input btn1Prev;
  input btn1_raw;

  wire btn1Clean;
  wire btn1Prev;
  wire btn1Prev_i_2_n_0;
  wire btn1Prev_i_3_n_0;
  wire btn1Prev_i_4_n_0;
  wire btn1Prev_i_5_n_0;
  wire btn1Prev_i_6_n_0;
  wire btn1Prev_i_7_n_0;
  wire btn1_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clear;
  wire clk;
  wire menu_left0;
  wire [1:1]p_0_in__0;
  wire sel;
  wire \stableCount[0]_i_4_n_0 ;
  wire \stableCount[0]_i_5_n_0 ;
  wire \stableCount[0]_i_6_n_0 ;
  wire \stableCount[0]_i_7_n_0 ;
  wire \stableCount[0]_i_8_n_0 ;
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

  LUT6 #(
    .INIT(64'h0000000000001000)) 
    btn1Prev_i_1
       (.I0(btn1Prev_i_2_n_0),
        .I1(btn1Prev_i_3_n_0),
        .I2(btn1Prev_i_4_n_0),
        .I3(btn1Prev_i_5_n_0),
        .I4(btn1Prev_i_6_n_0),
        .I5(btn1Prev_i_7_n_0),
        .O(btn1Clean));
  LUT3 #(
    .INIT(8'h7F)) 
    btn1Prev_i_2
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(btn1Prev_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    btn1Prev_i_3
       (.I0(stableCount_reg[7]),
        .I1(stableCount_reg[8]),
        .I2(stableCount_reg[3]),
        .I3(stableCount_reg[4]),
        .O(btn1Prev_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    btn1Prev_i_4
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .O(btn1Prev_i_4_n_0));
  LUT4 #(
    .INIT(16'h2000)) 
    btn1Prev_i_5
       (.I0(stableCount_reg[10]),
        .I1(stableCount_reg[9]),
        .I2(stableCount_reg[21]),
        .I3(stableCount_reg[13]),
        .O(btn1Prev_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    btn1Prev_i_6
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[12]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[20]),
        .O(btn1Prev_i_6_n_0));
  LUT4 #(
    .INIT(16'hEFFF)) 
    btn1Prev_i_7
       (.I0(stableCount_reg[5]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .O(btn1Prev_i_7_n_0));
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
  LUT2 #(
    .INIT(4'h2)) 
    menu_left_i_1
       (.I0(btn1Clean),
        .I1(btn1Prev),
        .O(menu_left0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(clear));
  LUT6 #(
    .INIT(64'h5DDDDDDD5DDD5DDD)) 
    \stableCount[0]_i_2 
       (.I0(stableCount_reg[21]),
        .I1(\stableCount[0]_i_4_n_0 ),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .I4(\stableCount[0]_i_5_n_0 ),
        .I5(btn1Prev_i_4_n_0),
        .O(sel));
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_4 
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .O(\stableCount[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h80808088AAAAAAAA)) 
    \stableCount[0]_i_5 
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[10]),
        .I2(\stableCount[0]_i_7_n_0 ),
        .I3(btn1Prev_i_3_n_0),
        .I4(btn1Prev_i_2_n_0),
        .I5(\stableCount[0]_i_8_n_0 ),
        .O(\stableCount[0]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_6 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFEAAAAAA)) 
    \stableCount[0]_i_7 
       (.I0(stableCount_reg[9]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[8]),
        .I4(stableCount_reg[7]),
        .O(\stableCount[0]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_8 
       (.I0(stableCount_reg[12]),
        .I1(stableCount_reg[11]),
        .O(\stableCount[0]_i_8_n_0 ));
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
        .S({stableCount_reg[3:1],\stableCount[0]_i_6_n_0 }));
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
module tetris_game_tetris_input_0_0_debounce_1
   (menu_right0,
    btn2Clean,
    clk,
    btn2Prev,
    btn2_raw);
  output menu_right0;
  output btn2Clean;
  input clk;
  input btn2Prev;
  input btn2_raw;

  wire btn2Clean;
  wire btn2Prev;
  wire btn2Prev_i_2_n_0;
  wire btn2Prev_i_3_n_0;
  wire btn2Prev_i_4_n_0;
  wire btn2Prev_i_5_n_0;
  wire btn2Prev_i_6_n_0;
  wire btn2Prev_i_7_n_0;
  wire btn2_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clk;
  wire menu_right0;
  wire [1:1]p_0_in__1;
  wire \stableCount[0]_i_1__0_n_0 ;
  wire \stableCount[0]_i_2__0_n_0 ;
  wire \stableCount[0]_i_4__0_n_0 ;
  wire \stableCount[0]_i_5__0_n_0 ;
  wire \stableCount[0]_i_6__0_n_0 ;
  wire \stableCount[0]_i_7__0_n_0 ;
  wire \stableCount[0]_i_8__0_n_0 ;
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

  LUT6 #(
    .INIT(64'h0000000000001000)) 
    btn2Prev_i_1
       (.I0(btn2Prev_i_2_n_0),
        .I1(btn2Prev_i_3_n_0),
        .I2(btn2Prev_i_4_n_0),
        .I3(btn2Prev_i_5_n_0),
        .I4(btn2Prev_i_6_n_0),
        .I5(btn2Prev_i_7_n_0),
        .O(btn2Clean));
  LUT3 #(
    .INIT(8'h7F)) 
    btn2Prev_i_2
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(btn2Prev_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    btn2Prev_i_3
       (.I0(stableCount_reg[7]),
        .I1(stableCount_reg[8]),
        .I2(stableCount_reg[3]),
        .I3(stableCount_reg[4]),
        .O(btn2Prev_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    btn2Prev_i_4
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .O(btn2Prev_i_4_n_0));
  LUT4 #(
    .INIT(16'h2000)) 
    btn2Prev_i_5
       (.I0(stableCount_reg[10]),
        .I1(stableCount_reg[9]),
        .I2(stableCount_reg[21]),
        .I3(stableCount_reg[13]),
        .O(btn2Prev_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    btn2Prev_i_6
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[12]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[20]),
        .O(btn2Prev_i_6_n_0));
  LUT4 #(
    .INIT(16'hEFFF)) 
    btn2Prev_i_7
       (.I0(stableCount_reg[5]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .O(btn2Prev_i_7_n_0));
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
  LUT2 #(
    .INIT(4'h2)) 
    menu_right_i_1
       (.I0(btn2Clean),
        .I1(btn2Prev),
        .O(menu_right0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1__0 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(\stableCount[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h5DDDDDDD5DDD5DDD)) 
    \stableCount[0]_i_2__0 
       (.I0(stableCount_reg[21]),
        .I1(\stableCount[0]_i_4__0_n_0 ),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .I4(\stableCount[0]_i_5__0_n_0 ),
        .I5(btn2Prev_i_4_n_0),
        .O(\stableCount[0]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_4__0 
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .O(\stableCount[0]_i_4__0_n_0 ));
  LUT6 #(
    .INIT(64'h80808088AAAAAAAA)) 
    \stableCount[0]_i_5__0 
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[10]),
        .I2(\stableCount[0]_i_7__0_n_0 ),
        .I3(btn2Prev_i_3_n_0),
        .I4(btn2Prev_i_2_n_0),
        .I5(\stableCount[0]_i_8__0_n_0 ),
        .O(\stableCount[0]_i_5__0_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_6__0 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_6__0_n_0 ));
  LUT5 #(
    .INIT(32'hFEAAAAAA)) 
    \stableCount[0]_i_7__0 
       (.I0(stableCount_reg[9]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[8]),
        .I4(stableCount_reg[7]),
        .O(\stableCount[0]_i_7__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_8__0 
       (.I0(stableCount_reg[12]),
        .I1(stableCount_reg[11]),
        .O(\stableCount[0]_i_8__0_n_0 ));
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
        .S({stableCount_reg[3:1],\stableCount[0]_i_6__0_n_0 }));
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
module tetris_game_tetris_input_0_0_debounce_2
   (menu_select0,
    btn3Clean,
    clk,
    btn3Prev,
    btn3_raw);
  output menu_select0;
  output btn3Clean;
  input clk;
  input btn3Prev;
  input btn3_raw;

  wire btn3Clean;
  wire btn3Prev;
  wire btn3Prev_i_2_n_0;
  wire btn3Prev_i_3_n_0;
  wire btn3Prev_i_4_n_0;
  wire btn3Prev_i_5_n_0;
  wire btn3Prev_i_6_n_0;
  wire btn3Prev_i_7_n_0;
  wire btn3_raw;
  wire \buttonSync_reg_n_0_[1] ;
  wire clk;
  wire menu_select0;
  wire [1:1]p_0_in__2;
  wire \stableCount[0]_i_1__1_n_0 ;
  wire \stableCount[0]_i_2__1_n_0 ;
  wire \stableCount[0]_i_4__1_n_0 ;
  wire \stableCount[0]_i_5__1_n_0 ;
  wire \stableCount[0]_i_6__1_n_0 ;
  wire \stableCount[0]_i_7__1_n_0 ;
  wire \stableCount[0]_i_8__1_n_0 ;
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

  LUT6 #(
    .INIT(64'h0000000000001000)) 
    btn3Prev_i_1
       (.I0(btn3Prev_i_2_n_0),
        .I1(btn3Prev_i_3_n_0),
        .I2(btn3Prev_i_4_n_0),
        .I3(btn3Prev_i_5_n_0),
        .I4(btn3Prev_i_6_n_0),
        .I5(btn3Prev_i_7_n_0),
        .O(btn3Clean));
  LUT3 #(
    .INIT(8'h7F)) 
    btn3Prev_i_2
       (.I0(stableCount_reg[2]),
        .I1(stableCount_reg[1]),
        .I2(stableCount_reg[0]),
        .O(btn3Prev_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    btn3Prev_i_3
       (.I0(stableCount_reg[7]),
        .I1(stableCount_reg[8]),
        .I2(stableCount_reg[3]),
        .I3(stableCount_reg[4]),
        .O(btn3Prev_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    btn3Prev_i_4
       (.I0(stableCount_reg[14]),
        .I1(stableCount_reg[15]),
        .I2(stableCount_reg[16]),
        .O(btn3Prev_i_4_n_0));
  LUT4 #(
    .INIT(16'h2000)) 
    btn3Prev_i_5
       (.I0(stableCount_reg[10]),
        .I1(stableCount_reg[9]),
        .I2(stableCount_reg[21]),
        .I3(stableCount_reg[13]),
        .O(btn3Prev_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    btn3Prev_i_6
       (.I0(stableCount_reg[11]),
        .I1(stableCount_reg[12]),
        .I2(stableCount_reg[19]),
        .I3(stableCount_reg[20]),
        .O(btn3Prev_i_6_n_0));
  LUT4 #(
    .INIT(16'hEFFF)) 
    btn3Prev_i_7
       (.I0(stableCount_reg[5]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .O(btn3Prev_i_7_n_0));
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
  LUT2 #(
    .INIT(4'h2)) 
    menu_select_i_1
       (.I0(btn3Clean),
        .I1(btn3Prev),
        .O(menu_select0));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_1__1 
       (.I0(\buttonSync_reg_n_0_[1] ),
        .O(\stableCount[0]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h5DDDDDDD5DDD5DDD)) 
    \stableCount[0]_i_2__1 
       (.I0(stableCount_reg[21]),
        .I1(\stableCount[0]_i_4__1_n_0 ),
        .I2(stableCount_reg[17]),
        .I3(stableCount_reg[18]),
        .I4(\stableCount[0]_i_5__1_n_0 ),
        .I5(btn3Prev_i_4_n_0),
        .O(\stableCount[0]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_4__1 
       (.I0(stableCount_reg[20]),
        .I1(stableCount_reg[19]),
        .O(\stableCount[0]_i_4__1_n_0 ));
  LUT6 #(
    .INIT(64'h80808088AAAAAAAA)) 
    \stableCount[0]_i_5__1 
       (.I0(stableCount_reg[13]),
        .I1(stableCount_reg[10]),
        .I2(\stableCount[0]_i_7__1_n_0 ),
        .I3(btn3Prev_i_3_n_0),
        .I4(btn3Prev_i_2_n_0),
        .I5(\stableCount[0]_i_8__1_n_0 ),
        .O(\stableCount[0]_i_5__1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \stableCount[0]_i_6__1 
       (.I0(stableCount_reg[0]),
        .O(\stableCount[0]_i_6__1_n_0 ));
  LUT5 #(
    .INIT(32'hFEAAAAAA)) 
    \stableCount[0]_i_7__1 
       (.I0(stableCount_reg[9]),
        .I1(stableCount_reg[6]),
        .I2(stableCount_reg[5]),
        .I3(stableCount_reg[8]),
        .I4(stableCount_reg[7]),
        .O(\stableCount[0]_i_7__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \stableCount[0]_i_8__1 
       (.I0(stableCount_reg[12]),
        .I1(stableCount_reg[11]),
        .O(\stableCount[0]_i_8__1_n_0 ));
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
        .S({stableCount_reg[3:1],\stableCount[0]_i_6__1_n_0 }));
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

(* ORIG_REF_NAME = "tetris_input" *) 
module tetris_game_tetris_input_0_0_tetris_input
   (hold_swap,
    rotate_cw,
    pause_toggle,
    hard_drop,
    clk,
    btn1_raw,
    rst,
    btn2_raw,
    btn3_raw,
    btn0_raw);
  output hold_swap;
  output rotate_cw;
  output pause_toggle;
  output hard_drop;
  input clk;
  input btn1_raw;
  input rst;
  input btn2_raw;
  input btn3_raw;
  input btn0_raw;

  wire btn0Prev;
  wire btn0_raw;
  wire btn1Clean;
  wire btn1Prev;
  wire btn1_raw;
  wire btn2Clean;
  wire btn2Prev;
  wire btn2_raw;
  wire btn3Clean;
  wire btn3Prev;
  wire btn3_raw;
  wire clk;
  wire dbnc;
  wire hard_drop;
  wire hard_drop0;
  wire hold_swap;
  wire menu_left0;
  wire menu_right0;
  wire menu_select0;
  wire pause_toggle;
  wire rotate_cw;
  wire rst;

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
        .D(hard_drop0),
        .Q(hard_drop),
        .R(rst));
  FDRE menu_left_reg
       (.C(clk),
        .CE(1'b1),
        .D(menu_left0),
        .Q(hold_swap),
        .R(rst));
  FDRE menu_right_reg
       (.C(clk),
        .CE(1'b1),
        .D(menu_right0),
        .Q(rotate_cw),
        .R(rst));
  FDRE menu_select_reg
       (.C(clk),
        .CE(1'b1),
        .D(menu_select0),
        .Q(pause_toggle),
        .R(rst));
  tetris_game_tetris_input_0_0_debounce \use_debounce_gen.db0 
       (.btn0Prev(btn0Prev),
        .btn0_raw(btn0_raw),
        .clk(clk),
        .dbnc(dbnc),
        .hard_drop0(hard_drop0));
  tetris_game_tetris_input_0_0_debounce_0 \use_debounce_gen.db1 
       (.btn1Clean(btn1Clean),
        .btn1Prev(btn1Prev),
        .btn1_raw(btn1_raw),
        .clk(clk),
        .menu_left0(menu_left0));
  tetris_game_tetris_input_0_0_debounce_1 \use_debounce_gen.db2 
       (.btn2Clean(btn2Clean),
        .btn2Prev(btn2Prev),
        .btn2_raw(btn2_raw),
        .clk(clk),
        .menu_right0(menu_right0));
  tetris_game_tetris_input_0_0_debounce_2 \use_debounce_gen.db3 
       (.btn3Clean(btn3Clean),
        .btn3Prev(btn3Prev),
        .btn3_raw(btn3_raw),
        .clk(clk),
        .menu_select0(menu_select0));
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
