-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Fri May  1 19:53:05 2026
-- Host        : Nexus running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/abill/Desktop/Code
--               Projects/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_input_0_0/tetris_game_tetris_input_0_0_sim_netlist.vhdl}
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
    hard_drop0 : out STD_LOGIC;
    dbnc : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn0Prev : in STD_LOGIC;
    btn0_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce is
  signal btn0Prev_i_2_n_0 : STD_LOGIC;
  signal btn0Prev_i_3_n_0 : STD_LOGIC;
  signal btn0Prev_i_4_n_0 : STD_LOGIC;
  signal btn0Prev_i_5_n_0 : STD_LOGIC;
  signal btn0Prev_i_6_n_0 : STD_LOGIC;
  signal btn0Prev_i_7_n_0 : STD_LOGIC;
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal \^dbnc\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \stableCount[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_2__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_4__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7__2_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8__2_n_0\ : STD_LOGIC;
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
  attribute SOFT_HLUTNM of btn0Prev_i_6 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8__2\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1__2\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1__2\ : label is 35;
begin
  dbnc <= \^dbnc\;
btn0Prev_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => btn0Prev_i_2_n_0,
      I1 => btn0Prev_i_3_n_0,
      I2 => btn0Prev_i_4_n_0,
      I3 => btn0Prev_i_5_n_0,
      I4 => btn0Prev_i_6_n_0,
      I5 => btn0Prev_i_7_n_0,
      O => \^dbnc\
    );
btn0Prev_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => btn0Prev_i_2_n_0
    );
btn0Prev_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => stableCount_reg(7),
      I1 => stableCount_reg(8),
      I2 => stableCount_reg(3),
      I3 => stableCount_reg(4),
      O => btn0Prev_i_3_n_0
    );
btn0Prev_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      O => btn0Prev_i_4_n_0
    );
btn0Prev_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => stableCount_reg(10),
      I1 => stableCount_reg(9),
      I2 => stableCount_reg(21),
      I3 => stableCount_reg(13),
      O => btn0Prev_i_5_n_0
    );
btn0Prev_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(12),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(20),
      O => btn0Prev_i_6_n_0
    );
btn0Prev_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => stableCount_reg(5),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      O => btn0Prev_i_7_n_0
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
hard_drop_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^dbnc\,
      I1 => btn0Prev,
      O => hard_drop0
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
      INIT => X"5DDDDDDD5DDD5DDD"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => \stableCount[0]_i_4__2_n_0\,
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      I4 => \stableCount[0]_i_5__2_n_0\,
      I5 => btn0Prev_i_4_n_0,
      O => \stableCount[0]_i_2__2_n_0\
    );
\stableCount[0]_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      O => \stableCount[0]_i_4__2_n_0\
    );
\stableCount[0]_i_5__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80808088AAAAAAAA"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(10),
      I2 => \stableCount[0]_i_7__2_n_0\,
      I3 => btn0Prev_i_3_n_0,
      I4 => btn0Prev_i_2_n_0,
      I5 => \stableCount[0]_i_8__2_n_0\,
      O => \stableCount[0]_i_5__2_n_0\
    );
\stableCount[0]_i_6__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_6__2_n_0\
    );
\stableCount[0]_i_7__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEAAAAAA"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(8),
      I4 => stableCount_reg(7),
      O => \stableCount[0]_i_7__2_n_0\
    );
\stableCount[0]_i_8__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(12),
      I1 => stableCount_reg(11),
      O => \stableCount[0]_i_8__2_n_0\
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
      S(0) => \stableCount[0]_i_6__2_n_0\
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
entity tetris_game_tetris_input_0_0_debounce_0 is
  port (
    menu_left0 : out STD_LOGIC;
    btn1Clean : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn1Prev : in STD_LOGIC;
    btn1_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce_0 : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce_0;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce_0 is
  signal \^btn1clean\ : STD_LOGIC;
  signal btn1Prev_i_2_n_0 : STD_LOGIC;
  signal btn1Prev_i_3_n_0 : STD_LOGIC;
  signal btn1Prev_i_4_n_0 : STD_LOGIC;
  signal btn1Prev_i_5_n_0 : STD_LOGIC;
  signal btn1Prev_i_6_n_0 : STD_LOGIC;
  signal btn1Prev_i_7_n_0 : STD_LOGIC;
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal clear : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal sel : STD_LOGIC;
  signal \stableCount[0]_i_4_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8_n_0\ : STD_LOGIC;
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
  attribute SOFT_HLUTNM of btn1Prev_i_6 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8\ : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1\ : label is 35;
begin
  btn1Clean <= \^btn1clean\;
btn1Prev_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => btn1Prev_i_2_n_0,
      I1 => btn1Prev_i_3_n_0,
      I2 => btn1Prev_i_4_n_0,
      I3 => btn1Prev_i_5_n_0,
      I4 => btn1Prev_i_6_n_0,
      I5 => btn1Prev_i_7_n_0,
      O => \^btn1clean\
    );
btn1Prev_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => btn1Prev_i_2_n_0
    );
btn1Prev_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => stableCount_reg(7),
      I1 => stableCount_reg(8),
      I2 => stableCount_reg(3),
      I3 => stableCount_reg(4),
      O => btn1Prev_i_3_n_0
    );
btn1Prev_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      O => btn1Prev_i_4_n_0
    );
btn1Prev_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => stableCount_reg(10),
      I1 => stableCount_reg(9),
      I2 => stableCount_reg(21),
      I3 => stableCount_reg(13),
      O => btn1Prev_i_5_n_0
    );
btn1Prev_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(12),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(20),
      O => btn1Prev_i_6_n_0
    );
btn1Prev_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => stableCount_reg(5),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      O => btn1Prev_i_7_n_0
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
menu_left_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^btn1clean\,
      I1 => btn1Prev,
      O => menu_left0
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
      INIT => X"5DDDDDDD5DDD5DDD"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => \stableCount[0]_i_4_n_0\,
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      I4 => \stableCount[0]_i_5_n_0\,
      I5 => btn1Prev_i_4_n_0,
      O => sel
    );
\stableCount[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      O => \stableCount[0]_i_4_n_0\
    );
\stableCount[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80808088AAAAAAAA"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(10),
      I2 => \stableCount[0]_i_7_n_0\,
      I3 => btn1Prev_i_3_n_0,
      I4 => btn1Prev_i_2_n_0,
      I5 => \stableCount[0]_i_8_n_0\,
      O => \stableCount[0]_i_5_n_0\
    );
\stableCount[0]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_6_n_0\
    );
\stableCount[0]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEAAAAAA"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(8),
      I4 => stableCount_reg(7),
      O => \stableCount[0]_i_7_n_0\
    );
\stableCount[0]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(12),
      I1 => stableCount_reg(11),
      O => \stableCount[0]_i_8_n_0\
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
      S(0) => \stableCount[0]_i_6_n_0\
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
entity tetris_game_tetris_input_0_0_debounce_1 is
  port (
    menu_right0 : out STD_LOGIC;
    btn2Clean : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn2Prev : in STD_LOGIC;
    btn2_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce_1 : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce_1;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce_1 is
  signal \^btn2clean\ : STD_LOGIC;
  signal btn2Prev_i_2_n_0 : STD_LOGIC;
  signal btn2Prev_i_3_n_0 : STD_LOGIC;
  signal btn2Prev_i_4_n_0 : STD_LOGIC;
  signal btn2Prev_i_5_n_0 : STD_LOGIC;
  signal btn2Prev_i_6_n_0 : STD_LOGIC;
  signal btn2Prev_i_7_n_0 : STD_LOGIC;
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal \p_0_in__1\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \stableCount[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_2__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_4__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7__0_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8__0_n_0\ : STD_LOGIC;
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
  attribute SOFT_HLUTNM of btn2Prev_i_6 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8__0\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1__0\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1__0\ : label is 35;
begin
  btn2Clean <= \^btn2clean\;
btn2Prev_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => btn2Prev_i_2_n_0,
      I1 => btn2Prev_i_3_n_0,
      I2 => btn2Prev_i_4_n_0,
      I3 => btn2Prev_i_5_n_0,
      I4 => btn2Prev_i_6_n_0,
      I5 => btn2Prev_i_7_n_0,
      O => \^btn2clean\
    );
btn2Prev_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => btn2Prev_i_2_n_0
    );
btn2Prev_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => stableCount_reg(7),
      I1 => stableCount_reg(8),
      I2 => stableCount_reg(3),
      I3 => stableCount_reg(4),
      O => btn2Prev_i_3_n_0
    );
btn2Prev_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      O => btn2Prev_i_4_n_0
    );
btn2Prev_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => stableCount_reg(10),
      I1 => stableCount_reg(9),
      I2 => stableCount_reg(21),
      I3 => stableCount_reg(13),
      O => btn2Prev_i_5_n_0
    );
btn2Prev_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(12),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(20),
      O => btn2Prev_i_6_n_0
    );
btn2Prev_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => stableCount_reg(5),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      O => btn2Prev_i_7_n_0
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
menu_right_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^btn2clean\,
      I1 => btn2Prev,
      O => menu_right0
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
      INIT => X"5DDDDDDD5DDD5DDD"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => \stableCount[0]_i_4__0_n_0\,
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      I4 => \stableCount[0]_i_5__0_n_0\,
      I5 => btn2Prev_i_4_n_0,
      O => \stableCount[0]_i_2__0_n_0\
    );
\stableCount[0]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      O => \stableCount[0]_i_4__0_n_0\
    );
\stableCount[0]_i_5__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80808088AAAAAAAA"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(10),
      I2 => \stableCount[0]_i_7__0_n_0\,
      I3 => btn2Prev_i_3_n_0,
      I4 => btn2Prev_i_2_n_0,
      I5 => \stableCount[0]_i_8__0_n_0\,
      O => \stableCount[0]_i_5__0_n_0\
    );
\stableCount[0]_i_6__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_6__0_n_0\
    );
\stableCount[0]_i_7__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEAAAAAA"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(8),
      I4 => stableCount_reg(7),
      O => \stableCount[0]_i_7__0_n_0\
    );
\stableCount[0]_i_8__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(12),
      I1 => stableCount_reg(11),
      O => \stableCount[0]_i_8__0_n_0\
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
      S(0) => \stableCount[0]_i_6__0_n_0\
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
entity tetris_game_tetris_input_0_0_debounce_2 is
  port (
    menu_select0 : out STD_LOGIC;
    btn3Clean : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn3Prev : in STD_LOGIC;
    btn3_raw : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_input_0_0_debounce_2 : entity is "debounce";
end tetris_game_tetris_input_0_0_debounce_2;

architecture STRUCTURE of tetris_game_tetris_input_0_0_debounce_2 is
  signal \^btn3clean\ : STD_LOGIC;
  signal btn3Prev_i_2_n_0 : STD_LOGIC;
  signal btn3Prev_i_3_n_0 : STD_LOGIC;
  signal btn3Prev_i_4_n_0 : STD_LOGIC;
  signal btn3Prev_i_5_n_0 : STD_LOGIC;
  signal btn3Prev_i_6_n_0 : STD_LOGIC;
  signal btn3Prev_i_7_n_0 : STD_LOGIC;
  signal \buttonSync_reg_n_0_[1]\ : STD_LOGIC;
  signal \p_0_in__2\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \stableCount[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_2__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_4__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_5__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_6__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_7__1_n_0\ : STD_LOGIC;
  signal \stableCount[0]_i_8__1_n_0\ : STD_LOGIC;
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
  attribute SOFT_HLUTNM of btn3Prev_i_6 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \stableCount[0]_i_8__1\ : label is "soft_lutpair3";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \stableCount_reg[0]_i_3__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[12]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[16]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[20]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[4]_i_1__1\ : label is 35;
  attribute ADDER_THRESHOLD of \stableCount_reg[8]_i_1__1\ : label is 35;
begin
  btn3Clean <= \^btn3clean\;
btn3Prev_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => btn3Prev_i_2_n_0,
      I1 => btn3Prev_i_3_n_0,
      I2 => btn3Prev_i_4_n_0,
      I3 => btn3Prev_i_5_n_0,
      I4 => btn3Prev_i_6_n_0,
      I5 => btn3Prev_i_7_n_0,
      O => \^btn3clean\
    );
btn3Prev_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => stableCount_reg(2),
      I1 => stableCount_reg(1),
      I2 => stableCount_reg(0),
      O => btn3Prev_i_2_n_0
    );
btn3Prev_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => stableCount_reg(7),
      I1 => stableCount_reg(8),
      I2 => stableCount_reg(3),
      I3 => stableCount_reg(4),
      O => btn3Prev_i_3_n_0
    );
btn3Prev_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => stableCount_reg(14),
      I1 => stableCount_reg(15),
      I2 => stableCount_reg(16),
      O => btn3Prev_i_4_n_0
    );
btn3Prev_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => stableCount_reg(10),
      I1 => stableCount_reg(9),
      I2 => stableCount_reg(21),
      I3 => stableCount_reg(13),
      O => btn3Prev_i_5_n_0
    );
btn3Prev_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => stableCount_reg(11),
      I1 => stableCount_reg(12),
      I2 => stableCount_reg(19),
      I3 => stableCount_reg(20),
      O => btn3Prev_i_6_n_0
    );
btn3Prev_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => stableCount_reg(5),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      O => btn3Prev_i_7_n_0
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
menu_select_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^btn3clean\,
      I1 => btn3Prev,
      O => menu_select0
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
      INIT => X"5DDDDDDD5DDD5DDD"
    )
        port map (
      I0 => stableCount_reg(21),
      I1 => \stableCount[0]_i_4__1_n_0\,
      I2 => stableCount_reg(17),
      I3 => stableCount_reg(18),
      I4 => \stableCount[0]_i_5__1_n_0\,
      I5 => btn3Prev_i_4_n_0,
      O => \stableCount[0]_i_2__1_n_0\
    );
\stableCount[0]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(20),
      I1 => stableCount_reg(19),
      O => \stableCount[0]_i_4__1_n_0\
    );
\stableCount[0]_i_5__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80808088AAAAAAAA"
    )
        port map (
      I0 => stableCount_reg(13),
      I1 => stableCount_reg(10),
      I2 => \stableCount[0]_i_7__1_n_0\,
      I3 => btn3Prev_i_3_n_0,
      I4 => btn3Prev_i_2_n_0,
      I5 => \stableCount[0]_i_8__1_n_0\,
      O => \stableCount[0]_i_5__1_n_0\
    );
\stableCount[0]_i_6__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(0),
      O => \stableCount[0]_i_6__1_n_0\
    );
\stableCount[0]_i_7__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEAAAAAA"
    )
        port map (
      I0 => stableCount_reg(9),
      I1 => stableCount_reg(6),
      I2 => stableCount_reg(5),
      I3 => stableCount_reg(8),
      I4 => stableCount_reg(7),
      O => \stableCount[0]_i_7__1_n_0\
    );
\stableCount[0]_i_8__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stableCount_reg(12),
      I1 => stableCount_reg(11),
      O => \stableCount[0]_i_8__1_n_0\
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
      S(0) => \stableCount[0]_i_6__1_n_0\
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
entity tetris_game_tetris_input_0_0_tetris_input is
  port (
    hold_swap : out STD_LOGIC;
    rotate_cw : out STD_LOGIC;
    pause_toggle : out STD_LOGIC;
    hard_drop : out STD_LOGIC;
    clk : in STD_LOGIC;
    btn1_raw : in STD_LOGIC;
    rst : in STD_LOGIC;
    btn2_raw : in STD_LOGIC;
    btn3_raw : in STD_LOGIC;
    btn0_raw : in STD_LOGIC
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
  signal btn3Prev : STD_LOGIC;
  signal dbnc : STD_LOGIC;
  signal hard_drop0 : STD_LOGIC;
  signal menu_left0 : STD_LOGIC;
  signal menu_right0 : STD_LOGIC;
  signal menu_select0 : STD_LOGIC;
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
      D => hard_drop0,
      Q => hard_drop,
      R => rst
    );
menu_left_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => menu_left0,
      Q => hold_swap,
      R => rst
    );
menu_right_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => menu_right0,
      Q => rotate_cw,
      R => rst
    );
menu_select_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => menu_select0,
      Q => pause_toggle,
      R => rst
    );
\use_debounce_gen.db0\: entity work.tetris_game_tetris_input_0_0_debounce
     port map (
      btn0Prev => btn0Prev,
      btn0_raw => btn0_raw,
      clk => clk,
      dbnc => dbnc,
      hard_drop0 => hard_drop0
    );
\use_debounce_gen.db1\: entity work.tetris_game_tetris_input_0_0_debounce_0
     port map (
      btn1Clean => btn1Clean,
      btn1Prev => btn1Prev,
      btn1_raw => btn1_raw,
      clk => clk,
      menu_left0 => menu_left0
    );
\use_debounce_gen.db2\: entity work.tetris_game_tetris_input_0_0_debounce_1
     port map (
      btn2Clean => btn2Clean,
      btn2Prev => btn2Prev,
      btn2_raw => btn2_raw,
      clk => clk,
      menu_right0 => menu_right0
    );
\use_debounce_gen.db3\: entity work.tetris_game_tetris_input_0_0_debounce_2
     port map (
      btn3Clean => btn3Clean,
      btn3Prev => btn3Prev,
      btn3_raw => btn3_raw,
      clk => clk,
      menu_select0 => menu_select0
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
  signal \<const0>\ : STD_LOGIC;
  signal \^hold_swap\ : STD_LOGIC;
  signal \^pause_toggle\ : STD_LOGIC;
  signal \^rotate_cw\ : STD_LOGIC;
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
  menu_left <= \^hold_swap\;
  menu_right <= \^rotate_cw\;
  menu_select <= \^pause_toggle\;
  pause_toggle <= \^pause_toggle\;
  rotate_cw <= \^rotate_cw\;
  soft_drop <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.tetris_game_tetris_input_0_0_tetris_input
     port map (
      btn0_raw => btn0_raw,
      btn1_raw => btn1_raw,
      btn2_raw => btn2_raw,
      btn3_raw => btn3_raw,
      clk => clk,
      hard_drop => hard_drop,
      hold_swap => \^hold_swap\,
      pause_toggle => \^pause_toggle\,
      rotate_cw => \^rotate_cw\,
      rst => rst
    );
end STRUCTURE;
