// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Apr 27 23:34:13 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_piece_gen_0_0/tetris_game_tetris_piece_gen_0_0_sim_netlist.v}
// Design      : tetris_game_tetris_piece_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_tetris_piece_gen_0_0,tetris_piece_gen,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "tetris_piece_gen,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_tetris_piece_gen_0_0
   (clk,
    rst,
    advance,
    current_out,
    next1_out,
    next2_out,
    next3_out);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input advance;
  output [2:0]current_out;
  output [2:0]next1_out;
  output [2:0]next2_out;
  output [2:0]next3_out;

  wire advance;
  wire clk;
  wire [2:0]current_out;
  wire [2:0]next1_out;
  wire [2:0]next2_out;
  wire [2:0]next3_out;
  wire rst;

  tetris_game_tetris_piece_gen_0_0_tetris_piece_gen U0
       (.advance(advance),
        .clk(clk),
        .current_out(current_out),
        .next1_out(next1_out),
        .next2_out(next2_out),
        .next3_out(next3_out),
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "tetris_piece_gen" *) 
module tetris_game_tetris_piece_gen_0_0_tetris_piece_gen
   (next3_out,
    next2_out,
    next1_out,
    current_out,
    rst,
    advance,
    clk);
  output [2:0]next3_out;
  output [2:0]next2_out;
  output [2:0]next1_out;
  output [2:0]current_out;
  input rst;
  input advance;
  input clk;

  wire advance;
  wire [2:0]bagIndexRef_out;
  wire [2:0]bagIndexReg;
  wire [2:0]\bagRef[0]_0 ;
  wire [2:0]\bagRef[0]_out ;
  wire [2:0]\bagRef[1]_out ;
  wire [2:0]\bagRef[2]_out ;
  wire [2:0]\bagRef[3]_out ;
  wire [2:0]\bagRef[4]_out ;
  wire [2:0]\bagRef[5]_out ;
  wire [2:0]\bagRef[6]_out ;
  wire clk;
  wire [2:0]current_out;
  wire [2:0]next1_out;
  wire [2:0]next2_out;
  wire [2:0]next3_out;
  wire \nextPiece3Reg[0]_i_2_n_0 ;
  wire \nextPiece3Reg[0]_i_3_n_0 ;
  wire \nextPiece3Reg[1]_i_2_n_0 ;
  wire \nextPiece3Reg[1]_i_3_n_0 ;
  wire \nextPiece3Reg[2]_i_2_n_0 ;
  wire \nextPiece3Reg[2]_i_3_n_0 ;
  wire [7:1]p_0_in;
  wire \pieceBagReg[0][0]_i_5_n_0 ;
  wire \pieceBagReg[0][0]_i_6_n_0 ;
  wire \pieceBagReg[0][0]_i_7_n_0 ;
  wire \pieceBagReg[0][0]_i_8_n_0 ;
  wire \pieceBagReg[0][1]_i_5_n_0 ;
  wire \pieceBagReg[0][1]_i_6_n_0 ;
  wire \pieceBagReg[0][1]_i_7_n_0 ;
  wire \pieceBagReg[0][1]_i_8_n_0 ;
  wire \pieceBagReg[0][2]_i_5_n_0 ;
  wire \pieceBagReg[0][2]_i_6_n_0 ;
  wire \pieceBagReg[0][2]_i_7_n_0 ;
  wire \pieceBagReg[0][2]_i_8_n_0 ;
  wire \pieceBagReg[1][0]_i_5_n_0 ;
  wire \pieceBagReg[1][0]_i_6_n_0 ;
  wire \pieceBagReg[1][0]_i_7_n_0 ;
  wire \pieceBagReg[1][0]_i_8_n_0 ;
  wire \pieceBagReg[1][1]_i_5_n_0 ;
  wire \pieceBagReg[1][1]_i_6_n_0 ;
  wire \pieceBagReg[1][1]_i_7_n_0 ;
  wire \pieceBagReg[1][1]_i_8_n_0 ;
  wire \pieceBagReg[1][2]_i_5_n_0 ;
  wire \pieceBagReg[1][2]_i_6_n_0 ;
  wire \pieceBagReg[1][2]_i_7_n_0 ;
  wire \pieceBagReg[1][2]_i_8_n_0 ;
  wire \pieceBagReg[2][0]_i_5_n_0 ;
  wire \pieceBagReg[2][0]_i_6_n_0 ;
  wire \pieceBagReg[2][0]_i_7_n_0 ;
  wire \pieceBagReg[2][0]_i_8_n_0 ;
  wire \pieceBagReg[2][1]_i_5_n_0 ;
  wire \pieceBagReg[2][1]_i_6_n_0 ;
  wire \pieceBagReg[2][1]_i_7_n_0 ;
  wire \pieceBagReg[2][1]_i_8_n_0 ;
  wire \pieceBagReg[2][2]_i_5_n_0 ;
  wire \pieceBagReg[2][2]_i_6_n_0 ;
  wire \pieceBagReg[2][2]_i_7_n_0 ;
  wire \pieceBagReg[2][2]_i_8_n_0 ;
  wire \pieceBagReg[3][0]_i_5_n_0 ;
  wire \pieceBagReg[3][0]_i_6_n_0 ;
  wire \pieceBagReg[3][0]_i_7_n_0 ;
  wire \pieceBagReg[3][0]_i_8_n_0 ;
  wire \pieceBagReg[3][1]_i_5_n_0 ;
  wire \pieceBagReg[3][1]_i_6_n_0 ;
  wire \pieceBagReg[3][1]_i_7_n_0 ;
  wire \pieceBagReg[3][1]_i_8_n_0 ;
  wire \pieceBagReg[3][2]_i_5_n_0 ;
  wire \pieceBagReg[3][2]_i_6_n_0 ;
  wire \pieceBagReg[3][2]_i_7_n_0 ;
  wire \pieceBagReg[3][2]_i_8_n_0 ;
  wire \pieceBagReg[4][0]_i_5_n_0 ;
  wire \pieceBagReg[4][0]_i_6_n_0 ;
  wire \pieceBagReg[4][0]_i_7_n_0 ;
  wire \pieceBagReg[4][0]_i_8_n_0 ;
  wire \pieceBagReg[4][1]_i_5_n_0 ;
  wire \pieceBagReg[4][1]_i_6_n_0 ;
  wire \pieceBagReg[4][1]_i_7_n_0 ;
  wire \pieceBagReg[4][1]_i_8_n_0 ;
  wire \pieceBagReg[4][2]_i_5_n_0 ;
  wire \pieceBagReg[4][2]_i_6_n_0 ;
  wire \pieceBagReg[4][2]_i_7_n_0 ;
  wire \pieceBagReg[4][2]_i_8_n_0 ;
  wire \pieceBagReg[5][0]_i_2_n_0 ;
  wire \pieceBagReg[5][0]_i_3_n_0 ;
  wire \pieceBagReg[5][1]_i_5_n_0 ;
  wire \pieceBagReg[5][1]_i_6_n_0 ;
  wire \pieceBagReg[5][1]_i_7_n_0 ;
  wire \pieceBagReg[5][1]_i_8_n_0 ;
  wire \pieceBagReg[5][2]_i_5_n_0 ;
  wire \pieceBagReg[5][2]_i_6_n_0 ;
  wire \pieceBagReg[5][2]_i_7_n_0 ;
  wire \pieceBagReg[5][2]_i_8_n_0 ;
  wire \pieceBagReg[6][0]_i_2_n_0 ;
  wire \pieceBagReg[6][0]_i_3_n_0 ;
  wire \pieceBagReg[6][1]_i_2_n_0 ;
  wire \pieceBagReg[6][2]_i_3_n_0 ;
  wire \pieceBagReg[6][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[0][0]_i_2_n_0 ;
  wire \pieceBagReg_reg[0][0]_i_3_n_0 ;
  wire \pieceBagReg_reg[0][0]_i_4_n_0 ;
  wire \pieceBagReg_reg[0][1]_i_2_n_0 ;
  wire \pieceBagReg_reg[0][1]_i_3_n_0 ;
  wire \pieceBagReg_reg[0][1]_i_4_n_0 ;
  wire \pieceBagReg_reg[0][2]_i_2_n_0 ;
  wire \pieceBagReg_reg[0][2]_i_3_n_0 ;
  wire \pieceBagReg_reg[0][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[1][0]_i_2_n_0 ;
  wire \pieceBagReg_reg[1][0]_i_3_n_0 ;
  wire \pieceBagReg_reg[1][0]_i_4_n_0 ;
  wire \pieceBagReg_reg[1][1]_i_2_n_0 ;
  wire \pieceBagReg_reg[1][1]_i_3_n_0 ;
  wire \pieceBagReg_reg[1][1]_i_4_n_0 ;
  wire \pieceBagReg_reg[1][2]_i_2_n_0 ;
  wire \pieceBagReg_reg[1][2]_i_3_n_0 ;
  wire \pieceBagReg_reg[1][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[2][0]_i_2_n_0 ;
  wire \pieceBagReg_reg[2][0]_i_3_n_0 ;
  wire \pieceBagReg_reg[2][0]_i_4_n_0 ;
  wire \pieceBagReg_reg[2][1]_i_2_n_0 ;
  wire \pieceBagReg_reg[2][1]_i_3_n_0 ;
  wire \pieceBagReg_reg[2][1]_i_4_n_0 ;
  wire \pieceBagReg_reg[2][2]_i_2_n_0 ;
  wire \pieceBagReg_reg[2][2]_i_3_n_0 ;
  wire \pieceBagReg_reg[2][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[3][0]_i_2_n_0 ;
  wire \pieceBagReg_reg[3][0]_i_3_n_0 ;
  wire \pieceBagReg_reg[3][0]_i_4_n_0 ;
  wire \pieceBagReg_reg[3][1]_i_2_n_0 ;
  wire \pieceBagReg_reg[3][1]_i_3_n_0 ;
  wire \pieceBagReg_reg[3][1]_i_4_n_0 ;
  wire \pieceBagReg_reg[3][2]_i_2_n_0 ;
  wire \pieceBagReg_reg[3][2]_i_3_n_0 ;
  wire \pieceBagReg_reg[3][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[4][0]_i_2_n_0 ;
  wire \pieceBagReg_reg[4][0]_i_3_n_0 ;
  wire \pieceBagReg_reg[4][0]_i_4_n_0 ;
  wire \pieceBagReg_reg[4][1]_i_2_n_0 ;
  wire \pieceBagReg_reg[4][1]_i_3_n_0 ;
  wire \pieceBagReg_reg[4][1]_i_4_n_0 ;
  wire \pieceBagReg_reg[4][2]_i_2_n_0 ;
  wire \pieceBagReg_reg[4][2]_i_3_n_0 ;
  wire \pieceBagReg_reg[4][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[5][1]_i_2_n_0 ;
  wire \pieceBagReg_reg[5][1]_i_3_n_0 ;
  wire \pieceBagReg_reg[5][1]_i_4_n_0 ;
  wire \pieceBagReg_reg[5][2]_i_2_n_0 ;
  wire \pieceBagReg_reg[5][2]_i_3_n_0 ;
  wire \pieceBagReg_reg[5][2]_i_4_n_0 ;
  wire \pieceBagReg_reg[6][2]_i_2_n_0 ;
  wire \pieceBagReg_reg_n_0_[0][0] ;
  wire \pieceBagReg_reg_n_0_[0][1] ;
  wire \pieceBagReg_reg_n_0_[0][2] ;
  wire \pieceBagReg_reg_n_0_[1][0] ;
  wire \pieceBagReg_reg_n_0_[1][1] ;
  wire \pieceBagReg_reg_n_0_[1][2] ;
  wire \pieceBagReg_reg_n_0_[2][0] ;
  wire \pieceBagReg_reg_n_0_[2][1] ;
  wire \pieceBagReg_reg_n_0_[2][2] ;
  wire \pieceBagReg_reg_n_0_[3][0] ;
  wire \pieceBagReg_reg_n_0_[3][1] ;
  wire \pieceBagReg_reg_n_0_[3][2] ;
  wire \pieceBagReg_reg_n_0_[4][0] ;
  wire \pieceBagReg_reg_n_0_[4][1] ;
  wire \pieceBagReg_reg_n_0_[4][2] ;
  wire \pieceBagReg_reg_n_0_[5][0] ;
  wire \pieceBagReg_reg_n_0_[5][1] ;
  wire \pieceBagReg_reg_n_0_[5][2] ;
  wire \pieceBagReg_reg_n_0_[6][0] ;
  wire \pieceBagReg_reg_n_0_[6][1] ;
  wire \pieceBagReg_reg_n_0_[6][2] ;
  wire [0:0]randomReg;
  wire \randomReg[0]_i_2_n_0 ;
  wire \randomReg[2]_i_2_n_0 ;
  wire \randomReg[5]_i_2_n_0 ;
  wire \randomReg[7]_i_3_n_0 ;
  wire \randomReg_reg_n_0_[7] ;
  wire rst;
  wire [7:0]temp;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h8F)) 
    \bagIndexReg[0]_i_1 
       (.I0(bagIndexReg[2]),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[0]),
        .O(bagIndexRef_out[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \bagIndexReg[1]_i_1 
       (.I0(bagIndexReg[0]),
        .I1(bagIndexReg[1]),
        .O(bagIndexRef_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \bagIndexReg[2]_i_1 
       (.I0(bagIndexReg[1]),
        .I1(bagIndexReg[0]),
        .I2(bagIndexReg[2]),
        .O(bagIndexRef_out[2]));
  FDRE #(
    .INIT(1'b0)) 
    \bagIndexReg_reg[0] 
       (.C(clk),
        .CE(advance),
        .D(bagIndexRef_out[0]),
        .Q(bagIndexReg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \bagIndexReg_reg[1] 
       (.C(clk),
        .CE(advance),
        .D(bagIndexRef_out[1]),
        .Q(bagIndexReg[1]),
        .R(rst));
  FDSE #(
    .INIT(1'b0)) 
    \bagIndexReg_reg[2] 
       (.C(clk),
        .CE(advance),
        .D(bagIndexRef_out[2]),
        .Q(bagIndexReg[2]),
        .S(rst));
  FDRE #(
    .INIT(1'b1)) 
    \currentPieceReg_reg[0] 
       (.C(clk),
        .CE(advance),
        .D(next1_out[0]),
        .Q(current_out[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \currentPieceReg_reg[1] 
       (.C(clk),
        .CE(advance),
        .D(next1_out[1]),
        .Q(current_out[1]),
        .R(rst));
  FDSE #(
    .INIT(1'b0)) 
    \currentPieceReg_reg[2] 
       (.C(clk),
        .CE(advance),
        .D(next1_out[2]),
        .Q(current_out[2]),
        .S(rst));
  FDRE #(
    .INIT(1'b1)) 
    \nextPiece1Reg_reg[0] 
       (.C(clk),
        .CE(advance),
        .D(next2_out[0]),
        .Q(next1_out[0]),
        .R(rst));
  FDSE #(
    .INIT(1'b0)) 
    \nextPiece1Reg_reg[1] 
       (.C(clk),
        .CE(advance),
        .D(next2_out[1]),
        .Q(next1_out[1]),
        .S(rst));
  FDSE #(
    .INIT(1'b0)) 
    \nextPiece1Reg_reg[2] 
       (.C(clk),
        .CE(advance),
        .D(next2_out[2]),
        .Q(next1_out[2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \nextPiece2Reg_reg[0] 
       (.C(clk),
        .CE(advance),
        .D(next3_out[0]),
        .Q(next2_out[0]),
        .S(rst));
  FDSE #(
    .INIT(1'b0)) 
    \nextPiece2Reg_reg[1] 
       (.C(clk),
        .CE(advance),
        .D(next3_out[1]),
        .Q(next2_out[1]),
        .S(rst));
  FDSE #(
    .INIT(1'b0)) 
    \nextPiece2Reg_reg[2] 
       (.C(clk),
        .CE(advance),
        .D(next3_out[2]),
        .Q(next2_out[2]),
        .S(rst));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \nextPiece3Reg[0]_i_2 
       (.I0(\pieceBagReg_reg_n_0_[6][0] ),
        .I1(\pieceBagReg_reg_n_0_[4][0] ),
        .I2(bagIndexReg[2]),
        .I3(\pieceBagReg_reg_n_0_[2][0] ),
        .I4(bagIndexReg[1]),
        .I5(\pieceBagReg_reg_n_0_[0][0] ),
        .O(\nextPiece3Reg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \nextPiece3Reg[0]_i_3 
       (.I0(\pieceBagReg_reg[0][0]_i_2_n_0 ),
        .I1(\pieceBagReg_reg_n_0_[5][0] ),
        .I2(bagIndexReg[2]),
        .I3(\pieceBagReg_reg_n_0_[3][0] ),
        .I4(bagIndexReg[1]),
        .I5(\pieceBagReg_reg_n_0_[1][0] ),
        .O(\nextPiece3Reg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \nextPiece3Reg[1]_i_2 
       (.I0(\pieceBagReg_reg_n_0_[6][1] ),
        .I1(\pieceBagReg_reg_n_0_[4][1] ),
        .I2(bagIndexReg[2]),
        .I3(\pieceBagReg_reg_n_0_[2][1] ),
        .I4(bagIndexReg[1]),
        .I5(\pieceBagReg_reg_n_0_[0][1] ),
        .O(\nextPiece3Reg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \nextPiece3Reg[1]_i_3 
       (.I0(\pieceBagReg_reg[0][1]_i_2_n_0 ),
        .I1(\pieceBagReg_reg_n_0_[5][1] ),
        .I2(bagIndexReg[2]),
        .I3(\pieceBagReg_reg_n_0_[3][1] ),
        .I4(bagIndexReg[1]),
        .I5(\pieceBagReg_reg_n_0_[1][1] ),
        .O(\nextPiece3Reg[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \nextPiece3Reg[2]_i_2 
       (.I0(\pieceBagReg_reg_n_0_[6][2] ),
        .I1(\pieceBagReg_reg_n_0_[4][2] ),
        .I2(bagIndexReg[2]),
        .I3(\pieceBagReg_reg_n_0_[2][2] ),
        .I4(bagIndexReg[1]),
        .I5(\pieceBagReg_reg_n_0_[0][2] ),
        .O(\nextPiece3Reg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \nextPiece3Reg[2]_i_3 
       (.I0(\pieceBagReg_reg[0][2]_i_2_n_0 ),
        .I1(\pieceBagReg_reg_n_0_[5][2] ),
        .I2(bagIndexReg[2]),
        .I3(\pieceBagReg_reg_n_0_[3][2] ),
        .I4(bagIndexReg[1]),
        .I5(\pieceBagReg_reg_n_0_[1][2] ),
        .O(\nextPiece3Reg[2]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b1)) 
    \nextPiece3Reg_reg[0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[0]_0 [0]),
        .Q(next3_out[0]),
        .R(rst));
  MUXF7 \nextPiece3Reg_reg[0]_i_1 
       (.I0(\nextPiece3Reg[0]_i_2_n_0 ),
        .I1(\nextPiece3Reg[0]_i_3_n_0 ),
        .O(\bagRef[0]_0 [0]),
        .S(bagIndexReg[0]));
  FDSE #(
    .INIT(1'b0)) 
    \nextPiece3Reg_reg[1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[0]_0 [1]),
        .Q(next3_out[1]),
        .S(rst));
  MUXF7 \nextPiece3Reg_reg[1]_i_1 
       (.I0(\nextPiece3Reg[1]_i_2_n_0 ),
        .I1(\nextPiece3Reg[1]_i_3_n_0 ),
        .O(\bagRef[0]_0 [1]),
        .S(bagIndexReg[0]));
  FDRE #(
    .INIT(1'b0)) 
    \nextPiece3Reg_reg[2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[0]_0 [2]),
        .Q(next3_out[2]),
        .R(rst));
  MUXF7 \nextPiece3Reg_reg[2]_i_1 
       (.I0(\nextPiece3Reg[2]_i_2_n_0 ),
        .I1(\nextPiece3Reg[2]_i_3_n_0 ),
        .O(\bagRef[0]_0 [2]),
        .S(bagIndexReg[0]));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[0][0]_i_1 
       (.I0(\pieceBagReg_reg[0][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[0][0] ),
        .O(\bagRef[0]_out [0]));
  LUT6 #(
    .INIT(64'h8DDFBD3DC37AD26A)) 
    \pieceBagReg[0][0]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h157EB7B7F15ECCFE)) 
    \pieceBagReg[0][0]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[0][0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h2CB4A4279BDB9BDF)) 
    \pieceBagReg[0][0]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hE7E6E7F74A5DD81B)) 
    \pieceBagReg[0][0]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][0]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[0][1]_i_1 
       (.I0(\pieceBagReg_reg[0][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[0][1] ),
        .O(\bagRef[0]_out [1]));
  LUT6 #(
    .INIT(64'hF18B8A41F3EBE9E6)) 
    \pieceBagReg[0][1]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[0][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF25CA6FDC2472764)) 
    \pieceBagReg[0][1]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[0][1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h1528381FF85DDD3D)) 
    \pieceBagReg[0][1]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD7644BE463B5F36C)) 
    \pieceBagReg[0][1]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[5]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[0][1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[0][2]_i_1 
       (.I0(\pieceBagReg_reg[0][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[0][2] ),
        .O(\bagRef[0]_out [2]));
  LUT6 #(
    .INIT(64'hFAD07AB2FDAE2D77)) 
    \pieceBagReg[0][2]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFBE5E7DF1FBF1CB)) 
    \pieceBagReg[0][2]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hE4BBE6515C73E904)) 
    \pieceBagReg[0][2]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[7]),
        .I4(p_0_in[4]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[0][2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hBF88395DF8F7DD79)) 
    \pieceBagReg[0][2]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[0][2]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[1][0]_i_1 
       (.I0(\pieceBagReg_reg[1][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[1][0] ),
        .O(\bagRef[1]_out [0]));
  LUT6 #(
    .INIT(64'h6A7AD2C33DDFBD8D)) 
    \pieceBagReg[1][0]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[1][0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFEB75E7ECCB7F115)) 
    \pieceBagReg[1][0]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[1][0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hDFDB9B9B27B4A42C)) 
    \pieceBagReg[1][0]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[1][0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h1B5DD84AF7E6E7E7)) 
    \pieceBagReg[1][0]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[1][0]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[1][1]_i_1 
       (.I0(\pieceBagReg_reg[1][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[1][1] ),
        .O(\bagRef[1]_out [1]));
  LUT6 #(
    .INIT(64'hEE7B481BEF938FA0)) 
    \pieceBagReg[1][1]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[5]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[1][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h642747C2FDA65CF2)) 
    \pieceBagReg[1][1]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[1][1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h3DDD1F385DF82815)) 
    \pieceBagReg[1][1]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[1][1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h3FC6B44E365B7D46)) 
    \pieceBagReg[1][1]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[1][1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[1][2]_i_1 
       (.I0(\pieceBagReg_reg[1][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[1][2] ),
        .O(\bagRef[1]_out [2]));
  LUT6 #(
    .INIT(64'h76AEB2D02DFD7AFB)) 
    \pieceBagReg[1][2]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[4]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[1][2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCBF17D5EFBF1BEFF)) 
    \pieceBagReg[1][2]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[1][2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9E406E15C5374EBB)) 
    \pieceBagReg[1][2]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[1][2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hDD9793D58F7FFB88)) 
    \pieceBagReg[1][2]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[7]),
        .I4(p_0_in[4]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[1][2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[2][0]_i_1 
       (.I0(\pieceBagReg_reg[2][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[2][0] ),
        .O(\bagRef[2]_out [0]));
  LUT6 #(
    .INIT(64'hF453EB6565EB53F4)) 
    \pieceBagReg[2][0]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[2][0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6CD7B2822B28C67D)) 
    \pieceBagReg[2][0]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[7]),
        .I2(p_0_in[4]),
        .I3(p_0_in[3]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[2][0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h557A2E70702E7A55)) 
    \pieceBagReg[2][0]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[2][0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAE8801D3103DEA88)) 
    \pieceBagReg[2][0]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[2][0]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[2][1]_i_1 
       (.I0(\pieceBagReg_reg[2][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[2][1] ),
        .O(\bagRef[2]_out [1]));
  LUT6 #(
    .INIT(64'h39533593E85DD58F)) 
    \pieceBagReg[2][1]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[2][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h1BBBBBB1CEDAADEC)) 
    \pieceBagReg[2][1]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[2][1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCEEFFEEC33711733)) 
    \pieceBagReg[2][1]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[2][1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCC8DD8CC353FF353)) 
    \pieceBagReg[2][1]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[2][1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[2][2]_i_1 
       (.I0(\pieceBagReg_reg[2][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[2][2] ),
        .O(\bagRef[2]_out [2]));
  LUT6 #(
    .INIT(64'h5FBFEDF7F7EDBF5E)) 
    \pieceBagReg[2][2]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[4]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[2][2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA8A6ED79DE978A6A)) 
    \pieceBagReg[2][2]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[2][2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h7BFF2D76762DFF7B)) 
    \pieceBagReg[2][2]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[2][2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h125BB5216E4CC4E6)) 
    \pieceBagReg[2][2]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[2][2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[3][0]_i_1 
       (.I0(\pieceBagReg_reg[3][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[3][0] ),
        .O(\bagRef[3]_out [0]));
  LUT6 #(
    .INIT(64'hD5CA3A75D7976D7D)) 
    \pieceBagReg[3][0]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[4]),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[3][0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB65D8D77778D5DB6)) 
    \pieceBagReg[3][0]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAE75BACCCCBA75AE)) 
    \pieceBagReg[3][0]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h33EAABD5D5ABEA33)) 
    \pieceBagReg[3][0]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[3][0]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[3][1]_i_1 
       (.I0(\pieceBagReg_reg[3][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[3][1] ),
        .O(\bagRef[3]_out [1]));
  LUT6 #(
    .INIT(64'h6ADE2F64642FDE6A)) 
    \pieceBagReg[3][1]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[3][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F917B9A9A7B918F)) 
    \pieceBagReg[3][1]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6A52BF7878BF526A)) 
    \pieceBagReg[3][1]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[7]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[3][1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hEF93199A9A1993EF)) 
    \pieceBagReg[3][1]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[3][2]_i_1 
       (.I0(\pieceBagReg_reg[3][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[3][2] ),
        .O(\bagRef[3]_out [2]));
  LUT6 #(
    .INIT(64'h8DAEBF5B5BBFAE8C)) 
    \pieceBagReg[3][2]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[4]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h5EABEF2727EFAB5E)) 
    \pieceBagReg[3][2]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h75B8E52727E5B875)) 
    \pieceBagReg[3][2]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[7]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[3][2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h746EA5375A7347E6)) 
    \pieceBagReg[3][2]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[2]),
        .I3(p_0_in[7]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[3][2]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[4][0]_i_1 
       (.I0(\pieceBagReg_reg[4][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[4][0] ),
        .O(\bagRef[4]_out [0]));
  LUT6 #(
    .INIT(64'h3EB28EBCBC8EB23F)) 
    \pieceBagReg[4][0]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[4]),
        .I4(p_0_in[5]),
        .I5(p_0_in[2]),
        .O(\pieceBagReg[4][0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2ECEECE2B3B88B3B)) 
    \pieceBagReg[4][0]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[4][0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD007C7D3D3C707D0)) 
    \pieceBagReg[4][0]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[4][0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h77C030DD03DD770C)) 
    \pieceBagReg[4][0]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[5]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[4][0]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[4][1]_i_1 
       (.I0(\pieceBagReg_reg[4][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[4][1] ),
        .O(\bagRef[4]_out [1]));
  LUT6 #(
    .INIT(64'h0B70FB7F7FFB700B)) 
    \pieceBagReg[4][1]_i_5 
       (.I0(p_0_in[3]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[4][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF7BF07B0B007BFF7)) 
    \pieceBagReg[4][1]_i_6 
       (.I0(p_0_in[3]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[4][1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hEFFB0BE0E00BFBEF)) 
    \pieceBagReg[4][1]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[4][1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hB00EBFFEFEBF0EB0)) 
    \pieceBagReg[4][1]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[4][1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[4][2]_i_1 
       (.I0(\pieceBagReg_reg[4][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[4][2] ),
        .O(\bagRef[4]_out [2]));
  LUT6 #(
    .INIT(64'hBBB070770777BB0B)) 
    \pieceBagReg[4][2]_i_5 
       (.I0(p_0_in[4]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[4][2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0BBB77077770B0BB)) 
    \pieceBagReg[4][2]_i_6 
       (.I0(p_0_in[4]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[2]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[4][2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h48484FF8F84F4848)) 
    \pieceBagReg[4][2]_i_7 
       (.I0(p_0_in[3]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[4][2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8FF484848484F48F)) 
    \pieceBagReg[4][2]_i_8 
       (.I0(p_0_in[3]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[4][2]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[5][0]_i_1 
       (.I0(\pieceBagReg[5][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[5][0] ),
        .O(\bagRef[5]_out [0]));
  LUT6 #(
    .INIT(64'hC33C7DD7C33C2882)) 
    \pieceBagReg[5][0]_i_2 
       (.I0(p_0_in[1]),
        .I1(p_0_in[3]),
        .I2(p_0_in[2]),
        .I3(p_0_in[4]),
        .I4(p_0_in[6]),
        .I5(\pieceBagReg[5][0]_i_3_n_0 ),
        .O(\pieceBagReg[5][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h33CC33CCCC33CC32)) 
    \pieceBagReg[5][0]_i_3 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[5][0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[5][1]_i_1 
       (.I0(\pieceBagReg_reg[5][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[5][1] ),
        .O(\bagRef[5]_out [1]));
  LUT6 #(
    .INIT(64'hD967B96E6EB967D9)) 
    \pieceBagReg[5][1]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[5][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h99BDE7667E6699DB)) 
    \pieceBagReg[5][1]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[5][1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hF82FF14F4FF12FF8)) 
    \pieceBagReg[5][1]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[5][1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h18FFFF42FF2481FF)) 
    \pieceBagReg[5][1]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[4]),
        .I3(p_0_in[7]),
        .I4(p_0_in[2]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[5][1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[5][2]_i_1 
       (.I0(\pieceBagReg_reg[5][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[5][2] ),
        .O(\bagRef[5]_out [2]));
  LUT6 #(
    .INIT(64'h87D2B41E1EB4D287)) 
    \pieceBagReg[5][2]_i_5 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[5][2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hE14B2D78782D4BE1)) 
    \pieceBagReg[5][2]_i_6 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[5][2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hA69A955656959AA6)) 
    \pieceBagReg[5][2]_i_7 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[5][2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6559A96A6AA95965)) 
    \pieceBagReg[5][2]_i_8 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\pieceBagReg[5][2]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[6][0]_i_1 
       (.I0(\pieceBagReg[6][0]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[6][0] ),
        .O(\bagRef[6]_out [0]));
  LUT6 #(
    .INIT(64'hB88B8BB88BB8B88B)) 
    \pieceBagReg[6][0]_i_2 
       (.I0(\pieceBagReg[6][0]_i_3_n_0 ),
        .I1(p_0_in[1]),
        .I2(p_0_in[3]),
        .I3(p_0_in[7]),
        .I4(p_0_in[4]),
        .I5(p_0_in[5]),
        .O(\pieceBagReg[6][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF69F9FF66FF9F96F)) 
    \pieceBagReg[6][0]_i_3 
       (.I0(p_0_in[6]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[4]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[6][0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[6][1]_i_1 
       (.I0(\pieceBagReg[6][1]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[6][1] ),
        .O(\bagRef[6]_out [1]));
  LUT6 #(
    .INIT(64'h3CC33CC3C33DC33C)) 
    \pieceBagReg[6][1]_i_2 
       (.I0(p_0_in[1]),
        .I1(p_0_in[6]),
        .I2(\randomReg_reg_n_0_[7] ),
        .I3(p_0_in[3]),
        .I4(\randomReg[7]_i_3_n_0 ),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[6][1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \pieceBagReg[6][2]_i_1 
       (.I0(\pieceBagReg_reg[6][2]_i_2_n_0 ),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(bagIndexReg[0]),
        .I4(\pieceBagReg_reg_n_0_[6][2] ),
        .O(\bagRef[6]_out [2]));
  LUT6 #(
    .INIT(64'h0690900660090960)) 
    \pieceBagReg[6][2]_i_3 
       (.I0(p_0_in[6]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[4]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[6][2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF96F6FF99FF6F69F)) 
    \pieceBagReg[6][2]_i_4 
       (.I0(p_0_in[6]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[3]),
        .I3(p_0_in[5]),
        .I4(p_0_in[4]),
        .I5(p_0_in[7]),
        .O(\pieceBagReg[6][2]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[0][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[0]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[0][0] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[0][0]_i_2 
       (.I0(\pieceBagReg_reg[0][0]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[0][0]_i_4_n_0 ),
        .O(\pieceBagReg_reg[0][0]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[0][0]_i_3 
       (.I0(\pieceBagReg[0][0]_i_5_n_0 ),
        .I1(\pieceBagReg[0][0]_i_6_n_0 ),
        .O(\pieceBagReg_reg[0][0]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[0][0]_i_4 
       (.I0(\pieceBagReg[0][0]_i_7_n_0 ),
        .I1(\pieceBagReg[0][0]_i_8_n_0 ),
        .O(\pieceBagReg_reg[0][0]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDRE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[0][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[0]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[0][1] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[0][1]_i_2 
       (.I0(\pieceBagReg_reg[0][1]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[0][1]_i_4_n_0 ),
        .O(\pieceBagReg_reg[0][1]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[0][1]_i_3 
       (.I0(\pieceBagReg[0][1]_i_5_n_0 ),
        .I1(\pieceBagReg[0][1]_i_6_n_0 ),
        .O(\pieceBagReg_reg[0][1]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[0][1]_i_4 
       (.I0(\pieceBagReg[0][1]_i_7_n_0 ),
        .I1(\pieceBagReg[0][1]_i_8_n_0 ),
        .O(\pieceBagReg_reg[0][1]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[0][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[0]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[0][2] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[0][2]_i_2 
       (.I0(\pieceBagReg_reg[0][2]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[0][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[0][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[0][2]_i_3 
       (.I0(\pieceBagReg[0][2]_i_5_n_0 ),
        .I1(\pieceBagReg[0][2]_i_6_n_0 ),
        .O(\pieceBagReg_reg[0][2]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[0][2]_i_4 
       (.I0(\pieceBagReg[0][2]_i_7_n_0 ),
        .I1(\pieceBagReg[0][2]_i_8_n_0 ),
        .O(\pieceBagReg_reg[0][2]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDRE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[1][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[1]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[1][0] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[1][0]_i_2 
       (.I0(\pieceBagReg_reg[1][0]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[1][0]_i_4_n_0 ),
        .O(\pieceBagReg_reg[1][0]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[1][0]_i_3 
       (.I0(\pieceBagReg[1][0]_i_5_n_0 ),
        .I1(\pieceBagReg[1][0]_i_6_n_0 ),
        .O(\pieceBagReg_reg[1][0]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[1][0]_i_4 
       (.I0(\pieceBagReg[1][0]_i_7_n_0 ),
        .I1(\pieceBagReg[1][0]_i_8_n_0 ),
        .O(\pieceBagReg_reg[1][0]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[1][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[1]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[1][1] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[1][1]_i_2 
       (.I0(\pieceBagReg_reg[1][1]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[1][1]_i_4_n_0 ),
        .O(\pieceBagReg_reg[1][1]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[1][1]_i_3 
       (.I0(\pieceBagReg[1][1]_i_5_n_0 ),
        .I1(\pieceBagReg[1][1]_i_6_n_0 ),
        .O(\pieceBagReg_reg[1][1]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[1][1]_i_4 
       (.I0(\pieceBagReg[1][1]_i_7_n_0 ),
        .I1(\pieceBagReg[1][1]_i_8_n_0 ),
        .O(\pieceBagReg_reg[1][1]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[1][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[1]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[1][2] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[1][2]_i_2 
       (.I0(\pieceBagReg_reg[1][2]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[1][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[1][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[1][2]_i_3 
       (.I0(\pieceBagReg[1][2]_i_5_n_0 ),
        .I1(\pieceBagReg[1][2]_i_6_n_0 ),
        .O(\pieceBagReg_reg[1][2]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[1][2]_i_4 
       (.I0(\pieceBagReg[1][2]_i_7_n_0 ),
        .I1(\pieceBagReg[1][2]_i_8_n_0 ),
        .O(\pieceBagReg_reg[1][2]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[2][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[2]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[2][0] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[2][0]_i_2 
       (.I0(\pieceBagReg_reg[2][0]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[2][0]_i_4_n_0 ),
        .O(\pieceBagReg_reg[2][0]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[2][0]_i_3 
       (.I0(\pieceBagReg[2][0]_i_5_n_0 ),
        .I1(\pieceBagReg[2][0]_i_6_n_0 ),
        .O(\pieceBagReg_reg[2][0]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[2][0]_i_4 
       (.I0(\pieceBagReg[2][0]_i_7_n_0 ),
        .I1(\pieceBagReg[2][0]_i_8_n_0 ),
        .O(\pieceBagReg_reg[2][0]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[2][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[2]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[2][1] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[2][1]_i_2 
       (.I0(\pieceBagReg_reg[2][1]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[2][1]_i_4_n_0 ),
        .O(\pieceBagReg_reg[2][1]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[2][1]_i_3 
       (.I0(\pieceBagReg[2][1]_i_5_n_0 ),
        .I1(\pieceBagReg[2][1]_i_6_n_0 ),
        .O(\pieceBagReg_reg[2][1]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[2][1]_i_4 
       (.I0(\pieceBagReg[2][1]_i_7_n_0 ),
        .I1(\pieceBagReg[2][1]_i_8_n_0 ),
        .O(\pieceBagReg_reg[2][1]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[2][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[2]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[2][2] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[2][2]_i_2 
       (.I0(\pieceBagReg_reg[2][2]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[2][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[2][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[2][2]_i_3 
       (.I0(\pieceBagReg[2][2]_i_5_n_0 ),
        .I1(\pieceBagReg[2][2]_i_6_n_0 ),
        .O(\pieceBagReg_reg[2][2]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[2][2]_i_4 
       (.I0(\pieceBagReg[2][2]_i_7_n_0 ),
        .I1(\pieceBagReg[2][2]_i_8_n_0 ),
        .O(\pieceBagReg_reg[2][2]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDRE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[3][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[3]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[3][0] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[3][0]_i_2 
       (.I0(\pieceBagReg_reg[3][0]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[3][0]_i_4_n_0 ),
        .O(\pieceBagReg_reg[3][0]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[3][0]_i_3 
       (.I0(\pieceBagReg[3][0]_i_5_n_0 ),
        .I1(\pieceBagReg[3][0]_i_6_n_0 ),
        .O(\pieceBagReg_reg[3][0]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[3][0]_i_4 
       (.I0(\pieceBagReg[3][0]_i_7_n_0 ),
        .I1(\pieceBagReg[3][0]_i_8_n_0 ),
        .O(\pieceBagReg_reg[3][0]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[3][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[3]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[3][1] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[3][1]_i_2 
       (.I0(\pieceBagReg_reg[3][1]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[3][1]_i_4_n_0 ),
        .O(\pieceBagReg_reg[3][1]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[3][1]_i_3 
       (.I0(\pieceBagReg[3][1]_i_5_n_0 ),
        .I1(\pieceBagReg[3][1]_i_6_n_0 ),
        .O(\pieceBagReg_reg[3][1]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[3][1]_i_4 
       (.I0(\pieceBagReg[3][1]_i_7_n_0 ),
        .I1(\pieceBagReg[3][1]_i_8_n_0 ),
        .O(\pieceBagReg_reg[3][1]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDRE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[3][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[3]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[3][2] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[3][2]_i_2 
       (.I0(\pieceBagReg_reg[3][2]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[3][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[3][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[3][2]_i_3 
       (.I0(\pieceBagReg[3][2]_i_5_n_0 ),
        .I1(\pieceBagReg[3][2]_i_6_n_0 ),
        .O(\pieceBagReg_reg[3][2]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[3][2]_i_4 
       (.I0(\pieceBagReg[3][2]_i_7_n_0 ),
        .I1(\pieceBagReg[3][2]_i_8_n_0 ),
        .O(\pieceBagReg_reg[3][2]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[4][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[4]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[4][0] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[4][0]_i_2 
       (.I0(\pieceBagReg_reg[4][0]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[4][0]_i_4_n_0 ),
        .O(\pieceBagReg_reg[4][0]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[4][0]_i_3 
       (.I0(\pieceBagReg[4][0]_i_5_n_0 ),
        .I1(\pieceBagReg[4][0]_i_6_n_0 ),
        .O(\pieceBagReg_reg[4][0]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[4][0]_i_4 
       (.I0(\pieceBagReg[4][0]_i_7_n_0 ),
        .I1(\pieceBagReg[4][0]_i_8_n_0 ),
        .O(\pieceBagReg_reg[4][0]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDRE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[4][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[4]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[4][1] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[4][1]_i_2 
       (.I0(\pieceBagReg_reg[4][1]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[4][1]_i_4_n_0 ),
        .O(\pieceBagReg_reg[4][1]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[4][1]_i_3 
       (.I0(\pieceBagReg[4][1]_i_5_n_0 ),
        .I1(\pieceBagReg[4][1]_i_6_n_0 ),
        .O(\pieceBagReg_reg[4][1]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[4][1]_i_4 
       (.I0(\pieceBagReg[4][1]_i_7_n_0 ),
        .I1(\pieceBagReg[4][1]_i_8_n_0 ),
        .O(\pieceBagReg_reg[4][1]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDRE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[4][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[4]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[4][2] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[4][2]_i_2 
       (.I0(\pieceBagReg_reg[4][2]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[4][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[4][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[4][2]_i_3 
       (.I0(\pieceBagReg[4][2]_i_5_n_0 ),
        .I1(\pieceBagReg[4][2]_i_6_n_0 ),
        .O(\pieceBagReg_reg[4][2]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[4][2]_i_4 
       (.I0(\pieceBagReg[4][2]_i_7_n_0 ),
        .I1(\pieceBagReg[4][2]_i_8_n_0 ),
        .O(\pieceBagReg_reg[4][2]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b0)) 
    \pieceBagReg_reg[5][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[5]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[5][0] ),
        .S(rst));
  FDRE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[5][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[5]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[5][1] ),
        .R(rst));
  MUXF8 \pieceBagReg_reg[5][1]_i_2 
       (.I0(\pieceBagReg_reg[5][1]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[5][1]_i_4_n_0 ),
        .O(\pieceBagReg_reg[5][1]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[5][1]_i_3 
       (.I0(\pieceBagReg[5][1]_i_5_n_0 ),
        .I1(\pieceBagReg[5][1]_i_6_n_0 ),
        .O(\pieceBagReg_reg[5][1]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[5][1]_i_4 
       (.I0(\pieceBagReg[5][1]_i_7_n_0 ),
        .I1(\pieceBagReg[5][1]_i_8_n_0 ),
        .O(\pieceBagReg_reg[5][1]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[5][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[5]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[5][2] ),
        .S(rst));
  MUXF8 \pieceBagReg_reg[5][2]_i_2 
       (.I0(\pieceBagReg_reg[5][2]_i_3_n_0 ),
        .I1(\pieceBagReg_reg[5][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[5][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  MUXF7 \pieceBagReg_reg[5][2]_i_3 
       (.I0(\pieceBagReg[5][2]_i_5_n_0 ),
        .I1(\pieceBagReg[5][2]_i_6_n_0 ),
        .O(\pieceBagReg_reg[5][2]_i_3_n_0 ),
        .S(p_0_in[6]));
  MUXF7 \pieceBagReg_reg[5][2]_i_4 
       (.I0(\pieceBagReg[5][2]_i_7_n_0 ),
        .I1(\pieceBagReg[5][2]_i_8_n_0 ),
        .O(\pieceBagReg_reg[5][2]_i_4_n_0 ),
        .S(p_0_in[6]));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[6][0] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[6]_out [0]),
        .Q(\pieceBagReg_reg_n_0_[6][0] ),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[6][1] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[6]_out [1]),
        .Q(\pieceBagReg_reg_n_0_[6][1] ),
        .S(rst));
  FDRE #(
    .INIT(1'b1)) 
    \pieceBagReg_reg[6][2] 
       (.C(clk),
        .CE(advance),
        .D(\bagRef[6]_out [2]),
        .Q(\pieceBagReg_reg_n_0_[6][2] ),
        .R(rst));
  MUXF7 \pieceBagReg_reg[6][2]_i_2 
       (.I0(\pieceBagReg[6][2]_i_3_n_0 ),
        .I1(\pieceBagReg[6][2]_i_4_n_0 ),
        .O(\pieceBagReg_reg[6][2]_i_2_n_0 ),
        .S(p_0_in[1]));
  LUT6 #(
    .INIT(64'h3CC3D77D3CC38228)) 
    \randomReg[0]_i_1 
       (.I0(p_0_in[1]),
        .I1(\randomReg_reg_n_0_[7] ),
        .I2(p_0_in[4]),
        .I3(p_0_in[5]),
        .I4(p_0_in[6]),
        .I5(\randomReg[0]_i_2_n_0 ),
        .O(temp[0]));
  LUT6 #(
    .INIT(64'hAAAA55555555AAAB)) 
    \randomReg[0]_i_2 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\randomReg[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hCDC8)) 
    \randomReg[2]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[2]),
        .I2(p_0_in[6]),
        .I3(\randomReg[2]_i_2_n_0 ),
        .O(temp[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000001)) 
    \randomReg[2]_i_2 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[4]),
        .I4(p_0_in[5]),
        .I5(p_0_in[2]),
        .O(\randomReg[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hCDC8)) 
    \randomReg[5]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[5]),
        .I2(p_0_in[6]),
        .I3(\randomReg[5]_i_2_n_0 ),
        .O(temp[5]));
  LUT6 #(
    .INIT(64'hFFFF0000FFFF0001)) 
    \randomReg[5]_i_2 
       (.I0(\randomReg_reg_n_0_[7] ),
        .I1(p_0_in[3]),
        .I2(p_0_in[7]),
        .I3(p_0_in[2]),
        .I4(p_0_in[5]),
        .I5(p_0_in[4]),
        .O(\randomReg[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \randomReg[7]_i_1 
       (.I0(bagIndexReg[0]),
        .I1(bagIndexReg[1]),
        .I2(bagIndexReg[2]),
        .I3(advance),
        .O(randomReg));
  LUT6 #(
    .INIT(64'hFFFFFFFF00010000)) 
    \randomReg[7]_i_2 
       (.I0(p_0_in[1]),
        .I1(p_0_in[6]),
        .I2(\randomReg_reg_n_0_[7] ),
        .I3(p_0_in[3]),
        .I4(\randomReg[7]_i_3_n_0 ),
        .I5(p_0_in[7]),
        .O(temp[7]));
  LUT3 #(
    .INIT(8'h01)) 
    \randomReg[7]_i_3 
       (.I0(p_0_in[4]),
        .I1(p_0_in[5]),
        .I2(p_0_in[2]),
        .O(\randomReg[7]_i_3_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \randomReg_reg[0] 
       (.C(clk),
        .CE(randomReg),
        .D(temp[0]),
        .Q(p_0_in[1]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \randomReg_reg[1] 
       (.C(clk),
        .CE(randomReg),
        .D(p_0_in[1]),
        .Q(p_0_in[2]),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \randomReg_reg[2] 
       (.C(clk),
        .CE(randomReg),
        .D(temp[2]),
        .Q(p_0_in[3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \randomReg_reg[3] 
       (.C(clk),
        .CE(randomReg),
        .D(p_0_in[3]),
        .Q(p_0_in[4]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \randomReg_reg[4] 
       (.C(clk),
        .CE(randomReg),
        .D(p_0_in[4]),
        .Q(p_0_in[5]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \randomReg_reg[5] 
       (.C(clk),
        .CE(randomReg),
        .D(temp[5]),
        .Q(p_0_in[6]),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \randomReg_reg[6] 
       (.C(clk),
        .CE(randomReg),
        .D(p_0_in[6]),
        .Q(p_0_in[7]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \randomReg_reg[7] 
       (.C(clk),
        .CE(randomReg),
        .D(temp[7]),
        .Q(\randomReg_reg_n_0_[7] ),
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
