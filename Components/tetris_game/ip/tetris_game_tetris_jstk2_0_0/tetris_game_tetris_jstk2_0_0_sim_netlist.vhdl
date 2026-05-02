-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Fri May  1 19:53:08 2026
-- Host        : Nexus running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/abill/Desktop/Code
--               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_jstk2_0_0/tetris_game_tetris_jstk2_0_0_sim_netlist.vhdl}
-- Design      : tetris_game_tetris_jstk2_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_jstk2_0_0_tetris_jstk2 is
  port (
    move_left : out STD_LOGIC;
    move_right : out STD_LOGIC;
    center_btn : out STD_LOGIC;
    trigger_btn : out STD_LOGIC;
    raw_x : out STD_LOGIC_VECTOR ( 7 downto 0 );
    raw_y : out STD_LOGIC_VECTOR ( 7 downto 0 );
    jstk_cs : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    rst : in STD_LOGIC;
    clk : in STD_LOGIC;
    jstk_miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_jstk2_0_0_tetris_jstk2 : entity is "tetris_jstk2";
end tetris_game_tetris_jstk2_0_0_tetris_jstk2;

architecture STRUCTURE of tetris_game_tetris_jstk2_0_0_tetris_jstk2 is
  signal \FSM_sequential_stateReg[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[1]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_10_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_11_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_12_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_13_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_15_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_16_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_17_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_18_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_20_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_21_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_22_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_23_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_24_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_25_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_26_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_27_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_28_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_29_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_30_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_31_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[3]_i_8_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_14_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_14_n_1\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_14_n_2\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_14_n_3\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_19_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_19_n_1\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_19_n_2\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_19_n_3\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_4_n_1\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_4_n_2\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_4_n_3\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_9_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_9_n_1\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_9_n_2\ : STD_LOGIC;
  signal \FSM_sequential_stateReg_reg[3]_i_9_n_3\ : STD_LOGIC;
  signal \bitIndexReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \bitIndexReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \bitIndexReg[2]_i_1_n_0\ : STD_LOGIC;
  signal \bitIndexReg[2]_i_2_n_0\ : STD_LOGIC;
  signal \bitIndexReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \bitIndexReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \bitIndexReg_reg_n_0_[2]\ : STD_LOGIC;
  signal \byteIndexReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \byteIndexReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \byteIndexReg[2]_i_1_n_0\ : STD_LOGIC;
  signal \byteIndexReg[2]_i_2_n_0\ : STD_LOGIC;
  signal \byteIndexReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \byteIndexReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \byteIndexReg_reg_n_0_[2]\ : STD_LOGIC;
  signal csReg_i_1_n_0 : STD_LOGIC;
  signal csReg_i_2_n_0 : STD_LOGIC;
  signal csReg_i_3_n_0 : STD_LOGIC;
  signal \heldDirectionReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \heldDirectionReg[0]_i_2_n_0\ : STD_LOGIC;
  signal \heldDirectionReg[0]_i_3_n_0\ : STD_LOGIC;
  signal \heldDirectionReg[0]_i_4_n_0\ : STD_LOGIC;
  signal \heldDirectionReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \heldDirectionReg[1]_i_2_n_0\ : STD_LOGIC;
  signal \heldDirectionReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \heldDirectionReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \i__carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_7__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal \^jstk_cs\ : STD_LOGIC;
  signal \^jstk_mosi\ : STD_LOGIC;
  signal \^jstk_sclk\ : STD_LOGIC;
  signal leftPulseReg : STD_LOGIC;
  signal leftPulseReg_i_10_n_0 : STD_LOGIC;
  signal leftPulseReg_i_11_n_0 : STD_LOGIC;
  signal leftPulseReg_i_12_n_0 : STD_LOGIC;
  signal leftPulseReg_i_13_n_0 : STD_LOGIC;
  signal leftPulseReg_i_14_n_0 : STD_LOGIC;
  signal leftPulseReg_i_15_n_0 : STD_LOGIC;
  signal leftPulseReg_i_16_n_0 : STD_LOGIC;
  signal leftPulseReg_i_17_n_0 : STD_LOGIC;
  signal leftPulseReg_i_18_n_0 : STD_LOGIC;
  signal leftPulseReg_i_19_n_0 : STD_LOGIC;
  signal leftPulseReg_i_20_n_0 : STD_LOGIC;
  signal leftPulseReg_i_21_n_0 : STD_LOGIC;
  signal leftPulseReg_i_22_n_0 : STD_LOGIC;
  signal leftPulseReg_i_23_n_0 : STD_LOGIC;
  signal leftPulseReg_i_24_n_0 : STD_LOGIC;
  signal leftPulseReg_i_25_n_0 : STD_LOGIC;
  signal leftPulseReg_i_2_n_0 : STD_LOGIC;
  signal leftPulseReg_i_3_n_0 : STD_LOGIC;
  signal leftPulseReg_i_4_n_0 : STD_LOGIC;
  signal leftPulseReg_i_5_n_0 : STD_LOGIC;
  signal leftPulseReg_i_6_n_0 : STD_LOGIC;
  signal leftPulseReg_i_7_n_0 : STD_LOGIC;
  signal leftPulseReg_i_8_n_0 : STD_LOGIC;
  signal leftPulseReg_i_9_n_0 : STD_LOGIC;
  signal mosiReg_i_1_n_0 : STD_LOGIC;
  signal mosiReg_i_2_n_0 : STD_LOGIC;
  signal mosiReg_i_3_n_0 : STD_LOGIC;
  signal mosiReg_i_4_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal pollCount : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \pollCount[0]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[0]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[0]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[0]_i_6_n_0\ : STD_LOGIC;
  signal \pollCount[12]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[12]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[12]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[12]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[16]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[16]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[16]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[16]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[20]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[20]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[20]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[20]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[24]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[24]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[24]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[24]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[28]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[28]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[28]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[28]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[4]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[4]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[4]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[4]_i_5_n_0\ : STD_LOGIC;
  signal \pollCount[8]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount[8]_i_3_n_0\ : STD_LOGIC;
  signal \pollCount[8]_i_4_n_0\ : STD_LOGIC;
  signal \pollCount[8]_i_5_n_0\ : STD_LOGIC;
  signal pollCount_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \pollCount_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \pollCount_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \pollCount_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal repeatWaitReg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \repeatWaitReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \repeatWaitReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \repeatWaitReg[2]_i_1_n_0\ : STD_LOGIC;
  signal \repeatWaitReg[3]_i_1_n_0\ : STD_LOGIC;
  signal \repeatWaitReg[4]_i_2_n_0\ : STD_LOGIC;
  signal \repeatWaitReg[4]_i_3_n_0\ : STD_LOGIC;
  signal rightPulseReg : STD_LOGIC;
  signal rightPulseReg_i_2_n_0 : STD_LOGIC;
  signal rightPulseReg_i_3_n_0 : STD_LOGIC;
  signal \rxBytesReg[0]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \rxBytesReg[0][7]_i_1_n_0\ : STD_LOGIC;
  signal \rxBytesReg[0][7]_i_2_n_0\ : STD_LOGIC;
  signal \rxBytesReg[1]_4\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rxBytesReg[2]_3\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rxBytesReg[3]_2\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rxBytesReg[4][7]_i_2_n_0\ : STD_LOGIC;
  signal \rxBytesReg[4]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rxBytesReg[5][7]_i_2_n_0\ : STD_LOGIC;
  signal \rxBytesReg[5]_5\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rxBytesReg[6][7]_i_3_n_0\ : STD_LOGIC;
  signal \rxBytesReg[6][7]_i_4_n_0\ : STD_LOGIC;
  signal \rxBytesReg[6][7]_i_5_n_0\ : STD_LOGIC;
  signal \rxBytesReg[6]_1\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rxBytesReg_reg_n_0_[0][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][1]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[0][7]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][1]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[1][7]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][1]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[2][7]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][1]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[3][7]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[4][7]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][1]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[5][7]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][0]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][1]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][2]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][3]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][4]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][5]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][6]\ : STD_LOGIC;
  signal \rxBytesReg_reg_n_0_[6][7]\ : STD_LOGIC;
  signal rxShiftReg : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \rxShiftReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[0]_i_2_n_0\ : STD_LOGIC;
  signal \rxShiftReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[2]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[3]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[3]_i_2_n_0\ : STD_LOGIC;
  signal \rxShiftReg[4]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[4]_i_2_n_0\ : STD_LOGIC;
  signal \rxShiftReg[5]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[5]_i_2_n_0\ : STD_LOGIC;
  signal \rxShiftReg[6]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[6]_i_2_n_0\ : STD_LOGIC;
  signal \rxShiftReg[7]_i_1_n_0\ : STD_LOGIC;
  signal \rxShiftReg[7]_i_3_n_0\ : STD_LOGIC;
  signal \rxShiftReg[7]_i_4_n_0\ : STD_LOGIC;
  signal \rxShiftReg[7]_i_5_n_0\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[2]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[3]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[4]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[5]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[6]\ : STD_LOGIC;
  signal \rxShiftReg_reg_n_0_[7]\ : STD_LOGIC;
  signal sclkReg_i_10_n_0 : STD_LOGIC;
  signal sclkReg_i_11_n_0 : STD_LOGIC;
  signal sclkReg_i_12_n_0 : STD_LOGIC;
  signal sclkReg_i_14_n_0 : STD_LOGIC;
  signal sclkReg_i_15_n_0 : STD_LOGIC;
  signal sclkReg_i_16_n_0 : STD_LOGIC;
  signal sclkReg_i_17_n_0 : STD_LOGIC;
  signal sclkReg_i_18_n_0 : STD_LOGIC;
  signal sclkReg_i_19_n_0 : STD_LOGIC;
  signal sclkReg_i_1_n_0 : STD_LOGIC;
  signal sclkReg_i_20_n_0 : STD_LOGIC;
  signal sclkReg_i_21_n_0 : STD_LOGIC;
  signal sclkReg_i_22_n_0 : STD_LOGIC;
  signal sclkReg_i_23_n_0 : STD_LOGIC;
  signal sclkReg_i_24_n_0 : STD_LOGIC;
  signal sclkReg_i_4_n_0 : STD_LOGIC;
  signal sclkReg_i_5_n_0 : STD_LOGIC;
  signal sclkReg_i_6_n_0 : STD_LOGIC;
  signal sclkReg_i_7_n_0 : STD_LOGIC;
  signal sclkReg_i_9_n_0 : STD_LOGIC;
  signal sclkReg_reg_i_13_n_0 : STD_LOGIC;
  signal sclkReg_reg_i_13_n_1 : STD_LOGIC;
  signal sclkReg_reg_i_13_n_2 : STD_LOGIC;
  signal sclkReg_reg_i_13_n_3 : STD_LOGIC;
  signal sclkReg_reg_i_2_n_0 : STD_LOGIC;
  signal sclkReg_reg_i_2_n_1 : STD_LOGIC;
  signal sclkReg_reg_i_2_n_2 : STD_LOGIC;
  signal sclkReg_reg_i_2_n_3 : STD_LOGIC;
  signal sclkReg_reg_i_3_n_0 : STD_LOGIC;
  signal sclkReg_reg_i_3_n_1 : STD_LOGIC;
  signal sclkReg_reg_i_3_n_2 : STD_LOGIC;
  signal sclkReg_reg_i_3_n_3 : STD_LOGIC;
  signal sclkReg_reg_i_8_n_0 : STD_LOGIC;
  signal sclkReg_reg_i_8_n_1 : STD_LOGIC;
  signal sclkReg_reg_i_8_n_2 : STD_LOGIC;
  signal sclkReg_reg_i_8_n_3 : STD_LOGIC;
  signal softDropPulseReg : STD_LOGIC;
  signal softDropPulseReg_i_2_n_0 : STD_LOGIC;
  signal stateReg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \stateReg1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_3\ : STD_LOGIC;
  signal stateReg1_carry_i_1_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_2_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_3_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_4_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_5_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_6_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_7_n_0 : STD_LOGIC;
  signal stateReg1_carry_n_0 : STD_LOGIC;
  signal stateReg1_carry_n_1 : STD_LOGIC;
  signal stateReg1_carry_n_2 : STD_LOGIC;
  signal stateReg1_carry_n_3 : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__2_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__2_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__3/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__2_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__5/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal triggerPrevReg : STD_LOGIC;
  signal triggerPrevReg_i_1_n_0 : STD_LOGIC;
  signal triggerPrevReg_reg_n_0 : STD_LOGIC;
  signal triggerPulseReg : STD_LOGIC;
  signal txByteReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \txByteReg[6]_i_1_n_0\ : STD_LOGIC;
  signal \txByteReg_reg_n_0_[6]\ : STD_LOGIC;
  signal \waitCount[0]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[10]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[11]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[12]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[13]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[14]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[15]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[16]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[17]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[18]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[19]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[1]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[20]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[21]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[22]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[23]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[24]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[25]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[26]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[27]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[28]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[29]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[2]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[30]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_4_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_5_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_6_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_7_n_0\ : STD_LOGIC;
  signal \waitCount[3]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[4]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[5]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[6]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[7]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[8]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[9]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_3_n_2\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_3_n_3\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_3_n_5\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_3_n_6\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_3_n_7\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_4\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_5\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_6\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_7\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[0]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[10]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[11]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[12]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[13]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[14]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[15]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[16]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[17]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[18]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[19]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[1]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[20]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[21]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[22]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[23]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[24]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[25]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[26]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[27]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[28]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[29]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[2]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[30]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[31]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[3]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[4]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[5]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[6]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[7]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[8]\ : STD_LOGIC;
  signal \waitCount_reg_n_0_[9]\ : STD_LOGIC;
  signal xValueReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_FSM_sequential_stateReg_reg[3]_i_14_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_FSM_sequential_stateReg_reg[3]_i_19_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_FSM_sequential_stateReg_reg[3]_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_FSM_sequential_stateReg_reg[3]_i_9_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pollCount_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_sclkReg_reg_i_13_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sclkReg_reg_i_2_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sclkReg_reg_i_3_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_sclkReg_reg_i_8_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_stateReg1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__3/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__3/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__3/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__3/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_stateReg1_inferred__3/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__5/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__5/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__5/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__5/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_waitCount_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_waitCount_reg[31]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[1]_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[1]_i_3\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[3]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[3]_i_5\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[3]_i_6\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[3]_i_8\ : label is "soft_lutpair17";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[0]\ : label is "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[1]\ : label is "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[2]\ : label is "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[3]\ : label is "bitsetup:0100,bytestart:0011,cslowwait:0010,waitpoll:0001,startwait:0000,decodeframe:1000,lastbytewait:0110,bytegap:1001,cshighwait:0111,bithigh:0101";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \FSM_sequential_stateReg_reg[3]_i_14\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \FSM_sequential_stateReg_reg[3]_i_19\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \FSM_sequential_stateReg_reg[3]_i_4\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \FSM_sequential_stateReg_reg[3]_i_9\ : label is 11;
  attribute SOFT_HLUTNM of \bitIndexReg[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \bitIndexReg[1]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \byteIndexReg[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \byteIndexReg[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of csReg_i_2 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of csReg_i_3 : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \heldDirectionReg[1]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of leftPulseReg_i_12 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of leftPulseReg_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of leftPulseReg_i_23 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of leftPulseReg_i_3 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of leftPulseReg_i_5 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of leftPulseReg_i_6 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of leftPulseReg_i_7 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of mosiReg_i_4 : label is "soft_lutpair12";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \pollCount_reg[0]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[28]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[8]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of \repeatWaitReg[4]_i_3\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of rightPulseReg_i_2 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of rightPulseReg_i_3 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rxBytesReg[4][7]_i_2\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \rxBytesReg[5][7]_i_2\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \rxBytesReg[6][0]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rxBytesReg[6][1]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rxBytesReg[6][2]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rxBytesReg[6][3]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rxBytesReg[6][4]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rxBytesReg[6][5]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rxBytesReg[6][6]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rxBytesReg[6][7]_i_2\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rxBytesReg[6][7]_i_3\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rxBytesReg[6][7]_i_4\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rxBytesReg[6][7]_i_5\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rxShiftReg[0]_i_2\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rxShiftReg[3]_i_2\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \rxShiftReg[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rxShiftReg[6]_i_2\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \rxShiftReg[7]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rxShiftReg[7]_i_3\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \rxShiftReg[7]_i_4\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \rxShiftReg[7]_i_5\ : label is "soft_lutpair9";
  attribute COMPARATOR_THRESHOLD of sclkReg_reg_i_13 : label is 11;
  attribute COMPARATOR_THRESHOLD of sclkReg_reg_i_2 : label is 11;
  attribute COMPARATOR_THRESHOLD of sclkReg_reg_i_3 : label is 11;
  attribute COMPARATOR_THRESHOLD of sclkReg_reg_i_8 : label is 11;
  attribute COMPARATOR_THRESHOLD of stateReg1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__3/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__3/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__3/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__3/i__carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__5/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__5/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__5/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__5/i__carry__2\ : label is 11;
  attribute SOFT_HLUTNM of triggerPrevReg_i_1 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \txByteReg[6]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \txByteReg[6]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \waitCount[0]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \waitCount[10]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \waitCount[11]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \waitCount[12]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \waitCount[13]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \waitCount[14]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \waitCount[15]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \waitCount[16]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \waitCount[17]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \waitCount[18]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \waitCount[19]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \waitCount[1]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \waitCount[20]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \waitCount[21]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \waitCount[22]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \waitCount[23]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \waitCount[24]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \waitCount[25]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \waitCount[26]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \waitCount[27]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \waitCount[28]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \waitCount[29]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \waitCount[2]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \waitCount[30]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \waitCount[31]_i_2\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \waitCount[3]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \waitCount[4]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \waitCount[5]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \waitCount[6]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \waitCount[7]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \waitCount[8]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \waitCount[9]_i_1\ : label is "soft_lutpair27";
  attribute ADDER_THRESHOLD of \waitCount_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[16]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[20]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[24]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[28]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[31]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[8]_i_2\ : label is 35;
begin
  jstk_cs <= \^jstk_cs\;
  jstk_mosi <= \^jstk_mosi\;
  jstk_sclk <= \^jstk_sclk\;
\FSM_sequential_stateReg[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"03134747"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(3),
      I2 => stateReg(0),
      I3 => \FSM_sequential_stateReg[3]_i_7_n_0\,
      I4 => stateReg(2),
      O => \stateReg__0\(0)
    );
\FSM_sequential_stateReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"101C101C103C101C"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(1),
      I2 => stateReg(0),
      I3 => stateReg(3),
      I4 => \FSM_sequential_stateReg[1]_i_2_n_0\,
      I5 => \FSM_sequential_stateReg[1]_i_3_n_0\,
      O => \stateReg__0\(1)
    );
\FSM_sequential_stateReg[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \byteIndexReg_reg_n_0_[2]\,
      I1 => \byteIndexReg_reg_n_0_[1]\,
      I2 => \byteIndexReg_reg_n_0_[0]\,
      O => \FSM_sequential_stateReg[1]_i_2_n_0\
    );
\FSM_sequential_stateReg[1]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[2]\,
      I1 => \bitIndexReg_reg_n_0_[1]\,
      I2 => \bitIndexReg_reg_n_0_[0]\,
      O => \FSM_sequential_stateReg[1]_i_3_n_0\
    );
\FSM_sequential_stateReg[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004FA0"
    )
        port map (
      I0 => stateReg(1),
      I1 => \FSM_sequential_stateReg[3]_i_7_n_0\,
      I2 => stateReg(0),
      I3 => stateReg(2),
      I4 => stateReg(3),
      O => \stateReg__0\(2)
    );
\FSM_sequential_stateReg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF2EEE2222"
    )
        port map (
      I0 => \FSM_sequential_stateReg[3]_i_3_n_0\,
      I1 => stateReg(3),
      I2 => \FSM_sequential_stateReg_reg[3]_i_4_n_0\,
      I3 => stateReg(0),
      I4 => \FSM_sequential_stateReg[3]_i_5_n_0\,
      I5 => \FSM_sequential_stateReg[3]_i_6_n_0\,
      O => \FSM_sequential_stateReg[3]_i_1_n_0\
    );
\FSM_sequential_stateReg[3]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[31]\,
      I1 => \waitCount_reg_n_0_[30]\,
      O => \FSM_sequential_stateReg[3]_i_10_n_0\
    );
\FSM_sequential_stateReg[3]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[29]\,
      I1 => \waitCount_reg_n_0_[28]\,
      O => \FSM_sequential_stateReg[3]_i_11_n_0\
    );
\FSM_sequential_stateReg[3]_i_12\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[27]\,
      I1 => \waitCount_reg_n_0_[26]\,
      O => \FSM_sequential_stateReg[3]_i_12_n_0\
    );
\FSM_sequential_stateReg[3]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[25]\,
      I1 => \waitCount_reg_n_0_[24]\,
      O => \FSM_sequential_stateReg[3]_i_13_n_0\
    );
\FSM_sequential_stateReg[3]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      I1 => \waitCount_reg_n_0_[22]\,
      O => \FSM_sequential_stateReg[3]_i_15_n_0\
    );
\FSM_sequential_stateReg[3]_i_16\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[21]\,
      I1 => \waitCount_reg_n_0_[20]\,
      O => \FSM_sequential_stateReg[3]_i_16_n_0\
    );
\FSM_sequential_stateReg[3]_i_17\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[19]\,
      I1 => \waitCount_reg_n_0_[18]\,
      O => \FSM_sequential_stateReg[3]_i_17_n_0\
    );
\FSM_sequential_stateReg[3]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      I1 => \waitCount_reg_n_0_[16]\,
      O => \FSM_sequential_stateReg[3]_i_18_n_0\
    );
\FSM_sequential_stateReg[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40400040"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => stateReg(0),
      I3 => \FSM_sequential_stateReg[3]_i_7_n_0\,
      I4 => stateReg(1),
      O => \stateReg__0\(3)
    );
\FSM_sequential_stateReg[3]_i_20\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => \FSM_sequential_stateReg[3]_i_20_n_0\
    );
\FSM_sequential_stateReg[3]_i_21\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      I1 => \waitCount_reg_n_0_[14]\,
      O => \FSM_sequential_stateReg[3]_i_21_n_0\
    );
\FSM_sequential_stateReg[3]_i_22\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[13]\,
      I1 => \waitCount_reg_n_0_[12]\,
      O => \FSM_sequential_stateReg[3]_i_22_n_0\
    );
\FSM_sequential_stateReg[3]_i_23\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => \FSM_sequential_stateReg[3]_i_23_n_0\
    );
\FSM_sequential_stateReg[3]_i_24\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[9]\,
      I1 => \waitCount_reg_n_0_[8]\,
      O => \FSM_sequential_stateReg[3]_i_24_n_0\
    );
\FSM_sequential_stateReg[3]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[7]\,
      I1 => \waitCount_reg_n_0_[6]\,
      O => \FSM_sequential_stateReg[3]_i_25_n_0\
    );
\FSM_sequential_stateReg[3]_i_26\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      O => \FSM_sequential_stateReg[3]_i_26_n_0\
    );
\FSM_sequential_stateReg[3]_i_27\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[1]\,
      I1 => \waitCount_reg_n_0_[0]\,
      O => \FSM_sequential_stateReg[3]_i_27_n_0\
    );
\FSM_sequential_stateReg[3]_i_28\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => \FSM_sequential_stateReg[3]_i_28_n_0\
    );
\FSM_sequential_stateReg[3]_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      I1 => \waitCount_reg_n_0_[4]\,
      O => \FSM_sequential_stateReg[3]_i_29_n_0\
    );
\FSM_sequential_stateReg[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DD11FFFFDD11CC0C"
    )
        port map (
      I0 => sclkReg_reg_i_2_n_0,
      I1 => stateReg(1),
      I2 => \stateReg1_inferred__0/i__carry__2_n_0\,
      I3 => \FSM_sequential_stateReg[3]_i_8_n_0\,
      I4 => stateReg(2),
      I5 => csReg_i_2_n_0,
      O => \FSM_sequential_stateReg[3]_i_3_n_0\
    );
\FSM_sequential_stateReg[3]_i_30\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => \FSM_sequential_stateReg[3]_i_30_n_0\
    );
\FSM_sequential_stateReg[3]_i_31\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[0]\,
      I1 => \waitCount_reg_n_0_[1]\,
      O => \FSM_sequential_stateReg[3]_i_31_n_0\
    );
\FSM_sequential_stateReg[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(1),
      O => \FSM_sequential_stateReg[3]_i_5_n_0\
    );
\FSM_sequential_stateReg[3]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(2),
      I2 => \stateReg1_carry__2_n_0\,
      I3 => stateReg(1),
      O => \FSM_sequential_stateReg[3]_i_6_n_0\
    );
\FSM_sequential_stateReg[3]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFEFEFEFEFEFE"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[0]\,
      I1 => \bitIndexReg_reg_n_0_[1]\,
      I2 => \bitIndexReg_reg_n_0_[2]\,
      I3 => \byteIndexReg_reg_n_0_[0]\,
      I4 => \byteIndexReg_reg_n_0_[1]\,
      I5 => \byteIndexReg_reg_n_0_[2]\,
      O => \FSM_sequential_stateReg[3]_i_7_n_0\
    );
\FSM_sequential_stateReg[3]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4C7C"
    )
        port map (
      I0 => \stateReg1_inferred__3/i__carry__2_n_1\,
      I1 => stateReg(0),
      I2 => stateReg(2),
      I3 => \stateReg1_inferred__2/i__carry__2_n_0\,
      O => \FSM_sequential_stateReg[3]_i_8_n_0\
    );
\FSM_sequential_stateReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_sequential_stateReg[3]_i_1_n_0\,
      D => \stateReg__0\(0),
      Q => stateReg(0),
      R => rst
    );
\FSM_sequential_stateReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_sequential_stateReg[3]_i_1_n_0\,
      D => \stateReg__0\(1),
      Q => stateReg(1),
      R => rst
    );
\FSM_sequential_stateReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_sequential_stateReg[3]_i_1_n_0\,
      D => \stateReg__0\(2),
      Q => stateReg(2),
      R => rst
    );
\FSM_sequential_stateReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_sequential_stateReg[3]_i_1_n_0\,
      D => \stateReg__0\(3),
      Q => stateReg(3),
      R => rst
    );
\FSM_sequential_stateReg_reg[3]_i_14\: unisim.vcomponents.CARRY4
     port map (
      CI => \FSM_sequential_stateReg_reg[3]_i_19_n_0\,
      CO(3) => \FSM_sequential_stateReg_reg[3]_i_14_n_0\,
      CO(2) => \FSM_sequential_stateReg_reg[3]_i_14_n_1\,
      CO(1) => \FSM_sequential_stateReg_reg[3]_i_14_n_2\,
      CO(0) => \FSM_sequential_stateReg_reg[3]_i_14_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \FSM_sequential_stateReg[3]_i_20_n_0\,
      DI(0) => '0',
      O(3 downto 0) => \NLW_FSM_sequential_stateReg_reg[3]_i_14_O_UNCONNECTED\(3 downto 0),
      S(3) => \FSM_sequential_stateReg[3]_i_21_n_0\,
      S(2) => \FSM_sequential_stateReg[3]_i_22_n_0\,
      S(1) => \FSM_sequential_stateReg[3]_i_23_n_0\,
      S(0) => \FSM_sequential_stateReg[3]_i_24_n_0\
    );
\FSM_sequential_stateReg_reg[3]_i_19\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \FSM_sequential_stateReg_reg[3]_i_19_n_0\,
      CO(2) => \FSM_sequential_stateReg_reg[3]_i_19_n_1\,
      CO(1) => \FSM_sequential_stateReg_reg[3]_i_19_n_2\,
      CO(0) => \FSM_sequential_stateReg_reg[3]_i_19_n_3\,
      CYINIT => '0',
      DI(3) => \FSM_sequential_stateReg[3]_i_25_n_0\,
      DI(2) => \FSM_sequential_stateReg[3]_i_26_n_0\,
      DI(1) => '0',
      DI(0) => \FSM_sequential_stateReg[3]_i_27_n_0\,
      O(3 downto 0) => \NLW_FSM_sequential_stateReg_reg[3]_i_19_O_UNCONNECTED\(3 downto 0),
      S(3) => \FSM_sequential_stateReg[3]_i_28_n_0\,
      S(2) => \FSM_sequential_stateReg[3]_i_29_n_0\,
      S(1) => \FSM_sequential_stateReg[3]_i_30_n_0\,
      S(0) => \FSM_sequential_stateReg[3]_i_31_n_0\
    );
\FSM_sequential_stateReg_reg[3]_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \FSM_sequential_stateReg_reg[3]_i_9_n_0\,
      CO(3) => \FSM_sequential_stateReg_reg[3]_i_4_n_0\,
      CO(2) => \FSM_sequential_stateReg_reg[3]_i_4_n_1\,
      CO(1) => \FSM_sequential_stateReg_reg[3]_i_4_n_2\,
      CO(0) => \FSM_sequential_stateReg_reg[3]_i_4_n_3\,
      CYINIT => '0',
      DI(3) => \waitCount_reg_n_0_[31]\,
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_FSM_sequential_stateReg_reg[3]_i_4_O_UNCONNECTED\(3 downto 0),
      S(3) => \FSM_sequential_stateReg[3]_i_10_n_0\,
      S(2) => \FSM_sequential_stateReg[3]_i_11_n_0\,
      S(1) => \FSM_sequential_stateReg[3]_i_12_n_0\,
      S(0) => \FSM_sequential_stateReg[3]_i_13_n_0\
    );
\FSM_sequential_stateReg_reg[3]_i_9\: unisim.vcomponents.CARRY4
     port map (
      CI => \FSM_sequential_stateReg_reg[3]_i_14_n_0\,
      CO(3) => \FSM_sequential_stateReg_reg[3]_i_9_n_0\,
      CO(2) => \FSM_sequential_stateReg_reg[3]_i_9_n_1\,
      CO(1) => \FSM_sequential_stateReg_reg[3]_i_9_n_2\,
      CO(0) => \FSM_sequential_stateReg_reg[3]_i_9_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_FSM_sequential_stateReg_reg[3]_i_9_O_UNCONNECTED\(3 downto 0),
      S(3) => \FSM_sequential_stateReg[3]_i_15_n_0\,
      S(2) => \FSM_sequential_stateReg[3]_i_16_n_0\,
      S(1) => \FSM_sequential_stateReg[3]_i_17_n_0\,
      S(0) => \FSM_sequential_stateReg[3]_i_18_n_0\
    );
\bitIndexReg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1F50"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \bitIndexReg[2]_i_2_n_0\,
      I3 => \bitIndexReg_reg_n_0_[0]\,
      O => \bitIndexReg[0]_i_1_n_0\
    );
\bitIndexReg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"51FF1500"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \bitIndexReg_reg_n_0_[0]\,
      I3 => \bitIndexReg[2]_i_2_n_0\,
      I4 => \bitIndexReg_reg_n_0_[1]\,
      O => \bitIndexReg[1]_i_1_n_0\
    );
\bitIndexReg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5551FFFF11150000"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \bitIndexReg_reg_n_0_[1]\,
      I3 => \bitIndexReg_reg_n_0_[0]\,
      I4 => \bitIndexReg[2]_i_2_n_0\,
      I5 => \bitIndexReg_reg_n_0_[2]\,
      O => \bitIndexReg[2]_i_1_n_0\
    );
\bitIndexReg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000010CC0000"
    )
        port map (
      I0 => sclkReg_reg_i_2_n_0,
      I1 => stateReg(1),
      I2 => \FSM_sequential_stateReg[1]_i_3_n_0\,
      I3 => stateReg(2),
      I4 => stateReg(0),
      I5 => stateReg(3),
      O => \bitIndexReg[2]_i_2_n_0\
    );
\bitIndexReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \bitIndexReg[0]_i_1_n_0\,
      Q => \bitIndexReg_reg_n_0_[0]\,
      R => rst
    );
\bitIndexReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \bitIndexReg[1]_i_1_n_0\,
      Q => \bitIndexReg_reg_n_0_[1]\,
      R => rst
    );
\bitIndexReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \bitIndexReg[2]_i_1_n_0\,
      Q => \bitIndexReg_reg_n_0_[2]\,
      R => rst
    );
\byteIndexReg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F40"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \byteIndexReg[2]_i_2_n_0\,
      I3 => \byteIndexReg_reg_n_0_[0]\,
      O => \byteIndexReg[0]_i_1_n_0\
    );
\byteIndexReg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02FF2000"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(3),
      I2 => \byteIndexReg_reg_n_0_[0]\,
      I3 => \byteIndexReg[2]_i_2_n_0\,
      I4 => \byteIndexReg_reg_n_0_[1]\,
      O => \byteIndexReg[1]_i_1_n_0\
    );
\byteIndexReg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0444FFFF40000000"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \byteIndexReg_reg_n_0_[1]\,
      I3 => \byteIndexReg_reg_n_0_[0]\,
      I4 => \byteIndexReg[2]_i_2_n_0\,
      I5 => \byteIndexReg_reg_n_0_[2]\,
      O => \byteIndexReg[2]_i_1_n_0\
    );
\byteIndexReg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFAAAAAAAAAAAA"
    )
        port map (
      I0 => \rxBytesReg[6][7]_i_3_n_0\,
      I1 => \byteIndexReg_reg_n_0_[0]\,
      I2 => \byteIndexReg_reg_n_0_[1]\,
      I3 => \byteIndexReg_reg_n_0_[2]\,
      I4 => \rxBytesReg[6][7]_i_4_n_0\,
      I5 => \rxBytesReg[6][7]_i_5_n_0\,
      O => \byteIndexReg[2]_i_2_n_0\
    );
\byteIndexReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \byteIndexReg[0]_i_1_n_0\,
      Q => \byteIndexReg_reg_n_0_[0]\,
      R => rst
    );
\byteIndexReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \byteIndexReg[1]_i_1_n_0\,
      Q => \byteIndexReg_reg_n_0_[1]\,
      R => rst
    );
\byteIndexReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \byteIndexReg[2]_i_1_n_0\,
      Q => \byteIndexReg_reg_n_0_[2]\,
      R => rst
    );
csReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000DFFFF000D0000"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(2),
      I2 => csReg_i_2_n_0,
      I3 => stateReg(3),
      I4 => csReg_i_3_n_0,
      I5 => \^jstk_cs\,
      O => csReg_i_1_n_0
    );
csReg_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => stateReg(0),
      I1 => \stateReg1_inferred__5/i__carry__2_n_0\,
      O => csReg_i_2_n_0
    );
csReg_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000477"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(1),
      I2 => \stateReg1_inferred__2/i__carry__2_n_0\,
      I3 => stateReg(2),
      I4 => stateReg(3),
      O => csReg_i_3_n_0
    );
csReg_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => csReg_i_1_n_0,
      Q => \^jstk_cs\,
      S => rst
    );
\heldDirectionReg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2FFF2F2F20002020"
    )
        port map (
      I0 => leftPulseReg_i_4_n_0,
      I1 => rightPulseReg_i_3_n_0,
      I2 => triggerPrevReg,
      I3 => \heldDirectionReg[0]_i_2_n_0\,
      I4 => \heldDirectionReg[1]_i_2_n_0\,
      I5 => \heldDirectionReg_reg_n_0_[0]\,
      O => \heldDirectionReg[0]_i_1_n_0\
    );
\heldDirectionReg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F8F8FFF8F8F8F8F"
    )
        port map (
      I0 => leftPulseReg_i_3_n_0,
      I1 => leftPulseReg_i_5_n_0,
      I2 => leftPulseReg_i_8_n_0,
      I3 => leftPulseReg_i_9_n_0,
      I4 => leftPulseReg_i_10_n_0,
      I5 => \heldDirectionReg[0]_i_3_n_0\,
      O => \heldDirectionReg[0]_i_2_n_0\
    );
\heldDirectionReg[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => \heldDirectionReg[0]_i_4_n_0\,
      I1 => leftPulseReg_i_21_n_0,
      I2 => leftPulseReg_i_20_n_0,
      I3 => leftPulseReg_i_12_n_0,
      I4 => leftPulseReg_i_13_n_0,
      O => \heldDirectionReg[0]_i_3_n_0\
    );
\heldDirectionReg[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[4][5]\,
      I1 => \rxBytesReg_reg_n_0_[4][0]\,
      I2 => \rxBytesReg_reg_n_0_[3][7]\,
      I3 => \rxBytesReg_reg_n_0_[1][7]\,
      O => \heldDirectionReg[0]_i_4_n_0\
    );
\heldDirectionReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F55775500002200"
    )
        port map (
      I0 => triggerPrevReg,
      I1 => leftPulseReg_i_3_n_0,
      I2 => leftPulseReg_i_5_n_0,
      I3 => leftPulseReg_i_4_n_0,
      I4 => \heldDirectionReg[1]_i_2_n_0\,
      I5 => \heldDirectionReg_reg_n_0_[1]\,
      O => \heldDirectionReg[1]_i_1_n_0\
    );
\heldDirectionReg[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0660"
    )
        port map (
      I0 => rightPulseReg_i_3_n_0,
      I1 => \heldDirectionReg_reg_n_0_[0]\,
      I2 => leftPulseReg_i_3_n_0,
      I3 => \heldDirectionReg_reg_n_0_[1]\,
      O => \heldDirectionReg[1]_i_2_n_0\
    );
\heldDirectionReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \heldDirectionReg[0]_i_1_n_0\,
      Q => \heldDirectionReg_reg_n_0_[0]\,
      R => rst
    );
\heldDirectionReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \heldDirectionReg[1]_i_1_n_0\,
      Q => \heldDirectionReg_reg_n_0_[1]\,
      R => rst
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[11]\,
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[11]\,
      I1 => \waitCount_reg_n_0_[10]\,
      O => \i__carry__0_i_1__0_n_0\
    );
\i__carry__0_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => \i__carry__0_i_1__1_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[8]\,
      I1 => \waitCount_reg_n_0_[9]\,
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[9]\,
      I1 => \waitCount_reg_n_0_[8]\,
      O => \i__carry__0_i_2__0_n_0\
    );
\i__carry__0_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      I1 => \waitCount_reg_n_0_[16]\,
      O => \i__carry__0_i_2__1_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      I1 => \waitCount_reg_n_0_[14]\,
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      I1 => \waitCount_reg_n_0_[14]\,
      O => \i__carry__0_i_3__0_n_0\
    );
\i__carry__0_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      I1 => \waitCount_reg_n_0_[14]\,
      O => \i__carry__0_i_3__1_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[13]\,
      I1 => \waitCount_reg_n_0_[12]\,
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[13]\,
      I1 => \waitCount_reg_n_0_[12]\,
      O => \i__carry__0_i_4__0_n_0\
    );
\i__carry__0_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[13]\,
      I1 => \waitCount_reg_n_0_[12]\,
      O => \i__carry__0_i_4__1_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[11]\,
      I1 => \waitCount_reg_n_0_[10]\,
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => \i__carry__0_i_5__0_n_0\
    );
\i__carry__0_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => \i__carry__0_i_5__1_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[9]\,
      I1 => \waitCount_reg_n_0_[8]\,
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[8]\,
      I1 => \waitCount_reg_n_0_[9]\,
      O => \i__carry__0_i_6__0_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      I1 => \waitCount_reg_n_0_[22]\,
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      I1 => \waitCount_reg_n_0_[22]\,
      O => \i__carry__1_i_1__0_n_0\
    );
\i__carry__1_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[25]\,
      I1 => \waitCount_reg_n_0_[24]\,
      O => \i__carry__1_i_1__1_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[21]\,
      I1 => \waitCount_reg_n_0_[20]\,
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[21]\,
      I1 => \waitCount_reg_n_0_[20]\,
      O => \i__carry__1_i_2__0_n_0\
    );
\i__carry__1_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      I1 => \waitCount_reg_n_0_[22]\,
      O => \i__carry__1_i_2__1_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[19]\,
      I1 => \waitCount_reg_n_0_[18]\,
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[19]\,
      I1 => \waitCount_reg_n_0_[18]\,
      O => \i__carry__1_i_3__0_n_0\
    );
\i__carry__1_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[21]\,
      I1 => \waitCount_reg_n_0_[20]\,
      O => \i__carry__1_i_3__1_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      I1 => \waitCount_reg_n_0_[16]\,
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      I1 => \waitCount_reg_n_0_[16]\,
      O => \i__carry__1_i_4__0_n_0\
    );
\i__carry__1_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[19]\,
      I1 => \waitCount_reg_n_0_[18]\,
      O => \i__carry__1_i_4__1_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[31]\,
      I1 => \waitCount_reg_n_0_[30]\,
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[31]\,
      I1 => \waitCount_reg_n_0_[30]\,
      O => \i__carry__2_i_1__0_n_0\
    );
\i__carry__2_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[31]\,
      I1 => \waitCount_reg_n_0_[30]\,
      O => \i__carry__2_i_1__1_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[29]\,
      I1 => \waitCount_reg_n_0_[28]\,
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[29]\,
      I1 => \waitCount_reg_n_0_[28]\,
      O => \i__carry__2_i_2__0_n_0\
    );
\i__carry__2_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[29]\,
      I1 => \waitCount_reg_n_0_[28]\,
      O => \i__carry__2_i_2__1_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[27]\,
      I1 => \waitCount_reg_n_0_[26]\,
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[27]\,
      I1 => \waitCount_reg_n_0_[26]\,
      O => \i__carry__2_i_3__0_n_0\
    );
\i__carry__2_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[27]\,
      I1 => \waitCount_reg_n_0_[26]\,
      O => \i__carry__2_i_3__1_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[25]\,
      I1 => \waitCount_reg_n_0_[24]\,
      O => \i__carry__2_i_4_n_0\
    );
\i__carry__2_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[25]\,
      I1 => \waitCount_reg_n_0_[24]\,
      O => \i__carry__2_i_4__0_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(6),
      I1 => pollCount_reg(7),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(15),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(19),
      O => \i__carry_i_1__1_n_0\
    );
\i__carry_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(30),
      I1 => pollCount_reg(31),
      O => \i__carry_i_1__2_n_0\
    );
\i__carry_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[7]\,
      I1 => \waitCount_reg_n_0_[6]\,
      O => \i__carry_i_1__3_n_0\
    );
\i__carry_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => \i__carry_i_1__4_n_0\
    );
\i__carry_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[4]\,
      I1 => \waitCount_reg_n_0_[5]\,
      O => \i__carry_i_1__5_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(5),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(11),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(16),
      I1 => pollCount_reg(17),
      O => \i__carry_i_2__1_n_0\
    );
\i__carry_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(28),
      I1 => pollCount_reg(29),
      O => \i__carry_i_2__2_n_0\
    );
\i__carry_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[0]\,
      I1 => \waitCount_reg_n_0_[1]\,
      O => \i__carry_i_2__3_n_0\
    );
\i__carry_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => \i__carry_i_2__4_n_0\
    );
\i__carry_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      I1 => \waitCount_reg_n_0_[4]\,
      O => \i__carry_i_2__5_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(2),
      I1 => pollCount_reg(3),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(8),
      I1 => pollCount_reg(9),
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(22),
      I1 => pollCount_reg(23),
      O => \i__carry_i_3__1_n_0\
    );
\i__carry_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(26),
      I1 => pollCount_reg(27),
      O => \i__carry_i_3__2_n_0\
    );
\i__carry_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => \i__carry_i_3__3_n_0\
    );
\i__carry_i_3__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[1]\,
      O => \i__carry_i_3__4_n_0\
    );
\i__carry_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[9]\,
      I1 => \waitCount_reg_n_0_[8]\,
      O => \i__carry_i_3__5_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => pollCount_reg(1),
      I1 => pollCount_reg(0),
      O => \i__carry_i_4__0_n_0\
    );
\i__carry_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(15),
      I1 => pollCount_reg(14),
      O => \i__carry_i_4__1_n_0\
    );
\i__carry_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(20),
      I1 => pollCount_reg(21),
      O => \i__carry_i_4__2_n_0\
    );
\i__carry_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(24),
      I1 => pollCount_reg(25),
      O => \i__carry_i_4__3_n_0\
    );
\i__carry_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      I1 => \waitCount_reg_n_0_[4]\,
      O => \i__carry_i_4__4_n_0\
    );
\i__carry_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => \i__carry_i_4__5_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(6),
      I1 => pollCount_reg(7),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(12),
      I1 => pollCount_reg(13),
      O => \i__carry_i_5__0_n_0\
    );
\i__carry_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(19),
      I1 => pollCount_reg(18),
      O => \i__carry_i_5__1_n_0\
    );
\i__carry_i_5__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[4]\,
      I1 => \waitCount_reg_n_0_[5]\,
      O => \i__carry_i_5__2_n_0\
    );
\i__carry_i_5__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => \i__carry_i_5__3_n_0\
    );
\i__carry_i_5__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      I1 => \waitCount_reg_n_0_[4]\,
      O => \i__carry_i_5__4_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(5),
      I1 => pollCount_reg(4),
      O => \i__carry_i_6__0_n_0\
    );
\i__carry_i_6__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(11),
      I1 => pollCount_reg(10),
      O => \i__carry_i_6__1_n_0\
    );
\i__carry_i_6__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(16),
      I1 => pollCount_reg(17),
      O => \i__carry_i_6__2_n_0\
    );
\i__carry_i_6__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[1]\,
      I1 => \waitCount_reg_n_0_[0]\,
      O => \i__carry_i_6__3_n_0\
    );
\i__carry_i_6__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => \i__carry_i_6__4_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(2),
      I1 => pollCount_reg(3),
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_7__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(8),
      I1 => pollCount_reg(9),
      O => \i__carry_i_7__0_n_0\
    );
\i__carry_i_7__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[1]\,
      I1 => \waitCount_reg_n_0_[0]\,
      O => \i__carry_i_7__1_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => pollCount_reg(0),
      I1 => pollCount_reg(1),
      O => \i__carry_i_8_n_0\
    );
leftPulseReg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008000"
    )
        port map (
      I0 => leftPulseReg_i_2_n_0,
      I1 => leftPulseReg_i_3_n_0,
      I2 => triggerPrevReg,
      I3 => leftPulseReg_i_4_n_0,
      I4 => leftPulseReg_i_5_n_0,
      O => leftPulseReg
    );
leftPulseReg_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFBFFFFFFF"
    )
        port map (
      I0 => leftPulseReg_i_18_n_0,
      I1 => \rxBytesReg_reg_n_0_[5][5]\,
      I2 => \rxBytesReg_reg_n_0_[3][3]\,
      I3 => \rxBytesReg_reg_n_0_[3][1]\,
      I4 => \rxBytesReg_reg_n_0_[0][0]\,
      I5 => leftPulseReg_i_19_n_0,
      O => leftPulseReg_i_10_n_0
    );
leftPulseReg_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000000"
    )
        port map (
      I0 => leftPulseReg_i_20_n_0,
      I1 => leftPulseReg_i_21_n_0,
      I2 => \rxBytesReg_reg_n_0_[4][5]\,
      I3 => \rxBytesReg_reg_n_0_[4][0]\,
      I4 => \rxBytesReg_reg_n_0_[3][7]\,
      I5 => \rxBytesReg_reg_n_0_[1][7]\,
      O => leftPulseReg_i_11_n_0
    );
leftPulseReg_i_12: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[6][4]\,
      I1 => \rxBytesReg_reg_n_0_[6][1]\,
      I2 => \rxBytesReg_reg_n_0_[6][0]\,
      I3 => \rxBytesReg_reg_n_0_[6][3]\,
      I4 => \rxBytesReg_reg_n_0_[6][2]\,
      O => leftPulseReg_i_12_n_0
    );
leftPulseReg_i_13: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[5][4]\,
      I1 => \rxBytesReg_reg_n_0_[5][2]\,
      I2 => \rxBytesReg_reg_n_0_[5][3]\,
      I3 => \rxBytesReg_reg_n_0_[5][0]\,
      I4 => \rxBytesReg_reg_n_0_[5][1]\,
      O => leftPulseReg_i_13_n_0
    );
leftPulseReg_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => leftPulseReg_i_7_n_0,
      I1 => leftPulseReg_i_22_n_0,
      I2 => \rxBytesReg_reg_n_0_[4][6]\,
      I3 => \rxBytesReg_reg_n_0_[4][4]\,
      I4 => \rxBytesReg_reg_n_0_[4][5]\,
      I5 => \rxBytesReg_reg_n_0_[4][2]\,
      O => leftPulseReg_i_14_n_0
    );
leftPulseReg_i_15: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[5][4]\,
      I1 => \rxBytesReg_reg_n_0_[6][7]\,
      I2 => \rxBytesReg_reg_n_0_[5][0]\,
      I3 => \rxBytesReg_reg_n_0_[5][7]\,
      I4 => leftPulseReg_i_23_n_0,
      O => leftPulseReg_i_15_n_0
    );
leftPulseReg_i_16: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[3][5]\,
      I1 => \rxBytesReg_reg_n_0_[0][7]\,
      I2 => \rxBytesReg_reg_n_0_[4][6]\,
      I3 => \rxBytesReg_reg_n_0_[4][4]\,
      O => leftPulseReg_i_16_n_0
    );
leftPulseReg_i_17: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[3][2]\,
      I1 => \rxBytesReg_reg_n_0_[5][6]\,
      I2 => p_0_in,
      I3 => \rxBytesReg_reg_n_0_[2][2]\,
      I4 => leftPulseReg_i_24_n_0,
      O => leftPulseReg_i_17_n_0
    );
leftPulseReg_i_18: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[1][4]\,
      I1 => \rxBytesReg_reg_n_0_[1][0]\,
      I2 => \rxBytesReg_reg_n_0_[1][3]\,
      I3 => \rxBytesReg_reg_n_0_[0][1]\,
      O => leftPulseReg_i_18_n_0
    );
leftPulseReg_i_19: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[2][4]\,
      I1 => \rxBytesReg_reg_n_0_[3][4]\,
      I2 => \rxBytesReg_reg_n_0_[2][5]\,
      I3 => \rxBytesReg_reg_n_0_[2][6]\,
      I4 => leftPulseReg_i_25_n_0,
      O => leftPulseReg_i_19_n_0
    );
leftPulseReg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFD7D7FF"
    )
        port map (
      I0 => leftPulseReg_i_6_n_0,
      I1 => \heldDirectionReg_reg_n_0_[1]\,
      I2 => leftPulseReg_i_3_n_0,
      I3 => \heldDirectionReg_reg_n_0_[0]\,
      I4 => rightPulseReg_i_3_n_0,
      O => leftPulseReg_i_2_n_0
    );
leftPulseReg_i_20: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[6][5]\,
      I1 => \rxBytesReg_reg_n_0_[6][6]\,
      I2 => \rxBytesReg_reg_n_0_[0][4]\,
      I3 => \rxBytesReg_reg_n_0_[5][7]\,
      I4 => \rxBytesReg_reg_n_0_[2][1]\,
      I5 => \rxBytesReg_reg_n_0_[2][3]\,
      O => leftPulseReg_i_20_n_0
    );
leftPulseReg_i_21: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[1][6]\,
      I1 => \rxBytesReg_reg_n_0_[0][5]\,
      I2 => \rxBytesReg_reg_n_0_[4][7]\,
      I3 => \rxBytesReg_reg_n_0_[1][1]\,
      O => leftPulseReg_i_21_n_0
    );
leftPulseReg_i_22: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[6][5]\,
      I1 => \rxBytesReg_reg_n_0_[6][6]\,
      I2 => \rxBytesReg_reg_n_0_[5][5]\,
      I3 => \rxBytesReg_reg_n_0_[4][0]\,
      O => leftPulseReg_i_22_n_0
    );
leftPulseReg_i_23: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[5][6]\,
      I1 => \rxBytesReg_reg_n_0_[4][3]\,
      I2 => \rxBytesReg_reg_n_0_[4][7]\,
      I3 => p_0_in,
      O => leftPulseReg_i_23_n_0
    );
leftPulseReg_i_24: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[4][2]\,
      I1 => \rxBytesReg_reg_n_0_[0][2]\,
      I2 => \rxBytesReg_reg_n_0_[3][6]\,
      I3 => \rxBytesReg_reg_n_0_[2][7]\,
      O => leftPulseReg_i_24_n_0
    );
leftPulseReg_i_25: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[1][2]\,
      I1 => \rxBytesReg_reg_n_0_[0][6]\,
      I2 => \rxBytesReg_reg_n_0_[2][0]\,
      I3 => \rxBytesReg_reg_n_0_[0][3]\,
      O => leftPulseReg_i_25_n_0
    );
leftPulseReg_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02AA0AAA"
    )
        port map (
      I0 => softDropPulseReg_i_2_n_0,
      I1 => \rxBytesReg_reg_n_0_[6][5]\,
      I2 => \rxBytesReg_reg_n_0_[6][6]\,
      I3 => \rxBytesReg_reg_n_0_[6][7]\,
      I4 => leftPulseReg_i_7_n_0,
      O => leftPulseReg_i_3_n_0
    );
leftPulseReg_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8AAAAAAAAAAAAAA"
    )
        port map (
      I0 => leftPulseReg_i_8_n_0,
      I1 => leftPulseReg_i_9_n_0,
      I2 => leftPulseReg_i_10_n_0,
      I3 => leftPulseReg_i_11_n_0,
      I4 => leftPulseReg_i_12_n_0,
      I5 => leftPulseReg_i_13_n_0,
      O => leftPulseReg_i_4_n_0
    );
leftPulseReg_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFC8"
    )
        port map (
      I0 => leftPulseReg_i_12_n_0,
      I1 => \rxBytesReg_reg_n_0_[6][6]\,
      I2 => \rxBytesReg_reg_n_0_[6][5]\,
      I3 => \rxBytesReg_reg_n_0_[6][7]\,
      O => leftPulseReg_i_5_n_0
    );
leftPulseReg_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => repeatWaitReg(4),
      I1 => repeatWaitReg(2),
      I2 => repeatWaitReg(0),
      I3 => repeatWaitReg(1),
      I4 => repeatWaitReg(3),
      O => leftPulseReg_i_6_n_0
    );
leftPulseReg_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[6][4]\,
      I1 => \rxBytesReg_reg_n_0_[6][1]\,
      I2 => \rxBytesReg_reg_n_0_[6][0]\,
      I3 => \rxBytesReg_reg_n_0_[6][3]\,
      I4 => \rxBytesReg_reg_n_0_[6][2]\,
      O => leftPulseReg_i_7_n_0
    );
leftPulseReg_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => leftPulseReg_i_14_n_0,
      I1 => leftPulseReg_i_15_n_0,
      I2 => \rxBytesReg_reg_n_0_[5][1]\,
      I3 => \rxBytesReg_reg_n_0_[5][3]\,
      I4 => \rxBytesReg_reg_n_0_[5][2]\,
      O => leftPulseReg_i_8_n_0
    );
leftPulseReg_i_9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFBFFFFFFF"
    )
        port map (
      I0 => leftPulseReg_i_16_n_0,
      I1 => \rxBytesReg_reg_n_0_[6][7]\,
      I2 => \rxBytesReg_reg_n_0_[1][5]\,
      I3 => \rxBytesReg_reg_n_0_[4][3]\,
      I4 => \rxBytesReg_reg_n_0_[3][0]\,
      I5 => leftPulseReg_i_17_n_0,
      O => leftPulseReg_i_9_n_0
    );
leftPulseReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => leftPulseReg,
      Q => move_left,
      R => rst
    );
mosiReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEEEEEA2222222A"
    )
        port map (
      I0 => mosiReg_i_2_n_0,
      I1 => mosiReg_i_3_n_0,
      I2 => stateReg(2),
      I3 => stateReg(1),
      I4 => stateReg(3),
      I5 => \^jstk_mosi\,
      O => mosiReg_i_1_n_0
    );
mosiReg_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001000055555555"
    )
        port map (
      I0 => stateReg(3),
      I1 => \byteIndexReg_reg_n_0_[0]\,
      I2 => \byteIndexReg_reg_n_0_[1]\,
      I3 => \byteIndexReg_reg_n_0_[2]\,
      I4 => stateReg(1),
      I5 => mosiReg_i_4_n_0,
      O => mosiReg_i_2_n_0
    );
mosiReg_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBFBFBFBFBFBBBFB"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(0),
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[1]_i_3_n_0\,
      I4 => stateReg(1),
      I5 => sclkReg_reg_i_2_n_0,
      O => mosiReg_i_3_n_0
    );
mosiReg_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFBF"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[2]\,
      I1 => stateReg(2),
      I2 => \txByteReg_reg_n_0_[6]\,
      I3 => \bitIndexReg_reg_n_0_[0]\,
      I4 => \bitIndexReg_reg_n_0_[1]\,
      O => mosiReg_i_4_n_0
    );
mosiReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => mosiReg_i_1_n_0,
      Q => \^jstk_mosi\,
      R => rst
    );
\pollCount[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(0),
      I2 => stateReg(1),
      I3 => stateReg(2),
      O => pollCount(0)
    );
\pollCount[0]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(3),
      O => \pollCount[0]_i_3_n_0\
    );
\pollCount[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(2),
      O => \pollCount[0]_i_4_n_0\
    );
\pollCount[0]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(1),
      O => \pollCount[0]_i_5_n_0\
    );
\pollCount[0]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"4"
    )
        port map (
      I0 => pollCount_reg(0),
      I1 => \stateReg1_inferred__5/i__carry__2_n_0\,
      O => \pollCount[0]_i_6_n_0\
    );
\pollCount[12]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(15),
      O => \pollCount[12]_i_2_n_0\
    );
\pollCount[12]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(14),
      O => \pollCount[12]_i_3_n_0\
    );
\pollCount[12]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(13),
      O => \pollCount[12]_i_4_n_0\
    );
\pollCount[12]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(12),
      O => \pollCount[12]_i_5_n_0\
    );
\pollCount[16]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(19),
      O => \pollCount[16]_i_2_n_0\
    );
\pollCount[16]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(18),
      O => \pollCount[16]_i_3_n_0\
    );
\pollCount[16]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(17),
      O => \pollCount[16]_i_4_n_0\
    );
\pollCount[16]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(16),
      O => \pollCount[16]_i_5_n_0\
    );
\pollCount[20]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(23),
      O => \pollCount[20]_i_2_n_0\
    );
\pollCount[20]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(22),
      O => \pollCount[20]_i_3_n_0\
    );
\pollCount[20]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(21),
      O => \pollCount[20]_i_4_n_0\
    );
\pollCount[20]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(20),
      O => \pollCount[20]_i_5_n_0\
    );
\pollCount[24]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(27),
      O => \pollCount[24]_i_2_n_0\
    );
\pollCount[24]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(26),
      O => \pollCount[24]_i_3_n_0\
    );
\pollCount[24]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(25),
      O => \pollCount[24]_i_4_n_0\
    );
\pollCount[24]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(24),
      O => \pollCount[24]_i_5_n_0\
    );
\pollCount[28]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(31),
      O => \pollCount[28]_i_2_n_0\
    );
\pollCount[28]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(30),
      O => \pollCount[28]_i_3_n_0\
    );
\pollCount[28]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(29),
      O => \pollCount[28]_i_4_n_0\
    );
\pollCount[28]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(28),
      O => \pollCount[28]_i_5_n_0\
    );
\pollCount[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(7),
      O => \pollCount[4]_i_2_n_0\
    );
\pollCount[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(6),
      O => \pollCount[4]_i_3_n_0\
    );
\pollCount[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(5),
      O => \pollCount[4]_i_4_n_0\
    );
\pollCount[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(4),
      O => \pollCount[4]_i_5_n_0\
    );
\pollCount[8]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(11),
      O => \pollCount[8]_i_2_n_0\
    );
\pollCount[8]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(10),
      O => \pollCount[8]_i_3_n_0\
    );
\pollCount[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(9),
      O => \pollCount[8]_i_4_n_0\
    );
\pollCount[8]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount_reg(8),
      O => \pollCount[8]_i_5_n_0\
    );
\pollCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[0]_i_2_n_7\,
      Q => pollCount_reg(0),
      R => rst
    );
\pollCount_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \pollCount_reg[0]_i_2_n_0\,
      CO(2) => \pollCount_reg[0]_i_2_n_1\,
      CO(1) => \pollCount_reg[0]_i_2_n_2\,
      CO(0) => \pollCount_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \stateReg1_inferred__5/i__carry__2_n_0\,
      O(3) => \pollCount_reg[0]_i_2_n_4\,
      O(2) => \pollCount_reg[0]_i_2_n_5\,
      O(1) => \pollCount_reg[0]_i_2_n_6\,
      O(0) => \pollCount_reg[0]_i_2_n_7\,
      S(3) => \pollCount[0]_i_3_n_0\,
      S(2) => \pollCount[0]_i_4_n_0\,
      S(1) => \pollCount[0]_i_5_n_0\,
      S(0) => \pollCount[0]_i_6_n_0\
    );
\pollCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[8]_i_1_n_5\,
      Q => pollCount_reg(10),
      R => rst
    );
\pollCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[8]_i_1_n_4\,
      Q => pollCount_reg(11),
      R => rst
    );
\pollCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[12]_i_1_n_7\,
      Q => pollCount_reg(12),
      R => rst
    );
\pollCount_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[8]_i_1_n_0\,
      CO(3) => \pollCount_reg[12]_i_1_n_0\,
      CO(2) => \pollCount_reg[12]_i_1_n_1\,
      CO(1) => \pollCount_reg[12]_i_1_n_2\,
      CO(0) => \pollCount_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[12]_i_1_n_4\,
      O(2) => \pollCount_reg[12]_i_1_n_5\,
      O(1) => \pollCount_reg[12]_i_1_n_6\,
      O(0) => \pollCount_reg[12]_i_1_n_7\,
      S(3) => \pollCount[12]_i_2_n_0\,
      S(2) => \pollCount[12]_i_3_n_0\,
      S(1) => \pollCount[12]_i_4_n_0\,
      S(0) => \pollCount[12]_i_5_n_0\
    );
\pollCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[12]_i_1_n_6\,
      Q => pollCount_reg(13),
      R => rst
    );
\pollCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[12]_i_1_n_5\,
      Q => pollCount_reg(14),
      R => rst
    );
\pollCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[12]_i_1_n_4\,
      Q => pollCount_reg(15),
      R => rst
    );
\pollCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[16]_i_1_n_7\,
      Q => pollCount_reg(16),
      R => rst
    );
\pollCount_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[12]_i_1_n_0\,
      CO(3) => \pollCount_reg[16]_i_1_n_0\,
      CO(2) => \pollCount_reg[16]_i_1_n_1\,
      CO(1) => \pollCount_reg[16]_i_1_n_2\,
      CO(0) => \pollCount_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[16]_i_1_n_4\,
      O(2) => \pollCount_reg[16]_i_1_n_5\,
      O(1) => \pollCount_reg[16]_i_1_n_6\,
      O(0) => \pollCount_reg[16]_i_1_n_7\,
      S(3) => \pollCount[16]_i_2_n_0\,
      S(2) => \pollCount[16]_i_3_n_0\,
      S(1) => \pollCount[16]_i_4_n_0\,
      S(0) => \pollCount[16]_i_5_n_0\
    );
\pollCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[16]_i_1_n_6\,
      Q => pollCount_reg(17),
      R => rst
    );
\pollCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[16]_i_1_n_5\,
      Q => pollCount_reg(18),
      R => rst
    );
\pollCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[16]_i_1_n_4\,
      Q => pollCount_reg(19),
      R => rst
    );
\pollCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[0]_i_2_n_6\,
      Q => pollCount_reg(1),
      R => rst
    );
\pollCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[20]_i_1_n_7\,
      Q => pollCount_reg(20),
      R => rst
    );
\pollCount_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[16]_i_1_n_0\,
      CO(3) => \pollCount_reg[20]_i_1_n_0\,
      CO(2) => \pollCount_reg[20]_i_1_n_1\,
      CO(1) => \pollCount_reg[20]_i_1_n_2\,
      CO(0) => \pollCount_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[20]_i_1_n_4\,
      O(2) => \pollCount_reg[20]_i_1_n_5\,
      O(1) => \pollCount_reg[20]_i_1_n_6\,
      O(0) => \pollCount_reg[20]_i_1_n_7\,
      S(3) => \pollCount[20]_i_2_n_0\,
      S(2) => \pollCount[20]_i_3_n_0\,
      S(1) => \pollCount[20]_i_4_n_0\,
      S(0) => \pollCount[20]_i_5_n_0\
    );
\pollCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[20]_i_1_n_6\,
      Q => pollCount_reg(21),
      R => rst
    );
\pollCount_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[20]_i_1_n_5\,
      Q => pollCount_reg(22),
      R => rst
    );
\pollCount_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[20]_i_1_n_4\,
      Q => pollCount_reg(23),
      R => rst
    );
\pollCount_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[24]_i_1_n_7\,
      Q => pollCount_reg(24),
      R => rst
    );
\pollCount_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[20]_i_1_n_0\,
      CO(3) => \pollCount_reg[24]_i_1_n_0\,
      CO(2) => \pollCount_reg[24]_i_1_n_1\,
      CO(1) => \pollCount_reg[24]_i_1_n_2\,
      CO(0) => \pollCount_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[24]_i_1_n_4\,
      O(2) => \pollCount_reg[24]_i_1_n_5\,
      O(1) => \pollCount_reg[24]_i_1_n_6\,
      O(0) => \pollCount_reg[24]_i_1_n_7\,
      S(3) => \pollCount[24]_i_2_n_0\,
      S(2) => \pollCount[24]_i_3_n_0\,
      S(1) => \pollCount[24]_i_4_n_0\,
      S(0) => \pollCount[24]_i_5_n_0\
    );
\pollCount_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[24]_i_1_n_6\,
      Q => pollCount_reg(25),
      R => rst
    );
\pollCount_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[24]_i_1_n_5\,
      Q => pollCount_reg(26),
      R => rst
    );
\pollCount_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[24]_i_1_n_4\,
      Q => pollCount_reg(27),
      R => rst
    );
\pollCount_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[28]_i_1_n_7\,
      Q => pollCount_reg(28),
      R => rst
    );
\pollCount_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[24]_i_1_n_0\,
      CO(3) => \NLW_pollCount_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \pollCount_reg[28]_i_1_n_1\,
      CO(1) => \pollCount_reg[28]_i_1_n_2\,
      CO(0) => \pollCount_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[28]_i_1_n_4\,
      O(2) => \pollCount_reg[28]_i_1_n_5\,
      O(1) => \pollCount_reg[28]_i_1_n_6\,
      O(0) => \pollCount_reg[28]_i_1_n_7\,
      S(3) => \pollCount[28]_i_2_n_0\,
      S(2) => \pollCount[28]_i_3_n_0\,
      S(1) => \pollCount[28]_i_4_n_0\,
      S(0) => \pollCount[28]_i_5_n_0\
    );
\pollCount_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[28]_i_1_n_6\,
      Q => pollCount_reg(29),
      R => rst
    );
\pollCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[0]_i_2_n_5\,
      Q => pollCount_reg(2),
      R => rst
    );
\pollCount_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[28]_i_1_n_5\,
      Q => pollCount_reg(30),
      R => rst
    );
\pollCount_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[28]_i_1_n_4\,
      Q => pollCount_reg(31),
      R => rst
    );
\pollCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[0]_i_2_n_4\,
      Q => pollCount_reg(3),
      R => rst
    );
\pollCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[4]_i_1_n_7\,
      Q => pollCount_reg(4),
      R => rst
    );
\pollCount_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[0]_i_2_n_0\,
      CO(3) => \pollCount_reg[4]_i_1_n_0\,
      CO(2) => \pollCount_reg[4]_i_1_n_1\,
      CO(1) => \pollCount_reg[4]_i_1_n_2\,
      CO(0) => \pollCount_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[4]_i_1_n_4\,
      O(2) => \pollCount_reg[4]_i_1_n_5\,
      O(1) => \pollCount_reg[4]_i_1_n_6\,
      O(0) => \pollCount_reg[4]_i_1_n_7\,
      S(3) => \pollCount[4]_i_2_n_0\,
      S(2) => \pollCount[4]_i_3_n_0\,
      S(1) => \pollCount[4]_i_4_n_0\,
      S(0) => \pollCount[4]_i_5_n_0\
    );
\pollCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[4]_i_1_n_6\,
      Q => pollCount_reg(5),
      R => rst
    );
\pollCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[4]_i_1_n_5\,
      Q => pollCount_reg(6),
      R => rst
    );
\pollCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[4]_i_1_n_4\,
      Q => pollCount_reg(7),
      R => rst
    );
\pollCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[8]_i_1_n_7\,
      Q => pollCount_reg(8),
      R => rst
    );
\pollCount_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pollCount_reg[4]_i_1_n_0\,
      CO(3) => \pollCount_reg[8]_i_1_n_0\,
      CO(2) => \pollCount_reg[8]_i_1_n_1\,
      CO(1) => \pollCount_reg[8]_i_1_n_2\,
      CO(0) => \pollCount_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pollCount_reg[8]_i_1_n_4\,
      O(2) => \pollCount_reg[8]_i_1_n_5\,
      O(1) => \pollCount_reg[8]_i_1_n_6\,
      O(0) => \pollCount_reg[8]_i_1_n_7\,
      S(3) => \pollCount[8]_i_2_n_0\,
      S(2) => \pollCount[8]_i_3_n_0\,
      S(1) => \pollCount[8]_i_4_n_0\,
      S(0) => \pollCount[8]_i_5_n_0\
    );
\pollCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pollCount(0),
      D => \pollCount_reg[8]_i_1_n_6\,
      Q => pollCount_reg(9),
      R => rst
    );
\repeatWaitReg[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00007000"
    )
        port map (
      I0 => leftPulseReg_i_3_n_0,
      I1 => leftPulseReg_i_5_n_0,
      I2 => leftPulseReg_i_4_n_0,
      I3 => \heldDirectionReg[1]_i_2_n_0\,
      I4 => repeatWaitReg(0),
      O => \repeatWaitReg[0]_i_1_n_0\
    );
\repeatWaitReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7000000000007000"
    )
        port map (
      I0 => leftPulseReg_i_3_n_0,
      I1 => leftPulseReg_i_5_n_0,
      I2 => leftPulseReg_i_4_n_0,
      I3 => \heldDirectionReg[1]_i_2_n_0\,
      I4 => repeatWaitReg(0),
      I5 => repeatWaitReg(1),
      O => \repeatWaitReg[1]_i_1_n_0\
    );
\repeatWaitReg[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004441"
    )
        port map (
      I0 => leftPulseReg_i_2_n_0,
      I1 => repeatWaitReg(2),
      I2 => repeatWaitReg(0),
      I3 => repeatWaitReg(1),
      I4 => \heldDirectionReg[0]_i_2_n_0\,
      O => \repeatWaitReg[2]_i_1_n_0\
    );
\repeatWaitReg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444155555555"
    )
        port map (
      I0 => \heldDirectionReg[0]_i_2_n_0\,
      I1 => repeatWaitReg(3),
      I2 => repeatWaitReg(1),
      I3 => repeatWaitReg(0),
      I4 => repeatWaitReg(2),
      I5 => \heldDirectionReg[1]_i_2_n_0\,
      O => \repeatWaitReg[3]_i_1_n_0\
    );
\repeatWaitReg[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0100"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(2),
      I2 => stateReg(1),
      I3 => stateReg(3),
      O => triggerPrevReg
    );
\repeatWaitReg[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A0000002A2A2A2A"
    )
        port map (
      I0 => leftPulseReg_i_4_n_0,
      I1 => leftPulseReg_i_5_n_0,
      I2 => leftPulseReg_i_3_n_0,
      I3 => \repeatWaitReg[4]_i_3_n_0\,
      I4 => repeatWaitReg(4),
      I5 => \heldDirectionReg[1]_i_2_n_0\,
      O => \repeatWaitReg[4]_i_2_n_0\
    );
\repeatWaitReg[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => repeatWaitReg(3),
      I1 => repeatWaitReg(1),
      I2 => repeatWaitReg(0),
      I3 => repeatWaitReg(2),
      O => \repeatWaitReg[4]_i_3_n_0\
    );
\repeatWaitReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => triggerPrevReg,
      D => \repeatWaitReg[0]_i_1_n_0\,
      Q => repeatWaitReg(0),
      R => rst
    );
\repeatWaitReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => triggerPrevReg,
      D => \repeatWaitReg[1]_i_1_n_0\,
      Q => repeatWaitReg(1),
      R => rst
    );
\repeatWaitReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => triggerPrevReg,
      D => \repeatWaitReg[2]_i_1_n_0\,
      Q => repeatWaitReg(2),
      R => rst
    );
\repeatWaitReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => triggerPrevReg,
      D => \repeatWaitReg[3]_i_1_n_0\,
      Q => repeatWaitReg(3),
      R => rst
    );
\repeatWaitReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => triggerPrevReg,
      D => \repeatWaitReg[4]_i_2_n_0\,
      Q => repeatWaitReg(4),
      R => rst
    );
rightPulseReg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => leftPulseReg_i_2_n_0,
      I1 => rightPulseReg_i_2_n_0,
      I2 => rightPulseReg_i_3_n_0,
      I3 => leftPulseReg_i_4_n_0,
      I4 => triggerPrevReg,
      O => rightPulseReg
    );
rightPulseReg_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C8C0"
    )
        port map (
      I0 => leftPulseReg_i_7_n_0,
      I1 => \rxBytesReg_reg_n_0_[6][7]\,
      I2 => \rxBytesReg_reg_n_0_[6][6]\,
      I3 => \rxBytesReg_reg_n_0_[6][5]\,
      O => rightPulseReg_i_2_n_0
    );
rightPulseReg_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA88A888"
    )
        port map (
      I0 => softDropPulseReg_i_2_n_0,
      I1 => \rxBytesReg_reg_n_0_[6][7]\,
      I2 => \rxBytesReg_reg_n_0_[6][5]\,
      I3 => \rxBytesReg_reg_n_0_[6][6]\,
      I4 => leftPulseReg_i_12_n_0,
      O => rightPulseReg_i_3_n_0
    );
rightPulseReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => rightPulseReg,
      Q => move_right,
      R => rst
    );
\rxBytesReg[0][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"444F444444444444"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount(0),
      I2 => \byteIndexReg_reg_n_0_[1]\,
      I3 => \byteIndexReg_reg_n_0_[0]\,
      I4 => \rxBytesReg[6][7]_i_4_n_0\,
      I5 => \rxBytesReg[0][7]_i_2_n_0\,
      O => \rxBytesReg[0][7]_i_1_n_0\
    );
\rxBytesReg[0][7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000100"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[2]\,
      I1 => \bitIndexReg_reg_n_0_[1]\,
      I2 => \bitIndexReg_reg_n_0_[0]\,
      I3 => stateReg(2),
      I4 => sclkReg_reg_i_2_n_0,
      I5 => \byteIndexReg_reg_n_0_[2]\,
      O => \rxBytesReg[0][7]_i_2_n_0\
    );
\rxBytesReg[1][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"44F4444444444444"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount(0),
      I2 => \byteIndexReg_reg_n_0_[0]\,
      I3 => \byteIndexReg_reg_n_0_[1]\,
      I4 => \rxBytesReg[6][7]_i_4_n_0\,
      I5 => \rxBytesReg[0][7]_i_2_n_0\,
      O => \rxBytesReg[1]_4\(0)
    );
\rxBytesReg[2][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"44F4444444444444"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount(0),
      I2 => \byteIndexReg_reg_n_0_[1]\,
      I3 => \byteIndexReg_reg_n_0_[0]\,
      I4 => \rxBytesReg[6][7]_i_4_n_0\,
      I5 => \rxBytesReg[0][7]_i_2_n_0\,
      O => \rxBytesReg[2]_3\(0)
    );
\rxBytesReg[3][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F444444444444444"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => pollCount(0),
      I2 => \byteIndexReg_reg_n_0_[1]\,
      I3 => \byteIndexReg_reg_n_0_[0]\,
      I4 => \rxBytesReg[6][7]_i_4_n_0\,
      I5 => \rxBytesReg[0][7]_i_2_n_0\,
      O => \rxBytesReg[3]_2\(0)
    );
\rxBytesReg[4][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000080000A0A8A0A"
    )
        port map (
      I0 => \rxBytesReg[6][7]_i_4_n_0\,
      I1 => \rxShiftReg[0]_i_2_n_0\,
      I2 => stateReg(2),
      I3 => \byteIndexReg_reg_n_0_[2]\,
      I4 => \rxBytesReg[4][7]_i_2_n_0\,
      I5 => \stateReg1_inferred__5/i__carry__2_n_0\,
      O => \rxBytesReg[4]_0\(0)
    );
\rxBytesReg[4][7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \byteIndexReg_reg_n_0_[0]\,
      I1 => \byteIndexReg_reg_n_0_[1]\,
      O => \rxBytesReg[4][7]_i_2_n_0\
    );
\rxBytesReg[5][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000080000A0A8A0A"
    )
        port map (
      I0 => \rxBytesReg[6][7]_i_4_n_0\,
      I1 => \rxShiftReg[0]_i_2_n_0\,
      I2 => stateReg(2),
      I3 => \byteIndexReg_reg_n_0_[2]\,
      I4 => \rxBytesReg[5][7]_i_2_n_0\,
      I5 => \stateReg1_inferred__5/i__carry__2_n_0\,
      O => \rxBytesReg[5]_5\(0)
    );
\rxBytesReg[5][7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \byteIndexReg_reg_n_0_[1]\,
      I1 => \byteIndexReg_reg_n_0_[0]\,
      O => \rxBytesReg[5][7]_i_2_n_0\
    );
\rxBytesReg[6][0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[0]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(0)
    );
\rxBytesReg[6][1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[1]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(1)
    );
\rxBytesReg[6][2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[2]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(2)
    );
\rxBytesReg[6][3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[3]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(3)
    );
\rxBytesReg[6][4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[4]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(4)
    );
\rxBytesReg[6][5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[5]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(5)
    );
\rxBytesReg[6][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[6]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(6)
    );
\rxBytesReg[6][7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \rxBytesReg[6][7]_i_3_n_0\,
      I1 => \rxBytesReg[6][7]_i_4_n_0\,
      I2 => \byteIndexReg_reg_n_0_[0]\,
      I3 => \byteIndexReg_reg_n_0_[1]\,
      I4 => \byteIndexReg_reg_n_0_[2]\,
      I5 => \rxBytesReg[6][7]_i_5_n_0\,
      O => \rxBytesReg[6]_1\(0)
    );
\rxBytesReg[6][7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \rxShiftReg_reg_n_0_[7]\,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => \rxBytesReg[0]\(7)
    );
\rxBytesReg[6][7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(1),
      I2 => stateReg(0),
      I3 => stateReg(3),
      I4 => \stateReg1_inferred__5/i__carry__2_n_0\,
      O => \rxBytesReg[6][7]_i_3_n_0\
    );
\rxBytesReg[6][7]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(0),
      I2 => stateReg(1),
      O => \rxBytesReg[6][7]_i_4_n_0\
    );
\rxBytesReg[6][7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000004"
    )
        port map (
      I0 => sclkReg_reg_i_2_n_0,
      I1 => stateReg(2),
      I2 => \bitIndexReg_reg_n_0_[0]\,
      I3 => \bitIndexReg_reg_n_0_[1]\,
      I4 => \bitIndexReg_reg_n_0_[2]\,
      O => \rxBytesReg[6][7]_i_5_n_0\
    );
\rxBytesReg_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[0][0]\,
      R => rst
    );
\rxBytesReg_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(1),
      Q => \rxBytesReg_reg_n_0_[0][1]\,
      R => rst
    );
\rxBytesReg_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[0][2]\,
      R => rst
    );
\rxBytesReg_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[0][3]\,
      R => rst
    );
\rxBytesReg_reg[0][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[0][4]\,
      R => rst
    );
\rxBytesReg_reg[0][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[0][5]\,
      R => rst
    );
\rxBytesReg_reg[0][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[0][6]\,
      R => rst
    );
\rxBytesReg_reg[0][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[0][7]_i_1_n_0\,
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[0][7]\,
      R => rst
    );
\rxBytesReg_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[1][0]\,
      R => rst
    );
\rxBytesReg_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(1),
      Q => \rxBytesReg_reg_n_0_[1][1]\,
      R => rst
    );
\rxBytesReg_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[1][2]\,
      R => rst
    );
\rxBytesReg_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[1][3]\,
      R => rst
    );
\rxBytesReg_reg[1][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[1][4]\,
      R => rst
    );
\rxBytesReg_reg[1][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[1][5]\,
      R => rst
    );
\rxBytesReg_reg[1][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[1][6]\,
      R => rst
    );
\rxBytesReg_reg[1][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[1]_4\(0),
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[1][7]\,
      R => rst
    );
\rxBytesReg_reg[2][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[2][0]\,
      R => rst
    );
\rxBytesReg_reg[2][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(1),
      Q => \rxBytesReg_reg_n_0_[2][1]\,
      R => rst
    );
\rxBytesReg_reg[2][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[2][2]\,
      R => rst
    );
\rxBytesReg_reg[2][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[2][3]\,
      R => rst
    );
\rxBytesReg_reg[2][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[2][4]\,
      R => rst
    );
\rxBytesReg_reg[2][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[2][5]\,
      R => rst
    );
\rxBytesReg_reg[2][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[2][6]\,
      R => rst
    );
\rxBytesReg_reg[2][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[2]_3\(0),
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[2][7]\,
      R => rst
    );
\rxBytesReg_reg[3][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[3][0]\,
      R => rst
    );
\rxBytesReg_reg[3][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(1),
      Q => \rxBytesReg_reg_n_0_[3][1]\,
      R => rst
    );
\rxBytesReg_reg[3][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[3][2]\,
      R => rst
    );
\rxBytesReg_reg[3][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[3][3]\,
      R => rst
    );
\rxBytesReg_reg[3][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[3][4]\,
      R => rst
    );
\rxBytesReg_reg[3][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[3][5]\,
      R => rst
    );
\rxBytesReg_reg[3][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[3][6]\,
      R => rst
    );
\rxBytesReg_reg[3][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[3]_2\(0),
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[3][7]\,
      R => rst
    );
\rxBytesReg_reg[4][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[4][0]\,
      R => rst
    );
\rxBytesReg_reg[4][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(1),
      Q => p_0_in,
      R => rst
    );
\rxBytesReg_reg[4][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[4][2]\,
      R => rst
    );
\rxBytesReg_reg[4][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[4][3]\,
      R => rst
    );
\rxBytesReg_reg[4][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[4][4]\,
      R => rst
    );
\rxBytesReg_reg[4][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[4][5]\,
      R => rst
    );
\rxBytesReg_reg[4][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[4][6]\,
      R => rst
    );
\rxBytesReg_reg[4][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[4]_0\(0),
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[4][7]\,
      R => rst
    );
\rxBytesReg_reg[5][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[5][0]\,
      R => rst
    );
\rxBytesReg_reg[5][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(1),
      Q => \rxBytesReg_reg_n_0_[5][1]\,
      R => rst
    );
\rxBytesReg_reg[5][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[5][2]\,
      R => rst
    );
\rxBytesReg_reg[5][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[5][3]\,
      R => rst
    );
\rxBytesReg_reg[5][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[5][4]\,
      R => rst
    );
\rxBytesReg_reg[5][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[5][5]\,
      R => rst
    );
\rxBytesReg_reg[5][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[5][6]\,
      R => rst
    );
\rxBytesReg_reg[5][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[5]_5\(0),
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[5][7]\,
      R => rst
    );
\rxBytesReg_reg[6][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(0),
      Q => \rxBytesReg_reg_n_0_[6][0]\,
      R => rst
    );
\rxBytesReg_reg[6][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(1),
      Q => \rxBytesReg_reg_n_0_[6][1]\,
      R => rst
    );
\rxBytesReg_reg[6][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(2),
      Q => \rxBytesReg_reg_n_0_[6][2]\,
      R => rst
    );
\rxBytesReg_reg[6][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(3),
      Q => \rxBytesReg_reg_n_0_[6][3]\,
      R => rst
    );
\rxBytesReg_reg[6][4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(4),
      Q => \rxBytesReg_reg_n_0_[6][4]\,
      R => rst
    );
\rxBytesReg_reg[6][5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(5),
      Q => \rxBytesReg_reg_n_0_[6][5]\,
      R => rst
    );
\rxBytesReg_reg[6][6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(6),
      Q => \rxBytesReg_reg_n_0_[6][6]\,
      R => rst
    );
\rxBytesReg_reg[6][7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \rxBytesReg[6]_1\(0),
      D => \rxBytesReg[0]\(7),
      Q => \rxBytesReg_reg_n_0_[6][7]\,
      R => rst
    );
\rxShiftReg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF20F000002000"
    )
        port map (
      I0 => jstk_miso,
      I1 => stateReg(3),
      I2 => stateReg(2),
      I3 => \rxShiftReg[0]_i_2_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[0]\,
      O => \rxShiftReg[0]_i_1_n_0\
    );
\rxShiftReg[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[2]\,
      I1 => sclkReg_reg_i_2_n_0,
      I2 => \bitIndexReg_reg_n_0_[1]\,
      I3 => \bitIndexReg_reg_n_0_[0]\,
      O => \rxShiftReg[0]_i_2_n_0\
    );
\rxShiftReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFAEEE0000A222"
    )
        port map (
      I0 => rxShiftReg(7),
      I1 => stateReg(2),
      I2 => \rxShiftReg[5]_i_2_n_0\,
      I3 => \rxShiftReg[3]_i_2_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[1]\,
      O => \rxShiftReg[1]_i_1_n_0\
    );
\rxShiftReg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFAEEE0000A222"
    )
        port map (
      I0 => rxShiftReg(7),
      I1 => stateReg(2),
      I2 => \rxShiftReg[6]_i_2_n_0\,
      I3 => \rxShiftReg[3]_i_2_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[2]\,
      O => \rxShiftReg[2]_i_1_n_0\
    );
\rxShiftReg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFAEEE0000A222"
    )
        port map (
      I0 => rxShiftReg(7),
      I1 => stateReg(2),
      I2 => \rxShiftReg[3]_i_2_n_0\,
      I3 => \rxShiftReg[7]_i_3_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[3]\,
      O => \rxShiftReg[3]_i_1_n_0\
    );
\rxShiftReg[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sclkReg_reg_i_2_n_0,
      I1 => \bitIndexReg_reg_n_0_[2]\,
      O => \rxShiftReg[3]_i_2_n_0\
    );
\rxShiftReg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20FF2000"
    )
        port map (
      I0 => jstk_miso,
      I1 => stateReg(3),
      I2 => stateReg(2),
      I3 => \rxShiftReg[4]_i_2_n_0\,
      I4 => \rxShiftReg_reg_n_0_[4]\,
      O => \rxShiftReg[4]_i_1_n_0\
    );
\rxShiftReg[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000055555755"
    )
        port map (
      I0 => stateReg(2),
      I1 => \bitIndexReg_reg_n_0_[0]\,
      I2 => \bitIndexReg_reg_n_0_[1]\,
      I3 => \bitIndexReg_reg_n_0_[2]\,
      I4 => sclkReg_reg_i_2_n_0,
      I5 => \rxShiftReg[7]_i_5_n_0\,
      O => \rxShiftReg[4]_i_2_n_0\
    );
\rxShiftReg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEEAE000022A2"
    )
        port map (
      I0 => rxShiftReg(7),
      I1 => stateReg(2),
      I2 => \rxShiftReg[5]_i_2_n_0\,
      I3 => \rxShiftReg[7]_i_4_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[5]\,
      O => \rxShiftReg[5]_i_1_n_0\
    );
\rxShiftReg[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[0]\,
      I1 => \bitIndexReg_reg_n_0_[1]\,
      O => \rxShiftReg[5]_i_2_n_0\
    );
\rxShiftReg[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEEAE000022A2"
    )
        port map (
      I0 => rxShiftReg(7),
      I1 => stateReg(2),
      I2 => \rxShiftReg[6]_i_2_n_0\,
      I3 => \rxShiftReg[7]_i_4_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[6]\,
      O => \rxShiftReg[6]_i_1_n_0\
    );
\rxShiftReg[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[1]\,
      I1 => \bitIndexReg_reg_n_0_[0]\,
      O => \rxShiftReg[6]_i_2_n_0\
    );
\rxShiftReg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEEAE000022A2"
    )
        port map (
      I0 => rxShiftReg(7),
      I1 => stateReg(2),
      I2 => \rxShiftReg[7]_i_3_n_0\,
      I3 => \rxShiftReg[7]_i_4_n_0\,
      I4 => \rxShiftReg[7]_i_5_n_0\,
      I5 => \rxShiftReg_reg_n_0_[7]\,
      O => \rxShiftReg[7]_i_1_n_0\
    );
\rxShiftReg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => jstk_miso,
      I1 => stateReg(3),
      I2 => stateReg(2),
      O => rxShiftReg(7)
    );
\rxShiftReg[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \bitIndexReg_reg_n_0_[0]\,
      I1 => \bitIndexReg_reg_n_0_[1]\,
      O => \rxShiftReg[7]_i_3_n_0\
    );
\rxShiftReg[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => sclkReg_reg_i_2_n_0,
      I1 => \bitIndexReg_reg_n_0_[2]\,
      O => \rxShiftReg[7]_i_4_n_0\
    );
\rxShiftReg[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FDEF"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(3),
      I2 => stateReg(2),
      I3 => stateReg(0),
      O => \rxShiftReg[7]_i_5_n_0\
    );
\rxShiftReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[0]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[0]\,
      R => rst
    );
\rxShiftReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[1]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[1]\,
      R => rst
    );
\rxShiftReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[2]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[2]\,
      R => rst
    );
\rxShiftReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[3]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[3]\,
      R => rst
    );
\rxShiftReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[4]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[4]\,
      R => rst
    );
\rxShiftReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[5]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[5]\,
      R => rst
    );
\rxShiftReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[6]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[6]\,
      R => rst
    );
\rxShiftReg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \rxShiftReg[7]_i_1_n_0\,
      Q => \rxShiftReg_reg_n_0_[7]\,
      R => rst
    );
sclkReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFDCCCC00010000"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(3),
      I2 => sclkReg_reg_i_2_n_0,
      I3 => stateReg(1),
      I4 => stateReg(2),
      I5 => \^jstk_sclk\,
      O => sclkReg_i_1_n_0
    );
sclkReg_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[21]\,
      I1 => \waitCount_reg_n_0_[20]\,
      O => sclkReg_i_10_n_0
    );
sclkReg_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[19]\,
      I1 => \waitCount_reg_n_0_[18]\,
      O => sclkReg_i_11_n_0
    );
sclkReg_i_12: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      I1 => \waitCount_reg_n_0_[16]\,
      O => sclkReg_i_12_n_0
    );
sclkReg_i_14: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      I1 => \waitCount_reg_n_0_[14]\,
      O => sclkReg_i_14_n_0
    );
sclkReg_i_15: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[13]\,
      I1 => \waitCount_reg_n_0_[12]\,
      O => sclkReg_i_15_n_0
    );
sclkReg_i_16: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => sclkReg_i_16_n_0
    );
sclkReg_i_17: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[9]\,
      I1 => \waitCount_reg_n_0_[8]\,
      O => sclkReg_i_17_n_0
    );
sclkReg_i_18: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[4]\,
      I1 => \waitCount_reg_n_0_[5]\,
      O => sclkReg_i_18_n_0
    );
sclkReg_i_19: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[3]\,
      I1 => \waitCount_reg_n_0_[2]\,
      O => sclkReg_i_19_n_0
    );
sclkReg_i_20: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[1]\,
      I1 => \waitCount_reg_n_0_[0]\,
      O => sclkReg_i_20_n_0
    );
sclkReg_i_21: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => sclkReg_i_21_n_0
    );
sclkReg_i_22: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      I1 => \waitCount_reg_n_0_[4]\,
      O => sclkReg_i_22_n_0
    );
sclkReg_i_23: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => sclkReg_i_23_n_0
    );
sclkReg_i_24: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[0]\,
      I1 => \waitCount_reg_n_0_[1]\,
      O => sclkReg_i_24_n_0
    );
sclkReg_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[31]\,
      I1 => \waitCount_reg_n_0_[30]\,
      O => sclkReg_i_4_n_0
    );
sclkReg_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[29]\,
      I1 => \waitCount_reg_n_0_[28]\,
      O => sclkReg_i_5_n_0
    );
sclkReg_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[27]\,
      I1 => \waitCount_reg_n_0_[26]\,
      O => sclkReg_i_6_n_0
    );
sclkReg_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[25]\,
      I1 => \waitCount_reg_n_0_[24]\,
      O => sclkReg_i_7_n_0
    );
sclkReg_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      I1 => \waitCount_reg_n_0_[22]\,
      O => sclkReg_i_9_n_0
    );
sclkReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => sclkReg_i_1_n_0,
      Q => \^jstk_sclk\,
      R => rst
    );
sclkReg_reg_i_13: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => sclkReg_reg_i_13_n_0,
      CO(2) => sclkReg_reg_i_13_n_1,
      CO(1) => sclkReg_reg_i_13_n_2,
      CO(0) => sclkReg_reg_i_13_n_3,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => sclkReg_i_18_n_0,
      DI(1) => sclkReg_i_19_n_0,
      DI(0) => sclkReg_i_20_n_0,
      O(3 downto 0) => NLW_sclkReg_reg_i_13_O_UNCONNECTED(3 downto 0),
      S(3) => sclkReg_i_21_n_0,
      S(2) => sclkReg_i_22_n_0,
      S(1) => sclkReg_i_23_n_0,
      S(0) => sclkReg_i_24_n_0
    );
sclkReg_reg_i_2: unisim.vcomponents.CARRY4
     port map (
      CI => sclkReg_reg_i_3_n_0,
      CO(3) => sclkReg_reg_i_2_n_0,
      CO(2) => sclkReg_reg_i_2_n_1,
      CO(1) => sclkReg_reg_i_2_n_2,
      CO(0) => sclkReg_reg_i_2_n_3,
      CYINIT => '0',
      DI(3) => \waitCount_reg_n_0_[31]\,
      DI(2 downto 0) => B"000",
      O(3 downto 0) => NLW_sclkReg_reg_i_2_O_UNCONNECTED(3 downto 0),
      S(3) => sclkReg_i_4_n_0,
      S(2) => sclkReg_i_5_n_0,
      S(1) => sclkReg_i_6_n_0,
      S(0) => sclkReg_i_7_n_0
    );
sclkReg_reg_i_3: unisim.vcomponents.CARRY4
     port map (
      CI => sclkReg_reg_i_8_n_0,
      CO(3) => sclkReg_reg_i_3_n_0,
      CO(2) => sclkReg_reg_i_3_n_1,
      CO(1) => sclkReg_reg_i_3_n_2,
      CO(0) => sclkReg_reg_i_3_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_sclkReg_reg_i_3_O_UNCONNECTED(3 downto 0),
      S(3) => sclkReg_i_9_n_0,
      S(2) => sclkReg_i_10_n_0,
      S(1) => sclkReg_i_11_n_0,
      S(0) => sclkReg_i_12_n_0
    );
sclkReg_reg_i_8: unisim.vcomponents.CARRY4
     port map (
      CI => sclkReg_reg_i_13_n_0,
      CO(3) => sclkReg_reg_i_8_n_0,
      CO(2) => sclkReg_reg_i_8_n_1,
      CO(1) => sclkReg_reg_i_8_n_2,
      CO(0) => sclkReg_reg_i_8_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_sclkReg_reg_i_8_O_UNCONNECTED(3 downto 0),
      S(3) => sclkReg_i_14_n_0,
      S(2) => sclkReg_i_15_n_0,
      S(1) => sclkReg_i_16_n_0,
      S(0) => sclkReg_i_17_n_0
    );
softDropPulseReg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => leftPulseReg_i_2_n_0,
      I1 => leftPulseReg_i_4_n_0,
      I2 => triggerPrevReg,
      I3 => softDropPulseReg_i_2_n_0,
      O => softDropPulseReg
    );
softDropPulseReg_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => \rxBytesReg_reg_n_0_[5][7]\,
      I1 => \rxBytesReg_reg_n_0_[5][5]\,
      I2 => leftPulseReg_i_13_n_0,
      I3 => \rxBytesReg_reg_n_0_[5][6]\,
      O => softDropPulseReg_i_2_n_0
    );
softDropPulseReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => softDropPulseReg,
      Q => center_btn,
      R => rst
    );
stateReg1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => stateReg1_carry_n_0,
      CO(2) => stateReg1_carry_n_1,
      CO(1) => stateReg1_carry_n_2,
      CO(0) => stateReg1_carry_n_3,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => stateReg1_carry_i_1_n_0,
      DI(1) => stateReg1_carry_i_2_n_0,
      DI(0) => stateReg1_carry_i_3_n_0,
      O(3 downto 0) => NLW_stateReg1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => stateReg1_carry_i_4_n_0,
      S(2) => stateReg1_carry_i_5_n_0,
      S(1) => stateReg1_carry_i_6_n_0,
      S(0) => stateReg1_carry_i_7_n_0
    );
\stateReg1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => stateReg1_carry_n_0,
      CO(3) => \stateReg1_carry__0_n_0\,
      CO(2) => \stateReg1_carry__0_n_1\,
      CO(1) => \stateReg1_carry__0_n_2\,
      CO(0) => \stateReg1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \stateReg1_carry__0_i_1_n_0\,
      DI(2) => \stateReg1_carry__0_i_2_n_0\,
      DI(1) => \stateReg1_carry__0_i_3_n_0\,
      DI(0) => '0',
      O(3 downto 0) => \NLW_stateReg1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry__0_i_4_n_0\,
      S(2) => \stateReg1_carry__0_i_5_n_0\,
      S(1) => \stateReg1_carry__0_i_6_n_0\,
      S(0) => \stateReg1_carry__0_i_7_n_0\
    );
\stateReg1_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      O => \stateReg1_carry__0_i_1_n_0\
    );
\stateReg1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[12]\,
      I1 => \waitCount_reg_n_0_[13]\,
      O => \stateReg1_carry__0_i_2_n_0\
    );
\stateReg1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[11]\,
      I1 => \waitCount_reg_n_0_[10]\,
      O => \stateReg1_carry__0_i_3_n_0\
    );
\stateReg1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[15]\,
      I1 => \waitCount_reg_n_0_[14]\,
      O => \stateReg1_carry__0_i_4_n_0\
    );
\stateReg1_carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[13]\,
      I1 => \waitCount_reg_n_0_[12]\,
      O => \stateReg1_carry__0_i_5_n_0\
    );
\stateReg1_carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[10]\,
      I1 => \waitCount_reg_n_0_[11]\,
      O => \stateReg1_carry__0_i_6_n_0\
    );
\stateReg1_carry__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[9]\,
      I1 => \waitCount_reg_n_0_[8]\,
      O => \stateReg1_carry__0_i_7_n_0\
    );
\stateReg1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_carry__0_n_0\,
      CO(3) => \stateReg1_carry__1_n_0\,
      CO(2) => \stateReg1_carry__1_n_1\,
      CO(1) => \stateReg1_carry__1_n_2\,
      CO(0) => \stateReg1_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \stateReg1_carry__1_i_1_n_0\,
      DI(2) => \stateReg1_carry__1_i_2_n_0\,
      DI(1) => \stateReg1_carry__1_i_3_n_0\,
      DI(0) => \stateReg1_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_stateReg1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry__1_i_5_n_0\,
      S(2) => \stateReg1_carry__1_i_6_n_0\,
      S(1) => \stateReg1_carry__1_i_7_n_0\,
      S(0) => \stateReg1_carry__1_i_8_n_0\
    );
\stateReg1_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      O => \stateReg1_carry__1_i_1_n_0\
    );
\stateReg1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[20]\,
      I1 => \waitCount_reg_n_0_[21]\,
      O => \stateReg1_carry__1_i_2_n_0\
    );
\stateReg1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[18]\,
      I1 => \waitCount_reg_n_0_[19]\,
      O => \stateReg1_carry__1_i_3_n_0\
    );
\stateReg1_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      O => \stateReg1_carry__1_i_4_n_0\
    );
\stateReg1_carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[23]\,
      I1 => \waitCount_reg_n_0_[22]\,
      O => \stateReg1_carry__1_i_5_n_0\
    );
\stateReg1_carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[21]\,
      I1 => \waitCount_reg_n_0_[20]\,
      O => \stateReg1_carry__1_i_6_n_0\
    );
\stateReg1_carry__1_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[19]\,
      I1 => \waitCount_reg_n_0_[18]\,
      O => \stateReg1_carry__1_i_7_n_0\
    );
\stateReg1_carry__1_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[17]\,
      I1 => \waitCount_reg_n_0_[16]\,
      O => \stateReg1_carry__1_i_8_n_0\
    );
\stateReg1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_carry__1_n_0\,
      CO(3) => \stateReg1_carry__2_n_0\,
      CO(2) => \stateReg1_carry__2_n_1\,
      CO(1) => \stateReg1_carry__2_n_2\,
      CO(0) => \stateReg1_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \waitCount_reg_n_0_[31]\,
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_stateReg1_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry__2_i_1_n_0\,
      S(2) => \stateReg1_carry__2_i_2_n_0\,
      S(1) => \stateReg1_carry__2_i_3_n_0\,
      S(0) => \stateReg1_carry__2_i_4_n_0\
    );
\stateReg1_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[31]\,
      I1 => \waitCount_reg_n_0_[30]\,
      O => \stateReg1_carry__2_i_1_n_0\
    );
\stateReg1_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[29]\,
      I1 => \waitCount_reg_n_0_[28]\,
      O => \stateReg1_carry__2_i_2_n_0\
    );
\stateReg1_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[27]\,
      I1 => \waitCount_reg_n_0_[26]\,
      O => \stateReg1_carry__2_i_3_n_0\
    );
\stateReg1_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[25]\,
      I1 => \waitCount_reg_n_0_[24]\,
      O => \stateReg1_carry__2_i_4_n_0\
    );
stateReg1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[5]\,
      I1 => \waitCount_reg_n_0_[4]\,
      O => stateReg1_carry_i_1_n_0
    );
stateReg1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[3]\,
      I1 => \waitCount_reg_n_0_[2]\,
      O => stateReg1_carry_i_2_n_0
    );
stateReg1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \waitCount_reg_n_0_[0]\,
      I1 => \waitCount_reg_n_0_[1]\,
      O => stateReg1_carry_i_3_n_0
    );
stateReg1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[6]\,
      I1 => \waitCount_reg_n_0_[7]\,
      O => stateReg1_carry_i_4_n_0
    );
stateReg1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg_n_0_[4]\,
      I1 => \waitCount_reg_n_0_[5]\,
      O => stateReg1_carry_i_5_n_0
    );
stateReg1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[2]\,
      I1 => \waitCount_reg_n_0_[3]\,
      O => stateReg1_carry_i_6_n_0
    );
stateReg1_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \waitCount_reg_n_0_[1]\,
      I1 => \waitCount_reg_n_0_[0]\,
      O => stateReg1_carry_i_7_n_0
    );
\stateReg1_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stateReg1_inferred__0/i__carry_n_0\,
      CO(2) => \stateReg1_inferred__0/i__carry_n_1\,
      CO(1) => \stateReg1_inferred__0/i__carry_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__4_n_0\,
      DI(2) => \i__carry_i_2__5_n_0\,
      DI(1) => '0',
      DI(0) => \i__carry_i_3__4_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_4_n_0\,
      S(2) => \i__carry_i_5__2_n_0\,
      S(1) => \i__carry_i_6__4_n_0\,
      S(0) => \i__carry_i_7__1_n_0\
    );
\stateReg1_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__0/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__0/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__0/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__0/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i__carry__0_i_1__1_n_0\,
      DI(0) => \i__carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_3_n_0\,
      S(2) => \i__carry__0_i_4_n_0\,
      S(1) => \i__carry__0_i_5__1_n_0\,
      S(0) => \i__carry__0_i_6_n_0\
    );
\stateReg1_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__0/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__0/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__0/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__0/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_1_n_0\,
      S(2) => \i__carry__1_i_2_n_0\,
      S(1) => \i__carry__1_i_3_n_0\,
      S(0) => \i__carry__1_i_4_n_0\
    );
\stateReg1_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__0/i__carry__1_n_0\,
      CO(3) => \stateReg1_inferred__0/i__carry__2_n_0\,
      CO(2) => \stateReg1_inferred__0/i__carry__2_n_1\,
      CO(1) => \stateReg1_inferred__0/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \waitCount_reg_n_0_[31]\,
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__2_i_1_n_0\,
      S(2) => \i__carry__2_i_2_n_0\,
      S(1) => \i__carry__2_i_3_n_0\,
      S(0) => \i__carry__2_i_4_n_0\
    );
\stateReg1_inferred__2/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stateReg1_inferred__2/i__carry_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__3_n_0\,
      DI(2 downto 1) => B"00",
      DI(0) => \i__carry_i_2__3_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3__3_n_0\,
      S(2) => \i__carry_i_4__4_n_0\,
      S(1) => \i__carry_i_5__3_n_0\,
      S(0) => \i__carry_i_6__3_n_0\
    );
\stateReg1_inferred__2/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__2/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__2/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i__carry__0_i_1_n_0\,
      DI(0) => \i__carry__0_i_2__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_3__0_n_0\,
      S(2) => \i__carry__0_i_4__0_n_0\,
      S(1) => \i__carry__0_i_5_n_0\,
      S(0) => \i__carry__0_i_6__0_n_0\
    );
\stateReg1_inferred__2/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__2/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__2/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_1__0_n_0\,
      S(2) => \i__carry__1_i_2__0_n_0\,
      S(1) => \i__carry__1_i_3__0_n_0\,
      S(0) => \i__carry__1_i_4__0_n_0\
    );
\stateReg1_inferred__2/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__2/i__carry__1_n_0\,
      CO(3) => \stateReg1_inferred__2/i__carry__2_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry__2_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \waitCount_reg_n_0_[31]\,
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__2_i_1__0_n_0\,
      S(2) => \i__carry__2_i_2__0_n_0\,
      S(1) => \i__carry__2_i_3__0_n_0\,
      S(0) => \i__carry__2_i_4__0_n_0\
    );
\stateReg1_inferred__3/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stateReg1_inferred__3/i__carry_n_0\,
      CO(2) => \stateReg1_inferred__3/i__carry_n_1\,
      CO(1) => \stateReg1_inferred__3/i__carry_n_2\,
      CO(0) => \stateReg1_inferred__3/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i__carry_i_1__5_n_0\,
      DI(0) => \i__carry_i_2__4_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__3/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3__5_n_0\,
      S(2) => \i__carry_i_4__5_n_0\,
      S(1) => \i__carry_i_5__4_n_0\,
      S(0) => \i__carry_i_6_n_0\
    );
\stateReg1_inferred__3/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__3/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__3/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__3/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__3/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__3/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \i__carry__0_i_1__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__3/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_2__1_n_0\,
      S(2) => \i__carry__0_i_3__1_n_0\,
      S(1) => \i__carry__0_i_4__1_n_0\,
      S(0) => \i__carry__0_i_5__0_n_0\
    );
\stateReg1_inferred__3/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__3/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__3/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__3/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__3/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__3/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_stateReg1_inferred__3/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_1__1_n_0\,
      S(2) => \i__carry__1_i_2__1_n_0\,
      S(1) => \i__carry__1_i_3__1_n_0\,
      S(0) => \i__carry__1_i_4__1_n_0\
    );
\stateReg1_inferred__3/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__3/i__carry__1_n_0\,
      CO(3) => \NLW_stateReg1_inferred__3/i__carry__2_CO_UNCONNECTED\(3),
      CO(2) => \stateReg1_inferred__3/i__carry__2_n_1\,
      CO(1) => \stateReg1_inferred__3/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__3/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \waitCount_reg_n_0_[31]\,
      DI(1 downto 0) => B"00",
      O(3 downto 0) => \NLW_stateReg1_inferred__3/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \i__carry__2_i_1__1_n_0\,
      S(1) => \i__carry__2_i_2__1_n_0\,
      S(0) => \i__carry__2_i_3__1_n_0\
    );
\stateReg1_inferred__5/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stateReg1_inferred__5/i__carry_n_0\,
      CO(2) => \stateReg1_inferred__5/i__carry_n_1\,
      CO(1) => \stateReg1_inferred__5/i__carry_n_2\,
      CO(0) => \stateReg1_inferred__5/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__5/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6__0_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\stateReg1_inferred__5/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__5/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__5/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__5/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__5/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__5/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__0_n_0\,
      DI(2) => '0',
      DI(1) => \i__carry_i_2__0_n_0\,
      DI(0) => \i__carry_i_3__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__5/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_4__1_n_0\,
      S(2) => \i__carry_i_5__0_n_0\,
      S(1) => \i__carry_i_6__1_n_0\,
      S(0) => \i__carry_i_7__0_n_0\
    );
\stateReg1_inferred__5/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__5/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__5/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__5/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__5/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__5/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i__carry_i_1__1_n_0\,
      DI(0) => \i__carry_i_2__1_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__5/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3__1_n_0\,
      S(2) => \i__carry_i_4__2_n_0\,
      S(1) => \i__carry_i_5__1_n_0\,
      S(0) => \i__carry_i_6__2_n_0\
    );
\stateReg1_inferred__5/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__5/i__carry__1_n_0\,
      CO(3) => \stateReg1_inferred__5/i__carry__2_n_0\,
      CO(2) => \stateReg1_inferred__5/i__carry__2_n_1\,
      CO(1) => \stateReg1_inferred__5/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__5/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => pollCount_reg(31),
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_stateReg1_inferred__5/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_1__2_n_0\,
      S(2) => \i__carry_i_2__2_n_0\,
      S(1) => \i__carry_i_3__2_n_0\,
      S(0) => \i__carry_i_4__3_n_0\
    );
triggerPrevReg_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_0_in,
      I1 => leftPulseReg_i_4_n_0,
      O => triggerPrevReg_i_1_n_0
    );
triggerPrevReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => triggerPrevReg,
      D => triggerPrevReg_i_1_n_0,
      Q => triggerPrevReg_reg_n_0,
      R => rst
    );
triggerPulseReg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => leftPulseReg_i_4_n_0,
      I1 => p_0_in,
      I2 => triggerPrevReg,
      I3 => triggerPrevReg_reg_n_0,
      O => triggerPulseReg
    );
triggerPulseReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => triggerPulseReg,
      Q => trigger_btn,
      R => rst
    );
\txByteReg[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01FF0100"
    )
        port map (
      I0 => \byteIndexReg_reg_n_0_[2]\,
      I1 => \byteIndexReg_reg_n_0_[1]\,
      I2 => \byteIndexReg_reg_n_0_[0]\,
      I3 => txByteReg(0),
      I4 => \txByteReg_reg_n_0_[6]\,
      O => \txByteReg[6]_i_1_n_0\
    );
\txByteReg[6]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(0),
      I2 => stateReg(1),
      I3 => stateReg(2),
      O => txByteReg(0)
    );
\txByteReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \txByteReg[6]_i_1_n_0\,
      Q => \txByteReg_reg_n_0_[6]\,
      R => rst
    );
\waitCount[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \waitCount_reg_n_0_[0]\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[0]_i_1_n_0\
    );
\waitCount[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[12]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[10]_i_1_n_0\
    );
\waitCount[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[12]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[11]_i_1_n_0\
    );
\waitCount[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[12]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[12]_i_1_n_0\
    );
\waitCount[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[16]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[13]_i_1_n_0\
    );
\waitCount[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[16]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[14]_i_1_n_0\
    );
\waitCount[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[16]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[15]_i_1_n_0\
    );
\waitCount[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[16]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[16]_i_1_n_0\
    );
\waitCount[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[20]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[17]_i_1_n_0\
    );
\waitCount[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[20]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[18]_i_1_n_0\
    );
\waitCount[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[20]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[19]_i_1_n_0\
    );
\waitCount[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[4]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[1]_i_1_n_0\
    );
\waitCount[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[20]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[20]_i_1_n_0\
    );
\waitCount[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[24]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[21]_i_1_n_0\
    );
\waitCount[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[24]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[22]_i_1_n_0\
    );
\waitCount[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[24]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[23]_i_1_n_0\
    );
\waitCount[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[24]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[24]_i_1_n_0\
    );
\waitCount[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[28]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[25]_i_1_n_0\
    );
\waitCount[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[28]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[26]_i_1_n_0\
    );
\waitCount[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[28]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[27]_i_1_n_0\
    );
\waitCount[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[28]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[28]_i_1_n_0\
    );
\waitCount[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[31]_i_3_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[29]_i_1_n_0\
    );
\waitCount[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[4]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[2]_i_1_n_0\
    );
\waitCount[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[31]_i_3_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[30]_i_1_n_0\
    );
\waitCount[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0300FDFF"
    )
        port map (
      I0 => \stateReg1_inferred__5/i__carry__2_n_0\,
      I1 => stateReg(1),
      I2 => stateReg(2),
      I3 => stateReg(0),
      I4 => stateReg(3),
      O => \waitCount[31]_i_1_n_0\
    );
\waitCount[31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[31]_i_3_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[31]_i_2_n_0\
    );
\waitCount[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222220222222"
    )
        port map (
      I0 => \waitCount[31]_i_5_n_0\,
      I1 => \waitCount[31]_i_6_n_0\,
      I2 => stateReg(1),
      I3 => stateReg(2),
      I4 => sclkReg_reg_i_2_n_0,
      I5 => stateReg(3),
      O => \waitCount[31]_i_4_n_0\
    );
\waitCount[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3F5FFF0F3F5FFFFF"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_0\,
      I1 => \stateReg1_inferred__3/i__carry__2_n_1\,
      I2 => \waitCount[31]_i_7_n_0\,
      I3 => stateReg(0),
      I4 => stateReg(2),
      I5 => \stateReg1_inferred__0/i__carry__2_n_0\,
      O => \waitCount[31]_i_5_n_0\
    );
\waitCount[31]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1000111110001000"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(2),
      I2 => \FSM_sequential_stateReg_reg[3]_i_4_n_0\,
      I3 => stateReg(3),
      I4 => stateReg(0),
      I5 => \stateReg1_carry__2_n_0\,
      O => \waitCount[31]_i_6_n_0\
    );
\waitCount[31]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(3),
      O => \waitCount[31]_i_7_n_0\
    );
\waitCount[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[4]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[3]_i_1_n_0\
    );
\waitCount[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[4]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[4]_i_1_n_0\
    );
\waitCount[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[8]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[5]_i_1_n_0\
    );
\waitCount[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[8]_i_2_n_6\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[6]_i_1_n_0\
    );
\waitCount[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[8]_i_2_n_5\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[7]_i_1_n_0\
    );
\waitCount[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[8]_i_2_n_4\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[8]_i_1_n_0\
    );
\waitCount[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \waitCount_reg[12]_i_2_n_7\,
      I1 => \waitCount[31]_i_4_n_0\,
      O => \waitCount[9]_i_1_n_0\
    );
\waitCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[0]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[0]\,
      R => rst
    );
\waitCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[10]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[10]\,
      R => rst
    );
\waitCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[11]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[11]\,
      R => rst
    );
\waitCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[12]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[12]\,
      R => rst
    );
\waitCount_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[8]_i_2_n_0\,
      CO(3) => \waitCount_reg[12]_i_2_n_0\,
      CO(2) => \waitCount_reg[12]_i_2_n_1\,
      CO(1) => \waitCount_reg[12]_i_2_n_2\,
      CO(0) => \waitCount_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[12]_i_2_n_4\,
      O(2) => \waitCount_reg[12]_i_2_n_5\,
      O(1) => \waitCount_reg[12]_i_2_n_6\,
      O(0) => \waitCount_reg[12]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[12]\,
      S(2) => \waitCount_reg_n_0_[11]\,
      S(1) => \waitCount_reg_n_0_[10]\,
      S(0) => \waitCount_reg_n_0_[9]\
    );
\waitCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[13]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[13]\,
      R => rst
    );
\waitCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[14]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[14]\,
      R => rst
    );
\waitCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[15]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[15]\,
      R => rst
    );
\waitCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[16]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[16]\,
      R => rst
    );
\waitCount_reg[16]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[12]_i_2_n_0\,
      CO(3) => \waitCount_reg[16]_i_2_n_0\,
      CO(2) => \waitCount_reg[16]_i_2_n_1\,
      CO(1) => \waitCount_reg[16]_i_2_n_2\,
      CO(0) => \waitCount_reg[16]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[16]_i_2_n_4\,
      O(2) => \waitCount_reg[16]_i_2_n_5\,
      O(1) => \waitCount_reg[16]_i_2_n_6\,
      O(0) => \waitCount_reg[16]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[16]\,
      S(2) => \waitCount_reg_n_0_[15]\,
      S(1) => \waitCount_reg_n_0_[14]\,
      S(0) => \waitCount_reg_n_0_[13]\
    );
\waitCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[17]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[17]\,
      R => rst
    );
\waitCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[18]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[18]\,
      R => rst
    );
\waitCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[19]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[19]\,
      R => rst
    );
\waitCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[1]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[1]\,
      R => rst
    );
\waitCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[20]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[20]\,
      R => rst
    );
\waitCount_reg[20]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[16]_i_2_n_0\,
      CO(3) => \waitCount_reg[20]_i_2_n_0\,
      CO(2) => \waitCount_reg[20]_i_2_n_1\,
      CO(1) => \waitCount_reg[20]_i_2_n_2\,
      CO(0) => \waitCount_reg[20]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[20]_i_2_n_4\,
      O(2) => \waitCount_reg[20]_i_2_n_5\,
      O(1) => \waitCount_reg[20]_i_2_n_6\,
      O(0) => \waitCount_reg[20]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[20]\,
      S(2) => \waitCount_reg_n_0_[19]\,
      S(1) => \waitCount_reg_n_0_[18]\,
      S(0) => \waitCount_reg_n_0_[17]\
    );
\waitCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[21]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[21]\,
      R => rst
    );
\waitCount_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[22]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[22]\,
      R => rst
    );
\waitCount_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[23]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[23]\,
      R => rst
    );
\waitCount_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[24]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[24]\,
      R => rst
    );
\waitCount_reg[24]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[20]_i_2_n_0\,
      CO(3) => \waitCount_reg[24]_i_2_n_0\,
      CO(2) => \waitCount_reg[24]_i_2_n_1\,
      CO(1) => \waitCount_reg[24]_i_2_n_2\,
      CO(0) => \waitCount_reg[24]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[24]_i_2_n_4\,
      O(2) => \waitCount_reg[24]_i_2_n_5\,
      O(1) => \waitCount_reg[24]_i_2_n_6\,
      O(0) => \waitCount_reg[24]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[24]\,
      S(2) => \waitCount_reg_n_0_[23]\,
      S(1) => \waitCount_reg_n_0_[22]\,
      S(0) => \waitCount_reg_n_0_[21]\
    );
\waitCount_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[25]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[25]\,
      R => rst
    );
\waitCount_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[26]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[26]\,
      R => rst
    );
\waitCount_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[27]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[27]\,
      R => rst
    );
\waitCount_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[28]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[28]\,
      R => rst
    );
\waitCount_reg[28]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[24]_i_2_n_0\,
      CO(3) => \waitCount_reg[28]_i_2_n_0\,
      CO(2) => \waitCount_reg[28]_i_2_n_1\,
      CO(1) => \waitCount_reg[28]_i_2_n_2\,
      CO(0) => \waitCount_reg[28]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[28]_i_2_n_4\,
      O(2) => \waitCount_reg[28]_i_2_n_5\,
      O(1) => \waitCount_reg[28]_i_2_n_6\,
      O(0) => \waitCount_reg[28]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[28]\,
      S(2) => \waitCount_reg_n_0_[27]\,
      S(1) => \waitCount_reg_n_0_[26]\,
      S(0) => \waitCount_reg_n_0_[25]\
    );
\waitCount_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[29]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[29]\,
      R => rst
    );
\waitCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[2]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[2]\,
      R => rst
    );
\waitCount_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[30]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[30]\,
      R => rst
    );
\waitCount_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[31]_i_2_n_0\,
      Q => \waitCount_reg_n_0_[31]\,
      R => rst
    );
\waitCount_reg[31]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[28]_i_2_n_0\,
      CO(3 downto 2) => \NLW_waitCount_reg[31]_i_3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \waitCount_reg[31]_i_3_n_2\,
      CO(0) => \waitCount_reg[31]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_waitCount_reg[31]_i_3_O_UNCONNECTED\(3),
      O(2) => \waitCount_reg[31]_i_3_n_5\,
      O(1) => \waitCount_reg[31]_i_3_n_6\,
      O(0) => \waitCount_reg[31]_i_3_n_7\,
      S(3) => '0',
      S(2) => \waitCount_reg_n_0_[31]\,
      S(1) => \waitCount_reg_n_0_[30]\,
      S(0) => \waitCount_reg_n_0_[29]\
    );
\waitCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[3]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[3]\,
      R => rst
    );
\waitCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[4]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[4]\,
      R => rst
    );
\waitCount_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \waitCount_reg[4]_i_2_n_0\,
      CO(2) => \waitCount_reg[4]_i_2_n_1\,
      CO(1) => \waitCount_reg[4]_i_2_n_2\,
      CO(0) => \waitCount_reg[4]_i_2_n_3\,
      CYINIT => \waitCount_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[4]_i_2_n_4\,
      O(2) => \waitCount_reg[4]_i_2_n_5\,
      O(1) => \waitCount_reg[4]_i_2_n_6\,
      O(0) => \waitCount_reg[4]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[4]\,
      S(2) => \waitCount_reg_n_0_[3]\,
      S(1) => \waitCount_reg_n_0_[2]\,
      S(0) => \waitCount_reg_n_0_[1]\
    );
\waitCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[5]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[5]\,
      R => rst
    );
\waitCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[6]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[6]\,
      R => rst
    );
\waitCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[7]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[7]\,
      R => rst
    );
\waitCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[8]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[8]\,
      R => rst
    );
\waitCount_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[4]_i_2_n_0\,
      CO(3) => \waitCount_reg[8]_i_2_n_0\,
      CO(2) => \waitCount_reg[8]_i_2_n_1\,
      CO(1) => \waitCount_reg[8]_i_2_n_2\,
      CO(0) => \waitCount_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \waitCount_reg[8]_i_2_n_4\,
      O(2) => \waitCount_reg[8]_i_2_n_5\,
      O(1) => \waitCount_reg[8]_i_2_n_6\,
      O(0) => \waitCount_reg[8]_i_2_n_7\,
      S(3) => \waitCount_reg_n_0_[8]\,
      S(2) => \waitCount_reg_n_0_[7]\,
      S(1) => \waitCount_reg_n_0_[6]\,
      S(0) => \waitCount_reg_n_0_[5]\
    );
\waitCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[9]_i_1_n_0\,
      Q => \waitCount_reg_n_0_[9]\,
      R => rst
    );
\xValueReg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01000000"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(2),
      I2 => stateReg(1),
      I3 => stateReg(3),
      I4 => leftPulseReg_i_4_n_0,
      O => xValueReg(0)
    );
\xValueReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][0]\,
      Q => raw_x(0),
      R => rst
    );
\xValueReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][1]\,
      Q => raw_x(1),
      R => rst
    );
\xValueReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][2]\,
      Q => raw_x(2),
      R => rst
    );
\xValueReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][3]\,
      Q => raw_x(3),
      R => rst
    );
\xValueReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][4]\,
      Q => raw_x(4),
      R => rst
    );
\xValueReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][5]\,
      Q => raw_x(5),
      R => rst
    );
\xValueReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][6]\,
      Q => raw_x(6),
      R => rst
    );
\xValueReg_reg[7]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[5][7]\,
      Q => raw_x(7),
      S => rst
    );
\yValueReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][0]\,
      Q => raw_y(0),
      R => rst
    );
\yValueReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][1]\,
      Q => raw_y(1),
      R => rst
    );
\yValueReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][2]\,
      Q => raw_y(2),
      R => rst
    );
\yValueReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][3]\,
      Q => raw_y(3),
      R => rst
    );
\yValueReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][4]\,
      Q => raw_y(4),
      R => rst
    );
\yValueReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][5]\,
      Q => raw_y(5),
      R => rst
    );
\yValueReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][6]\,
      Q => raw_y(6),
      R => rst
    );
\yValueReg_reg[7]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => \rxBytesReg_reg_n_0_[6][7]\,
      Q => raw_y(7),
      S => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_jstk2_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    jstk_cs : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    jstk_miso : in STD_LOGIC;
    move_left : out STD_LOGIC;
    move_right : out STD_LOGIC;
    center_btn : out STD_LOGIC;
    trigger_btn : out STD_LOGIC;
    raw_x : out STD_LOGIC_VECTOR ( 7 downto 0 );
    raw_y : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of tetris_game_tetris_jstk2_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_jstk2_0_0 : entity is "tetris_game_tetris_jstk2_0_0,tetris_jstk2,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_jstk2_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_jstk2_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of tetris_game_tetris_jstk2_0_0 : entity is "tetris_jstk2,Vivado 2025.2";
end tetris_game_tetris_jstk2_0_0;

architecture STRUCTURE of tetris_game_tetris_jstk2_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.tetris_game_tetris_jstk2_0_0_tetris_jstk2
     port map (
      center_btn => center_btn,
      clk => clk,
      jstk_cs => jstk_cs,
      jstk_miso => jstk_miso,
      jstk_mosi => jstk_mosi,
      jstk_sclk => jstk_sclk,
      move_left => move_left,
      move_right => move_right,
      raw_x(7 downto 0) => raw_x(7 downto 0),
      raw_y(7 downto 0) => raw_y(7 downto 0),
      rst => rst,
      trigger_btn => trigger_btn
    );
end STRUCTURE;
