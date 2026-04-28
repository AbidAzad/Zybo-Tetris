-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Mon Apr 27 23:34:13 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_piece_gen_0_0/tetris_game_tetris_piece_gen_0_0_sim_netlist.vhdl}
-- Design      : tetris_game_tetris_piece_gen_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_piece_gen_0_0_tetris_piece_gen is
  port (
    next3_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next2_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next1_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    current_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    rst : in STD_LOGIC;
    advance : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_piece_gen_0_0_tetris_piece_gen : entity is "tetris_piece_gen";
end tetris_game_tetris_piece_gen_0_0_tetris_piece_gen;

architecture STRUCTURE of tetris_game_tetris_piece_gen_0_0_tetris_piece_gen is
  signal bagIndexRef_out : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal bagIndexReg : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[0]_0\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[0]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[1]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[2]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[3]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[4]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[5]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \bagRef[6]_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^next1_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^next2_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^next3_out\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \nextPiece3Reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \nextPiece3Reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \nextPiece3Reg[1]_i_2_n_0\ : STD_LOGIC;
  signal \nextPiece3Reg[1]_i_3_n_0\ : STD_LOGIC;
  signal \nextPiece3Reg[2]_i_2_n_0\ : STD_LOGIC;
  signal \nextPiece3Reg[2]_i_3_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \pieceBagReg[0][0]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][0]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][0]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][0]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][1]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][1]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][1]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][1]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][2]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][2]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][2]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[0][2]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][0]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][0]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][0]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][0]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][1]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][1]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][1]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][1]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][2]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][2]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][2]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[1][2]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][0]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][0]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][0]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][0]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][1]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][1]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][1]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][1]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][2]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][2]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][2]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[2][2]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][0]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][0]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][0]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][0]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][1]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][1]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][1]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][1]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][2]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][2]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][2]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[3][2]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][0]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][0]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][0]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][0]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][1]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][1]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][1]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][1]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][2]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][2]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][2]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[4][2]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][1]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][1]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][1]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][1]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][2]_i_5_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][2]_i_6_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][2]_i_7_n_0\ : STD_LOGIC;
  signal \pieceBagReg[5][2]_i_8_n_0\ : STD_LOGIC;
  signal \pieceBagReg[6][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg[6][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg[6][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg[6][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg[6][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][0]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][1]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][1]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[0][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][0]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][1]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][1]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[1][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][0]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][1]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][1]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[2][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][0]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][1]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][1]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[3][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][0]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][0]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][0]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][1]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][1]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[4][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[5][1]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[5][1]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[5][1]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[5][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[5][2]_i_3_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[5][2]_i_4_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg[6][2]_i_2_n_0\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[0][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[0][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[0][2]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[1][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[1][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[1][2]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[2][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[2][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[2][2]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[3][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[3][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[3][2]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[4][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[4][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[4][2]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[5][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[5][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[5][2]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[6][0]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[6][1]\ : STD_LOGIC;
  signal \pieceBagReg_reg_n_0_[6][2]\ : STD_LOGIC;
  signal randomReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \randomReg[0]_i_2_n_0\ : STD_LOGIC;
  signal \randomReg[2]_i_2_n_0\ : STD_LOGIC;
  signal \randomReg[5]_i_2_n_0\ : STD_LOGIC;
  signal \randomReg[7]_i_3_n_0\ : STD_LOGIC;
  signal \randomReg_reg_n_0_[7]\ : STD_LOGIC;
  signal temp : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bagIndexReg[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \bagIndexReg[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \bagIndexReg[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \pieceBagReg[2][0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \pieceBagReg[3][0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \pieceBagReg[5][1]_i_1\ : label is "soft_lutpair2";
begin
  next1_out(2 downto 0) <= \^next1_out\(2 downto 0);
  next2_out(2 downto 0) <= \^next2_out\(2 downto 0);
  next3_out(2 downto 0) <= \^next3_out\(2 downto 0);
\bagIndexReg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => bagIndexReg(2),
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(0),
      O => bagIndexRef_out(0)
    );
\bagIndexReg[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => bagIndexReg(0),
      I1 => bagIndexReg(1),
      O => bagIndexRef_out(1)
    );
\bagIndexReg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => bagIndexReg(1),
      I1 => bagIndexReg(0),
      I2 => bagIndexReg(2),
      O => bagIndexRef_out(2)
    );
\bagIndexReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => bagIndexRef_out(0),
      Q => bagIndexReg(0),
      R => rst
    );
\bagIndexReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => bagIndexRef_out(1),
      Q => bagIndexReg(1),
      R => rst
    );
\bagIndexReg_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => bagIndexRef_out(2),
      Q => bagIndexReg(2),
      S => rst
    );
\currentPieceReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next1_out\(0),
      Q => current_out(0),
      R => rst
    );
\currentPieceReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next1_out\(1),
      Q => current_out(1),
      R => rst
    );
\currentPieceReg_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next1_out\(2),
      Q => current_out(2),
      S => rst
    );
\nextPiece1Reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next2_out\(0),
      Q => \^next1_out\(0),
      R => rst
    );
\nextPiece1Reg_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next2_out\(1),
      Q => \^next1_out\(1),
      S => rst
    );
\nextPiece1Reg_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next2_out\(2),
      Q => \^next1_out\(2),
      S => rst
    );
\nextPiece2Reg_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next3_out\(0),
      Q => \^next2_out\(0),
      S => rst
    );
\nextPiece2Reg_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next3_out\(1),
      Q => \^next2_out\(1),
      S => rst
    );
\nextPiece2Reg_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \^next3_out\(2),
      Q => \^next2_out\(2),
      S => rst
    );
\nextPiece3Reg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pieceBagReg_reg_n_0_[6][0]\,
      I1 => \pieceBagReg_reg_n_0_[4][0]\,
      I2 => bagIndexReg(2),
      I3 => \pieceBagReg_reg_n_0_[2][0]\,
      I4 => bagIndexReg(1),
      I5 => \pieceBagReg_reg_n_0_[0][0]\,
      O => \nextPiece3Reg[0]_i_2_n_0\
    );
\nextPiece3Reg[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pieceBagReg_reg[0][0]_i_2_n_0\,
      I1 => \pieceBagReg_reg_n_0_[5][0]\,
      I2 => bagIndexReg(2),
      I3 => \pieceBagReg_reg_n_0_[3][0]\,
      I4 => bagIndexReg(1),
      I5 => \pieceBagReg_reg_n_0_[1][0]\,
      O => \nextPiece3Reg[0]_i_3_n_0\
    );
\nextPiece3Reg[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pieceBagReg_reg_n_0_[6][1]\,
      I1 => \pieceBagReg_reg_n_0_[4][1]\,
      I2 => bagIndexReg(2),
      I3 => \pieceBagReg_reg_n_0_[2][1]\,
      I4 => bagIndexReg(1),
      I5 => \pieceBagReg_reg_n_0_[0][1]\,
      O => \nextPiece3Reg[1]_i_2_n_0\
    );
\nextPiece3Reg[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pieceBagReg_reg[0][1]_i_2_n_0\,
      I1 => \pieceBagReg_reg_n_0_[5][1]\,
      I2 => bagIndexReg(2),
      I3 => \pieceBagReg_reg_n_0_[3][1]\,
      I4 => bagIndexReg(1),
      I5 => \pieceBagReg_reg_n_0_[1][1]\,
      O => \nextPiece3Reg[1]_i_3_n_0\
    );
\nextPiece3Reg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pieceBagReg_reg_n_0_[6][2]\,
      I1 => \pieceBagReg_reg_n_0_[4][2]\,
      I2 => bagIndexReg(2),
      I3 => \pieceBagReg_reg_n_0_[2][2]\,
      I4 => bagIndexReg(1),
      I5 => \pieceBagReg_reg_n_0_[0][2]\,
      O => \nextPiece3Reg[2]_i_2_n_0\
    );
\nextPiece3Reg[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \pieceBagReg_reg[0][2]_i_2_n_0\,
      I1 => \pieceBagReg_reg_n_0_[5][2]\,
      I2 => bagIndexReg(2),
      I3 => \pieceBagReg_reg_n_0_[3][2]\,
      I4 => bagIndexReg(1),
      I5 => \pieceBagReg_reg_n_0_[1][2]\,
      O => \nextPiece3Reg[2]_i_3_n_0\
    );
\nextPiece3Reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[0]_0\(0),
      Q => \^next3_out\(0),
      R => rst
    );
\nextPiece3Reg_reg[0]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \nextPiece3Reg[0]_i_2_n_0\,
      I1 => \nextPiece3Reg[0]_i_3_n_0\,
      O => \bagRef[0]_0\(0),
      S => bagIndexReg(0)
    );
\nextPiece3Reg_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[0]_0\(1),
      Q => \^next3_out\(1),
      S => rst
    );
\nextPiece3Reg_reg[1]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \nextPiece3Reg[1]_i_2_n_0\,
      I1 => \nextPiece3Reg[1]_i_3_n_0\,
      O => \bagRef[0]_0\(1),
      S => bagIndexReg(0)
    );
\nextPiece3Reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[0]_0\(2),
      Q => \^next3_out\(2),
      R => rst
    );
\nextPiece3Reg_reg[2]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \nextPiece3Reg[2]_i_2_n_0\,
      I1 => \nextPiece3Reg[2]_i_3_n_0\,
      O => \bagRef[0]_0\(2),
      S => bagIndexReg(0)
    );
\pieceBagReg[0][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[0][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[0][0]\,
      O => \bagRef[0]_out\(0)
    );
\pieceBagReg[0][0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8DDFBD3DC37AD26A"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][0]_i_5_n_0\
    );
\pieceBagReg[0][0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"157EB7B7F15ECCFE"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[0][0]_i_6_n_0\
    );
\pieceBagReg[0][0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2CB4A4279BDB9BDF"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][0]_i_7_n_0\
    );
\pieceBagReg[0][0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E7E6E7F74A5DD81B"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][0]_i_8_n_0\
    );
\pieceBagReg[0][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[0][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[0][1]\,
      O => \bagRef[0]_out\(1)
    );
\pieceBagReg[0][1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F18B8A41F3EBE9E6"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[0][1]_i_5_n_0\
    );
\pieceBagReg[0][1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F25CA6FDC2472764"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[0][1]_i_6_n_0\
    );
\pieceBagReg[0][1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1528381FF85DDD3D"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][1]_i_7_n_0\
    );
\pieceBagReg[0][1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D7644BE463B5F36C"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(5),
      I5 => p_0_in(2),
      O => \pieceBagReg[0][1]_i_8_n_0\
    );
\pieceBagReg[0][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[0][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[0][2]\,
      O => \bagRef[0]_out\(2)
    );
\pieceBagReg[0][2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FAD07AB2FDAE2D77"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][2]_i_5_n_0\
    );
\pieceBagReg[0][2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBE5E7DF1FBF1CB"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][2]_i_6_n_0\
    );
\pieceBagReg[0][2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E4BBE6515C73E904"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(7),
      I4 => p_0_in(4),
      I5 => p_0_in(2),
      O => \pieceBagReg[0][2]_i_7_n_0\
    );
\pieceBagReg[0][2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BF88395DF8F7DD79"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[0][2]_i_8_n_0\
    );
\pieceBagReg[1][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[1][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[1][0]\,
      O => \bagRef[1]_out\(0)
    );
\pieceBagReg[1][0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6A7AD2C33DDFBD8D"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[1][0]_i_5_n_0\
    );
\pieceBagReg[1][0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEB75E7ECCB7F115"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[1][0]_i_6_n_0\
    );
\pieceBagReg[1][0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFDB9B9B27B4A42C"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[1][0]_i_7_n_0\
    );
\pieceBagReg[1][0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1B5DD84AF7E6E7E7"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[1][0]_i_8_n_0\
    );
\pieceBagReg[1][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[1][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[1][1]\,
      O => \bagRef[1]_out\(1)
    );
\pieceBagReg[1][1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EE7B481BEF938FA0"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(5),
      I5 => p_0_in(2),
      O => \pieceBagReg[1][1]_i_5_n_0\
    );
\pieceBagReg[1][1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"642747C2FDA65CF2"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[1][1]_i_6_n_0\
    );
\pieceBagReg[1][1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3DDD1F385DF82815"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[1][1]_i_7_n_0\
    );
\pieceBagReg[1][1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3FC6B44E365B7D46"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[1][1]_i_8_n_0\
    );
\pieceBagReg[1][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[1][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[1][2]\,
      O => \bagRef[1]_out\(2)
    );
\pieceBagReg[1][2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"76AEB2D02DFD7AFB"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(5),
      I4 => p_0_in(4),
      I5 => p_0_in(2),
      O => \pieceBagReg[1][2]_i_5_n_0\
    );
\pieceBagReg[1][2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CBF17D5EFBF1BEFF"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[1][2]_i_6_n_0\
    );
\pieceBagReg[1][2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9E406E15C5374EBB"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[1][2]_i_7_n_0\
    );
\pieceBagReg[1][2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DD9793D58F7FFB88"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(7),
      I4 => p_0_in(4),
      I5 => p_0_in(2),
      O => \pieceBagReg[1][2]_i_8_n_0\
    );
\pieceBagReg[2][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[2][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[2][0]\,
      O => \bagRef[2]_out\(0)
    );
\pieceBagReg[2][0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F453EB6565EB53F4"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[2][0]_i_5_n_0\
    );
\pieceBagReg[2][0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6CD7B2822B28C67D"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(7),
      I2 => p_0_in(4),
      I3 => p_0_in(3),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[2][0]_i_6_n_0\
    );
\pieceBagReg[2][0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"557A2E70702E7A55"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[2][0]_i_7_n_0\
    );
\pieceBagReg[2][0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AE8801D3103DEA88"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[2][0]_i_8_n_0\
    );
\pieceBagReg[2][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[2][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[2][1]\,
      O => \bagRef[2]_out\(1)
    );
\pieceBagReg[2][1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"39533593E85DD58F"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[2][1]_i_5_n_0\
    );
\pieceBagReg[2][1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1BBBBBB1CEDAADEC"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[2][1]_i_6_n_0\
    );
\pieceBagReg[2][1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CEEFFEEC33711733"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[2][1]_i_7_n_0\
    );
\pieceBagReg[2][1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CC8DD8CC353FF353"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[2][1]_i_8_n_0\
    );
\pieceBagReg[2][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[2][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[2][2]\,
      O => \bagRef[2]_out\(2)
    );
\pieceBagReg[2][2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5FBFEDF7F7EDBF5E"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(5),
      I4 => p_0_in(4),
      I5 => p_0_in(2),
      O => \pieceBagReg[2][2]_i_5_n_0\
    );
\pieceBagReg[2][2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8A6ED79DE978A6A"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[2][2]_i_6_n_0\
    );
\pieceBagReg[2][2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7BFF2D76762DFF7B"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[2][2]_i_7_n_0\
    );
\pieceBagReg[2][2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"125BB5216E4CC4E6"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[2][2]_i_8_n_0\
    );
\pieceBagReg[3][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[3][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[3][0]\,
      O => \bagRef[3]_out\(0)
    );
\pieceBagReg[3][0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5CA3A75D7976D7D"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(4),
      I2 => p_0_in(3),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[3][0]_i_5_n_0\
    );
\pieceBagReg[3][0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B65D8D77778D5DB6"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][0]_i_6_n_0\
    );
\pieceBagReg[3][0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AE75BACCCCBA75AE"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][0]_i_7_n_0\
    );
\pieceBagReg[3][0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33EAABD5D5ABEA33"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[3][0]_i_8_n_0\
    );
\pieceBagReg[3][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[3][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[3][1]\,
      O => \bagRef[3]_out\(1)
    );
\pieceBagReg[3][1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6ADE2F64642FDE6A"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[3][1]_i_5_n_0\
    );
\pieceBagReg[3][1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F917B9A9A7B918F"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][1]_i_6_n_0\
    );
\pieceBagReg[3][1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6A52BF7878BF526A"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(7),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[3][1]_i_7_n_0\
    );
\pieceBagReg[3][1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF93199A9A1993EF"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][1]_i_8_n_0\
    );
\pieceBagReg[3][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[3][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[3][2]\,
      O => \bagRef[3]_out\(2)
    );
\pieceBagReg[3][2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8DAEBF5B5BBFAE8C"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(4),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][2]_i_5_n_0\
    );
\pieceBagReg[3][2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5EABEF2727EFAB5E"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][2]_i_6_n_0\
    );
\pieceBagReg[3][2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"75B8E52727E5B875"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(7),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[3][2]_i_7_n_0\
    );
\pieceBagReg[3][2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"746EA5375A7347E6"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(2),
      I3 => p_0_in(7),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[3][2]_i_8_n_0\
    );
\pieceBagReg[4][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[4][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[4][0]\,
      O => \bagRef[4]_out\(0)
    );
\pieceBagReg[4][0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3EB28EBCBC8EB23F"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(4),
      I4 => p_0_in(5),
      I5 => p_0_in(2),
      O => \pieceBagReg[4][0]_i_5_n_0\
    );
\pieceBagReg[4][0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2ECEECE2B3B88B3B"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[4][0]_i_6_n_0\
    );
\pieceBagReg[4][0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D007C7D3D3C707D0"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[4][0]_i_7_n_0\
    );
\pieceBagReg[4][0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"77C030DD03DD770C"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(5),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(4),
      O => \pieceBagReg[4][0]_i_8_n_0\
    );
\pieceBagReg[4][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[4][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[4][1]\,
      O => \bagRef[4]_out\(1)
    );
\pieceBagReg[4][1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0B70FB7F7FFB700B"
    )
        port map (
      I0 => p_0_in(3),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[4][1]_i_5_n_0\
    );
\pieceBagReg[4][1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7BF07B0B007BFF7"
    )
        port map (
      I0 => p_0_in(3),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[4][1]_i_6_n_0\
    );
\pieceBagReg[4][1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFB0BE0E00BFBEF"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[4][1]_i_7_n_0\
    );
\pieceBagReg[4][1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B00EBFFEFEBF0EB0"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[4][1]_i_8_n_0\
    );
\pieceBagReg[4][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[4][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[4][2]\,
      O => \bagRef[4]_out\(2)
    );
\pieceBagReg[4][2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBB070770777BB0B"
    )
        port map (
      I0 => p_0_in(4),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(3),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[4][2]_i_5_n_0\
    );
\pieceBagReg[4][2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0BBB77077770B0BB"
    )
        port map (
      I0 => p_0_in(4),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(3),
      I3 => p_0_in(5),
      I4 => p_0_in(2),
      I5 => p_0_in(7),
      O => \pieceBagReg[4][2]_i_6_n_0\
    );
\pieceBagReg[4][2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"48484FF8F84F4848"
    )
        port map (
      I0 => p_0_in(3),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[4][2]_i_7_n_0\
    );
\pieceBagReg[4][2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8FF484848484F48F"
    )
        port map (
      I0 => p_0_in(3),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[4][2]_i_8_n_0\
    );
\pieceBagReg[5][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg[5][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[5][0]\,
      O => \bagRef[5]_out\(0)
    );
\pieceBagReg[5][0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C33C7DD7C33C2882"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(3),
      I2 => p_0_in(2),
      I3 => p_0_in(4),
      I4 => p_0_in(6),
      I5 => \pieceBagReg[5][0]_i_3_n_0\,
      O => \pieceBagReg[5][0]_i_2_n_0\
    );
\pieceBagReg[5][0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33CC33CCCC33CC32"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[5][0]_i_3_n_0\
    );
\pieceBagReg[5][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[5][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[5][1]\,
      O => \bagRef[5]_out\(1)
    );
\pieceBagReg[5][1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D967B96E6EB967D9"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[5][1]_i_5_n_0\
    );
\pieceBagReg[5][1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"99BDE7667E6699DB"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[5][1]_i_6_n_0\
    );
\pieceBagReg[5][1]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F82FF14F4FF12FF8"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[5][1]_i_7_n_0\
    );
\pieceBagReg[5][1]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"18FFFF42FF2481FF"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(4),
      I3 => p_0_in(7),
      I4 => p_0_in(2),
      I5 => p_0_in(5),
      O => \pieceBagReg[5][1]_i_8_n_0\
    );
\pieceBagReg[5][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[5][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[5][2]\,
      O => \bagRef[5]_out\(2)
    );
\pieceBagReg[5][2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"87D2B41E1EB4D287"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[5][2]_i_5_n_0\
    );
\pieceBagReg[5][2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E14B2D78782D4BE1"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[5][2]_i_6_n_0\
    );
\pieceBagReg[5][2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A69A955656959AA6"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[5][2]_i_7_n_0\
    );
\pieceBagReg[5][2]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6559A96A6AA95965"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \pieceBagReg[5][2]_i_8_n_0\
    );
\pieceBagReg[6][0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg[6][0]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[6][0]\,
      O => \bagRef[6]_out\(0)
    );
\pieceBagReg[6][0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B88B8BB88BB8B88B"
    )
        port map (
      I0 => \pieceBagReg[6][0]_i_3_n_0\,
      I1 => p_0_in(1),
      I2 => p_0_in(3),
      I3 => p_0_in(7),
      I4 => p_0_in(4),
      I5 => p_0_in(5),
      O => \pieceBagReg[6][0]_i_2_n_0\
    );
\pieceBagReg[6][0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F69F9FF66FF9F96F"
    )
        port map (
      I0 => p_0_in(6),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(3),
      I3 => p_0_in(5),
      I4 => p_0_in(4),
      I5 => p_0_in(7),
      O => \pieceBagReg[6][0]_i_3_n_0\
    );
\pieceBagReg[6][1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg[6][1]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[6][1]\,
      O => \bagRef[6]_out\(1)
    );
\pieceBagReg[6][1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3CC33CC3C33DC33C"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(6),
      I2 => \randomReg_reg_n_0_[7]\,
      I3 => p_0_in(3),
      I4 => \randomReg[7]_i_3_n_0\,
      I5 => p_0_in(7),
      O => \pieceBagReg[6][1]_i_2_n_0\
    );
\pieceBagReg[6][2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => \pieceBagReg_reg[6][2]_i_2_n_0\,
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => bagIndexReg(0),
      I4 => \pieceBagReg_reg_n_0_[6][2]\,
      O => \bagRef[6]_out\(2)
    );
\pieceBagReg[6][2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0690900660090960"
    )
        port map (
      I0 => p_0_in(6),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(3),
      I3 => p_0_in(5),
      I4 => p_0_in(4),
      I5 => p_0_in(7),
      O => \pieceBagReg[6][2]_i_3_n_0\
    );
\pieceBagReg[6][2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F96F6FF99FF6F69F"
    )
        port map (
      I0 => p_0_in(6),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(3),
      I3 => p_0_in(5),
      I4 => p_0_in(4),
      I5 => p_0_in(7),
      O => \pieceBagReg[6][2]_i_4_n_0\
    );
\pieceBagReg_reg[0][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[0]_out\(0),
      Q => \pieceBagReg_reg_n_0_[0][0]\,
      R => rst
    );
\pieceBagReg_reg[0][0]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[0][0]_i_3_n_0\,
      I1 => \pieceBagReg_reg[0][0]_i_4_n_0\,
      O => \pieceBagReg_reg[0][0]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[0][0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[0][0]_i_5_n_0\,
      I1 => \pieceBagReg[0][0]_i_6_n_0\,
      O => \pieceBagReg_reg[0][0]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[0][0]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[0][0]_i_7_n_0\,
      I1 => \pieceBagReg[0][0]_i_8_n_0\,
      O => \pieceBagReg_reg[0][0]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[0][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[0]_out\(1),
      Q => \pieceBagReg_reg_n_0_[0][1]\,
      R => rst
    );
\pieceBagReg_reg[0][1]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[0][1]_i_3_n_0\,
      I1 => \pieceBagReg_reg[0][1]_i_4_n_0\,
      O => \pieceBagReg_reg[0][1]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[0][1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[0][1]_i_5_n_0\,
      I1 => \pieceBagReg[0][1]_i_6_n_0\,
      O => \pieceBagReg_reg[0][1]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[0][1]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[0][1]_i_7_n_0\,
      I1 => \pieceBagReg[0][1]_i_8_n_0\,
      O => \pieceBagReg_reg[0][1]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[0][2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[0]_out\(2),
      Q => \pieceBagReg_reg_n_0_[0][2]\,
      S => rst
    );
\pieceBagReg_reg[0][2]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[0][2]_i_3_n_0\,
      I1 => \pieceBagReg_reg[0][2]_i_4_n_0\,
      O => \pieceBagReg_reg[0][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[0][2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[0][2]_i_5_n_0\,
      I1 => \pieceBagReg[0][2]_i_6_n_0\,
      O => \pieceBagReg_reg[0][2]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[0][2]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[0][2]_i_7_n_0\,
      I1 => \pieceBagReg[0][2]_i_8_n_0\,
      O => \pieceBagReg_reg[0][2]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[1][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[1]_out\(0),
      Q => \pieceBagReg_reg_n_0_[1][0]\,
      R => rst
    );
\pieceBagReg_reg[1][0]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[1][0]_i_3_n_0\,
      I1 => \pieceBagReg_reg[1][0]_i_4_n_0\,
      O => \pieceBagReg_reg[1][0]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[1][0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[1][0]_i_5_n_0\,
      I1 => \pieceBagReg[1][0]_i_6_n_0\,
      O => \pieceBagReg_reg[1][0]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[1][0]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[1][0]_i_7_n_0\,
      I1 => \pieceBagReg[1][0]_i_8_n_0\,
      O => \pieceBagReg_reg[1][0]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[1][1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[1]_out\(1),
      Q => \pieceBagReg_reg_n_0_[1][1]\,
      S => rst
    );
\pieceBagReg_reg[1][1]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[1][1]_i_3_n_0\,
      I1 => \pieceBagReg_reg[1][1]_i_4_n_0\,
      O => \pieceBagReg_reg[1][1]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[1][1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[1][1]_i_5_n_0\,
      I1 => \pieceBagReg[1][1]_i_6_n_0\,
      O => \pieceBagReg_reg[1][1]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[1][1]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[1][1]_i_7_n_0\,
      I1 => \pieceBagReg[1][1]_i_8_n_0\,
      O => \pieceBagReg_reg[1][1]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[1][2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[1]_out\(2),
      Q => \pieceBagReg_reg_n_0_[1][2]\,
      S => rst
    );
\pieceBagReg_reg[1][2]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[1][2]_i_3_n_0\,
      I1 => \pieceBagReg_reg[1][2]_i_4_n_0\,
      O => \pieceBagReg_reg[1][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[1][2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[1][2]_i_5_n_0\,
      I1 => \pieceBagReg[1][2]_i_6_n_0\,
      O => \pieceBagReg_reg[1][2]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[1][2]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[1][2]_i_7_n_0\,
      I1 => \pieceBagReg[1][2]_i_8_n_0\,
      O => \pieceBagReg_reg[1][2]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[2][0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[2]_out\(0),
      Q => \pieceBagReg_reg_n_0_[2][0]\,
      S => rst
    );
\pieceBagReg_reg[2][0]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[2][0]_i_3_n_0\,
      I1 => \pieceBagReg_reg[2][0]_i_4_n_0\,
      O => \pieceBagReg_reg[2][0]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[2][0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[2][0]_i_5_n_0\,
      I1 => \pieceBagReg[2][0]_i_6_n_0\,
      O => \pieceBagReg_reg[2][0]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[2][0]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[2][0]_i_7_n_0\,
      I1 => \pieceBagReg[2][0]_i_8_n_0\,
      O => \pieceBagReg_reg[2][0]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[2][1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[2]_out\(1),
      Q => \pieceBagReg_reg_n_0_[2][1]\,
      S => rst
    );
\pieceBagReg_reg[2][1]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[2][1]_i_3_n_0\,
      I1 => \pieceBagReg_reg[2][1]_i_4_n_0\,
      O => \pieceBagReg_reg[2][1]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[2][1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[2][1]_i_5_n_0\,
      I1 => \pieceBagReg[2][1]_i_6_n_0\,
      O => \pieceBagReg_reg[2][1]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[2][1]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[2][1]_i_7_n_0\,
      I1 => \pieceBagReg[2][1]_i_8_n_0\,
      O => \pieceBagReg_reg[2][1]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[2][2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[2]_out\(2),
      Q => \pieceBagReg_reg_n_0_[2][2]\,
      S => rst
    );
\pieceBagReg_reg[2][2]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[2][2]_i_3_n_0\,
      I1 => \pieceBagReg_reg[2][2]_i_4_n_0\,
      O => \pieceBagReg_reg[2][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[2][2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[2][2]_i_5_n_0\,
      I1 => \pieceBagReg[2][2]_i_6_n_0\,
      O => \pieceBagReg_reg[2][2]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[2][2]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[2][2]_i_7_n_0\,
      I1 => \pieceBagReg[2][2]_i_8_n_0\,
      O => \pieceBagReg_reg[2][2]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[3][0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[3]_out\(0),
      Q => \pieceBagReg_reg_n_0_[3][0]\,
      R => rst
    );
\pieceBagReg_reg[3][0]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[3][0]_i_3_n_0\,
      I1 => \pieceBagReg_reg[3][0]_i_4_n_0\,
      O => \pieceBagReg_reg[3][0]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[3][0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[3][0]_i_5_n_0\,
      I1 => \pieceBagReg[3][0]_i_6_n_0\,
      O => \pieceBagReg_reg[3][0]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[3][0]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[3][0]_i_7_n_0\,
      I1 => \pieceBagReg[3][0]_i_8_n_0\,
      O => \pieceBagReg_reg[3][0]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[3][1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[3]_out\(1),
      Q => \pieceBagReg_reg_n_0_[3][1]\,
      S => rst
    );
\pieceBagReg_reg[3][1]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[3][1]_i_3_n_0\,
      I1 => \pieceBagReg_reg[3][1]_i_4_n_0\,
      O => \pieceBagReg_reg[3][1]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[3][1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[3][1]_i_5_n_0\,
      I1 => \pieceBagReg[3][1]_i_6_n_0\,
      O => \pieceBagReg_reg[3][1]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[3][1]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[3][1]_i_7_n_0\,
      I1 => \pieceBagReg[3][1]_i_8_n_0\,
      O => \pieceBagReg_reg[3][1]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[3][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[3]_out\(2),
      Q => \pieceBagReg_reg_n_0_[3][2]\,
      R => rst
    );
\pieceBagReg_reg[3][2]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[3][2]_i_3_n_0\,
      I1 => \pieceBagReg_reg[3][2]_i_4_n_0\,
      O => \pieceBagReg_reg[3][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[3][2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[3][2]_i_5_n_0\,
      I1 => \pieceBagReg[3][2]_i_6_n_0\,
      O => \pieceBagReg_reg[3][2]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[3][2]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[3][2]_i_7_n_0\,
      I1 => \pieceBagReg[3][2]_i_8_n_0\,
      O => \pieceBagReg_reg[3][2]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[4][0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[4]_out\(0),
      Q => \pieceBagReg_reg_n_0_[4][0]\,
      S => rst
    );
\pieceBagReg_reg[4][0]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[4][0]_i_3_n_0\,
      I1 => \pieceBagReg_reg[4][0]_i_4_n_0\,
      O => \pieceBagReg_reg[4][0]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[4][0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[4][0]_i_5_n_0\,
      I1 => \pieceBagReg[4][0]_i_6_n_0\,
      O => \pieceBagReg_reg[4][0]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[4][0]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[4][0]_i_7_n_0\,
      I1 => \pieceBagReg[4][0]_i_8_n_0\,
      O => \pieceBagReg_reg[4][0]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[4][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[4]_out\(1),
      Q => \pieceBagReg_reg_n_0_[4][1]\,
      R => rst
    );
\pieceBagReg_reg[4][1]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[4][1]_i_3_n_0\,
      I1 => \pieceBagReg_reg[4][1]_i_4_n_0\,
      O => \pieceBagReg_reg[4][1]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[4][1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[4][1]_i_5_n_0\,
      I1 => \pieceBagReg[4][1]_i_6_n_0\,
      O => \pieceBagReg_reg[4][1]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[4][1]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[4][1]_i_7_n_0\,
      I1 => \pieceBagReg[4][1]_i_8_n_0\,
      O => \pieceBagReg_reg[4][1]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[4][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[4]_out\(2),
      Q => \pieceBagReg_reg_n_0_[4][2]\,
      R => rst
    );
\pieceBagReg_reg[4][2]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[4][2]_i_3_n_0\,
      I1 => \pieceBagReg_reg[4][2]_i_4_n_0\,
      O => \pieceBagReg_reg[4][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[4][2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[4][2]_i_5_n_0\,
      I1 => \pieceBagReg[4][2]_i_6_n_0\,
      O => \pieceBagReg_reg[4][2]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[4][2]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[4][2]_i_7_n_0\,
      I1 => \pieceBagReg[4][2]_i_8_n_0\,
      O => \pieceBagReg_reg[4][2]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[5][0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[5]_out\(0),
      Q => \pieceBagReg_reg_n_0_[5][0]\,
      S => rst
    );
\pieceBagReg_reg[5][1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[5]_out\(1),
      Q => \pieceBagReg_reg_n_0_[5][1]\,
      R => rst
    );
\pieceBagReg_reg[5][1]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[5][1]_i_3_n_0\,
      I1 => \pieceBagReg_reg[5][1]_i_4_n_0\,
      O => \pieceBagReg_reg[5][1]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[5][1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[5][1]_i_5_n_0\,
      I1 => \pieceBagReg[5][1]_i_6_n_0\,
      O => \pieceBagReg_reg[5][1]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[5][1]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[5][1]_i_7_n_0\,
      I1 => \pieceBagReg[5][1]_i_8_n_0\,
      O => \pieceBagReg_reg[5][1]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[5][2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[5]_out\(2),
      Q => \pieceBagReg_reg_n_0_[5][2]\,
      S => rst
    );
\pieceBagReg_reg[5][2]_i_2\: unisim.vcomponents.MUXF8
     port map (
      I0 => \pieceBagReg_reg[5][2]_i_3_n_0\,
      I1 => \pieceBagReg_reg[5][2]_i_4_n_0\,
      O => \pieceBagReg_reg[5][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\pieceBagReg_reg[5][2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[5][2]_i_5_n_0\,
      I1 => \pieceBagReg[5][2]_i_6_n_0\,
      O => \pieceBagReg_reg[5][2]_i_3_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[5][2]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[5][2]_i_7_n_0\,
      I1 => \pieceBagReg[5][2]_i_8_n_0\,
      O => \pieceBagReg_reg[5][2]_i_4_n_0\,
      S => p_0_in(6)
    );
\pieceBagReg_reg[6][0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[6]_out\(0),
      Q => \pieceBagReg_reg_n_0_[6][0]\,
      S => rst
    );
\pieceBagReg_reg[6][1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[6]_out\(1),
      Q => \pieceBagReg_reg_n_0_[6][1]\,
      S => rst
    );
\pieceBagReg_reg[6][2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => advance,
      D => \bagRef[6]_out\(2),
      Q => \pieceBagReg_reg_n_0_[6][2]\,
      R => rst
    );
\pieceBagReg_reg[6][2]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \pieceBagReg[6][2]_i_3_n_0\,
      I1 => \pieceBagReg[6][2]_i_4_n_0\,
      O => \pieceBagReg_reg[6][2]_i_2_n_0\,
      S => p_0_in(1)
    );
\randomReg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3CC3D77D3CC38228"
    )
        port map (
      I0 => p_0_in(1),
      I1 => \randomReg_reg_n_0_[7]\,
      I2 => p_0_in(4),
      I3 => p_0_in(5),
      I4 => p_0_in(6),
      I5 => \randomReg[0]_i_2_n_0\,
      O => temp(0)
    );
\randomReg[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAA55555555AAAB"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \randomReg[0]_i_2_n_0\
    );
\randomReg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CDC8"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(2),
      I2 => p_0_in(6),
      I3 => \randomReg[2]_i_2_n_0\,
      O => temp(2)
    );
\randomReg[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000001"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(4),
      I4 => p_0_in(5),
      I5 => p_0_in(2),
      O => \randomReg[2]_i_2_n_0\
    );
\randomReg[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CDC8"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(5),
      I2 => p_0_in(6),
      I3 => \randomReg[5]_i_2_n_0\,
      O => temp(5)
    );
\randomReg[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF0000FFFF0001"
    )
        port map (
      I0 => \randomReg_reg_n_0_[7]\,
      I1 => p_0_in(3),
      I2 => p_0_in(7),
      I3 => p_0_in(2),
      I4 => p_0_in(5),
      I5 => p_0_in(4),
      O => \randomReg[5]_i_2_n_0\
    );
\randomReg[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => bagIndexReg(0),
      I1 => bagIndexReg(1),
      I2 => bagIndexReg(2),
      I3 => advance,
      O => randomReg(0)
    );
\randomReg[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00010000"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(6),
      I2 => \randomReg_reg_n_0_[7]\,
      I3 => p_0_in(3),
      I4 => \randomReg[7]_i_3_n_0\,
      I5 => p_0_in(7),
      O => temp(7)
    );
\randomReg[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => p_0_in(4),
      I1 => p_0_in(5),
      I2 => p_0_in(2),
      O => \randomReg[7]_i_3_n_0\
    );
\randomReg_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => temp(0),
      Q => p_0_in(1),
      S => rst
    );
\randomReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => p_0_in(1),
      Q => p_0_in(2),
      R => rst
    );
\randomReg_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => temp(2),
      Q => p_0_in(3),
      S => rst
    );
\randomReg_reg[3]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => p_0_in(3),
      Q => p_0_in(4),
      S => rst
    );
\randomReg_reg[4]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => p_0_in(4),
      Q => p_0_in(5),
      S => rst
    );
\randomReg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => temp(5),
      Q => p_0_in(6),
      R => rst
    );
\randomReg_reg[6]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => p_0_in(6),
      Q => p_0_in(7),
      S => rst
    );
\randomReg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => randomReg(0),
      D => temp(7),
      Q => \randomReg_reg_n_0_[7]\,
      R => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_piece_gen_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    advance : in STD_LOGIC;
    current_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next1_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next2_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next3_out : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of tetris_game_tetris_piece_gen_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_piece_gen_0_0 : entity is "tetris_game_tetris_piece_gen_0_0,tetris_piece_gen,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_piece_gen_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_piece_gen_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of tetris_game_tetris_piece_gen_0_0 : entity is "tetris_piece_gen,Vivado 2025.2";
end tetris_game_tetris_piece_gen_0_0;

architecture STRUCTURE of tetris_game_tetris_piece_gen_0_0 is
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
U0: entity work.tetris_game_tetris_piece_gen_0_0_tetris_piece_gen
     port map (
      advance => advance,
      clk => clk,
      current_out(2 downto 0) => current_out(2 downto 0),
      next1_out(2 downto 0) => next1_out(2 downto 0),
      next2_out(2 downto 0) => next2_out(2 downto 0),
      next3_out(2 downto 0) => next3_out(2 downto 0),
      rst => rst
    );
end STRUCTURE;
