-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Fri May  1 19:53:14 2026
-- Host        : Nexus running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/abill/Desktop/Code
--               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_oled_0_1/tetris_game_tetris_oled_0_1_sim_netlist.vhdl}
-- Design      : tetris_game_tetris_oled_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_oled_0_1_tetris_oled is
  port (
    oled_vddc : out STD_LOGIC;
    oled_sdin : out STD_LOGIC;
    oled_cs : out STD_LOGIC;
    oled_sclk : out STD_LOGIC;
    oled_dc : out STD_LOGIC;
    oled_res : out STD_LOGIC;
    oled_vbatc : out STD_LOGIC;
    rst : in STD_LOGIC;
    clk : in STD_LOGIC;
    state_code : in STD_LOGIC_VECTOR ( 2 downto 0 );
    hold_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next1_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next2_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next3_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    level_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    lines_in : in STD_LOGIC_VECTOR ( 9 downto 0 );
    last_score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    high_score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    menu_sel : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_oled_0_1_tetris_oled : entity is "tetris_oled";
end tetris_game_tetris_oled_0_1_tetris_oled;

architecture STRUCTURE of tetris_game_tetris_oled_0_1_tetris_oled is
  signal \FSM_onehot_spiStateReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_spiStateReg[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_spiStateReg[3]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_spiStateReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_spiStateReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_spiStateReg_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_spiStateReg_reg_n_0_[3]\ : STD_LOGIC;
  signal \FSM_sequential_convertTarget[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_convertTarget[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_convertTarget[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[0]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_sequential_stateReg[4]_i_8_n_0\ : STD_LOGIC;
  signal byteIndex : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \byteIndex[1]_i_2_n_0\ : STD_LOGIC;
  signal \byteIndex[2]_i_2_n_0\ : STD_LOGIC;
  signal \byteIndex[3]_i_2_n_0\ : STD_LOGIC;
  signal \byteIndex[4]_i_2_n_0\ : STD_LOGIC;
  signal \byteIndex[5]_i_2_n_0\ : STD_LOGIC;
  signal \byteIndex[6]_i_1_n_0\ : STD_LOGIC;
  signal \byteIndex[6]_i_3_n_0\ : STD_LOGIC;
  signal \byteIndex[6]_i_4_n_0\ : STD_LOGIC;
  signal \byteIndex[6]_i_5_n_0\ : STD_LOGIC;
  signal \byteIndex[6]_i_6_n_0\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[0]\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[1]\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[2]\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[3]\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[4]\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[5]\ : STD_LOGIC;
  signal \byteIndex_reg_n_0_[6]\ : STD_LOGIC;
  signal \ch1__0\ : STD_LOGIC;
  signal charColumn : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \charColumn[0]_i_2_n_0\ : STD_LOGIC;
  signal \charColumn[1]_i_2_n_0\ : STD_LOGIC;
  signal \charColumn[2]_i_2_n_0\ : STD_LOGIC;
  signal \charColumn_reg_n_0_[0]\ : STD_LOGIC;
  signal \charColumn_reg_n_0_[1]\ : STD_LOGIC;
  signal \charColumn_reg_n_0_[2]\ : STD_LOGIC;
  signal charIndex : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \charIndex[0]_i_2_n_0\ : STD_LOGIC;
  signal \charIndex[1]_i_2_n_0\ : STD_LOGIC;
  signal \charIndex[2]_i_2_n_0\ : STD_LOGIC;
  signal \charIndex[3]_i_2_n_0\ : STD_LOGIC;
  signal \charIndex[4]_i_1_n_0\ : STD_LOGIC;
  signal \charIndex[4]_i_3_n_0\ : STD_LOGIC;
  signal \charIndex[4]_i_4_n_0\ : STD_LOGIC;
  signal \charIndex[4]_i_5_n_0\ : STD_LOGIC;
  signal \charIndex_reg_n_0_[0]\ : STD_LOGIC;
  signal \charIndex_reg_n_0_[1]\ : STD_LOGIC;
  signal \charIndex_reg_n_0_[2]\ : STD_LOGIC;
  signal \charIndex_reg_n_0_[3]\ : STD_LOGIC;
  signal \charIndex_reg_n_0_[4]\ : STD_LOGIC;
  signal convertBcd : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \convertBcd[10]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[11]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[12]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[19]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[1]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[2]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[3]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[4]_i_1_n_0\ : STD_LOGIC;
  signal \convertBcd[9]_i_1_n_0\ : STD_LOGIC;
  signal convertBin0_in : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal \convertBin[0]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[0]_i_2_n_0\ : STD_LOGIC;
  signal \convertBin[10]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[11]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[12]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[13]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[14]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[15]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[1]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[2]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[3]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[4]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[5]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[6]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[7]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[8]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin[9]_i_1_n_0\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[0]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[10]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[11]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[12]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[13]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[14]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[15]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[1]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[2]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[3]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[4]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[5]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[6]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[7]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[8]\ : STD_LOGIC;
  signal \convertBin_reg_n_0_[9]\ : STD_LOGIC;
  signal \convertBitCount[2]_i_1_n_0\ : STD_LOGIC;
  signal \convertBitCount[3]_i_1_n_0\ : STD_LOGIC;
  signal convertBitCount_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal convertState : STD_LOGIC;
  signal convertState_i_1_n_0 : STD_LOGIC;
  signal \convertTarget__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal data0 : STD_LOGIC_VECTOR ( 4 to 4 );
  signal dataByteReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \dataByteReg[0]_i_2_n_0\ : STD_LOGIC;
  signal \dataByteReg[0]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[0]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg[0]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg[0]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[0]_i_7_n_0\ : STD_LOGIC;
  signal \dataByteReg[1]_i_2_n_0\ : STD_LOGIC;
  signal \dataByteReg[1]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[1]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg[1]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg[1]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_10_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_2_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_7_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_8_n_0\ : STD_LOGIC;
  signal \dataByteReg[2]_i_9_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_10_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_11_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_7_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_8_n_0\ : STD_LOGIC;
  signal \dataByteReg[3]_i_9_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_10_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_11_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_7_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_8_n_0\ : STD_LOGIC;
  signal \dataByteReg[4]_i_9_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_2_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_7_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_8_n_0\ : STD_LOGIC;
  signal \dataByteReg[5]_i_9_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_100_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_101_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_102_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_103_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_105_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_106_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_107_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_108_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_109_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_10_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_110_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_111_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_113_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_114_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_115_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_116_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_117_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_118_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_119_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_11_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_120_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_121_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_122_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_123_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_124_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_125_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_126_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_127_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_128_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_129_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_12_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_130_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_132_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_133_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_134_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_135_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_136_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_137_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_138_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_139_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_13_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_140_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_141_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_142_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_143_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_145_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_146_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_147_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_148_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_149_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_14_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_150_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_151_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_152_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_153_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_154_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_155_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_156_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_157_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_158_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_159_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_15_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_160_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_161_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_162_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_163_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_164_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_165_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_166_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_167_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_168_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_169_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_170_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_171_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_172_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_173_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_174_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_175_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_176_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_177_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_178_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_179_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_17_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_180_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_181_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_182_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_183_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_184_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_185_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_186_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_187_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_188_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_189_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_18_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_190_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_19_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_20_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_22_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_23_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_24_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_25_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_26_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_27_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_28_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_29_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_30_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_31_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_33_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_34_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_35_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_38_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_3_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_40_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_41_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_42_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_43_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_44_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_45_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_46_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_47_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_48_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_49_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_50_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_51_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_52_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_54_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_55_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_56_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_59_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_60_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_62_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_63_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_64_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_65_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_66_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_67_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_68_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_6_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_70_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_72_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_74_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_75_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_76_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_77_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_78_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_79_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_7_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_80_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_81_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_83_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_84_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_85_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_86_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_87_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_88_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_89_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_90_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_92_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_93_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_94_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_95_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_96_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_97_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_98_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_99_n_0\ : STD_LOGIC;
  signal \dataByteReg[6]_i_9_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[3]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[3]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[4]_i_4_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[4]_i_5_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_104_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_112_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_131_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_144_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_16_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_37_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_58_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_69_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_71_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_73_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg[6]_i_91_n_0\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[2]\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[3]\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[4]\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[5]\ : STD_LOGIC;
  signal \dataByteReg_reg_n_0_[6]\ : STD_LOGIC;
  signal dataCommandReg_i_1_n_0 : STD_LOGIC;
  signal g0_b0_n_0 : STD_LOGIC;
  signal g0_b1_n_0 : STD_LOGIC;
  signal g0_b2_n_0 : STD_LOGIC;
  signal g0_b3_n_0 : STD_LOGIC;
  signal g0_b4_n_0 : STD_LOGIC;
  signal g0_b5_n_0 : STD_LOGIC;
  signal g0_b6_n_0 : STD_LOGIC;
  signal g0_b7_n_0 : STD_LOGIC;
  signal \highDigitsReg[4]_21\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \highDigitsReg_reg[0]_9\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \highDigitsReg_reg[1]_10\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \highDigitsReg_reg[2]_11\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \highDigitsReg_reg[3]_12\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \highDigitsReg_reg[4]_13\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal holdKind : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal holdKindDisplay : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \i__carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_5__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_6__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal in29 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal initIndex : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \initIndex[4]_i_1_n_0\ : STD_LOGIC;
  signal \initIndex[4]_i_3_n_0\ : STD_LOGIC;
  signal \initIndex[4]_i_4_n_0\ : STD_LOGIC;
  signal \initIndex[4]_i_5_n_0\ : STD_LOGIC;
  signal \initIndex_reg_n_0_[0]\ : STD_LOGIC;
  signal \initIndex_reg_n_0_[1]\ : STD_LOGIC;
  signal \initIndex_reg_n_0_[2]\ : STD_LOGIC;
  signal \initIndex_reg_n_0_[3]\ : STD_LOGIC;
  signal \initIndex_reg_n_0_[4]\ : STD_LOGIC;
  signal \lastDigitsReg[4]_22\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \lastDigitsReg_reg[0]_14\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lastDigitsReg_reg[1]_15\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lastDigitsReg_reg[2]_16\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lastDigitsReg_reg[3]_17\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lastDigitsReg_reg[4]_18\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal levelDisplay : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lineDigitsReg[4]_20\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \lineDigitsReg_reg[1]_0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lineDigitsReg_reg[2]_1\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lineDigitsReg_reg[3]_2\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \lineDigitsReg_reg[4]_3\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal menuSel : STD_LOGIC;
  signal next1Kind : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal next2Kind : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal next3Kind : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal oledResetReg_i_1_n_0 : STD_LOGIC;
  signal oledVbatReg_i_1_n_0 : STD_LOGIC;
  signal oledVbatReg_i_2_n_0 : STD_LOGIC;
  signal oledVddReg_i_1_n_0 : STD_LOGIC;
  signal oled_byte : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \oled_byte1__3\ : STD_LOGIC;
  signal \^oled_cs\ : STD_LOGIC;
  signal \^oled_dc\ : STD_LOGIC;
  signal \^oled_res\ : STD_LOGIC;
  signal \^oled_sclk\ : STD_LOGIC;
  signal \^oled_vbatc\ : STD_LOGIC;
  signal \^oled_vddc\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \p_0_out__0\ : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \pageIndex[0]_i_1_n_0\ : STD_LOGIC;
  signal \pageIndex[1]_i_1_n_0\ : STD_LOGIC;
  signal \pageIndex[1]_i_2_n_0\ : STD_LOGIC;
  signal \pageIndex[1]_i_3_n_0\ : STD_LOGIC;
  signal refreshCount : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal refreshCount0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \refreshCount[0]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[10]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[11]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[12]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[13]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[14]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[15]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[16]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[17]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[18]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[19]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[1]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[20]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[21]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[22]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[23]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[24]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[25]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[26]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[27]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[28]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[29]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[2]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[30]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[31]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[31]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount[3]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[4]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[5]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[6]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[7]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[8]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount[9]_i_1_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[16]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[16]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[16]_i_2_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[20]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[20]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[20]_i_2_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[24]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[24]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[24]_i_2_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[28]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[28]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[28]_i_2_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[31]_i_3_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[31]_i_3_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \refreshCount_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \refreshCount_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \refreshCount_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \refreshCount_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \scoreDigitsReg[4]_19\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \scoreDigitsReg_reg[0]_4\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \scoreDigitsReg_reg[1]_5\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \scoreDigitsReg_reg[2]_6\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \scoreDigitsReg_reg[3]_7\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \scoreDigitsReg_reg[4]_8\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \spiBitReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \spiBitReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \spiBitReg[2]_i_1_n_0\ : STD_LOGIC;
  signal \spiBitReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \spiBitReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \spiBitReg_reg_n_0_[2]\ : STD_LOGIC;
  signal spiBusy_reg_n_0 : STD_LOGIC;
  signal spiClockReg_i_1_n_0 : STD_LOGIC;
  signal spiCountReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \spiCountReg0_carry__0_n_0\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_1\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_4\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__0_n_7\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_0\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_1\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_4\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__1_n_7\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_0\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_1\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_4\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__2_n_7\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_0\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_1\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_4\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__3_n_7\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_0\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_1\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_4\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__4_n_7\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_0\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_1\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_4\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__5_n_7\ : STD_LOGIC;
  signal \spiCountReg0_carry__6_n_2\ : STD_LOGIC;
  signal \spiCountReg0_carry__6_n_3\ : STD_LOGIC;
  signal \spiCountReg0_carry__6_n_5\ : STD_LOGIC;
  signal \spiCountReg0_carry__6_n_6\ : STD_LOGIC;
  signal \spiCountReg0_carry__6_n_7\ : STD_LOGIC;
  signal spiCountReg0_carry_n_0 : STD_LOGIC;
  signal spiCountReg0_carry_n_1 : STD_LOGIC;
  signal spiCountReg0_carry_n_2 : STD_LOGIC;
  signal spiCountReg0_carry_n_3 : STD_LOGIC;
  signal spiCountReg0_carry_n_4 : STD_LOGIC;
  signal spiCountReg0_carry_n_5 : STD_LOGIC;
  signal spiCountReg0_carry_n_6 : STD_LOGIC;
  signal spiCountReg0_carry_n_7 : STD_LOGIC;
  signal \spiCountReg[0]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[10]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[11]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[12]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[13]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[14]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[15]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[16]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[17]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[18]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[19]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[1]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[20]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[21]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[22]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[23]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[24]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[25]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[26]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[27]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[28]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[29]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[2]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[30]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[31]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[3]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[4]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[5]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[6]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[7]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[8]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg[9]_i_1_n_0\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[10]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[11]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[12]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[13]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[14]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[15]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[16]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[17]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[18]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[19]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[20]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[21]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[22]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[23]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[24]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[25]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[26]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[27]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[28]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[29]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[2]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[30]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[31]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[3]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[4]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[5]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[6]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[7]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[8]\ : STD_LOGIC;
  signal \spiCountReg_reg_n_0_[9]\ : STD_LOGIC;
  signal spiCsReg_i_1_n_0 : STD_LOGIC;
  signal spiDataReg : STD_LOGIC;
  signal spiDataReg_i_2_n_0 : STD_LOGIC;
  signal spiDataReg_i_4_n_0 : STD_LOGIC;
  signal spiDataReg_i_5_n_0 : STD_LOGIC;
  signal spiDataReg_i_6_n_0 : STD_LOGIC;
  signal spiDataReg_reg_i_3_n_0 : STD_LOGIC;
  signal spiShiftReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \spiShiftReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[2]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[3]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[4]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[5]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[6]\ : STD_LOGIC;
  signal \spiShiftReg_reg_n_0_[7]\ : STD_LOGIC;
  signal spiStart : STD_LOGIC;
  signal spiStart_reg_n_0 : STD_LOGIC;
  signal \spiStateReg1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_n_1\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_n_2\ : STD_LOGIC;
  signal \spiStateReg1_carry__0_n_3\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_n_1\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_n_2\ : STD_LOGIC;
  signal \spiStateReg1_carry__1_n_3\ : STD_LOGIC;
  signal \spiStateReg1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \spiStateReg1_carry__2_n_1\ : STD_LOGIC;
  signal \spiStateReg1_carry__2_n_2\ : STD_LOGIC;
  signal \spiStateReg1_carry__2_n_3\ : STD_LOGIC;
  signal spiStateReg1_carry_i_1_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_i_2_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_i_3_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_i_4_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_i_5_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_i_6_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_n_0 : STD_LOGIC;
  signal spiStateReg1_carry_n_1 : STD_LOGIC;
  signal spiStateReg1_carry_n_2 : STD_LOGIC;
  signal spiStateReg1_carry_n_3 : STD_LOGIC;
  signal spiTx : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \spiTx[0]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[1]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[2]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[3]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[4]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[5]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[6]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[7]_i_1_n_0\ : STD_LOGIC;
  signal \spiTx[7]_i_2_n_0\ : STD_LOGIC;
  signal \spiTx_reg_n_0_[7]\ : STD_LOGIC;
  signal stateCode : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal stateReg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \stateReg1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_i_4_n_0\ : STD_LOGIC;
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
  signal \stateReg1_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_0\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_1\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_2\ : STD_LOGIC;
  signal \stateReg1_inferred__2/i__carry_n_3\ : STD_LOGIC;
  signal \stateReg__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal tempBcd : STD_LOGIC_VECTOR ( 18 downto 16 );
  signal tempBcd1_out : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal tempBcd3_out : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal waitCount : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \waitCount[0]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[0]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[10]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[10]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[11]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[11]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[12]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[12]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[13]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[13]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[14]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[14]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[15]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[15]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[16]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[16]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[17]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[17]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[18]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[18]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[19]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[19]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[1]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[1]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[20]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[20]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[21]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[21]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[22]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[22]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[23]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[23]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[24]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[24]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[25]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[25]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[26]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[26]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[27]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[27]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[28]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[28]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[29]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[29]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[2]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[2]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[30]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[30]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[31]_i_5_n_0\ : STD_LOGIC;
  signal \waitCount[3]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[3]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[4]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[4]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[5]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[5]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[6]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[6]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[7]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[7]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount[8]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[8]_i_3_n_0\ : STD_LOGIC;
  signal \waitCount[9]_i_1_n_0\ : STD_LOGIC;
  signal \waitCount[9]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[16]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[20]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[24]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[28]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_4_n_2\ : STD_LOGIC;
  signal \waitCount_reg[31]_i_4_n_3\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \waitCount_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \NLW_refreshCount_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_refreshCount_reg[31]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_spiCountReg0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_spiCountReg0_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_spiStateReg1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_spiStateReg1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_spiStateReg1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_spiStateReg1_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_spiStateReg1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_stateReg1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__0/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__1/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__1/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__1/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_stateReg1_inferred__1/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_inferred__2/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_waitCount_reg[31]_i_4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_waitCount_reg[31]_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_spiStateReg[1]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \FSM_onehot_spiStateReg[3]_i_2\ : label is "soft_lutpair23";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_spiStateReg_reg[0]\ : label is "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_spiStateReg_reg[1]\ : label is "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_spiStateReg_reg[2]\ : label is "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_spiStateReg_reg[3]\ : label is "spiidle:0001,spihigh:0100,spisetup:0010,spidone:1000";
  attribute SOFT_HLUTNM of \FSM_sequential_convertTarget[1]_i_2\ : label is "soft_lutpair24";
  attribute FSM_ENCODED_STATES of \FSM_sequential_convertTarget_reg[0]\ : label is "convertscore:00,convertlast:01,converthigh:10,convertlines:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_convertTarget_reg[1]\ : label is "convertscore:00,convertlast:01,converthigh:10,convertlines:11";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[1]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[2]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[3]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[4]_i_7\ : label is "soft_lutpair98";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[0]\ : label is "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[1]\ : label is "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[2]\ : label is "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[3]\ : label is "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[4]\ : label is "pagecmd0start:01110,datawaitdone:11101,datawaitbusy:11100,pagecmd0load:01101,idle:01100,pagecmd1waitbusy:10011,pagecmd1start:10010,initload:00011,pagecmd1load:10001,resethigh:00010,pagecmd0waitdone:10000,datastart:11011,dataload:11010,resetlow:00001,pagecmd2waitbusy:10111,displayonwaitdone:01011,pagecmd2start:10110,powerupwait:00000,displayonwaitbusy:01010,databuild:11001,pagecmd2waitdone:11000,vbatenablewait:00111,pagecmd2load:10101,initwaitdone:00110,pagecmd1waitdone:10100,displayonstart:01001,displayonload:01000,pagenext:11110,initwaitbusy:00101,pagecmd0waitbusy:01111,initstart:00100";
  attribute SOFT_HLUTNM of \byteIndex[1]_i_2\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \byteIndex[2]_i_2\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \byteIndex[3]_i_2\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \byteIndex[4]_i_2\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \byteIndex[6]_i_6\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \charColumn[0]_i_2\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \charColumn[1]_i_2\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \charColumn[2]_i_2\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \charIndex[0]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \charIndex[1]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \charIndex[2]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \charIndex[3]_i_2\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \charIndex[4]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \charIndex[4]_i_5\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \convertBcd[10]_i_1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \convertBcd[11]_i_1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \convertBcd[12]_i_1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \convertBcd[13]_i_1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \convertBcd[14]_i_1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \convertBcd[15]_i_1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \convertBcd[16]_i_1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \convertBcd[18]_i_1\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \convertBcd[19]_i_2\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \convertBcd[1]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \convertBcd[2]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \convertBcd[3]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \convertBcd[4]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \convertBcd[5]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \convertBcd[6]_i_1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \convertBcd[7]_i_1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \convertBcd[8]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \convertBcd[9]_i_1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \convertBin[10]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \convertBin[11]_i_1\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \convertBin[12]_i_1\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \convertBin[13]_i_1\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \convertBin[14]_i_1\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \convertBin[1]_i_1\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \convertBin[2]_i_1\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \convertBin[3]_i_1\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \convertBin[4]_i_1\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \convertBin[5]_i_1\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \convertBin[6]_i_1\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \convertBin[7]_i_1\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \convertBin[8]_i_1\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \convertBin[9]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \convertBitCount[0]_i_1\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of \convertBitCount[1]_i_1\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of \convertBitCount[2]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \convertBitCount[3]_i_2\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of convertState_i_1 : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \dataByteReg[2]_i_8\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_100\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_106\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_116\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_117\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_119\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_130\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_137\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_143\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_15\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_150\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_160\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_162\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_17\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_173\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_18\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_180\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_186\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_27\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_40\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_41\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_45\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_47\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_51\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_68\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_74\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_78\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_82\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_83\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_92\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_95\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \dataByteReg[6]_i_96\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of g0_b0 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of g0_b1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of g0_b2 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of g0_b3 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of g0_b4 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of g0_b5 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of g0_b6 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of g0_b7 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \initIndex[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \initIndex[2]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \initIndex[4]_i_3\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \initIndex[4]_i_4\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \initIndex[4]_i_5\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \refreshCount[0]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \refreshCount[10]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \refreshCount[11]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \refreshCount[12]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \refreshCount[13]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \refreshCount[14]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \refreshCount[15]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \refreshCount[16]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \refreshCount[17]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \refreshCount[18]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \refreshCount[19]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \refreshCount[1]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \refreshCount[20]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \refreshCount[21]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \refreshCount[22]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \refreshCount[23]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \refreshCount[24]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \refreshCount[25]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \refreshCount[26]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \refreshCount[27]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \refreshCount[28]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \refreshCount[29]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \refreshCount[2]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \refreshCount[30]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \refreshCount[31]_i_2\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \refreshCount[3]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \refreshCount[4]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \refreshCount[5]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \refreshCount[6]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \refreshCount[7]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \refreshCount[8]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \refreshCount[9]_i_1\ : label is "soft_lutpair45";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \refreshCount_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[16]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[20]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[24]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[28]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[31]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \refreshCount_reg[8]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of spiCountReg0_carry : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \spiCountReg0_carry__6\ : label is 35;
  attribute SOFT_HLUTNM of \spiCountReg[0]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \spiCountReg[10]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \spiCountReg[11]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \spiCountReg[12]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \spiCountReg[13]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \spiCountReg[14]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \spiCountReg[15]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \spiCountReg[16]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \spiCountReg[17]_i_1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \spiCountReg[18]_i_1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \spiCountReg[19]_i_1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \spiCountReg[1]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \spiCountReg[20]_i_1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \spiCountReg[21]_i_1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \spiCountReg[22]_i_1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \spiCountReg[23]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \spiCountReg[24]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \spiCountReg[25]_i_1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \spiCountReg[26]_i_1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \spiCountReg[27]_i_1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \spiCountReg[28]_i_1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \spiCountReg[29]_i_1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \spiCountReg[2]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \spiCountReg[30]_i_1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \spiCountReg[31]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \spiCountReg[3]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \spiCountReg[4]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \spiCountReg[5]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \spiCountReg[6]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \spiCountReg[7]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \spiCountReg[8]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \spiCountReg[9]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of spiStart_i_1 : label is "soft_lutpair11";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of spiStateReg1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \spiStateReg1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \spiStateReg1_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \spiStateReg1_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of stateReg1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__0/i__carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__1/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__1/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__1/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__1/i__carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_inferred__2/i__carry__2\ : label is 11;
  attribute SOFT_HLUTNM of \waitCount[0]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \waitCount[10]_i_2\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \waitCount[11]_i_2\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \waitCount[12]_i_3\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \waitCount[13]_i_2\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \waitCount[14]_i_2\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \waitCount[15]_i_2\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \waitCount[16]_i_3\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \waitCount[17]_i_2\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \waitCount[18]_i_2\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \waitCount[19]_i_2\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \waitCount[1]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \waitCount[20]_i_3\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \waitCount[21]_i_2\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \waitCount[22]_i_2\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \waitCount[23]_i_2\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \waitCount[24]_i_3\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \waitCount[25]_i_2\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \waitCount[26]_i_2\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \waitCount[27]_i_2\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \waitCount[28]_i_3\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \waitCount[29]_i_2\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \waitCount[2]_i_2\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \waitCount[30]_i_2\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \waitCount[31]_i_5\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \waitCount[3]_i_2\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \waitCount[4]_i_3\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \waitCount[5]_i_2\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \waitCount[6]_i_2\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \waitCount[7]_i_2\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \waitCount[8]_i_3\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \waitCount[9]_i_2\ : label is "soft_lutpair29";
  attribute ADDER_THRESHOLD of \waitCount_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[16]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[20]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[24]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[28]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[31]_i_4\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \waitCount_reg[8]_i_2\ : label is 35;
begin
  oled_cs <= \^oled_cs\;
  oled_dc <= \^oled_dc\;
  oled_res <= \^oled_res\;
  oled_sclk <= \^oled_sclk\;
  oled_vbatc <= \^oled_vbatc\;
  oled_vddc <= \^oled_vddc\;
\FSM_onehot_spiStateReg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFEAAAA"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I1 => \spiBitReg_reg_n_0_[0]\,
      I2 => \spiBitReg_reg_n_0_[2]\,
      I3 => \spiBitReg_reg_n_0_[1]\,
      I4 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      O => \FSM_onehot_spiStateReg[1]_i_1_n_0\
    );
\FSM_onehot_spiStateReg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF8888FFFFFFF8"
    )
        port map (
      I0 => spiStart_reg_n_0,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I4 => \FSM_onehot_spiStateReg_reg_n_0_[3]\,
      I5 => \spiStateReg1_carry__2_n_1\,
      O => \FSM_onehot_spiStateReg[3]_i_1_n_0\
    );
\FSM_onehot_spiStateReg[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I1 => \spiBitReg_reg_n_0_[1]\,
      I2 => \spiBitReg_reg_n_0_[2]\,
      I3 => \spiBitReg_reg_n_0_[0]\,
      O => \FSM_onehot_spiStateReg[3]_i_2_n_0\
    );
\FSM_onehot_spiStateReg_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_spiStateReg[3]_i_1_n_0\,
      D => \FSM_onehot_spiStateReg_reg_n_0_[3]\,
      Q => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      S => rst
    );
\FSM_onehot_spiStateReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_spiStateReg[3]_i_1_n_0\,
      D => \FSM_onehot_spiStateReg[1]_i_1_n_0\,
      Q => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      R => rst
    );
\FSM_onehot_spiStateReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_spiStateReg[3]_i_1_n_0\,
      D => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      Q => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      R => rst
    );
\FSM_onehot_spiStateReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_spiStateReg[3]_i_1_n_0\,
      D => \FSM_onehot_spiStateReg[3]_i_2_n_0\,
      Q => \FSM_onehot_spiStateReg_reg_n_0_[3]\,
      R => rst
    );
\FSM_sequential_convertTarget[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => convertBitCount_reg(3),
      I1 => convertBitCount_reg(2),
      I2 => convertBitCount_reg(0),
      I3 => convertBitCount_reg(1),
      I4 => convertState,
      I5 => \convertTarget__0\(0),
      O => \FSM_sequential_convertTarget[0]_i_1_n_0\
    );
\FSM_sequential_convertTarget[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => \convertTarget__0\(0),
      I1 => convertState,
      I2 => \FSM_sequential_convertTarget[1]_i_2_n_0\,
      I3 => convertBitCount_reg(2),
      I4 => convertBitCount_reg(3),
      I5 => \convertTarget__0\(1),
      O => \FSM_sequential_convertTarget[1]_i_1_n_0\
    );
\FSM_sequential_convertTarget[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => convertBitCount_reg(1),
      I1 => convertBitCount_reg(0),
      O => \FSM_sequential_convertTarget[1]_i_2_n_0\
    );
\FSM_sequential_convertTarget_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_convertTarget[0]_i_1_n_0\,
      Q => \convertTarget__0\(0),
      R => rst
    );
\FSM_sequential_convertTarget_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_convertTarget[1]_i_1_n_0\,
      Q => \convertTarget__0\(1),
      R => rst
    );
\FSM_sequential_stateReg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"80BF"
    )
        port map (
      I0 => \FSM_sequential_stateReg[0]_i_2_n_0\,
      I1 => stateReg(3),
      I2 => stateReg(4),
      I3 => stateReg(0),
      O => \stateReg__0\(0)
    );
\FSM_sequential_stateReg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BF000000BFFFFFFF"
    )
        port map (
      I0 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I1 => in29(0),
      I2 => in29(1),
      I3 => stateReg(1),
      I4 => stateReg(2),
      I5 => stateReg(0),
      O => \FSM_sequential_stateReg[0]_i_2_n_0\
    );
\FSM_sequential_stateReg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FF7F00"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(3),
      I2 => stateReg(4),
      I3 => stateReg(1),
      I4 => stateReg(0),
      O => \stateReg__0\(1)
    );
\FSM_sequential_stateReg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8ABABA8ABA8ABA8A"
    )
        port map (
      I0 => \FSM_sequential_stateReg[2]_i_2_n_0\,
      I1 => stateReg(3),
      I2 => stateReg(4),
      I3 => stateReg(2),
      I4 => stateReg(1),
      I5 => stateReg(0),
      O => \stateReg__0\(2)
    );
\FSM_sequential_stateReg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8B8BBB88BBBB8888"
    )
        port map (
      I0 => \FSM_sequential_stateReg[2]_i_3_n_0\,
      I1 => \FSM_sequential_stateReg[2]_i_4_n_0\,
      I2 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I3 => stateReg(0),
      I4 => stateReg(2),
      I5 => stateReg(1),
      O => \FSM_sequential_stateReg[2]_i_2_n_0\
    );
\FSM_sequential_stateReg[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0FF0B0F0"
    )
        port map (
      I0 => stateReg(3),
      I1 => \initIndex[4]_i_3_n_0\,
      I2 => stateReg(2),
      I3 => stateReg(1),
      I4 => stateReg(0),
      O => \FSM_sequential_stateReg[2]_i_3_n_0\
    );
\FSM_sequential_stateReg[2]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"5D"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(2),
      I2 => stateReg(3),
      O => \FSM_sequential_stateReg[2]_i_4_n_0\
    );
\FSM_sequential_stateReg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DAAAAAAA"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(4),
      I2 => stateReg(2),
      I3 => stateReg(0),
      I4 => stateReg(1),
      O => \stateReg__0\(3)
    );
\FSM_sequential_stateReg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFEAAFE"
    )
        port map (
      I0 => \FSM_sequential_stateReg[4]_i_3_n_0\,
      I1 => \FSM_sequential_stateReg[4]_i_4_n_0\,
      I2 => \FSM_sequential_stateReg[4]_i_5_n_0\,
      I3 => stateReg(4),
      I4 => \FSM_sequential_stateReg[4]_i_6_n_0\,
      O => \FSM_sequential_stateReg[4]_i_1_n_0\
    );
\FSM_sequential_stateReg[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5FF8800FFFF0000"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(0),
      I2 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I3 => stateReg(2),
      I4 => stateReg(4),
      I5 => stateReg(3),
      O => \FSM_sequential_stateReg[4]_i_2_n_0\
    );
\FSM_sequential_stateReg[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"300C3C3034C4C404"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => stateReg(1),
      I3 => stateReg(3),
      I4 => spiBusy_reg_n_0,
      I5 => stateReg(2),
      O => \FSM_sequential_stateReg[4]_i_3_n_0\
    );
\FSM_sequential_stateReg[4]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80B03C3C"
    )
        port map (
      I0 => spiBusy_reg_n_0,
      I1 => stateReg(1),
      I2 => stateReg(3),
      I3 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I4 => stateReg(2),
      O => \FSM_sequential_stateReg[4]_i_4_n_0\
    );
\FSM_sequential_stateReg[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00004444CCCC3303"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => stateReg(2),
      I4 => stateReg(3),
      I5 => stateReg(1),
      O => \FSM_sequential_stateReg[4]_i_5_n_0\
    );
\FSM_sequential_stateReg[4]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"3EDA3B5F"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(2),
      I2 => stateReg(0),
      I3 => stateReg(3),
      I4 => spiBusy_reg_n_0,
      O => \FSM_sequential_stateReg[4]_i_6_n_0\
    );
\FSM_sequential_stateReg[4]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \FSM_sequential_stateReg[4]_i_8_n_0\,
      I1 => \byteIndex_reg_n_0_[0]\,
      O => \FSM_sequential_stateReg[4]_i_7_n_0\
    );
\FSM_sequential_stateReg[4]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[2]\,
      I1 => \byteIndex_reg_n_0_[1]\,
      I2 => \byteIndex_reg_n_0_[5]\,
      I3 => \byteIndex_reg_n_0_[6]\,
      I4 => \byteIndex_reg_n_0_[3]\,
      I5 => \byteIndex_reg_n_0_[4]\,
      O => \FSM_sequential_stateReg[4]_i_8_n_0\
    );
\FSM_sequential_stateReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_sequential_stateReg[4]_i_1_n_0\,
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
      CE => \FSM_sequential_stateReg[4]_i_1_n_0\,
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
      CE => \FSM_sequential_stateReg[4]_i_1_n_0\,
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
      CE => \FSM_sequential_stateReg[4]_i_1_n_0\,
      D => \stateReg__0\(3),
      Q => stateReg(3),
      R => rst
    );
\FSM_sequential_stateReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_sequential_stateReg[4]_i_1_n_0\,
      D => \FSM_sequential_stateReg[4]_i_2_n_0\,
      Q => stateReg(4),
      R => rst
    );
\byteIndex[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0C0C5C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex_reg_n_0_[0]\,
      I5 => stateReg(1),
      O => byteIndex(0)
    );
\byteIndex[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex[1]_i_2_n_0\,
      I5 => stateReg(1),
      O => byteIndex(1)
    );
\byteIndex[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[0]\,
      I1 => \byteIndex_reg_n_0_[1]\,
      O => \byteIndex[1]_i_2_n_0\
    );
\byteIndex[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex[2]_i_2_n_0\,
      I5 => stateReg(1),
      O => byteIndex(2)
    );
\byteIndex[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[0]\,
      I1 => \byteIndex_reg_n_0_[1]\,
      I2 => \byteIndex_reg_n_0_[2]\,
      O => \byteIndex[2]_i_2_n_0\
    );
\byteIndex[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex[3]_i_2_n_0\,
      I5 => stateReg(1),
      O => byteIndex(3)
    );
\byteIndex[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[1]\,
      I1 => \byteIndex_reg_n_0_[0]\,
      I2 => \byteIndex_reg_n_0_[2]\,
      I3 => \byteIndex_reg_n_0_[3]\,
      O => \byteIndex[3]_i_2_n_0\
    );
\byteIndex[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex[4]_i_2_n_0\,
      I5 => stateReg(1),
      O => byteIndex(4)
    );
\byteIndex[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[2]\,
      I1 => \byteIndex_reg_n_0_[0]\,
      I2 => \byteIndex_reg_n_0_[1]\,
      I3 => \byteIndex_reg_n_0_[3]\,
      I4 => \byteIndex_reg_n_0_[4]\,
      O => \byteIndex[4]_i_2_n_0\
    );
\byteIndex[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex[5]_i_2_n_0\,
      I5 => stateReg(1),
      O => byteIndex(5)
    );
\byteIndex[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[3]\,
      I1 => \byteIndex_reg_n_0_[1]\,
      I2 => \byteIndex_reg_n_0_[0]\,
      I3 => \byteIndex_reg_n_0_[2]\,
      I4 => \byteIndex_reg_n_0_[4]\,
      I5 => \byteIndex_reg_n_0_[5]\,
      O => \byteIndex[5]_i_2_n_0\
    );
\byteIndex[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \byteIndex[6]_i_3_n_0\,
      I1 => stateReg(0),
      I2 => \byteIndex[6]_i_4_n_0\,
      O => \byteIndex[6]_i_1_n_0\
    );
\byteIndex[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \byteIndex[6]_i_5_n_0\,
      I5 => stateReg(1),
      O => byteIndex(6)
    );
\byteIndex[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(3),
      I2 => stateReg(1),
      I3 => stateReg(2),
      I4 => spiBusy_reg_n_0,
      O => \byteIndex[6]_i_3_n_0\
    );
\byteIndex[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A000A00000200A20"
    )
        port map (
      I0 => stateReg(3),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(4),
      I3 => stateReg(2),
      I4 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I5 => stateReg(1),
      O => \byteIndex[6]_i_4_n_0\
    );
\byteIndex[6]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \byteIndex[6]_i_6_n_0\,
      I1 => \byteIndex_reg_n_0_[5]\,
      I2 => \byteIndex_reg_n_0_[6]\,
      O => \byteIndex[6]_i_5_n_0\
    );
\byteIndex[6]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \byteIndex_reg_n_0_[4]\,
      I1 => \byteIndex_reg_n_0_[2]\,
      I2 => \byteIndex_reg_n_0_[0]\,
      I3 => \byteIndex_reg_n_0_[1]\,
      I4 => \byteIndex_reg_n_0_[3]\,
      O => \byteIndex[6]_i_6_n_0\
    );
\byteIndex_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(0),
      Q => \byteIndex_reg_n_0_[0]\,
      R => rst
    );
\byteIndex_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(1),
      Q => \byteIndex_reg_n_0_[1]\,
      R => rst
    );
\byteIndex_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(2),
      Q => \byteIndex_reg_n_0_[2]\,
      R => rst
    );
\byteIndex_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(3),
      Q => \byteIndex_reg_n_0_[3]\,
      R => rst
    );
\byteIndex_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(4),
      Q => \byteIndex_reg_n_0_[4]\,
      R => rst
    );
\byteIndex_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(5),
      Q => \byteIndex_reg_n_0_[5]\,
      R => rst
    );
\byteIndex_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => byteIndex(6),
      Q => \byteIndex_reg_n_0_[6]\,
      R => rst
    );
\charColumn[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charColumn[0]_i_2_n_0\,
      I5 => stateReg(1),
      O => charColumn(0)
    );
\charColumn[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"07"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[0]\,
      O => \charColumn[0]_i_2_n_0\
    );
\charColumn[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charColumn[1]_i_2_n_0\,
      I5 => stateReg(1),
      O => charColumn(1)
    );
\charColumn[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[0]\,
      O => \charColumn[1]_i_2_n_0\
    );
\charColumn[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charColumn[2]_i_2_n_0\,
      I5 => stateReg(1),
      O => charColumn(2)
    );
\charColumn[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"42"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[1]\,
      O => \charColumn[2]_i_2_n_0\
    );
\charColumn_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => charColumn(0),
      Q => \charColumn_reg_n_0_[0]\,
      R => rst
    );
\charColumn_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => charColumn(1),
      Q => \charColumn_reg_n_0_[1]\,
      R => rst
    );
\charColumn_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byteIndex[6]_i_1_n_0\,
      D => charColumn(2),
      Q => \charColumn_reg_n_0_[2]\,
      R => rst
    );
\charIndex[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charIndex[0]_i_2_n_0\,
      I5 => stateReg(1),
      O => charIndex(0)
    );
\charIndex[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000557F"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \charIndex[0]_i_2_n_0\
    );
\charIndex[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charIndex[1]_i_2_n_0\,
      I5 => stateReg(1),
      O => charIndex(1)
    );
\charIndex[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00575700"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \charIndex_reg_n_0_[1]\,
      O => \charIndex[1]_i_2_n_0\
    );
\charIndex[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charIndex[2]_i_2_n_0\,
      I5 => stateReg(1),
      O => charIndex(2)
    );
\charIndex[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"07505070"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \charIndex[2]_i_2_n_0\
    );
\charIndex[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charIndex[3]_i_2_n_0\,
      I5 => stateReg(1),
      O => charIndex(3)
    );
\charIndex[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"14444444"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \charIndex_reg_n_0_[1]\,
      O => \charIndex[3]_i_2_n_0\
    );
\charIndex[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \byteIndex[6]_i_3_n_0\,
      I1 => stateReg(0),
      I2 => \charIndex[4]_i_3_n_0\,
      I3 => stateReg(1),
      I4 => \charIndex[4]_i_4_n_0\,
      O => \charIndex[4]_i_1_n_0\
    );
\charIndex[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5C0C0C0C0C0C0C0C"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(2),
      I3 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I4 => \charIndex[4]_i_5_n_0\,
      I5 => stateReg(1),
      O => charIndex(4)
    );
\charIndex[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88080000"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      I3 => \dataByteReg[6]_i_3_n_0\,
      I4 => stateReg(4),
      O => \charIndex[4]_i_3_n_0\
    );
\charIndex[4]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04340000"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => stateReg(2),
      I2 => stateReg(4),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(3),
      O => \charIndex[4]_i_4_n_0\
    );
\charIndex[4]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40022222"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \charIndex_reg_n_0_[2]\,
      O => \charIndex[4]_i_5_n_0\
    );
\charIndex_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \charIndex[4]_i_1_n_0\,
      D => charIndex(0),
      Q => \charIndex_reg_n_0_[0]\,
      R => rst
    );
\charIndex_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \charIndex[4]_i_1_n_0\,
      D => charIndex(1),
      Q => \charIndex_reg_n_0_[1]\,
      R => rst
    );
\charIndex_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \charIndex[4]_i_1_n_0\,
      D => charIndex(2),
      Q => \charIndex_reg_n_0_[2]\,
      R => rst
    );
\charIndex_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \charIndex[4]_i_1_n_0\,
      D => charIndex(3),
      Q => \charIndex_reg_n_0_[3]\,
      R => rst
    );
\charIndex_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \charIndex[4]_i_1_n_0\,
      D => charIndex(4),
      Q => \charIndex_reg_n_0_[4]\,
      R => rst
    );
\convertBcd[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C2C6"
    )
        port map (
      I0 => convertBcd(11),
      I1 => convertBcd(9),
      I2 => convertBcd(8),
      I3 => convertBcd(10),
      O => \convertBcd[10]_i_1_n_0\
    );
\convertBcd[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"03A8"
    )
        port map (
      I0 => convertBcd(11),
      I1 => convertBcd(9),
      I2 => convertBcd(8),
      I3 => convertBcd(10),
      O => \convertBcd[11]_i_1_n_0\
    );
\convertBcd[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56AA"
    )
        port map (
      I0 => convertBcd(11),
      I1 => convertBcd(9),
      I2 => convertBcd(8),
      I3 => convertBcd(10),
      O => \convertBcd[12]_i_1_n_0\
    );
\convertBcd[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"05F8"
    )
        port map (
      I0 => convertBcd(14),
      I1 => convertBcd(13),
      I2 => convertBcd(15),
      I3 => convertBcd(12),
      O => tempBcd3_out(12)
    );
\convertBcd[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C2C6"
    )
        port map (
      I0 => convertBcd(15),
      I1 => convertBcd(13),
      I2 => convertBcd(12),
      I3 => convertBcd(14),
      O => tempBcd3_out(13)
    );
\convertBcd[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"03A8"
    )
        port map (
      I0 => convertBcd(15),
      I1 => convertBcd(13),
      I2 => convertBcd(12),
      I3 => convertBcd(14),
      O => tempBcd3_out(14)
    );
\convertBcd[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56AA"
    )
        port map (
      I0 => convertBcd(15),
      I1 => convertBcd(13),
      I2 => convertBcd(12),
      I3 => convertBcd(14),
      O => tempBcd3_out(15)
    );
\convertBcd[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"05F8"
    )
        port map (
      I0 => convertBcd(18),
      I1 => convertBcd(17),
      I2 => convertBcd(19),
      I3 => convertBcd(16),
      O => tempBcd(16)
    );
\convertBcd[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C2C6"
    )
        port map (
      I0 => convertBcd(19),
      I1 => convertBcd(17),
      I2 => convertBcd(16),
      I3 => convertBcd(18),
      O => tempBcd(17)
    );
\convertBcd[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => rst,
      I1 => convertState,
      O => \convertBcd[19]_i_1_n_0\
    );
\convertBcd[19]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"03A8"
    )
        port map (
      I0 => convertBcd(19),
      I1 => convertBcd(17),
      I2 => convertBcd(16),
      I3 => convertBcd(18),
      O => tempBcd(18)
    );
\convertBcd[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"05F8"
    )
        port map (
      I0 => convertBcd(2),
      I1 => convertBcd(1),
      I2 => convertBcd(3),
      I3 => convertBcd(0),
      O => \convertBcd[1]_i_1_n_0\
    );
\convertBcd[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C2C6"
    )
        port map (
      I0 => convertBcd(3),
      I1 => convertBcd(1),
      I2 => convertBcd(0),
      I3 => convertBcd(2),
      O => \convertBcd[2]_i_1_n_0\
    );
\convertBcd[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"03A8"
    )
        port map (
      I0 => convertBcd(3),
      I1 => convertBcd(1),
      I2 => convertBcd(0),
      I3 => convertBcd(2),
      O => \convertBcd[3]_i_1_n_0\
    );
\convertBcd[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56AA"
    )
        port map (
      I0 => convertBcd(3),
      I1 => convertBcd(1),
      I2 => convertBcd(0),
      I3 => convertBcd(2),
      O => \convertBcd[4]_i_1_n_0\
    );
\convertBcd[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"05F8"
    )
        port map (
      I0 => convertBcd(6),
      I1 => convertBcd(5),
      I2 => convertBcd(7),
      I3 => convertBcd(4),
      O => tempBcd1_out(4)
    );
\convertBcd[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C2C6"
    )
        port map (
      I0 => convertBcd(7),
      I1 => convertBcd(5),
      I2 => convertBcd(4),
      I3 => convertBcd(6),
      O => tempBcd1_out(5)
    );
\convertBcd[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"03A8"
    )
        port map (
      I0 => convertBcd(7),
      I1 => convertBcd(5),
      I2 => convertBcd(4),
      I3 => convertBcd(6),
      O => tempBcd1_out(6)
    );
\convertBcd[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56AA"
    )
        port map (
      I0 => convertBcd(7),
      I1 => convertBcd(5),
      I2 => convertBcd(4),
      I3 => convertBcd(6),
      O => tempBcd1_out(7)
    );
\convertBcd[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"05F8"
    )
        port map (
      I0 => convertBcd(10),
      I1 => convertBcd(9),
      I2 => convertBcd(11),
      I3 => convertBcd(8),
      O => \convertBcd[9]_i_1_n_0\
    );
\convertBcd_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin_reg_n_0_[15]\,
      Q => convertBcd(0),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[10]_i_1_n_0\,
      Q => convertBcd(10),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[11]_i_1_n_0\,
      Q => convertBcd(11),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[12]_i_1_n_0\,
      Q => convertBcd(12),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd3_out(12),
      Q => convertBcd(13),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd3_out(13),
      Q => convertBcd(14),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd3_out(14),
      Q => convertBcd(15),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd3_out(15),
      Q => convertBcd(16),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd(16),
      Q => convertBcd(17),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd(17),
      Q => convertBcd(18),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd(18),
      Q => convertBcd(19),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[1]_i_1_n_0\,
      Q => convertBcd(1),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[2]_i_1_n_0\,
      Q => convertBcd(2),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[3]_i_1_n_0\,
      Q => convertBcd(3),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[4]_i_1_n_0\,
      Q => convertBcd(4),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd1_out(4),
      Q => convertBcd(5),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd1_out(5),
      Q => convertBcd(6),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd1_out(6),
      Q => convertBcd(7),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tempBcd1_out(7),
      Q => convertBcd(8),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBcd_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBcd[9]_i_1_n_0\,
      Q => convertBcd(9),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBin[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \convertBin[0]_i_2_n_0\,
      I1 => convertState,
      I2 => rst,
      O => \convertBin[0]_i_1_n_0\
    );
\convertBin[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(0),
      I1 => last_score_in(0),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(0),
      I4 => \convertTarget__0\(1),
      I5 => score_in(0),
      O => \convertBin[0]_i_2_n_0\
    );
\convertBin[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[9]\,
      I1 => convertState,
      I2 => convertBin0_in(10),
      O => \convertBin[10]_i_1_n_0\
    );
\convertBin[10]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => last_score_in(10),
      I1 => \convertTarget__0\(0),
      I2 => high_score_in(10),
      I3 => \convertTarget__0\(1),
      I4 => score_in(10),
      O => convertBin0_in(10)
    );
\convertBin[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[10]\,
      I1 => convertState,
      I2 => convertBin0_in(11),
      O => \convertBin[11]_i_1_n_0\
    );
\convertBin[11]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => last_score_in(11),
      I1 => \convertTarget__0\(0),
      I2 => high_score_in(11),
      I3 => \convertTarget__0\(1),
      I4 => score_in(11),
      O => convertBin0_in(11)
    );
\convertBin[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[11]\,
      I1 => convertState,
      I2 => convertBin0_in(12),
      O => \convertBin[12]_i_1_n_0\
    );
\convertBin[12]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => last_score_in(12),
      I1 => \convertTarget__0\(0),
      I2 => high_score_in(12),
      I3 => \convertTarget__0\(1),
      I4 => score_in(12),
      O => convertBin0_in(12)
    );
\convertBin[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[12]\,
      I1 => convertState,
      I2 => convertBin0_in(13),
      O => \convertBin[13]_i_1_n_0\
    );
\convertBin[13]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => last_score_in(13),
      I1 => \convertTarget__0\(0),
      I2 => high_score_in(13),
      I3 => \convertTarget__0\(1),
      I4 => score_in(13),
      O => convertBin0_in(13)
    );
\convertBin[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[13]\,
      I1 => convertState,
      I2 => convertBin0_in(14),
      O => \convertBin[14]_i_1_n_0\
    );
\convertBin[14]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => last_score_in(14),
      I1 => \convertTarget__0\(0),
      I2 => high_score_in(14),
      I3 => \convertTarget__0\(1),
      I4 => score_in(14),
      O => convertBin0_in(14)
    );
\convertBin[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[14]\,
      I1 => convertState,
      I2 => convertBin0_in(15),
      O => \convertBin[15]_i_1_n_0\
    );
\convertBin[15]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => last_score_in(15),
      I1 => \convertTarget__0\(0),
      I2 => high_score_in(15),
      I3 => \convertTarget__0\(1),
      I4 => score_in(15),
      O => convertBin0_in(15)
    );
\convertBin[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[0]\,
      I1 => convertState,
      I2 => convertBin0_in(1),
      O => \convertBin[1]_i_1_n_0\
    );
\convertBin[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(1),
      I1 => last_score_in(1),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(1),
      I4 => \convertTarget__0\(1),
      I5 => score_in(1),
      O => convertBin0_in(1)
    );
\convertBin[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[1]\,
      I1 => convertState,
      I2 => convertBin0_in(2),
      O => \convertBin[2]_i_1_n_0\
    );
\convertBin[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(2),
      I1 => last_score_in(2),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(2),
      I4 => \convertTarget__0\(1),
      I5 => score_in(2),
      O => convertBin0_in(2)
    );
\convertBin[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[2]\,
      I1 => convertState,
      I2 => convertBin0_in(3),
      O => \convertBin[3]_i_1_n_0\
    );
\convertBin[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(3),
      I1 => last_score_in(3),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(3),
      I4 => \convertTarget__0\(1),
      I5 => score_in(3),
      O => convertBin0_in(3)
    );
\convertBin[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[3]\,
      I1 => convertState,
      I2 => convertBin0_in(4),
      O => \convertBin[4]_i_1_n_0\
    );
\convertBin[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(4),
      I1 => last_score_in(4),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(4),
      I4 => \convertTarget__0\(1),
      I5 => score_in(4),
      O => convertBin0_in(4)
    );
\convertBin[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[4]\,
      I1 => convertState,
      I2 => convertBin0_in(5),
      O => \convertBin[5]_i_1_n_0\
    );
\convertBin[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(5),
      I1 => last_score_in(5),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(5),
      I4 => \convertTarget__0\(1),
      I5 => score_in(5),
      O => convertBin0_in(5)
    );
\convertBin[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[5]\,
      I1 => convertState,
      I2 => convertBin0_in(6),
      O => \convertBin[6]_i_1_n_0\
    );
\convertBin[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(6),
      I1 => last_score_in(6),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(6),
      I4 => \convertTarget__0\(1),
      I5 => score_in(6),
      O => convertBin0_in(6)
    );
\convertBin[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[6]\,
      I1 => convertState,
      I2 => convertBin0_in(7),
      O => \convertBin[7]_i_1_n_0\
    );
\convertBin[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(7),
      I1 => last_score_in(7),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(7),
      I4 => \convertTarget__0\(1),
      I5 => score_in(7),
      O => convertBin0_in(7)
    );
\convertBin[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[7]\,
      I1 => convertState,
      I2 => convertBin0_in(8),
      O => \convertBin[8]_i_1_n_0\
    );
\convertBin[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(8),
      I1 => last_score_in(8),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(8),
      I4 => \convertTarget__0\(1),
      I5 => score_in(8),
      O => convertBin0_in(8)
    );
\convertBin[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \convertBin_reg_n_0_[8]\,
      I1 => convertState,
      I2 => convertBin0_in(9),
      O => \convertBin[9]_i_1_n_0\
    );
\convertBin[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => lines_in(9),
      I1 => last_score_in(9),
      I2 => \convertTarget__0\(0),
      I3 => high_score_in(9),
      I4 => \convertTarget__0\(1),
      I5 => score_in(9),
      O => convertBin0_in(9)
    );
\convertBin_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[0]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[0]\,
      R => '0'
    );
\convertBin_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[10]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[10]\,
      R => rst
    );
\convertBin_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[11]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[11]\,
      R => rst
    );
\convertBin_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[12]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[12]\,
      R => rst
    );
\convertBin_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[13]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[13]\,
      R => rst
    );
\convertBin_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[14]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[14]\,
      R => rst
    );
\convertBin_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[15]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[15]\,
      R => rst
    );
\convertBin_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[1]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[1]\,
      R => rst
    );
\convertBin_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[2]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[2]\,
      R => rst
    );
\convertBin_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[3]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[3]\,
      R => rst
    );
\convertBin_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[4]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[4]\,
      R => rst
    );
\convertBin_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[5]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[5]\,
      R => rst
    );
\convertBin_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[6]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[6]\,
      R => rst
    );
\convertBin_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[7]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[7]\,
      R => rst
    );
\convertBin_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[8]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[8]\,
      R => rst
    );
\convertBin_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \convertBin[9]_i_1_n_0\,
      Q => \convertBin_reg_n_0_[9]\,
      R => rst
    );
\convertBitCount[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => convertBitCount_reg(0),
      O => p_0_in(0)
    );
\convertBitCount[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => convertBitCount_reg(0),
      I1 => convertBitCount_reg(1),
      O => p_0_in(1)
    );
\convertBitCount[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => convertBitCount_reg(0),
      I1 => convertBitCount_reg(1),
      I2 => convertBitCount_reg(2),
      O => \convertBitCount[2]_i_1_n_0\
    );
\convertBitCount[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => convertBitCount_reg(3),
      I1 => convertBitCount_reg(2),
      I2 => convertBitCount_reg(0),
      I3 => convertBitCount_reg(1),
      O => \convertBitCount[3]_i_1_n_0\
    );
\convertBitCount[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => convertBitCount_reg(1),
      I1 => convertBitCount_reg(0),
      I2 => convertBitCount_reg(2),
      I3 => convertBitCount_reg(3),
      O => p_0_in(3)
    );
\convertBitCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \convertBitCount[3]_i_1_n_0\,
      D => p_0_in(0),
      Q => convertBitCount_reg(0),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBitCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \convertBitCount[3]_i_1_n_0\,
      D => p_0_in(1),
      Q => convertBitCount_reg(1),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBitCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \convertBitCount[3]_i_1_n_0\,
      D => \convertBitCount[2]_i_1_n_0\,
      Q => convertBitCount_reg(2),
      R => \convertBcd[19]_i_1_n_0\
    );
\convertBitCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \convertBitCount[3]_i_1_n_0\,
      D => p_0_in(3),
      Q => convertBitCount_reg(3),
      R => \convertBcd[19]_i_1_n_0\
    );
convertState_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => convertBitCount_reg(3),
      I1 => convertBitCount_reg(2),
      I2 => convertBitCount_reg(0),
      I3 => convertBitCount_reg(1),
      I4 => convertState,
      O => convertState_i_1_n_0
    );
convertState_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => convertState_i_1_n_0,
      Q => convertState,
      R => rst
    );
\dataByteReg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg[0]_i_2_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[0]_i_3_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(0)
    );
\dataByteReg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \dataByteReg[6]_i_9_n_0\,
      I1 => \dataByteReg[0]_i_4_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[0]_i_5_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[0]_i_6_n_0\,
      O => \dataByteReg[0]_i_2_n_0\
    );
\dataByteReg[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4F400F0F4F400000"
    )
        port map (
      I0 => \dataByteReg[2]_i_9_n_0\,
      I1 => \dataByteReg[2]_i_8_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[0]_i_7_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[6]_i_26_n_0\,
      O => \dataByteReg[0]_i_3_n_0\
    );
\dataByteReg[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2D942D902D942D2B"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[0]_i_4_n_0\
    );
\dataByteReg[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55AAAAAA540257FF"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[0]\,
      I3 => \dataByteReg[6]_i_29_n_0\,
      I4 => \dataByteReg[6]_i_28_n_0\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[0]_i_5_n_0\
    );
\dataByteReg[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222FFF28888CEEE"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[0]\,
      I3 => \charColumn_reg_n_0_[1]\,
      I4 => \charColumn_reg_n_0_[2]\,
      I5 => \dataByteReg[6]_i_28_n_0\,
      O => \dataByteReg[0]_i_6_n_0\
    );
\dataByteReg[0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0E0E0E0EFFDE5E0"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[0]_i_7_n_0\
    );
\dataByteReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg[1]_i_2_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[1]_i_3_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(1)
    );
\dataByteReg[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \dataByteReg[1]_i_4_n_0\,
      I1 => \dataByteReg[1]_i_5_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[2]_i_6_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[5]_i_7_n_0\,
      O => \dataByteReg[1]_i_2_n_0\
    );
\dataByteReg[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1F100F0F1F100000"
    )
        port map (
      I0 => \dataByteReg[2]_i_8_n_0\,
      I1 => \dataByteReg[2]_i_9_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[1]_i_6_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[6]_i_26_n_0\,
      O => \dataByteReg[1]_i_3_n_0\
    );
\dataByteReg[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000F000F1"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_29_n_0\,
      I5 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[1]_i_4_n_0\
    );
\dataByteReg[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A924A920A910A9AB"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[1]_i_5_n_0\
    );
\dataByteReg[1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8542851885128525"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[1]_i_6_n_0\
    );
\dataByteReg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg[2]_i_2_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[2]_i_3_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(2)
    );
\dataByteReg[2]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"05A3057005220529"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[0]\,
      I5 => \charColumn_reg_n_0_[1]\,
      O => \dataByteReg[2]_i_10_n_0\
    );
\dataByteReg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \dataByteReg[2]_i_4_n_0\,
      I1 => \dataByteReg[2]_i_5_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[2]_i_6_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[2]_i_7_n_0\,
      O => \dataByteReg[2]_i_2_n_0\
    );
\dataByteReg[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1F100F0F1F100000"
    )
        port map (
      I0 => \dataByteReg[2]_i_8_n_0\,
      I1 => \dataByteReg[2]_i_9_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[2]_i_10_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[6]_i_26_n_0\,
      O => \dataByteReg[2]_i_3_n_0\
    );
\dataByteReg[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000004040004"
    )
        port map (
      I0 => \dataByteReg[6]_i_28_n_0\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_29_n_0\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[2]_i_4_n_0\
    );
\dataByteReg[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A904A908A930A9AB"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[2]_i_5_n_0\
    );
\dataByteReg[2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2D002D002D022D6D"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[2]_i_6_n_0\
    );
\dataByteReg[2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"16161616000000FE"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[2]_i_7_n_0\
    );
\dataByteReg[2]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[2]_i_8_n_0\
    );
\dataByteReg[2]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \dataByteReg[6]_i_29_n_0\,
      I1 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[2]_i_9_n_0\
    );
\dataByteReg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg_reg[3]_i_2_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[3]_i_3_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(3)
    );
\dataByteReg[3]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A0A0A3AA9591999B"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \charColumn_reg_n_0_[1]\,
      I4 => \charColumn_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_28_n_0\,
      O => \dataByteReg[3]_i_10_n_0\
    );
\dataByteReg[3]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \dataByteReg[6]_i_28_n_0\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[1]\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[3]_i_11_n_0\
    );
\dataByteReg[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \dataByteReg[3]_i_6_n_0\,
      I1 => \dataByteReg[6]_i_11_n_0\,
      I2 => \dataByteReg[3]_i_7_n_0\,
      I3 => \dataByteReg[6]_i_13_n_0\,
      I4 => \dataByteReg[6]_i_26_n_0\,
      O => \dataByteReg[3]_i_3_n_0\
    );
\dataByteReg[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000000FE54"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[0]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_30_n_0\,
      I5 => \dataByteReg[6]_i_29_n_0\,
      O => \dataByteReg[3]_i_6_n_0\
    );
\dataByteReg[3]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"221140E82211909B"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[1]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \charColumn_reg_n_0_[2]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[3]_i_7_n_0\
    );
\dataByteReg[3]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"92929292ACAC2CFE"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[3]_i_8_n_0\
    );
\dataByteReg[3]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00AAAA0054025775"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[1]\,
      I3 => \dataByteReg[6]_i_29_n_0\,
      I4 => \dataByteReg[6]_i_28_n_0\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[3]_i_9_n_0\
    );
\dataByteReg[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg_reg[4]_i_2_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[4]_i_3_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(4)
    );
\dataByteReg[4]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A90CA900A910A9AB"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[4]_i_10_n_0\
    );
\dataByteReg[4]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000040404"
    )
        port map (
      I0 => \dataByteReg[6]_i_28_n_0\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_29_n_0\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[4]_i_11_n_0\
    );
\dataByteReg[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \dataByteReg[4]_i_6_n_0\,
      I1 => \dataByteReg[6]_i_11_n_0\,
      I2 => \dataByteReg[4]_i_7_n_0\,
      I3 => \dataByteReg[6]_i_13_n_0\,
      I4 => \dataByteReg[6]_i_26_n_0\,
      O => \dataByteReg[4]_i_3_n_0\
    );
\dataByteReg[4]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000000F0F1"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_30_n_0\,
      I5 => \dataByteReg[6]_i_29_n_0\,
      O => \dataByteReg[4]_i_6_n_0\
    );
\dataByteReg[4]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"66BB012666BB803B"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[0]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \charColumn_reg_n_0_[2]\,
      I5 => \charColumn_reg_n_0_[1]\,
      O => \dataByteReg[4]_i_7_n_0\
    );
\dataByteReg[4]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888B55574447888A"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \charColumn_reg_n_0_[2]\,
      I2 => \charColumn_reg_n_0_[1]\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \dataByteReg[6]_i_29_n_0\,
      I5 => \dataByteReg[6]_i_28_n_0\,
      O => \dataByteReg[4]_i_8_n_0\
    );
\dataByteReg[4]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"606060628080868D"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \charColumn_reg_n_0_[1]\,
      I4 => \charColumn_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_28_n_0\,
      O => \dataByteReg[4]_i_9_n_0\
    );
\dataByteReg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg[5]_i_2_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[5]_i_3_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(5)
    );
\dataByteReg[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \dataByteReg[5]_i_4_n_0\,
      I1 => \dataByteReg[5]_i_5_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[5]_i_6_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[5]_i_7_n_0\,
      O => \dataByteReg[5]_i_2_n_0\
    );
\dataByteReg[5]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B080"
    )
        port map (
      I0 => \dataByteReg[5]_i_8_n_0\,
      I1 => \dataByteReg[6]_i_11_n_0\,
      I2 => \dataByteReg[6]_i_13_n_0\,
      I3 => \dataByteReg[5]_i_9_n_0\,
      O => \dataByteReg[5]_i_3_n_0\
    );
\dataByteReg[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000000100F1"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_29_n_0\,
      I5 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[5]_i_4_n_0\
    );
\dataByteReg[5]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A904A900A910A9AF"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[5]_i_5_n_0\
    );
\dataByteReg[5]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"606060620C080205"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \charColumn_reg_n_0_[1]\,
      I4 => \charColumn_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_28_n_0\,
      O => \dataByteReg[5]_i_6_n_0\
    );
\dataByteReg[5]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D4D4D4D4020000FE"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[5]_i_7_n_0\
    );
\dataByteReg[5]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000000008F1"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_30_n_0\,
      I5 => \dataByteReg[6]_i_29_n_0\,
      O => \dataByteReg[5]_i_8_n_0\
    );
\dataByteReg[5]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6902698469106969"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[5]_i_9_n_0\
    );
\dataByteReg[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(4),
      I2 => stateReg(0),
      I3 => stateReg(1),
      I4 => stateReg(3),
      O => dataByteReg(0)
    );
\dataByteReg[6]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2B922B962B962B2B"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[2]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_10_n_0\
    );
\dataByteReg[6]_i_100\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FD0D"
    )
        port map (
      I0 => \charIndex_reg_n_0_[2]\,
      I1 => \dataByteReg[6]_i_141_n_0\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \dataByteReg[6]_i_142_n_0\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_100_n_0\
    );
\dataByteReg[6]_i_101\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000020264A4"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => menuSel,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_101_n_0\
    );
\dataByteReg[6]_i_102\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0323232300202020"
    )
        port map (
      I0 => \dataByteReg[6]_i_143_n_0\,
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \dataByteReg[6]_i_70_n_0\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[3]\,
      I5 => \dataByteReg_reg[6]_i_144_n_0\,
      O => \dataByteReg[6]_i_102_n_0\
    );
\dataByteReg[6]_i_103\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000222222E2"
    )
        port map (
      I0 => \dataByteReg[6]_i_145_n_0\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \dataByteReg[6]_i_146_n_0\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_103_n_0\
    );
\dataByteReg[6]_i_105\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_105_n_0\
    );
\dataByteReg[6]_i_106\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9A8AFFFF"
    )
        port map (
      I0 => levelDisplay(1),
      I1 => levelDisplay(0),
      I2 => levelDisplay(3),
      I3 => levelDisplay(2),
      I4 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_106_n_0\
    );
\dataByteReg[6]_i_107\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FFFFFFFFFFD100"
    )
        port map (
      I0 => holdKind(2),
      I1 => holdKind(0),
      I2 => holdKind(1),
      I3 => \dataByteReg[6]_i_41_n_0\,
      I4 => \dataByteReg[6]_i_116_n_0\,
      I5 => \dataByteReg[6]_i_117_n_0\,
      O => \dataByteReg[6]_i_107_n_0\
    );
\dataByteReg[6]_i_108\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BB8B888BBBBBBBBB"
    )
        port map (
      I0 => \dataByteReg[6]_i_149_n_0\,
      I1 => \dataByteReg[6]_i_116_n_0\,
      I2 => next1Kind(2),
      I3 => next1Kind(0),
      I4 => next1Kind(1),
      I5 => \dataByteReg[6]_i_117_n_0\,
      O => \dataByteReg[6]_i_108_n_0\
    );
\dataByteReg[6]_i_109\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0202030002030102"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_109_n_0\
    );
\dataByteReg[6]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFAACCF000AACC"
    )
        port map (
      I0 => \dataByteReg[6]_i_31_n_0\,
      I1 => \p_0_out__0\(3),
      I2 => \dataByteReg[6]_i_33_n_0\,
      I3 => in29(0),
      I4 => in29(1),
      I5 => \dataByteReg[6]_i_34_n_0\,
      O => \dataByteReg[6]_i_11_n_0\
    );
\dataByteReg[6]_i_110\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFE200E2"
    )
        port map (
      I0 => \dataByteReg[6]_i_150_n_0\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \dataByteReg[6]_i_151_n_0\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \dataByteReg[6]_i_152_n_0\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_110_n_0\
    );
\dataByteReg[6]_i_111\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000002029D1D"
    )
        port map (
      I0 => \charIndex_reg_n_0_[3]\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => menuSel,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_111_n_0\
    );
\dataByteReg[6]_i_113\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"30333088303330BB"
    )
        port map (
      I0 => \dataByteReg[6]_i_155_n_0\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \dataByteReg[6]_i_156_n_0\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_113_n_0\
    );
\dataByteReg[6]_i_114\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1000100010001010"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \dataByteReg[6]_i_70_n_0\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_114_n_0\
    );
\dataByteReg[6]_i_115\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DDFDFDFDDFFDFFFD"
    )
        port map (
      I0 => \dataByteReg[6]_i_157_n_0\,
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \ch1__0\,
      I4 => \dataByteReg[6]_i_158_n_0\,
      I5 => \dataByteReg[6]_i_159_n_0\,
      O => \dataByteReg[6]_i_115_n_0\
    );
\dataByteReg[6]_i_116\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01920022"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[4]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_116_n_0\
    );
\dataByteReg[6]_i_117\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0004430C"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_117_n_0\
    );
\dataByteReg[6]_i_118\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DBFFDB00"
    )
        port map (
      I0 => next3Kind(0),
      I1 => next3Kind(2),
      I2 => next3Kind(1),
      I3 => \dataByteReg[6]_i_117_n_0\,
      I4 => \dataByteReg[6]_i_160_n_0\,
      O => \dataByteReg[6]_i_118_n_0\
    );
\dataByteReg[6]_i_119\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A000CF00"
    )
        port map (
      I0 => \scoreDigitsReg_reg[1]_5\(3),
      I1 => \scoreDigitsReg_reg[0]_4\(3),
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_119_n_0\
    );
\dataByteReg[6]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0606060440404A45"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \charColumn_reg_n_0_[1]\,
      I4 => \charColumn_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_28_n_0\,
      O => \dataByteReg[6]_i_12_n_0\
    );
\dataByteReg[6]_i_120\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => \scoreDigitsReg_reg[2]_6\(3),
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \scoreDigitsReg_reg[4]_8\(3),
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \scoreDigitsReg_reg[3]_7\(3),
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_120_n_0\
    );
\dataByteReg[6]_i_121\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFFCC00F0FF00FF"
    )
        port map (
      I0 => \highDigitsReg_reg[2]_11\(3),
      I1 => \highDigitsReg_reg[1]_10\(3),
      I2 => \highDigitsReg_reg[0]_9\(3),
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_121_n_0\
    );
\dataByteReg[6]_i_122\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000E0002"
    )
        port map (
      I0 => \highDigitsReg_reg[3]_12\(3),
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \highDigitsReg_reg[4]_13\(3),
      O => \dataByteReg[6]_i_122_n_0\
    );
\dataByteReg[6]_i_123\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C00FAF0F"
    )
        port map (
      I0 => \lineDigitsReg_reg[1]_0\(3),
      I1 => \lineDigitsReg_reg[2]_1\(3),
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_123_n_0\
    );
\dataByteReg[6]_i_124\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000E0002"
    )
        port map (
      I0 => \lineDigitsReg_reg[3]_2\(3),
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \lineDigitsReg_reg[4]_3\(3),
      O => \dataByteReg[6]_i_124_n_0\
    );
\dataByteReg[6]_i_125\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA00CC00F00000FF"
    )
        port map (
      I0 => \lastDigitsReg_reg[2]_16\(3),
      I1 => \lastDigitsReg_reg[1]_15\(3),
      I2 => \lastDigitsReg_reg[0]_14\(3),
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_125_n_0\
    );
\dataByteReg[6]_i_126\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000E0002"
    )
        port map (
      I0 => \lastDigitsReg_reg[3]_17\(3),
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \lastDigitsReg_reg[4]_18\(3),
      O => \dataByteReg[6]_i_126_n_0\
    );
\dataByteReg[6]_i_127\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"38FF3800"
    )
        port map (
      I0 => next3Kind(0),
      I1 => next3Kind(1),
      I2 => next3Kind(2),
      I3 => \dataByteReg[6]_i_117_n_0\,
      I4 => \dataByteReg[6]_i_161_n_0\,
      O => \dataByteReg[6]_i_127_n_0\
    );
\dataByteReg[6]_i_128\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFBBBBBFFFFFFFFF"
    )
        port map (
      I0 => levelDisplay(2),
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => stateCode(1),
      I3 => stateCode(0),
      I4 => stateCode(2),
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_128_n_0\
    );
\dataByteReg[6]_i_129\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"16FF1600"
    )
        port map (
      I0 => next3Kind(0),
      I1 => next3Kind(1),
      I2 => next3Kind(2),
      I3 => \dataByteReg[6]_i_117_n_0\,
      I4 => \dataByteReg[6]_i_162_n_0\,
      O => \dataByteReg[6]_i_129_n_0\
    );
\dataByteReg[6]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFAACCF000AACC"
    )
        port map (
      I0 => \dataByteReg[6]_i_35_n_0\,
      I1 => \p_0_out__0\(4),
      I2 => \dataByteReg_reg[6]_i_37_n_0\,
      I3 => in29(0),
      I4 => in29(1),
      I5 => \dataByteReg[6]_i_38_n_0\,
      O => \dataByteReg[6]_i_13_n_0\
    );
\dataByteReg[6]_i_130\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_130_n_0\
    );
\dataByteReg[6]_i_132\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFE200E2"
    )
        port map (
      I0 => \dataByteReg[6]_i_165_n_0\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \dataByteReg[6]_i_166_n_0\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \dataByteReg[6]_i_167_n_0\,
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_132_n_0\
    );
\dataByteReg[6]_i_133\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA00F0FFCCFFF000"
    )
        port map (
      I0 => \dataByteReg[6]_i_168_n_0\,
      I1 => \dataByteReg[6]_i_169_n_0\,
      I2 => \dataByteReg[6]_i_170_n_0\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_133_n_0\
    );
\dataByteReg[6]_i_134\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000E0002"
    )
        port map (
      I0 => \dataByteReg[6]_i_171_n_0\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \dataByteReg[6]_i_172_n_0\,
      O => \dataByteReg[6]_i_134_n_0\
    );
\dataByteReg[6]_i_135\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFE0FFFFFFE00000"
    )
        port map (
      I0 => \lineDigitsReg_reg[4]_3\(1),
      I1 => \lineDigitsReg_reg[4]_3\(2),
      I2 => \lineDigitsReg_reg[4]_3\(3),
      I3 => \lineDigitsReg_reg[4]_3\(0),
      I4 => \dataByteReg[6]_i_173_n_0\,
      I5 => \dataByteReg[6]_i_174_n_0\,
      O => \dataByteReg[6]_i_135_n_0\
    );
\dataByteReg[6]_i_136\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFE0FFFFFFE00000"
    )
        port map (
      I0 => \lineDigitsReg_reg[2]_1\(1),
      I1 => \lineDigitsReg_reg[2]_1\(2),
      I2 => \lineDigitsReg_reg[2]_1\(3),
      I3 => \lineDigitsReg_reg[2]_1\(0),
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_175_n_0\,
      O => \dataByteReg[6]_i_136_n_0\
    );
\dataByteReg[6]_i_137\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_137_n_0\
    );
\dataByteReg[6]_i_138\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFE0FFFFFFE00000"
    )
        port map (
      I0 => \lastDigitsReg_reg[4]_18\(1),
      I1 => \lastDigitsReg_reg[4]_18\(2),
      I2 => \lastDigitsReg_reg[4]_18\(3),
      I3 => \lastDigitsReg_reg[4]_18\(0),
      I4 => \dataByteReg[6]_i_173_n_0\,
      I5 => \dataByteReg[6]_i_176_n_0\,
      O => \dataByteReg[6]_i_138_n_0\
    );
\dataByteReg[6]_i_139\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA00F0FFCCFFF000"
    )
        port map (
      I0 => \dataByteReg[6]_i_177_n_0\,
      I1 => \dataByteReg[6]_i_178_n_0\,
      I2 => \dataByteReg[6]_i_179_n_0\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_139_n_0\
    );
\dataByteReg[6]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B0B0B0B0E4E6E63E"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_29_n_0\,
      I2 => \dataByteReg[6]_i_28_n_0\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_14_n_0\
    );
\dataByteReg[6]_i_140\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5DFF5D00"
    )
        port map (
      I0 => next3Kind(0),
      I1 => next3Kind(2),
      I2 => next3Kind(1),
      I3 => \dataByteReg[6]_i_117_n_0\,
      I4 => \dataByteReg[6]_i_180_n_0\,
      O => \dataByteReg[6]_i_140_n_0\
    );
\dataByteReg[6]_i_141\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"40004F0040004000"
    )
        port map (
      I0 => \scoreDigitsReg_reg[1]_5\(3),
      I1 => \scoreDigitsReg_reg[1]_5\(1),
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \scoreDigitsReg_reg[0]_4\(3),
      I5 => \scoreDigitsReg_reg[0]_4\(1),
      O => \dataByteReg[6]_i_141_n_0\
    );
\dataByteReg[6]_i_142\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000022222E22"
    )
        port map (
      I0 => \dataByteReg[6]_i_181_n_0\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \scoreDigitsReg_reg[3]_7\(1),
      I4 => \scoreDigitsReg_reg[3]_7\(3),
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_142_n_0\
    );
\dataByteReg[6]_i_143\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2224"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_143_n_0\
    );
\dataByteReg[6]_i_145\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA003000AAFF0000"
    )
        port map (
      I0 => \dataByteReg[6]_i_184_n_0\,
      I1 => \highDigitsReg_reg[0]_9\(3),
      I2 => \highDigitsReg_reg[0]_9\(1),
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_145_n_0\
    );
\dataByteReg[6]_i_146\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \highDigitsReg_reg[4]_13\(1),
      I1 => \highDigitsReg_reg[4]_13\(3),
      I2 => \dataByteReg[6]_i_173_n_0\,
      I3 => \highDigitsReg_reg[3]_12\(1),
      I4 => \highDigitsReg_reg[3]_12\(3),
      O => \dataByteReg[6]_i_146_n_0\
    );
\dataByteReg[6]_i_147\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA003000AAFF0000"
    )
        port map (
      I0 => \dataByteReg[6]_i_185_n_0\,
      I1 => \lastDigitsReg_reg[0]_14\(3),
      I2 => \lastDigitsReg_reg[0]_14\(1),
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_147_n_0\
    );
\dataByteReg[6]_i_148\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020AA2000200020"
    )
        port map (
      I0 => \dataByteReg[6]_i_137_n_0\,
      I1 => \lastDigitsReg_reg[3]_17\(3),
      I2 => \lastDigitsReg_reg[3]_17\(1),
      I3 => \dataByteReg[6]_i_173_n_0\,
      I4 => \lastDigitsReg_reg[4]_18\(3),
      I5 => \lastDigitsReg_reg[4]_18\(1),
      O => \dataByteReg[6]_i_148_n_0\
    );
\dataByteReg[6]_i_149\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8BFF8B00"
    )
        port map (
      I0 => next3Kind(1),
      I1 => next3Kind(0),
      I2 => next3Kind(2),
      I3 => \dataByteReg[6]_i_117_n_0\,
      I4 => \dataByteReg[6]_i_186_n_0\,
      O => \dataByteReg[6]_i_149_n_0\
    );
\dataByteReg[6]_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00150000"
    )
        port map (
      I0 => \ch1__0\,
      I1 => \dataByteReg[6]_i_40_n_0\,
      I2 => \dataByteReg[6]_i_41_n_0\,
      I3 => in29(1),
      I4 => in29(0),
      O => \dataByteReg[6]_i_15_n_0\
    );
\dataByteReg[6]_i_150\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_150_n_0\
    );
\dataByteReg[6]_i_151\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"404F40400F0F0F0F"
    )
        port map (
      I0 => \scoreDigitsReg_reg[1]_5\(3),
      I1 => \scoreDigitsReg_reg[1]_5\(2),
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \scoreDigitsReg_reg[0]_4\(3),
      I4 => \scoreDigitsReg_reg[0]_4\(2),
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_151_n_0\
    );
\dataByteReg[6]_i_152\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000022222E22"
    )
        port map (
      I0 => \dataByteReg[6]_i_187_n_0\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \scoreDigitsReg_reg[3]_7\(2),
      I4 => \scoreDigitsReg_reg[3]_7\(3),
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_152_n_0\
    );
\dataByteReg[6]_i_153\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA003000AAFF0000"
    )
        port map (
      I0 => \dataByteReg[6]_i_188_n_0\,
      I1 => \highDigitsReg_reg[0]_9\(3),
      I2 => \highDigitsReg_reg[0]_9\(2),
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_153_n_0\
    );
\dataByteReg[6]_i_154\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020AA2000200020"
    )
        port map (
      I0 => \dataByteReg[6]_i_137_n_0\,
      I1 => \highDigitsReg_reg[3]_12\(3),
      I2 => \highDigitsReg_reg[3]_12\(2),
      I3 => \dataByteReg[6]_i_173_n_0\,
      I4 => \highDigitsReg_reg[4]_13\(3),
      I5 => \highDigitsReg_reg[4]_13\(2),
      O => \dataByteReg[6]_i_154_n_0\
    );
\dataByteReg[6]_i_155\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \lineDigitsReg_reg[4]_3\(2),
      I1 => \lineDigitsReg_reg[4]_3\(3),
      I2 => \dataByteReg[6]_i_173_n_0\,
      I3 => \lineDigitsReg_reg[3]_2\(2),
      I4 => \lineDigitsReg_reg[3]_2\(3),
      O => \dataByteReg[6]_i_155_n_0\
    );
\dataByteReg[6]_i_156\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020AA2000200020"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \lineDigitsReg_reg[1]_0\(3),
      I2 => \lineDigitsReg_reg[1]_0\(2),
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \lineDigitsReg_reg[2]_1\(3),
      I5 => \lineDigitsReg_reg[2]_1\(2),
      O => \dataByteReg[6]_i_156_n_0\
    );
\dataByteReg[6]_i_157\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFDFFFFF"
    )
        port map (
      I0 => levelDisplay(3),
      I1 => levelDisplay(0),
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \ch1__0\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => levelDisplay(1),
      O => \dataByteReg[6]_i_157_n_0\
    );
\dataByteReg[6]_i_158\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020AA2000200020"
    )
        port map (
      I0 => \dataByteReg[6]_i_137_n_0\,
      I1 => \lastDigitsReg_reg[3]_17\(3),
      I2 => \lastDigitsReg_reg[3]_17\(2),
      I3 => \dataByteReg[6]_i_173_n_0\,
      I4 => \lastDigitsReg_reg[4]_18\(3),
      I5 => \lastDigitsReg_reg[4]_18\(2),
      O => \dataByteReg[6]_i_158_n_0\
    );
\dataByteReg[6]_i_159\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFF3000AA0000FF"
    )
        port map (
      I0 => \dataByteReg[6]_i_189_n_0\,
      I1 => \lastDigitsReg_reg[0]_14\(3),
      I2 => \lastDigitsReg_reg[0]_14\(2),
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_159_n_0\
    );
\dataByteReg[6]_i_160\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DB"
    )
        port map (
      I0 => next2Kind(0),
      I1 => next2Kind(2),
      I2 => next2Kind(1),
      O => \dataByteReg[6]_i_160_n_0\
    );
\dataByteReg[6]_i_161\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => next2Kind(0),
      I1 => next2Kind(1),
      I2 => next2Kind(2),
      O => \dataByteReg[6]_i_161_n_0\
    );
\dataByteReg[6]_i_162\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"16"
    )
        port map (
      I0 => next2Kind(0),
      I1 => next2Kind(1),
      I2 => next2Kind(2),
      O => \dataByteReg[6]_i_162_n_0\
    );
\dataByteReg[6]_i_163\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEAFFFF"
    )
        port map (
      I0 => \scoreDigitsReg_reg[0]_4\(0),
      I1 => \scoreDigitsReg_reg[0]_4\(3),
      I2 => \scoreDigitsReg_reg[0]_4\(2),
      I3 => \scoreDigitsReg_reg[0]_4\(1),
      I4 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_163_n_0\
    );
\dataByteReg[6]_i_164\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8A8A888"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \scoreDigitsReg_reg[1]_5\(0),
      I2 => \scoreDigitsReg_reg[1]_5\(3),
      I3 => \scoreDigitsReg_reg[1]_5\(2),
      I4 => \scoreDigitsReg_reg[1]_5\(1),
      O => \dataByteReg[6]_i_164_n_0\
    );
\dataByteReg[6]_i_165\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \scoreDigitsReg_reg[2]_6\(1),
      I1 => \scoreDigitsReg_reg[2]_6\(2),
      I2 => \scoreDigitsReg_reg[2]_6\(3),
      I3 => \scoreDigitsReg_reg[2]_6\(0),
      O => \dataByteReg[6]_i_165_n_0\
    );
\dataByteReg[6]_i_166\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \scoreDigitsReg_reg[4]_8\(1),
      I1 => \scoreDigitsReg_reg[4]_8\(2),
      I2 => \scoreDigitsReg_reg[4]_8\(3),
      I3 => \scoreDigitsReg_reg[4]_8\(0),
      O => \dataByteReg[6]_i_166_n_0\
    );
\dataByteReg[6]_i_167\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000EEEA"
    )
        port map (
      I0 => \scoreDigitsReg_reg[3]_7\(0),
      I1 => \scoreDigitsReg_reg[3]_7\(3),
      I2 => \scoreDigitsReg_reg[3]_7\(2),
      I3 => \scoreDigitsReg_reg[3]_7\(1),
      I4 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_167_n_0\
    );
\dataByteReg[6]_i_168\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \highDigitsReg_reg[2]_11\(1),
      I1 => \highDigitsReg_reg[2]_11\(2),
      I2 => \highDigitsReg_reg[2]_11\(3),
      I3 => \highDigitsReg_reg[2]_11\(0),
      O => \dataByteReg[6]_i_168_n_0\
    );
\dataByteReg[6]_i_169\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \highDigitsReg_reg[1]_10\(1),
      I1 => \highDigitsReg_reg[1]_10\(2),
      I2 => \highDigitsReg_reg[1]_10\(3),
      I3 => \highDigitsReg_reg[1]_10\(0),
      O => \dataByteReg[6]_i_169_n_0\
    );
\dataByteReg[6]_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000155"
    )
        port map (
      I0 => \charIndex_reg_n_0_[3]\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_17_n_0\
    );
\dataByteReg[6]_i_170\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8A8A888"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \highDigitsReg_reg[0]_9\(0),
      I2 => \highDigitsReg_reg[0]_9\(3),
      I3 => \highDigitsReg_reg[0]_9\(2),
      I4 => \highDigitsReg_reg[0]_9\(1),
      O => \dataByteReg[6]_i_170_n_0\
    );
\dataByteReg[6]_i_171\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \highDigitsReg_reg[3]_12\(1),
      I1 => \highDigitsReg_reg[3]_12\(2),
      I2 => \highDigitsReg_reg[3]_12\(3),
      I3 => \highDigitsReg_reg[3]_12\(0),
      O => \dataByteReg[6]_i_171_n_0\
    );
\dataByteReg[6]_i_172\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \highDigitsReg_reg[4]_13\(1),
      I1 => \highDigitsReg_reg[4]_13\(2),
      I2 => \highDigitsReg_reg[4]_13\(3),
      I3 => \highDigitsReg_reg[4]_13\(0),
      O => \dataByteReg[6]_i_172_n_0\
    );
\dataByteReg[6]_i_173\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \charIndex_reg_n_0_[2]\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_173_n_0\
    );
\dataByteReg[6]_i_174\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \lineDigitsReg_reg[3]_2\(1),
      I1 => \lineDigitsReg_reg[3]_2\(2),
      I2 => \lineDigitsReg_reg[3]_2\(3),
      I3 => \lineDigitsReg_reg[3]_2\(0),
      O => \dataByteReg[6]_i_174_n_0\
    );
\dataByteReg[6]_i_175\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \lineDigitsReg_reg[1]_0\(1),
      I1 => \lineDigitsReg_reg[1]_0\(2),
      I2 => \lineDigitsReg_reg[1]_0\(3),
      I3 => \lineDigitsReg_reg[1]_0\(0),
      O => \dataByteReg[6]_i_175_n_0\
    );
\dataByteReg[6]_i_176\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \lastDigitsReg_reg[3]_17\(1),
      I1 => \lastDigitsReg_reg[3]_17\(2),
      I2 => \lastDigitsReg_reg[3]_17\(3),
      I3 => \lastDigitsReg_reg[3]_17\(0),
      O => \dataByteReg[6]_i_176_n_0\
    );
\dataByteReg[6]_i_177\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \lastDigitsReg_reg[2]_16\(1),
      I1 => \lastDigitsReg_reg[2]_16\(2),
      I2 => \lastDigitsReg_reg[2]_16\(3),
      I3 => \lastDigitsReg_reg[2]_16\(0),
      O => \dataByteReg[6]_i_177_n_0\
    );
\dataByteReg[6]_i_178\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFE0"
    )
        port map (
      I0 => \lastDigitsReg_reg[1]_15\(1),
      I1 => \lastDigitsReg_reg[1]_15\(2),
      I2 => \lastDigitsReg_reg[1]_15\(3),
      I3 => \lastDigitsReg_reg[1]_15\(0),
      O => \dataByteReg[6]_i_178_n_0\
    );
\dataByteReg[6]_i_179\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8A8A888"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \lastDigitsReg_reg[0]_14\(0),
      I2 => \lastDigitsReg_reg[0]_14\(3),
      I3 => \lastDigitsReg_reg[0]_14\(2),
      I4 => \lastDigitsReg_reg[0]_14\(1),
      O => \dataByteReg[6]_i_179_n_0\
    );
\dataByteReg[6]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => in29(0),
      I1 => in29(1),
      O => \dataByteReg[6]_i_18_n_0\
    );
\dataByteReg[6]_i_180\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"5D"
    )
        port map (
      I0 => next2Kind(0),
      I1 => next2Kind(2),
      I2 => next2Kind(1),
      O => \dataByteReg[6]_i_180_n_0\
    );
\dataByteReg[6]_i_181\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \scoreDigitsReg_reg[4]_8\(1),
      I1 => \scoreDigitsReg_reg[4]_8\(3),
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \scoreDigitsReg_reg[2]_6\(1),
      I4 => \scoreDigitsReg_reg[2]_6\(3),
      O => \dataByteReg[6]_i_181_n_0\
    );
\dataByteReg[6]_i_182\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"88B8"
    )
        port map (
      I0 => \dataByteReg[6]_i_190_n_0\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_182_n_0\
    );
\dataByteReg[6]_i_183\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020AA2000200020"
    )
        port map (
      I0 => \dataByteReg[6]_i_137_n_0\,
      I1 => \lineDigitsReg_reg[3]_2\(3),
      I2 => \lineDigitsReg_reg[3]_2\(1),
      I3 => \dataByteReg[6]_i_173_n_0\,
      I4 => \lineDigitsReg_reg[4]_3\(3),
      I5 => \lineDigitsReg_reg[4]_3\(1),
      O => \dataByteReg[6]_i_183_n_0\
    );
\dataByteReg[6]_i_184\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \highDigitsReg_reg[2]_11\(1),
      I1 => \highDigitsReg_reg[2]_11\(3),
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \highDigitsReg_reg[1]_10\(1),
      I4 => \highDigitsReg_reg[1]_10\(3),
      O => \dataByteReg[6]_i_184_n_0\
    );
\dataByteReg[6]_i_185\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \lastDigitsReg_reg[2]_16\(1),
      I1 => \lastDigitsReg_reg[2]_16\(3),
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \lastDigitsReg_reg[1]_15\(1),
      I4 => \lastDigitsReg_reg[1]_15\(3),
      O => \dataByteReg[6]_i_185_n_0\
    );
\dataByteReg[6]_i_186\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8B"
    )
        port map (
      I0 => next2Kind(1),
      I1 => next2Kind(0),
      I2 => next2Kind(2),
      O => \dataByteReg[6]_i_186_n_0\
    );
\dataByteReg[6]_i_187\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \scoreDigitsReg_reg[4]_8\(2),
      I1 => \scoreDigitsReg_reg[4]_8\(3),
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \scoreDigitsReg_reg[2]_6\(2),
      I4 => \scoreDigitsReg_reg[2]_6\(3),
      O => \dataByteReg[6]_i_187_n_0\
    );
\dataByteReg[6]_i_188\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \highDigitsReg_reg[2]_11\(2),
      I1 => \highDigitsReg_reg[2]_11\(3),
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \highDigitsReg_reg[1]_10\(2),
      I4 => \highDigitsReg_reg[1]_10\(3),
      O => \dataByteReg[6]_i_188_n_0\
    );
\dataByteReg[6]_i_189\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20202F20"
    )
        port map (
      I0 => \lastDigitsReg_reg[2]_16\(2),
      I1 => \lastDigitsReg_reg[2]_16\(3),
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \lastDigitsReg_reg[1]_15\(2),
      I4 => \lastDigitsReg_reg[1]_15\(3),
      O => \dataByteReg[6]_i_189_n_0\
    );
\dataByteReg[6]_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C808C8C8C8080808"
    )
        port map (
      I0 => \dataByteReg[6]_i_44_n_0\,
      I1 => in29(1),
      I2 => in29(0),
      I3 => \dataByteReg[6]_i_45_n_0\,
      I4 => \ch1__0\,
      I5 => \dataByteReg[6]_i_46_n_0\,
      O => \dataByteReg[6]_i_19_n_0\
    );
\dataByteReg[6]_i_190\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222000000F0FFFF"
    )
        port map (
      I0 => \lineDigitsReg_reg[2]_1\(1),
      I1 => \lineDigitsReg_reg[2]_1\(3),
      I2 => \lineDigitsReg_reg[1]_0\(1),
      I3 => \lineDigitsReg_reg[1]_0\(3),
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_190_n_0\
    );
\dataByteReg[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000005400040"
    )
        port map (
      I0 => \dataByteReg[6]_i_3_n_0\,
      I1 => \dataByteReg[6]_i_4_n_0\,
      I2 => \dataByteReg[6]_i_5_n_0\,
      I3 => \dataByteReg[6]_i_6_n_0\,
      I4 => \dataByteReg[6]_i_7_n_0\,
      I5 => \oled_byte1__3\,
      O => oled_byte(6)
    );
\dataByteReg[6]_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFEEEEEFEFEEAE"
    )
        port map (
      I0 => \ch1__0\,
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_20_n_0\
    );
\dataByteReg[6]_i_21\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \dataByteReg[6]_i_47_n_0\,
      I1 => stateCode(1),
      I2 => \dataByteReg[6]_i_48_n_0\,
      I3 => stateCode(2),
      I4 => \dataByteReg[6]_i_49_n_0\,
      O => \p_0_out__0\(5)
    );
\dataByteReg[6]_i_22\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEFFFE00"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \ch1__0\,
      I4 => \dataByteReg[6]_i_50_n_0\,
      O => \dataByteReg[6]_i_22_n_0\
    );
\dataByteReg[6]_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFAFFFAFFFFFFEA"
    )
        port map (
      I0 => \charIndex_reg_n_0_[3]\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[4]\,
      I4 => \dataByteReg[6]_i_51_n_0\,
      I5 => \ch1__0\,
      O => \dataByteReg[6]_i_23_n_0\
    );
\dataByteReg[6]_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001454"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[0]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_30_n_0\,
      I5 => \dataByteReg[6]_i_29_n_0\,
      O => \dataByteReg[6]_i_24_n_0\
    );
\dataByteReg[6]_i_25\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"101010107F7DFD10"
    )
        port map (
      I0 => \dataByteReg[6]_i_30_n_0\,
      I1 => \dataByteReg[6]_i_28_n_0\,
      I2 => \dataByteReg[6]_i_29_n_0\,
      I3 => \charColumn_reg_n_0_[0]\,
      I4 => \charColumn_reg_n_0_[1]\,
      I5 => \charColumn_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_25_n_0\
    );
\dataByteReg[6]_i_26\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000400"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_30_n_0\,
      I5 => \dataByteReg[6]_i_29_n_0\,
      O => \dataByteReg[6]_i_26_n_0\
    );
\dataByteReg[6]_i_27\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \charIndex_reg_n_0_[2]\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_27_n_0\
    );
\dataByteReg[6]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFAACCF000AACC"
    )
        port map (
      I0 => \dataByteReg[6]_i_52_n_0\,
      I1 => \p_0_out__0\(0),
      I2 => \dataByteReg[6]_i_54_n_0\,
      I3 => in29(0),
      I4 => in29(1),
      I5 => \dataByteReg[6]_i_55_n_0\,
      O => \dataByteReg[6]_i_28_n_0\
    );
\dataByteReg[6]_i_29\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFAACCF000AACC"
    )
        port map (
      I0 => \dataByteReg[6]_i_56_n_0\,
      I1 => \p_0_out__0\(1),
      I2 => \dataByteReg_reg[6]_i_58_n_0\,
      I3 => in29(0),
      I4 => in29(1),
      I5 => \dataByteReg[6]_i_59_n_0\,
      O => \dataByteReg[6]_i_29_n_0\
    );
\dataByteReg[6]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_3_n_0\
    );
\dataByteReg[6]_i_30\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFAACCF000AACC"
    )
        port map (
      I0 => \dataByteReg[6]_i_60_n_0\,
      I1 => \p_0_out__0\(2),
      I2 => \dataByteReg[6]_i_62_n_0\,
      I3 => in29(0),
      I4 => in29(1),
      I5 => \dataByteReg[6]_i_63_n_0\,
      O => \dataByteReg[6]_i_30_n_0\
    );
\dataByteReg[6]_i_31\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00002E22"
    )
        port map (
      I0 => \dataByteReg[6]_i_64_n_0\,
      I1 => \dataByteReg[6]_i_40_n_0\,
      I2 => \dataByteReg[6]_i_41_n_0\,
      I3 => \dataByteReg[6]_i_65_n_0\,
      I4 => \ch1__0\,
      O => \dataByteReg[6]_i_31_n_0\
    );
\dataByteReg[6]_i_32\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF40EF45EF40EA40"
    )
        port map (
      I0 => stateCode(1),
      I1 => \dataByteReg[6]_i_66_n_0\,
      I2 => stateCode(2),
      I3 => \dataByteReg[6]_i_67_n_0\,
      I4 => stateCode(0),
      I5 => \dataByteReg[6]_i_68_n_0\,
      O => \p_0_out__0\(3)
    );
\dataByteReg[6]_i_33\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3333BBBB00008B88"
    )
        port map (
      I0 => \dataByteReg_reg[6]_i_69_n_0\,
      I1 => \ch1__0\,
      I2 => \dataByteReg[6]_i_70_n_0\,
      I3 => \dataByteReg_reg[6]_i_71_n_0\,
      I4 => \charIndex_reg_n_0_[4]\,
      I5 => \dataByteReg[6]_i_72_n_0\,
      O => \dataByteReg[6]_i_33_n_0\
    );
\dataByteReg[6]_i_34\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222200030000"
    )
        port map (
      I0 => \dataByteReg_reg[6]_i_73_n_0\,
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \dataByteReg[6]_i_74_n_0\,
      I5 => \ch1__0\,
      O => \dataByteReg[6]_i_34_n_0\
    );
\dataByteReg[6]_i_35\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00003808"
    )
        port map (
      I0 => \dataByteReg[6]_i_75_n_0\,
      I1 => \dataByteReg[6]_i_41_n_0\,
      I2 => \dataByteReg[6]_i_40_n_0\,
      I3 => \dataByteReg[6]_i_76_n_0\,
      I4 => \ch1__0\,
      O => \dataByteReg[6]_i_35_n_0\
    );
\dataByteReg[6]_i_36\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF40EF45EF40EA40"
    )
        port map (
      I0 => stateCode(1),
      I1 => \dataByteReg[6]_i_77_n_0\,
      I2 => stateCode(2),
      I3 => \dataByteReg[6]_i_78_n_0\,
      I4 => stateCode(0),
      I5 => \dataByteReg[6]_i_79_n_0\,
      O => \p_0_out__0\(4)
    );
\dataByteReg[6]_i_38\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA0CCCCCCC"
    )
        port map (
      I0 => data0(4),
      I1 => \dataByteReg[6]_i_83_n_0\,
      I2 => \dataByteReg[6]_i_84_n_0\,
      I3 => levelDisplay(3),
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \ch1__0\,
      O => \dataByteReg[6]_i_38_n_0\
    );
\dataByteReg[6]_i_39\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"09"
    )
        port map (
      I0 => stateCode(2),
      I1 => stateCode(0),
      I2 => stateCode(1),
      O => \ch1__0\
    );
\dataByteReg[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \dataByteReg[6]_i_9_n_0\,
      I1 => \dataByteReg[6]_i_10_n_0\,
      I2 => \dataByteReg[6]_i_11_n_0\,
      I3 => \dataByteReg[6]_i_12_n_0\,
      I4 => \dataByteReg[6]_i_13_n_0\,
      I5 => \dataByteReg[6]_i_14_n_0\,
      O => \dataByteReg[6]_i_4_n_0\
    );
\dataByteReg[6]_i_40\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEEAFFAA"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_40_n_0\
    );
\dataByteReg[6]_i_41\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEFF1CFC"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_41_n_0\
    );
\dataByteReg[6]_i_42\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000001133157F"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_42_n_0\
    );
\dataByteReg[6]_i_43\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000C000F000B040F"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => stateCode(0),
      I2 => \charIndex_reg_n_0_[4]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_43_n_0\
    );
\dataByteReg[6]_i_44\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000F3F3FBFF"
    )
        port map (
      I0 => levelDisplay(3),
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \ch1__0\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_85_n_0\,
      O => \dataByteReg[6]_i_44_n_0\
    );
\dataByteReg[6]_i_45\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \charIndex_reg_n_0_[2]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_45_n_0\
    );
\dataByteReg[6]_i_46\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000A90AFF"
    )
        port map (
      I0 => \dataByteReg[6]_i_70_n_0\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_46_n_0\
    );
\dataByteReg[6]_i_47\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEEEA"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \charIndex_reg_n_0_[3]\,
      O => \dataByteReg[6]_i_47_n_0\
    );
\dataByteReg[6]_i_48\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFB3400"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => stateCode(0),
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[3]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_48_n_0\
    );
\dataByteReg[6]_i_49\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFEFCEECCEECC"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_49_n_0\
    );
\dataByteReg[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEAEAAAA"
    )
        port map (
      I0 => \dataByteReg[6]_i_15_n_0\,
      I1 => \dataByteReg_reg[6]_i_16_n_0\,
      I2 => stateCode(1),
      I3 => \dataByteReg[6]_i_17_n_0\,
      I4 => \dataByteReg[6]_i_18_n_0\,
      I5 => \dataByteReg[6]_i_19_n_0\,
      O => \dataByteReg[6]_i_5_n_0\
    );
\dataByteReg[6]_i_50\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFAAFAFEFFBAEA"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_70_n_0\,
      I4 => \charIndex_reg_n_0_[3]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_50_n_0\
    );
\dataByteReg[6]_i_51\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"222A0000"
    )
        port map (
      I0 => \charIndex_reg_n_0_[2]\,
      I1 => levelDisplay(3),
      I2 => levelDisplay(2),
      I3 => levelDisplay(1),
      I4 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_51_n_0\
    );
\dataByteReg[6]_i_52\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00002E22"
    )
        port map (
      I0 => \dataByteReg[6]_i_86_n_0\,
      I1 => \dataByteReg[6]_i_40_n_0\,
      I2 => \dataByteReg[6]_i_41_n_0\,
      I3 => \dataByteReg[6]_i_87_n_0\,
      I4 => \ch1__0\,
      O => \dataByteReg[6]_i_52_n_0\
    );
\dataByteReg[6]_i_53\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF40EF45EF40EA40"
    )
        port map (
      I0 => stateCode(1),
      I1 => \dataByteReg[6]_i_88_n_0\,
      I2 => stateCode(2),
      I3 => \dataByteReg[6]_i_89_n_0\,
      I4 => stateCode(0),
      I5 => \dataByteReg[6]_i_90_n_0\,
      O => \p_0_out__0\(0)
    );
\dataByteReg[6]_i_54\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000B8BB0000B888"
    )
        port map (
      I0 => \dataByteReg_reg[6]_i_91_n_0\,
      I1 => \ch1__0\,
      I2 => \dataByteReg[6]_i_92_n_0\,
      I3 => \dataByteReg[6]_i_70_n_0\,
      I4 => \charIndex_reg_n_0_[4]\,
      I5 => \dataByteReg[6]_i_93_n_0\,
      O => \dataByteReg[6]_i_54_n_0\
    );
\dataByteReg[6]_i_55\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEAEA0AEA0AEAE"
    )
        port map (
      I0 => \dataByteReg[6]_i_94_n_0\,
      I1 => \dataByteReg[6]_i_95_n_0\,
      I2 => \ch1__0\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \dataByteReg[6]_i_96_n_0\,
      I5 => levelDisplay(0),
      O => \dataByteReg[6]_i_55_n_0\
    );
\dataByteReg[6]_i_56\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00002E22"
    )
        port map (
      I0 => \dataByteReg[6]_i_97_n_0\,
      I1 => \dataByteReg[6]_i_40_n_0\,
      I2 => \dataByteReg[6]_i_41_n_0\,
      I3 => \dataByteReg[6]_i_98_n_0\,
      I4 => \ch1__0\,
      O => \dataByteReg[6]_i_56_n_0\
    );
\dataByteReg[6]_i_57\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF40EF45EF40EA40"
    )
        port map (
      I0 => stateCode(1),
      I1 => \dataByteReg[6]_i_99_n_0\,
      I2 => stateCode(2),
      I3 => \dataByteReg[6]_i_100_n_0\,
      I4 => stateCode(0),
      I5 => \dataByteReg[6]_i_101_n_0\,
      O => \p_0_out__0\(1)
    );
\dataByteReg[6]_i_59\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00AA00AA00030000"
    )
        port map (
      I0 => \dataByteReg_reg[6]_i_104_n_0\,
      I1 => \dataByteReg[6]_i_105_n_0\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[4]\,
      I4 => \dataByteReg[6]_i_106_n_0\,
      I5 => \ch1__0\,
      O => \dataByteReg[6]_i_59_n_0\
    );
\dataByteReg[6]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFAACCF000AACC"
    )
        port map (
      I0 => \dataByteReg[6]_i_20_n_0\,
      I1 => \p_0_out__0\(5),
      I2 => \dataByteReg[6]_i_22_n_0\,
      I3 => in29(0),
      I4 => in29(1),
      I5 => \dataByteReg[6]_i_23_n_0\,
      O => \dataByteReg[6]_i_6_n_0\
    );
\dataByteReg[6]_i_60\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00002E22"
    )
        port map (
      I0 => \dataByteReg[6]_i_107_n_0\,
      I1 => \dataByteReg[6]_i_40_n_0\,
      I2 => \dataByteReg[6]_i_41_n_0\,
      I3 => \dataByteReg[6]_i_108_n_0\,
      I4 => \ch1__0\,
      O => \dataByteReg[6]_i_60_n_0\
    );
\dataByteReg[6]_i_61\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF40EF45EF40EA40"
    )
        port map (
      I0 => stateCode(1),
      I1 => \dataByteReg[6]_i_109_n_0\,
      I2 => stateCode(2),
      I3 => \dataByteReg[6]_i_110_n_0\,
      I4 => stateCode(0),
      I5 => \dataByteReg[6]_i_111_n_0\,
      O => \p_0_out__0\(2)
    );
\dataByteReg[6]_i_62\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3333BBBB00008B88"
    )
        port map (
      I0 => \dataByteReg_reg[6]_i_112_n_0\,
      I1 => \ch1__0\,
      I2 => \dataByteReg[6]_i_70_n_0\,
      I3 => \dataByteReg[6]_i_113_n_0\,
      I4 => \charIndex_reg_n_0_[4]\,
      I5 => \dataByteReg[6]_i_114_n_0\,
      O => \dataByteReg[6]_i_62_n_0\
    );
\dataByteReg[6]_i_63\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000F3F3FBFF"
    )
        port map (
      I0 => levelDisplay(2),
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \ch1__0\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \dataByteReg[6]_i_115_n_0\,
      O => \dataByteReg[6]_i_63_n_0\
    );
\dataByteReg[6]_i_64\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF00FFFF00FFDBFF"
    )
        port map (
      I0 => holdKind(1),
      I1 => holdKind(2),
      I2 => holdKind(0),
      I3 => \dataByteReg[6]_i_41_n_0\,
      I4 => \dataByteReg[6]_i_116_n_0\,
      I5 => \dataByteReg[6]_i_117_n_0\,
      O => \dataByteReg[6]_i_64_n_0\
    );
\dataByteReg[6]_i_65\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8B888B8B888B8B8"
    )
        port map (
      I0 => \dataByteReg[6]_i_118_n_0\,
      I1 => \dataByteReg[6]_i_116_n_0\,
      I2 => \dataByteReg[6]_i_117_n_0\,
      I3 => next1Kind(1),
      I4 => next1Kind(2),
      I5 => next1Kind(0),
      O => \dataByteReg[6]_i_65_n_0\
    );
\dataByteReg[6]_i_66\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000820"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[3]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_66_n_0\
    );
\dataByteReg[6]_i_67\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => \dataByteReg[6]_i_119_n_0\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \dataByteReg[6]_i_120_n_0\,
      I3 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_67_n_0\
    );
\dataByteReg[6]_i_68\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000100"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_68_n_0\
    );
\dataByteReg[6]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B833B800"
    )
        port map (
      I0 => \dataByteReg[6]_i_24_n_0\,
      I1 => \dataByteReg[6]_i_11_n_0\,
      I2 => \dataByteReg[6]_i_25_n_0\,
      I3 => \dataByteReg[6]_i_13_n_0\,
      I4 => \dataByteReg[6]_i_26_n_0\,
      O => \dataByteReg[6]_i_7_n_0\
    );
\dataByteReg[6]_i_70\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => stateCode(2),
      I1 => stateCode(0),
      I2 => stateCode(1),
      O => \dataByteReg[6]_i_70_n_0\
    );
\dataByteReg[6]_i_72\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0010000000101010"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \dataByteReg[6]_i_70_n_0\,
      I3 => \charIndex_reg_n_0_[0]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_72_n_0\
    );
\dataByteReg[6]_i_74\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"555555D5"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => levelDisplay(3),
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => levelDisplay(2),
      I4 => levelDisplay(1),
      O => \dataByteReg[6]_i_74_n_0\
    );
\dataByteReg[6]_i_75\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA1404"
    )
        port map (
      I0 => \dataByteReg[6]_i_116_n_0\,
      I1 => holdKind(2),
      I2 => holdKind(1),
      I3 => holdKind(0),
      I4 => \dataByteReg[6]_i_117_n_0\,
      O => \dataByteReg[6]_i_75_n_0\
    );
\dataByteReg[6]_i_76\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8BB888B8BBBBBBBB"
    )
        port map (
      I0 => \dataByteReg[6]_i_127_n_0\,
      I1 => \dataByteReg[6]_i_116_n_0\,
      I2 => next1Kind(2),
      I3 => next1Kind(1),
      I4 => next1Kind(0),
      I5 => \dataByteReg[6]_i_117_n_0\,
      O => \dataByteReg[6]_i_76_n_0\
    );
\dataByteReg[6]_i_77\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000022051"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[3]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_77_n_0\
    );
\dataByteReg[6]_i_78\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000007A9"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_78_n_0\
    );
\dataByteReg[6]_i_79\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000667B5D"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => menuSel,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_79_n_0\
    );
\dataByteReg[6]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF0808080808"
    )
        port map (
      I0 => \charColumn_reg_n_0_[2]\,
      I1 => \charColumn_reg_n_0_[0]\,
      I2 => \charColumn_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \dataByteReg[6]_i_27_n_0\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \oled_byte1__3\
    );
\dataByteReg[6]_i_80\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000D00002300"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[1]\,
      I2 => \dataByteReg[6]_i_70_n_0\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[4]\,
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_80_n_0\
    );
\dataByteReg[6]_i_81\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000005E0"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[0]\,
      I2 => \charIndex_reg_n_0_[2]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_81_n_0\
    );
\dataByteReg[6]_i_82\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000011EA"
    )
        port map (
      I0 => \charIndex_reg_n_0_[1]\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[0]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \charIndex_reg_n_0_[4]\,
      O => data0(4)
    );
\dataByteReg[6]_i_83\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_83_n_0\
    );
\dataByteReg[6]_i_84\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => levelDisplay(1),
      I1 => levelDisplay(2),
      O => \dataByteReg[6]_i_84_n_0\
    );
\dataByteReg[6]_i_85\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFF1FFF1FFF1"
    )
        port map (
      I0 => \dataByteReg[6]_i_128_n_0\,
      I1 => levelDisplay(1),
      I2 => \charIndex_reg_n_0_[4]\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \ch1__0\,
      I5 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_85_n_0\
    );
\dataByteReg[6]_i_86\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FF0000FF1600"
    )
        port map (
      I0 => holdKind(2),
      I1 => holdKind(1),
      I2 => holdKind(0),
      I3 => \dataByteReg[6]_i_41_n_0\,
      I4 => \dataByteReg[6]_i_117_n_0\,
      I5 => \dataByteReg[6]_i_116_n_0\,
      O => \dataByteReg[6]_i_86_n_0\
    );
\dataByteReg[6]_i_87\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888888B888B8B888"
    )
        port map (
      I0 => \dataByteReg[6]_i_129_n_0\,
      I1 => \dataByteReg[6]_i_116_n_0\,
      I2 => \dataByteReg[6]_i_117_n_0\,
      I3 => next1Kind(2),
      I4 => next1Kind(1),
      I5 => next1Kind(0),
      O => \dataByteReg[6]_i_87_n_0\
    );
\dataByteReg[6]_i_88\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0203020300030102"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[1]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_88_n_0\
    );
\dataByteReg[6]_i_89\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFE200E2"
    )
        port map (
      I0 => \dataByteReg[6]_i_130_n_0\,
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \dataByteReg_reg[6]_i_131_n_0\,
      I3 => \charIndex_reg_n_0_[3]\,
      I4 => \dataByteReg[6]_i_132_n_0\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_89_n_0\
    );
\dataByteReg[6]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000FF00F1"
    )
        port map (
      I0 => \charColumn_reg_n_0_[0]\,
      I1 => \charColumn_reg_n_0_[1]\,
      I2 => \charColumn_reg_n_0_[2]\,
      I3 => \dataByteReg[6]_i_28_n_0\,
      I4 => \dataByteReg[6]_i_29_n_0\,
      I5 => \dataByteReg[6]_i_30_n_0\,
      O => \dataByteReg[6]_i_9_n_0\
    );
\dataByteReg[6]_i_90\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000033C4A6"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => menuSel,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[4]\,
      O => \dataByteReg[6]_i_90_n_0\
    );
\dataByteReg[6]_i_92\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"26"
    )
        port map (
      I0 => \charIndex_reg_n_0_[0]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[2]\,
      O => \dataByteReg[6]_i_92_n_0\
    );
\dataByteReg[6]_i_93\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"300033BB30330088"
    )
        port map (
      I0 => \dataByteReg[6]_i_135_n_0\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \dataByteReg[6]_i_136_n_0\,
      I3 => \charIndex_reg_n_0_[1]\,
      I4 => \charIndex_reg_n_0_[2]\,
      I5 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_93_n_0\
    );
\dataByteReg[6]_i_94\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000222220000000"
    )
        port map (
      I0 => \ch1__0\,
      I1 => \charIndex_reg_n_0_[4]\,
      I2 => \dataByteReg[6]_i_137_n_0\,
      I3 => \dataByteReg[6]_i_138_n_0\,
      I4 => \charIndex_reg_n_0_[3]\,
      I5 => \dataByteReg[6]_i_139_n_0\,
      O => \dataByteReg[6]_i_94_n_0\
    );
\dataByteReg[6]_i_95\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00111000"
    )
        port map (
      I0 => \charIndex_reg_n_0_[4]\,
      I1 => \charIndex_reg_n_0_[3]\,
      I2 => \charIndex_reg_n_0_[1]\,
      I3 => \charIndex_reg_n_0_[2]\,
      I4 => \charIndex_reg_n_0_[0]\,
      O => \dataByteReg[6]_i_95_n_0\
    );
\dataByteReg[6]_i_96\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"57"
    )
        port map (
      I0 => levelDisplay(3),
      I1 => levelDisplay(2),
      I2 => levelDisplay(1),
      O => \dataByteReg[6]_i_96_n_0\
    );
\dataByteReg[6]_i_97\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFF5D00"
    )
        port map (
      I0 => holdKind(0),
      I1 => holdKind(2),
      I2 => holdKind(1),
      I3 => \dataByteReg[6]_i_41_n_0\,
      I4 => \dataByteReg[6]_i_117_n_0\,
      I5 => \dataByteReg[6]_i_116_n_0\,
      O => \dataByteReg[6]_i_97_n_0\
    );
\dataByteReg[6]_i_98\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88B88888B8B8B8B8"
    )
        port map (
      I0 => \dataByteReg[6]_i_140_n_0\,
      I1 => \dataByteReg[6]_i_116_n_0\,
      I2 => \dataByteReg[6]_i_117_n_0\,
      I3 => next1Kind(1),
      I4 => next1Kind(2),
      I5 => next1Kind(0),
      O => \dataByteReg[6]_i_98_n_0\
    );
\dataByteReg[6]_i_99\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001000800080022"
    )
        port map (
      I0 => stateCode(0),
      I1 => \charIndex_reg_n_0_[2]\,
      I2 => \charIndex_reg_n_0_[3]\,
      I3 => \charIndex_reg_n_0_[4]\,
      I4 => \charIndex_reg_n_0_[0]\,
      I5 => \charIndex_reg_n_0_[1]\,
      O => \dataByteReg[6]_i_99_n_0\
    );
\dataByteReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(0),
      Q => \dataByteReg_reg_n_0_[0]\,
      R => rst
    );
\dataByteReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(1),
      Q => \dataByteReg_reg_n_0_[1]\,
      R => rst
    );
\dataByteReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(2),
      Q => \dataByteReg_reg_n_0_[2]\,
      R => rst
    );
\dataByteReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(3),
      Q => \dataByteReg_reg_n_0_[3]\,
      R => rst
    );
\dataByteReg_reg[3]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \dataByteReg_reg[3]_i_4_n_0\,
      I1 => \dataByteReg_reg[3]_i_5_n_0\,
      O => \dataByteReg_reg[3]_i_2_n_0\,
      S => \dataByteReg[6]_i_11_n_0\
    );
\dataByteReg_reg[3]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[3]_i_8_n_0\,
      I1 => \dataByteReg[3]_i_9_n_0\,
      O => \dataByteReg_reg[3]_i_4_n_0\,
      S => \dataByteReg[6]_i_13_n_0\
    );
\dataByteReg_reg[3]_i_5\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[3]_i_10_n_0\,
      I1 => \dataByteReg[3]_i_11_n_0\,
      O => \dataByteReg_reg[3]_i_5_n_0\,
      S => \dataByteReg[6]_i_13_n_0\
    );
\dataByteReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(4),
      Q => \dataByteReg_reg_n_0_[4]\,
      R => rst
    );
\dataByteReg_reg[4]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \dataByteReg_reg[4]_i_4_n_0\,
      I1 => \dataByteReg_reg[4]_i_5_n_0\,
      O => \dataByteReg_reg[4]_i_2_n_0\,
      S => \dataByteReg[6]_i_11_n_0\
    );
\dataByteReg_reg[4]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[4]_i_8_n_0\,
      I1 => \dataByteReg[4]_i_9_n_0\,
      O => \dataByteReg_reg[4]_i_4_n_0\,
      S => \dataByteReg[6]_i_13_n_0\
    );
\dataByteReg_reg[4]_i_5\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[4]_i_10_n_0\,
      I1 => \dataByteReg[4]_i_11_n_0\,
      O => \dataByteReg_reg[4]_i_5_n_0\,
      S => \dataByteReg[6]_i_13_n_0\
    );
\dataByteReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(5),
      Q => \dataByteReg_reg_n_0_[5]\,
      R => rst
    );
\dataByteReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => dataByteReg(0),
      D => oled_byte(6),
      Q => \dataByteReg_reg_n_0_[6]\,
      R => rst
    );
\dataByteReg_reg[6]_i_104\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_147_n_0\,
      I1 => \dataByteReg[6]_i_148_n_0\,
      O => \dataByteReg_reg[6]_i_104_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
\dataByteReg_reg[6]_i_112\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_153_n_0\,
      I1 => \dataByteReg[6]_i_154_n_0\,
      O => \dataByteReg_reg[6]_i_112_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
\dataByteReg_reg[6]_i_131\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_163_n_0\,
      I1 => \dataByteReg[6]_i_164_n_0\,
      O => \dataByteReg_reg[6]_i_131_n_0\,
      S => \charIndex_reg_n_0_[0]\
    );
\dataByteReg_reg[6]_i_144\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_182_n_0\,
      I1 => \dataByteReg[6]_i_183_n_0\,
      O => \dataByteReg_reg[6]_i_144_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
\dataByteReg_reg[6]_i_16\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_42_n_0\,
      I1 => \dataByteReg[6]_i_43_n_0\,
      O => \dataByteReg_reg[6]_i_16_n_0\,
      S => stateCode(2)
    );
\dataByteReg_reg[6]_i_37\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_80_n_0\,
      I1 => \dataByteReg[6]_i_81_n_0\,
      O => \dataByteReg_reg[6]_i_37_n_0\,
      S => \ch1__0\
    );
\dataByteReg_reg[6]_i_58\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_102_n_0\,
      I1 => \dataByteReg[6]_i_103_n_0\,
      O => \dataByteReg_reg[6]_i_58_n_0\,
      S => \ch1__0\
    );
\dataByteReg_reg[6]_i_69\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_121_n_0\,
      I1 => \dataByteReg[6]_i_122_n_0\,
      O => \dataByteReg_reg[6]_i_69_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
\dataByteReg_reg[6]_i_71\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_123_n_0\,
      I1 => \dataByteReg[6]_i_124_n_0\,
      O => \dataByteReg_reg[6]_i_71_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
\dataByteReg_reg[6]_i_73\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_125_n_0\,
      I1 => \dataByteReg[6]_i_126_n_0\,
      O => \dataByteReg_reg[6]_i_73_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
\dataByteReg_reg[6]_i_91\: unisim.vcomponents.MUXF7
     port map (
      I0 => \dataByteReg[6]_i_133_n_0\,
      I1 => \dataByteReg[6]_i_134_n_0\,
      O => \dataByteReg_reg[6]_i_91_n_0\,
      S => \charIndex_reg_n_0_[3]\
    );
dataCommandReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF6FD5E10000000"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(2),
      I2 => stateReg(4),
      I3 => stateReg(1),
      I4 => stateReg(3),
      I5 => \^oled_dc\,
      O => dataCommandReg_i_1_n_0
    );
dataCommandReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => dataCommandReg_i_1_n_0,
      Q => \^oled_dc\,
      R => rst
    );
g0_b0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"001F1132"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b0_n_0
    );
g0_b1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0092C831"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b1_n_0
    );
g0_b2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C20313"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b2_n_0
    );
g0_b3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00166119"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b3_n_0
    );
g0_b4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"001C4232"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b4_n_0
    );
g0_b5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C81409"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b5_n_0
    );
g0_b6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"003C60A2"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b6_n_0
    );
g0_b7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00DF712F"
    )
        port map (
      I0 => \initIndex_reg_n_0_[0]\,
      I1 => \initIndex_reg_n_0_[1]\,
      I2 => \initIndex_reg_n_0_[2]\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => g0_b7_n_0
    );
\highDigitsReg[0][3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => convertState,
      I1 => convertBitCount_reg(2),
      I2 => \convertTarget__0\(1),
      I3 => \convertTarget__0\(0),
      I4 => \FSM_sequential_convertTarget[1]_i_2_n_0\,
      I5 => convertBitCount_reg(3),
      O => \highDigitsReg[4]_21\(0)
    );
\highDigitsReg_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd3_out(15),
      Q => \highDigitsReg_reg[0]_9\(0),
      R => rst
    );
\highDigitsReg_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd(16),
      Q => \highDigitsReg_reg[0]_9\(1),
      R => rst
    );
\highDigitsReg_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd(17),
      Q => \highDigitsReg_reg[0]_9\(2),
      R => rst
    );
\highDigitsReg_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd(18),
      Q => \highDigitsReg_reg[0]_9\(3),
      R => rst
    );
\highDigitsReg_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[12]_i_1_n_0\,
      Q => \highDigitsReg_reg[1]_10\(0),
      R => rst
    );
\highDigitsReg_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd3_out(12),
      Q => \highDigitsReg_reg[1]_10\(1),
      R => rst
    );
\highDigitsReg_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd3_out(13),
      Q => \highDigitsReg_reg[1]_10\(2),
      R => rst
    );
\highDigitsReg_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd3_out(14),
      Q => \highDigitsReg_reg[1]_10\(3),
      R => rst
    );
\highDigitsReg_reg[2][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd1_out(7),
      Q => \highDigitsReg_reg[2]_11\(0),
      R => rst
    );
\highDigitsReg_reg[2][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[9]_i_1_n_0\,
      Q => \highDigitsReg_reg[2]_11\(1),
      R => rst
    );
\highDigitsReg_reg[2][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[10]_i_1_n_0\,
      Q => \highDigitsReg_reg[2]_11\(2),
      R => rst
    );
\highDigitsReg_reg[2][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[11]_i_1_n_0\,
      Q => \highDigitsReg_reg[2]_11\(3),
      R => rst
    );
\highDigitsReg_reg[3][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[4]_i_1_n_0\,
      Q => \highDigitsReg_reg[3]_12\(0),
      R => rst
    );
\highDigitsReg_reg[3][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd1_out(4),
      Q => \highDigitsReg_reg[3]_12\(1),
      R => rst
    );
\highDigitsReg_reg[3][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd1_out(5),
      Q => \highDigitsReg_reg[3]_12\(2),
      R => rst
    );
\highDigitsReg_reg[3][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => tempBcd1_out(6),
      Q => \highDigitsReg_reg[3]_12\(3),
      R => rst
    );
\highDigitsReg_reg[4][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBin_reg_n_0_[15]\,
      Q => \highDigitsReg_reg[4]_13\(0),
      R => rst
    );
\highDigitsReg_reg[4][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[1]_i_1_n_0\,
      Q => \highDigitsReg_reg[4]_13\(1),
      R => rst
    );
\highDigitsReg_reg[4][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[2]_i_1_n_0\,
      Q => \highDigitsReg_reg[4]_13\(2),
      R => rst
    );
\highDigitsReg_reg[4][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \highDigitsReg[4]_21\(0),
      D => \convertBcd[3]_i_1_n_0\,
      Q => \highDigitsReg_reg[4]_13\(3),
      R => rst
    );
\holdKindDisplay_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => hold_kind(0),
      Q => holdKind(0),
      R => rst
    );
\holdKindDisplay_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => hold_kind(1),
      Q => holdKind(1),
      R => rst
    );
\holdKindDisplay_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => hold_kind(2),
      Q => holdKind(2),
      R => rst
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(16),
      I1 => waitCount(17),
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => waitCount(18),
      I1 => waitCount(19),
      O => \i__carry__0_i_1__0_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(17),
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => waitCount(14),
      I1 => waitCount(15),
      O => \i__carry__0_i_2__0_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(15),
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(13),
      O => \i__carry__0_i_3__0_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(11),
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => waitCount(12),
      I1 => waitCount(13),
      O => \i__carry__0_i_4__0_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => waitCount(18),
      I1 => waitCount(19),
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(16),
      I1 => waitCount(17),
      O => \i__carry__0_i_5__0_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => waitCount(14),
      I1 => waitCount(15),
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(17),
      I1 => waitCount(16),
      O => \i__carry__0_i_6__0_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(15),
      I1 => waitCount(14),
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_7__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(13),
      I1 => waitCount(12),
      O => \i__carry__0_i_7__0_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => waitCount(12),
      I1 => waitCount(13),
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__0_i_8__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(11),
      I1 => waitCount(10),
      O => \i__carry__0_i_8__0_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(23),
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(24),
      I1 => waitCount(25),
      O => \i__carry__1_i_1__0_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => waitCount(20),
      I1 => waitCount(21),
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(22),
      I1 => waitCount(23),
      O => \i__carry__1_i_2__0_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(20),
      I1 => waitCount(21),
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(26),
      I1 => waitCount(27),
      O => \i__carry__1_i_3__0_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(18),
      I1 => waitCount(19),
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(24),
      I1 => waitCount(25),
      O => \i__carry__1_i_4__0_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(23),
      I1 => waitCount(22),
      O => \i__carry__1_i_5_n_0\
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => waitCount(20),
      I1 => waitCount(21),
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(30),
      I1 => waitCount(31),
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(30),
      I1 => waitCount(31),
      O => \i__carry__2_i_1__0_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(28),
      I1 => waitCount(29),
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(28),
      I1 => waitCount(29),
      O => \i__carry__2_i_2__0_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(26),
      I1 => waitCount(27),
      O => \i__carry__2_i_3_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => refreshCount(10),
      I1 => refreshCount(11),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => refreshCount(18),
      I1 => refreshCount(19),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(30),
      I1 => refreshCount(31),
      O => \i__carry_i_1__1_n_0\
    );
\i__carry_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(22),
      I1 => refreshCount(23),
      O => \i__carry_i_1__2_n_0\
    );
\i__carry_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => waitCount(10),
      I1 => waitCount(11),
      O => \i__carry_i_1__3_n_0\
    );
\i__carry_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(6),
      I1 => waitCount(7),
      O => \i__carry_i_1__4_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(9),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(3),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_2__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(5),
      O => \i__carry_i_2__1_n_0\
    );
\i__carry_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => refreshCount(16),
      I1 => refreshCount(17),
      O => \i__carry_i_2__2_n_0\
    );
\i__carry_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(28),
      I1 => refreshCount(29),
      O => \i__carry_i_2__3_n_0\
    );
\i__carry_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(20),
      I1 => refreshCount(21),
      O => \i__carry_i_2__4_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => waitCount(10),
      I1 => waitCount(11),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(26),
      I1 => refreshCount(27),
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(14),
      I1 => refreshCount(15),
      O => \i__carry_i_3__1_n_0\
    );
\i__carry_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(4),
      I1 => refreshCount(5),
      O => \i__carry_i_3__2_n_0\
    );
\i__carry_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(8),
      I1 => waitCount(9),
      O => \i__carry_i_3__3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => refreshCount(10),
      I1 => refreshCount(11),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(24),
      I1 => refreshCount(25),
      O => \i__carry_i_4__0_n_0\
    );
\i__carry_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(12),
      I1 => refreshCount(13),
      O => \i__carry_i_4__1_n_0\
    );
\i__carry_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(6),
      I1 => waitCount(7),
      O => \i__carry_i_4__2_n_0\
    );
\i__carry_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(8),
      I1 => waitCount(9),
      O => \i__carry_i_4__3_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => refreshCount(18),
      I1 => refreshCount(19),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => refreshCount(22),
      I1 => refreshCount(23),
      O => \i__carry_i_5__0_n_0\
    );
\i__carry_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => refreshCount(9),
      I1 => refreshCount(8),
      O => \i__carry_i_5__1_n_0\
    );
\i__carry_i_5__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(4),
      I1 => waitCount(5),
      O => \i__carry_i_5__2_n_0\
    );
\i__carry_i_5__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(6),
      I1 => waitCount(7),
      O => \i__carry_i_5__3_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => refreshCount(16),
      I1 => refreshCount(17),
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => refreshCount(20),
      I1 => refreshCount(21),
      O => \i__carry_i_6__0_n_0\
    );
\i__carry_i_6__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refreshCount(6),
      I1 => refreshCount(7),
      O => \i__carry_i_6__1_n_0\
    );
\i__carry_i_6__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(3),
      I1 => waitCount(2),
      O => \i__carry_i_6__2_n_0\
    );
\i__carry_i_6__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(5),
      I1 => waitCount(4),
      O => \i__carry_i_6__3_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => refreshCount(14),
      I1 => refreshCount(15),
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_7__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => refreshCount(4),
      I1 => refreshCount(5),
      O => \i__carry_i_7__0_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => refreshCount(12),
      I1 => refreshCount(13),
      O => \i__carry_i_8_n_0\
    );
\initIndex[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(2),
      I2 => \initIndex_reg_n_0_[0]\,
      O => initIndex(0)
    );
\initIndex[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0440"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(2),
      I2 => \initIndex_reg_n_0_[0]\,
      I3 => \initIndex_reg_n_0_[1]\,
      O => initIndex(1)
    );
\initIndex[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04444000"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(2),
      I2 => \initIndex_reg_n_0_[0]\,
      I3 => \initIndex_reg_n_0_[1]\,
      I4 => \initIndex_reg_n_0_[2]\,
      O => initIndex(2)
    );
\initIndex[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0444444440000000"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(2),
      I2 => \initIndex_reg_n_0_[1]\,
      I3 => \initIndex_reg_n_0_[0]\,
      I4 => \initIndex_reg_n_0_[2]\,
      I5 => \initIndex_reg_n_0_[3]\,
      O => initIndex(3)
    );
\initIndex[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000202222"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(0),
      I2 => \initIndex[4]_i_3_n_0\,
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \initIndex[4]_i_4_n_0\,
      O => \initIndex[4]_i_1_n_0\
    );
\initIndex[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04444000"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(2),
      I2 => \initIndex[4]_i_5_n_0\,
      I3 => \initIndex_reg_n_0_[3]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => initIndex(4)
    );
\initIndex[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1555FFFF"
    )
        port map (
      I0 => \initIndex_reg_n_0_[3]\,
      I1 => \initIndex_reg_n_0_[2]\,
      I2 => \initIndex_reg_n_0_[1]\,
      I3 => \initIndex_reg_n_0_[0]\,
      I4 => \initIndex_reg_n_0_[4]\,
      O => \initIndex[4]_i_3_n_0\
    );
\initIndex[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(4),
      O => \initIndex[4]_i_4_n_0\
    );
\initIndex[4]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \initIndex_reg_n_0_[2]\,
      I1 => \initIndex_reg_n_0_[0]\,
      I2 => \initIndex_reg_n_0_[1]\,
      O => \initIndex[4]_i_5_n_0\
    );
\initIndex_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \initIndex[4]_i_1_n_0\,
      D => initIndex(0),
      Q => \initIndex_reg_n_0_[0]\,
      R => rst
    );
\initIndex_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \initIndex[4]_i_1_n_0\,
      D => initIndex(1),
      Q => \initIndex_reg_n_0_[1]\,
      R => rst
    );
\initIndex_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \initIndex[4]_i_1_n_0\,
      D => initIndex(2),
      Q => \initIndex_reg_n_0_[2]\,
      R => rst
    );
\initIndex_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \initIndex[4]_i_1_n_0\,
      D => initIndex(3),
      Q => \initIndex_reg_n_0_[3]\,
      R => rst
    );
\initIndex_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \initIndex[4]_i_1_n_0\,
      D => initIndex(4),
      Q => \initIndex_reg_n_0_[4]\,
      R => rst
    );
\lastDigitsReg[0][3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => convertState,
      I1 => convertBitCount_reg(2),
      I2 => \convertTarget__0\(0),
      I3 => \convertTarget__0\(1),
      I4 => \FSM_sequential_convertTarget[1]_i_2_n_0\,
      I5 => convertBitCount_reg(3),
      O => \lastDigitsReg[4]_22\(0)
    );
\lastDigitsReg_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd3_out(15),
      Q => \lastDigitsReg_reg[0]_14\(0),
      R => rst
    );
\lastDigitsReg_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd(16),
      Q => \lastDigitsReg_reg[0]_14\(1),
      R => rst
    );
\lastDigitsReg_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd(17),
      Q => \lastDigitsReg_reg[0]_14\(2),
      R => rst
    );
\lastDigitsReg_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd(18),
      Q => \lastDigitsReg_reg[0]_14\(3),
      R => rst
    );
\lastDigitsReg_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[12]_i_1_n_0\,
      Q => \lastDigitsReg_reg[1]_15\(0),
      R => rst
    );
\lastDigitsReg_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd3_out(12),
      Q => \lastDigitsReg_reg[1]_15\(1),
      R => rst
    );
\lastDigitsReg_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd3_out(13),
      Q => \lastDigitsReg_reg[1]_15\(2),
      R => rst
    );
\lastDigitsReg_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd3_out(14),
      Q => \lastDigitsReg_reg[1]_15\(3),
      R => rst
    );
\lastDigitsReg_reg[2][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd1_out(7),
      Q => \lastDigitsReg_reg[2]_16\(0),
      R => rst
    );
\lastDigitsReg_reg[2][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[9]_i_1_n_0\,
      Q => \lastDigitsReg_reg[2]_16\(1),
      R => rst
    );
\lastDigitsReg_reg[2][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[10]_i_1_n_0\,
      Q => \lastDigitsReg_reg[2]_16\(2),
      R => rst
    );
\lastDigitsReg_reg[2][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[11]_i_1_n_0\,
      Q => \lastDigitsReg_reg[2]_16\(3),
      R => rst
    );
\lastDigitsReg_reg[3][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[4]_i_1_n_0\,
      Q => \lastDigitsReg_reg[3]_17\(0),
      R => rst
    );
\lastDigitsReg_reg[3][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd1_out(4),
      Q => \lastDigitsReg_reg[3]_17\(1),
      R => rst
    );
\lastDigitsReg_reg[3][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd1_out(5),
      Q => \lastDigitsReg_reg[3]_17\(2),
      R => rst
    );
\lastDigitsReg_reg[3][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => tempBcd1_out(6),
      Q => \lastDigitsReg_reg[3]_17\(3),
      R => rst
    );
\lastDigitsReg_reg[4][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBin_reg_n_0_[15]\,
      Q => \lastDigitsReg_reg[4]_18\(0),
      R => rst
    );
\lastDigitsReg_reg[4][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[1]_i_1_n_0\,
      Q => \lastDigitsReg_reg[4]_18\(1),
      R => rst
    );
\lastDigitsReg_reg[4][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[2]_i_1_n_0\,
      Q => \lastDigitsReg_reg[4]_18\(2),
      R => rst
    );
\lastDigitsReg_reg[4][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lastDigitsReg[4]_22\(0),
      D => \convertBcd[3]_i_1_n_0\,
      Q => \lastDigitsReg_reg[4]_18\(3),
      R => rst
    );
\levelDisplay_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => level_in(0),
      Q => levelDisplay(0),
      R => rst
    );
\levelDisplay_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => level_in(1),
      Q => levelDisplay(1),
      R => rst
    );
\levelDisplay_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => level_in(2),
      Q => levelDisplay(2),
      R => rst
    );
\levelDisplay_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => level_in(3),
      Q => levelDisplay(3),
      R => rst
    );
\lineDigitsReg[1][3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => convertState,
      I1 => convertBitCount_reg(2),
      I2 => \convertTarget__0\(0),
      I3 => \convertTarget__0\(1),
      I4 => \FSM_sequential_convertTarget[1]_i_2_n_0\,
      I5 => convertBitCount_reg(3),
      O => \lineDigitsReg[4]_20\(0)
    );
\lineDigitsReg_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[12]_i_1_n_0\,
      Q => \lineDigitsReg_reg[1]_0\(0),
      R => rst
    );
\lineDigitsReg_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd3_out(12),
      Q => \lineDigitsReg_reg[1]_0\(1),
      R => rst
    );
\lineDigitsReg_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd3_out(13),
      Q => \lineDigitsReg_reg[1]_0\(2),
      R => rst
    );
\lineDigitsReg_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd3_out(14),
      Q => \lineDigitsReg_reg[1]_0\(3),
      R => rst
    );
\lineDigitsReg_reg[2][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd1_out(7),
      Q => \lineDigitsReg_reg[2]_1\(0),
      R => rst
    );
\lineDigitsReg_reg[2][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[9]_i_1_n_0\,
      Q => \lineDigitsReg_reg[2]_1\(1),
      R => rst
    );
\lineDigitsReg_reg[2][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[10]_i_1_n_0\,
      Q => \lineDigitsReg_reg[2]_1\(2),
      R => rst
    );
\lineDigitsReg_reg[2][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[11]_i_1_n_0\,
      Q => \lineDigitsReg_reg[2]_1\(3),
      R => rst
    );
\lineDigitsReg_reg[3][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[4]_i_1_n_0\,
      Q => \lineDigitsReg_reg[3]_2\(0),
      R => rst
    );
\lineDigitsReg_reg[3][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd1_out(4),
      Q => \lineDigitsReg_reg[3]_2\(1),
      R => rst
    );
\lineDigitsReg_reg[3][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd1_out(5),
      Q => \lineDigitsReg_reg[3]_2\(2),
      R => rst
    );
\lineDigitsReg_reg[3][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => tempBcd1_out(6),
      Q => \lineDigitsReg_reg[3]_2\(3),
      R => rst
    );
\lineDigitsReg_reg[4][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBin_reg_n_0_[15]\,
      Q => \lineDigitsReg_reg[4]_3\(0),
      R => rst
    );
\lineDigitsReg_reg[4][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[1]_i_1_n_0\,
      Q => \lineDigitsReg_reg[4]_3\(1),
      R => rst
    );
\lineDigitsReg_reg[4][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[2]_i_1_n_0\,
      Q => \lineDigitsReg_reg[4]_3\(2),
      R => rst
    );
\lineDigitsReg_reg[4][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \lineDigitsReg[4]_20\(0),
      D => \convertBcd[3]_i_1_n_0\,
      Q => \lineDigitsReg_reg[4]_3\(3),
      R => rst
    );
menuSelDisplay_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => menu_sel,
      Q => menuSel,
      R => rst
    );
\next1KindDisplay_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next1_kind(0),
      Q => next1Kind(0),
      R => rst
    );
\next1KindDisplay_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next1_kind(1),
      Q => next1Kind(1),
      R => rst
    );
\next1KindDisplay_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next1_kind(2),
      Q => next1Kind(2),
      R => rst
    );
\next2KindDisplay_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next2_kind(0),
      Q => next2Kind(0),
      R => rst
    );
\next2KindDisplay_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next2_kind(1),
      Q => next2Kind(1),
      R => rst
    );
\next2KindDisplay_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next2_kind(2),
      Q => next2Kind(2),
      R => rst
    );
\next3KindDisplay_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next3_kind(0),
      Q => next3Kind(0),
      R => rst
    );
\next3KindDisplay_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next3_kind(1),
      Q => next3Kind(1),
      R => rst
    );
\next3KindDisplay_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => next3_kind(2),
      Q => next3Kind(2),
      R => rst
    );
oledResetReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000101"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(3),
      I2 => stateReg(0),
      I3 => stateReg(1),
      I4 => stateReg(2),
      I5 => \^oled_res\,
      O => oledResetReg_i_1_n_0
    );
oledResetReg_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => oledResetReg_i_1_n_0,
      Q => \^oled_res\,
      S => rst
    );
oledVbatReg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5DFF5D00"
    )
        port map (
      I0 => stateReg(1),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(4),
      I3 => oledVbatReg_i_2_n_0,
      I4 => \^oled_vbatc\,
      O => oledVbatReg_i_1_n_0
    );
oledVbatReg_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0100000100000001"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(0),
      I2 => stateReg(3),
      I3 => stateReg(2),
      I4 => stateReg(1),
      I5 => \waitCount[31]_i_3_n_0\,
      O => oledVbatReg_i_2_n_0
    );
oledVbatReg_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => oledVbatReg_i_1_n_0,
      Q => \^oled_vbatc\,
      S => rst
    );
oledVddReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => \^oled_vddc\,
      I1 => stateReg(2),
      I2 => stateReg(4),
      I3 => stateReg(0),
      I4 => stateReg(1),
      I5 => stateReg(3),
      O => oledVddReg_i_1_n_0
    );
oledVddReg_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => oledVddReg_i_1_n_0,
      Q => \^oled_vddc\,
      S => rst
    );
\pageIndex[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08FF3800"
    )
        port map (
      I0 => spiBusy_reg_n_0,
      I1 => stateReg(0),
      I2 => stateReg(4),
      I3 => \pageIndex[1]_i_2_n_0\,
      I4 => in29(0),
      O => \pageIndex[0]_i_1_n_0\
    );
\pageIndex[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0838FFFF38080000"
    )
        port map (
      I0 => spiBusy_reg_n_0,
      I1 => stateReg(0),
      I2 => stateReg(4),
      I3 => in29(0),
      I4 => \pageIndex[1]_i_2_n_0\,
      I5 => in29(1),
      O => \pageIndex[1]_i_1_n_0\
    );
\pageIndex[1]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \byteIndex[6]_i_3_n_0\,
      I1 => stateReg(0),
      I2 => \pageIndex[1]_i_3_n_0\,
      O => \pageIndex[1]_i_2_n_0\
    );
\pageIndex[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000888000008"
    )
        port map (
      I0 => stateReg(3),
      I1 => stateReg(2),
      I2 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I3 => stateReg(4),
      I4 => stateReg(1),
      I5 => \FSM_sequential_stateReg[4]_i_7_n_0\,
      O => \pageIndex[1]_i_3_n_0\
    );
\pageIndex_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \pageIndex[0]_i_1_n_0\,
      Q => in29(0),
      R => rst
    );
\pageIndex_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \pageIndex[1]_i_1_n_0\,
      Q => in29(1),
      R => rst
    );
\refreshCount[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F20"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount(0),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[0]_i_1_n_0\
    );
\refreshCount[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(10),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[10]_i_1_n_0\
    );
\refreshCount[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(11),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[11]_i_1_n_0\
    );
\refreshCount[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(12),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[12]_i_1_n_0\
    );
\refreshCount[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(13),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[13]_i_1_n_0\
    );
\refreshCount[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(14),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[14]_i_1_n_0\
    );
\refreshCount[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(15),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[15]_i_1_n_0\
    );
\refreshCount[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(16),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[16]_i_1_n_0\
    );
\refreshCount[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(17),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[17]_i_1_n_0\
    );
\refreshCount[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(18),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[18]_i_1_n_0\
    );
\refreshCount[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(19),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[19]_i_1_n_0\
    );
\refreshCount[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(1),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[1]_i_1_n_0\
    );
\refreshCount[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(20),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[20]_i_1_n_0\
    );
\refreshCount[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(21),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[21]_i_1_n_0\
    );
\refreshCount[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(22),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[22]_i_1_n_0\
    );
\refreshCount[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(23),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[23]_i_1_n_0\
    );
\refreshCount[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(24),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[24]_i_1_n_0\
    );
\refreshCount[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(25),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[25]_i_1_n_0\
    );
\refreshCount[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(26),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[26]_i_1_n_0\
    );
\refreshCount[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(27),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[27]_i_1_n_0\
    );
\refreshCount[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(28),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[28]_i_1_n_0\
    );
\refreshCount[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(29),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[29]_i_1_n_0\
    );
\refreshCount[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(2),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[2]_i_1_n_0\
    );
\refreshCount[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(30),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[30]_i_1_n_0\
    );
\refreshCount[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000200000A0000"
    )
        port map (
      I0 => stateReg(3),
      I1 => spiBusy_reg_n_0,
      I2 => stateReg(4),
      I3 => stateReg(1),
      I4 => stateReg(2),
      I5 => stateReg(0),
      O => \refreshCount[31]_i_1_n_0\
    );
\refreshCount[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(31),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[31]_i_2_n_0\
    );
\refreshCount[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(3),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[3]_i_1_n_0\
    );
\refreshCount[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(4),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[4]_i_1_n_0\
    );
\refreshCount[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(5),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[5]_i_1_n_0\
    );
\refreshCount[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(6),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[6]_i_1_n_0\
    );
\refreshCount[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(7),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[7]_i_1_n_0\
    );
\refreshCount[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(8),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[8]_i_1_n_0\
    );
\refreshCount[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \stateReg1_inferred__2/i__carry__2_n_2\,
      I1 => refreshCount0(9),
      I2 => stateReg(2),
      I3 => spiBusy_reg_n_0,
      O => \refreshCount[9]_i_1_n_0\
    );
\refreshCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[0]_i_1_n_0\,
      Q => refreshCount(0),
      R => rst
    );
\refreshCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[10]_i_1_n_0\,
      Q => refreshCount(10),
      R => rst
    );
\refreshCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[11]_i_1_n_0\,
      Q => refreshCount(11),
      R => rst
    );
\refreshCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[12]_i_1_n_0\,
      Q => refreshCount(12),
      R => rst
    );
\refreshCount_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[8]_i_2_n_0\,
      CO(3) => \refreshCount_reg[12]_i_2_n_0\,
      CO(2) => \refreshCount_reg[12]_i_2_n_1\,
      CO(1) => \refreshCount_reg[12]_i_2_n_2\,
      CO(0) => \refreshCount_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(12 downto 9),
      S(3 downto 0) => refreshCount(12 downto 9)
    );
\refreshCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[13]_i_1_n_0\,
      Q => refreshCount(13),
      R => rst
    );
\refreshCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[14]_i_1_n_0\,
      Q => refreshCount(14),
      R => rst
    );
\refreshCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[15]_i_1_n_0\,
      Q => refreshCount(15),
      R => rst
    );
\refreshCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[16]_i_1_n_0\,
      Q => refreshCount(16),
      R => rst
    );
\refreshCount_reg[16]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[12]_i_2_n_0\,
      CO(3) => \refreshCount_reg[16]_i_2_n_0\,
      CO(2) => \refreshCount_reg[16]_i_2_n_1\,
      CO(1) => \refreshCount_reg[16]_i_2_n_2\,
      CO(0) => \refreshCount_reg[16]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(16 downto 13),
      S(3 downto 0) => refreshCount(16 downto 13)
    );
\refreshCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[17]_i_1_n_0\,
      Q => refreshCount(17),
      R => rst
    );
\refreshCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[18]_i_1_n_0\,
      Q => refreshCount(18),
      R => rst
    );
\refreshCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[19]_i_1_n_0\,
      Q => refreshCount(19),
      R => rst
    );
\refreshCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[1]_i_1_n_0\,
      Q => refreshCount(1),
      R => rst
    );
\refreshCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[20]_i_1_n_0\,
      Q => refreshCount(20),
      R => rst
    );
\refreshCount_reg[20]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[16]_i_2_n_0\,
      CO(3) => \refreshCount_reg[20]_i_2_n_0\,
      CO(2) => \refreshCount_reg[20]_i_2_n_1\,
      CO(1) => \refreshCount_reg[20]_i_2_n_2\,
      CO(0) => \refreshCount_reg[20]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(20 downto 17),
      S(3 downto 0) => refreshCount(20 downto 17)
    );
\refreshCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[21]_i_1_n_0\,
      Q => refreshCount(21),
      R => rst
    );
\refreshCount_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[22]_i_1_n_0\,
      Q => refreshCount(22),
      R => rst
    );
\refreshCount_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[23]_i_1_n_0\,
      Q => refreshCount(23),
      R => rst
    );
\refreshCount_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[24]_i_1_n_0\,
      Q => refreshCount(24),
      R => rst
    );
\refreshCount_reg[24]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[20]_i_2_n_0\,
      CO(3) => \refreshCount_reg[24]_i_2_n_0\,
      CO(2) => \refreshCount_reg[24]_i_2_n_1\,
      CO(1) => \refreshCount_reg[24]_i_2_n_2\,
      CO(0) => \refreshCount_reg[24]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(24 downto 21),
      S(3 downto 0) => refreshCount(24 downto 21)
    );
\refreshCount_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[25]_i_1_n_0\,
      Q => refreshCount(25),
      R => rst
    );
\refreshCount_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[26]_i_1_n_0\,
      Q => refreshCount(26),
      R => rst
    );
\refreshCount_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[27]_i_1_n_0\,
      Q => refreshCount(27),
      R => rst
    );
\refreshCount_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[28]_i_1_n_0\,
      Q => refreshCount(28),
      R => rst
    );
\refreshCount_reg[28]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[24]_i_2_n_0\,
      CO(3) => \refreshCount_reg[28]_i_2_n_0\,
      CO(2) => \refreshCount_reg[28]_i_2_n_1\,
      CO(1) => \refreshCount_reg[28]_i_2_n_2\,
      CO(0) => \refreshCount_reg[28]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(28 downto 25),
      S(3 downto 0) => refreshCount(28 downto 25)
    );
\refreshCount_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[29]_i_1_n_0\,
      Q => refreshCount(29),
      R => rst
    );
\refreshCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[2]_i_1_n_0\,
      Q => refreshCount(2),
      R => rst
    );
\refreshCount_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[30]_i_1_n_0\,
      Q => refreshCount(30),
      R => rst
    );
\refreshCount_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[31]_i_2_n_0\,
      Q => refreshCount(31),
      R => rst
    );
\refreshCount_reg[31]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[28]_i_2_n_0\,
      CO(3 downto 2) => \NLW_refreshCount_reg[31]_i_3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \refreshCount_reg[31]_i_3_n_2\,
      CO(0) => \refreshCount_reg[31]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_refreshCount_reg[31]_i_3_O_UNCONNECTED\(3),
      O(2 downto 0) => refreshCount0(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => refreshCount(31 downto 29)
    );
\refreshCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[3]_i_1_n_0\,
      Q => refreshCount(3),
      R => rst
    );
\refreshCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[4]_i_1_n_0\,
      Q => refreshCount(4),
      R => rst
    );
\refreshCount_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \refreshCount_reg[4]_i_2_n_0\,
      CO(2) => \refreshCount_reg[4]_i_2_n_1\,
      CO(1) => \refreshCount_reg[4]_i_2_n_2\,
      CO(0) => \refreshCount_reg[4]_i_2_n_3\,
      CYINIT => refreshCount(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(4 downto 1),
      S(3 downto 0) => refreshCount(4 downto 1)
    );
\refreshCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[5]_i_1_n_0\,
      Q => refreshCount(5),
      R => rst
    );
\refreshCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[6]_i_1_n_0\,
      Q => refreshCount(6),
      R => rst
    );
\refreshCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[7]_i_1_n_0\,
      Q => refreshCount(7),
      R => rst
    );
\refreshCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[8]_i_1_n_0\,
      Q => refreshCount(8),
      R => rst
    );
\refreshCount_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \refreshCount_reg[4]_i_2_n_0\,
      CO(3) => \refreshCount_reg[8]_i_2_n_0\,
      CO(2) => \refreshCount_reg[8]_i_2_n_1\,
      CO(1) => \refreshCount_reg[8]_i_2_n_2\,
      CO(0) => \refreshCount_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => refreshCount0(8 downto 5),
      S(3 downto 0) => refreshCount(8 downto 5)
    );
\refreshCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \refreshCount[31]_i_1_n_0\,
      D => \refreshCount[9]_i_1_n_0\,
      Q => refreshCount(9),
      R => rst
    );
\scoreDigitsReg[0][3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000800000000"
    )
        port map (
      I0 => convertState,
      I1 => convertBitCount_reg(2),
      I2 => \convertTarget__0\(0),
      I3 => \convertTarget__0\(1),
      I4 => \FSM_sequential_convertTarget[1]_i_2_n_0\,
      I5 => convertBitCount_reg(3),
      O => \scoreDigitsReg[4]_19\(0)
    );
\scoreDigitsReg_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd3_out(15),
      Q => \scoreDigitsReg_reg[0]_4\(0),
      R => rst
    );
\scoreDigitsReg_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd(16),
      Q => \scoreDigitsReg_reg[0]_4\(1),
      R => rst
    );
\scoreDigitsReg_reg[0][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd(17),
      Q => \scoreDigitsReg_reg[0]_4\(2),
      R => rst
    );
\scoreDigitsReg_reg[0][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd(18),
      Q => \scoreDigitsReg_reg[0]_4\(3),
      R => rst
    );
\scoreDigitsReg_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[12]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[1]_5\(0),
      R => rst
    );
\scoreDigitsReg_reg[1][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd3_out(12),
      Q => \scoreDigitsReg_reg[1]_5\(1),
      R => rst
    );
\scoreDigitsReg_reg[1][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd3_out(13),
      Q => \scoreDigitsReg_reg[1]_5\(2),
      R => rst
    );
\scoreDigitsReg_reg[1][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd3_out(14),
      Q => \scoreDigitsReg_reg[1]_5\(3),
      R => rst
    );
\scoreDigitsReg_reg[2][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd1_out(7),
      Q => \scoreDigitsReg_reg[2]_6\(0),
      R => rst
    );
\scoreDigitsReg_reg[2][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[9]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[2]_6\(1),
      R => rst
    );
\scoreDigitsReg_reg[2][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[10]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[2]_6\(2),
      R => rst
    );
\scoreDigitsReg_reg[2][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[11]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[2]_6\(3),
      R => rst
    );
\scoreDigitsReg_reg[3][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[4]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[3]_7\(0),
      R => rst
    );
\scoreDigitsReg_reg[3][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd1_out(4),
      Q => \scoreDigitsReg_reg[3]_7\(1),
      R => rst
    );
\scoreDigitsReg_reg[3][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd1_out(5),
      Q => \scoreDigitsReg_reg[3]_7\(2),
      R => rst
    );
\scoreDigitsReg_reg[3][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => tempBcd1_out(6),
      Q => \scoreDigitsReg_reg[3]_7\(3),
      R => rst
    );
\scoreDigitsReg_reg[4][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBin_reg_n_0_[15]\,
      Q => \scoreDigitsReg_reg[4]_8\(0),
      R => rst
    );
\scoreDigitsReg_reg[4][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[1]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[4]_8\(1),
      R => rst
    );
\scoreDigitsReg_reg[4][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[2]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[4]_8\(2),
      R => rst
    );
\scoreDigitsReg_reg[4][3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \scoreDigitsReg[4]_19\(0),
      D => \convertBcd[3]_i_1_n_0\,
      Q => \scoreDigitsReg_reg[4]_8\(3),
      R => rst
    );
\spiBitReg[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFAEAEAE"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I2 => \spiBitReg_reg_n_0_[0]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I4 => spiStart_reg_n_0,
      O => \spiBitReg[0]_i_1_n_0\
    );
\spiBitReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEAAEEAAEEAAE"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I2 => \spiBitReg_reg_n_0_[1]\,
      I3 => \spiBitReg_reg_n_0_[0]\,
      I4 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I5 => spiStart_reg_n_0,
      O => \spiBitReg[1]_i_1_n_0\
    );
\spiBitReg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEAEAEAAE"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I2 => \spiBitReg_reg_n_0_[2]\,
      I3 => \spiBitReg_reg_n_0_[0]\,
      I4 => \spiBitReg_reg_n_0_[1]\,
      I5 => spiShiftReg(0),
      O => \spiBitReg[2]_i_1_n_0\
    );
\spiBitReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiDataReg,
      D => \spiBitReg[0]_i_1_n_0\,
      Q => \spiBitReg_reg_n_0_[0]\,
      R => rst
    );
\spiBitReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiDataReg,
      D => \spiBitReg[1]_i_1_n_0\,
      Q => \spiBitReg_reg_n_0_[1]\,
      R => rst
    );
\spiBitReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiDataReg,
      D => \spiBitReg[2]_i_1_n_0\,
      Q => \spiBitReg_reg_n_0_[2]\,
      R => rst
    );
spiBusy_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEA"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I2 => spiStart_reg_n_0,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => spiCountReg(0)
    );
spiBusy_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => spiCountReg(0),
      Q => spiBusy_reg_n_0,
      R => rst
    );
spiClockReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F5F0F1F0A0F0F0"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[3]\,
      I4 => \spiStateReg1_carry__2_n_1\,
      I5 => \^oled_sclk\,
      O => spiClockReg_i_1_n_0
    );
spiClockReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => spiClockReg_i_1_n_0,
      Q => \^oled_sclk\,
      R => rst
    );
spiCountReg0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => spiCountReg0_carry_n_0,
      CO(2) => spiCountReg0_carry_n_1,
      CO(1) => spiCountReg0_carry_n_2,
      CO(0) => spiCountReg0_carry_n_3,
      CYINIT => \spiCountReg_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3) => spiCountReg0_carry_n_4,
      O(2) => spiCountReg0_carry_n_5,
      O(1) => spiCountReg0_carry_n_6,
      O(0) => spiCountReg0_carry_n_7,
      S(3) => \spiCountReg_reg_n_0_[4]\,
      S(2) => \spiCountReg_reg_n_0_[3]\,
      S(1) => \spiCountReg_reg_n_0_[2]\,
      S(0) => \spiCountReg_reg_n_0_[1]\
    );
\spiCountReg0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => spiCountReg0_carry_n_0,
      CO(3) => \spiCountReg0_carry__0_n_0\,
      CO(2) => \spiCountReg0_carry__0_n_1\,
      CO(1) => \spiCountReg0_carry__0_n_2\,
      CO(0) => \spiCountReg0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \spiCountReg0_carry__0_n_4\,
      O(2) => \spiCountReg0_carry__0_n_5\,
      O(1) => \spiCountReg0_carry__0_n_6\,
      O(0) => \spiCountReg0_carry__0_n_7\,
      S(3) => \spiCountReg_reg_n_0_[8]\,
      S(2) => \spiCountReg_reg_n_0_[7]\,
      S(1) => \spiCountReg_reg_n_0_[6]\,
      S(0) => \spiCountReg_reg_n_0_[5]\
    );
\spiCountReg0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiCountReg0_carry__0_n_0\,
      CO(3) => \spiCountReg0_carry__1_n_0\,
      CO(2) => \spiCountReg0_carry__1_n_1\,
      CO(1) => \spiCountReg0_carry__1_n_2\,
      CO(0) => \spiCountReg0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \spiCountReg0_carry__1_n_4\,
      O(2) => \spiCountReg0_carry__1_n_5\,
      O(1) => \spiCountReg0_carry__1_n_6\,
      O(0) => \spiCountReg0_carry__1_n_7\,
      S(3) => \spiCountReg_reg_n_0_[12]\,
      S(2) => \spiCountReg_reg_n_0_[11]\,
      S(1) => \spiCountReg_reg_n_0_[10]\,
      S(0) => \spiCountReg_reg_n_0_[9]\
    );
\spiCountReg0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiCountReg0_carry__1_n_0\,
      CO(3) => \spiCountReg0_carry__2_n_0\,
      CO(2) => \spiCountReg0_carry__2_n_1\,
      CO(1) => \spiCountReg0_carry__2_n_2\,
      CO(0) => \spiCountReg0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \spiCountReg0_carry__2_n_4\,
      O(2) => \spiCountReg0_carry__2_n_5\,
      O(1) => \spiCountReg0_carry__2_n_6\,
      O(0) => \spiCountReg0_carry__2_n_7\,
      S(3) => \spiCountReg_reg_n_0_[16]\,
      S(2) => \spiCountReg_reg_n_0_[15]\,
      S(1) => \spiCountReg_reg_n_0_[14]\,
      S(0) => \spiCountReg_reg_n_0_[13]\
    );
\spiCountReg0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiCountReg0_carry__2_n_0\,
      CO(3) => \spiCountReg0_carry__3_n_0\,
      CO(2) => \spiCountReg0_carry__3_n_1\,
      CO(1) => \spiCountReg0_carry__3_n_2\,
      CO(0) => \spiCountReg0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \spiCountReg0_carry__3_n_4\,
      O(2) => \spiCountReg0_carry__3_n_5\,
      O(1) => \spiCountReg0_carry__3_n_6\,
      O(0) => \spiCountReg0_carry__3_n_7\,
      S(3) => \spiCountReg_reg_n_0_[20]\,
      S(2) => \spiCountReg_reg_n_0_[19]\,
      S(1) => \spiCountReg_reg_n_0_[18]\,
      S(0) => \spiCountReg_reg_n_0_[17]\
    );
\spiCountReg0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiCountReg0_carry__3_n_0\,
      CO(3) => \spiCountReg0_carry__4_n_0\,
      CO(2) => \spiCountReg0_carry__4_n_1\,
      CO(1) => \spiCountReg0_carry__4_n_2\,
      CO(0) => \spiCountReg0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \spiCountReg0_carry__4_n_4\,
      O(2) => \spiCountReg0_carry__4_n_5\,
      O(1) => \spiCountReg0_carry__4_n_6\,
      O(0) => \spiCountReg0_carry__4_n_7\,
      S(3) => \spiCountReg_reg_n_0_[24]\,
      S(2) => \spiCountReg_reg_n_0_[23]\,
      S(1) => \spiCountReg_reg_n_0_[22]\,
      S(0) => \spiCountReg_reg_n_0_[21]\
    );
\spiCountReg0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiCountReg0_carry__4_n_0\,
      CO(3) => \spiCountReg0_carry__5_n_0\,
      CO(2) => \spiCountReg0_carry__5_n_1\,
      CO(1) => \spiCountReg0_carry__5_n_2\,
      CO(0) => \spiCountReg0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \spiCountReg0_carry__5_n_4\,
      O(2) => \spiCountReg0_carry__5_n_5\,
      O(1) => \spiCountReg0_carry__5_n_6\,
      O(0) => \spiCountReg0_carry__5_n_7\,
      S(3) => \spiCountReg_reg_n_0_[28]\,
      S(2) => \spiCountReg_reg_n_0_[27]\,
      S(1) => \spiCountReg_reg_n_0_[26]\,
      S(0) => \spiCountReg_reg_n_0_[25]\
    );
\spiCountReg0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiCountReg0_carry__5_n_0\,
      CO(3 downto 2) => \NLW_spiCountReg0_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \spiCountReg0_carry__6_n_2\,
      CO(0) => \spiCountReg0_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_spiCountReg0_carry__6_O_UNCONNECTED\(3),
      O(2) => \spiCountReg0_carry__6_n_5\,
      O(1) => \spiCountReg0_carry__6_n_6\,
      O(0) => \spiCountReg0_carry__6_n_7\,
      S(3) => '0',
      S(2) => \spiCountReg_reg_n_0_[31]\,
      S(1) => \spiCountReg_reg_n_0_[30]\,
      S(0) => \spiCountReg_reg_n_0_[29]\
    );
\spiCountReg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4440"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[0]\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[0]_i_1_n_0\
    );
\spiCountReg[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__1_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[10]_i_1_n_0\
    );
\spiCountReg[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__1_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[11]_i_1_n_0\
    );
\spiCountReg[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__1_n_4\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[12]_i_1_n_0\
    );
\spiCountReg[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__2_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[13]_i_1_n_0\
    );
\spiCountReg[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__2_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[14]_i_1_n_0\
    );
\spiCountReg[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__2_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[15]_i_1_n_0\
    );
\spiCountReg[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__2_n_4\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[16]_i_1_n_0\
    );
\spiCountReg[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__3_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[17]_i_1_n_0\
    );
\spiCountReg[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__3_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[18]_i_1_n_0\
    );
\spiCountReg[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__3_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[19]_i_1_n_0\
    );
\spiCountReg[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => spiCountReg0_carry_n_7,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[1]_i_1_n_0\
    );
\spiCountReg[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__3_n_4\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[20]_i_1_n_0\
    );
\spiCountReg[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__4_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[21]_i_1_n_0\
    );
\spiCountReg[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__4_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[22]_i_1_n_0\
    );
\spiCountReg[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__4_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[23]_i_1_n_0\
    );
\spiCountReg[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__4_n_4\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[24]_i_1_n_0\
    );
\spiCountReg[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__5_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[25]_i_1_n_0\
    );
\spiCountReg[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__5_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[26]_i_1_n_0\
    );
\spiCountReg[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__5_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[27]_i_1_n_0\
    );
\spiCountReg[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__5_n_4\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[28]_i_1_n_0\
    );
\spiCountReg[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__6_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[29]_i_1_n_0\
    );
\spiCountReg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => spiCountReg0_carry_n_6,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[2]_i_1_n_0\
    );
\spiCountReg[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__6_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[30]_i_1_n_0\
    );
\spiCountReg[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__6_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[31]_i_1_n_0\
    );
\spiCountReg[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => spiCountReg0_carry_n_5,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[3]_i_1_n_0\
    );
\spiCountReg[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => spiCountReg0_carry_n_4,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[4]_i_1_n_0\
    );
\spiCountReg[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__0_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[5]_i_1_n_0\
    );
\spiCountReg[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__0_n_6\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[6]_i_1_n_0\
    );
\spiCountReg[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__0_n_5\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[7]_i_1_n_0\
    );
\spiCountReg[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__0_n_4\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[8]_i_1_n_0\
    );
\spiCountReg[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \spiCountReg0_carry__1_n_7\,
      I1 => \spiStateReg1_carry__2_n_1\,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      O => \spiCountReg[9]_i_1_n_0\
    );
\spiCountReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[0]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[0]\,
      R => rst
    );
\spiCountReg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[10]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[10]\,
      R => rst
    );
\spiCountReg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[11]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[11]\,
      R => rst
    );
\spiCountReg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[12]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[12]\,
      R => rst
    );
\spiCountReg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[13]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[13]\,
      R => rst
    );
\spiCountReg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[14]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[14]\,
      R => rst
    );
\spiCountReg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[15]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[15]\,
      R => rst
    );
\spiCountReg_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[16]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[16]\,
      R => rst
    );
\spiCountReg_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[17]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[17]\,
      R => rst
    );
\spiCountReg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[18]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[18]\,
      R => rst
    );
\spiCountReg_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[19]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[19]\,
      R => rst
    );
\spiCountReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[1]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[1]\,
      R => rst
    );
\spiCountReg_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[20]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[20]\,
      R => rst
    );
\spiCountReg_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[21]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[21]\,
      R => rst
    );
\spiCountReg_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[22]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[22]\,
      R => rst
    );
\spiCountReg_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[23]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[23]\,
      R => rst
    );
\spiCountReg_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[24]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[24]\,
      R => rst
    );
\spiCountReg_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[25]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[25]\,
      R => rst
    );
\spiCountReg_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[26]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[26]\,
      R => rst
    );
\spiCountReg_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[27]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[27]\,
      R => rst
    );
\spiCountReg_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[28]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[28]\,
      R => rst
    );
\spiCountReg_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[29]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[29]\,
      R => rst
    );
\spiCountReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[2]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[2]\,
      R => rst
    );
\spiCountReg_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[30]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[30]\,
      R => rst
    );
\spiCountReg_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[31]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[31]\,
      R => rst
    );
\spiCountReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[3]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[3]\,
      R => rst
    );
\spiCountReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[4]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[4]\,
      R => rst
    );
\spiCountReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[5]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[5]\,
      R => rst
    );
\spiCountReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[6]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[6]\,
      R => rst
    );
\spiCountReg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[7]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[7]\,
      R => rst
    );
\spiCountReg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[8]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[8]\,
      R => rst
    );
\spiCountReg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiCountReg(0),
      D => \spiCountReg[9]_i_1_n_0\,
      Q => \spiCountReg_reg_n_0_[9]\,
      R => rst
    );
spiCsReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFBFFFFFFFB00"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I1 => spiStart_reg_n_0,
      I2 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I4 => \FSM_onehot_spiStateReg_reg_n_0_[3]\,
      I5 => \^oled_cs\,
      O => spiCsReg_i_1_n_0
    );
spiCsReg_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => spiCsReg_i_1_n_0,
      Q => \^oled_cs\,
      S => rst
    );
spiDataReg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAFFFEAAAAAAAA"
    )
        port map (
      I0 => spiShiftReg(0),
      I1 => \spiBitReg_reg_n_0_[0]\,
      I2 => \spiBitReg_reg_n_0_[2]\,
      I3 => \spiBitReg_reg_n_0_[1]\,
      I4 => \spiStateReg1_carry__2_n_1\,
      I5 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      O => spiDataReg
    );
spiDataReg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[1]\,
      I1 => \FSM_onehot_spiStateReg_reg_n_0_[2]\,
      I2 => spiDataReg_reg_i_3_n_0,
      I3 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I4 => \spiTx_reg_n_0_[7]\,
      O => spiDataReg_i_2_n_0
    );
spiDataReg_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1E"
    )
        port map (
      I0 => \spiBitReg_reg_n_0_[1]\,
      I1 => \spiBitReg_reg_n_0_[0]\,
      I2 => \spiBitReg_reg_n_0_[2]\,
      O => spiDataReg_i_4_n_0
    );
spiDataReg_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FCAF0CAFFCA00CA0"
    )
        port map (
      I0 => \spiShiftReg_reg_n_0_[4]\,
      I1 => \spiShiftReg_reg_n_0_[5]\,
      I2 => \spiBitReg_reg_n_0_[0]\,
      I3 => \spiBitReg_reg_n_0_[1]\,
      I4 => \spiShiftReg_reg_n_0_[6]\,
      I5 => \spiShiftReg_reg_n_0_[7]\,
      O => spiDataReg_i_5_n_0
    );
spiDataReg_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FCAF0CAFFCA00CA0"
    )
        port map (
      I0 => \spiShiftReg_reg_n_0_[0]\,
      I1 => \spiShiftReg_reg_n_0_[1]\,
      I2 => \spiBitReg_reg_n_0_[0]\,
      I3 => \spiBitReg_reg_n_0_[1]\,
      I4 => \spiShiftReg_reg_n_0_[2]\,
      I5 => \spiShiftReg_reg_n_0_[3]\,
      O => spiDataReg_i_6_n_0
    );
spiDataReg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiDataReg,
      D => spiDataReg_i_2_n_0,
      Q => oled_sdin,
      R => rst
    );
spiDataReg_reg_i_3: unisim.vcomponents.MUXF7
     port map (
      I0 => spiDataReg_i_5_n_0,
      I1 => spiDataReg_i_6_n_0,
      O => spiDataReg_reg_i_3_n_0,
      S => spiDataReg_i_4_n_0
    );
\spiShiftReg[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_spiStateReg_reg_n_0_[0]\,
      I1 => spiStart_reg_n_0,
      O => spiShiftReg(0)
    );
\spiShiftReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(0),
      Q => \spiShiftReg_reg_n_0_[0]\,
      R => rst
    );
\spiShiftReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(1),
      Q => \spiShiftReg_reg_n_0_[1]\,
      R => rst
    );
\spiShiftReg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(2),
      Q => \spiShiftReg_reg_n_0_[2]\,
      R => rst
    );
\spiShiftReg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(3),
      Q => \spiShiftReg_reg_n_0_[3]\,
      R => rst
    );
\spiShiftReg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(4),
      Q => \spiShiftReg_reg_n_0_[4]\,
      R => rst
    );
\spiShiftReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(5),
      Q => \spiShiftReg_reg_n_0_[5]\,
      R => rst
    );
\spiShiftReg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => spiTx(6),
      Q => \spiShiftReg_reg_n_0_[6]\,
      R => rst
    );
\spiShiftReg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => spiShiftReg(0),
      D => \spiTx_reg_n_0_[7]\,
      Q => \spiShiftReg_reg_n_0_[7]\,
      R => rst
    );
spiStart_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08424410"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(1),
      I2 => stateReg(2),
      I3 => stateReg(4),
      I4 => stateReg(3),
      O => spiStart
    );
spiStart_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => spiStart,
      Q => spiStart_reg_n_0,
      R => rst
    );
spiStateReg1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => spiStateReg1_carry_n_0,
      CO(2) => spiStateReg1_carry_n_1,
      CO(1) => spiStateReg1_carry_n_2,
      CO(0) => spiStateReg1_carry_n_3,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => spiStateReg1_carry_i_1_n_0,
      DI(0) => spiStateReg1_carry_i_2_n_0,
      O(3 downto 0) => NLW_spiStateReg1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => spiStateReg1_carry_i_3_n_0,
      S(2) => spiStateReg1_carry_i_4_n_0,
      S(1) => spiStateReg1_carry_i_5_n_0,
      S(0) => spiStateReg1_carry_i_6_n_0
    );
\spiStateReg1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => spiStateReg1_carry_n_0,
      CO(3) => \spiStateReg1_carry__0_n_0\,
      CO(2) => \spiStateReg1_carry__0_n_1\,
      CO(1) => \spiStateReg1_carry__0_n_2\,
      CO(0) => \spiStateReg1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_spiStateReg1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \spiStateReg1_carry__0_i_1_n_0\,
      S(2) => \spiStateReg1_carry__0_i_2_n_0\,
      S(1) => \spiStateReg1_carry__0_i_3_n_0\,
      S(0) => \spiStateReg1_carry__0_i_4_n_0\
    );
\spiStateReg1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[16]\,
      I1 => \spiCountReg_reg_n_0_[17]\,
      O => \spiStateReg1_carry__0_i_1_n_0\
    );
\spiStateReg1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[14]\,
      I1 => \spiCountReg_reg_n_0_[15]\,
      O => \spiStateReg1_carry__0_i_2_n_0\
    );
\spiStateReg1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[12]\,
      I1 => \spiCountReg_reg_n_0_[13]\,
      O => \spiStateReg1_carry__0_i_3_n_0\
    );
\spiStateReg1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[10]\,
      I1 => \spiCountReg_reg_n_0_[11]\,
      O => \spiStateReg1_carry__0_i_4_n_0\
    );
\spiStateReg1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiStateReg1_carry__0_n_0\,
      CO(3) => \spiStateReg1_carry__1_n_0\,
      CO(2) => \spiStateReg1_carry__1_n_1\,
      CO(1) => \spiStateReg1_carry__1_n_2\,
      CO(0) => \spiStateReg1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_spiStateReg1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \spiStateReg1_carry__1_i_1_n_0\,
      S(2) => \spiStateReg1_carry__1_i_2_n_0\,
      S(1) => \spiStateReg1_carry__1_i_3_n_0\,
      S(0) => \spiStateReg1_carry__1_i_4_n_0\
    );
\spiStateReg1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[24]\,
      I1 => \spiCountReg_reg_n_0_[25]\,
      O => \spiStateReg1_carry__1_i_1_n_0\
    );
\spiStateReg1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[22]\,
      I1 => \spiCountReg_reg_n_0_[23]\,
      O => \spiStateReg1_carry__1_i_2_n_0\
    );
\spiStateReg1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[20]\,
      I1 => \spiCountReg_reg_n_0_[21]\,
      O => \spiStateReg1_carry__1_i_3_n_0\
    );
\spiStateReg1_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[18]\,
      I1 => \spiCountReg_reg_n_0_[19]\,
      O => \spiStateReg1_carry__1_i_4_n_0\
    );
\spiStateReg1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \spiStateReg1_carry__1_n_0\,
      CO(3) => \NLW_spiStateReg1_carry__2_CO_UNCONNECTED\(3),
      CO(2) => \spiStateReg1_carry__2_n_1\,
      CO(1) => \spiStateReg1_carry__2_n_2\,
      CO(0) => \spiStateReg1_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \spiCountReg_reg_n_0_[31]\,
      DI(1 downto 0) => B"00",
      O(3 downto 0) => \NLW_spiStateReg1_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \spiStateReg1_carry__2_i_1_n_0\,
      S(1) => \spiStateReg1_carry__2_i_2_n_0\,
      S(0) => \spiStateReg1_carry__2_i_3_n_0\
    );
\spiStateReg1_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[30]\,
      I1 => \spiCountReg_reg_n_0_[31]\,
      O => \spiStateReg1_carry__2_i_1_n_0\
    );
\spiStateReg1_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[28]\,
      I1 => \spiCountReg_reg_n_0_[29]\,
      O => \spiStateReg1_carry__2_i_2_n_0\
    );
\spiStateReg1_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[26]\,
      I1 => \spiCountReg_reg_n_0_[27]\,
      O => \spiStateReg1_carry__2_i_3_n_0\
    );
spiStateReg1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[4]\,
      I1 => \spiCountReg_reg_n_0_[5]\,
      O => spiStateReg1_carry_i_1_n_0
    );
spiStateReg1_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[3]\,
      O => spiStateReg1_carry_i_2_n_0
    );
spiStateReg1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[8]\,
      I1 => \spiCountReg_reg_n_0_[9]\,
      O => spiStateReg1_carry_i_3_n_0
    );
spiStateReg1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[6]\,
      I1 => \spiCountReg_reg_n_0_[7]\,
      O => spiStateReg1_carry_i_4_n_0
    );
spiStateReg1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[4]\,
      I1 => \spiCountReg_reg_n_0_[5]\,
      O => spiStateReg1_carry_i_5_n_0
    );
spiStateReg1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \spiCountReg_reg_n_0_[3]\,
      I1 => \spiCountReg_reg_n_0_[2]\,
      O => spiStateReg1_carry_i_6_n_0
    );
\spiTx[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"22FFF3002200F300"
    )
        port map (
      I0 => \dataByteReg_reg_n_0_[0]\,
      I1 => stateReg(2),
      I2 => in29(0),
      I3 => stateReg(3),
      I4 => stateReg(1),
      I5 => g0_b0_n_0,
      O => \spiTx[0]_i_1_n_0\
    );
\spiTx[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"22FFF3002200F300"
    )
        port map (
      I0 => \dataByteReg_reg_n_0_[1]\,
      I1 => stateReg(2),
      I2 => in29(1),
      I3 => stateReg(3),
      I4 => stateReg(1),
      I5 => g0_b1_n_0,
      O => \spiTx[1]_i_1_n_0\
    );
\spiTx[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55400540"
    )
        port map (
      I0 => stateReg(2),
      I1 => g0_b2_n_0,
      I2 => stateReg(1),
      I3 => stateReg(3),
      I4 => \dataByteReg_reg_n_0_[2]\,
      O => \spiTx[2]_i_1_n_0\
    );
\spiTx[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55400540"
    )
        port map (
      I0 => stateReg(2),
      I1 => g0_b3_n_0,
      I2 => stateReg(1),
      I3 => stateReg(3),
      I4 => \dataByteReg_reg_n_0_[3]\,
      O => \spiTx[3]_i_1_n_0\
    );
\spiTx[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFE200"
    )
        port map (
      I0 => g0_b4_n_0,
      I1 => stateReg(3),
      I2 => \dataByteReg_reg_n_0_[4]\,
      I3 => stateReg(1),
      I4 => stateReg(2),
      O => \spiTx[4]_i_1_n_0\
    );
\spiTx[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2FF020F0"
    )
        port map (
      I0 => \dataByteReg_reg_n_0_[5]\,
      I1 => stateReg(2),
      I2 => stateReg(3),
      I3 => stateReg(1),
      I4 => g0_b5_n_0,
      O => \spiTx[5]_i_1_n_0\
    );
\spiTx[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44400040"
    )
        port map (
      I0 => stateReg(2),
      I1 => stateReg(1),
      I2 => g0_b6_n_0,
      I3 => stateReg(3),
      I4 => \dataByteReg_reg_n_0_[6]\,
      O => \spiTx[6]_i_1_n_0\
    );
\spiTx[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"100A0290"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(2),
      I2 => stateReg(3),
      I3 => stateReg(1),
      I4 => stateReg(4),
      O => \spiTx[7]_i_1_n_0\
    );
\spiTx[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => g0_b7_n_0,
      I1 => stateReg(1),
      I2 => stateReg(3),
      O => \spiTx[7]_i_2_n_0\
    );
\spiTx_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[0]_i_1_n_0\,
      Q => spiTx(0),
      R => rst
    );
\spiTx_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[1]_i_1_n_0\,
      Q => spiTx(1),
      R => rst
    );
\spiTx_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[2]_i_1_n_0\,
      Q => spiTx(2),
      R => rst
    );
\spiTx_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[3]_i_1_n_0\,
      Q => spiTx(3),
      R => rst
    );
\spiTx_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[4]_i_1_n_0\,
      Q => spiTx(4),
      R => rst
    );
\spiTx_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[5]_i_1_n_0\,
      Q => spiTx(5),
      R => rst
    );
\spiTx_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[6]_i_1_n_0\,
      Q => spiTx(6),
      R => rst
    );
\spiTx_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \spiTx[7]_i_1_n_0\,
      D => \spiTx[7]_i_2_n_0\,
      Q => \spiTx_reg_n_0_[7]\,
      R => rst
    );
\stateCodeDisplay[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(4),
      I2 => stateReg(2),
      I3 => stateReg(3),
      I4 => stateReg(0),
      I5 => \stateReg1_inferred__2/i__carry__2_n_2\,
      O => holdKindDisplay(0)
    );
\stateCodeDisplay_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => state_code(0),
      Q => stateCode(0),
      R => rst
    );
\stateCodeDisplay_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => state_code(1),
      Q => stateCode(1),
      R => rst
    );
\stateCodeDisplay_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => holdKindDisplay(0),
      D => state_code(2),
      Q => stateCode(2),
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
      DI(3) => stateReg1_carry_i_1_n_0,
      DI(2) => stateReg1_carry_i_2_n_0,
      DI(1) => '0',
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
      DI(3 downto 1) => B"000",
      DI(0) => \stateReg1_carry__0_i_1_n_0\,
      O(3 downto 0) => \NLW_stateReg1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry__0_i_2_n_0\,
      S(2) => \stateReg1_carry__0_i_3_n_0\,
      S(1) => \stateReg1_carry__0_i_4_n_0\,
      S(0) => \stateReg1_carry__0_i_5_n_0\
    );
\stateReg1_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(9),
      O => \stateReg1_carry__0_i_1_n_0\
    );
\stateReg1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(14),
      I1 => waitCount(15),
      O => \stateReg1_carry__0_i_2_n_0\
    );
\stateReg1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(12),
      I1 => waitCount(13),
      O => \stateReg1_carry__0_i_3_n_0\
    );
\stateReg1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(10),
      I1 => waitCount(11),
      O => \stateReg1_carry__0_i_4_n_0\
    );
\stateReg1_carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(9),
      I1 => waitCount(8),
      O => \stateReg1_carry__0_i_5_n_0\
    );
\stateReg1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_carry__0_n_0\,
      CO(3) => \stateReg1_carry__1_n_0\,
      CO(2) => \stateReg1_carry__1_n_1\,
      CO(1) => \stateReg1_carry__1_n_2\,
      CO(0) => \stateReg1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_stateReg1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry__1_i_1_n_0\,
      S(2) => \stateReg1_carry__1_i_2_n_0\,
      S(1) => \stateReg1_carry__1_i_3_n_0\,
      S(0) => \stateReg1_carry__1_i_4_n_0\
    );
\stateReg1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(22),
      I1 => waitCount(23),
      O => \stateReg1_carry__1_i_1_n_0\
    );
\stateReg1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(20),
      I1 => waitCount(21),
      O => \stateReg1_carry__1_i_2_n_0\
    );
\stateReg1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(18),
      I1 => waitCount(19),
      O => \stateReg1_carry__1_i_3_n_0\
    );
\stateReg1_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(16),
      I1 => waitCount(17),
      O => \stateReg1_carry__1_i_4_n_0\
    );
\stateReg1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_carry__1_n_0\,
      CO(3) => \stateReg1_carry__2_n_0\,
      CO(2) => \stateReg1_carry__2_n_1\,
      CO(1) => \stateReg1_carry__2_n_2\,
      CO(0) => \stateReg1_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => waitCount(31),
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
      I0 => waitCount(30),
      I1 => waitCount(31),
      O => \stateReg1_carry__2_i_1_n_0\
    );
\stateReg1_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(28),
      I1 => waitCount(29),
      O => \stateReg1_carry__2_i_2_n_0\
    );
\stateReg1_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(26),
      I1 => waitCount(27),
      O => \stateReg1_carry__2_i_3_n_0\
    );
\stateReg1_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(24),
      I1 => waitCount(25),
      O => \stateReg1_carry__2_i_4_n_0\
    );
stateReg1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(6),
      I1 => waitCount(7),
      O => stateReg1_carry_i_1_n_0
    );
stateReg1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => waitCount(4),
      I1 => waitCount(5),
      O => stateReg1_carry_i_2_n_0
    );
stateReg1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(0),
      I1 => waitCount(1),
      O => stateReg1_carry_i_3_n_0
    );
stateReg1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(6),
      I1 => waitCount(7),
      O => stateReg1_carry_i_4_n_0
    );
stateReg1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => waitCount(4),
      I1 => waitCount(5),
      O => stateReg1_carry_i_5_n_0
    );
stateReg1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => waitCount(2),
      I1 => waitCount(3),
      O => stateReg1_carry_i_6_n_0
    );
stateReg1_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => waitCount(0),
      I1 => waitCount(1),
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
      DI(3) => \i__carry_i_1__3_n_0\,
      DI(2 downto 1) => B"00",
      DI(0) => \i__carry_i_2__1_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3_n_0\,
      S(2) => \i__carry_i_4__3_n_0\,
      S(1) => \i__carry_i_5__3_n_0\,
      S(0) => \i__carry_i_6__3_n_0\
    );
\stateReg1_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__0/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__0/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__0/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__0/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1__0_n_0\,
      DI(2) => \i__carry__0_i_2_n_0\,
      DI(1) => \i__carry__0_i_3_n_0\,
      DI(0) => \i__carry__0_i_4__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_0\,
      S(2) => \i__carry__0_i_6__0_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\stateReg1_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__0/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__0/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__0/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__0/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i__carry__1_i_1_n_0\,
      DI(0) => \i__carry__1_i_2_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_3__0_n_0\,
      S(2) => \i__carry__1_i_4__0_n_0\,
      S(1) => \i__carry__1_i_5_n_0\,
      S(0) => \i__carry__1_i_6_n_0\
    );
\stateReg1_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__0/i__carry__1_n_0\,
      CO(3 downto 2) => \NLW_stateReg1_inferred__0/i__carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \stateReg1_inferred__0/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => waitCount(31),
      DI(0) => '0',
      O(3 downto 0) => \NLW_stateReg1_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \i__carry__2_i_1__0_n_0\,
      S(0) => \i__carry__2_i_2__0_n_0\
    );
\stateReg1_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stateReg1_inferred__1/i__carry_n_0\,
      CO(2) => \stateReg1_inferred__1/i__carry_n_1\,
      CO(1) => \stateReg1_inferred__1/i__carry_n_2\,
      CO(0) => \stateReg1_inferred__1/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \i__carry_i_1__4_n_0\,
      DI(1) => '0',
      DI(0) => \i__carry_i_2__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__1/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3__3_n_0\,
      S(2) => \i__carry_i_4__2_n_0\,
      S(1) => \i__carry_i_5__2_n_0\,
      S(0) => \i__carry_i_6__2_n_0\
    );
\stateReg1_inferred__1/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__1/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__1/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__1/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__1/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__1/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1_n_0\,
      DI(2) => \i__carry__0_i_2__0_n_0\,
      DI(1) => \i__carry__0_i_3__0_n_0\,
      DI(0) => \i__carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__1/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5__0_n_0\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7__0_n_0\,
      S(0) => \i__carry__0_i_8__0_n_0\
    );
\stateReg1_inferred__1/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__1/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__1/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__1/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__1/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__1/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_stateReg1_inferred__1/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_1__0_n_0\,
      S(2) => \i__carry__1_i_2__0_n_0\,
      S(1) => \i__carry__1_i_3_n_0\,
      S(0) => \i__carry__1_i_4_n_0\
    );
\stateReg1_inferred__1/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__1/i__carry__1_n_0\,
      CO(3) => \NLW_stateReg1_inferred__1/i__carry__2_CO_UNCONNECTED\(3),
      CO(2) => \stateReg1_inferred__1/i__carry__2_n_1\,
      CO(1) => \stateReg1_inferred__1/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__1/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => waitCount(31),
      DI(1 downto 0) => B"00",
      O(3 downto 0) => \NLW_stateReg1_inferred__1/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \i__carry__2_i_1_n_0\,
      S(1) => \i__carry__2_i_2_n_0\,
      S(0) => \i__carry__2_i_3_n_0\
    );
\stateReg1_inferred__2/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stateReg1_inferred__2/i__carry_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => '0',
      DI(0) => \i__carry_i_3__2_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_4_n_0\,
      S(2) => \i__carry_i_5__1_n_0\,
      S(1) => \i__carry_i_6__1_n_0\,
      S(0) => \i__carry_i_7__0_n_0\
    );
\stateReg1_inferred__2/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__2/i__carry_n_0\,
      CO(3) => \stateReg1_inferred__2/i__carry__0_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry__0_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry__0_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__0_n_0\,
      DI(2) => \i__carry_i_2__2_n_0\,
      DI(1) => \i__carry_i_3__1_n_0\,
      DI(0) => \i__carry_i_4__1_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\stateReg1_inferred__2/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__2/i__carry__0_n_0\,
      CO(3) => \stateReg1_inferred__2/i__carry__1_n_0\,
      CO(2) => \stateReg1_inferred__2/i__carry__1_n_1\,
      CO(1) => \stateReg1_inferred__2/i__carry__1_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i__carry_i_1__2_n_0\,
      DI(0) => \i__carry_i_2__4_n_0\,
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_3__0_n_0\,
      S(2) => \i__carry_i_4__0_n_0\,
      S(1) => \i__carry_i_5__0_n_0\,
      S(0) => \i__carry_i_6__0_n_0\
    );
\stateReg1_inferred__2/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_inferred__2/i__carry__1_n_0\,
      CO(3 downto 2) => \NLW_stateReg1_inferred__2/i__carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \stateReg1_inferred__2/i__carry__2_n_2\,
      CO(0) => \stateReg1_inferred__2/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => refreshCount(31),
      DI(0) => '0',
      O(3 downto 0) => \NLW_stateReg1_inferred__2/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \i__carry_i_1__1_n_0\,
      S(0) => \i__carry_i_2__3_n_0\
    );
\waitCount[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2F20FFFF2F200000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => waitCount(0),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[0]_i_2_n_0\,
      O => \waitCount[0]_i_1_n_0\
    );
\waitCount[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00B8"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => waitCount(0),
      O => \waitCount[0]_i_2_n_0\
    );
\waitCount[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(10),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[10]_i_2_n_0\,
      O => \waitCount[10]_i_1_n_0\
    );
\waitCount[10]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(10),
      O => \waitCount[10]_i_2_n_0\
    );
\waitCount[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(11),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[11]_i_2_n_0\,
      O => \waitCount[11]_i_1_n_0\
    );
\waitCount[11]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(11),
      O => \waitCount[11]_i_2_n_0\
    );
\waitCount[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(12),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[12]_i_3_n_0\,
      O => \waitCount[12]_i_1_n_0\
    );
\waitCount[12]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(12),
      O => \waitCount[12]_i_3_n_0\
    );
\waitCount[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(13),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[13]_i_2_n_0\,
      O => \waitCount[13]_i_1_n_0\
    );
\waitCount[13]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(13),
      O => \waitCount[13]_i_2_n_0\
    );
\waitCount[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(14),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[14]_i_2_n_0\,
      O => \waitCount[14]_i_1_n_0\
    );
\waitCount[14]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(14),
      O => \waitCount[14]_i_2_n_0\
    );
\waitCount[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(15),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[15]_i_2_n_0\,
      O => \waitCount[15]_i_1_n_0\
    );
\waitCount[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(15),
      O => \waitCount[15]_i_2_n_0\
    );
\waitCount[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(16),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[16]_i_3_n_0\,
      O => \waitCount[16]_i_1_n_0\
    );
\waitCount[16]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(16),
      O => \waitCount[16]_i_3_n_0\
    );
\waitCount[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(17),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[17]_i_2_n_0\,
      O => \waitCount[17]_i_1_n_0\
    );
\waitCount[17]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(17),
      O => \waitCount[17]_i_2_n_0\
    );
\waitCount[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(18),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[18]_i_2_n_0\,
      O => \waitCount[18]_i_1_n_0\
    );
\waitCount[18]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(18),
      O => \waitCount[18]_i_2_n_0\
    );
\waitCount[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(19),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[19]_i_2_n_0\,
      O => \waitCount[19]_i_1_n_0\
    );
\waitCount[19]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(19),
      O => \waitCount[19]_i_2_n_0\
    );
\waitCount[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(1),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[1]_i_2_n_0\,
      O => \waitCount[1]_i_1_n_0\
    );
\waitCount[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(1),
      O => \waitCount[1]_i_2_n_0\
    );
\waitCount[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(20),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[20]_i_3_n_0\,
      O => \waitCount[20]_i_1_n_0\
    );
\waitCount[20]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(20),
      O => \waitCount[20]_i_3_n_0\
    );
\waitCount[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(21),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[21]_i_2_n_0\,
      O => \waitCount[21]_i_1_n_0\
    );
\waitCount[21]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(21),
      O => \waitCount[21]_i_2_n_0\
    );
\waitCount[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(22),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[22]_i_2_n_0\,
      O => \waitCount[22]_i_1_n_0\
    );
\waitCount[22]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(22),
      O => \waitCount[22]_i_2_n_0\
    );
\waitCount[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(23),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[23]_i_2_n_0\,
      O => \waitCount[23]_i_1_n_0\
    );
\waitCount[23]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(23),
      O => \waitCount[23]_i_2_n_0\
    );
\waitCount[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(24),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[24]_i_3_n_0\,
      O => \waitCount[24]_i_1_n_0\
    );
\waitCount[24]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(24),
      O => \waitCount[24]_i_3_n_0\
    );
\waitCount[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(25),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[25]_i_2_n_0\,
      O => \waitCount[25]_i_1_n_0\
    );
\waitCount[25]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(25),
      O => \waitCount[25]_i_2_n_0\
    );
\waitCount[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(26),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[26]_i_2_n_0\,
      O => \waitCount[26]_i_1_n_0\
    );
\waitCount[26]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(26),
      O => \waitCount[26]_i_2_n_0\
    );
\waitCount[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(27),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[27]_i_2_n_0\,
      O => \waitCount[27]_i_1_n_0\
    );
\waitCount[27]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(27),
      O => \waitCount[27]_i_2_n_0\
    );
\waitCount[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(28),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[28]_i_3_n_0\,
      O => \waitCount[28]_i_1_n_0\
    );
\waitCount[28]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(28),
      O => \waitCount[28]_i_3_n_0\
    );
\waitCount[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(29),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[29]_i_2_n_0\,
      O => \waitCount[29]_i_1_n_0\
    );
\waitCount[29]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(29),
      O => \waitCount[29]_i_2_n_0\
    );
\waitCount[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(2),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[2]_i_2_n_0\,
      O => \waitCount[2]_i_1_n_0\
    );
\waitCount[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(2),
      O => \waitCount[2]_i_2_n_0\
    );
\waitCount[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(30),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[30]_i_2_n_0\,
      O => \waitCount[30]_i_1_n_0\
    );
\waitCount[30]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(30),
      O => \waitCount[30]_i_2_n_0\
    );
\waitCount[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1010100001010101"
    )
        port map (
      I0 => stateReg(4),
      I1 => stateReg(3),
      I2 => stateReg(1),
      I3 => stateReg(0),
      I4 => \waitCount[31]_i_3_n_0\,
      I5 => stateReg(2),
      O => \waitCount[31]_i_1_n_0\
    );
\waitCount[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(31),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[31]_i_5_n_0\,
      O => \waitCount[31]_i_2_n_0\
    );
\waitCount[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444440000000"
    )
        port map (
      I0 => spiBusy_reg_n_0,
      I1 => \initIndex_reg_n_0_[4]\,
      I2 => \initIndex_reg_n_0_[0]\,
      I3 => \initIndex_reg_n_0_[1]\,
      I4 => \initIndex_reg_n_0_[2]\,
      I5 => \initIndex_reg_n_0_[3]\,
      O => \waitCount[31]_i_3_n_0\
    );
\waitCount[31]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(31),
      O => \waitCount[31]_i_5_n_0\
    );
\waitCount[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(3),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[3]_i_2_n_0\,
      O => \waitCount[3]_i_1_n_0\
    );
\waitCount[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(3),
      O => \waitCount[3]_i_2_n_0\
    );
\waitCount[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(4),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[4]_i_3_n_0\,
      O => \waitCount[4]_i_1_n_0\
    );
\waitCount[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(4),
      O => \waitCount[4]_i_3_n_0\
    );
\waitCount[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(5),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[5]_i_2_n_0\,
      O => \waitCount[5]_i_1_n_0\
    );
\waitCount[5]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(5),
      O => \waitCount[5]_i_2_n_0\
    );
\waitCount[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(6),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[6]_i_2_n_0\,
      O => \waitCount[6]_i_1_n_0\
    );
\waitCount[6]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(6),
      O => \waitCount[6]_i_2_n_0\
    );
\waitCount[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(7),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[7]_i_2_n_0\,
      O => \waitCount[7]_i_1_n_0\
    );
\waitCount[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(7),
      O => \waitCount[7]_i_2_n_0\
    );
\waitCount[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(8),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[8]_i_3_n_0\,
      O => \waitCount[8]_i_1_n_0\
    );
\waitCount[8]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(8),
      O => \waitCount[8]_i_3_n_0\
    );
\waitCount[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80FFFF8F800000"
    )
        port map (
      I0 => \stateReg1_inferred__0/i__carry__2_n_2\,
      I1 => p_1_in(9),
      I2 => stateReg(0),
      I3 => spiBusy_reg_n_0,
      I4 => stateReg(2),
      I5 => \waitCount[9]_i_2_n_0\,
      O => \waitCount[9]_i_1_n_0\
    );
\waitCount[9]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B800"
    )
        port map (
      I0 => \stateReg1_carry__2_n_0\,
      I1 => stateReg(0),
      I2 => \stateReg1_inferred__1/i__carry__2_n_1\,
      I3 => p_1_in(9),
      O => \waitCount[9]_i_2_n_0\
    );
\waitCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[0]_i_1_n_0\,
      Q => waitCount(0),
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
      Q => waitCount(10),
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
      Q => waitCount(11),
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
      Q => waitCount(12),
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
      O(3 downto 0) => p_1_in(12 downto 9),
      S(3 downto 0) => waitCount(12 downto 9)
    );
\waitCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[13]_i_1_n_0\,
      Q => waitCount(13),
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
      Q => waitCount(14),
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
      Q => waitCount(15),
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
      Q => waitCount(16),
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
      O(3 downto 0) => p_1_in(16 downto 13),
      S(3 downto 0) => waitCount(16 downto 13)
    );
\waitCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[17]_i_1_n_0\,
      Q => waitCount(17),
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
      Q => waitCount(18),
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
      Q => waitCount(19),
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
      Q => waitCount(1),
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
      Q => waitCount(20),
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
      O(3 downto 0) => p_1_in(20 downto 17),
      S(3 downto 0) => waitCount(20 downto 17)
    );
\waitCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[21]_i_1_n_0\,
      Q => waitCount(21),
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
      Q => waitCount(22),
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
      Q => waitCount(23),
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
      Q => waitCount(24),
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
      O(3 downto 0) => p_1_in(24 downto 21),
      S(3 downto 0) => waitCount(24 downto 21)
    );
\waitCount_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[25]_i_1_n_0\,
      Q => waitCount(25),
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
      Q => waitCount(26),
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
      Q => waitCount(27),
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
      Q => waitCount(28),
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
      O(3 downto 0) => p_1_in(28 downto 25),
      S(3 downto 0) => waitCount(28 downto 25)
    );
\waitCount_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[29]_i_1_n_0\,
      Q => waitCount(29),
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
      Q => waitCount(2),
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
      Q => waitCount(30),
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
      Q => waitCount(31),
      R => rst
    );
\waitCount_reg[31]_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \waitCount_reg[28]_i_2_n_0\,
      CO(3 downto 2) => \NLW_waitCount_reg[31]_i_4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \waitCount_reg[31]_i_4_n_2\,
      CO(0) => \waitCount_reg[31]_i_4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_waitCount_reg[31]_i_4_O_UNCONNECTED\(3),
      O(2 downto 0) => p_1_in(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => waitCount(31 downto 29)
    );
\waitCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[3]_i_1_n_0\,
      Q => waitCount(3),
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
      Q => waitCount(4),
      R => rst
    );
\waitCount_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \waitCount_reg[4]_i_2_n_0\,
      CO(2) => \waitCount_reg[4]_i_2_n_1\,
      CO(1) => \waitCount_reg[4]_i_2_n_2\,
      CO(0) => \waitCount_reg[4]_i_2_n_3\,
      CYINIT => waitCount(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(4 downto 1),
      S(3 downto 0) => waitCount(4 downto 1)
    );
\waitCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[5]_i_1_n_0\,
      Q => waitCount(5),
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
      Q => waitCount(6),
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
      Q => waitCount(7),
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
      Q => waitCount(8),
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
      O(3 downto 0) => p_1_in(8 downto 5),
      S(3 downto 0) => waitCount(8 downto 5)
    );
\waitCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \waitCount[31]_i_1_n_0\,
      D => \waitCount[9]_i_1_n_0\,
      Q => waitCount(9),
      R => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_oled_0_1 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    hold_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next1_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next2_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    next3_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    state_code : in STD_LOGIC_VECTOR ( 2 downto 0 );
    menu_sel : in STD_LOGIC;
    score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    last_score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    high_score_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    lines_in : in STD_LOGIC_VECTOR ( 9 downto 0 );
    level_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    oled_cs : out STD_LOGIC;
    oled_sdin : out STD_LOGIC;
    oled_sclk : out STD_LOGIC;
    oled_dc : out STD_LOGIC;
    oled_res : out STD_LOGIC;
    oled_vbatc : out STD_LOGIC;
    oled_vddc : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of tetris_game_tetris_oled_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_oled_0_1 : entity is "tetris_game_tetris_oled_0_1,tetris_oled,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_oled_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_oled_0_1 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of tetris_game_tetris_oled_0_1 : entity is "tetris_oled,Vivado 2025.2";
end tetris_game_tetris_oled_0_1;

architecture STRUCTURE of tetris_game_tetris_oled_0_1 is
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
U0: entity work.tetris_game_tetris_oled_0_1_tetris_oled
     port map (
      clk => clk,
      high_score_in(15 downto 0) => high_score_in(15 downto 0),
      hold_kind(2 downto 0) => hold_kind(2 downto 0),
      last_score_in(15 downto 0) => last_score_in(15 downto 0),
      level_in(3 downto 0) => level_in(3 downto 0),
      lines_in(9 downto 0) => lines_in(9 downto 0),
      menu_sel => menu_sel,
      next1_kind(2 downto 0) => next1_kind(2 downto 0),
      next2_kind(2 downto 0) => next2_kind(2 downto 0),
      next3_kind(2 downto 0) => next3_kind(2 downto 0),
      oled_cs => oled_cs,
      oled_dc => oled_dc,
      oled_res => oled_res,
      oled_sclk => oled_sclk,
      oled_sdin => oled_sdin,
      oled_vbatc => oled_vbatc,
      oled_vddc => oled_vddc,
      rst => rst,
      score_in(15 downto 0) => score_in(15 downto 0),
      state_code(2 downto 0) => state_code(2 downto 0)
    );
end STRUCTURE;
