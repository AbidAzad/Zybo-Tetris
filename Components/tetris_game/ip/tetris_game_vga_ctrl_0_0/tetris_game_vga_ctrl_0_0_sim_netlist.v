// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Fri May  1 19:53:05 2026
// Host        : Nexus running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/abill/Desktop/Code
//               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_vga_ctrl_0_0/tetris_game_vga_ctrl_0_0_sim_netlist.v}
// Design      : tetris_game_vga_ctrl_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "tetris_game_vga_ctrl_0_0,vga_ctrl,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "vga_ctrl,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module tetris_game_vga_ctrl_0_0
   (clk,
    en,
    hcount,
    vcount,
    vid,
    hs,
    vs);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0" *) input clk;
  input en;
  output [9:0]hcount;
  output [9:0]vcount;
  output vid;
  output hs;
  output vs;

  wire clk;
  wire en;
  wire [9:0]hcount;
  wire hs;
  wire [9:0]vcount;
  wire vid;
  wire vs;

  tetris_game_vga_ctrl_0_0_vga_ctrl U0
       (.clk(clk),
        .en(en),
        .\hCounter_reg[0]_0 (hcount[0]),
        .\hCounter_reg[1]_0 (hcount[1]),
        .\hCounter_reg[2]_0 (hcount[2]),
        .\hCounter_reg[3]_0 (hcount[3]),
        .\hCounter_reg[4]_0 (hcount[4]),
        .\hCounter_reg[5]_0 (hcount[5]),
        .\hCounter_reg[6]_0 (hcount[6]),
        .\hCounter_reg[7]_0 (hcount[7]),
        .\hCounter_reg[8]_0 (hcount[8]),
        .\hCounter_reg[9]_0 (hcount[9]),
        .hs(hs),
        .\vCounter_reg[0]_0 (vcount[0]),
        .\vCounter_reg[1]_0 (vcount[1]),
        .\vCounter_reg[2]_0 (vcount[2]),
        .\vCounter_reg[3]_0 (vcount[3]),
        .\vCounter_reg[4]_0 (vcount[4]),
        .\vCounter_reg[5]_0 (vcount[5]),
        .\vCounter_reg[6]_0 (vcount[6]),
        .\vCounter_reg[7]_0 (vcount[7]),
        .\vCounter_reg[8]_0 (vcount[8]),
        .\vCounter_reg[9]_0 (vcount[9]),
        .vid(vid),
        .vs(vs));
endmodule

(* ORIG_REF_NAME = "vga_ctrl" *) 
module tetris_game_vga_ctrl_0_0_vga_ctrl
   (\hCounter_reg[1]_0 ,
    \hCounter_reg[0]_0 ,
    \hCounter_reg[2]_0 ,
    \hCounter_reg[3]_0 ,
    \hCounter_reg[4]_0 ,
    \hCounter_reg[5]_0 ,
    \vCounter_reg[0]_0 ,
    \hCounter_reg[9]_0 ,
    \hCounter_reg[7]_0 ,
    \hCounter_reg[6]_0 ,
    \hCounter_reg[8]_0 ,
    \vCounter_reg[9]_0 ,
    \vCounter_reg[8]_0 ,
    \vCounter_reg[7]_0 ,
    \vCounter_reg[6]_0 ,
    \vCounter_reg[5]_0 ,
    \vCounter_reg[4]_0 ,
    \vCounter_reg[3]_0 ,
    \vCounter_reg[2]_0 ,
    \vCounter_reg[1]_0 ,
    hs,
    vs,
    vid,
    en,
    clk);
  output \hCounter_reg[1]_0 ;
  output \hCounter_reg[0]_0 ;
  output \hCounter_reg[2]_0 ;
  output \hCounter_reg[3]_0 ;
  output \hCounter_reg[4]_0 ;
  output \hCounter_reg[5]_0 ;
  output \vCounter_reg[0]_0 ;
  output \hCounter_reg[9]_0 ;
  output \hCounter_reg[7]_0 ;
  output \hCounter_reg[6]_0 ;
  output \hCounter_reg[8]_0 ;
  output \vCounter_reg[9]_0 ;
  output \vCounter_reg[8]_0 ;
  output \vCounter_reg[7]_0 ;
  output \vCounter_reg[6]_0 ;
  output \vCounter_reg[5]_0 ;
  output \vCounter_reg[4]_0 ;
  output \vCounter_reg[3]_0 ;
  output \vCounter_reg[2]_0 ;
  output \vCounter_reg[1]_0 ;
  output hs;
  output vs;
  output vid;
  input en;
  input clk;

  wire clk;
  wire [9:1]data0;
  wire en;
  wire \hCounter[0]_i_1_n_0 ;
  wire \hCounter[2]_i_1_n_0 ;
  wire \hCounter[3]_i_1_n_0 ;
  wire \hCounter[4]_i_1_n_0 ;
  wire \hCounter[5]_i_1_n_0 ;
  wire \hCounter[6]_i_1_n_0 ;
  wire \hCounter[7]_i_1_n_0 ;
  wire \hCounter[9]_i_1_n_0 ;
  wire \hCounter[9]_i_3_n_0 ;
  wire \hCounter[9]_i_4_n_0 ;
  wire \hCounter_reg[0]_0 ;
  wire \hCounter_reg[1]_0 ;
  wire \hCounter_reg[2]_0 ;
  wire \hCounter_reg[3]_0 ;
  wire \hCounter_reg[4]_0 ;
  wire \hCounter_reg[5]_0 ;
  wire \hCounter_reg[6]_0 ;
  wire \hCounter_reg[7]_0 ;
  wire \hCounter_reg[8]_0 ;
  wire \hCounter_reg[9]_0 ;
  wire hs;
  wire hs_INST_0_i_1_n_0;
  wire hs_INST_0_i_2_n_0;
  wire \vCounter[0]_i_1_n_0 ;
  wire \vCounter[1]_i_1_n_0 ;
  wire \vCounter[2]_i_1_n_0 ;
  wire \vCounter[3]_i_1_n_0 ;
  wire \vCounter[4]_i_1_n_0 ;
  wire \vCounter[5]_i_1_n_0 ;
  wire \vCounter[6]_i_1_n_0 ;
  wire \vCounter[7]_i_1_n_0 ;
  wire \vCounter[8]_i_1_n_0 ;
  wire \vCounter[9]_i_1_n_0 ;
  wire \vCounter[9]_i_2_n_0 ;
  wire \vCounter[9]_i_3_n_0 ;
  wire \vCounter[9]_i_4_n_0 ;
  wire \vCounter[9]_i_5_n_0 ;
  wire \vCounter[9]_i_6_n_0 ;
  wire \vCounter_reg[0]_0 ;
  wire \vCounter_reg[1]_0 ;
  wire \vCounter_reg[2]_0 ;
  wire \vCounter_reg[3]_0 ;
  wire \vCounter_reg[4]_0 ;
  wire \vCounter_reg[5]_0 ;
  wire \vCounter_reg[6]_0 ;
  wire \vCounter_reg[7]_0 ;
  wire \vCounter_reg[8]_0 ;
  wire \vCounter_reg[9]_0 ;
  wire vid;
  wire vid_INST_0_i_1_n_0;
  wire vs;
  wire vs_INST_0_i_1_n_0;

  LUT2 #(
    .INIT(4'h6)) 
    \hCounter[0]_i_1 
       (.I0(en),
        .I1(\hCounter_reg[0]_0 ),
        .O(\hCounter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \hCounter[1]_i_1 
       (.I0(\hCounter_reg[0]_0 ),
        .I1(\hCounter_reg[1]_0 ),
        .O(data0[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \hCounter[2]_i_1 
       (.I0(\hCounter_reg[1]_0 ),
        .I1(\hCounter_reg[0]_0 ),
        .I2(\hCounter_reg[2]_0 ),
        .O(\hCounter[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \hCounter[3]_i_1 
       (.I0(\hCounter_reg[2]_0 ),
        .I1(\hCounter_reg[0]_0 ),
        .I2(\hCounter_reg[1]_0 ),
        .I3(\hCounter_reg[3]_0 ),
        .O(\hCounter[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \hCounter[4]_i_1 
       (.I0(\hCounter_reg[3]_0 ),
        .I1(\hCounter_reg[1]_0 ),
        .I2(\hCounter_reg[0]_0 ),
        .I3(\hCounter_reg[2]_0 ),
        .I4(\hCounter_reg[4]_0 ),
        .O(\hCounter[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \hCounter[5]_i_1 
       (.I0(\hCounter_reg[4]_0 ),
        .I1(\hCounter_reg[2]_0 ),
        .I2(\hCounter_reg[0]_0 ),
        .I3(\hCounter_reg[1]_0 ),
        .I4(\hCounter_reg[3]_0 ),
        .I5(\hCounter_reg[5]_0 ),
        .O(\hCounter[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hA6)) 
    \hCounter[6]_i_1 
       (.I0(\hCounter_reg[6]_0 ),
        .I1(\hCounter_reg[5]_0 ),
        .I2(\hCounter[9]_i_4_n_0 ),
        .O(\hCounter[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hAA6A)) 
    \hCounter[7]_i_1 
       (.I0(\hCounter_reg[7]_0 ),
        .I1(\hCounter_reg[6]_0 ),
        .I2(\hCounter_reg[5]_0 ),
        .I3(\hCounter[9]_i_4_n_0 ),
        .O(\hCounter[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF4000)) 
    \hCounter[8]_i_1 
       (.I0(\hCounter[9]_i_4_n_0 ),
        .I1(\hCounter_reg[6]_0 ),
        .I2(\hCounter_reg[5]_0 ),
        .I3(\hCounter_reg[7]_0 ),
        .I4(\hCounter_reg[8]_0 ),
        .O(data0[8]));
  LUT6 #(
    .INIT(64'h0000000000000020)) 
    \hCounter[9]_i_1 
       (.I0(en),
        .I1(\hCounter[9]_i_3_n_0 ),
        .I2(\hCounter_reg[9]_0 ),
        .I3(\hCounter_reg[7]_0 ),
        .I4(\hCounter_reg[6]_0 ),
        .I5(\hCounter_reg[5]_0 ),
        .O(\hCounter[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFFFFF40000000)) 
    \hCounter[9]_i_2 
       (.I0(\hCounter[9]_i_4_n_0 ),
        .I1(\hCounter_reg[8]_0 ),
        .I2(\hCounter_reg[6]_0 ),
        .I3(\hCounter_reg[5]_0 ),
        .I4(\hCounter_reg[7]_0 ),
        .I5(\hCounter_reg[9]_0 ),
        .O(data0[9]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \hCounter[9]_i_3 
       (.I0(\hCounter_reg[4]_0 ),
        .I1(\hCounter_reg[2]_0 ),
        .I2(\hCounter_reg[0]_0 ),
        .I3(\hCounter_reg[1]_0 ),
        .I4(\hCounter_reg[3]_0 ),
        .I5(\hCounter_reg[8]_0 ),
        .O(\hCounter[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \hCounter[9]_i_4 
       (.I0(\hCounter_reg[3]_0 ),
        .I1(\hCounter_reg[1]_0 ),
        .I2(\hCounter_reg[0]_0 ),
        .I3(\hCounter_reg[2]_0 ),
        .I4(\hCounter_reg[4]_0 ),
        .O(\hCounter[9]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\hCounter[0]_i_1_n_0 ),
        .Q(\hCounter_reg[0]_0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[1] 
       (.C(clk),
        .CE(en),
        .D(data0[1]),
        .Q(\hCounter_reg[1]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[2] 
       (.C(clk),
        .CE(en),
        .D(\hCounter[2]_i_1_n_0 ),
        .Q(\hCounter_reg[2]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[3] 
       (.C(clk),
        .CE(en),
        .D(\hCounter[3]_i_1_n_0 ),
        .Q(\hCounter_reg[3]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[4] 
       (.C(clk),
        .CE(en),
        .D(\hCounter[4]_i_1_n_0 ),
        .Q(\hCounter_reg[4]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[5] 
       (.C(clk),
        .CE(en),
        .D(\hCounter[5]_i_1_n_0 ),
        .Q(\hCounter_reg[5]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[6] 
       (.C(clk),
        .CE(en),
        .D(\hCounter[6]_i_1_n_0 ),
        .Q(\hCounter_reg[6]_0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[7] 
       (.C(clk),
        .CE(en),
        .D(\hCounter[7]_i_1_n_0 ),
        .Q(\hCounter_reg[7]_0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[8] 
       (.C(clk),
        .CE(en),
        .D(data0[8]),
        .Q(\hCounter_reg[8]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hCounter_reg[9] 
       (.C(clk),
        .CE(en),
        .D(data0[9]),
        .Q(\hCounter_reg[9]_0 ),
        .R(\hCounter[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF81FFC1FFFFFFFF)) 
    hs_INST_0
       (.I0(\hCounter_reg[4]_0 ),
        .I1(\hCounter_reg[5]_0 ),
        .I2(\hCounter_reg[6]_0 ),
        .I3(hs_INST_0_i_1_n_0),
        .I4(hs_INST_0_i_2_n_0),
        .I5(\hCounter_reg[7]_0 ),
        .O(hs));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hB)) 
    hs_INST_0_i_1
       (.I0(\hCounter_reg[8]_0 ),
        .I1(\hCounter_reg[9]_0 ),
        .O(hs_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    hs_INST_0_i_2
       (.I0(\hCounter_reg[2]_0 ),
        .I1(\hCounter_reg[0]_0 ),
        .I2(\hCounter_reg[1]_0 ),
        .I3(\hCounter_reg[3]_0 ),
        .O(hs_INST_0_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFFFF0F000000E0)) 
    \vCounter[0]_i_1 
       (.I0(\vCounter[9]_i_5_n_0 ),
        .I1(\vCounter[9]_i_4_n_0 ),
        .I2(en),
        .I3(\hCounter[9]_i_3_n_0 ),
        .I4(\vCounter[9]_i_3_n_0 ),
        .I5(\vCounter_reg[0]_0 ),
        .O(\vCounter[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \vCounter[1]_i_1 
       (.I0(\vCounter_reg[0]_0 ),
        .I1(\vCounter_reg[1]_0 ),
        .O(\vCounter[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \vCounter[2]_i_1 
       (.I0(\vCounter_reg[1]_0 ),
        .I1(\vCounter_reg[0]_0 ),
        .I2(\vCounter_reg[2]_0 ),
        .O(\vCounter[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \vCounter[3]_i_1 
       (.I0(\vCounter_reg[2]_0 ),
        .I1(\vCounter_reg[0]_0 ),
        .I2(\vCounter_reg[1]_0 ),
        .I3(\vCounter_reg[3]_0 ),
        .O(\vCounter[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \vCounter[4]_i_1 
       (.I0(\vCounter_reg[2]_0 ),
        .I1(\vCounter_reg[3]_0 ),
        .I2(\vCounter_reg[0]_0 ),
        .I3(\vCounter_reg[1]_0 ),
        .I4(\vCounter_reg[4]_0 ),
        .O(\vCounter[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \vCounter[5]_i_1 
       (.I0(\vCounter_reg[4]_0 ),
        .I1(\vCounter_reg[1]_0 ),
        .I2(\vCounter_reg[0]_0 ),
        .I3(\vCounter_reg[3]_0 ),
        .I4(\vCounter_reg[2]_0 ),
        .I5(\vCounter_reg[5]_0 ),
        .O(\vCounter[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \vCounter[6]_i_1 
       (.I0(\vCounter_reg[5]_0 ),
        .I1(\vCounter[9]_i_6_n_0 ),
        .I2(\vCounter_reg[6]_0 ),
        .O(\vCounter[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \vCounter[7]_i_1 
       (.I0(\vCounter_reg[5]_0 ),
        .I1(\vCounter_reg[6]_0 ),
        .I2(\vCounter[9]_i_6_n_0 ),
        .I3(\vCounter_reg[7]_0 ),
        .O(\vCounter[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \vCounter[8]_i_1 
       (.I0(\vCounter_reg[6]_0 ),
        .I1(\vCounter_reg[5]_0 ),
        .I2(\vCounter_reg[7]_0 ),
        .I3(\vCounter[9]_i_6_n_0 ),
        .I4(\vCounter_reg[8]_0 ),
        .O(\vCounter[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \vCounter[9]_i_1 
       (.I0(\vCounter[9]_i_3_n_0 ),
        .I1(\hCounter[9]_i_3_n_0 ),
        .I2(en),
        .I3(\vCounter_reg[0]_0 ),
        .I4(\vCounter[9]_i_4_n_0 ),
        .I5(\vCounter[9]_i_5_n_0 ),
        .O(\vCounter[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \vCounter[9]_i_2 
       (.I0(\vCounter_reg[7]_0 ),
        .I1(\vCounter_reg[5]_0 ),
        .I2(\vCounter_reg[6]_0 ),
        .I3(\vCounter_reg[8]_0 ),
        .I4(\vCounter[9]_i_6_n_0 ),
        .I5(\vCounter_reg[9]_0 ),
        .O(\vCounter[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFFD)) 
    \vCounter[9]_i_3 
       (.I0(\hCounter_reg[9]_0 ),
        .I1(\hCounter_reg[7]_0 ),
        .I2(\hCounter_reg[6]_0 ),
        .I3(\hCounter_reg[5]_0 ),
        .O(\vCounter[9]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFBF)) 
    \vCounter[9]_i_4 
       (.I0(\vCounter_reg[1]_0 ),
        .I1(\vCounter_reg[2]_0 ),
        .I2(\vCounter_reg[3]_0 ),
        .I3(\vCounter_reg[5]_0 ),
        .I4(\vCounter_reg[4]_0 ),
        .O(\vCounter[9]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \vCounter[9]_i_5 
       (.I0(\vCounter_reg[7]_0 ),
        .I1(\vCounter_reg[6]_0 ),
        .I2(\vCounter_reg[9]_0 ),
        .I3(\vCounter_reg[8]_0 ),
        .O(\vCounter[9]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \vCounter[9]_i_6 
       (.I0(\vCounter_reg[2]_0 ),
        .I1(\vCounter_reg[3]_0 ),
        .I2(\vCounter_reg[0]_0 ),
        .I3(\vCounter_reg[1]_0 ),
        .I4(\vCounter_reg[4]_0 ),
        .O(\vCounter[9]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\vCounter[0]_i_1_n_0 ),
        .Q(\vCounter_reg[0]_0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[1] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[1]_i_1_n_0 ),
        .Q(\vCounter_reg[1]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[2] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[2]_i_1_n_0 ),
        .Q(\vCounter_reg[2]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[3] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[3]_i_1_n_0 ),
        .Q(\vCounter_reg[3]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[4] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[4]_i_1_n_0 ),
        .Q(\vCounter_reg[4]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[5] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[5]_i_1_n_0 ),
        .Q(\vCounter_reg[5]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[6] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[6]_i_1_n_0 ),
        .Q(\vCounter_reg[6]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[7] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[7]_i_1_n_0 ),
        .Q(\vCounter_reg[7]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[8] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[8]_i_1_n_0 ),
        .Q(\vCounter_reg[8]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vCounter_reg[9] 
       (.C(clk),
        .CE(\hCounter[9]_i_1_n_0 ),
        .D(\vCounter[9]_i_2_n_0 ),
        .Q(\vCounter_reg[9]_0 ),
        .R(\vCounter[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h01550000)) 
    vid_INST_0
       (.I0(\vCounter_reg[9]_0 ),
        .I1(\hCounter_reg[8]_0 ),
        .I2(\hCounter_reg[7]_0 ),
        .I3(\hCounter_reg[9]_0 ),
        .I4(vid_INST_0_i_1_n_0),
        .O(vid));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    vid_INST_0_i_1
       (.I0(\vCounter_reg[7]_0 ),
        .I1(\vCounter_reg[5]_0 ),
        .I2(\vCounter_reg[6]_0 ),
        .I3(\vCounter_reg[8]_0 ),
        .O(vid_INST_0_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    vs_INST_0
       (.I0(vs_INST_0_i_1_n_0),
        .I1(\vCounter_reg[1]_0 ),
        .I2(\vCounter_reg[2]_0 ),
        .I3(\vCounter_reg[9]_0 ),
        .I4(\vCounter_reg[4]_0 ),
        .I5(\vCounter_reg[0]_0 ),
        .O(vs));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    vs_INST_0_i_1
       (.I0(\vCounter_reg[8]_0 ),
        .I1(\vCounter_reg[6]_0 ),
        .I2(\vCounter_reg[5]_0 ),
        .I3(\vCounter_reg[7]_0 ),
        .I4(\vCounter_reg[3]_0 ),
        .O(vs_INST_0_i_1_n_0));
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
