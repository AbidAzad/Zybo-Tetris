// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Apr 27 23:34:13 2026
// Host        : Abid-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/Abillou/Desktop/Code
//               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_jstk2_0_0/tetris_game_tetris_jstk2_0_0_sim_netlist.v}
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

  wire U0_n_4;
  wire center_btn;
  wire clk;
  wire jstk_cs;
  wire jstk_miso;
  wire jstk_mosi;
  wire jstk_mosi_INST_0_i_1_n_0;
  wire jstk_sclk;
  wire move_left;
  wire move_right;
  wire [7:0]raw_x;
  wire [7:0]raw_y;
  wire rst;
  wire trigger_btn;

  tetris_game_tetris_jstk2_0_0_tetris_jstk2 U0
       (.Q({trigger_btn,center_btn}),
        .assert_data_reg(U0_n_4),
        .clk(clk),
        .jstk_cs(jstk_cs),
        .jstk_miso(jstk_miso),
        .jstk_mosi(jstk_mosi),
        .jstk_mosi_0(jstk_mosi_INST_0_i_1_n_0),
        .jstk_sclk(jstk_sclk),
        .move_left(move_left),
        .move_right(move_right),
        .raw_x(raw_x),
        .raw_y(raw_y),
        .rst(rst));
  FDCE #(
    .INIT(1'b1)) 
    jstk_mosi_INST_0_i_1
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(U0_n_4),
        .Q(jstk_mosi_INST_0_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module tetris_game_tetris_jstk2_0_0_spi_master
   (jstk_cs,
    jstk_sclk,
    assert_data_reg_0,
    jstk_mosi,
    \FSM_sequential_stateReg_reg[1] ,
    busy_reg_0,
    \FSM_sequential_stateReg_reg[1]_0 ,
    \FSM_sequential_stateReg_reg[1]_1 ,
    leftPulseReg,
    rightPulseReg,
    E,
    D,
    \rx_data_reg[17]_0 ,
    clk,
    rst,
    \count_reg[0]_0 ,
    jstk_mosi_0,
    stateReg,
    CO,
    \heldDirectionReg_reg[1] ,
    \heldDirectionReg_reg[0] ,
    leftPulseReg_reg,
    Q,
    repeatPollCount__0,
    jstk_miso);
  output jstk_cs;
  output jstk_sclk;
  output assert_data_reg_0;
  output jstk_mosi;
  output \FSM_sequential_stateReg_reg[1] ;
  output busy_reg_0;
  output \FSM_sequential_stateReg_reg[1]_0 ;
  output \FSM_sequential_stateReg_reg[1]_1 ;
  output leftPulseReg;
  output rightPulseReg;
  output [0:0]E;
  output [31:0]D;
  output [17:0]\rx_data_reg[17]_0 ;
  input clk;
  input rst;
  input \count_reg[0]_0 ;
  input jstk_mosi_0;
  input [1:0]stateReg;
  input [0:0]CO;
  input \heldDirectionReg_reg[1] ;
  input \heldDirectionReg_reg[0] ;
  input leftPulseReg_reg;
  input [0:0]Q;
  input [30:0]repeatPollCount__0;
  input jstk_miso;

  wire [0:0]CO;
  wire [31:0]D;
  wire [0:0]E;
  wire \FSM_sequential_stateReg_reg[1] ;
  wire \FSM_sequential_stateReg_reg[1]_0 ;
  wire \FSM_sequential_stateReg_reg[1]_1 ;
  wire [0:0]Q;
  wire assert_data0;
  wire assert_data_i_1_n_0;
  wire assert_data_reg_0;
  wire assert_data_reg_n_0;
  wire busy1__10;
  wire busy1_carry__0_i_1_n_0;
  wire busy1_carry__0_i_2_n_0;
  wire busy1_carry__0_i_3_n_0;
  wire busy1_carry__0_i_4_n_0;
  wire busy1_carry__0_n_0;
  wire busy1_carry__0_n_1;
  wire busy1_carry__0_n_2;
  wire busy1_carry__0_n_3;
  wire busy1_carry__1_i_1_n_0;
  wire busy1_carry__1_i_2_n_0;
  wire busy1_carry__1_i_3_n_0;
  wire busy1_carry__1_n_2;
  wire busy1_carry__1_n_3;
  wire busy1_carry_i_1_n_0;
  wire busy1_carry_i_2_n_0;
  wire busy1_carry_i_3_n_0;
  wire busy1_carry_i_4_n_0;
  wire busy1_carry_n_0;
  wire busy1_carry_n_1;
  wire busy1_carry_n_2;
  wire busy1_carry_n_3;
  wire busy_reg_0;
  wire clk;
  wire \clk_ratio[2]_i_1_n_0 ;
  wire \clk_ratio[31]_i_1_n_0 ;
  wire \clk_ratio_reg_n_0_[2] ;
  wire \clk_ratio_reg_n_0_[31] ;
  wire [6:0]clk_toggles;
  wire clk_toggles0;
  wire \clk_toggles[1]_i_2_n_0 ;
  wire \clk_toggles[2]_i_1_n_0 ;
  wire \clk_toggles[3]_i_1_n_0 ;
  wire \clk_toggles[5]_i_2_n_0 ;
  wire \clk_toggles[6]_i_1_n_0 ;
  wire \clk_toggles[6]_i_4_n_0 ;
  wire \clk_toggles[6]_i_5_n_0 ;
  wire \clk_toggles_reg_n_0_[0] ;
  wire \clk_toggles_reg_n_0_[1] ;
  wire \clk_toggles_reg_n_0_[2] ;
  wire \clk_toggles_reg_n_0_[3] ;
  wire \clk_toggles_reg_n_0_[4] ;
  wire \clk_toggles_reg_n_0_[5] ;
  wire \clk_toggles_reg_n_0_[6] ;
  wire [31:0]count;
  wire \count[0]_i_1_n_0 ;
  wire \count[1]_i_1_n_0 ;
  wire \count[2]_i_1_n_0 ;
  wire \count[31]_i_2_n_0 ;
  wire \count[3]_i_1_n_0 ;
  wire \count[4]_i_1_n_0 ;
  wire \count[5]_i_1_n_0 ;
  wire \count[5]_i_2_n_0 ;
  wire \count_reg[0]_0 ;
  wire \count_reg[12]_i_1_n_0 ;
  wire \count_reg[12]_i_1_n_1 ;
  wire \count_reg[12]_i_1_n_2 ;
  wire \count_reg[12]_i_1_n_3 ;
  wire \count_reg[12]_i_1_n_4 ;
  wire \count_reg[12]_i_1_n_5 ;
  wire \count_reg[12]_i_1_n_6 ;
  wire \count_reg[12]_i_1_n_7 ;
  wire \count_reg[16]_i_1_n_0 ;
  wire \count_reg[16]_i_1_n_1 ;
  wire \count_reg[16]_i_1_n_2 ;
  wire \count_reg[16]_i_1_n_3 ;
  wire \count_reg[16]_i_1_n_4 ;
  wire \count_reg[16]_i_1_n_5 ;
  wire \count_reg[16]_i_1_n_6 ;
  wire \count_reg[16]_i_1_n_7 ;
  wire \count_reg[20]_i_1_n_0 ;
  wire \count_reg[20]_i_1_n_1 ;
  wire \count_reg[20]_i_1_n_2 ;
  wire \count_reg[20]_i_1_n_3 ;
  wire \count_reg[20]_i_1_n_4 ;
  wire \count_reg[20]_i_1_n_5 ;
  wire \count_reg[20]_i_1_n_6 ;
  wire \count_reg[20]_i_1_n_7 ;
  wire \count_reg[24]_i_1_n_0 ;
  wire \count_reg[24]_i_1_n_1 ;
  wire \count_reg[24]_i_1_n_2 ;
  wire \count_reg[24]_i_1_n_3 ;
  wire \count_reg[24]_i_1_n_4 ;
  wire \count_reg[24]_i_1_n_5 ;
  wire \count_reg[24]_i_1_n_6 ;
  wire \count_reg[24]_i_1_n_7 ;
  wire \count_reg[28]_i_1_n_0 ;
  wire \count_reg[28]_i_1_n_1 ;
  wire \count_reg[28]_i_1_n_2 ;
  wire \count_reg[28]_i_1_n_3 ;
  wire \count_reg[28]_i_1_n_4 ;
  wire \count_reg[28]_i_1_n_5 ;
  wire \count_reg[28]_i_1_n_6 ;
  wire \count_reg[28]_i_1_n_7 ;
  wire \count_reg[31]_i_3_n_2 ;
  wire \count_reg[31]_i_3_n_3 ;
  wire \count_reg[31]_i_3_n_5 ;
  wire \count_reg[31]_i_3_n_6 ;
  wire \count_reg[31]_i_3_n_7 ;
  wire \count_reg[8]_i_1_n_0 ;
  wire \count_reg[8]_i_1_n_1 ;
  wire \count_reg[8]_i_1_n_2 ;
  wire \count_reg[8]_i_1_n_3 ;
  wire \count_reg[8]_i_1_n_4 ;
  wire \count_reg[8]_i_1_n_5 ;
  wire \count_reg[8]_i_1_n_6 ;
  wire \count_reg[8]_i_1_n_7 ;
  wire \count_reg[8]_i_2_n_0 ;
  wire \count_reg[8]_i_2_n_1 ;
  wire \count_reg[8]_i_2_n_2 ;
  wire \count_reg[8]_i_2_n_3 ;
  wire \count_reg[8]_i_2_n_4 ;
  wire \count_reg[8]_i_2_n_5 ;
  wire \count_reg[8]_i_2_n_6 ;
  wire \count_reg[8]_i_2_n_7 ;
  wire \heldDirectionReg[1]_i_2_n_0 ;
  wire \heldDirectionReg_reg[0] ;
  wire \heldDirectionReg_reg[1] ;
  wire jstk_cs;
  wire jstk_miso;
  wire jstk_mosi;
  wire jstk_mosi_0;
  wire jstk_sclk;
  wire leftPulseReg;
  wire leftPulseReg1;
  wire leftPulseReg_i_4_n_0;
  wire leftPulseReg_reg;
  wire mosi114_in;
  wire mosi1_carry_i_1_n_0;
  wire mosi1_carry_i_2_n_0;
  wire mosi1_carry_i_3_n_0;
  wire mosi1_carry_i_4_n_0;
  wire mosi1_carry_i_5_n_0;
  wire mosi1_carry_i_6_n_0;
  wire mosi1_carry_i_7_n_0;
  wire mosi1_carry_i_8_n_0;
  wire mosi1_carry_n_1;
  wire mosi1_carry_n_2;
  wire mosi1_carry_n_3;
  wire mosi_tristate_oe_i_1_n_0;
  wire mosi_tristate_oe_i_2_n_0;
  wire mosi_tristate_oe_reg_n_0;
  wire p_1_out_carry__0_i_1_n_0;
  wire p_1_out_carry__0_i_2_n_0;
  wire p_1_out_carry__0_i_3_n_0;
  wire p_1_out_carry__0_n_1;
  wire p_1_out_carry__0_n_2;
  wire p_1_out_carry__0_n_3;
  wire p_1_out_carry_i_1_n_0;
  wire p_1_out_carry_i_2_n_0;
  wire p_1_out_carry_i_3_n_0;
  wire p_1_out_carry_i_4_n_0;
  wire p_1_out_carry_n_0;
  wire p_1_out_carry_n_1;
  wire p_1_out_carry_n_2;
  wire p_1_out_carry_n_3;
  wire [30:0]repeatPollCount__0;
  wire rightPulseReg;
  wire rightPulseReg_i_2_n_0;
  wire rightPulseReg_i_3_n_0;
  wire rst;
  wire rx_buffer0;
  wire [17:0]rx_buffer__0;
  wire \rx_data[17]_i_1_n_0 ;
  wire [17:0]\rx_data_reg[17]_0 ;
  wire sclk_i_1_n_0;
  wire sclk_i_2_n_0;
  wire spiBusy;
  wire \ss_n[0]_i_1_n_0 ;
  wire \ss_n[0]_i_2_n_0 ;
  wire state;
  wire [1:0]stateReg;
  wire state_i_1_n_0;
  wire \tx_buffer[54]_i_1_n_0 ;
  wire \tx_buffer[55]_i_1_n_0 ;
  wire \tx_buffer[55]_i_2_n_0 ;
  wire \tx_buffer_reg_n_0_[54] ;
  wire \tx_buffer_reg_n_0_[55] ;
  wire [3:0]NLW_busy1_carry_O_UNCONNECTED;
  wire [3:0]NLW_busy1_carry__0_O_UNCONNECTED;
  wire [3:3]NLW_busy1_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_busy1_carry__1_O_UNCONNECTED;
  wire [3:2]\NLW_count_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:3]\NLW_count_reg[31]_i_3_O_UNCONNECTED ;
  wire [3:0]NLW_mosi1_carry_O_UNCONNECTED;
  wire [3:0]NLW_p_1_out_carry_O_UNCONNECTED;
  wire [3:3]NLW_p_1_out_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_p_1_out_carry__0_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hA0B1)) 
    \FSM_sequential_stateReg[0]_i_1 
       (.I0(stateReg[1]),
        .I1(CO),
        .I2(spiBusy),
        .I3(stateReg[0]),
        .O(\FSM_sequential_stateReg_reg[1] ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBC)) 
    \FSM_sequential_stateReg[1]_i_1 
       (.I0(spiBusy),
        .I1(stateReg[0]),
        .I2(stateReg[1]),
        .O(busy_reg_0));
  LUT5 #(
    .INIT(32'hCFFF3022)) 
    assert_data_i_1
       (.I0(\count_reg[0]_0 ),
        .I1(rst),
        .I2(busy1__10),
        .I3(state),
        .I4(assert_data_reg_n_0),
        .O(assert_data_i_1_n_0));
  FDRE assert_data_reg
       (.C(clk),
        .CE(1'b1),
        .D(assert_data_i_1_n_0),
        .Q(assert_data_reg_n_0),
        .R(1'b0));
  CARRY4 busy1_carry
       (.CI(1'b0),
        .CO({busy1_carry_n_0,busy1_carry_n_1,busy1_carry_n_2,busy1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_busy1_carry_O_UNCONNECTED[3:0]),
        .S({busy1_carry_i_1_n_0,busy1_carry_i_2_n_0,busy1_carry_i_3_n_0,busy1_carry_i_4_n_0}));
  CARRY4 busy1_carry__0
       (.CI(busy1_carry_n_0),
        .CO({busy1_carry__0_n_0,busy1_carry__0_n_1,busy1_carry__0_n_2,busy1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_busy1_carry__0_O_UNCONNECTED[3:0]),
        .S({busy1_carry__0_i_1_n_0,busy1_carry__0_i_2_n_0,busy1_carry__0_i_3_n_0,busy1_carry__0_i_4_n_0}));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry__0_i_1
       (.I0(count[22]),
        .I1(count[23]),
        .I2(count[21]),
        .O(busy1_carry__0_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry__0_i_2
       (.I0(count[19]),
        .I1(count[20]),
        .I2(count[18]),
        .O(busy1_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry__0_i_3
       (.I0(count[16]),
        .I1(count[17]),
        .I2(count[15]),
        .O(busy1_carry__0_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry__0_i_4
       (.I0(count[13]),
        .I1(count[14]),
        .I2(count[12]),
        .O(busy1_carry__0_i_4_n_0));
  CARRY4 busy1_carry__1
       (.CI(busy1_carry__0_n_0),
        .CO({NLW_busy1_carry__1_CO_UNCONNECTED[3],busy1__10,busy1_carry__1_n_2,busy1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_busy1_carry__1_O_UNCONNECTED[3:0]),
        .S({1'b0,busy1_carry__1_i_1_n_0,busy1_carry__1_i_2_n_0,busy1_carry__1_i_3_n_0}));
  LUT3 #(
    .INIT(8'h41)) 
    busy1_carry__1_i_1
       (.I0(count[30]),
        .I1(count[31]),
        .I2(\clk_ratio_reg_n_0_[31] ),
        .O(busy1_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry__1_i_2
       (.I0(count[28]),
        .I1(count[29]),
        .I2(count[27]),
        .O(busy1_carry__1_i_2_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry__1_i_3
       (.I0(count[25]),
        .I1(count[26]),
        .I2(count[24]),
        .O(busy1_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry_i_1
       (.I0(count[10]),
        .I1(count[11]),
        .I2(count[9]),
        .O(busy1_carry_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    busy1_carry_i_2
       (.I0(count[7]),
        .I1(count[8]),
        .I2(count[6]),
        .O(busy1_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h8001)) 
    busy1_carry_i_3
       (.I0(count[4]),
        .I1(count[5]),
        .I2(\clk_ratio_reg_n_0_[2] ),
        .I3(count[3]),
        .O(busy1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h0081)) 
    busy1_carry_i_4
       (.I0(count[1]),
        .I1(\clk_ratio_reg_n_0_[2] ),
        .I2(count[2]),
        .I3(count[0]),
        .O(busy1_carry_i_4_n_0));
  FDPE busy_reg
       (.C(clk),
        .CE(1'b1),
        .D(state_i_1_n_0),
        .PRE(rst),
        .Q(spiBusy));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \buttonReg[0]_i_1 
       (.I0(stateReg[1]),
        .I1(spiBusy),
        .I2(stateReg[0]),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFF04)) 
    \clk_ratio[2]_i_1 
       (.I0(state),
        .I1(\count_reg[0]_0 ),
        .I2(rst),
        .I3(\clk_ratio_reg_n_0_[2] ),
        .O(\clk_ratio[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFB00)) 
    \clk_ratio[31]_i_1 
       (.I0(rst),
        .I1(\count_reg[0]_0 ),
        .I2(state),
        .I3(\clk_ratio_reg_n_0_[31] ),
        .O(\clk_ratio[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_ratio_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\clk_ratio[2]_i_1_n_0 ),
        .Q(\clk_ratio_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b1)) 
    \clk_ratio_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\clk_ratio[31]_i_1_n_0 ),
        .Q(\clk_ratio_reg_n_0_[31] ),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \clk_toggles[0]_i_1 
       (.I0(\clk_toggles_reg_n_0_[0] ),
        .O(clk_toggles[0]));
  LUT6 #(
    .INIT(64'h00007FFFFFFF0000)) 
    \clk_toggles[1]_i_1 
       (.I0(\clk_toggles[1]_i_2_n_0 ),
        .I1(\clk_toggles_reg_n_0_[5] ),
        .I2(\clk_toggles_reg_n_0_[4] ),
        .I3(\clk_toggles_reg_n_0_[6] ),
        .I4(\clk_toggles_reg_n_0_[1] ),
        .I5(\clk_toggles_reg_n_0_[0] ),
        .O(clk_toggles[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \clk_toggles[1]_i_2 
       (.I0(\clk_toggles_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[3] ),
        .O(\clk_toggles[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \clk_toggles[2]_i_1 
       (.I0(\clk_toggles_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[1] ),
        .I2(\clk_toggles_reg_n_0_[0] ),
        .O(\clk_toggles[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \clk_toggles[3]_i_1 
       (.I0(\clk_toggles_reg_n_0_[3] ),
        .I1(\clk_toggles_reg_n_0_[2] ),
        .I2(\clk_toggles_reg_n_0_[0] ),
        .I3(\clk_toggles_reg_n_0_[1] ),
        .O(\clk_toggles[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \clk_toggles[4]_i_1 
       (.I0(\ss_n[0]_i_2_n_0 ),
        .I1(\clk_toggles_reg_n_0_[1] ),
        .I2(\clk_toggles_reg_n_0_[0] ),
        .I3(\clk_toggles_reg_n_0_[3] ),
        .I4(\clk_toggles_reg_n_0_[2] ),
        .I5(\clk_toggles_reg_n_0_[4] ),
        .O(clk_toggles[4]));
  LUT6 #(
    .INIT(64'h8288888888888888)) 
    \clk_toggles[5]_i_1 
       (.I0(\ss_n[0]_i_2_n_0 ),
        .I1(\clk_toggles_reg_n_0_[5] ),
        .I2(\clk_toggles[5]_i_2_n_0 ),
        .I3(\clk_toggles_reg_n_0_[3] ),
        .I4(\clk_toggles_reg_n_0_[2] ),
        .I5(\clk_toggles_reg_n_0_[4] ),
        .O(clk_toggles[5]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \clk_toggles[5]_i_2 
       (.I0(\clk_toggles_reg_n_0_[0] ),
        .I1(\clk_toggles_reg_n_0_[1] ),
        .O(\clk_toggles[5]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \clk_toggles[6]_i_1 
       (.I0(rst),
        .I1(\count_reg[0]_0 ),
        .I2(state),
        .O(\clk_toggles[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \clk_toggles[6]_i_2 
       (.I0(busy1__10),
        .I1(state),
        .I2(rst),
        .O(clk_toggles0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00FFDF00)) 
    \clk_toggles[6]_i_3 
       (.I0(\clk_toggles[6]_i_4_n_0 ),
        .I1(\clk_toggles_reg_n_0_[1] ),
        .I2(\clk_toggles_reg_n_0_[0] ),
        .I3(\clk_toggles_reg_n_0_[6] ),
        .I4(\clk_toggles[6]_i_5_n_0 ),
        .O(clk_toggles[6]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    \clk_toggles[6]_i_4 
       (.I0(\clk_toggles_reg_n_0_[3] ),
        .I1(\clk_toggles_reg_n_0_[2] ),
        .I2(\clk_toggles_reg_n_0_[5] ),
        .I3(\clk_toggles_reg_n_0_[4] ),
        .I4(\clk_toggles_reg_n_0_[1] ),
        .O(\clk_toggles[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \clk_toggles[6]_i_5 
       (.I0(\clk_toggles_reg_n_0_[5] ),
        .I1(\clk_toggles_reg_n_0_[1] ),
        .I2(\clk_toggles_reg_n_0_[0] ),
        .I3(\clk_toggles_reg_n_0_[3] ),
        .I4(\clk_toggles_reg_n_0_[2] ),
        .I5(\clk_toggles_reg_n_0_[4] ),
        .O(\clk_toggles[6]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[0] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(clk_toggles[0]),
        .Q(\clk_toggles_reg_n_0_[0] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[1] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(clk_toggles[1]),
        .Q(\clk_toggles_reg_n_0_[1] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[2] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(\clk_toggles[2]_i_1_n_0 ),
        .Q(\clk_toggles_reg_n_0_[2] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[3] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(\clk_toggles[3]_i_1_n_0 ),
        .Q(\clk_toggles_reg_n_0_[3] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[4] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(clk_toggles[4]),
        .Q(\clk_toggles_reg_n_0_[4] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[5] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(clk_toggles[5]),
        .Q(\clk_toggles_reg_n_0_[5] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \clk_toggles_reg[6] 
       (.C(clk),
        .CE(clk_toggles0),
        .D(clk_toggles[6]),
        .Q(\clk_toggles_reg_n_0_[6] ),
        .R(\clk_toggles[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hECEF3030)) 
    \count[0]_i_1 
       (.I0(busy1__10),
        .I1(rst),
        .I2(state),
        .I3(\count_reg[0]_0 ),
        .I4(count[0]),
        .O(\count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \count[1]_i_1 
       (.I0(\count_reg[8]_i_2_n_7 ),
        .I1(busy1__10),
        .O(\count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \count[2]_i_1 
       (.I0(\count_reg[8]_i_2_n_6 ),
        .I1(busy1__10),
        .O(\count[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h3022)) 
    \count[31]_i_1 
       (.I0(\count_reg[0]_0 ),
        .I1(rst),
        .I2(busy1__10),
        .I3(state),
        .O(assert_data0));
  LUT3 #(
    .INIT(8'h54)) 
    \count[31]_i_2 
       (.I0(rst),
        .I1(state),
        .I2(\count_reg[0]_0 ),
        .O(\count[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \count[3]_i_1 
       (.I0(\count_reg[8]_i_2_n_5 ),
        .I1(busy1__10),
        .O(\count[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \count[4]_i_1 
       (.I0(\count_reg[8]_i_2_n_4 ),
        .I1(busy1__10),
        .O(\count[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \count[5]_i_1 
       (.I0(\count_reg[0]_0 ),
        .I1(rst),
        .I2(state),
        .O(\count[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \count[5]_i_2 
       (.I0(\count_reg[8]_i_1_n_7 ),
        .I1(busy1__10),
        .O(\count[5]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\count[0]_i_1_n_0 ),
        .Q(count[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[12]_i_1_n_6 ),
        .Q(count[10]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[12]_i_1_n_5 ),
        .Q(count[11]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[12]_i_1_n_4 ),
        .Q(count[12]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[12]_i_1 
       (.CI(\count_reg[8]_i_1_n_0 ),
        .CO({\count_reg[12]_i_1_n_0 ,\count_reg[12]_i_1_n_1 ,\count_reg[12]_i_1_n_2 ,\count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[12]_i_1_n_4 ,\count_reg[12]_i_1_n_5 ,\count_reg[12]_i_1_n_6 ,\count_reg[12]_i_1_n_7 }),
        .S(count[12:9]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[16]_i_1_n_7 ),
        .Q(count[13]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[16]_i_1_n_6 ),
        .Q(count[14]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[16]_i_1_n_5 ),
        .Q(count[15]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[16]_i_1_n_4 ),
        .Q(count[16]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[16]_i_1 
       (.CI(\count_reg[12]_i_1_n_0 ),
        .CO({\count_reg[16]_i_1_n_0 ,\count_reg[16]_i_1_n_1 ,\count_reg[16]_i_1_n_2 ,\count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[16]_i_1_n_4 ,\count_reg[16]_i_1_n_5 ,\count_reg[16]_i_1_n_6 ,\count_reg[16]_i_1_n_7 }),
        .S(count[16:13]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[20]_i_1_n_7 ),
        .Q(count[17]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[20]_i_1_n_6 ),
        .Q(count[18]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[20]_i_1_n_5 ),
        .Q(count[19]),
        .R(assert_data0));
  FDSE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count[1]_i_1_n_0 ),
        .Q(count[1]),
        .S(\count[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[20]_i_1_n_4 ),
        .Q(count[20]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[20]_i_1 
       (.CI(\count_reg[16]_i_1_n_0 ),
        .CO({\count_reg[20]_i_1_n_0 ,\count_reg[20]_i_1_n_1 ,\count_reg[20]_i_1_n_2 ,\count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[20]_i_1_n_4 ,\count_reg[20]_i_1_n_5 ,\count_reg[20]_i_1_n_6 ,\count_reg[20]_i_1_n_7 }),
        .S(count[20:17]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[21] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[24]_i_1_n_7 ),
        .Q(count[21]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[22] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[24]_i_1_n_6 ),
        .Q(count[22]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[23] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[24]_i_1_n_5 ),
        .Q(count[23]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[24] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[24]_i_1_n_4 ),
        .Q(count[24]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[24]_i_1 
       (.CI(\count_reg[20]_i_1_n_0 ),
        .CO({\count_reg[24]_i_1_n_0 ,\count_reg[24]_i_1_n_1 ,\count_reg[24]_i_1_n_2 ,\count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[24]_i_1_n_4 ,\count_reg[24]_i_1_n_5 ,\count_reg[24]_i_1_n_6 ,\count_reg[24]_i_1_n_7 }),
        .S(count[24:21]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[25] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[28]_i_1_n_7 ),
        .Q(count[25]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[26] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[28]_i_1_n_6 ),
        .Q(count[26]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[27] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[28]_i_1_n_5 ),
        .Q(count[27]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[28] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[28]_i_1_n_4 ),
        .Q(count[28]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[28]_i_1 
       (.CI(\count_reg[24]_i_1_n_0 ),
        .CO({\count_reg[28]_i_1_n_0 ,\count_reg[28]_i_1_n_1 ,\count_reg[28]_i_1_n_2 ,\count_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[28]_i_1_n_4 ,\count_reg[28]_i_1_n_5 ,\count_reg[28]_i_1_n_6 ,\count_reg[28]_i_1_n_7 }),
        .S(count[28:25]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[29] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[31]_i_3_n_7 ),
        .Q(count[29]),
        .R(assert_data0));
  FDSE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count[2]_i_1_n_0 ),
        .Q(count[2]),
        .S(\count[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[30] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[31]_i_3_n_6 ),
        .Q(count[30]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b1)) 
    \count_reg[31] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[31]_i_3_n_5 ),
        .Q(count[31]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[31]_i_3 
       (.CI(\count_reg[28]_i_1_n_0 ),
        .CO({\NLW_count_reg[31]_i_3_CO_UNCONNECTED [3:2],\count_reg[31]_i_3_n_2 ,\count_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_count_reg[31]_i_3_O_UNCONNECTED [3],\count_reg[31]_i_3_n_5 ,\count_reg[31]_i_3_n_6 ,\count_reg[31]_i_3_n_7 }),
        .S({1'b0,count[31:29]}));
  FDSE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count[3]_i_1_n_0 ),
        .Q(count[3]),
        .S(\count[5]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count[4]_i_1_n_0 ),
        .Q(count[4]),
        .S(\count[5]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count[5]_i_2_n_0 ),
        .Q(count[5]),
        .S(\count[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[8]_i_1_n_6 ),
        .Q(count[6]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[8]_i_1_n_5 ),
        .Q(count[7]),
        .R(assert_data0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[8]_i_1_n_4 ),
        .Q(count[8]),
        .R(assert_data0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[8]_i_1 
       (.CI(\count_reg[8]_i_2_n_0 ),
        .CO({\count_reg[8]_i_1_n_0 ,\count_reg[8]_i_1_n_1 ,\count_reg[8]_i_1_n_2 ,\count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[8]_i_1_n_4 ,\count_reg[8]_i_1_n_5 ,\count_reg[8]_i_1_n_6 ,\count_reg[8]_i_1_n_7 }),
        .S(count[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \count_reg[8]_i_2 
       (.CI(1'b0),
        .CO({\count_reg[8]_i_2_n_0 ,\count_reg[8]_i_2_n_1 ,\count_reg[8]_i_2_n_2 ,\count_reg[8]_i_2_n_3 }),
        .CYINIT(count[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[8]_i_2_n_4 ,\count_reg[8]_i_2_n_5 ,\count_reg[8]_i_2_n_6 ,\count_reg[8]_i_2_n_7 }),
        .S(count[4:1]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(clk),
        .CE(\count[31]_i_2_n_0 ),
        .D(\count_reg[12]_i_1_n_7 ),
        .Q(count[9]),
        .R(assert_data0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \heldDirectionReg[0]_i_1 
       (.I0(leftPulseReg1),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .I2(stateReg[1]),
        .I3(spiBusy),
        .I4(stateReg[0]),
        .I5(\heldDirectionReg_reg[0] ),
        .O(\FSM_sequential_stateReg_reg[1]_1 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \heldDirectionReg[1]_i_1 
       (.I0(rightPulseReg_i_2_n_0),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .I2(stateReg[1]),
        .I3(spiBusy),
        .I4(stateReg[0]),
        .I5(\heldDirectionReg_reg[1] ),
        .O(\FSM_sequential_stateReg_reg[1]_0 ));
  LUT4 #(
    .INIT(16'hC7F7)) 
    \heldDirectionReg[1]_i_2 
       (.I0(rightPulseReg_i_2_n_0),
        .I1(\heldDirectionReg_reg[1] ),
        .I2(\heldDirectionReg_reg[0] ),
        .I3(leftPulseReg1),
        .O(\heldDirectionReg[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    jstk_mosi_INST_0
       (.I0(mosi_tristate_oe_reg_n_0),
        .I1(jstk_mosi_0),
        .O(jstk_mosi));
  LUT6 #(
    .INIT(64'hAA00FF0080000000)) 
    jstk_mosi_INST_0_i_2
       (.I0(\ss_n[0]_i_2_n_0 ),
        .I1(mosi114_in),
        .I2(assert_data_reg_n_0),
        .I3(state),
        .I4(busy1__10),
        .I5(jstk_mosi_0),
        .O(assert_data_reg_0));
  LUT5 #(
    .INIT(32'h0000DF00)) 
    leftPulseReg_i_1
       (.I0(leftPulseReg_reg),
        .I1(\heldDirectionReg_reg[1] ),
        .I2(\heldDirectionReg_reg[0] ),
        .I3(leftPulseReg1),
        .I4(leftPulseReg_i_4_n_0),
        .O(leftPulseReg));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h0057)) 
    leftPulseReg_i_3
       (.I0(\rx_data_reg[17]_0 [14]),
        .I1(\rx_data_reg[17]_0 [12]),
        .I2(\rx_data_reg[17]_0 [13]),
        .I3(\rx_data_reg[17]_0 [15]),
        .O(leftPulseReg1));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    leftPulseReg_i_4
       (.I0(stateReg[0]),
        .I1(spiBusy),
        .I2(stateReg[1]),
        .O(leftPulseReg_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 mosi1_carry
       (.CI(1'b0),
        .CO({mosi114_in,mosi1_carry_n_1,mosi1_carry_n_2,mosi1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({mosi1_carry_i_1_n_0,mosi1_carry_i_2_n_0,mosi1_carry_i_3_n_0,mosi1_carry_i_4_n_0}),
        .O(NLW_mosi1_carry_O_UNCONNECTED[3:0]),
        .S({mosi1_carry_i_5_n_0,mosi1_carry_i_6_n_0,mosi1_carry_i_7_n_0,mosi1_carry_i_8_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    mosi1_carry_i_1
       (.I0(\clk_ratio_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[6] ),
        .O(mosi1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    mosi1_carry_i_2
       (.I0(\clk_ratio_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[5] ),
        .O(mosi1_carry_i_2_n_0));
  LUT3 #(
    .INIT(8'h2A)) 
    mosi1_carry_i_3
       (.I0(\clk_ratio_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[3] ),
        .I2(\clk_toggles_reg_n_0_[2] ),
        .O(mosi1_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'h70)) 
    mosi1_carry_i_4
       (.I0(\clk_toggles_reg_n_0_[1] ),
        .I1(\clk_toggles_reg_n_0_[0] ),
        .I2(\clk_ratio_reg_n_0_[2] ),
        .O(mosi1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    mosi1_carry_i_5
       (.I0(\clk_toggles_reg_n_0_[6] ),
        .I1(\clk_ratio_reg_n_0_[2] ),
        .O(mosi1_carry_i_5_n_0));
  LUT3 #(
    .INIT(8'h41)) 
    mosi1_carry_i_6
       (.I0(\clk_toggles_reg_n_0_[4] ),
        .I1(\clk_toggles_reg_n_0_[5] ),
        .I2(\clk_ratio_reg_n_0_[2] ),
        .O(mosi1_carry_i_6_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    mosi1_carry_i_7
       (.I0(\clk_ratio_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[2] ),
        .I2(\clk_toggles_reg_n_0_[3] ),
        .O(mosi1_carry_i_7_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    mosi1_carry_i_8
       (.I0(\clk_toggles_reg_n_0_[1] ),
        .I1(\clk_toggles_reg_n_0_[0] ),
        .I2(\clk_ratio_reg_n_0_[2] ),
        .O(mosi1_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mosi_tristate_oe_i_1
       (.I0(\tx_buffer_reg_n_0_[55] ),
        .I1(mosi_tristate_oe_i_2_n_0),
        .I2(mosi_tristate_oe_reg_n_0),
        .O(mosi_tristate_oe_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hD5FF00FF)) 
    mosi_tristate_oe_i_2
       (.I0(\ss_n[0]_i_2_n_0 ),
        .I1(mosi114_in),
        .I2(assert_data_reg_n_0),
        .I3(state),
        .I4(busy1__10),
        .O(mosi_tristate_oe_i_2_n_0));
  FDRE mosi_tristate_oe_reg
       (.C(clk),
        .CE(1'b1),
        .D(mosi_tristate_oe_i_1_n_0),
        .Q(mosi_tristate_oe_reg_n_0),
        .R(1'b0));
  CARRY4 p_1_out_carry
       (.CI(1'b0),
        .CO({p_1_out_carry_n_0,p_1_out_carry_n_1,p_1_out_carry_n_2,p_1_out_carry_n_3}),
        .CYINIT(1'b1),
        .DI({\clk_toggles_reg_n_0_[3] ,\clk_toggles_reg_n_0_[2] ,\clk_toggles_reg_n_0_[1] ,\clk_toggles_reg_n_0_[0] }),
        .O(NLW_p_1_out_carry_O_UNCONNECTED[3:0]),
        .S({p_1_out_carry_i_1_n_0,p_1_out_carry_i_2_n_0,p_1_out_carry_i_3_n_0,p_1_out_carry_i_4_n_0}));
  CARRY4 p_1_out_carry__0
       (.CI(p_1_out_carry_n_0),
        .CO({NLW_p_1_out_carry__0_CO_UNCONNECTED[3],p_1_out_carry__0_n_1,p_1_out_carry__0_n_2,p_1_out_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,\clk_toggles_reg_n_0_[6] ,\clk_toggles_reg_n_0_[5] ,\clk_toggles_reg_n_0_[4] }),
        .O(NLW_p_1_out_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,p_1_out_carry__0_i_1_n_0,p_1_out_carry__0_i_2_n_0,p_1_out_carry__0_i_3_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_1_out_carry__0_i_1
       (.I0(\clk_toggles_reg_n_0_[6] ),
        .I1(\clk_ratio_reg_n_0_[2] ),
        .O(p_1_out_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_1_out_carry__0_i_2
       (.I0(\clk_toggles_reg_n_0_[5] ),
        .I1(\clk_ratio_reg_n_0_[2] ),
        .O(p_1_out_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_1_out_carry__0_i_3
       (.I0(\clk_toggles_reg_n_0_[4] ),
        .I1(\clk_ratio_reg_n_0_[2] ),
        .O(p_1_out_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_1_out_carry_i_1
       (.I0(\clk_toggles_reg_n_0_[3] ),
        .O(p_1_out_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_1_out_carry_i_2
       (.I0(\clk_toggles_reg_n_0_[2] ),
        .O(p_1_out_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_1_out_carry_i_3
       (.I0(\clk_toggles_reg_n_0_[1] ),
        .O(p_1_out_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_1_out_carry_i_4
       (.I0(\clk_ratio_reg_n_0_[2] ),
        .I1(\clk_toggles_reg_n_0_[0] ),
        .O(p_1_out_carry_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \repeatPollCount[0]_i_1 
       (.I0(Q),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[10]_i_1 
       (.I0(repeatPollCount__0[9]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[11]_i_1 
       (.I0(repeatPollCount__0[10]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[12]_i_1 
       (.I0(repeatPollCount__0[11]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[13]_i_1 
       (.I0(repeatPollCount__0[12]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[14]_i_1 
       (.I0(repeatPollCount__0[13]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[15]_i_1 
       (.I0(repeatPollCount__0[14]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[16]_i_1 
       (.I0(repeatPollCount__0[15]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[17]_i_1 
       (.I0(repeatPollCount__0[16]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[17]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[18]_i_1 
       (.I0(repeatPollCount__0[17]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[18]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[19]_i_1 
       (.I0(repeatPollCount__0[18]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[19]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[1]_i_1 
       (.I0(repeatPollCount__0[0]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[20]_i_1 
       (.I0(repeatPollCount__0[19]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[20]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[21]_i_1 
       (.I0(repeatPollCount__0[20]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[21]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[22]_i_1 
       (.I0(repeatPollCount__0[21]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[22]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[23]_i_1 
       (.I0(repeatPollCount__0[22]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[23]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[24]_i_1 
       (.I0(repeatPollCount__0[23]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[24]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[25]_i_1 
       (.I0(repeatPollCount__0[24]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[25]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[26]_i_1 
       (.I0(repeatPollCount__0[25]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[26]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[27]_i_1 
       (.I0(repeatPollCount__0[26]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[27]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[28]_i_1 
       (.I0(repeatPollCount__0[27]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[28]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[29]_i_1 
       (.I0(repeatPollCount__0[28]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[29]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[2]_i_1 
       (.I0(repeatPollCount__0[1]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[30]_i_1 
       (.I0(repeatPollCount__0[29]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[30]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[31]_i_1 
       (.I0(repeatPollCount__0[30]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[31]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[3]_i_1 
       (.I0(repeatPollCount__0[2]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[4]_i_1 
       (.I0(repeatPollCount__0[3]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[5]_i_1 
       (.I0(repeatPollCount__0[4]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[6]_i_1 
       (.I0(repeatPollCount__0[5]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[7]_i_1 
       (.I0(repeatPollCount__0[6]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[8]_i_1 
       (.I0(repeatPollCount__0[7]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \repeatPollCount[9]_i_1 
       (.I0(repeatPollCount__0[8]),
        .I1(\heldDirectionReg[1]_i_2_n_0 ),
        .O(D[9]));
  LUT5 #(
    .INIT(32'h0000AA2A)) 
    rightPulseReg_i_1
       (.I0(rightPulseReg_i_2_n_0),
        .I1(leftPulseReg_reg),
        .I2(\heldDirectionReg_reg[1] ),
        .I3(\heldDirectionReg_reg[0] ),
        .I4(leftPulseReg_i_4_n_0),
        .O(rightPulseReg));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    rightPulseReg_i_2
       (.I0(\rx_data_reg[17]_0 [15]),
        .I1(\rx_data_reg[17]_0 [14]),
        .I2(rightPulseReg_i_3_n_0),
        .O(rightPulseReg_i_2_n_0));
  LUT6 #(
    .INIT(64'h777777777777777F)) 
    rightPulseReg_i_3
       (.I0(\rx_data_reg[17]_0 [13]),
        .I1(\rx_data_reg[17]_0 [12]),
        .I2(\rx_data_reg[17]_0 [10]),
        .I3(\rx_data_reg[17]_0 [11]),
        .I4(\rx_data_reg[17]_0 [8]),
        .I5(\rx_data_reg[17]_0 [9]),
        .O(rightPulseReg_i_3_n_0));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    \rx_buffer[17]_i_1 
       (.I0(rst),
        .I1(state),
        .I2(busy1__10),
        .I3(jstk_cs),
        .I4(p_1_out_carry__0_n_1),
        .I5(assert_data_reg_n_0),
        .O(rx_buffer0));
  FDRE \rx_buffer_reg[0] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(jstk_miso),
        .Q(rx_buffer__0[0]),
        .R(1'b0));
  FDRE \rx_buffer_reg[10] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[9]),
        .Q(rx_buffer__0[10]),
        .R(1'b0));
  FDRE \rx_buffer_reg[11] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[10]),
        .Q(rx_buffer__0[11]),
        .R(1'b0));
  FDRE \rx_buffer_reg[12] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[11]),
        .Q(rx_buffer__0[12]),
        .R(1'b0));
  FDRE \rx_buffer_reg[13] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[12]),
        .Q(rx_buffer__0[13]),
        .R(1'b0));
  FDRE \rx_buffer_reg[14] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[13]),
        .Q(rx_buffer__0[14]),
        .R(1'b0));
  FDRE \rx_buffer_reg[15] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[14]),
        .Q(rx_buffer__0[15]),
        .R(1'b0));
  FDRE \rx_buffer_reg[16] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[15]),
        .Q(rx_buffer__0[16]),
        .R(1'b0));
  FDRE \rx_buffer_reg[17] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[16]),
        .Q(rx_buffer__0[17]),
        .R(1'b0));
  FDRE \rx_buffer_reg[1] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[0]),
        .Q(rx_buffer__0[1]),
        .R(1'b0));
  FDRE \rx_buffer_reg[2] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[1]),
        .Q(rx_buffer__0[2]),
        .R(1'b0));
  FDRE \rx_buffer_reg[3] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[2]),
        .Q(rx_buffer__0[3]),
        .R(1'b0));
  FDRE \rx_buffer_reg[4] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[3]),
        .Q(rx_buffer__0[4]),
        .R(1'b0));
  FDRE \rx_buffer_reg[5] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[4]),
        .Q(rx_buffer__0[5]),
        .R(1'b0));
  FDRE \rx_buffer_reg[6] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[5]),
        .Q(rx_buffer__0[6]),
        .R(1'b0));
  FDRE \rx_buffer_reg[7] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[6]),
        .Q(rx_buffer__0[7]),
        .R(1'b0));
  FDRE \rx_buffer_reg[8] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[7]),
        .Q(rx_buffer__0[8]),
        .R(1'b0));
  FDRE \rx_buffer_reg[9] 
       (.C(clk),
        .CE(rx_buffer0),
        .D(rx_buffer__0[8]),
        .Q(rx_buffer__0[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h08)) 
    \rx_data[17]_i_1 
       (.I0(busy1__10),
        .I1(state),
        .I2(\ss_n[0]_i_2_n_0 ),
        .O(\rx_data[17]_i_1_n_0 ));
  FDCE \rx_data_reg[0] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[0]),
        .Q(\rx_data_reg[17]_0 [0]));
  FDCE \rx_data_reg[10] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[10]),
        .Q(\rx_data_reg[17]_0 [10]));
  FDCE \rx_data_reg[11] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[11]),
        .Q(\rx_data_reg[17]_0 [11]));
  FDCE \rx_data_reg[12] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[12]),
        .Q(\rx_data_reg[17]_0 [12]));
  FDCE \rx_data_reg[13] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[13]),
        .Q(\rx_data_reg[17]_0 [13]));
  FDCE \rx_data_reg[14] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[14]),
        .Q(\rx_data_reg[17]_0 [14]));
  FDCE \rx_data_reg[15] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[15]),
        .Q(\rx_data_reg[17]_0 [15]));
  FDCE \rx_data_reg[16] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[16]),
        .Q(\rx_data_reg[17]_0 [16]));
  FDCE \rx_data_reg[17] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[17]),
        .Q(\rx_data_reg[17]_0 [17]));
  FDCE \rx_data_reg[1] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[1]),
        .Q(\rx_data_reg[17]_0 [1]));
  FDCE \rx_data_reg[2] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[2]),
        .Q(\rx_data_reg[17]_0 [2]));
  FDCE \rx_data_reg[3] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[3]),
        .Q(\rx_data_reg[17]_0 [3]));
  FDCE \rx_data_reg[4] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[4]),
        .Q(\rx_data_reg[17]_0 [4]));
  FDCE \rx_data_reg[5] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[5]),
        .Q(\rx_data_reg[17]_0 [5]));
  FDCE \rx_data_reg[6] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[6]),
        .Q(\rx_data_reg[17]_0 [6]));
  FDCE \rx_data_reg[7] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[7]),
        .Q(\rx_data_reg[17]_0 [7]));
  FDCE \rx_data_reg[8] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[8]),
        .Q(\rx_data_reg[17]_0 [8]));
  FDCE \rx_data_reg[9] 
       (.C(clk),
        .CE(\rx_data[17]_i_1_n_0 ),
        .CLR(rst),
        .D(rx_buffer__0[9]),
        .Q(\rx_data_reg[17]_0 [9]));
  LUT6 #(
    .INIT(64'hFFEFAAAA00100000)) 
    sclk_i_1
       (.I0(rst),
        .I1(jstk_cs),
        .I2(busy1__10),
        .I3(sclk_i_2_n_0),
        .I4(state),
        .I5(jstk_sclk),
        .O(sclk_i_1_n_0));
  LUT6 #(
    .INIT(64'h8080800080808080)) 
    sclk_i_2
       (.I0(\clk_toggles_reg_n_0_[5] ),
        .I1(\clk_toggles_reg_n_0_[4] ),
        .I2(\clk_toggles_reg_n_0_[6] ),
        .I3(\clk_toggles_reg_n_0_[0] ),
        .I4(\clk_toggles_reg_n_0_[1] ),
        .I5(\clk_toggles[1]_i_2_n_0 ),
        .O(sclk_i_2_n_0));
  FDRE sclk_reg
       (.C(clk),
        .CE(1'b1),
        .D(sclk_i_1_n_0),
        .Q(jstk_sclk),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h3B)) 
    \ss_n[0]_i_1 
       (.I0(busy1__10),
        .I1(state),
        .I2(\ss_n[0]_i_2_n_0 ),
        .O(\ss_n[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF7FFFFFFFFFFFFF)) 
    \ss_n[0]_i_2 
       (.I0(\clk_toggles[1]_i_2_n_0 ),
        .I1(\clk_toggles_reg_n_0_[5] ),
        .I2(\clk_toggles_reg_n_0_[4] ),
        .I3(\clk_toggles_reg_n_0_[1] ),
        .I4(\clk_toggles_reg_n_0_[6] ),
        .I5(\clk_toggles_reg_n_0_[0] ),
        .O(\ss_n[0]_i_2_n_0 ));
  FDPE \ss_n_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\ss_n[0]_i_1_n_0 ),
        .PRE(rst),
        .Q(jstk_cs));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hF7C4)) 
    state_i_1
       (.I0(busy1__10),
        .I1(state),
        .I2(\ss_n[0]_i_2_n_0 ),
        .I3(\count_reg[0]_0 ),
        .O(state_i_1_n_0));
  FDCE state_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(state_i_1_n_0),
        .Q(state));
  LUT6 #(
    .INIT(64'h777F7F7F44404040)) 
    \tx_buffer[54]_i_1 
       (.I0(state),
        .I1(assert_data0),
        .I2(\clk_toggles[6]_i_1_n_0 ),
        .I3(mosi114_in),
        .I4(assert_data_reg_n_0),
        .I5(\tx_buffer_reg_n_0_[54] ),
        .O(\tx_buffer[54]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFBFBFB000B0B0)) 
    \tx_buffer[55]_i_1 
       (.I0(\tx_buffer_reg_n_0_[54] ),
        .I1(state),
        .I2(assert_data0),
        .I3(\clk_toggles[6]_i_1_n_0 ),
        .I4(\tx_buffer[55]_i_2_n_0 ),
        .I5(\tx_buffer_reg_n_0_[55] ),
        .O(\tx_buffer[55]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \tx_buffer[55]_i_2 
       (.I0(mosi114_in),
        .I1(assert_data_reg_n_0),
        .O(\tx_buffer[55]_i_2_n_0 ));
  FDRE \tx_buffer_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(\tx_buffer[54]_i_1_n_0 ),
        .Q(\tx_buffer_reg_n_0_[54] ),
        .R(1'b0));
  FDRE \tx_buffer_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(\tx_buffer[55]_i_1_n_0 ),
        .Q(\tx_buffer_reg_n_0_[55] ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "tetris_jstk2" *) 
module tetris_game_tetris_jstk2_0_0_tetris_jstk2
   (move_left,
    move_right,
    jstk_cs,
    jstk_sclk,
    assert_data_reg,
    jstk_mosi,
    Q,
    raw_x,
    raw_y,
    clk,
    rst,
    jstk_mosi_0,
    jstk_miso);
  output move_left;
  output move_right;
  output jstk_cs;
  output jstk_sclk;
  output assert_data_reg;
  output jstk_mosi;
  output [1:0]Q;
  output [7:0]raw_x;
  output [7:0]raw_y;
  input clk;
  input rst;
  input jstk_mosi_0;
  input jstk_miso;

  wire [1:0]Q;
  wire assert_data_reg;
  wire clk;
  wire \heldDirectionReg_reg_n_0_[0] ;
  wire \heldDirectionReg_reg_n_0_[1] ;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__2_i_5_n_0;
  wire i__carry__2_i_6_n_0;
  wire i__carry__2_i_7_n_0;
  wire i__carry__2_i_8_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire jstk_cs;
  wire jstk_miso;
  wire jstk_mosi;
  wire jstk_mosi_0;
  wire jstk_sclk;
  wire leftPulseReg;
  wire leftPulseReg15_in;
  wire \leftPulseReg1_inferred__1/i__carry__0_n_0 ;
  wire \leftPulseReg1_inferred__1/i__carry__0_n_1 ;
  wire \leftPulseReg1_inferred__1/i__carry__0_n_2 ;
  wire \leftPulseReg1_inferred__1/i__carry__0_n_3 ;
  wire \leftPulseReg1_inferred__1/i__carry__1_n_0 ;
  wire \leftPulseReg1_inferred__1/i__carry__1_n_1 ;
  wire \leftPulseReg1_inferred__1/i__carry__1_n_2 ;
  wire \leftPulseReg1_inferred__1/i__carry__1_n_3 ;
  wire \leftPulseReg1_inferred__1/i__carry__2_n_1 ;
  wire \leftPulseReg1_inferred__1/i__carry__2_n_2 ;
  wire \leftPulseReg1_inferred__1/i__carry__2_n_3 ;
  wire \leftPulseReg1_inferred__1/i__carry_n_0 ;
  wire \leftPulseReg1_inferred__1/i__carry_n_1 ;
  wire \leftPulseReg1_inferred__1/i__carry_n_2 ;
  wire \leftPulseReg1_inferred__1/i__carry_n_3 ;
  wire leftPulseReg_i_2_n_0;
  wire move_left;
  wire move_right;
  wire [31:0]p_0_in;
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
  wire [31:1]repeatPollCount__0;
  wire \repeatPollCount_reg[12]_i_2_n_0 ;
  wire \repeatPollCount_reg[12]_i_2_n_1 ;
  wire \repeatPollCount_reg[12]_i_2_n_2 ;
  wire \repeatPollCount_reg[12]_i_2_n_3 ;
  wire \repeatPollCount_reg[16]_i_2_n_0 ;
  wire \repeatPollCount_reg[16]_i_2_n_1 ;
  wire \repeatPollCount_reg[16]_i_2_n_2 ;
  wire \repeatPollCount_reg[16]_i_2_n_3 ;
  wire \repeatPollCount_reg[20]_i_2_n_0 ;
  wire \repeatPollCount_reg[20]_i_2_n_1 ;
  wire \repeatPollCount_reg[20]_i_2_n_2 ;
  wire \repeatPollCount_reg[20]_i_2_n_3 ;
  wire \repeatPollCount_reg[24]_i_2_n_0 ;
  wire \repeatPollCount_reg[24]_i_2_n_1 ;
  wire \repeatPollCount_reg[24]_i_2_n_2 ;
  wire \repeatPollCount_reg[24]_i_2_n_3 ;
  wire \repeatPollCount_reg[28]_i_2_n_0 ;
  wire \repeatPollCount_reg[28]_i_2_n_1 ;
  wire \repeatPollCount_reg[28]_i_2_n_2 ;
  wire \repeatPollCount_reg[28]_i_2_n_3 ;
  wire \repeatPollCount_reg[31]_i_2_n_2 ;
  wire \repeatPollCount_reg[31]_i_2_n_3 ;
  wire \repeatPollCount_reg[4]_i_2_n_0 ;
  wire \repeatPollCount_reg[4]_i_2_n_1 ;
  wire \repeatPollCount_reg[4]_i_2_n_2 ;
  wire \repeatPollCount_reg[4]_i_2_n_3 ;
  wire \repeatPollCount_reg[8]_i_2_n_0 ;
  wire \repeatPollCount_reg[8]_i_2_n_1 ;
  wire \repeatPollCount_reg[8]_i_2_n_2 ;
  wire \repeatPollCount_reg[8]_i_2_n_3 ;
  wire \repeatPollCount_reg_n_0_[0] ;
  wire \repeatPollCount_reg_n_0_[10] ;
  wire \repeatPollCount_reg_n_0_[11] ;
  wire \repeatPollCount_reg_n_0_[12] ;
  wire \repeatPollCount_reg_n_0_[13] ;
  wire \repeatPollCount_reg_n_0_[14] ;
  wire \repeatPollCount_reg_n_0_[15] ;
  wire \repeatPollCount_reg_n_0_[16] ;
  wire \repeatPollCount_reg_n_0_[17] ;
  wire \repeatPollCount_reg_n_0_[18] ;
  wire \repeatPollCount_reg_n_0_[19] ;
  wire \repeatPollCount_reg_n_0_[1] ;
  wire \repeatPollCount_reg_n_0_[20] ;
  wire \repeatPollCount_reg_n_0_[21] ;
  wire \repeatPollCount_reg_n_0_[22] ;
  wire \repeatPollCount_reg_n_0_[23] ;
  wire \repeatPollCount_reg_n_0_[24] ;
  wire \repeatPollCount_reg_n_0_[25] ;
  wire \repeatPollCount_reg_n_0_[26] ;
  wire \repeatPollCount_reg_n_0_[27] ;
  wire \repeatPollCount_reg_n_0_[28] ;
  wire \repeatPollCount_reg_n_0_[29] ;
  wire \repeatPollCount_reg_n_0_[2] ;
  wire \repeatPollCount_reg_n_0_[30] ;
  wire \repeatPollCount_reg_n_0_[31] ;
  wire \repeatPollCount_reg_n_0_[3] ;
  wire \repeatPollCount_reg_n_0_[4] ;
  wire \repeatPollCount_reg_n_0_[5] ;
  wire \repeatPollCount_reg_n_0_[6] ;
  wire \repeatPollCount_reg_n_0_[7] ;
  wire \repeatPollCount_reg_n_0_[8] ;
  wire \repeatPollCount_reg_n_0_[9] ;
  wire rightPulseReg;
  wire rst;
  wire [17:0]spiRxFrame;
  wire spiStart;
  wire spiStart_reg_n_0;
  wire spi_inst_n_4;
  wire spi_inst_n_5;
  wire spi_inst_n_6;
  wire spi_inst_n_7;
  wire [1:0]stateReg;
  wire stateReg1__15;
  wire stateReg1_carry__0_n_0;
  wire stateReg1_carry__0_n_1;
  wire stateReg1_carry__0_n_2;
  wire stateReg1_carry__0_n_3;
  wire stateReg1_carry__1_n_0;
  wire stateReg1_carry__1_n_1;
  wire stateReg1_carry__1_n_2;
  wire stateReg1_carry__1_n_3;
  wire stateReg1_carry__2_n_1;
  wire stateReg1_carry__2_n_2;
  wire stateReg1_carry__2_n_3;
  wire stateReg1_carry_i_1__0_n_0;
  wire stateReg1_carry_i_1__1_n_0;
  wire stateReg1_carry_i_1__2_n_0;
  wire stateReg1_carry_i_1_n_0;
  wire stateReg1_carry_i_2__0_n_0;
  wire stateReg1_carry_i_2__1_n_0;
  wire stateReg1_carry_i_2__2_n_0;
  wire stateReg1_carry_i_2_n_0;
  wire stateReg1_carry_i_3__0_n_0;
  wire stateReg1_carry_i_3__1_n_0;
  wire stateReg1_carry_i_3__2_n_0;
  wire stateReg1_carry_i_3_n_0;
  wire stateReg1_carry_i_4__0_n_0;
  wire stateReg1_carry_i_4__1_n_0;
  wire stateReg1_carry_i_4__2_n_0;
  wire stateReg1_carry_i_4_n_0;
  wire stateReg1_carry_i_5__0_n_0;
  wire stateReg1_carry_i_5__1_n_0;
  wire stateReg1_carry_i_5_n_0;
  wire stateReg1_carry_i_6__0_n_0;
  wire stateReg1_carry_i_6__1_n_0;
  wire stateReg1_carry_i_6_n_0;
  wire stateReg1_carry_i_7__0_n_0;
  wire stateReg1_carry_i_7_n_0;
  wire stateReg1_carry_i_8_n_0;
  wire stateReg1_carry_n_0;
  wire stateReg1_carry_n_1;
  wire stateReg1_carry_n_2;
  wire stateReg1_carry_n_3;
  wire [0:0]xValueReg;
  wire [3:0]\NLW_leftPulseReg1_inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_leftPulseReg1_inferred__1/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_leftPulseReg1_inferred__1/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_leftPulseReg1_inferred__1/i__carry__2_O_UNCONNECTED ;
  wire [3:3]\NLW_pollCount_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_repeatPollCount_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_repeatPollCount_reg[31]_i_2_O_UNCONNECTED ;
  wire [3:0]NLW_stateReg1_carry_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_stateReg1_carry__2_O_UNCONNECTED;

  (* FSM_ENCODED_STATES = "starttransfer:01,waitbusyhigh:10,waitdone:11,waitpoll:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(spi_inst_n_4),
        .Q(stateReg[0]),
        .R(rst));
  (* FSM_ENCODED_STATES = "starttransfer:01,waitbusyhigh:10,waitdone:11,waitpoll:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_stateReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(spi_inst_n_5),
        .Q(stateReg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \buttonReg_reg[0] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[16]),
        .Q(Q[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \buttonReg_reg[1] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[17]),
        .Q(Q[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \heldDirectionReg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(spi_inst_n_7),
        .Q(\heldDirectionReg_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \heldDirectionReg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(spi_inst_n_6),
        .Q(\heldDirectionReg_reg_n_0_[1] ),
        .R(rst));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_1
       (.I0(\repeatPollCount_reg_n_0_[15] ),
        .I1(\repeatPollCount_reg_n_0_[14] ),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_2
       (.I0(\repeatPollCount_reg_n_0_[13] ),
        .I1(\repeatPollCount_reg_n_0_[12] ),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_3
       (.I0(\repeatPollCount_reg_n_0_[11] ),
        .I1(\repeatPollCount_reg_n_0_[10] ),
        .O(i__carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_4
       (.I0(\repeatPollCount_reg_n_0_[9] ),
        .I1(\repeatPollCount_reg_n_0_[8] ),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_5
       (.I0(\repeatPollCount_reg_n_0_[14] ),
        .I1(\repeatPollCount_reg_n_0_[15] ),
        .O(i__carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_6
       (.I0(\repeatPollCount_reg_n_0_[12] ),
        .I1(\repeatPollCount_reg_n_0_[13] ),
        .O(i__carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_7
       (.I0(\repeatPollCount_reg_n_0_[10] ),
        .I1(\repeatPollCount_reg_n_0_[11] ),
        .O(i__carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_8
       (.I0(\repeatPollCount_reg_n_0_[8] ),
        .I1(\repeatPollCount_reg_n_0_[9] ),
        .O(i__carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_1
       (.I0(\repeatPollCount_reg_n_0_[23] ),
        .I1(\repeatPollCount_reg_n_0_[22] ),
        .O(i__carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_2
       (.I0(\repeatPollCount_reg_n_0_[21] ),
        .I1(\repeatPollCount_reg_n_0_[20] ),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_3
       (.I0(\repeatPollCount_reg_n_0_[19] ),
        .I1(\repeatPollCount_reg_n_0_[18] ),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_4
       (.I0(\repeatPollCount_reg_n_0_[17] ),
        .I1(\repeatPollCount_reg_n_0_[16] ),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_5
       (.I0(\repeatPollCount_reg_n_0_[22] ),
        .I1(\repeatPollCount_reg_n_0_[23] ),
        .O(i__carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_6
       (.I0(\repeatPollCount_reg_n_0_[20] ),
        .I1(\repeatPollCount_reg_n_0_[21] ),
        .O(i__carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_7
       (.I0(\repeatPollCount_reg_n_0_[18] ),
        .I1(\repeatPollCount_reg_n_0_[19] ),
        .O(i__carry__1_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_8
       (.I0(\repeatPollCount_reg_n_0_[16] ),
        .I1(\repeatPollCount_reg_n_0_[17] ),
        .O(i__carry__1_i_8_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__2_i_1
       (.I0(\repeatPollCount_reg_n_0_[30] ),
        .I1(\repeatPollCount_reg_n_0_[31] ),
        .O(i__carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__2_i_2
       (.I0(\repeatPollCount_reg_n_0_[29] ),
        .I1(\repeatPollCount_reg_n_0_[28] ),
        .O(i__carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__2_i_3
       (.I0(\repeatPollCount_reg_n_0_[27] ),
        .I1(\repeatPollCount_reg_n_0_[26] ),
        .O(i__carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__2_i_4
       (.I0(\repeatPollCount_reg_n_0_[25] ),
        .I1(\repeatPollCount_reg_n_0_[24] ),
        .O(i__carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_5
       (.I0(\repeatPollCount_reg_n_0_[30] ),
        .I1(\repeatPollCount_reg_n_0_[31] ),
        .O(i__carry__2_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_6
       (.I0(\repeatPollCount_reg_n_0_[28] ),
        .I1(\repeatPollCount_reg_n_0_[29] ),
        .O(i__carry__2_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_7
       (.I0(\repeatPollCount_reg_n_0_[26] ),
        .I1(\repeatPollCount_reg_n_0_[27] ),
        .O(i__carry__2_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_8
       (.I0(\repeatPollCount_reg_n_0_[24] ),
        .I1(\repeatPollCount_reg_n_0_[25] ),
        .O(i__carry__2_i_8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_1
       (.I0(\repeatPollCount_reg_n_0_[7] ),
        .I1(\repeatPollCount_reg_n_0_[6] ),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_2
       (.I0(\repeatPollCount_reg_n_0_[5] ),
        .I1(\repeatPollCount_reg_n_0_[4] ),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_3
       (.I0(\repeatPollCount_reg_n_0_[1] ),
        .I1(\repeatPollCount_reg_n_0_[0] ),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4
       (.I0(\repeatPollCount_reg_n_0_[6] ),
        .I1(\repeatPollCount_reg_n_0_[7] ),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5
       (.I0(\repeatPollCount_reg_n_0_[5] ),
        .I1(\repeatPollCount_reg_n_0_[4] ),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_6
       (.I0(\repeatPollCount_reg_n_0_[2] ),
        .I1(\repeatPollCount_reg_n_0_[3] ),
        .O(i__carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_7
       (.I0(\repeatPollCount_reg_n_0_[0] ),
        .I1(\repeatPollCount_reg_n_0_[1] ),
        .O(i__carry_i_7_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \leftPulseReg1_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\leftPulseReg1_inferred__1/i__carry_n_0 ,\leftPulseReg1_inferred__1/i__carry_n_1 ,\leftPulseReg1_inferred__1/i__carry_n_2 ,\leftPulseReg1_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,\repeatPollCount_reg_n_0_[3] ,i__carry_i_3_n_0}),
        .O(\NLW_leftPulseReg1_inferred__1/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_4_n_0,i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \leftPulseReg1_inferred__1/i__carry__0 
       (.CI(\leftPulseReg1_inferred__1/i__carry_n_0 ),
        .CO({\leftPulseReg1_inferred__1/i__carry__0_n_0 ,\leftPulseReg1_inferred__1/i__carry__0_n_1 ,\leftPulseReg1_inferred__1/i__carry__0_n_2 ,\leftPulseReg1_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_leftPulseReg1_inferred__1/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \leftPulseReg1_inferred__1/i__carry__1 
       (.CI(\leftPulseReg1_inferred__1/i__carry__0_n_0 ),
        .CO({\leftPulseReg1_inferred__1/i__carry__1_n_0 ,\leftPulseReg1_inferred__1/i__carry__1_n_1 ,\leftPulseReg1_inferred__1/i__carry__1_n_2 ,\leftPulseReg1_inferred__1/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}),
        .O(\NLW_leftPulseReg1_inferred__1/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \leftPulseReg1_inferred__1/i__carry__2 
       (.CI(\leftPulseReg1_inferred__1/i__carry__1_n_0 ),
        .CO({leftPulseReg15_in,\leftPulseReg1_inferred__1/i__carry__2_n_1 ,\leftPulseReg1_inferred__1/i__carry__2_n_2 ,\leftPulseReg1_inferred__1/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}),
        .O(\NLW_leftPulseReg1_inferred__1/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__2_i_5_n_0,i__carry__2_i_6_n_0,i__carry__2_i_7_n_0,i__carry__2_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFFFFFDF)) 
    leftPulseReg_i_2
       (.I0(leftPulseReg15_in),
        .I1(\repeatPollCount_reg_n_0_[3] ),
        .I2(\repeatPollCount_reg_n_0_[2] ),
        .I3(\repeatPollCount_reg_n_0_[1] ),
        .I4(\repeatPollCount_reg_n_0_[0] ),
        .O(leftPulseReg_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    leftPulseReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(leftPulseReg),
        .Q(move_left),
        .R(rst));
  LUT2 #(
    .INIT(4'h1)) 
    \pollCount[0]_i_1 
       (.I0(stateReg[1]),
        .I1(stateReg[0]),
        .O(pollCount));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[0]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[3]),
        .O(\pollCount[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[0]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[2]),
        .O(\pollCount[0]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[0]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[1]),
        .O(\pollCount[0]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h4)) 
    \pollCount[0]_i_6 
       (.I0(pollCount_reg[0]),
        .I1(stateReg1__15),
        .O(\pollCount[0]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[15]),
        .O(\pollCount[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[14]),
        .O(\pollCount[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[13]),
        .O(\pollCount[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[12]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[12]),
        .O(\pollCount[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[19]),
        .O(\pollCount[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[18]),
        .O(\pollCount[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[17]),
        .O(\pollCount[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[16]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[16]),
        .O(\pollCount[16]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[23]),
        .O(\pollCount[20]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[22]),
        .O(\pollCount[20]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[21]),
        .O(\pollCount[20]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[20]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[20]),
        .O(\pollCount[20]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[27]),
        .O(\pollCount[24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[26]),
        .O(\pollCount[24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[25]),
        .O(\pollCount[24]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[24]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[24]),
        .O(\pollCount[24]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[31]),
        .O(\pollCount[28]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[30]),
        .O(\pollCount[28]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[29]),
        .O(\pollCount[28]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[28]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[28]),
        .O(\pollCount[28]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[7]),
        .O(\pollCount[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[6]),
        .O(\pollCount[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[5]),
        .O(\pollCount[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[4]_i_5 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[4]),
        .O(\pollCount[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_2 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[11]),
        .O(\pollCount[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_3 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[10]),
        .O(\pollCount[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_4 
       (.I0(stateReg1__15),
        .I1(pollCount_reg[9]),
        .O(\pollCount[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pollCount[8]_i_5 
       (.I0(stateReg1__15),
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
        .DI({1'b0,1'b0,1'b0,stateReg1__15}),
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
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[0] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[0]),
        .Q(\repeatPollCount_reg_n_0_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[10] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[10]),
        .Q(\repeatPollCount_reg_n_0_[10] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[11] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[11]),
        .Q(\repeatPollCount_reg_n_0_[11] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[12] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[12]),
        .Q(\repeatPollCount_reg_n_0_[12] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[12]_i_2 
       (.CI(\repeatPollCount_reg[8]_i_2_n_0 ),
        .CO({\repeatPollCount_reg[12]_i_2_n_0 ,\repeatPollCount_reg[12]_i_2_n_1 ,\repeatPollCount_reg[12]_i_2_n_2 ,\repeatPollCount_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[12:9]),
        .S({\repeatPollCount_reg_n_0_[12] ,\repeatPollCount_reg_n_0_[11] ,\repeatPollCount_reg_n_0_[10] ,\repeatPollCount_reg_n_0_[9] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[13] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[13]),
        .Q(\repeatPollCount_reg_n_0_[13] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[14] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[14]),
        .Q(\repeatPollCount_reg_n_0_[14] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[15] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[15]),
        .Q(\repeatPollCount_reg_n_0_[15] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[16] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[16]),
        .Q(\repeatPollCount_reg_n_0_[16] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[16]_i_2 
       (.CI(\repeatPollCount_reg[12]_i_2_n_0 ),
        .CO({\repeatPollCount_reg[16]_i_2_n_0 ,\repeatPollCount_reg[16]_i_2_n_1 ,\repeatPollCount_reg[16]_i_2_n_2 ,\repeatPollCount_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[16:13]),
        .S({\repeatPollCount_reg_n_0_[16] ,\repeatPollCount_reg_n_0_[15] ,\repeatPollCount_reg_n_0_[14] ,\repeatPollCount_reg_n_0_[13] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[17] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[17]),
        .Q(\repeatPollCount_reg_n_0_[17] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[18] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[18]),
        .Q(\repeatPollCount_reg_n_0_[18] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[19] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[19]),
        .Q(\repeatPollCount_reg_n_0_[19] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[1] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[1]),
        .Q(\repeatPollCount_reg_n_0_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[20] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[20]),
        .Q(\repeatPollCount_reg_n_0_[20] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[20]_i_2 
       (.CI(\repeatPollCount_reg[16]_i_2_n_0 ),
        .CO({\repeatPollCount_reg[20]_i_2_n_0 ,\repeatPollCount_reg[20]_i_2_n_1 ,\repeatPollCount_reg[20]_i_2_n_2 ,\repeatPollCount_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[20:17]),
        .S({\repeatPollCount_reg_n_0_[20] ,\repeatPollCount_reg_n_0_[19] ,\repeatPollCount_reg_n_0_[18] ,\repeatPollCount_reg_n_0_[17] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[21] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[21]),
        .Q(\repeatPollCount_reg_n_0_[21] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[22] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[22]),
        .Q(\repeatPollCount_reg_n_0_[22] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[23] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[23]),
        .Q(\repeatPollCount_reg_n_0_[23] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[24] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[24]),
        .Q(\repeatPollCount_reg_n_0_[24] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[24]_i_2 
       (.CI(\repeatPollCount_reg[20]_i_2_n_0 ),
        .CO({\repeatPollCount_reg[24]_i_2_n_0 ,\repeatPollCount_reg[24]_i_2_n_1 ,\repeatPollCount_reg[24]_i_2_n_2 ,\repeatPollCount_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[24:21]),
        .S({\repeatPollCount_reg_n_0_[24] ,\repeatPollCount_reg_n_0_[23] ,\repeatPollCount_reg_n_0_[22] ,\repeatPollCount_reg_n_0_[21] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[25] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[25]),
        .Q(\repeatPollCount_reg_n_0_[25] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[26] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[26]),
        .Q(\repeatPollCount_reg_n_0_[26] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[27] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[27]),
        .Q(\repeatPollCount_reg_n_0_[27] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[28] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[28]),
        .Q(\repeatPollCount_reg_n_0_[28] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[28]_i_2 
       (.CI(\repeatPollCount_reg[24]_i_2_n_0 ),
        .CO({\repeatPollCount_reg[28]_i_2_n_0 ,\repeatPollCount_reg[28]_i_2_n_1 ,\repeatPollCount_reg[28]_i_2_n_2 ,\repeatPollCount_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[28:25]),
        .S({\repeatPollCount_reg_n_0_[28] ,\repeatPollCount_reg_n_0_[27] ,\repeatPollCount_reg_n_0_[26] ,\repeatPollCount_reg_n_0_[25] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[29] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[29]),
        .Q(\repeatPollCount_reg_n_0_[29] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[2] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[2]),
        .Q(\repeatPollCount_reg_n_0_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[30] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[30]),
        .Q(\repeatPollCount_reg_n_0_[30] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[31] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[31]),
        .Q(\repeatPollCount_reg_n_0_[31] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[31]_i_2 
       (.CI(\repeatPollCount_reg[28]_i_2_n_0 ),
        .CO({\NLW_repeatPollCount_reg[31]_i_2_CO_UNCONNECTED [3:2],\repeatPollCount_reg[31]_i_2_n_2 ,\repeatPollCount_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_repeatPollCount_reg[31]_i_2_O_UNCONNECTED [3],repeatPollCount__0[31:29]}),
        .S({1'b0,\repeatPollCount_reg_n_0_[31] ,\repeatPollCount_reg_n_0_[30] ,\repeatPollCount_reg_n_0_[29] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[3] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[3]),
        .Q(\repeatPollCount_reg_n_0_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[4] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[4]),
        .Q(\repeatPollCount_reg_n_0_[4] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\repeatPollCount_reg[4]_i_2_n_0 ,\repeatPollCount_reg[4]_i_2_n_1 ,\repeatPollCount_reg[4]_i_2_n_2 ,\repeatPollCount_reg[4]_i_2_n_3 }),
        .CYINIT(\repeatPollCount_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[4:1]),
        .S({\repeatPollCount_reg_n_0_[4] ,\repeatPollCount_reg_n_0_[3] ,\repeatPollCount_reg_n_0_[2] ,\repeatPollCount_reg_n_0_[1] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[5] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[5]),
        .Q(\repeatPollCount_reg_n_0_[5] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[6] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[6]),
        .Q(\repeatPollCount_reg_n_0_[6] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[7] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[7]),
        .Q(\repeatPollCount_reg_n_0_[7] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[8] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[8]),
        .Q(\repeatPollCount_reg_n_0_[8] ),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \repeatPollCount_reg[8]_i_2 
       (.CI(\repeatPollCount_reg[4]_i_2_n_0 ),
        .CO({\repeatPollCount_reg[8]_i_2_n_0 ,\repeatPollCount_reg[8]_i_2_n_1 ,\repeatPollCount_reg[8]_i_2_n_2 ,\repeatPollCount_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(repeatPollCount__0[8:5]),
        .S({\repeatPollCount_reg_n_0_[8] ,\repeatPollCount_reg_n_0_[7] ,\repeatPollCount_reg_n_0_[6] ,\repeatPollCount_reg_n_0_[5] }));
  FDRE #(
    .INIT(1'b0)) 
    \repeatPollCount_reg[9] 
       (.C(clk),
        .CE(xValueReg),
        .D(p_0_in[9]),
        .Q(\repeatPollCount_reg_n_0_[9] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    rightPulseReg_reg
       (.C(clk),
        .CE(1'b1),
        .D(rightPulseReg),
        .Q(move_right),
        .R(rst));
  LUT2 #(
    .INIT(4'h2)) 
    spiStart_i_1
       (.I0(stateReg[0]),
        .I1(stateReg[1]),
        .O(spiStart));
  FDRE #(
    .INIT(1'b0)) 
    spiStart_reg
       (.C(clk),
        .CE(1'b1),
        .D(spiStart),
        .Q(spiStart_reg_n_0),
        .R(rst));
  tetris_game_tetris_jstk2_0_0_spi_master spi_inst
       (.CO(stateReg1__15),
        .D(p_0_in),
        .E(xValueReg),
        .\FSM_sequential_stateReg_reg[1] (spi_inst_n_4),
        .\FSM_sequential_stateReg_reg[1]_0 (spi_inst_n_6),
        .\FSM_sequential_stateReg_reg[1]_1 (spi_inst_n_7),
        .Q(\repeatPollCount_reg_n_0_[0] ),
        .assert_data_reg_0(assert_data_reg),
        .busy_reg_0(spi_inst_n_5),
        .clk(clk),
        .\count_reg[0]_0 (spiStart_reg_n_0),
        .\heldDirectionReg_reg[0] (\heldDirectionReg_reg_n_0_[0] ),
        .\heldDirectionReg_reg[1] (\heldDirectionReg_reg_n_0_[1] ),
        .jstk_cs(jstk_cs),
        .jstk_miso(jstk_miso),
        .jstk_mosi(jstk_mosi),
        .jstk_mosi_0(jstk_mosi_0),
        .jstk_sclk(jstk_sclk),
        .leftPulseReg(leftPulseReg),
        .leftPulseReg_reg(leftPulseReg_i_2_n_0),
        .repeatPollCount__0(repeatPollCount__0),
        .rightPulseReg(rightPulseReg),
        .rst(rst),
        .\rx_data_reg[17]_0 (spiRxFrame),
        .stateReg(stateReg));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry
       (.CI(1'b0),
        .CO({stateReg1_carry_n_0,stateReg1_carry_n_1,stateReg1_carry_n_2,stateReg1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({stateReg1_carry_i_1_n_0,stateReg1_carry_i_2_n_0,stateReg1_carry_i_3_n_0,stateReg1_carry_i_4_n_0}),
        .O(NLW_stateReg1_carry_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry_i_5_n_0,stateReg1_carry_i_6_n_0,stateReg1_carry_i_7_n_0,stateReg1_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__0
       (.CI(stateReg1_carry_n_0),
        .CO({stateReg1_carry__0_n_0,stateReg1_carry__0_n_1,stateReg1_carry__0_n_2,stateReg1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({stateReg1_carry_i_1__0_n_0,1'b0,stateReg1_carry_i_2__0_n_0,stateReg1_carry_i_3__0_n_0}),
        .O(NLW_stateReg1_carry__0_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry_i_4__0_n_0,stateReg1_carry_i_5__0_n_0,stateReg1_carry_i_6__0_n_0,stateReg1_carry_i_7__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__1
       (.CI(stateReg1_carry__0_n_0),
        .CO({stateReg1_carry__1_n_0,stateReg1_carry__1_n_1,stateReg1_carry__1_n_2,stateReg1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,stateReg1_carry_i_1__1_n_0,stateReg1_carry_i_2__1_n_0}),
        .O(NLW_stateReg1_carry__1_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry_i_3__1_n_0,stateReg1_carry_i_4__1_n_0,stateReg1_carry_i_5__1_n_0,stateReg1_carry_i_6__1_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 stateReg1_carry__2
       (.CI(stateReg1_carry__1_n_0),
        .CO({stateReg1__15,stateReg1_carry__2_n_1,stateReg1_carry__2_n_2,stateReg1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({pollCount_reg[31],1'b0,1'b0,1'b0}),
        .O(NLW_stateReg1_carry__2_O_UNCONNECTED[3:0]),
        .S({stateReg1_carry_i_1__2_n_0,stateReg1_carry_i_2__2_n_0,stateReg1_carry_i_3__2_n_0,stateReg1_carry_i_4__2_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_1
       (.I0(pollCount_reg[6]),
        .I1(pollCount_reg[7]),
        .O(stateReg1_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry_i_1__0
       (.I0(pollCount_reg[15]),
        .O(stateReg1_carry_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry_i_1__1
       (.I0(pollCount_reg[19]),
        .O(stateReg1_carry_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_1__2
       (.I0(pollCount_reg[30]),
        .I1(pollCount_reg[31]),
        .O(stateReg1_carry_i_1__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry_i_2
       (.I0(pollCount_reg[5]),
        .O(stateReg1_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    stateReg1_carry_i_2__0
       (.I0(pollCount_reg[11]),
        .O(stateReg1_carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_2__1
       (.I0(pollCount_reg[16]),
        .I1(pollCount_reg[17]),
        .O(stateReg1_carry_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_2__2
       (.I0(pollCount_reg[28]),
        .I1(pollCount_reg[29]),
        .O(stateReg1_carry_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_3
       (.I0(pollCount_reg[2]),
        .I1(pollCount_reg[3]),
        .O(stateReg1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_3__0
       (.I0(pollCount_reg[8]),
        .I1(pollCount_reg[9]),
        .O(stateReg1_carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_3__1
       (.I0(pollCount_reg[22]),
        .I1(pollCount_reg[23]),
        .O(stateReg1_carry_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_3__2
       (.I0(pollCount_reg[26]),
        .I1(pollCount_reg[27]),
        .O(stateReg1_carry_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    stateReg1_carry_i_4
       (.I0(pollCount_reg[1]),
        .I1(pollCount_reg[0]),
        .O(stateReg1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_4__0
       (.I0(pollCount_reg[15]),
        .I1(pollCount_reg[14]),
        .O(stateReg1_carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_4__1
       (.I0(pollCount_reg[20]),
        .I1(pollCount_reg[21]),
        .O(stateReg1_carry_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_4__2
       (.I0(pollCount_reg[24]),
        .I1(pollCount_reg[25]),
        .O(stateReg1_carry_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_5
       (.I0(pollCount_reg[6]),
        .I1(pollCount_reg[7]),
        .O(stateReg1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    stateReg1_carry_i_5__0
       (.I0(pollCount_reg[12]),
        .I1(pollCount_reg[13]),
        .O(stateReg1_carry_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_5__1
       (.I0(pollCount_reg[19]),
        .I1(pollCount_reg[18]),
        .O(stateReg1_carry_i_5__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_6
       (.I0(pollCount_reg[5]),
        .I1(pollCount_reg[4]),
        .O(stateReg1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_6__0
       (.I0(pollCount_reg[11]),
        .I1(pollCount_reg[10]),
        .O(stateReg1_carry_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_6__1
       (.I0(pollCount_reg[16]),
        .I1(pollCount_reg[17]),
        .O(stateReg1_carry_i_6__1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_7
       (.I0(pollCount_reg[2]),
        .I1(pollCount_reg[3]),
        .O(stateReg1_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    stateReg1_carry_i_7__0
       (.I0(pollCount_reg[8]),
        .I1(pollCount_reg[9]),
        .O(stateReg1_carry_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    stateReg1_carry_i_8
       (.I0(pollCount_reg[0]),
        .I1(pollCount_reg[1]),
        .O(stateReg1_carry_i_8_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[0] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[8]),
        .Q(raw_x[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[1] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[9]),
        .Q(raw_x[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[2] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[10]),
        .Q(raw_x[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[3] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[11]),
        .Q(raw_x[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[4] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[12]),
        .Q(raw_x[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[5] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[13]),
        .Q(raw_x[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \xValueReg_reg[6] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[14]),
        .Q(raw_x[6]),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \xValueReg_reg[7] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[15]),
        .Q(raw_x[7]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[0] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[0]),
        .Q(raw_y[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[1] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[1]),
        .Q(raw_y[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[2] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[2]),
        .Q(raw_y[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[3] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[3]),
        .Q(raw_y[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[4] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[4]),
        .Q(raw_y[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[5] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[5]),
        .Q(raw_y[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \yValueReg_reg[6] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[6]),
        .Q(raw_y[6]),
        .R(rst));
  FDSE #(
    .INIT(1'b1)) 
    \yValueReg_reg[7] 
       (.C(clk),
        .CE(xValueReg),
        .D(spiRxFrame[7]),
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
