// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue Apr 28 00:18:28 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_tick_gen_0_0/tetris_game_tetris_tick_gen_0_0_sim_netlist.v}
// Design      : tetris_game_tetris_tick_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_tetris_tick_gen_0_0,tetris_tick_gen,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "tetris_tick_gen,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_tetris_tick_gen_0_0
   (clk,
    rst,
    level,
    tick_game);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input [3:0]level;
  output tick_game;

  wire clk;
  wire [3:0]level;
  wire rst;
  wire tick_game;

  tetris_game_tetris_tick_gen_0_0_tetris_tick_gen U0
       (.clk(clk),
        .level(level),
        .rst(rst),
        .tick_game(tick_game));
endmodule

(* ORIG_REF_NAME = "tetris_tick_gen" *) 
module tetris_game_tetris_tick_gen_0_0_tetris_tick_gen
   (tick_game,
    level,
    rst,
    clk);
  output tick_game;
  input [3:0]level;
  input rst;
  input clk;

  wire clk;
  wire [3:0]level;
  wire rst;
  wire \tickCount[0]_i_1_n_0 ;
  wire \tickCount[0]_i_3_n_0 ;
  wire [31:0]tickCount_reg;
  wire \tickCount_reg[0]_i_2_n_0 ;
  wire \tickCount_reg[0]_i_2_n_1 ;
  wire \tickCount_reg[0]_i_2_n_2 ;
  wire \tickCount_reg[0]_i_2_n_3 ;
  wire \tickCount_reg[0]_i_2_n_4 ;
  wire \tickCount_reg[0]_i_2_n_5 ;
  wire \tickCount_reg[0]_i_2_n_6 ;
  wire \tickCount_reg[0]_i_2_n_7 ;
  wire \tickCount_reg[12]_i_1_n_0 ;
  wire \tickCount_reg[12]_i_1_n_1 ;
  wire \tickCount_reg[12]_i_1_n_2 ;
  wire \tickCount_reg[12]_i_1_n_3 ;
  wire \tickCount_reg[12]_i_1_n_4 ;
  wire \tickCount_reg[12]_i_1_n_5 ;
  wire \tickCount_reg[12]_i_1_n_6 ;
  wire \tickCount_reg[12]_i_1_n_7 ;
  wire \tickCount_reg[16]_i_1_n_0 ;
  wire \tickCount_reg[16]_i_1_n_1 ;
  wire \tickCount_reg[16]_i_1_n_2 ;
  wire \tickCount_reg[16]_i_1_n_3 ;
  wire \tickCount_reg[16]_i_1_n_4 ;
  wire \tickCount_reg[16]_i_1_n_5 ;
  wire \tickCount_reg[16]_i_1_n_6 ;
  wire \tickCount_reg[16]_i_1_n_7 ;
  wire \tickCount_reg[20]_i_1_n_0 ;
  wire \tickCount_reg[20]_i_1_n_1 ;
  wire \tickCount_reg[20]_i_1_n_2 ;
  wire \tickCount_reg[20]_i_1_n_3 ;
  wire \tickCount_reg[20]_i_1_n_4 ;
  wire \tickCount_reg[20]_i_1_n_5 ;
  wire \tickCount_reg[20]_i_1_n_6 ;
  wire \tickCount_reg[20]_i_1_n_7 ;
  wire \tickCount_reg[24]_i_1_n_0 ;
  wire \tickCount_reg[24]_i_1_n_1 ;
  wire \tickCount_reg[24]_i_1_n_2 ;
  wire \tickCount_reg[24]_i_1_n_3 ;
  wire \tickCount_reg[24]_i_1_n_4 ;
  wire \tickCount_reg[24]_i_1_n_5 ;
  wire \tickCount_reg[24]_i_1_n_6 ;
  wire \tickCount_reg[24]_i_1_n_7 ;
  wire \tickCount_reg[28]_i_1_n_1 ;
  wire \tickCount_reg[28]_i_1_n_2 ;
  wire \tickCount_reg[28]_i_1_n_3 ;
  wire \tickCount_reg[28]_i_1_n_4 ;
  wire \tickCount_reg[28]_i_1_n_5 ;
  wire \tickCount_reg[28]_i_1_n_6 ;
  wire \tickCount_reg[28]_i_1_n_7 ;
  wire \tickCount_reg[4]_i_1_n_0 ;
  wire \tickCount_reg[4]_i_1_n_1 ;
  wire \tickCount_reg[4]_i_1_n_2 ;
  wire \tickCount_reg[4]_i_1_n_3 ;
  wire \tickCount_reg[4]_i_1_n_4 ;
  wire \tickCount_reg[4]_i_1_n_5 ;
  wire \tickCount_reg[4]_i_1_n_6 ;
  wire \tickCount_reg[4]_i_1_n_7 ;
  wire \tickCount_reg[8]_i_1_n_0 ;
  wire \tickCount_reg[8]_i_1_n_1 ;
  wire \tickCount_reg[8]_i_1_n_2 ;
  wire \tickCount_reg[8]_i_1_n_3 ;
  wire \tickCount_reg[8]_i_1_n_4 ;
  wire \tickCount_reg[8]_i_1_n_5 ;
  wire \tickCount_reg[8]_i_1_n_6 ;
  wire \tickCount_reg[8]_i_1_n_7 ;
  wire tickPulse0_carry__0_n_0;
  wire tickPulse0_carry__0_n_1;
  wire tickPulse0_carry__0_n_2;
  wire tickPulse0_carry__0_n_3;
  wire tickPulse0_carry__1_n_0;
  wire tickPulse0_carry__1_n_1;
  wire tickPulse0_carry__1_n_2;
  wire tickPulse0_carry__1_n_3;
  wire tickPulse0_carry__2_n_0;
  wire tickPulse0_carry__2_n_1;
  wire tickPulse0_carry__2_n_2;
  wire tickPulse0_carry__2_n_3;
  wire tickPulse0_carry_i_1__0_n_0;
  wire tickPulse0_carry_i_1__1_n_0;
  wire tickPulse0_carry_i_1__2_n_0;
  wire tickPulse0_carry_i_1_n_0;
  wire tickPulse0_carry_i_2__0_n_0;
  wire tickPulse0_carry_i_2__1_n_0;
  wire tickPulse0_carry_i_2__2_n_0;
  wire tickPulse0_carry_i_2_n_0;
  wire tickPulse0_carry_i_3__0_n_0;
  wire tickPulse0_carry_i_3__1_n_0;
  wire tickPulse0_carry_i_3__2_n_0;
  wire tickPulse0_carry_i_3_n_0;
  wire tickPulse0_carry_i_4__0_n_0;
  wire tickPulse0_carry_i_4__1_n_0;
  wire tickPulse0_carry_i_4__2_n_0;
  wire tickPulse0_carry_i_4_n_0;
  wire tickPulse0_carry_i_5__0_n_0;
  wire tickPulse0_carry_i_5__1_n_0;
  wire tickPulse0_carry_i_5__2_n_0;
  wire tickPulse0_carry_i_5_n_0;
  wire tickPulse0_carry_i_6__0_n_0;
  wire tickPulse0_carry_i_6__1_n_0;
  wire tickPulse0_carry_i_6__2_n_0;
  wire tickPulse0_carry_i_6_n_0;
  wire tickPulse0_carry_i_7__0_n_0;
  wire tickPulse0_carry_i_7__1_n_0;
  wire tickPulse0_carry_i_7__2_n_0;
  wire tickPulse0_carry_i_7_n_0;
  wire tickPulse0_carry_i_8__0_n_0;
  wire tickPulse0_carry_i_8__1_n_0;
  wire tickPulse0_carry_i_8__2_n_0;
  wire tickPulse0_carry_i_8_n_0;
  wire tickPulse0_carry_n_0;
  wire tickPulse0_carry_n_1;
  wire tickPulse0_carry_n_2;
  wire tickPulse0_carry_n_3;
  wire [26:1]tickPulse1;
  wire tickPulse1_carry__0_i_1_n_0;
  wire tickPulse1_carry__0_i_2_n_0;
  wire tickPulse1_carry__0_i_3_n_0;
  wire tickPulse1_carry__0_i_4_n_0;
  wire tickPulse1_carry__0_n_0;
  wire tickPulse1_carry__0_n_1;
  wire tickPulse1_carry__0_n_2;
  wire tickPulse1_carry__0_n_3;
  wire tickPulse1_carry__1_i_1_n_0;
  wire tickPulse1_carry__1_i_2_n_0;
  wire tickPulse1_carry__1_i_3_n_0;
  wire tickPulse1_carry__1_i_4_n_0;
  wire tickPulse1_carry__1_n_0;
  wire tickPulse1_carry__1_n_1;
  wire tickPulse1_carry__1_n_2;
  wire tickPulse1_carry__1_n_3;
  wire tickPulse1_carry__2_i_1_n_0;
  wire tickPulse1_carry__2_i_2_n_0;
  wire tickPulse1_carry__2_i_3_n_0;
  wire tickPulse1_carry__2_i_4_n_0;
  wire tickPulse1_carry__2_n_0;
  wire tickPulse1_carry__2_n_1;
  wire tickPulse1_carry__2_n_2;
  wire tickPulse1_carry__2_n_3;
  wire tickPulse1_carry__3_i_1_n_0;
  wire tickPulse1_carry__3_i_2_n_0;
  wire tickPulse1_carry__3_i_3_n_0;
  wire tickPulse1_carry__3_i_4_n_0;
  wire tickPulse1_carry__3_n_0;
  wire tickPulse1_carry__3_n_1;
  wire tickPulse1_carry__3_n_2;
  wire tickPulse1_carry__3_n_3;
  wire tickPulse1_carry__4_i_1_n_0;
  wire tickPulse1_carry__4_i_2_n_0;
  wire tickPulse1_carry__4_i_3_n_0;
  wire tickPulse1_carry__4_i_4_n_0;
  wire tickPulse1_carry__4_n_0;
  wire tickPulse1_carry__4_n_1;
  wire tickPulse1_carry__4_n_2;
  wire tickPulse1_carry__4_n_3;
  wire tickPulse1_carry__5_i_1_n_0;
  wire tickPulse1_carry__5_i_2_n_0;
  wire tickPulse1_carry__5_n_1;
  wire tickPulse1_carry__5_n_3;
  wire tickPulse1_carry_i_1_n_0;
  wire tickPulse1_carry_i_2_n_0;
  wire tickPulse1_carry_i_3_n_0;
  wire tickPulse1_carry_i_4_n_0;
  wire tickPulse1_carry_i_5_n_0;
  wire tickPulse1_carry_n_0;
  wire tickPulse1_carry_n_1;
  wire tickPulse1_carry_n_2;
  wire tickPulse1_carry_n_3;
  wire tickPulse_i_1_n_0;
  wire tick_game;
  wire [3:3]\NLW_tickCount_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_tickPulse0_carry_O_UNCONNECTED;
  wire [3:0]NLW_tickPulse0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_tickPulse0_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_tickPulse0_carry__2_O_UNCONNECTED;
  wire [3:1]NLW_tickPulse1_carry__5_CO_UNCONNECTED;
  wire [3:2]NLW_tickPulse1_carry__5_O_UNCONNECTED;

  LUT2 #(
    .INIT(4'hB)) 
    \tickCount[0]_i_1 
       (.I0(rst),
        .I1(tickPulse0_carry__2_n_0),
        .O(\tickCount[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tickCount[0]_i_3 
       (.I0(tickCount_reg[0]),
        .O(\tickCount[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[0]_i_2_n_7 ),
        .Q(tickCount_reg[0]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\tickCount_reg[0]_i_2_n_0 ,\tickCount_reg[0]_i_2_n_1 ,\tickCount_reg[0]_i_2_n_2 ,\tickCount_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\tickCount_reg[0]_i_2_n_4 ,\tickCount_reg[0]_i_2_n_5 ,\tickCount_reg[0]_i_2_n_6 ,\tickCount_reg[0]_i_2_n_7 }),
        .S({tickCount_reg[3:1],\tickCount[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[8]_i_1_n_5 ),
        .Q(tickCount_reg[10]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[8]_i_1_n_4 ),
        .Q(tickCount_reg[11]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[12]_i_1_n_7 ),
        .Q(tickCount_reg[12]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[12]_i_1 
       (.CI(\tickCount_reg[8]_i_1_n_0 ),
        .CO({\tickCount_reg[12]_i_1_n_0 ,\tickCount_reg[12]_i_1_n_1 ,\tickCount_reg[12]_i_1_n_2 ,\tickCount_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[12]_i_1_n_4 ,\tickCount_reg[12]_i_1_n_5 ,\tickCount_reg[12]_i_1_n_6 ,\tickCount_reg[12]_i_1_n_7 }),
        .S(tickCount_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[12]_i_1_n_6 ),
        .Q(tickCount_reg[13]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[12]_i_1_n_5 ),
        .Q(tickCount_reg[14]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[12]_i_1_n_4 ),
        .Q(tickCount_reg[15]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[16]_i_1_n_7 ),
        .Q(tickCount_reg[16]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[16]_i_1 
       (.CI(\tickCount_reg[12]_i_1_n_0 ),
        .CO({\tickCount_reg[16]_i_1_n_0 ,\tickCount_reg[16]_i_1_n_1 ,\tickCount_reg[16]_i_1_n_2 ,\tickCount_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[16]_i_1_n_4 ,\tickCount_reg[16]_i_1_n_5 ,\tickCount_reg[16]_i_1_n_6 ,\tickCount_reg[16]_i_1_n_7 }),
        .S(tickCount_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[16]_i_1_n_6 ),
        .Q(tickCount_reg[17]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[16]_i_1_n_5 ),
        .Q(tickCount_reg[18]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[16]_i_1_n_4 ),
        .Q(tickCount_reg[19]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[0]_i_2_n_6 ),
        .Q(tickCount_reg[1]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[20]_i_1_n_7 ),
        .Q(tickCount_reg[20]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[20]_i_1 
       (.CI(\tickCount_reg[16]_i_1_n_0 ),
        .CO({\tickCount_reg[20]_i_1_n_0 ,\tickCount_reg[20]_i_1_n_1 ,\tickCount_reg[20]_i_1_n_2 ,\tickCount_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[20]_i_1_n_4 ,\tickCount_reg[20]_i_1_n_5 ,\tickCount_reg[20]_i_1_n_6 ,\tickCount_reg[20]_i_1_n_7 }),
        .S(tickCount_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[20]_i_1_n_6 ),
        .Q(tickCount_reg[21]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[20]_i_1_n_5 ),
        .Q(tickCount_reg[22]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[20]_i_1_n_4 ),
        .Q(tickCount_reg[23]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[24]_i_1_n_7 ),
        .Q(tickCount_reg[24]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[24]_i_1 
       (.CI(\tickCount_reg[20]_i_1_n_0 ),
        .CO({\tickCount_reg[24]_i_1_n_0 ,\tickCount_reg[24]_i_1_n_1 ,\tickCount_reg[24]_i_1_n_2 ,\tickCount_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[24]_i_1_n_4 ,\tickCount_reg[24]_i_1_n_5 ,\tickCount_reg[24]_i_1_n_6 ,\tickCount_reg[24]_i_1_n_7 }),
        .S(tickCount_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[24]_i_1_n_6 ),
        .Q(tickCount_reg[25]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[24]_i_1_n_5 ),
        .Q(tickCount_reg[26]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[24]_i_1_n_4 ),
        .Q(tickCount_reg[27]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[28]_i_1_n_7 ),
        .Q(tickCount_reg[28]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[28]_i_1 
       (.CI(\tickCount_reg[24]_i_1_n_0 ),
        .CO({\NLW_tickCount_reg[28]_i_1_CO_UNCONNECTED [3],\tickCount_reg[28]_i_1_n_1 ,\tickCount_reg[28]_i_1_n_2 ,\tickCount_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[28]_i_1_n_4 ,\tickCount_reg[28]_i_1_n_5 ,\tickCount_reg[28]_i_1_n_6 ,\tickCount_reg[28]_i_1_n_7 }),
        .S(tickCount_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[28]_i_1_n_6 ),
        .Q(tickCount_reg[29]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[0]_i_2_n_5 ),
        .Q(tickCount_reg[2]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[28]_i_1_n_5 ),
        .Q(tickCount_reg[30]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[28]_i_1_n_4 ),
        .Q(tickCount_reg[31]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[0]_i_2_n_4 ),
        .Q(tickCount_reg[3]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[4]_i_1_n_7 ),
        .Q(tickCount_reg[4]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[4]_i_1 
       (.CI(\tickCount_reg[0]_i_2_n_0 ),
        .CO({\tickCount_reg[4]_i_1_n_0 ,\tickCount_reg[4]_i_1_n_1 ,\tickCount_reg[4]_i_1_n_2 ,\tickCount_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[4]_i_1_n_4 ,\tickCount_reg[4]_i_1_n_5 ,\tickCount_reg[4]_i_1_n_6 ,\tickCount_reg[4]_i_1_n_7 }),
        .S(tickCount_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[4]_i_1_n_6 ),
        .Q(tickCount_reg[5]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[4]_i_1_n_5 ),
        .Q(tickCount_reg[6]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[4]_i_1_n_4 ),
        .Q(tickCount_reg[7]),
        .R(\tickCount[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[8]_i_1_n_7 ),
        .Q(tickCount_reg[8]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tickCount_reg[8]_i_1 
       (.CI(\tickCount_reg[4]_i_1_n_0 ),
        .CO({\tickCount_reg[8]_i_1_n_0 ,\tickCount_reg[8]_i_1_n_1 ,\tickCount_reg[8]_i_1_n_2 ,\tickCount_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\tickCount_reg[8]_i_1_n_4 ,\tickCount_reg[8]_i_1_n_5 ,\tickCount_reg[8]_i_1_n_6 ,\tickCount_reg[8]_i_1_n_7 }),
        .S(tickCount_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \tickCount_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\tickCount_reg[8]_i_1_n_6 ),
        .Q(tickCount_reg[9]),
        .R(\tickCount[0]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 tickPulse0_carry
       (.CI(1'b0),
        .CO({tickPulse0_carry_n_0,tickPulse0_carry_n_1,tickPulse0_carry_n_2,tickPulse0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({tickPulse0_carry_i_1_n_0,tickPulse0_carry_i_2_n_0,tickPulse0_carry_i_3_n_0,tickPulse0_carry_i_4_n_0}),
        .O(NLW_tickPulse0_carry_O_UNCONNECTED[3:0]),
        .S({tickPulse0_carry_i_5_n_0,tickPulse0_carry_i_6_n_0,tickPulse0_carry_i_7_n_0,tickPulse0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 tickPulse0_carry__0
       (.CI(tickPulse0_carry_n_0),
        .CO({tickPulse0_carry__0_n_0,tickPulse0_carry__0_n_1,tickPulse0_carry__0_n_2,tickPulse0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({tickPulse0_carry_i_1__0_n_0,tickPulse0_carry_i_2__0_n_0,tickPulse0_carry_i_3__0_n_0,tickPulse0_carry_i_4__0_n_0}),
        .O(NLW_tickPulse0_carry__0_O_UNCONNECTED[3:0]),
        .S({tickPulse0_carry_i_5__0_n_0,tickPulse0_carry_i_6__0_n_0,tickPulse0_carry_i_7__0_n_0,tickPulse0_carry_i_8__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 tickPulse0_carry__1
       (.CI(tickPulse0_carry__0_n_0),
        .CO({tickPulse0_carry__1_n_0,tickPulse0_carry__1_n_1,tickPulse0_carry__1_n_2,tickPulse0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({tickPulse0_carry_i_1__1_n_0,tickPulse0_carry_i_2__1_n_0,tickPulse0_carry_i_3__1_n_0,tickPulse0_carry_i_4__1_n_0}),
        .O(NLW_tickPulse0_carry__1_O_UNCONNECTED[3:0]),
        .S({tickPulse0_carry_i_5__1_n_0,tickPulse0_carry_i_6__1_n_0,tickPulse0_carry_i_7__1_n_0,tickPulse0_carry_i_8__1_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 tickPulse0_carry__2
       (.CI(tickPulse0_carry__1_n_0),
        .CO({tickPulse0_carry__2_n_0,tickPulse0_carry__2_n_1,tickPulse0_carry__2_n_2,tickPulse0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({tickPulse0_carry_i_1__2_n_0,tickPulse0_carry_i_2__2_n_0,tickPulse0_carry_i_3__2_n_0,tickPulse0_carry_i_4__2_n_0}),
        .O(NLW_tickPulse0_carry__2_O_UNCONNECTED[3:0]),
        .S({tickPulse0_carry_i_5__2_n_0,tickPulse0_carry_i_6__2_n_0,tickPulse0_carry_i_7__2_n_0,tickPulse0_carry_i_8__2_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_1
       (.I0(tickPulse1[6]),
        .I1(tickCount_reg[6]),
        .I2(tickCount_reg[7]),
        .I3(tickPulse1[7]),
        .O(tickPulse0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_1__0
       (.I0(tickPulse1[14]),
        .I1(tickCount_reg[14]),
        .I2(tickCount_reg[15]),
        .I3(tickPulse1[15]),
        .O(tickPulse0_carry_i_1__0_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_1__1
       (.I0(tickPulse1[22]),
        .I1(tickCount_reg[22]),
        .I2(tickCount_reg[23]),
        .I3(tickPulse1[23]),
        .O(tickPulse0_carry_i_1__1_n_0));
  LUT3 #(
    .INIT(8'hC4)) 
    tickPulse0_carry_i_1__2
       (.I0(tickCount_reg[30]),
        .I1(tickCount_reg[31]),
        .I2(tickPulse1_carry__5_n_1),
        .O(tickPulse0_carry_i_1__2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_2
       (.I0(tickPulse1[4]),
        .I1(tickCount_reg[4]),
        .I2(tickCount_reg[5]),
        .I3(tickPulse1[5]),
        .O(tickPulse0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_2__0
       (.I0(tickPulse1[12]),
        .I1(tickCount_reg[12]),
        .I2(tickCount_reg[13]),
        .I3(tickPulse1[13]),
        .O(tickPulse0_carry_i_2__0_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_2__1
       (.I0(tickPulse1[20]),
        .I1(tickCount_reg[20]),
        .I2(tickCount_reg[21]),
        .I3(tickPulse1[21]),
        .O(tickPulse0_carry_i_2__1_n_0));
  LUT3 #(
    .INIT(8'h13)) 
    tickPulse0_carry_i_2__2
       (.I0(tickCount_reg[28]),
        .I1(tickPulse1_carry__5_n_1),
        .I2(tickCount_reg[29]),
        .O(tickPulse0_carry_i_2__2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_3
       (.I0(tickPulse1[2]),
        .I1(tickCount_reg[2]),
        .I2(tickCount_reg[3]),
        .I3(tickPulse1[3]),
        .O(tickPulse0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_3__0
       (.I0(tickPulse1[10]),
        .I1(tickCount_reg[10]),
        .I2(tickCount_reg[11]),
        .I3(tickPulse1[11]),
        .O(tickPulse0_carry_i_3__0_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_3__1
       (.I0(tickPulse1[18]),
        .I1(tickCount_reg[18]),
        .I2(tickCount_reg[19]),
        .I3(tickPulse1[19]),
        .O(tickPulse0_carry_i_3__1_n_0));
  LUT4 #(
    .INIT(16'h022F)) 
    tickPulse0_carry_i_3__2
       (.I0(tickPulse1[26]),
        .I1(tickCount_reg[26]),
        .I2(tickPulse1_carry__5_n_1),
        .I3(tickCount_reg[27]),
        .O(tickPulse0_carry_i_3__2_n_0));
  LUT4 #(
    .INIT(16'h1F01)) 
    tickPulse0_carry_i_4
       (.I0(tickCount_reg[0]),
        .I1(tickPulse1_carry_i_1_n_0),
        .I2(tickCount_reg[1]),
        .I3(tickPulse1[1]),
        .O(tickPulse0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_4__0
       (.I0(tickPulse1[8]),
        .I1(tickCount_reg[8]),
        .I2(tickCount_reg[9]),
        .I3(tickPulse1[9]),
        .O(tickPulse0_carry_i_4__0_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_4__1
       (.I0(tickPulse1[16]),
        .I1(tickCount_reg[16]),
        .I2(tickCount_reg[17]),
        .I3(tickPulse1[17]),
        .O(tickPulse0_carry_i_4__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    tickPulse0_carry_i_4__2
       (.I0(tickPulse1[24]),
        .I1(tickCount_reg[24]),
        .I2(tickCount_reg[25]),
        .I3(tickPulse1[25]),
        .O(tickPulse0_carry_i_4__2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_5
       (.I0(tickPulse1[6]),
        .I1(tickCount_reg[6]),
        .I2(tickPulse1[7]),
        .I3(tickCount_reg[7]),
        .O(tickPulse0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_5__0
       (.I0(tickPulse1[14]),
        .I1(tickCount_reg[14]),
        .I2(tickPulse1[15]),
        .I3(tickCount_reg[15]),
        .O(tickPulse0_carry_i_5__0_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_5__1
       (.I0(tickPulse1[22]),
        .I1(tickCount_reg[22]),
        .I2(tickPulse1[23]),
        .I3(tickCount_reg[23]),
        .O(tickPulse0_carry_i_5__1_n_0));
  LUT3 #(
    .INIT(8'h18)) 
    tickPulse0_carry_i_5__2
       (.I0(tickCount_reg[30]),
        .I1(tickCount_reg[31]),
        .I2(tickPulse1_carry__5_n_1),
        .O(tickPulse0_carry_i_5__2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_6
       (.I0(tickPulse1[4]),
        .I1(tickCount_reg[4]),
        .I2(tickPulse1[5]),
        .I3(tickCount_reg[5]),
        .O(tickPulse0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_6__0
       (.I0(tickPulse1[12]),
        .I1(tickCount_reg[12]),
        .I2(tickPulse1[13]),
        .I3(tickCount_reg[13]),
        .O(tickPulse0_carry_i_6__0_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_6__1
       (.I0(tickPulse1[20]),
        .I1(tickCount_reg[20]),
        .I2(tickPulse1[21]),
        .I3(tickCount_reg[21]),
        .O(tickPulse0_carry_i_6__1_n_0));
  LUT3 #(
    .INIT(8'h24)) 
    tickPulse0_carry_i_6__2
       (.I0(tickCount_reg[28]),
        .I1(tickPulse1_carry__5_n_1),
        .I2(tickCount_reg[29]),
        .O(tickPulse0_carry_i_6__2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_7
       (.I0(tickPulse1[2]),
        .I1(tickCount_reg[2]),
        .I2(tickPulse1[3]),
        .I3(tickCount_reg[3]),
        .O(tickPulse0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_7__0
       (.I0(tickPulse1[10]),
        .I1(tickCount_reg[10]),
        .I2(tickPulse1[11]),
        .I3(tickCount_reg[11]),
        .O(tickPulse0_carry_i_7__0_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_7__1
       (.I0(tickPulse1[18]),
        .I1(tickCount_reg[18]),
        .I2(tickPulse1[19]),
        .I3(tickCount_reg[19]),
        .O(tickPulse0_carry_i_7__1_n_0));
  LUT4 #(
    .INIT(16'h0990)) 
    tickPulse0_carry_i_7__2
       (.I0(tickPulse1[26]),
        .I1(tickCount_reg[26]),
        .I2(tickPulse1_carry__5_n_1),
        .I3(tickCount_reg[27]),
        .O(tickPulse0_carry_i_7__2_n_0));
  LUT4 #(
    .INIT(16'h6006)) 
    tickPulse0_carry_i_8
       (.I0(tickPulse1_carry_i_1_n_0),
        .I1(tickCount_reg[0]),
        .I2(tickPulse1[1]),
        .I3(tickCount_reg[1]),
        .O(tickPulse0_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_8__0
       (.I0(tickPulse1[8]),
        .I1(tickCount_reg[8]),
        .I2(tickPulse1[9]),
        .I3(tickCount_reg[9]),
        .O(tickPulse0_carry_i_8__0_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_8__1
       (.I0(tickPulse1[16]),
        .I1(tickCount_reg[16]),
        .I2(tickPulse1[17]),
        .I3(tickCount_reg[17]),
        .O(tickPulse0_carry_i_8__1_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    tickPulse0_carry_i_8__2
       (.I0(tickPulse1[24]),
        .I1(tickCount_reg[24]),
        .I2(tickPulse1[25]),
        .I3(tickCount_reg[25]),
        .O(tickPulse0_carry_i_8__2_n_0));
  CARRY4 tickPulse1_carry
       (.CI(1'b0),
        .CO({tickPulse1_carry_n_0,tickPulse1_carry_n_1,tickPulse1_carry_n_2,tickPulse1_carry_n_3}),
        .CYINIT(tickPulse1_carry_i_1_n_0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(tickPulse1[4:1]),
        .S({tickPulse1_carry_i_2_n_0,tickPulse1_carry_i_3_n_0,tickPulse1_carry_i_4_n_0,tickPulse1_carry_i_5_n_0}));
  CARRY4 tickPulse1_carry__0
       (.CI(tickPulse1_carry_n_0),
        .CO({tickPulse1_carry__0_n_0,tickPulse1_carry__0_n_1,tickPulse1_carry__0_n_2,tickPulse1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(tickPulse1[8:5]),
        .S({tickPulse1_carry__0_i_1_n_0,tickPulse1_carry__0_i_2_n_0,tickPulse1_carry__0_i_3_n_0,tickPulse1_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'hBFFE)) 
    tickPulse1_carry__0_i_1
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[0]),
        .O(tickPulse1_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFEF)) 
    tickPulse1_carry__0_i_2
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[0]),
        .I3(level[1]),
        .O(tickPulse1_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'hEFAA)) 
    tickPulse1_carry__0_i_3
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[1]),
        .I3(level[0]),
        .O(tickPulse1_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h0141)) 
    tickPulse1_carry__0_i_4
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[1]),
        .I3(level[2]),
        .O(tickPulse1_carry__0_i_4_n_0));
  CARRY4 tickPulse1_carry__1
       (.CI(tickPulse1_carry__0_n_0),
        .CO({tickPulse1_carry__1_n_0,tickPulse1_carry__1_n_1,tickPulse1_carry__1_n_2,tickPulse1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(tickPulse1[12:9]),
        .S({tickPulse1_carry__1_i_1_n_0,tickPulse1_carry__1_i_2_n_0,tickPulse1_carry__1_i_3_n_0,tickPulse1_carry__1_i_4_n_0}));
  LUT4 #(
    .INIT(16'h4510)) 
    tickPulse1_carry__1_i_1
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[1]),
        .I3(level[0]),
        .O(tickPulse1_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h0220)) 
    tickPulse1_carry__1_i_2
       (.I0(level[0]),
        .I1(level[3]),
        .I2(level[1]),
        .I3(level[2]),
        .O(tickPulse1_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h4055)) 
    tickPulse1_carry__1_i_3
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[0]),
        .O(tickPulse1_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'hABFF)) 
    tickPulse1_carry__1_i_4
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[2]),
        .I3(level[1]),
        .O(tickPulse1_carry__1_i_4_n_0));
  CARRY4 tickPulse1_carry__2
       (.CI(tickPulse1_carry__1_n_0),
        .CO({tickPulse1_carry__2_n_0,tickPulse1_carry__2_n_1,tickPulse1_carry__2_n_2,tickPulse1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(tickPulse1[16:13]),
        .S({tickPulse1_carry__2_i_1_n_0,tickPulse1_carry__2_i_2_n_0,tickPulse1_carry__2_i_3_n_0,tickPulse1_carry__2_i_4_n_0}));
  LUT4 #(
    .INIT(16'hFEAA)) 
    tickPulse1_carry__2_i_1
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[2]),
        .I3(level[1]),
        .O(tickPulse1_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h5101)) 
    tickPulse1_carry__2_i_2
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[1]),
        .I3(level[2]),
        .O(tickPulse1_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'hABAA)) 
    tickPulse1_carry__2_i_3
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[0]),
        .O(tickPulse1_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h0051)) 
    tickPulse1_carry__2_i_4
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[1]),
        .I3(level[2]),
        .O(tickPulse1_carry__2_i_4_n_0));
  CARRY4 tickPulse1_carry__3
       (.CI(tickPulse1_carry__2_n_0),
        .CO({tickPulse1_carry__3_n_0,tickPulse1_carry__3_n_1,tickPulse1_carry__3_n_2,tickPulse1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(tickPulse1[20:17]),
        .S({tickPulse1_carry__3_i_1_n_0,tickPulse1_carry__3_i_2_n_0,tickPulse1_carry__3_i_3_n_0,tickPulse1_carry__3_i_4_n_0}));
  LUT4 #(
    .INIT(16'h0080)) 
    tickPulse1_carry__3_i_1
       (.I0(level[0]),
        .I1(level[2]),
        .I2(level[1]),
        .I3(level[3]),
        .O(tickPulse1_carry__3_i_1_n_0));
  LUT4 #(
    .INIT(16'h0041)) 
    tickPulse1_carry__3_i_2
       (.I0(level[0]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[3]),
        .O(tickPulse1_carry__3_i_2_n_0));
  LUT4 #(
    .INIT(16'h0151)) 
    tickPulse1_carry__3_i_3
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[1]),
        .I3(level[0]),
        .O(tickPulse1_carry__3_i_3_n_0));
  LUT4 #(
    .INIT(16'h1454)) 
    tickPulse1_carry__3_i_4
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[0]),
        .I3(level[1]),
        .O(tickPulse1_carry__3_i_4_n_0));
  CARRY4 tickPulse1_carry__4
       (.CI(tickPulse1_carry__3_n_0),
        .CO({tickPulse1_carry__4_n_0,tickPulse1_carry__4_n_1,tickPulse1_carry__4_n_2,tickPulse1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(tickPulse1[24:21]),
        .S({tickPulse1_carry__4_i_1_n_0,tickPulse1_carry__4_i_2_n_0,tickPulse1_carry__4_i_3_n_0,tickPulse1_carry__4_i_4_n_0}));
  LUT4 #(
    .INIT(16'hEBAA)) 
    tickPulse1_carry__4_i_1
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[2]),
        .I3(level[1]),
        .O(tickPulse1_carry__4_i_1_n_0));
  LUT4 #(
    .INIT(16'h1055)) 
    tickPulse1_carry__4_i_2
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[0]),
        .O(tickPulse1_carry__4_i_2_n_0));
  LUT4 #(
    .INIT(16'hBEAE)) 
    tickPulse1_carry__4_i_3
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[1]),
        .I3(level[2]),
        .O(tickPulse1_carry__4_i_3_n_0));
  LUT4 #(
    .INIT(16'h0220)) 
    tickPulse1_carry__4_i_4
       (.I0(level[1]),
        .I1(level[3]),
        .I2(level[0]),
        .I3(level[2]),
        .O(tickPulse1_carry__4_i_4_n_0));
  CARRY4 tickPulse1_carry__5
       (.CI(tickPulse1_carry__4_n_0),
        .CO({NLW_tickPulse1_carry__5_CO_UNCONNECTED[3],tickPulse1_carry__5_n_1,NLW_tickPulse1_carry__5_CO_UNCONNECTED[1],tickPulse1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b1,1'b1}),
        .O({NLW_tickPulse1_carry__5_O_UNCONNECTED[3:2],tickPulse1[26:25]}),
        .S({1'b0,1'b1,tickPulse1_carry__5_i_1_n_0,tickPulse1_carry__5_i_2_n_0}));
  LUT4 #(
    .INIT(16'hFFFE)) 
    tickPulse1_carry__5_i_1
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[0]),
        .I3(level[1]),
        .O(tickPulse1_carry__5_i_1_n_0));
  LUT4 #(
    .INIT(16'hFEEE)) 
    tickPulse1_carry__5_i_2
       (.I0(level[3]),
        .I1(level[2]),
        .I2(level[1]),
        .I3(level[0]),
        .O(tickPulse1_carry__5_i_2_n_0));
  LUT4 #(
    .INIT(16'h1000)) 
    tickPulse1_carry_i_1
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[0]),
        .I3(level[2]),
        .O(tickPulse1_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'hEBBF)) 
    tickPulse1_carry_i_2
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[0]),
        .O(tickPulse1_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'hBFFB)) 
    tickPulse1_carry_i_3
       (.I0(level[3]),
        .I1(level[1]),
        .I2(level[2]),
        .I3(level[0]),
        .O(tickPulse1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hEBFF)) 
    tickPulse1_carry_i_4
       (.I0(level[3]),
        .I1(level[0]),
        .I2(level[1]),
        .I3(level[2]),
        .O(tickPulse1_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'hFD)) 
    tickPulse1_carry_i_5
       (.I0(level[1]),
        .I1(level[3]),
        .I2(level[0]),
        .O(tickPulse1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    tickPulse_i_1
       (.I0(rst),
        .I1(tickPulse0_carry__2_n_0),
        .O(tickPulse_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    tickPulse_reg
       (.C(clk),
        .CE(1'b1),
        .D(tickPulse_i_1_n_0),
        .Q(tick_game),
        .R(1'b0));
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
