-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Fri May  1 19:53:05 2026
-- Host        : Nexus running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/abill/Desktop/Code
--               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_vga_ctrl_0_0/tetris_game_vga_ctrl_0_0_sim_netlist.vhdl}
-- Design      : tetris_game_vga_ctrl_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_vga_ctrl_0_0_vga_ctrl is
  port (
    \hCounter_reg[1]_0\ : out STD_LOGIC;
    \hCounter_reg[0]_0\ : out STD_LOGIC;
    \hCounter_reg[2]_0\ : out STD_LOGIC;
    \hCounter_reg[3]_0\ : out STD_LOGIC;
    \hCounter_reg[4]_0\ : out STD_LOGIC;
    \hCounter_reg[5]_0\ : out STD_LOGIC;
    \vCounter_reg[0]_0\ : out STD_LOGIC;
    \hCounter_reg[9]_0\ : out STD_LOGIC;
    \hCounter_reg[7]_0\ : out STD_LOGIC;
    \hCounter_reg[6]_0\ : out STD_LOGIC;
    \hCounter_reg[8]_0\ : out STD_LOGIC;
    \vCounter_reg[9]_0\ : out STD_LOGIC;
    \vCounter_reg[8]_0\ : out STD_LOGIC;
    \vCounter_reg[7]_0\ : out STD_LOGIC;
    \vCounter_reg[6]_0\ : out STD_LOGIC;
    \vCounter_reg[5]_0\ : out STD_LOGIC;
    \vCounter_reg[4]_0\ : out STD_LOGIC;
    \vCounter_reg[3]_0\ : out STD_LOGIC;
    \vCounter_reg[2]_0\ : out STD_LOGIC;
    \vCounter_reg[1]_0\ : out STD_LOGIC;
    hs : out STD_LOGIC;
    vs : out STD_LOGIC;
    vid : out STD_LOGIC;
    en : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_vga_ctrl_0_0_vga_ctrl : entity is "vga_ctrl";
end tetris_game_vga_ctrl_0_0_vga_ctrl;

architecture STRUCTURE of tetris_game_vga_ctrl_0_0_vga_ctrl is
  signal data0 : STD_LOGIC_VECTOR ( 9 downto 1 );
  signal \hCounter[0]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[2]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[3]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[4]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[5]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[6]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[7]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[9]_i_1_n_0\ : STD_LOGIC;
  signal \hCounter[9]_i_3_n_0\ : STD_LOGIC;
  signal \hCounter[9]_i_4_n_0\ : STD_LOGIC;
  signal \^hcounter_reg[0]_0\ : STD_LOGIC;
  signal \^hcounter_reg[1]_0\ : STD_LOGIC;
  signal \^hcounter_reg[2]_0\ : STD_LOGIC;
  signal \^hcounter_reg[3]_0\ : STD_LOGIC;
  signal \^hcounter_reg[4]_0\ : STD_LOGIC;
  signal \^hcounter_reg[5]_0\ : STD_LOGIC;
  signal \^hcounter_reg[6]_0\ : STD_LOGIC;
  signal \^hcounter_reg[7]_0\ : STD_LOGIC;
  signal \^hcounter_reg[8]_0\ : STD_LOGIC;
  signal \^hcounter_reg[9]_0\ : STD_LOGIC;
  signal hs_INST_0_i_1_n_0 : STD_LOGIC;
  signal hs_INST_0_i_2_n_0 : STD_LOGIC;
  signal \vCounter[0]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[1]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[2]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[3]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[4]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[5]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[6]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[7]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[8]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[9]_i_1_n_0\ : STD_LOGIC;
  signal \vCounter[9]_i_2_n_0\ : STD_LOGIC;
  signal \vCounter[9]_i_3_n_0\ : STD_LOGIC;
  signal \vCounter[9]_i_4_n_0\ : STD_LOGIC;
  signal \vCounter[9]_i_5_n_0\ : STD_LOGIC;
  signal \vCounter[9]_i_6_n_0\ : STD_LOGIC;
  signal \^vcounter_reg[0]_0\ : STD_LOGIC;
  signal \^vcounter_reg[1]_0\ : STD_LOGIC;
  signal \^vcounter_reg[2]_0\ : STD_LOGIC;
  signal \^vcounter_reg[3]_0\ : STD_LOGIC;
  signal \^vcounter_reg[4]_0\ : STD_LOGIC;
  signal \^vcounter_reg[5]_0\ : STD_LOGIC;
  signal \^vcounter_reg[6]_0\ : STD_LOGIC;
  signal \^vcounter_reg[7]_0\ : STD_LOGIC;
  signal \^vcounter_reg[8]_0\ : STD_LOGIC;
  signal \^vcounter_reg[9]_0\ : STD_LOGIC;
  signal vid_INST_0_i_1_n_0 : STD_LOGIC;
  signal vs_INST_0_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \hCounter[1]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \hCounter[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \hCounter[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \hCounter[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \hCounter[7]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \hCounter[9]_i_4\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of hs_INST_0_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of hs_INST_0_i_2 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \vCounter[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \vCounter[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \vCounter[4]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vCounter[7]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \vCounter[8]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \vCounter[9]_i_3\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \vCounter[9]_i_6\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of vid_INST_0 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of vid_INST_0_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of vs_INST_0_i_1 : label is "soft_lutpair2";
begin
  \hCounter_reg[0]_0\ <= \^hcounter_reg[0]_0\;
  \hCounter_reg[1]_0\ <= \^hcounter_reg[1]_0\;
  \hCounter_reg[2]_0\ <= \^hcounter_reg[2]_0\;
  \hCounter_reg[3]_0\ <= \^hcounter_reg[3]_0\;
  \hCounter_reg[4]_0\ <= \^hcounter_reg[4]_0\;
  \hCounter_reg[5]_0\ <= \^hcounter_reg[5]_0\;
  \hCounter_reg[6]_0\ <= \^hcounter_reg[6]_0\;
  \hCounter_reg[7]_0\ <= \^hcounter_reg[7]_0\;
  \hCounter_reg[8]_0\ <= \^hcounter_reg[8]_0\;
  \hCounter_reg[9]_0\ <= \^hcounter_reg[9]_0\;
  \vCounter_reg[0]_0\ <= \^vcounter_reg[0]_0\;
  \vCounter_reg[1]_0\ <= \^vcounter_reg[1]_0\;
  \vCounter_reg[2]_0\ <= \^vcounter_reg[2]_0\;
  \vCounter_reg[3]_0\ <= \^vcounter_reg[3]_0\;
  \vCounter_reg[4]_0\ <= \^vcounter_reg[4]_0\;
  \vCounter_reg[5]_0\ <= \^vcounter_reg[5]_0\;
  \vCounter_reg[6]_0\ <= \^vcounter_reg[6]_0\;
  \vCounter_reg[7]_0\ <= \^vcounter_reg[7]_0\;
  \vCounter_reg[8]_0\ <= \^vcounter_reg[8]_0\;
  \vCounter_reg[9]_0\ <= \^vcounter_reg[9]_0\;
\hCounter[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => en,
      I1 => \^hcounter_reg[0]_0\,
      O => \hCounter[0]_i_1_n_0\
    );
\hCounter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^hcounter_reg[0]_0\,
      I1 => \^hcounter_reg[1]_0\,
      O => data0(1)
    );
\hCounter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^hcounter_reg[1]_0\,
      I1 => \^hcounter_reg[0]_0\,
      I2 => \^hcounter_reg[2]_0\,
      O => \hCounter[2]_i_1_n_0\
    );
\hCounter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^hcounter_reg[2]_0\,
      I1 => \^hcounter_reg[0]_0\,
      I2 => \^hcounter_reg[1]_0\,
      I3 => \^hcounter_reg[3]_0\,
      O => \hCounter[3]_i_1_n_0\
    );
\hCounter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^hcounter_reg[3]_0\,
      I1 => \^hcounter_reg[1]_0\,
      I2 => \^hcounter_reg[0]_0\,
      I3 => \^hcounter_reg[2]_0\,
      I4 => \^hcounter_reg[4]_0\,
      O => \hCounter[4]_i_1_n_0\
    );
\hCounter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^hcounter_reg[4]_0\,
      I1 => \^hcounter_reg[2]_0\,
      I2 => \^hcounter_reg[0]_0\,
      I3 => \^hcounter_reg[1]_0\,
      I4 => \^hcounter_reg[3]_0\,
      I5 => \^hcounter_reg[5]_0\,
      O => \hCounter[5]_i_1_n_0\
    );
\hCounter[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => \^hcounter_reg[6]_0\,
      I1 => \^hcounter_reg[5]_0\,
      I2 => \hCounter[9]_i_4_n_0\,
      O => \hCounter[6]_i_1_n_0\
    );
\hCounter[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA6A"
    )
        port map (
      I0 => \^hcounter_reg[7]_0\,
      I1 => \^hcounter_reg[6]_0\,
      I2 => \^hcounter_reg[5]_0\,
      I3 => \hCounter[9]_i_4_n_0\,
      O => \hCounter[7]_i_1_n_0\
    );
\hCounter[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => \hCounter[9]_i_4_n_0\,
      I1 => \^hcounter_reg[6]_0\,
      I2 => \^hcounter_reg[5]_0\,
      I3 => \^hcounter_reg[7]_0\,
      I4 => \^hcounter_reg[8]_0\,
      O => data0(8)
    );
\hCounter[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000020"
    )
        port map (
      I0 => en,
      I1 => \hCounter[9]_i_3_n_0\,
      I2 => \^hcounter_reg[9]_0\,
      I3 => \^hcounter_reg[7]_0\,
      I4 => \^hcounter_reg[6]_0\,
      I5 => \^hcounter_reg[5]_0\,
      O => \hCounter[9]_i_1_n_0\
    );
\hCounter[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF40000000"
    )
        port map (
      I0 => \hCounter[9]_i_4_n_0\,
      I1 => \^hcounter_reg[8]_0\,
      I2 => \^hcounter_reg[6]_0\,
      I3 => \^hcounter_reg[5]_0\,
      I4 => \^hcounter_reg[7]_0\,
      I5 => \^hcounter_reg[9]_0\,
      O => data0(9)
    );
\hCounter[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \^hcounter_reg[4]_0\,
      I1 => \^hcounter_reg[2]_0\,
      I2 => \^hcounter_reg[0]_0\,
      I3 => \^hcounter_reg[1]_0\,
      I4 => \^hcounter_reg[3]_0\,
      I5 => \^hcounter_reg[8]_0\,
      O => \hCounter[9]_i_3_n_0\
    );
\hCounter[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^hcounter_reg[3]_0\,
      I1 => \^hcounter_reg[1]_0\,
      I2 => \^hcounter_reg[0]_0\,
      I3 => \^hcounter_reg[2]_0\,
      I4 => \^hcounter_reg[4]_0\,
      O => \hCounter[9]_i_4_n_0\
    );
\hCounter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \hCounter[0]_i_1_n_0\,
      Q => \^hcounter_reg[0]_0\,
      R => '0'
    );
\hCounter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => data0(1),
      Q => \^hcounter_reg[1]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
\hCounter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => \hCounter[2]_i_1_n_0\,
      Q => \^hcounter_reg[2]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
\hCounter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => \hCounter[3]_i_1_n_0\,
      Q => \^hcounter_reg[3]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
\hCounter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => \hCounter[4]_i_1_n_0\,
      Q => \^hcounter_reg[4]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
\hCounter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => \hCounter[5]_i_1_n_0\,
      Q => \^hcounter_reg[5]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
\hCounter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => \hCounter[6]_i_1_n_0\,
      Q => \^hcounter_reg[6]_0\,
      R => '0'
    );
\hCounter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => \hCounter[7]_i_1_n_0\,
      Q => \^hcounter_reg[7]_0\,
      R => '0'
    );
\hCounter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => data0(8),
      Q => \^hcounter_reg[8]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
\hCounter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => en,
      D => data0(9),
      Q => \^hcounter_reg[9]_0\,
      R => \hCounter[9]_i_1_n_0\
    );
hs_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF81FFC1FFFFFFFF"
    )
        port map (
      I0 => \^hcounter_reg[4]_0\,
      I1 => \^hcounter_reg[5]_0\,
      I2 => \^hcounter_reg[6]_0\,
      I3 => hs_INST_0_i_1_n_0,
      I4 => hs_INST_0_i_2_n_0,
      I5 => \^hcounter_reg[7]_0\,
      O => hs
    );
hs_INST_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \^hcounter_reg[8]_0\,
      I1 => \^hcounter_reg[9]_0\,
      O => hs_INST_0_i_1_n_0
    );
hs_INST_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^hcounter_reg[2]_0\,
      I1 => \^hcounter_reg[0]_0\,
      I2 => \^hcounter_reg[1]_0\,
      I3 => \^hcounter_reg[3]_0\,
      O => hs_INST_0_i_2_n_0
    );
\vCounter[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF0F000000E0"
    )
        port map (
      I0 => \vCounter[9]_i_5_n_0\,
      I1 => \vCounter[9]_i_4_n_0\,
      I2 => en,
      I3 => \hCounter[9]_i_3_n_0\,
      I4 => \vCounter[9]_i_3_n_0\,
      I5 => \^vcounter_reg[0]_0\,
      O => \vCounter[0]_i_1_n_0\
    );
\vCounter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^vcounter_reg[0]_0\,
      I1 => \^vcounter_reg[1]_0\,
      O => \vCounter[1]_i_1_n_0\
    );
\vCounter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^vcounter_reg[1]_0\,
      I1 => \^vcounter_reg[0]_0\,
      I2 => \^vcounter_reg[2]_0\,
      O => \vCounter[2]_i_1_n_0\
    );
\vCounter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^vcounter_reg[2]_0\,
      I1 => \^vcounter_reg[0]_0\,
      I2 => \^vcounter_reg[1]_0\,
      I3 => \^vcounter_reg[3]_0\,
      O => \vCounter[3]_i_1_n_0\
    );
\vCounter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^vcounter_reg[2]_0\,
      I1 => \^vcounter_reg[3]_0\,
      I2 => \^vcounter_reg[0]_0\,
      I3 => \^vcounter_reg[1]_0\,
      I4 => \^vcounter_reg[4]_0\,
      O => \vCounter[4]_i_1_n_0\
    );
\vCounter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^vcounter_reg[4]_0\,
      I1 => \^vcounter_reg[1]_0\,
      I2 => \^vcounter_reg[0]_0\,
      I3 => \^vcounter_reg[3]_0\,
      I4 => \^vcounter_reg[2]_0\,
      I5 => \^vcounter_reg[5]_0\,
      O => \vCounter[5]_i_1_n_0\
    );
\vCounter[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^vcounter_reg[5]_0\,
      I1 => \vCounter[9]_i_6_n_0\,
      I2 => \^vcounter_reg[6]_0\,
      O => \vCounter[6]_i_1_n_0\
    );
\vCounter[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^vcounter_reg[5]_0\,
      I1 => \^vcounter_reg[6]_0\,
      I2 => \vCounter[9]_i_6_n_0\,
      I3 => \^vcounter_reg[7]_0\,
      O => \vCounter[7]_i_1_n_0\
    );
\vCounter[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^vcounter_reg[6]_0\,
      I1 => \^vcounter_reg[5]_0\,
      I2 => \^vcounter_reg[7]_0\,
      I3 => \vCounter[9]_i_6_n_0\,
      I4 => \^vcounter_reg[8]_0\,
      O => \vCounter[8]_i_1_n_0\
    );
\vCounter[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => \vCounter[9]_i_3_n_0\,
      I1 => \hCounter[9]_i_3_n_0\,
      I2 => en,
      I3 => \^vcounter_reg[0]_0\,
      I4 => \vCounter[9]_i_4_n_0\,
      I5 => \vCounter[9]_i_5_n_0\,
      O => \vCounter[9]_i_1_n_0\
    );
\vCounter[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^vcounter_reg[7]_0\,
      I1 => \^vcounter_reg[5]_0\,
      I2 => \^vcounter_reg[6]_0\,
      I3 => \^vcounter_reg[8]_0\,
      I4 => \vCounter[9]_i_6_n_0\,
      I5 => \^vcounter_reg[9]_0\,
      O => \vCounter[9]_i_2_n_0\
    );
\vCounter[9]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => \^hcounter_reg[9]_0\,
      I1 => \^hcounter_reg[7]_0\,
      I2 => \^hcounter_reg[6]_0\,
      I3 => \^hcounter_reg[5]_0\,
      O => \vCounter[9]_i_3_n_0\
    );
\vCounter[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFBF"
    )
        port map (
      I0 => \^vcounter_reg[1]_0\,
      I1 => \^vcounter_reg[2]_0\,
      I2 => \^vcounter_reg[3]_0\,
      I3 => \^vcounter_reg[5]_0\,
      I4 => \^vcounter_reg[4]_0\,
      O => \vCounter[9]_i_4_n_0\
    );
\vCounter[9]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => \^vcounter_reg[7]_0\,
      I1 => \^vcounter_reg[6]_0\,
      I2 => \^vcounter_reg[9]_0\,
      I3 => \^vcounter_reg[8]_0\,
      O => \vCounter[9]_i_5_n_0\
    );
\vCounter[9]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^vcounter_reg[2]_0\,
      I1 => \^vcounter_reg[3]_0\,
      I2 => \^vcounter_reg[0]_0\,
      I3 => \^vcounter_reg[1]_0\,
      I4 => \^vcounter_reg[4]_0\,
      O => \vCounter[9]_i_6_n_0\
    );
\vCounter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \vCounter[0]_i_1_n_0\,
      Q => \^vcounter_reg[0]_0\,
      R => '0'
    );
\vCounter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[1]_i_1_n_0\,
      Q => \^vcounter_reg[1]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[2]_i_1_n_0\,
      Q => \^vcounter_reg[2]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[3]_i_1_n_0\,
      Q => \^vcounter_reg[3]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[4]_i_1_n_0\,
      Q => \^vcounter_reg[4]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[5]_i_1_n_0\,
      Q => \^vcounter_reg[5]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[6]_i_1_n_0\,
      Q => \^vcounter_reg[6]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[7]_i_1_n_0\,
      Q => \^vcounter_reg[7]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[8]_i_1_n_0\,
      Q => \^vcounter_reg[8]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
\vCounter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \hCounter[9]_i_1_n_0\,
      D => \vCounter[9]_i_2_n_0\,
      Q => \^vcounter_reg[9]_0\,
      R => \vCounter[9]_i_1_n_0\
    );
vid_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01550000"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\,
      I1 => \^hcounter_reg[8]_0\,
      I2 => \^hcounter_reg[7]_0\,
      I3 => \^hcounter_reg[9]_0\,
      I4 => vid_INST_0_i_1_n_0,
      O => vid
    );
vid_INST_0_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^vcounter_reg[7]_0\,
      I1 => \^vcounter_reg[5]_0\,
      I2 => \^vcounter_reg[6]_0\,
      I3 => \^vcounter_reg[8]_0\,
      O => vid_INST_0_i_1_n_0
    );
vs_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFB"
    )
        port map (
      I0 => vs_INST_0_i_1_n_0,
      I1 => \^vcounter_reg[1]_0\,
      I2 => \^vcounter_reg[2]_0\,
      I3 => \^vcounter_reg[9]_0\,
      I4 => \^vcounter_reg[4]_0\,
      I5 => \^vcounter_reg[0]_0\,
      O => vs
    );
vs_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^vcounter_reg[8]_0\,
      I1 => \^vcounter_reg[6]_0\,
      I2 => \^vcounter_reg[5]_0\,
      I3 => \^vcounter_reg[7]_0\,
      I4 => \^vcounter_reg[3]_0\,
      O => vs_INST_0_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_vga_ctrl_0_0 is
  port (
    clk : in STD_LOGIC;
    en : in STD_LOGIC;
    hcount : out STD_LOGIC_VECTOR ( 9 downto 0 );
    vcount : out STD_LOGIC_VECTOR ( 9 downto 0 );
    vid : out STD_LOGIC;
    hs : out STD_LOGIC;
    vs : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of tetris_game_vga_ctrl_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_vga_ctrl_0_0 : entity is "tetris_game_vga_ctrl_0_0,vga_ctrl,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_vga_ctrl_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_vga_ctrl_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of tetris_game_vga_ctrl_0_0 : entity is "vga_ctrl,Vivado 2025.2";
end tetris_game_vga_ctrl_0_0;

architecture STRUCTURE of tetris_game_vga_ctrl_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0";
begin
U0: entity work.tetris_game_vga_ctrl_0_0_vga_ctrl
     port map (
      clk => clk,
      en => en,
      \hCounter_reg[0]_0\ => hcount(0),
      \hCounter_reg[1]_0\ => hcount(1),
      \hCounter_reg[2]_0\ => hcount(2),
      \hCounter_reg[3]_0\ => hcount(3),
      \hCounter_reg[4]_0\ => hcount(4),
      \hCounter_reg[5]_0\ => hcount(5),
      \hCounter_reg[6]_0\ => hcount(6),
      \hCounter_reg[7]_0\ => hcount(7),
      \hCounter_reg[8]_0\ => hcount(8),
      \hCounter_reg[9]_0\ => hcount(9),
      hs => hs,
      \vCounter_reg[0]_0\ => vcount(0),
      \vCounter_reg[1]_0\ => vcount(1),
      \vCounter_reg[2]_0\ => vcount(2),
      \vCounter_reg[3]_0\ => vcount(3),
      \vCounter_reg[4]_0\ => vcount(4),
      \vCounter_reg[5]_0\ => vcount(5),
      \vCounter_reg[6]_0\ => vcount(6),
      \vCounter_reg[7]_0\ => vcount(7),
      \vCounter_reg[8]_0\ => vcount(8),
      \vCounter_reg[9]_0\ => vcount(9),
      vid => vid,
      vs => vs
    );
end STRUCTURE;
