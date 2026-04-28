-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue Apr 28 00:18:28 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_tick_gen_0_0/tetris_game_tetris_tick_gen_0_0_sim_netlist.vhdl}
-- Design      : tetris_game_tetris_tick_gen_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_tick_gen_0_0_tetris_tick_gen is
  port (
    tick_game : out STD_LOGIC;
    level : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rst : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_tick_gen_0_0_tetris_tick_gen : entity is "tetris_tick_gen";
end tetris_game_tetris_tick_gen_0_0_tetris_tick_gen;

architecture STRUCTURE of tetris_game_tetris_tick_gen_0_0_tetris_tick_gen is
  signal \tickCount[0]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount[0]_i_3_n_0\ : STD_LOGIC;
  signal tickCount_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \tickCount_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \tickCount_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \tickCount_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \tickPulse0_carry__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry__0_n_1\ : STD_LOGIC;
  signal \tickPulse0_carry__0_n_2\ : STD_LOGIC;
  signal \tickPulse0_carry__0_n_3\ : STD_LOGIC;
  signal \tickPulse0_carry__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry__1_n_1\ : STD_LOGIC;
  signal \tickPulse0_carry__1_n_2\ : STD_LOGIC;
  signal \tickPulse0_carry__1_n_3\ : STD_LOGIC;
  signal \tickPulse0_carry__2_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry__2_n_1\ : STD_LOGIC;
  signal \tickPulse0_carry__2_n_2\ : STD_LOGIC;
  signal \tickPulse0_carry__2_n_3\ : STD_LOGIC;
  signal \tickPulse0_carry_i_1__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_1__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_1__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_1_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_2__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_2__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_2__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_2_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_3__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_3__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_3__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_3_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_4__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_4__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_4__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_4_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_5__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_5__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_5__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_5_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_6__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_6__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_6__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_6_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_7__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_7__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_7__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_7_n_0 : STD_LOGIC;
  signal \tickPulse0_carry_i_8__0_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_8__1_n_0\ : STD_LOGIC;
  signal \tickPulse0_carry_i_8__2_n_0\ : STD_LOGIC;
  signal tickPulse0_carry_i_8_n_0 : STD_LOGIC;
  signal tickPulse0_carry_n_0 : STD_LOGIC;
  signal tickPulse0_carry_n_1 : STD_LOGIC;
  signal tickPulse0_carry_n_2 : STD_LOGIC;
  signal tickPulse0_carry_n_3 : STD_LOGIC;
  signal tickPulse1 : STD_LOGIC_VECTOR ( 26 downto 1 );
  signal \tickPulse1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__0_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__0_n_1\ : STD_LOGIC;
  signal \tickPulse1_carry__0_n_2\ : STD_LOGIC;
  signal \tickPulse1_carry__0_n_3\ : STD_LOGIC;
  signal \tickPulse1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__1_n_1\ : STD_LOGIC;
  signal \tickPulse1_carry__1_n_2\ : STD_LOGIC;
  signal \tickPulse1_carry__1_n_3\ : STD_LOGIC;
  signal \tickPulse1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__2_n_1\ : STD_LOGIC;
  signal \tickPulse1_carry__2_n_2\ : STD_LOGIC;
  signal \tickPulse1_carry__2_n_3\ : STD_LOGIC;
  signal \tickPulse1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__3_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__3_n_1\ : STD_LOGIC;
  signal \tickPulse1_carry__3_n_2\ : STD_LOGIC;
  signal \tickPulse1_carry__3_n_3\ : STD_LOGIC;
  signal \tickPulse1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__4_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__4_n_1\ : STD_LOGIC;
  signal \tickPulse1_carry__4_n_2\ : STD_LOGIC;
  signal \tickPulse1_carry__4_n_3\ : STD_LOGIC;
  signal \tickPulse1_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \tickPulse1_carry__5_n_1\ : STD_LOGIC;
  signal \tickPulse1_carry__5_n_3\ : STD_LOGIC;
  signal tickPulse1_carry_i_1_n_0 : STD_LOGIC;
  signal tickPulse1_carry_i_2_n_0 : STD_LOGIC;
  signal tickPulse1_carry_i_3_n_0 : STD_LOGIC;
  signal tickPulse1_carry_i_4_n_0 : STD_LOGIC;
  signal tickPulse1_carry_i_5_n_0 : STD_LOGIC;
  signal tickPulse1_carry_n_0 : STD_LOGIC;
  signal tickPulse1_carry_n_1 : STD_LOGIC;
  signal tickPulse1_carry_n_2 : STD_LOGIC;
  signal tickPulse1_carry_n_3 : STD_LOGIC;
  signal tickPulse_i_1_n_0 : STD_LOGIC;
  signal \NLW_tickCount_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_tickPulse0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tickPulse0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tickPulse0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tickPulse0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tickPulse1_carry__5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_tickPulse1_carry__5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \tickCount_reg[0]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[28]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tickCount_reg[8]_i_1\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of tickPulse0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \tickPulse0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \tickPulse0_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \tickPulse0_carry__2\ : label is 11;
begin
\tickCount[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => rst,
      I1 => \tickPulse0_carry__2_n_0\,
      O => \tickCount[0]_i_1_n_0\
    );
\tickCount[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => tickCount_reg(0),
      O => \tickCount[0]_i_3_n_0\
    );
\tickCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[0]_i_2_n_7\,
      Q => tickCount_reg(0),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tickCount_reg[0]_i_2_n_0\,
      CO(2) => \tickCount_reg[0]_i_2_n_1\,
      CO(1) => \tickCount_reg[0]_i_2_n_2\,
      CO(0) => \tickCount_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \tickCount_reg[0]_i_2_n_4\,
      O(2) => \tickCount_reg[0]_i_2_n_5\,
      O(1) => \tickCount_reg[0]_i_2_n_6\,
      O(0) => \tickCount_reg[0]_i_2_n_7\,
      S(3 downto 1) => tickCount_reg(3 downto 1),
      S(0) => \tickCount[0]_i_3_n_0\
    );
\tickCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[8]_i_1_n_5\,
      Q => tickCount_reg(10),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[8]_i_1_n_4\,
      Q => tickCount_reg(11),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[12]_i_1_n_7\,
      Q => tickCount_reg(12),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[8]_i_1_n_0\,
      CO(3) => \tickCount_reg[12]_i_1_n_0\,
      CO(2) => \tickCount_reg[12]_i_1_n_1\,
      CO(1) => \tickCount_reg[12]_i_1_n_2\,
      CO(0) => \tickCount_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[12]_i_1_n_4\,
      O(2) => \tickCount_reg[12]_i_1_n_5\,
      O(1) => \tickCount_reg[12]_i_1_n_6\,
      O(0) => \tickCount_reg[12]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(15 downto 12)
    );
\tickCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[12]_i_1_n_6\,
      Q => tickCount_reg(13),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[12]_i_1_n_5\,
      Q => tickCount_reg(14),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[12]_i_1_n_4\,
      Q => tickCount_reg(15),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[16]_i_1_n_7\,
      Q => tickCount_reg(16),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[12]_i_1_n_0\,
      CO(3) => \tickCount_reg[16]_i_1_n_0\,
      CO(2) => \tickCount_reg[16]_i_1_n_1\,
      CO(1) => \tickCount_reg[16]_i_1_n_2\,
      CO(0) => \tickCount_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[16]_i_1_n_4\,
      O(2) => \tickCount_reg[16]_i_1_n_5\,
      O(1) => \tickCount_reg[16]_i_1_n_6\,
      O(0) => \tickCount_reg[16]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(19 downto 16)
    );
\tickCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[16]_i_1_n_6\,
      Q => tickCount_reg(17),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[16]_i_1_n_5\,
      Q => tickCount_reg(18),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[16]_i_1_n_4\,
      Q => tickCount_reg(19),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[0]_i_2_n_6\,
      Q => tickCount_reg(1),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[20]_i_1_n_7\,
      Q => tickCount_reg(20),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[16]_i_1_n_0\,
      CO(3) => \tickCount_reg[20]_i_1_n_0\,
      CO(2) => \tickCount_reg[20]_i_1_n_1\,
      CO(1) => \tickCount_reg[20]_i_1_n_2\,
      CO(0) => \tickCount_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[20]_i_1_n_4\,
      O(2) => \tickCount_reg[20]_i_1_n_5\,
      O(1) => \tickCount_reg[20]_i_1_n_6\,
      O(0) => \tickCount_reg[20]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(23 downto 20)
    );
\tickCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[20]_i_1_n_6\,
      Q => tickCount_reg(21),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[20]_i_1_n_5\,
      Q => tickCount_reg(22),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[20]_i_1_n_4\,
      Q => tickCount_reg(23),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[24]_i_1_n_7\,
      Q => tickCount_reg(24),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[20]_i_1_n_0\,
      CO(3) => \tickCount_reg[24]_i_1_n_0\,
      CO(2) => \tickCount_reg[24]_i_1_n_1\,
      CO(1) => \tickCount_reg[24]_i_1_n_2\,
      CO(0) => \tickCount_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[24]_i_1_n_4\,
      O(2) => \tickCount_reg[24]_i_1_n_5\,
      O(1) => \tickCount_reg[24]_i_1_n_6\,
      O(0) => \tickCount_reg[24]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(27 downto 24)
    );
\tickCount_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[24]_i_1_n_6\,
      Q => tickCount_reg(25),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[24]_i_1_n_5\,
      Q => tickCount_reg(26),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[24]_i_1_n_4\,
      Q => tickCount_reg(27),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[28]_i_1_n_7\,
      Q => tickCount_reg(28),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[24]_i_1_n_0\,
      CO(3) => \NLW_tickCount_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \tickCount_reg[28]_i_1_n_1\,
      CO(1) => \tickCount_reg[28]_i_1_n_2\,
      CO(0) => \tickCount_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[28]_i_1_n_4\,
      O(2) => \tickCount_reg[28]_i_1_n_5\,
      O(1) => \tickCount_reg[28]_i_1_n_6\,
      O(0) => \tickCount_reg[28]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(31 downto 28)
    );
\tickCount_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[28]_i_1_n_6\,
      Q => tickCount_reg(29),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[0]_i_2_n_5\,
      Q => tickCount_reg(2),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[28]_i_1_n_5\,
      Q => tickCount_reg(30),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[28]_i_1_n_4\,
      Q => tickCount_reg(31),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[0]_i_2_n_4\,
      Q => tickCount_reg(3),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[4]_i_1_n_7\,
      Q => tickCount_reg(4),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[0]_i_2_n_0\,
      CO(3) => \tickCount_reg[4]_i_1_n_0\,
      CO(2) => \tickCount_reg[4]_i_1_n_1\,
      CO(1) => \tickCount_reg[4]_i_1_n_2\,
      CO(0) => \tickCount_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[4]_i_1_n_4\,
      O(2) => \tickCount_reg[4]_i_1_n_5\,
      O(1) => \tickCount_reg[4]_i_1_n_6\,
      O(0) => \tickCount_reg[4]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(7 downto 4)
    );
\tickCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[4]_i_1_n_6\,
      Q => tickCount_reg(5),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[4]_i_1_n_5\,
      Q => tickCount_reg(6),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[4]_i_1_n_4\,
      Q => tickCount_reg(7),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[8]_i_1_n_7\,
      Q => tickCount_reg(8),
      R => \tickCount[0]_i_1_n_0\
    );
\tickCount_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickCount_reg[4]_i_1_n_0\,
      CO(3) => \tickCount_reg[8]_i_1_n_0\,
      CO(2) => \tickCount_reg[8]_i_1_n_1\,
      CO(1) => \tickCount_reg[8]_i_1_n_2\,
      CO(0) => \tickCount_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tickCount_reg[8]_i_1_n_4\,
      O(2) => \tickCount_reg[8]_i_1_n_5\,
      O(1) => \tickCount_reg[8]_i_1_n_6\,
      O(0) => \tickCount_reg[8]_i_1_n_7\,
      S(3 downto 0) => tickCount_reg(11 downto 8)
    );
\tickCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \tickCount_reg[8]_i_1_n_6\,
      Q => tickCount_reg(9),
      R => \tickCount[0]_i_1_n_0\
    );
tickPulse0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tickPulse0_carry_n_0,
      CO(2) => tickPulse0_carry_n_1,
      CO(1) => tickPulse0_carry_n_2,
      CO(0) => tickPulse0_carry_n_3,
      CYINIT => '0',
      DI(3) => tickPulse0_carry_i_1_n_0,
      DI(2) => tickPulse0_carry_i_2_n_0,
      DI(1) => tickPulse0_carry_i_3_n_0,
      DI(0) => tickPulse0_carry_i_4_n_0,
      O(3 downto 0) => NLW_tickPulse0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => tickPulse0_carry_i_5_n_0,
      S(2) => tickPulse0_carry_i_6_n_0,
      S(1) => tickPulse0_carry_i_7_n_0,
      S(0) => tickPulse0_carry_i_8_n_0
    );
\tickPulse0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tickPulse0_carry_n_0,
      CO(3) => \tickPulse0_carry__0_n_0\,
      CO(2) => \tickPulse0_carry__0_n_1\,
      CO(1) => \tickPulse0_carry__0_n_2\,
      CO(0) => \tickPulse0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \tickPulse0_carry_i_1__0_n_0\,
      DI(2) => \tickPulse0_carry_i_2__0_n_0\,
      DI(1) => \tickPulse0_carry_i_3__0_n_0\,
      DI(0) => \tickPulse0_carry_i_4__0_n_0\,
      O(3 downto 0) => \NLW_tickPulse0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \tickPulse0_carry_i_5__0_n_0\,
      S(2) => \tickPulse0_carry_i_6__0_n_0\,
      S(1) => \tickPulse0_carry_i_7__0_n_0\,
      S(0) => \tickPulse0_carry_i_8__0_n_0\
    );
\tickPulse0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse0_carry__0_n_0\,
      CO(3) => \tickPulse0_carry__1_n_0\,
      CO(2) => \tickPulse0_carry__1_n_1\,
      CO(1) => \tickPulse0_carry__1_n_2\,
      CO(0) => \tickPulse0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \tickPulse0_carry_i_1__1_n_0\,
      DI(2) => \tickPulse0_carry_i_2__1_n_0\,
      DI(1) => \tickPulse0_carry_i_3__1_n_0\,
      DI(0) => \tickPulse0_carry_i_4__1_n_0\,
      O(3 downto 0) => \NLW_tickPulse0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \tickPulse0_carry_i_5__1_n_0\,
      S(2) => \tickPulse0_carry_i_6__1_n_0\,
      S(1) => \tickPulse0_carry_i_7__1_n_0\,
      S(0) => \tickPulse0_carry_i_8__1_n_0\
    );
\tickPulse0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse0_carry__1_n_0\,
      CO(3) => \tickPulse0_carry__2_n_0\,
      CO(2) => \tickPulse0_carry__2_n_1\,
      CO(1) => \tickPulse0_carry__2_n_2\,
      CO(0) => \tickPulse0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \tickPulse0_carry_i_1__2_n_0\,
      DI(2) => \tickPulse0_carry_i_2__2_n_0\,
      DI(1) => \tickPulse0_carry_i_3__2_n_0\,
      DI(0) => \tickPulse0_carry_i_4__2_n_0\,
      O(3 downto 0) => \NLW_tickPulse0_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \tickPulse0_carry_i_5__2_n_0\,
      S(2) => \tickPulse0_carry_i_6__2_n_0\,
      S(1) => \tickPulse0_carry_i_7__2_n_0\,
      S(0) => \tickPulse0_carry_i_8__2_n_0\
    );
tickPulse0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(6),
      I1 => tickCount_reg(6),
      I2 => tickCount_reg(7),
      I3 => tickPulse1(7),
      O => tickPulse0_carry_i_1_n_0
    );
\tickPulse0_carry_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(14),
      I1 => tickCount_reg(14),
      I2 => tickCount_reg(15),
      I3 => tickPulse1(15),
      O => \tickPulse0_carry_i_1__0_n_0\
    );
\tickPulse0_carry_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(22),
      I1 => tickCount_reg(22),
      I2 => tickCount_reg(23),
      I3 => tickPulse1(23),
      O => \tickPulse0_carry_i_1__1_n_0\
    );
\tickPulse0_carry_i_1__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C4"
    )
        port map (
      I0 => tickCount_reg(30),
      I1 => tickCount_reg(31),
      I2 => \tickPulse1_carry__5_n_1\,
      O => \tickPulse0_carry_i_1__2_n_0\
    );
tickPulse0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(4),
      I1 => tickCount_reg(4),
      I2 => tickCount_reg(5),
      I3 => tickPulse1(5),
      O => tickPulse0_carry_i_2_n_0
    );
\tickPulse0_carry_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(12),
      I1 => tickCount_reg(12),
      I2 => tickCount_reg(13),
      I3 => tickPulse1(13),
      O => \tickPulse0_carry_i_2__0_n_0\
    );
\tickPulse0_carry_i_2__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(20),
      I1 => tickCount_reg(20),
      I2 => tickCount_reg(21),
      I3 => tickPulse1(21),
      O => \tickPulse0_carry_i_2__1_n_0\
    );
\tickPulse0_carry_i_2__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"13"
    )
        port map (
      I0 => tickCount_reg(28),
      I1 => \tickPulse1_carry__5_n_1\,
      I2 => tickCount_reg(29),
      O => \tickPulse0_carry_i_2__2_n_0\
    );
tickPulse0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(2),
      I1 => tickCount_reg(2),
      I2 => tickCount_reg(3),
      I3 => tickPulse1(3),
      O => tickPulse0_carry_i_3_n_0
    );
\tickPulse0_carry_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(10),
      I1 => tickCount_reg(10),
      I2 => tickCount_reg(11),
      I3 => tickPulse1(11),
      O => \tickPulse0_carry_i_3__0_n_0\
    );
\tickPulse0_carry_i_3__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(18),
      I1 => tickCount_reg(18),
      I2 => tickCount_reg(19),
      I3 => tickPulse1(19),
      O => \tickPulse0_carry_i_3__1_n_0\
    );
\tickPulse0_carry_i_3__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"022F"
    )
        port map (
      I0 => tickPulse1(26),
      I1 => tickCount_reg(26),
      I2 => \tickPulse1_carry__5_n_1\,
      I3 => tickCount_reg(27),
      O => \tickPulse0_carry_i_3__2_n_0\
    );
tickPulse0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1F01"
    )
        port map (
      I0 => tickCount_reg(0),
      I1 => tickPulse1_carry_i_1_n_0,
      I2 => tickCount_reg(1),
      I3 => tickPulse1(1),
      O => tickPulse0_carry_i_4_n_0
    );
\tickPulse0_carry_i_4__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(8),
      I1 => tickCount_reg(8),
      I2 => tickCount_reg(9),
      I3 => tickPulse1(9),
      O => \tickPulse0_carry_i_4__0_n_0\
    );
\tickPulse0_carry_i_4__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(16),
      I1 => tickCount_reg(16),
      I2 => tickCount_reg(17),
      I3 => tickPulse1(17),
      O => \tickPulse0_carry_i_4__1_n_0\
    );
\tickPulse0_carry_i_4__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => tickPulse1(24),
      I1 => tickCount_reg(24),
      I2 => tickCount_reg(25),
      I3 => tickPulse1(25),
      O => \tickPulse0_carry_i_4__2_n_0\
    );
tickPulse0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(6),
      I1 => tickCount_reg(6),
      I2 => tickPulse1(7),
      I3 => tickCount_reg(7),
      O => tickPulse0_carry_i_5_n_0
    );
\tickPulse0_carry_i_5__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(14),
      I1 => tickCount_reg(14),
      I2 => tickPulse1(15),
      I3 => tickCount_reg(15),
      O => \tickPulse0_carry_i_5__0_n_0\
    );
\tickPulse0_carry_i_5__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(22),
      I1 => tickCount_reg(22),
      I2 => tickPulse1(23),
      I3 => tickCount_reg(23),
      O => \tickPulse0_carry_i_5__1_n_0\
    );
\tickPulse0_carry_i_5__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"18"
    )
        port map (
      I0 => tickCount_reg(30),
      I1 => tickCount_reg(31),
      I2 => \tickPulse1_carry__5_n_1\,
      O => \tickPulse0_carry_i_5__2_n_0\
    );
tickPulse0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(4),
      I1 => tickCount_reg(4),
      I2 => tickPulse1(5),
      I3 => tickCount_reg(5),
      O => tickPulse0_carry_i_6_n_0
    );
\tickPulse0_carry_i_6__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(12),
      I1 => tickCount_reg(12),
      I2 => tickPulse1(13),
      I3 => tickCount_reg(13),
      O => \tickPulse0_carry_i_6__0_n_0\
    );
\tickPulse0_carry_i_6__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(20),
      I1 => tickCount_reg(20),
      I2 => tickPulse1(21),
      I3 => tickCount_reg(21),
      O => \tickPulse0_carry_i_6__1_n_0\
    );
\tickPulse0_carry_i_6__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"24"
    )
        port map (
      I0 => tickCount_reg(28),
      I1 => \tickPulse1_carry__5_n_1\,
      I2 => tickCount_reg(29),
      O => \tickPulse0_carry_i_6__2_n_0\
    );
tickPulse0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(2),
      I1 => tickCount_reg(2),
      I2 => tickPulse1(3),
      I3 => tickCount_reg(3),
      O => tickPulse0_carry_i_7_n_0
    );
\tickPulse0_carry_i_7__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(10),
      I1 => tickCount_reg(10),
      I2 => tickPulse1(11),
      I3 => tickCount_reg(11),
      O => \tickPulse0_carry_i_7__0_n_0\
    );
\tickPulse0_carry_i_7__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(18),
      I1 => tickCount_reg(18),
      I2 => tickPulse1(19),
      I3 => tickCount_reg(19),
      O => \tickPulse0_carry_i_7__1_n_0\
    );
\tickPulse0_carry_i_7__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0990"
    )
        port map (
      I0 => tickPulse1(26),
      I1 => tickCount_reg(26),
      I2 => \tickPulse1_carry__5_n_1\,
      I3 => tickCount_reg(27),
      O => \tickPulse0_carry_i_7__2_n_0\
    );
tickPulse0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6006"
    )
        port map (
      I0 => tickPulse1_carry_i_1_n_0,
      I1 => tickCount_reg(0),
      I2 => tickPulse1(1),
      I3 => tickCount_reg(1),
      O => tickPulse0_carry_i_8_n_0
    );
\tickPulse0_carry_i_8__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(8),
      I1 => tickCount_reg(8),
      I2 => tickPulse1(9),
      I3 => tickCount_reg(9),
      O => \tickPulse0_carry_i_8__0_n_0\
    );
\tickPulse0_carry_i_8__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(16),
      I1 => tickCount_reg(16),
      I2 => tickPulse1(17),
      I3 => tickCount_reg(17),
      O => \tickPulse0_carry_i_8__1_n_0\
    );
\tickPulse0_carry_i_8__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => tickPulse1(24),
      I1 => tickCount_reg(24),
      I2 => tickPulse1(25),
      I3 => tickCount_reg(25),
      O => \tickPulse0_carry_i_8__2_n_0\
    );
tickPulse1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tickPulse1_carry_n_0,
      CO(2) => tickPulse1_carry_n_1,
      CO(1) => tickPulse1_carry_n_2,
      CO(0) => tickPulse1_carry_n_3,
      CYINIT => tickPulse1_carry_i_1_n_0,
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => tickPulse1(4 downto 1),
      S(3) => tickPulse1_carry_i_2_n_0,
      S(2) => tickPulse1_carry_i_3_n_0,
      S(1) => tickPulse1_carry_i_4_n_0,
      S(0) => tickPulse1_carry_i_5_n_0
    );
\tickPulse1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tickPulse1_carry_n_0,
      CO(3) => \tickPulse1_carry__0_n_0\,
      CO(2) => \tickPulse1_carry__0_n_1\,
      CO(1) => \tickPulse1_carry__0_n_2\,
      CO(0) => \tickPulse1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => tickPulse1(8 downto 5),
      S(3) => \tickPulse1_carry__0_i_1_n_0\,
      S(2) => \tickPulse1_carry__0_i_2_n_0\,
      S(1) => \tickPulse1_carry__0_i_3_n_0\,
      S(0) => \tickPulse1_carry__0_i_4_n_0\
    );
\tickPulse1_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFFE"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(2),
      I3 => level(0),
      O => \tickPulse1_carry__0_i_1_n_0\
    );
\tickPulse1_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(0),
      I3 => level(1),
      O => \tickPulse1_carry__0_i_2_n_0\
    );
\tickPulse1_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFAA"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(1),
      I3 => level(0),
      O => \tickPulse1_carry__0_i_3_n_0\
    );
\tickPulse1_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0141"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(1),
      I3 => level(2),
      O => \tickPulse1_carry__0_i_4_n_0\
    );
\tickPulse1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse1_carry__0_n_0\,
      CO(3) => \tickPulse1_carry__1_n_0\,
      CO(2) => \tickPulse1_carry__1_n_1\,
      CO(1) => \tickPulse1_carry__1_n_2\,
      CO(0) => \tickPulse1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => tickPulse1(12 downto 9),
      S(3) => \tickPulse1_carry__1_i_1_n_0\,
      S(2) => \tickPulse1_carry__1_i_2_n_0\,
      S(1) => \tickPulse1_carry__1_i_3_n_0\,
      S(0) => \tickPulse1_carry__1_i_4_n_0\
    );
\tickPulse1_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4510"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(1),
      I3 => level(0),
      O => \tickPulse1_carry__1_i_1_n_0\
    );
\tickPulse1_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0220"
    )
        port map (
      I0 => level(0),
      I1 => level(3),
      I2 => level(1),
      I3 => level(2),
      O => \tickPulse1_carry__1_i_2_n_0\
    );
\tickPulse1_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4055"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(2),
      I3 => level(0),
      O => \tickPulse1_carry__1_i_3_n_0\
    );
\tickPulse1_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABFF"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(2),
      I3 => level(1),
      O => \tickPulse1_carry__1_i_4_n_0\
    );
\tickPulse1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse1_carry__1_n_0\,
      CO(3) => \tickPulse1_carry__2_n_0\,
      CO(2) => \tickPulse1_carry__2_n_1\,
      CO(1) => \tickPulse1_carry__2_n_2\,
      CO(0) => \tickPulse1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => tickPulse1(16 downto 13),
      S(3) => \tickPulse1_carry__2_i_1_n_0\,
      S(2) => \tickPulse1_carry__2_i_2_n_0\,
      S(1) => \tickPulse1_carry__2_i_3_n_0\,
      S(0) => \tickPulse1_carry__2_i_4_n_0\
    );
\tickPulse1_carry__2_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(2),
      I3 => level(1),
      O => \tickPulse1_carry__2_i_1_n_0\
    );
\tickPulse1_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5101"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(1),
      I3 => level(2),
      O => \tickPulse1_carry__2_i_2_n_0\
    );
\tickPulse1_carry__2_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABAA"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(2),
      I3 => level(0),
      O => \tickPulse1_carry__2_i_3_n_0\
    );
\tickPulse1_carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0051"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(1),
      I3 => level(2),
      O => \tickPulse1_carry__2_i_4_n_0\
    );
\tickPulse1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse1_carry__2_n_0\,
      CO(3) => \tickPulse1_carry__3_n_0\,
      CO(2) => \tickPulse1_carry__3_n_1\,
      CO(1) => \tickPulse1_carry__3_n_2\,
      CO(0) => \tickPulse1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => tickPulse1(20 downto 17),
      S(3) => \tickPulse1_carry__3_i_1_n_0\,
      S(2) => \tickPulse1_carry__3_i_2_n_0\,
      S(1) => \tickPulse1_carry__3_i_3_n_0\,
      S(0) => \tickPulse1_carry__3_i_4_n_0\
    );
\tickPulse1_carry__3_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => level(0),
      I1 => level(2),
      I2 => level(1),
      I3 => level(3),
      O => \tickPulse1_carry__3_i_1_n_0\
    );
\tickPulse1_carry__3_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0041"
    )
        port map (
      I0 => level(0),
      I1 => level(1),
      I2 => level(2),
      I3 => level(3),
      O => \tickPulse1_carry__3_i_2_n_0\
    );
\tickPulse1_carry__3_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0151"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(1),
      I3 => level(0),
      O => \tickPulse1_carry__3_i_3_n_0\
    );
\tickPulse1_carry__3_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1454"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(0),
      I3 => level(1),
      O => \tickPulse1_carry__3_i_4_n_0\
    );
\tickPulse1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse1_carry__3_n_0\,
      CO(3) => \tickPulse1_carry__4_n_0\,
      CO(2) => \tickPulse1_carry__4_n_1\,
      CO(1) => \tickPulse1_carry__4_n_2\,
      CO(0) => \tickPulse1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => tickPulse1(24 downto 21),
      S(3) => \tickPulse1_carry__4_i_1_n_0\,
      S(2) => \tickPulse1_carry__4_i_2_n_0\,
      S(1) => \tickPulse1_carry__4_i_3_n_0\,
      S(0) => \tickPulse1_carry__4_i_4_n_0\
    );
\tickPulse1_carry__4_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EBAA"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(2),
      I3 => level(1),
      O => \tickPulse1_carry__4_i_1_n_0\
    );
\tickPulse1_carry__4_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1055"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(2),
      I3 => level(0),
      O => \tickPulse1_carry__4_i_2_n_0\
    );
\tickPulse1_carry__4_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BEAE"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(1),
      I3 => level(2),
      O => \tickPulse1_carry__4_i_3_n_0\
    );
\tickPulse1_carry__4_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0220"
    )
        port map (
      I0 => level(1),
      I1 => level(3),
      I2 => level(0),
      I3 => level(2),
      O => \tickPulse1_carry__4_i_4_n_0\
    );
\tickPulse1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \tickPulse1_carry__4_n_0\,
      CO(3) => \NLW_tickPulse1_carry__5_CO_UNCONNECTED\(3),
      CO(2) => \tickPulse1_carry__5_n_1\,
      CO(1) => \NLW_tickPulse1_carry__5_CO_UNCONNECTED\(1),
      CO(0) => \tickPulse1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0011",
      O(3 downto 2) => \NLW_tickPulse1_carry__5_O_UNCONNECTED\(3 downto 2),
      O(1 downto 0) => tickPulse1(26 downto 25),
      S(3 downto 2) => B"01",
      S(1) => \tickPulse1_carry__5_i_1_n_0\,
      S(0) => \tickPulse1_carry__5_i_2_n_0\
    );
\tickPulse1_carry__5_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(0),
      I3 => level(1),
      O => \tickPulse1_carry__5_i_1_n_0\
    );
\tickPulse1_carry__5_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => level(3),
      I1 => level(2),
      I2 => level(1),
      I3 => level(0),
      O => \tickPulse1_carry__5_i_2_n_0\
    );
tickPulse1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(0),
      I3 => level(2),
      O => tickPulse1_carry_i_1_n_0
    );
tickPulse1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EBBF"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(2),
      I3 => level(0),
      O => tickPulse1_carry_i_2_n_0
    );
tickPulse1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFFB"
    )
        port map (
      I0 => level(3),
      I1 => level(1),
      I2 => level(2),
      I3 => level(0),
      O => tickPulse1_carry_i_3_n_0
    );
tickPulse1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EBFF"
    )
        port map (
      I0 => level(3),
      I1 => level(0),
      I2 => level(1),
      I3 => level(2),
      O => tickPulse1_carry_i_4_n_0
    );
tickPulse1_carry_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FD"
    )
        port map (
      I0 => level(1),
      I1 => level(3),
      I2 => level(0),
      O => tickPulse1_carry_i_5_n_0
    );
tickPulse_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst,
      I1 => \tickPulse0_carry__2_n_0\,
      O => tickPulse_i_1_n_0
    );
tickPulse_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => tickPulse_i_1_n_0,
      Q => tick_game,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_tick_gen_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    level : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tick_game : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of tetris_game_tetris_tick_gen_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of tetris_game_tetris_tick_gen_0_0 : entity is "tetris_game_tetris_tick_gen_0_0,tetris_tick_gen,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of tetris_game_tetris_tick_gen_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of tetris_game_tetris_tick_gen_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of tetris_game_tetris_tick_gen_0_0 : entity is "tetris_tick_gen,Vivado 2025.2";
end tetris_game_tetris_tick_gen_0_0;

architecture STRUCTURE of tetris_game_tetris_tick_gen_0_0 is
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
U0: entity work.tetris_game_tetris_tick_gen_0_0_tetris_tick_gen
     port map (
      clk => clk,
      level(3 downto 0) => level(3 downto 0),
      rst => rst,
      tick_game => tick_game
    );
end STRUCTURE;
