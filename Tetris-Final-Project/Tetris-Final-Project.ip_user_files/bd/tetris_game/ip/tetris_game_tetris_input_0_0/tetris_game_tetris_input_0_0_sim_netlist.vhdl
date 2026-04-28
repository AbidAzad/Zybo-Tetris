-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Mon Apr 27 23:34:12 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_input_0_0/tetris_game_tetris_input_0_0_sim_netlist.vhdl}
-- Design      : tetris_game_tetris_input_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_input_0_0_debounce is
  port (
    dbnc : out STD_LOGIC;
    menu_left0 : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn0Prev : in STD_LOGIC;
    btn0_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce is
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal clear : STD_LOGIC;
  signal menu_left_i_2_n_0 : STD_LOGIC;
  signal menu_left_i_3_n_0 : STD_LOGIC;
  signal menu_left_i_4_n_0 : STD_LOGIC;
  signal menu_left_i_5_n_0 : STD_LOGIC;
  signal menu_left_i_6_n_0 : STD_LOGIC;
  signal menu_left_i_7_n_0 : STD_LOGIC;
  signal menu_left_i_8_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 to 1 );
  signal sel : STD_LOGIC;
  signal \stableCount[0]_i_4_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_9_n_0\ : STD_LOGIC;
  signal stableCount_reg : STD_LOGIC_VECTOR ( 21 downto 0 );
  signal \stableCount_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_1\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_2\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_3\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_4\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_5\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_6\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3_n_7\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \NLW_stableCount_reg[20]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_stableCount_reg[20]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of btn0Prev_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of menu_left_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of menu_left_i_5 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1\ : label is 35;
begin
btn0Prev_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(20),
      I2 => stableCount_reg(19),
      I3 => menu_left_i_2_n_0,
      O => dbnc
    );
\buttonSync_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn0_raw,
      Q => p_0_in(1),
      R => '0'
    );
\buttonSync_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(1),
      Q => \buttonSync_reg_n_0_[1]\,
      R => '0'
    );
menu_left_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00100000"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      I2 => stableCount_reg(21),
      I3 => btn0Prev,
      I4 => menu_left_i_2_n_0,
      O => menu_left0
    );
menu_left_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => menu_left_i_3_n_0,
      I1 => menu_left_i_4_n_0,
      I2 => menu_left_i_5_n_0,
      I3 => menu_left_i_6_n_0,
      I4 => menu_left_i_7_n_0,
      I5 => menu_left_i_8_n_0,
      O => menu_left_i_2_n_0
    );
menu_left_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020000000000000"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(14),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(16),
      I4 => stableCount_reg(7),
      I5 => stableCount_reg(8),
      O => menu_left_i_3_n_0
    );
menu_left_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(10),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(4),
      O => menu_left_i_4_n_0
    );
menu_left_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => menu_left_i_5_n_0
    );
menu_left_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A2A2A002A002A00"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      I2 => stableCount_reg(6),
      I3 => stableCount_reg(5),
      I4 => stableCount_reg(3),
      I5 => stableCount_reg(4),
      O => menu_left_i_6_n_0
    );
menu_left_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001500150015"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(13),
      I2 => stableCount_reg(12),
      I3 => stableCount_reg(11),
      I4 => stableCount_reg(10),
      I5 => stableCount_reg(9),
      O => menu_left_i_7_n_0
    );
menu_left_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AE000000AE00AE00"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(17),
      I4 => stableCount_reg(16),
      I5 => stableCount_reg(15),
      O => menu_left_i_8_n_0
    );
\stableCount[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \buttonSync_reg_n_0_[1]\,
      O => clear
    );
\stableCount[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEFFFFAAAAAAAA"
    )
        port map (
      I0 => \stableCount[0]_i_4_n_0\,
      I1 => \stableCount[0]_i_5_n_0\,
      I2 => stableCount_reg(11),
      I3 => stableCount_reg(12),
      I4 => stableCount_reg(13),
      I5 => \stableCount[0]_i_6_n_0\,
      O => sel
    );
\stableCount[0]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5555557F"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(20),
      I4 => stableCount_reg(19),
      O => \stableCount[0]_i_4_n_0\
    );
\stableCount[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55550004FFFFFFFF"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => \stableCount[0]_i_8_n_0\,
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(6),
      I4 => \stableCount[0]_i_9_n_0\,
      I5 => stableCount_reg(10),
      O => \stableCount[0]_i_5_n_0\
    );
\stableCount[0]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      I3 => stableCount_reg(19),
      I4 => stableCount_reg(20),
      O => \stableCount[0]_i_6_n_0\
    );
\stableCount[0]_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_7_n_0\
    );
\stableCount[0]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => stableCount_reg(0),
      I1 => stableCount_reg(3),
      I2 => stableCount_reg(4),
      I3 => stableCount_reg(2),
      I4 => stableCount_reg(1),
      O => \stableCount[0]_i_8_n_0\
    );
\stableCount[0]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      O => \stableCount[0]_i_9_n_0\
    );
\stableCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[0]_i_3_n_7\,
      Q => stableCount_reg(0),
      R => clear
    );
\stableCount_reg[0]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stableCount_reg[0]_i_3_n_0\,
      CO(2) => \stableCount_reg[0]_i_3_n_1\,
      CO(1) => \stableCount_reg[0]_i_3_n_2\,
      CO(0) => \stableCount_reg[0]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \stableCount_reg[0]_i_3_n_4\,
      O(2) => \stableCount_reg[0]_i_3_n_5\,
      O(1) => \stableCount_reg[0]_i_3_n_6\,
      O(0) => \stableCount_reg[0]_i_3_n_7\,
      S(3 downto 1) => stableCount_reg(3 downto 1),
      S(0) => \stableCount[0]_i_7_n_0\
    );
\stableCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[8]_i_1_n_5\,
      Q => stableCount_reg(10),
      R => clear
    );
\stableCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[8]_i_1_n_4\,
      Q => stableCount_reg(11),
      R => clear
    );
\stableCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[12]_i_1_n_7\,
      Q => stableCount_reg(12),
      R => clear
    );
\stableCount_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[8]_i_1_n_0\,
      CO(3) => \stableCount_reg[12]_i_1_n_0\,
      CO(2) => \stableCount_reg[12]_i_1_n_1\,
      CO(1) => \stableCount_reg[12]_i_1_n_2\,
      CO(0) => \stableCount_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[12]_i_1_n_4\,
      O(2) => \stableCount_reg[12]_i_1_n_5\,
      O(1) => \stableCount_reg[12]_i_1_n_6\,
      O(0) => \stableCount_reg[12]_i_1_n_7\,
      S(3 downto 0) => stableCount_reg(15 downto 12)
    );
\stableCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[12]_i_1_n_6\,
      Q => stableCount_reg(13),
      R => clear
    );
\stableCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[12]_i_1_n_5\,
      Q => stableCount_reg(14),
      R => clear
    );
\stableCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[12]_i_1_n_4\,
      Q => stableCount_reg(15),
      R => clear
    );
\stableCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[16]_i_1_n_7\,
      Q => stableCount_reg(16),
      R => clear
    );
\stableCount_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[12]_i_1_n_0\,
      CO(3) => \stableCount_reg[16]_i_1_n_0\,
      CO(2) => \stableCount_reg[16]_i_1_n_1\,
      CO(1) => \stableCount_reg[16]_i_1_n_2\,
      CO(0) => \stableCount_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[16]_i_1_n_4\,
      O(2) => \stableCount_reg[16]_i_1_n_5\,
      O(1) => \stableCount_reg[16]_i_1_n_6\,
      O(0) => \stableCount_reg[16]_i_1_n_7\,
      S(3 downto 0) => stableCount_reg(19 downto 16)
    );
\stableCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[16]_i_1_n_6\,
      Q => stableCount_reg(17),
      R => clear
    );
\stableCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[16]_i_1_n_5\,
      Q => stableCount_reg(18),
      R => clear
    );
\stableCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[16]_i_1_n_4\,
      Q => stableCount_reg(19),
      R => clear
    );
\stableCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[0]_i_3_n_6\,
      Q => stableCount_reg(1),
      R => clear
    );
\stableCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[20]_i_1_n_7\,
      Q => stableCount_reg(20),
      R => clear
    );
\stableCount_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[16]_i_1_n_0\,
      CO(3 downto 1) => \NLW_stableCount_reg[20]_i_1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \stableCount_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_stableCount_reg[20]_i_1_O_UNCONNECTED\(3 downto 2),
      O(1) => \stableCount_reg[20]_i_1_n_6\,
      O(0) => \stableCount_reg[20]_i_1_n_7\,
      S(3 downto 2) => B"00",
      S(1 downto 0) => stableCount_reg(21 downto 20)
    );
\stableCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[20]_i_1_n_6\,
      Q => stableCount_reg(21),
      R => clear
    );
\stableCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[0]_i_3_n_5\,
      Q => stableCount_reg(2),
      R => clear
    );
\stableCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[0]_i_3_n_4\,
      Q => stableCount_reg(3),
      R => clear
    );
\stableCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[4]_i_1_n_7\,
      Q => stableCount_reg(4),
      R => clear
    );
\stableCount_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[0]_i_3_n_0\,
      CO(3) => \stableCount_reg[4]_i_1_n_0\,
      CO(2) => \stableCount_reg[4]_i_1_n_1\,
      CO(1) => \stableCount_reg[4]_i_1_n_2\,
      CO(0) => \stableCount_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[4]_i_1_n_4\,
      O(2) => \stableCount_reg[4]_i_1_n_5\,
      O(1) => \stableCount_reg[4]_i_1_n_6\,
      O(0) => \stableCount_reg[4]_i_1_n_7\,
      S(3 downto 0) => stableCount_reg(7 downto 4)
    );
\stableCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[4]_i_1_n_6\,
      Q => stableCount_reg(5),
      R => clear
    );
\stableCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[4]_i_1_n_5\,
      Q => stableCount_reg(6),
      R => clear
    );
\stableCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[4]_i_1_n_4\,
      Q => stableCount_reg(7),
      R => clear
    );
\stableCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[8]_i_1_n_7\,
      Q => stableCount_reg(8),
      R => clear
    );
\stableCount_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[4]_i_1_n_0\,
      CO(3) => \stableCount_reg[8]_i_1_n_0\,
      CO(2) => \stableCount_reg[8]_i_1_n_1\,
      CO(1) => \stableCount_reg[8]_i_1_n_2\,
      CO(0) => \stableCount_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[8]_i_1_n_4\,
      O(2) => \stableCount_reg[8]_i_1_n_5\,
      O(1) => \stableCount_reg[8]_i_1_n_6\,
      O(0) => \stableCount_reg[8]_i_1_n_7\,
      S(3 downto 0) => stableCount_reg(11 downto 8)
    );
\stableCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => sel,
      D => \stableCount_reg[8]_i_1_n_6\,
      Q => stableCount_reg(9),
      R => clear
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_input_0_0_debounce_0 is
  port (
    btn1Clean : out STD_LOGIC;
    menu_right0 : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn1Prev : in STD_LOGIC;
    btn1_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce_0 : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce_0;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce_0 is
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal menu_right_i_2_n_0 : STD_LOGIC;
  signal menu_right_i_3_n_0 : STD_LOGIC;
  signal menu_right_i_4_n_0 : STD_LOGIC;
  signal menu_right_i_5_n_0 : STD_LOGIC;
  signal menu_right_i_6_n_0 : STD_LOGIC;
  signal menu_right_i_7_n_0 : STD_LOGIC;
  signal menu_right_i_8_n_0 : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \stableCount[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_2__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_4__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_9__0_n_0\ : STD_LOGIC;
  signal stableCount_reg : STD_LOGIC_VECTOR ( 21 downto 0 );
  signal \stableCount_reg[0]_i_3__0_n_0\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_1\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_2\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_3\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_4\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_5\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_6\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__0_n_7\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_0\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_1\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_2\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_3\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_4\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_5\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_6\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__0_n_7\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_0\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_1\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_2\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_3\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_4\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_5\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_6\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__0_n_7\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__0_n_3\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__0_n_6\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__0_n_7\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_1\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_2\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_3\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_4\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_5\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_6\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__0_n_7\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_1\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_2\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_3\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_4\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_5\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_6\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__0_n_7\ : STD_LOGIC;
  signal \NLW_stableCount_reg[20]_i_1__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_stableCount_reg[20]_i_1__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of btn1Prev_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of menu_right_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of menu_right_i_5 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8__0\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1__0\ : label is 35;
begin
btn1Prev_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(20),
      I2 => stableCount_reg(19),
      I3 => menu_right_i_2_n_0,
      O => btn1Clean
    );
\buttonSync_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn1_raw,
      Q => \p_0_in__0\(1),
      R => '0'
    );
\buttonSync_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \p_0_in__0\(1),
      Q => \buttonSync_reg_n_0_[1]\,
      R => '0'
    );
menu_right_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00100000"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      I2 => stableCount_reg(21),
      I3 => btn1Prev,
      I4 => menu_right_i_2_n_0,
      O => menu_right0
    );
menu_right_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => menu_right_i_3_n_0,
      I1 => menu_right_i_4_n_0,
      I2 => menu_right_i_5_n_0,
      I3 => menu_right_i_6_n_0,
      I4 => menu_right_i_7_n_0,
      I5 => menu_right_i_8_n_0,
      O => menu_right_i_2_n_0
    );
menu_right_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020000000000000"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(14),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(16),
      I4 => stableCount_reg(7),
      I5 => stableCount_reg(8),
      O => menu_right_i_3_n_0
    );
menu_right_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(10),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(4),
      O => menu_right_i_4_n_0
    );
menu_right_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => menu_right_i_5_n_0
    );
menu_right_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A2A2A002A002A00"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      I2 => stableCount_reg(6),
      I3 => stableCount_reg(5),
      I4 => stableCount_reg(3),
      I5 => stableCount_reg(4),
      O => menu_right_i_6_n_0
    );
menu_right_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001500150015"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(13),
      I2 => stableCount_reg(12),
      I3 => stableCount_reg(11),
      I4 => stableCount_reg(10),
      I5 => stableCount_reg(9),
      O => menu_right_i_7_n_0
    );
menu_right_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AE000000AE00AE00"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(17),
      I4 => stableCount_reg(16),
      I5 => stableCount_reg(15),
      O => menu_right_i_8_n_0
    );
\stableCount[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \buttonSync_reg_n_0_[1]\,
      O => \stableCount[0]_i_1__0_n_0\
    );
\stableCount[0]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEFFFFAAAAAAAA"
    )
        port map (
      I0 => \stableCount[0]_i_4__0_n_0\,
      I1 => \stableCount[0]_i_5__0_n_0\,
      I2 => stableCount_reg(11),
      I3 => stableCount_reg(12),
      I4 => stableCount_reg(13),
      I5 => \stableCount[0]_i_6__0_n_0\,
      O => \stableCount[0]_i_2__0_n_0\
    );
\stableCount[0]_i_4__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5555557F"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(20),
      I4 => stableCount_reg(19),
      O => \stableCount[0]_i_4__0_n_0\
    );
\stableCount[0]_i_5__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55550004FFFFFFFF"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => \stableCount[0]_i_8__0_n_0\,
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(6),
      I4 => \stableCount[0]_i_9__0_n_0\,
      I5 => stableCount_reg(10),
      O => \stableCount[0]_i_5__0_n_0\
    );
\stableCount[0]_i_6__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      I3 => stableCount_reg(19),
      I4 => stableCount_reg(20),
      O => \stableCount[0]_i_6__0_n_0\
    );
\stableCount[0]_i_7__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_7__0_n_0\
    );
\stableCount[0]_i_8__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => stableCount_reg(0),
      I1 => stableCount_reg(3),
      I2 => stableCount_reg(4),
      I3 => stableCount_reg(2),
      I4 => stableCount_reg(1),
      O => \stableCount[0]_i_8__0_n_0\
    );
\stableCount[0]_i_9__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      O => \stableCount[0]_i_9__0_n_0\
    );
\stableCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[0]_i_3__0_n_7\,
      Q => stableCount_reg(0),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[0]_i_3__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stableCount_reg[0]_i_3__0_n_0\,
      CO(2) => \stableCount_reg[0]_i_3__0_n_1\,
      CO(1) => \stableCount_reg[0]_i_3__0_n_2\,
      CO(0) => \stableCount_reg[0]_i_3__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \stableCount_reg[0]_i_3__0_n_4\,
      O(2) => \stableCount_reg[0]_i_3__0_n_5\,
      O(1) => \stableCount_reg[0]_i_3__0_n_6\,
      O(0) => \stableCount_reg[0]_i_3__0_n_7\,
      S(3 downto 1) => stableCount_reg(3 downto 1),
      S(0) => \stableCount[0]_i_7__0_n_0\
    );
\stableCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[8]_i_1__0_n_5\,
      Q => stableCount_reg(10),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[8]_i_1__0_n_4\,
      Q => stableCount_reg(11),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[12]_i_1__0_n_7\,
      Q => stableCount_reg(12),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[12]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[8]_i_1__0_n_0\,
      CO(3) => \stableCount_reg[12]_i_1__0_n_0\,
      CO(2) => \stableCount_reg[12]_i_1__0_n_1\,
      CO(1) => \stableCount_reg[12]_i_1__0_n_2\,
      CO(0) => \stableCount_reg[12]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[12]_i_1__0_n_4\,
      O(2) => \stableCount_reg[12]_i_1__0_n_5\,
      O(1) => \stableCount_reg[12]_i_1__0_n_6\,
      O(0) => \stableCount_reg[12]_i_1__0_n_7\,
      S(3 downto 0) => stableCount_reg(15 downto 12)
    );
\stableCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[12]_i_1__0_n_6\,
      Q => stableCount_reg(13),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[12]_i_1__0_n_5\,
      Q => stableCount_reg(14),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[12]_i_1__0_n_4\,
      Q => stableCount_reg(15),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[16]_i_1__0_n_7\,
      Q => stableCount_reg(16),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[16]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[12]_i_1__0_n_0\,
      CO(3) => \stableCount_reg[16]_i_1__0_n_0\,
      CO(2) => \stableCount_reg[16]_i_1__0_n_1\,
      CO(1) => \stableCount_reg[16]_i_1__0_n_2\,
      CO(0) => \stableCount_reg[16]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[16]_i_1__0_n_4\,
      O(2) => \stableCount_reg[16]_i_1__0_n_5\,
      O(1) => \stableCount_reg[16]_i_1__0_n_6\,
      O(0) => \stableCount_reg[16]_i_1__0_n_7\,
      S(3 downto 0) => stableCount_reg(19 downto 16)
    );
\stableCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[16]_i_1__0_n_6\,
      Q => stableCount_reg(17),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[16]_i_1__0_n_5\,
      Q => stableCount_reg(18),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[16]_i_1__0_n_4\,
      Q => stableCount_reg(19),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[0]_i_3__0_n_6\,
      Q => stableCount_reg(1),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[20]_i_1__0_n_7\,
      Q => stableCount_reg(20),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[20]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[16]_i_1__0_n_0\,
      CO(3 downto 1) => \NLW_stableCount_reg[20]_i_1__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \stableCount_reg[20]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_stableCount_reg[20]_i_1__0_O_UNCONNECTED\(3 downto 2),
      O(1) => \stableCount_reg[20]_i_1__0_n_6\,
      O(0) => \stableCount_reg[20]_i_1__0_n_7\,
      S(3 downto 2) => B"00",
      S(1 downto 0) => stableCount_reg(21 downto 20)
    );
\stableCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[20]_i_1__0_n_6\,
      Q => stableCount_reg(21),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[0]_i_3__0_n_5\,
      Q => stableCount_reg(2),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[0]_i_3__0_n_4\,
      Q => stableCount_reg(3),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[4]_i_1__0_n_7\,
      Q => stableCount_reg(4),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[4]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[0]_i_3__0_n_0\,
      CO(3) => \stableCount_reg[4]_i_1__0_n_0\,
      CO(2) => \stableCount_reg[4]_i_1__0_n_1\,
      CO(1) => \stableCount_reg[4]_i_1__0_n_2\,
      CO(0) => \stableCount_reg[4]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[4]_i_1__0_n_4\,
      O(2) => \stableCount_reg[4]_i_1__0_n_5\,
      O(1) => \stableCount_reg[4]_i_1__0_n_6\,
      O(0) => \stableCount_reg[4]_i_1__0_n_7\,
      S(3 downto 0) => stableCount_reg(7 downto 4)
    );
\stableCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[4]_i_1__0_n_6\,
      Q => stableCount_reg(5),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[4]_i_1__0_n_5\,
      Q => stableCount_reg(6),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[4]_i_1__0_n_4\,
      Q => stableCount_reg(7),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[8]_i_1__0_n_7\,
      Q => stableCount_reg(8),
      R => \stableCount[0]_i_1__0_n_0\
    );
\stableCount_reg[8]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[4]_i_1__0_n_0\,
      CO(3) => \stableCount_reg[8]_i_1__0_n_0\,
      CO(2) => \stableCount_reg[8]_i_1__0_n_1\,
      CO(1) => \stableCount_reg[8]_i_1__0_n_2\,
      CO(0) => \stableCount_reg[8]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[8]_i_1__0_n_4\,
      O(2) => \stableCount_reg[8]_i_1__0_n_5\,
      O(1) => \stableCount_reg[8]_i_1__0_n_6\,
      O(0) => \stableCount_reg[8]_i_1__0_n_7\,
      S(3 downto 0) => stableCount_reg(11 downto 8)
    );
\stableCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__0_n_0\,
      D => \stableCount_reg[8]_i_1__0_n_6\,
      Q => stableCount_reg(9),
      R => \stableCount[0]_i_1__0_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_input_0_0_debounce_1 is
  port (
    btn2Clean : out STD_LOGIC;
    menu_select0 : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn2Prev : in STD_LOGIC;
    btn2_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce_1 : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce_1;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce_1 is
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal menu_select_i_2_n_0 : STD_LOGIC;
  signal menu_select_i_3_n_0 : STD_LOGIC;
  signal menu_select_i_4_n_0 : STD_LOGIC;
  signal menu_select_i_5_n_0 : STD_LOGIC;
  signal menu_select_i_6_n_0 : STD_LOGIC;
  signal menu_select_i_7_n_0 : STD_LOGIC;
  signal menu_select_i_8_n_0 : STD_LOGIC;
  signal \p_0_in__1\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \stableCount[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_2__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_4__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_9__1_n_0\ : STD_LOGIC;
  signal stableCount_reg : STD_LOGIC_VECTOR ( 21 downto 0 );
  signal \stableCount_reg[0]_i_3__1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__1_n_7\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_1\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_2\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_3\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_4\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_5\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_6\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__1_n_7\ : STD_LOGIC;
  signal \NLW_stableCount_reg[20]_i_1__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_stableCount_reg[20]_i_1__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of btn2Prev_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of menu_select_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of menu_select_i_5 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8__1\ : label is "soft_lutpair4";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1__1\ : label is 35;
begin
btn2Prev_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0200"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(20),
      I2 => stableCount_reg(19),
      I3 => menu_select_i_2_n_0,
      O => btn2Clean
    );
\buttonSync_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn2_raw,
      Q => \p_0_in__1\(1),
      R => '0'
    );
\buttonSync_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \p_0_in__1\(1),
      Q => \buttonSync_reg_n_0_[1]\,
      R => '0'
    );
menu_select_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00100000"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      I2 => stableCount_reg(21),
      I3 => btn2Prev,
      I4 => menu_select_i_2_n_0,
      O => menu_select0
    );
menu_select_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => menu_select_i_3_n_0,
      I1 => menu_select_i_4_n_0,
      I2 => menu_select_i_5_n_0,
      I3 => menu_select_i_6_n_0,
      I4 => menu_select_i_7_n_0,
      I5 => menu_select_i_8_n_0,
      O => menu_select_i_2_n_0
    );
menu_select_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020000000000000"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(14),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(16),
      I4 => stableCount_reg(7),
      I5 => stableCount_reg(8),
      O => menu_select_i_3_n_0
    );
menu_select_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(10),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(4),
      O => menu_select_i_4_n_0
    );
menu_select_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => menu_select_i_5_n_0
    );
menu_select_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A2A2A002A002A00"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      I2 => stableCount_reg(6),
      I3 => stableCount_reg(5),
      I4 => stableCount_reg(3),
      I5 => stableCount_reg(4),
      O => menu_select_i_6_n_0
    );
menu_select_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001500150015"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(13),
      I2 => stableCount_reg(12),
      I3 => stableCount_reg(11),
      I4 => stableCount_reg(10),
      I5 => stableCount_reg(9),
      O => menu_select_i_7_n_0
    );
menu_select_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AE000000AE00AE00"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(17),
      I4 => stableCount_reg(16),
      I5 => stableCount_reg(15),
      O => menu_select_i_8_n_0
    );
\stableCount[0]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \buttonSync_reg_n_0_[1]\,
      O => \stableCount[0]_i_1__1_n_0\
    );
\stableCount[0]_i_2__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEFFFFAAAAAAAA"
    )
        port map (
      I0 => \stableCount[0]_i_4__1_n_0\,
      I1 => \stableCount[0]_i_5__1_n_0\,
      I2 => stableCount_reg(11),
      I3 => stableCount_reg(12),
      I4 => stableCount_reg(13),
      I5 => \stableCount[0]_i_6__1_n_0\,
      O => \stableCount[0]_i_2__1_n_0\
    );
\stableCount[0]_i_4__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5555557F"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(20),
      I4 => stableCount_reg(19),
      O => \stableCount[0]_i_4__1_n_0\
    );
\stableCount[0]_i_5__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55550004FFFFFFFF"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => \stableCount[0]_i_8__1_n_0\,
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(6),
      I4 => \stableCount[0]_i_9__1_n_0\,
      I5 => stableCount_reg(10),
      O => \stableCount[0]_i_5__1_n_0\
    );
\stableCount[0]_i_6__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      I3 => stableCount_reg(19),
      I4 => stableCount_reg(20),
      O => \stableCount[0]_i_6__1_n_0\
    );
\stableCount[0]_i_7__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_7__1_n_0\
    );
\stableCount[0]_i_8__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => stableCount_reg(0),
      I1 => stableCount_reg(3),
      I2 => stableCount_reg(4),
      I3 => stableCount_reg(2),
      I4 => stableCount_reg(1),
      O => \stableCount[0]_i_8__1_n_0\
    );
\stableCount[0]_i_9__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      O => \stableCount[0]_i_9__1_n_0\
    );
\stableCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[0]_i_3__1_n_7\,
      Q => stableCount_reg(0),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[0]_i_3__1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stableCount_reg[0]_i_3__1_n_0\,
      CO(2) => \stableCount_reg[0]_i_3__1_n_1\,
      CO(1) => \stableCount_reg[0]_i_3__1_n_2\,
      CO(0) => \stableCount_reg[0]_i_3__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \stableCount_reg[0]_i_3__1_n_4\,
      O(2) => \stableCount_reg[0]_i_3__1_n_5\,
      O(1) => \stableCount_reg[0]_i_3__1_n_6\,
      O(0) => \stableCount_reg[0]_i_3__1_n_7\,
      S(3 downto 1) => stableCount_reg(3 downto 1),
      S(0) => \stableCount[0]_i_7__1_n_0\
    );
\stableCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[8]_i_1__1_n_5\,
      Q => stableCount_reg(10),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[8]_i_1__1_n_4\,
      Q => stableCount_reg(11),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[12]_i_1__1_n_7\,
      Q => stableCount_reg(12),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[12]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[8]_i_1__1_n_0\,
      CO(3) => \stableCount_reg[12]_i_1__1_n_0\,
      CO(2) => \stableCount_reg[12]_i_1__1_n_1\,
      CO(1) => \stableCount_reg[12]_i_1__1_n_2\,
      CO(0) => \stableCount_reg[12]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[12]_i_1__1_n_4\,
      O(2) => \stableCount_reg[12]_i_1__1_n_5\,
      O(1) => \stableCount_reg[12]_i_1__1_n_6\,
      O(0) => \stableCount_reg[12]_i_1__1_n_7\,
      S(3 downto 0) => stableCount_reg(15 downto 12)
    );
\stableCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[12]_i_1__1_n_6\,
      Q => stableCount_reg(13),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[12]_i_1__1_n_5\,
      Q => stableCount_reg(14),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[12]_i_1__1_n_4\,
      Q => stableCount_reg(15),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[16]_i_1__1_n_7\,
      Q => stableCount_reg(16),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[16]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[12]_i_1__1_n_0\,
      CO(3) => \stableCount_reg[16]_i_1__1_n_0\,
      CO(2) => \stableCount_reg[16]_i_1__1_n_1\,
      CO(1) => \stableCount_reg[16]_i_1__1_n_2\,
      CO(0) => \stableCount_reg[16]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[16]_i_1__1_n_4\,
      O(2) => \stableCount_reg[16]_i_1__1_n_5\,
      O(1) => \stableCount_reg[16]_i_1__1_n_6\,
      O(0) => \stableCount_reg[16]_i_1__1_n_7\,
      S(3 downto 0) => stableCount_reg(19 downto 16)
    );
\stableCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[16]_i_1__1_n_6\,
      Q => stableCount_reg(17),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[16]_i_1__1_n_5\,
      Q => stableCount_reg(18),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[16]_i_1__1_n_4\,
      Q => stableCount_reg(19),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[0]_i_3__1_n_6\,
      Q => stableCount_reg(1),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[20]_i_1__1_n_7\,
      Q => stableCount_reg(20),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[20]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[16]_i_1__1_n_0\,
      CO(3 downto 1) => \NLW_stableCount_reg[20]_i_1__1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \stableCount_reg[20]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_stableCount_reg[20]_i_1__1_O_UNCONNECTED\(3 downto 2),
      O(1) => \stableCount_reg[20]_i_1__1_n_6\,
      O(0) => \stableCount_reg[20]_i_1__1_n_7\,
      S(3 downto 2) => B"00",
      S(1 downto 0) => stableCount_reg(21 downto 20)
    );
\stableCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[20]_i_1__1_n_6\,
      Q => stableCount_reg(21),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[0]_i_3__1_n_5\,
      Q => stableCount_reg(2),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[0]_i_3__1_n_4\,
      Q => stableCount_reg(3),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[4]_i_1__1_n_7\,
      Q => stableCount_reg(4),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[4]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[0]_i_3__1_n_0\,
      CO(3) => \stableCount_reg[4]_i_1__1_n_0\,
      CO(2) => \stableCount_reg[4]_i_1__1_n_1\,
      CO(1) => \stableCount_reg[4]_i_1__1_n_2\,
      CO(0) => \stableCount_reg[4]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[4]_i_1__1_n_4\,
      O(2) => \stableCount_reg[4]_i_1__1_n_5\,
      O(1) => \stableCount_reg[4]_i_1__1_n_6\,
      O(0) => \stableCount_reg[4]_i_1__1_n_7\,
      S(3 downto 0) => stableCount_reg(7 downto 4)
    );
\stableCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[4]_i_1__1_n_6\,
      Q => stableCount_reg(5),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[4]_i_1__1_n_5\,
      Q => stableCount_reg(6),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[4]_i_1__1_n_4\,
      Q => stableCount_reg(7),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[8]_i_1__1_n_7\,
      Q => stableCount_reg(8),
      R => \stableCount[0]_i_1__1_n_0\
    );
\stableCount_reg[8]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[4]_i_1__1_n_0\,
      CO(3) => \stableCount_reg[8]_i_1__1_n_0\,
      CO(2) => \stableCount_reg[8]_i_1__1_n_1\,
      CO(1) => \stableCount_reg[8]_i_1__1_n_2\,
      CO(0) => \stableCount_reg[8]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[8]_i_1__1_n_4\,
      O(2) => \stableCount_reg[8]_i_1__1_n_5\,
      O(1) => \stableCount_reg[8]_i_1__1_n_6\,
      O(0) => \stableCount_reg[8]_i_1__1_n_7\,
      S(3 downto 0) => stableCount_reg(11 downto 8)
    );
\stableCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__1_n_0\,
      D => \stableCount_reg[8]_i_1__1_n_6\,
      Q => stableCount_reg(9),
      R => \stableCount[0]_i_1__1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_input_0_0_debounce_2 is
  port (
    btn3LongPressSent_reg : out STD_LOGIC;
    btn3LongPressSent_reg_0 : out STD_LOGIC;
    rst_0 : out STD_LOGIC;
    btn3Prev_reg : out STD_LOGIC;
    btn3Clean : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn3LongPressSent_reg_1 : in STD_LOGIC;
    btn3LongPressSent_reg_2 : in STD_LOGIC;
    btn3LongPressSent_reg_3 : in STD_LOGIC;
    rst : in STD_LOGIC;
    btn3Prev : in STD_LOGIC;
    btn3_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce_2 : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce_2;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce_2 is
  signal btn3Prev_i_2_n_0 : STD_LOGIC;
  signal btn3Prev_i_3_n_0 : STD_LOGIC;
  signal btn3Prev_i_4_n_0 : STD_LOGIC;
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal hard_drop_i_2_n_0 : STD_LOGIC;
  signal hard_drop_i_3_n_0 : STD_LOGIC;
  signal hard_drop_i_4_n_0 : STD_LOGIC;
  signal hard_drop_i_5_n_0 : STD_LOGIC;
  signal hard_drop_i_6_n_0 : STD_LOGIC;
  signal hard_drop_i_7_n_0 : STD_LOGIC;
  signal \p_0_in__2\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal pause_toggle_i_2_n_0 : STD_LOGIC;
  signal \stableCount[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_2__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_4__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_9__2_n_0\ : STD_LOGIC;
  signal stableCount_reg : STD_LOGIC_VECTOR ( 21 downto 0 );
  signal \stableCount_reg[0]_i_3__2_n_0\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_1\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_2\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_3\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_4\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_5\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_6\ : STD_LOGIC;
  signal \stableCount_reg[0]_i_3__2_n_7\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_0\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_1\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_2\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_3\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_4\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_5\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_6\ : STD_LOGIC;
  signal \stableCount_reg[12]_i_1__2_n_7\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_0\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_1\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_2\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_3\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_4\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_5\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_6\ : STD_LOGIC;
  signal \stableCount_reg[16]_i_1__2_n_7\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__2_n_3\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__2_n_6\ : STD_LOGIC;
  signal \stableCount_reg[20]_i_1__2_n_7\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_0\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_1\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_2\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_3\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_4\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_5\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_6\ : STD_LOGIC;
  signal \stableCount_reg[4]_i_1__2_n_7\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_0\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_1\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_2\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_3\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_4\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_5\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_6\ : STD_LOGIC;
  signal \stableCount_reg[8]_i_1__2_n_7\ : STD_LOGIC;
  signal \NLW_stableCount_reg[20]_i_1__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_stableCount_reg[20]_i_1__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of hard_drop_i_3 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of hard_drop_i_6 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of pause_toggle_i_2 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \stableCount[0]_i_4__2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \stableCount[0]_i_6__2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8__2\ : label is "soft_lutpair6";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1__2\ : label is 35;
begin
\btn3HoldCount[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFFFFFFFFFF"
    )
        port map (
      I0 => rst,
      I1 => btn3Prev_i_4_n_0,
      I2 => btn3Prev_i_3_n_0,
      I3 => btn3Prev_i_2_n_0,
      I4 => hard_drop_i_3_n_0,
      I5 => stableCount_reg(21),
      O => rst_0
    );
btn3LongPressSent_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AB000000"
    )
        port map (
      I0 => btn3LongPressSent_reg_1,
      I1 => btn3LongPressSent_reg_2,
      I2 => btn3LongPressSent_reg_3,
      I3 => pause_toggle_i_2_n_0,
      I4 => hard_drop_i_2_n_0,
      I5 => rst,
      O => btn3LongPressSent_reg
    );
btn3Prev_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0200000000000000"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(20),
      I2 => stableCount_reg(19),
      I3 => btn3Prev_i_2_n_0,
      I4 => btn3Prev_i_3_n_0,
      I5 => btn3Prev_i_4_n_0,
      O => btn3Clean
    );
btn3Prev_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AE000000AE00AE00"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(17),
      I4 => stableCount_reg(16),
      I5 => stableCount_reg(15),
      O => btn3Prev_i_2_n_0
    );
btn3Prev_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001500150015"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(13),
      I2 => stableCount_reg(12),
      I3 => stableCount_reg(11),
      I4 => stableCount_reg(10),
      I5 => stableCount_reg(9),
      O => btn3Prev_i_3_n_0
    );
btn3Prev_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => hard_drop_i_7_n_0,
      I1 => stableCount_reg(0),
      I2 => stableCount_reg(1),
      I3 => stableCount_reg(2),
      I4 => hard_drop_i_5_n_0,
      I5 => hard_drop_i_4_n_0,
      O => btn3Prev_i_4_n_0
    );
\buttonSync_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn3_raw,
      Q => \p_0_in__2\(1),
      R => '0'
    );
\buttonSync_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \p_0_in__2\(1),
      Q => \buttonSync_reg_n_0_[1]\,
      R => '0'
    );
hard_drop_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002020202020202"
    )
        port map (
      I0 => btn3Prev,
      I1 => btn3LongPressSent_reg_1,
      I2 => rst,
      I3 => hard_drop_i_2_n_0,
      I4 => hard_drop_i_3_n_0,
      I5 => stableCount_reg(21),
      O => btn3Prev_reg
    );
hard_drop_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => hard_drop_i_4_n_0,
      I1 => hard_drop_i_5_n_0,
      I2 => hard_drop_i_6_n_0,
      I3 => hard_drop_i_7_n_0,
      I4 => btn3Prev_i_3_n_0,
      I5 => btn3Prev_i_2_n_0,
      O => hard_drop_i_2_n_0
    );
hard_drop_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      O => hard_drop_i_3_n_0
    );
hard_drop_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020000000000000"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(14),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(16),
      I4 => stableCount_reg(7),
      I5 => stableCount_reg(8),
      O => hard_drop_i_4_n_0
    );
hard_drop_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(10),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(4),
      O => hard_drop_i_5_n_0
    );
hard_drop_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => hard_drop_i_6_n_0
    );
hard_drop_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A2A2A002A002A00"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      I2 => stableCount_reg(6),
      I3 => stableCount_reg(5),
      I4 => stableCount_reg(3),
      I5 => stableCount_reg(4),
      O => hard_drop_i_7_n_0
    );
pause_toggle_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => btn3LongPressSent_reg_1,
      I1 => rst,
      I2 => hard_drop_i_2_n_0,
      I3 => pause_toggle_i_2_n_0,
      I4 => btn3LongPressSent_reg_3,
      I5 => btn3LongPressSent_reg_2,
      O => btn3LongPressSent_reg_0
    );
pause_toggle_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => stableCount_reg(19),
      I1 => stableCount_reg(20),
      I2 => stableCount_reg(21),
      O => pause_toggle_i_2_n_0
    );
\stableCount[0]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \buttonSync_reg_n_0_[1]\,
      O => \stableCount[0]_i_1__2_n_0\
    );
\stableCount[0]_i_2__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEFFFFAAAAAAAA"
    )
        port map (
      I0 => \stableCount[0]_i_4__2_n_0\,
      I1 => \stableCount[0]_i_5__2_n_0\,
      I2 => stableCount_reg(11),
      I3 => stableCount_reg(12),
      I4 => stableCount_reg(13),
      I5 => \stableCount[0]_i_6__2_n_0\,
      O => \stableCount[0]_i_2__2_n_0\
    );
\stableCount[0]_i_4__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5555557F"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => stableCount_reg(18),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(20),
      I4 => stableCount_reg(19),
      O => \stableCount[0]_i_4__2_n_0\
    );
\stableCount[0]_i_5__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55550004FFFFFFFF"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => \stableCount[0]_i_8__2_n_0\,
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(6),
      I4 => \stableCount[0]_i_9__2_n_0\,
      I5 => stableCount_reg(10),
      O => \stableCount[0]_i_5__2_n_0\
    );
\stableCount[0]_i_6__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      I3 => stableCount_reg(19),
      I4 => stableCount_reg(20),
      O => \stableCount[0]_i_6__2_n_0\
    );
\stableCount[0]_i_7__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_7__2_n_0\
    );
\stableCount[0]_i_8__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => stableCount_reg(0),
      I1 => stableCount_reg(3),
      I2 => stableCount_reg(4),
      I3 => stableCount_reg(2),
      I4 => stableCount_reg(1),
      O => \stableCount[0]_i_8__2_n_0\
    );
\stableCount[0]_i_9__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => stableCount_reg(8),
      I1 => stableCount_reg(7),
      O => \stableCount[0]_i_9__2_n_0\
    );
\stableCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[0]_i_3__2_n_7\,
      Q => stableCount_reg(0),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[0]_i_3__2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \stableCount_reg[0]_i_3__2_n_0\,
      CO(2) => \stableCount_reg[0]_i_3__2_n_1\,
      CO(1) => \stableCount_reg[0]_i_3__2_n_2\,
      CO(0) => \stableCount_reg[0]_i_3__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \stableCount_reg[0]_i_3__2_n_4\,
      O(2) => \stableCount_reg[0]_i_3__2_n_5\,
      O(1) => \stableCount_reg[0]_i_3__2_n_6\,
      O(0) => \stableCount_reg[0]_i_3__2_n_7\,
      S(3 downto 1) => stableCount_reg(3 downto 1),
      S(0) => \stableCount[0]_i_7__2_n_0\
    );
\stableCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[8]_i_1__2_n_5\,
      Q => stableCount_reg(10),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[8]_i_1__2_n_4\,
      Q => stableCount_reg(11),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[12]_i_1__2_n_7\,
      Q => stableCount_reg(12),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[12]_i_1__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[8]_i_1__2_n_0\,
      CO(3) => \stableCount_reg[12]_i_1__2_n_0\,
      CO(2) => \stableCount_reg[12]_i_1__2_n_1\,
      CO(1) => \stableCount_reg[12]_i_1__2_n_2\,
      CO(0) => \stableCount_reg[12]_i_1__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[12]_i_1__2_n_4\,
      O(2) => \stableCount_reg[12]_i_1__2_n_5\,
      O(1) => \stableCount_reg[12]_i_1__2_n_6\,
      O(0) => \stableCount_reg[12]_i_1__2_n_7\,
      S(3 downto 0) => stableCount_reg(15 downto 12)
    );
\stableCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[12]_i_1__2_n_6\,
      Q => stableCount_reg(13),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[12]_i_1__2_n_5\,
      Q => stableCount_reg(14),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[12]_i_1__2_n_4\,
      Q => stableCount_reg(15),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[16]_i_1__2_n_7\,
      Q => stableCount_reg(16),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[16]_i_1__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[12]_i_1__2_n_0\,
      CO(3) => \stableCount_reg[16]_i_1__2_n_0\,
      CO(2) => \stableCount_reg[16]_i_1__2_n_1\,
      CO(1) => \stableCount_reg[16]_i_1__2_n_2\,
      CO(0) => \stableCount_reg[16]_i_1__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[16]_i_1__2_n_4\,
      O(2) => \stableCount_reg[16]_i_1__2_n_5\,
      O(1) => \stableCount_reg[16]_i_1__2_n_6\,
      O(0) => \stableCount_reg[16]_i_1__2_n_7\,
      S(3 downto 0) => stableCount_reg(19 downto 16)
    );
\stableCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[16]_i_1__2_n_6\,
      Q => stableCount_reg(17),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[16]_i_1__2_n_5\,
      Q => stableCount_reg(18),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[16]_i_1__2_n_4\,
      Q => stableCount_reg(19),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[0]_i_3__2_n_6\,
      Q => stableCount_reg(1),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[20]_i_1__2_n_7\,
      Q => stableCount_reg(20),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[20]_i_1__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[16]_i_1__2_n_0\,
      CO(3 downto 1) => \NLW_stableCount_reg[20]_i_1__2_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \stableCount_reg[20]_i_1__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_stableCount_reg[20]_i_1__2_O_UNCONNECTED\(3 downto 2),
      O(1) => \stableCount_reg[20]_i_1__2_n_6\,
      O(0) => \stableCount_reg[20]_i_1__2_n_7\,
      S(3 downto 2) => B"00",
      S(1 downto 0) => stableCount_reg(21 downto 20)
    );
\stableCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[20]_i_1__2_n_6\,
      Q => stableCount_reg(21),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[0]_i_3__2_n_5\,
      Q => stableCount_reg(2),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[0]_i_3__2_n_4\,
      Q => stableCount_reg(3),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[4]_i_1__2_n_7\,
      Q => stableCount_reg(4),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[4]_i_1__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[0]_i_3__2_n_0\,
      CO(3) => \stableCount_reg[4]_i_1__2_n_0\,
      CO(2) => \stableCount_reg[4]_i_1__2_n_1\,
      CO(1) => \stableCount_reg[4]_i_1__2_n_2\,
      CO(0) => \stableCount_reg[4]_i_1__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[4]_i_1__2_n_4\,
      O(2) => \stableCount_reg[4]_i_1__2_n_5\,
      O(1) => \stableCount_reg[4]_i_1__2_n_6\,
      O(0) => \stableCount_reg[4]_i_1__2_n_7\,
      S(3 downto 0) => stableCount_reg(7 downto 4)
    );
\stableCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[4]_i_1__2_n_6\,
      Q => stableCount_reg(5),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[4]_i_1__2_n_5\,
      Q => stableCount_reg(6),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[4]_i_1__2_n_4\,
      Q => stableCount_reg(7),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[8]_i_1__2_n_7\,
      Q => stableCount_reg(8),
      R => \stableCount[0]_i_1__2_n_0\
    );
\stableCount_reg[8]_i_1__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stableCount_reg[4]_i_1__2_n_0\,
      CO(3) => \stableCount_reg[8]_i_1__2_n_0\,
      CO(2) => \stableCount_reg[8]_i_1__2_n_1\,
      CO(1) => \stableCount_reg[8]_i_1__2_n_2\,
      CO(0) => \stableCount_reg[8]_i_1__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \stableCount_reg[8]_i_1__2_n_4\,
      O(2) => \stableCount_reg[8]_i_1__2_n_5\,
      O(1) => \stableCount_reg[8]_i_1__2_n_6\,
      O(0) => \stableCount_reg[8]_i_1__2_n_7\,
      S(3 downto 0) => stableCount_reg(11 downto 8)
    );
\stableCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \stableCount[0]_i_2__2_n_0\,
      D => \stableCount_reg[8]_i_1__2_n_6\,
      Q => stableCount_reg(9),
      R => \stableCount[0]_i_1__2_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_input_0_0_tetris_input is
  port (
    rotate_cw : out STD_LOGIC;
    soft_drop : out STD_LOGIC;
    hold_swap : out STD_LOGIC;
    hard_drop : out STD_LOGIC;
    pause_toggle : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn0_raw : in STD_LOGIC;
    rst : in STD_LOGIC;
    btn1_raw : in STD_LOGIC;
    btn2_raw : in STD_LOGIC;
    btn3_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_tetris_input : entity is "tetris_input";
end tetris_game_tetris_input_0_0_tetris_input;

architecture STRUCTURE of tetris_game_tetris_input_0_0_tetris_input is
  signal btn0Prev : STD_LOGIC;
  signal btn1Clean : STD_LOGIC;
  signal btn1Prev : STD_LOGIC;
  signal btn2Clean : STD_LOGIC;
  signal btn2Prev : STD_LOGIC;
  signal btn3Clean : STD_LOGIC;
  signal \btn3HoldCount[0]_i_4_n_0\ : STD_LOGIC;
  signal \btn3HoldCount[0]_i_5_n_0\ : STD_LOGIC;
  signal \btn3HoldCount[0]_i_6_n_0\ : STD_LOGIC;
  signal btn3HoldCount_reg : STD_LOGIC_VECTOR ( 24 downto 4 );
  signal \btn3HoldCount_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_1\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_2\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_3\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_4\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_5\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_6\ : STD_LOGIC;
  signal \btn3HoldCount_reg[0]_i_3_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \btn3HoldCount_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \btn3HoldCount_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \btn3HoldCount_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \btn3HoldCount_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \btn3HoldCount_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \btn3HoldCount_reg_n_0_[0]\ : STD_LOGIC;
  signal \btn3HoldCount_reg_n_0_[1]\ : STD_LOGIC;
  signal \btn3HoldCount_reg_n_0_[2]\ : STD_LOGIC;
  signal \btn3HoldCount_reg_n_0_[3]\ : STD_LOGIC;
  signal btn3LongPressSent_reg_n_0 : STD_LOGIC;
  signal btn3Prev : STD_LOGIC;
  signal dbnc : STD_LOGIC;
  signal menu_left0 : STD_LOGIC;
  signal menu_right0 : STD_LOGIC;
  signal menu_select0 : STD_LOGIC;
  signal pause_toggle0 : STD_LOGIC;
  signal pause_toggle_i_3_n_0 : STD_LOGIC;
  signal pause_toggle_i_4_n_0 : STD_LOGIC;
  signal pause_toggle_i_5_n_0 : STD_LOGIC;
  signal pause_toggle_i_6_n_0 : STD_LOGIC;
  signal pause_toggle_i_7_n_0 : STD_LOGIC;
  signal pause_toggle_i_8_n_0 : STD_LOGIC;
  signal pause_toggle_i_9_n_0 : STD_LOGIC;
  signal \use_debounce_gen.db3_n_0\ : STD_LOGIC;
  signal \use_debounce_gen.db3_n_1\ : STD_LOGIC;
  signal \use_debounce_gen.db3_n_2\ : STD_LOGIC;
  signal \use_debounce_gen.db3_n_3\ : STD_LOGIC;
  signal \NLW_btn3HoldCount_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_btn3HoldCount_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[0]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \btn3HoldCount_reg[8]_i_1\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of pause_toggle_i_6 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of pause_toggle_i_9 : label is "soft_lutpair9";
begin
btn0Prev_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => dbnc,
      Q => btn0Prev,
      R => rst
    );
btn1Prev_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn1Clean,
      Q => btn1Prev,
      R => rst
    );
btn2Prev_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn2Clean,
      Q => btn2Prev,
      R => rst
    );
\btn3HoldCount[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAFFFFFF"
    )
        port map (
      I0 => pause_toggle_i_4_n_0,
      I1 => \btn3HoldCount[0]_i_4_n_0\,
      I2 => \btn3HoldCount[0]_i_5_n_0\,
      I3 => btn3HoldCount_reg(23),
      I4 => btn3HoldCount_reg(24),
      O => pause_toggle0
    );
\btn3HoldCount[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => btn3HoldCount_reg(17),
      I1 => btn3HoldCount_reg(16),
      I2 => btn3HoldCount_reg(21),
      O => \btn3HoldCount[0]_i_4_n_0\
    );
\btn3HoldCount[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAEFFF"
    )
        port map (
      I0 => pause_toggle_i_6_n_0,
      I1 => pause_toggle_i_7_n_0,
      I2 => btn3HoldCount_reg(10),
      I3 => btn3HoldCount_reg(9),
      I4 => btn3HoldCount_reg(13),
      I5 => btn3HoldCount_reg(11),
      O => \btn3HoldCount[0]_i_5_n_0\
    );
\btn3HoldCount[0]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \btn3HoldCount_reg_n_0_[0]\,
      O => \btn3HoldCount[0]_i_6_n_0\
    );
\btn3HoldCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[0]_i_3_n_7\,
      Q => \btn3HoldCount_reg_n_0_[0]\,
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[0]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \btn3HoldCount_reg[0]_i_3_n_0\,
      CO(2) => \btn3HoldCount_reg[0]_i_3_n_1\,
      CO(1) => \btn3HoldCount_reg[0]_i_3_n_2\,
      CO(0) => \btn3HoldCount_reg[0]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \btn3HoldCount_reg[0]_i_3_n_4\,
      O(2) => \btn3HoldCount_reg[0]_i_3_n_5\,
      O(1) => \btn3HoldCount_reg[0]_i_3_n_6\,
      O(0) => \btn3HoldCount_reg[0]_i_3_n_7\,
      S(3) => \btn3HoldCount_reg_n_0_[3]\,
      S(2) => \btn3HoldCount_reg_n_0_[2]\,
      S(1) => \btn3HoldCount_reg_n_0_[1]\,
      S(0) => \btn3HoldCount[0]_i_6_n_0\
    );
\btn3HoldCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[8]_i_1_n_5\,
      Q => btn3HoldCount_reg(10),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[8]_i_1_n_4\,
      Q => btn3HoldCount_reg(11),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[12]_i_1_n_7\,
      Q => btn3HoldCount_reg(12),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \btn3HoldCount_reg[8]_i_1_n_0\,
      CO(3) => \btn3HoldCount_reg[12]_i_1_n_0\,
      CO(2) => \btn3HoldCount_reg[12]_i_1_n_1\,
      CO(1) => \btn3HoldCount_reg[12]_i_1_n_2\,
      CO(0) => \btn3HoldCount_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \btn3HoldCount_reg[12]_i_1_n_4\,
      O(2) => \btn3HoldCount_reg[12]_i_1_n_5\,
      O(1) => \btn3HoldCount_reg[12]_i_1_n_6\,
      O(0) => \btn3HoldCount_reg[12]_i_1_n_7\,
      S(3 downto 0) => btn3HoldCount_reg(15 downto 12)
    );
\btn3HoldCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[12]_i_1_n_6\,
      Q => btn3HoldCount_reg(13),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[12]_i_1_n_5\,
      Q => btn3HoldCount_reg(14),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[12]_i_1_n_4\,
      Q => btn3HoldCount_reg(15),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[16]_i_1_n_7\,
      Q => btn3HoldCount_reg(16),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \btn3HoldCount_reg[12]_i_1_n_0\,
      CO(3) => \btn3HoldCount_reg[16]_i_1_n_0\,
      CO(2) => \btn3HoldCount_reg[16]_i_1_n_1\,
      CO(1) => \btn3HoldCount_reg[16]_i_1_n_2\,
      CO(0) => \btn3HoldCount_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \btn3HoldCount_reg[16]_i_1_n_4\,
      O(2) => \btn3HoldCount_reg[16]_i_1_n_5\,
      O(1) => \btn3HoldCount_reg[16]_i_1_n_6\,
      O(0) => \btn3HoldCount_reg[16]_i_1_n_7\,
      S(3 downto 0) => btn3HoldCount_reg(19 downto 16)
    );
\btn3HoldCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[16]_i_1_n_6\,
      Q => btn3HoldCount_reg(17),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[16]_i_1_n_5\,
      Q => btn3HoldCount_reg(18),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[16]_i_1_n_4\,
      Q => btn3HoldCount_reg(19),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[0]_i_3_n_6\,
      Q => \btn3HoldCount_reg_n_0_[1]\,
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[20]_i_1_n_7\,
      Q => btn3HoldCount_reg(20),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \btn3HoldCount_reg[16]_i_1_n_0\,
      CO(3) => \btn3HoldCount_reg[20]_i_1_n_0\,
      CO(2) => \btn3HoldCount_reg[20]_i_1_n_1\,
      CO(1) => \btn3HoldCount_reg[20]_i_1_n_2\,
      CO(0) => \btn3HoldCount_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \btn3HoldCount_reg[20]_i_1_n_4\,
      O(2) => \btn3HoldCount_reg[20]_i_1_n_5\,
      O(1) => \btn3HoldCount_reg[20]_i_1_n_6\,
      O(0) => \btn3HoldCount_reg[20]_i_1_n_7\,
      S(3 downto 0) => btn3HoldCount_reg(23 downto 20)
    );
\btn3HoldCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[20]_i_1_n_6\,
      Q => btn3HoldCount_reg(21),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[20]_i_1_n_5\,
      Q => btn3HoldCount_reg(22),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[20]_i_1_n_4\,
      Q => btn3HoldCount_reg(23),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[24]_i_1_n_7\,
      Q => btn3HoldCount_reg(24),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \btn3HoldCount_reg[20]_i_1_n_0\,
      CO(3 downto 0) => \NLW_btn3HoldCount_reg[24]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_btn3HoldCount_reg[24]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \btn3HoldCount_reg[24]_i_1_n_7\,
      S(3 downto 1) => B"000",
      S(0) => btn3HoldCount_reg(24)
    );
\btn3HoldCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[0]_i_3_n_5\,
      Q => \btn3HoldCount_reg_n_0_[2]\,
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[0]_i_3_n_4\,
      Q => \btn3HoldCount_reg_n_0_[3]\,
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[4]_i_1_n_7\,
      Q => btn3HoldCount_reg(4),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \btn3HoldCount_reg[0]_i_3_n_0\,
      CO(3) => \btn3HoldCount_reg[4]_i_1_n_0\,
      CO(2) => \btn3HoldCount_reg[4]_i_1_n_1\,
      CO(1) => \btn3HoldCount_reg[4]_i_1_n_2\,
      CO(0) => \btn3HoldCount_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \btn3HoldCount_reg[4]_i_1_n_4\,
      O(2) => \btn3HoldCount_reg[4]_i_1_n_5\,
      O(1) => \btn3HoldCount_reg[4]_i_1_n_6\,
      O(0) => \btn3HoldCount_reg[4]_i_1_n_7\,
      S(3 downto 0) => btn3HoldCount_reg(7 downto 4)
    );
\btn3HoldCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[4]_i_1_n_6\,
      Q => btn3HoldCount_reg(5),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[4]_i_1_n_5\,
      Q => btn3HoldCount_reg(6),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[4]_i_1_n_4\,
      Q => btn3HoldCount_reg(7),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[8]_i_1_n_7\,
      Q => btn3HoldCount_reg(8),
      R => \use_debounce_gen.db3_n_2\
    );
\btn3HoldCount_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \btn3HoldCount_reg[4]_i_1_n_0\,
      CO(3) => \btn3HoldCount_reg[8]_i_1_n_0\,
      CO(2) => \btn3HoldCount_reg[8]_i_1_n_1\,
      CO(1) => \btn3HoldCount_reg[8]_i_1_n_2\,
      CO(0) => \btn3HoldCount_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \btn3HoldCount_reg[8]_i_1_n_4\,
      O(2) => \btn3HoldCount_reg[8]_i_1_n_5\,
      O(1) => \btn3HoldCount_reg[8]_i_1_n_6\,
      O(0) => \btn3HoldCount_reg[8]_i_1_n_7\,
      S(3 downto 0) => btn3HoldCount_reg(11 downto 8)
    );
\btn3HoldCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pause_toggle0,
      D => \btn3HoldCount_reg[8]_i_1_n_6\,
      Q => btn3HoldCount_reg(9),
      R => \use_debounce_gen.db3_n_2\
    );
btn3LongPressSent_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \use_debounce_gen.db3_n_0\,
      Q => btn3LongPressSent_reg_n_0,
      R => '0'
    );
btn3Prev_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => btn3Clean,
      Q => btn3Prev,
      R => rst
    );
hard_drop_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \use_debounce_gen.db3_n_3\,
      Q => hard_drop,
      R => '0'
    );
menu_left_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => menu_left0,
      Q => rotate_cw,
      R => rst
    );
menu_right_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => menu_right0,
      Q => soft_drop,
      R => rst
    );
menu_select_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => menu_select0,
      Q => hold_swap,
      R => rst
    );
pause_toggle_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEEEEEAAAAAAAA"
    )
        port map (
      I0 => pause_toggle_i_5_n_0,
      I1 => pause_toggle_i_6_n_0,
      I2 => pause_toggle_i_7_n_0,
      I3 => pause_toggle_i_8_n_0,
      I4 => pause_toggle_i_9_n_0,
      I5 => \btn3HoldCount[0]_i_4_n_0\,
      O => pause_toggle_i_3_n_0
    );
pause_toggle_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F7F0FFF"
    )
        port map (
      I0 => btn3HoldCount_reg(19),
      I1 => btn3HoldCount_reg(18),
      I2 => btn3HoldCount_reg(22),
      I3 => btn3HoldCount_reg(21),
      I4 => btn3HoldCount_reg(20),
      O => pause_toggle_i_4_n_0
    );
pause_toggle_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => btn3HoldCount_reg(23),
      I1 => btn3HoldCount_reg(24),
      O => pause_toggle_i_5_n_0
    );
pause_toggle_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"777F"
    )
        port map (
      I0 => btn3HoldCount_reg(15),
      I1 => btn3HoldCount_reg(14),
      I2 => btn3HoldCount_reg(12),
      I3 => btn3HoldCount_reg(13),
      O => pause_toggle_i_6_n_0
    );
pause_toggle_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01010111"
    )
        port map (
      I0 => btn3HoldCount_reg(8),
      I1 => btn3HoldCount_reg(7),
      I2 => btn3HoldCount_reg(6),
      I3 => btn3HoldCount_reg(5),
      I4 => btn3HoldCount_reg(4),
      O => pause_toggle_i_7_n_0
    );
pause_toggle_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => btn3HoldCount_reg(9),
      I1 => btn3HoldCount_reg(10),
      O => pause_toggle_i_8_n_0
    );
pause_toggle_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => btn3HoldCount_reg(13),
      I1 => btn3HoldCount_reg(11),
      O => pause_toggle_i_9_n_0
    );
pause_toggle_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \use_debounce_gen.db3_n_1\,
      Q => pause_toggle,
      R => '0'
    );
\use_debounce_gen.db0\: entity work.tetris_game_tetris_input_0_0_debounce
     port map (
      btn0Prev => btn0Prev,
      btn0_raw => btn0_raw,
      clk => clk,
      dbnc => dbnc,
      menu_left0 => menu_left0
    );
\use_debounce_gen.db1\: entity work.tetris_game_tetris_input_0_0_debounce_0
     port map (
      btn1Clean => btn1Clean,
      btn1Prev => btn1Prev,
      btn1_raw => btn1_raw,
      clk => clk,
      menu_right0 => menu_right0
    );
\use_debounce_gen.db2\: entity work.tetris_game_tetris_input_0_0_debounce_1
     port map (
      btn2Clean => btn2Clean,
      btn2Prev => btn2Prev,
      btn2_raw => btn2_raw,
      clk => clk,
      menu_select0 => menu_select0
    );
\use_debounce_gen.db3\: entity work.tetris_game_tetris_input_0_0_debounce_2
     port map (
      btn3Clean => btn3Clean,
      btn3LongPressSent_reg => \use_debounce_gen.db3_n_0\,
      btn3LongPressSent_reg_0 => \use_debounce_gen.db3_n_1\,
      btn3LongPressSent_reg_1 => btn3LongPressSent_reg_n_0,
      btn3LongPressSent_reg_2 => pause_toggle_i_4_n_0,
      btn3LongPressSent_reg_3 => pause_toggle_i_3_n_0,
      btn3Prev => btn3Prev,
      btn3Prev_reg => \use_debounce_gen.db3_n_3\,
      btn3_raw => btn3_raw,
      clk => clk,
      rst => rst,
      rst_0 => \use_debounce_gen.db3_n_2\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_input_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    btn0_raw : in STD_LOGIC;
    btn1_raw : in STD_LOGIC;
    btn2_raw : in STD_LOGIC;
    btn3_raw : in STD_LOGIC;
    menu_left : out STD_LOGIC;
    menu_right : out STD_LOGIC;
    menu_select : out STD_LOGIC;
    rotate_cw : out STD_LOGIC;
    soft_drop : out STD_LOGIC;
    hard_drop : out STD_LOGIC;
    hold_swap : out STD_LOGIC;
    pause_toggle : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of tetris_game_tetris_input_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_input_0_0 : entity is "tetris_game_tetris_input_0_0,tetris_input,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_input_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_input_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of tetris_game_tetris_input_0_0 : entity is "tetris_input,Vivado 2025.2";
end tetris_game_tetris_input_0_0;

architecture STRUCTURE of tetris_game_tetris_input_0_0 is
  signal \^hold_swap\ : STD_LOGIC;
  signal \^rotate_cw\ : STD_LOGIC;
  signal \^soft_drop\ : STD_LOGIC;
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
  hold_swap <= \^hold_swap\;
  menu_left <= \^rotate_cw\;
  menu_right <= \^soft_drop\;
  menu_select <= \^hold_swap\;
  rotate_cw <= \^rotate_cw\;
  soft_drop <= \^soft_drop\;
U0: entity work.tetris_game_tetris_input_0_0_tetris_input
     port map (
      btn0_raw => btn0_raw,
      btn1_raw => btn1_raw,
      btn2_raw => btn2_raw,
      btn3_raw => btn3_raw,
      clk => clk,
      hard_drop => hard_drop,
      hold_swap => \^hold_swap\,
      pause_toggle => pause_toggle,
      rotate_cw => \^rotate_cw\,
      rst => rst,
      soft_drop => \^soft_drop\
    );
end STRUCTURE;
