-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Mon Apr 27 23:34:13 2026
-- Host        : Abid-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {c:/Users/Abillou/Desktop/Code
--               Projects/EmbeddedSystemsClassroomRepos/final-project-AbidAzad/Components/tetris_game/ip/tetris_game_tetris_jstk2_0_0/tetris_game_tetris_jstk2_0_0_sim_netlist.vhdl}
-- Design      : tetris_game_tetris_jstk2_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_jstk2_0_0_spi_master is
  port (
    jstk_cs : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    assert_data_reg_0 : out STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    \FSM_sequential_stateReg_reg[1]\ : out STD_LOGIC;
    busy_reg_0 : out STD_LOGIC;
    \FSM_sequential_stateReg_reg[1]_0\ : out STD_LOGIC;
    \FSM_sequential_stateReg_reg[1]_1\ : out STD_LOGIC;
    leftPulseReg : out STD_LOGIC;
    rightPulseReg : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \rx_data_reg[17]_0\ : out STD_LOGIC_VECTOR ( 17 downto 0 );
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    \count_reg[0]_0\ : in STD_LOGIC;
    jstk_mosi_0 : in STD_LOGIC;
    stateReg : in STD_LOGIC_VECTOR ( 1 downto 0 );
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    \heldDirectionReg_reg[1]\ : in STD_LOGIC;
    \heldDirectionReg_reg[0]\ : in STD_LOGIC;
    leftPulseReg_reg : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \repeatPollCount__0\ : in STD_LOGIC_VECTOR ( 30 downto 0 );
    jstk_miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_jstk2_0_0_spi_master : entity is "spi_master";
end tetris_game_tetris_jstk2_0_0_spi_master;

architecture STRUCTURE of tetris_game_tetris_jstk2_0_0_spi_master is
  signal assert_data0 : STD_LOGIC;
  signal assert_data_i_1_n_0 : STD_LOGIC;
  signal assert_data_reg_n_0 : STD_LOGIC;
  signal \busy1__10\ : STD_LOGIC;
  signal \busy1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \busy1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \busy1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \busy1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \busy1_carry__0_n_0\ : STD_LOGIC;
  signal \busy1_carry__0_n_1\ : STD_LOGIC;
  signal \busy1_carry__0_n_2\ : STD_LOGIC;
  signal \busy1_carry__0_n_3\ : STD_LOGIC;
  signal \busy1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \busy1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \busy1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \busy1_carry__1_n_2\ : STD_LOGIC;
  signal \busy1_carry__1_n_3\ : STD_LOGIC;
  signal busy1_carry_i_1_n_0 : STD_LOGIC;
  signal busy1_carry_i_2_n_0 : STD_LOGIC;
  signal busy1_carry_i_3_n_0 : STD_LOGIC;
  signal busy1_carry_i_4_n_0 : STD_LOGIC;
  signal busy1_carry_n_0 : STD_LOGIC;
  signal busy1_carry_n_1 : STD_LOGIC;
  signal busy1_carry_n_2 : STD_LOGIC;
  signal busy1_carry_n_3 : STD_LOGIC;
  signal \clk_ratio[2]_i_1_n_0\ : STD_LOGIC;
  signal \clk_ratio[31]_i_1_n_0\ : STD_LOGIC;
  signal \clk_ratio_reg_n_0_[2]\ : STD_LOGIC;
  signal \clk_ratio_reg_n_0_[31]\ : STD_LOGIC;
  signal clk_toggles : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal clk_toggles0 : STD_LOGIC;
  signal \clk_toggles[1]_i_2_n_0\ : STD_LOGIC;
  signal \clk_toggles[2]_i_1_n_0\ : STD_LOGIC;
  signal \clk_toggles[3]_i_1_n_0\ : STD_LOGIC;
  signal \clk_toggles[5]_i_2_n_0\ : STD_LOGIC;
  signal \clk_toggles[6]_i_1_n_0\ : STD_LOGIC;
  signal \clk_toggles[6]_i_4_n_0\ : STD_LOGIC;
  signal \clk_toggles[6]_i_5_n_0\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[0]\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[1]\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[2]\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[3]\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[4]\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[5]\ : STD_LOGIC;
  signal \clk_toggles_reg_n_0_[6]\ : STD_LOGIC;
  signal count : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \count[0]_i_1_n_0\ : STD_LOGIC;
  signal \count[1]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_1_n_0\ : STD_LOGIC;
  signal \count[31]_i_2_n_0\ : STD_LOGIC;
  signal \count[3]_i_1_n_0\ : STD_LOGIC;
  signal \count[4]_i_1_n_0\ : STD_LOGIC;
  signal \count[5]_i_1_n_0\ : STD_LOGIC;
  signal \count[5]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg[31]_i_3_n_2\ : STD_LOGIC;
  signal \count_reg[31]_i_3_n_3\ : STD_LOGIC;
  signal \count_reg[31]_i_3_n_5\ : STD_LOGIC;
  signal \count_reg[31]_i_3_n_6\ : STD_LOGIC;
  signal \count_reg[31]_i_3_n_7\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_4\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_5\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_6\ : STD_LOGIC;
  signal \count_reg[8]_i_2_n_7\ : STD_LOGIC;
  signal \heldDirectionReg[1]_i_2_n_0\ : STD_LOGIC;
  signal \^jstk_cs\ : STD_LOGIC;
  signal \^jstk_sclk\ : STD_LOGIC;
  signal leftPulseReg1 : STD_LOGIC;
  signal leftPulseReg_i_4_n_0 : STD_LOGIC;
  signal mosi114_in : STD_LOGIC;
  signal mosi1_carry_i_1_n_0 : STD_LOGIC;
  signal mosi1_carry_i_2_n_0 : STD_LOGIC;
  signal mosi1_carry_i_3_n_0 : STD_LOGIC;
  signal mosi1_carry_i_4_n_0 : STD_LOGIC;
  signal mosi1_carry_i_5_n_0 : STD_LOGIC;
  signal mosi1_carry_i_6_n_0 : STD_LOGIC;
  signal mosi1_carry_i_7_n_0 : STD_LOGIC;
  signal mosi1_carry_i_8_n_0 : STD_LOGIC;
  signal mosi1_carry_n_1 : STD_LOGIC;
  signal mosi1_carry_n_2 : STD_LOGIC;
  signal mosi1_carry_n_3 : STD_LOGIC;
  signal mosi_tristate_oe_i_1_n_0 : STD_LOGIC;
  signal mosi_tristate_oe_i_2_n_0 : STD_LOGIC;
  signal mosi_tristate_oe_reg_n_0 : STD_LOGIC;
  signal \p_1_out_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_1_out_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_1_out_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_1_out_carry__0_n_1\ : STD_LOGIC;
  signal \p_1_out_carry__0_n_2\ : STD_LOGIC;
  signal \p_1_out_carry__0_n_3\ : STD_LOGIC;
  signal p_1_out_carry_i_1_n_0 : STD_LOGIC;
  signal p_1_out_carry_i_2_n_0 : STD_LOGIC;
  signal p_1_out_carry_i_3_n_0 : STD_LOGIC;
  signal p_1_out_carry_i_4_n_0 : STD_LOGIC;
  signal p_1_out_carry_n_0 : STD_LOGIC;
  signal p_1_out_carry_n_1 : STD_LOGIC;
  signal p_1_out_carry_n_2 : STD_LOGIC;
  signal p_1_out_carry_n_3 : STD_LOGIC;
  signal rightPulseReg_i_2_n_0 : STD_LOGIC;
  signal rightPulseReg_i_3_n_0 : STD_LOGIC;
  signal rx_buffer0 : STD_LOGIC;
  signal \rx_buffer__0\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \rx_data[17]_i_1_n_0\ : STD_LOGIC;
  signal \^rx_data_reg[17]_0\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal sclk_i_1_n_0 : STD_LOGIC;
  signal sclk_i_2_n_0 : STD_LOGIC;
  signal spiBusy : STD_LOGIC;
  signal \ss_n[0]_i_1_n_0\ : STD_LOGIC;
  signal \ss_n[0]_i_2_n_0\ : STD_LOGIC;
  signal state : STD_LOGIC;
  signal state_i_1_n_0 : STD_LOGIC;
  signal \tx_buffer[54]_i_1_n_0\ : STD_LOGIC;
  signal \tx_buffer[55]_i_1_n_0\ : STD_LOGIC;
  signal \tx_buffer[55]_i_2_n_0\ : STD_LOGIC;
  signal \tx_buffer_reg_n_0_[54]\ : STD_LOGIC;
  signal \tx_buffer_reg_n_0_[55]\ : STD_LOGIC;
  signal NLW_busy1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_busy1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_busy1_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_busy1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_count_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_count_reg[31]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_mosi1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_1_out_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_1_out_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_1_out_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \FSM_sequential_stateReg[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \buttonReg[0]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \clk_ratio[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \clk_ratio[31]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \clk_toggles[1]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \clk_toggles[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \clk_toggles[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \clk_toggles[5]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \clk_toggles[6]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \clk_toggles[6]_i_4\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \count[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \count[3]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \count[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \count[5]_i_2\ : label is "soft_lutpair5";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \count_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[28]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[31]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[8]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \count_reg[8]_i_2\ : label is 35;
  attribute SOFT_HLUTNM of jstk_mosi_INST_0 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of leftPulseReg_i_3 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of leftPulseReg_i_4 : label is "soft_lutpair9";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of mosi1_carry : label is 11;
  attribute SOFT_HLUTNM of mosi_tristate_oe_i_1 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of mosi_tristate_oe_i_2 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \repeatPollCount[0]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \repeatPollCount[10]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \repeatPollCount[11]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \repeatPollCount[12]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \repeatPollCount[13]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \repeatPollCount[14]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \repeatPollCount[15]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \repeatPollCount[16]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \repeatPollCount[17]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \repeatPollCount[18]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \repeatPollCount[19]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \repeatPollCount[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \repeatPollCount[20]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \repeatPollCount[21]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \repeatPollCount[22]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \repeatPollCount[23]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \repeatPollCount[24]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \repeatPollCount[25]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \repeatPollCount[26]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \repeatPollCount[27]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \repeatPollCount[28]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \repeatPollCount[29]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \repeatPollCount[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \repeatPollCount[30]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \repeatPollCount[31]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \repeatPollCount[3]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \repeatPollCount[4]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \repeatPollCount[5]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \repeatPollCount[6]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \repeatPollCount[7]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \repeatPollCount[8]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \repeatPollCount[9]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of rightPulseReg_i_2 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \ss_n[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of state_i_1 : label is "soft_lutpair5";
begin
  jstk_cs <= \^jstk_cs\;
  jstk_sclk <= \^jstk_sclk\;
  \rx_data_reg[17]_0\(17 downto 0) <= \^rx_data_reg[17]_0\(17 downto 0);
\FSM_sequential_stateReg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A0B1"
    )
        port map (
      I0 => stateReg(1),
      I1 => CO(0),
      I2 => spiBusy,
      I3 => stateReg(0),
      O => \FSM_sequential_stateReg_reg[1]\
    );
\FSM_sequential_stateReg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BC"
    )
        port map (
      I0 => spiBusy,
      I1 => stateReg(0),
      I2 => stateReg(1),
      O => busy_reg_0
    );
assert_data_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CFFF3022"
    )
        port map (
      I0 => \count_reg[0]_0\,
      I1 => rst,
      I2 => \busy1__10\,
      I3 => state,
      I4 => assert_data_reg_n_0,
      O => assert_data_i_1_n_0
    );
assert_data_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => assert_data_i_1_n_0,
      Q => assert_data_reg_n_0,
      R => '0'
    );
busy1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => busy1_carry_n_0,
      CO(2) => busy1_carry_n_1,
      CO(1) => busy1_carry_n_2,
      CO(0) => busy1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_busy1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => busy1_carry_i_1_n_0,
      S(2) => busy1_carry_i_2_n_0,
      S(1) => busy1_carry_i_3_n_0,
      S(0) => busy1_carry_i_4_n_0
    );
\busy1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => busy1_carry_n_0,
      CO(3) => \busy1_carry__0_n_0\,
      CO(2) => \busy1_carry__0_n_1\,
      CO(1) => \busy1_carry__0_n_2\,
      CO(0) => \busy1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_busy1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \busy1_carry__0_i_1_n_0\,
      S(2) => \busy1_carry__0_i_2_n_0\,
      S(1) => \busy1_carry__0_i_3_n_0\,
      S(0) => \busy1_carry__0_i_4_n_0\
    );
\busy1_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(22),
      I1 => count(23),
      I2 => count(21),
      O => \busy1_carry__0_i_1_n_0\
    );
\busy1_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(19),
      I1 => count(20),
      I2 => count(18),
      O => \busy1_carry__0_i_2_n_0\
    );
\busy1_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(16),
      I1 => count(17),
      I2 => count(15),
      O => \busy1_carry__0_i_3_n_0\
    );
\busy1_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(13),
      I1 => count(14),
      I2 => count(12),
      O => \busy1_carry__0_i_4_n_0\
    );
\busy1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \busy1_carry__0_n_0\,
      CO(3) => \NLW_busy1_carry__1_CO_UNCONNECTED\(3),
      CO(2) => \busy1__10\,
      CO(1) => \busy1_carry__1_n_2\,
      CO(0) => \busy1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_busy1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \busy1_carry__1_i_1_n_0\,
      S(1) => \busy1_carry__1_i_2_n_0\,
      S(0) => \busy1_carry__1_i_3_n_0\
    );
\busy1_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"41"
    )
        port map (
      I0 => count(30),
      I1 => count(31),
      I2 => \clk_ratio_reg_n_0_[31]\,
      O => \busy1_carry__1_i_1_n_0\
    );
\busy1_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(28),
      I1 => count(29),
      I2 => count(27),
      O => \busy1_carry__1_i_2_n_0\
    );
\busy1_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(25),
      I1 => count(26),
      I2 => count(24),
      O => \busy1_carry__1_i_3_n_0\
    );
busy1_carry_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(10),
      I1 => count(11),
      I2 => count(9),
      O => busy1_carry_i_1_n_0
    );
busy1_carry_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => count(7),
      I1 => count(8),
      I2 => count(6),
      O => busy1_carry_i_2_n_0
    );
busy1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8001"
    )
        port map (
      I0 => count(4),
      I1 => count(5),
      I2 => \clk_ratio_reg_n_0_[2]\,
      I3 => count(3),
      O => busy1_carry_i_3_n_0
    );
busy1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0081"
    )
        port map (
      I0 => count(1),
      I1 => \clk_ratio_reg_n_0_[2]\,
      I2 => count(2),
      I3 => count(0),
      O => busy1_carry_i_4_n_0
    );
busy_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => state_i_1_n_0,
      PRE => rst,
      Q => spiBusy
    );
\buttonReg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => stateReg(1),
      I1 => spiBusy,
      I2 => stateReg(0),
      O => E(0)
    );
\clk_ratio[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF04"
    )
        port map (
      I0 => state,
      I1 => \count_reg[0]_0\,
      I2 => rst,
      I3 => \clk_ratio_reg_n_0_[2]\,
      O => \clk_ratio[2]_i_1_n_0\
    );
\clk_ratio[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB00"
    )
        port map (
      I0 => rst,
      I1 => \count_reg[0]_0\,
      I2 => state,
      I3 => \clk_ratio_reg_n_0_[31]\,
      O => \clk_ratio[31]_i_1_n_0\
    );
\clk_ratio_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \clk_ratio[2]_i_1_n_0\,
      Q => \clk_ratio_reg_n_0_[2]\,
      R => '0'
    );
\clk_ratio_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => \clk_ratio[31]_i_1_n_0\,
      Q => \clk_ratio_reg_n_0_[31]\,
      R => '0'
    );
\clk_toggles[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[0]\,
      O => clk_toggles(0)
    );
\clk_toggles[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00007FFFFFFF0000"
    )
        port map (
      I0 => \clk_toggles[1]_i_2_n_0\,
      I1 => \clk_toggles_reg_n_0_[5]\,
      I2 => \clk_toggles_reg_n_0_[4]\,
      I3 => \clk_toggles_reg_n_0_[6]\,
      I4 => \clk_toggles_reg_n_0_[1]\,
      I5 => \clk_toggles_reg_n_0_[0]\,
      O => clk_toggles(1)
    );
\clk_toggles[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[3]\,
      O => \clk_toggles[1]_i_2_n_0\
    );
\clk_toggles[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[1]\,
      I2 => \clk_toggles_reg_n_0_[0]\,
      O => \clk_toggles[2]_i_1_n_0\
    );
\clk_toggles[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[3]\,
      I1 => \clk_toggles_reg_n_0_[2]\,
      I2 => \clk_toggles_reg_n_0_[0]\,
      I3 => \clk_toggles_reg_n_0_[1]\,
      O => \clk_toggles[3]_i_1_n_0\
    );
\clk_toggles[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => \ss_n[0]_i_2_n_0\,
      I1 => \clk_toggles_reg_n_0_[1]\,
      I2 => \clk_toggles_reg_n_0_[0]\,
      I3 => \clk_toggles_reg_n_0_[3]\,
      I4 => \clk_toggles_reg_n_0_[2]\,
      I5 => \clk_toggles_reg_n_0_[4]\,
      O => clk_toggles(4)
    );
\clk_toggles[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8288888888888888"
    )
        port map (
      I0 => \ss_n[0]_i_2_n_0\,
      I1 => \clk_toggles_reg_n_0_[5]\,
      I2 => \clk_toggles[5]_i_2_n_0\,
      I3 => \clk_toggles_reg_n_0_[3]\,
      I4 => \clk_toggles_reg_n_0_[2]\,
      I5 => \clk_toggles_reg_n_0_[4]\,
      O => clk_toggles(5)
    );
\clk_toggles[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[0]\,
      I1 => \clk_toggles_reg_n_0_[1]\,
      O => \clk_toggles[5]_i_2_n_0\
    );
\clk_toggles[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => rst,
      I1 => \count_reg[0]_0\,
      I2 => state,
      O => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles[6]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \busy1__10\,
      I1 => state,
      I2 => rst,
      O => clk_toggles0
    );
\clk_toggles[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFDF00"
    )
        port map (
      I0 => \clk_toggles[6]_i_4_n_0\,
      I1 => \clk_toggles_reg_n_0_[1]\,
      I2 => \clk_toggles_reg_n_0_[0]\,
      I3 => \clk_toggles_reg_n_0_[6]\,
      I4 => \clk_toggles[6]_i_5_n_0\,
      O => clk_toggles(6)
    );
\clk_toggles[6]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00001000"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[3]\,
      I1 => \clk_toggles_reg_n_0_[2]\,
      I2 => \clk_toggles_reg_n_0_[5]\,
      I3 => \clk_toggles_reg_n_0_[4]\,
      I4 => \clk_toggles_reg_n_0_[1]\,
      O => \clk_toggles[6]_i_4_n_0\
    );
\clk_toggles[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[5]\,
      I1 => \clk_toggles_reg_n_0_[1]\,
      I2 => \clk_toggles_reg_n_0_[0]\,
      I3 => \clk_toggles_reg_n_0_[3]\,
      I4 => \clk_toggles_reg_n_0_[2]\,
      I5 => \clk_toggles_reg_n_0_[4]\,
      O => \clk_toggles[6]_i_5_n_0\
    );
\clk_toggles_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => clk_toggles(0),
      Q => \clk_toggles_reg_n_0_[0]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => clk_toggles(1),
      Q => \clk_toggles_reg_n_0_[1]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => \clk_toggles[2]_i_1_n_0\,
      Q => \clk_toggles_reg_n_0_[2]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => \clk_toggles[3]_i_1_n_0\,
      Q => \clk_toggles_reg_n_0_[3]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => clk_toggles(4),
      Q => \clk_toggles_reg_n_0_[4]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => clk_toggles(5),
      Q => \clk_toggles_reg_n_0_[5]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\clk_toggles_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => clk_toggles0,
      D => clk_toggles(6),
      Q => \clk_toggles_reg_n_0_[6]\,
      R => \clk_toggles[6]_i_1_n_0\
    );
\count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ECEF3030"
    )
        port map (
      I0 => \busy1__10\,
      I1 => rst,
      I2 => state,
      I3 => \count_reg[0]_0\,
      I4 => count(0),
      O => \count[0]_i_1_n_0\
    );
\count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \count_reg[8]_i_2_n_7\,
      I1 => \busy1__10\,
      O => \count[1]_i_1_n_0\
    );
\count[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \count_reg[8]_i_2_n_6\,
      I1 => \busy1__10\,
      O => \count[2]_i_1_n_0\
    );
\count[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3022"
    )
        port map (
      I0 => \count_reg[0]_0\,
      I1 => rst,
      I2 => \busy1__10\,
      I3 => state,
      O => assert_data0
    );
\count[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"54"
    )
        port map (
      I0 => rst,
      I1 => state,
      I2 => \count_reg[0]_0\,
      O => \count[31]_i_2_n_0\
    );
\count[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \count_reg[8]_i_2_n_5\,
      I1 => \busy1__10\,
      O => \count[3]_i_1_n_0\
    );
\count[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \count_reg[8]_i_2_n_4\,
      I1 => \busy1__10\,
      O => \count[4]_i_1_n_0\
    );
\count[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \count_reg[0]_0\,
      I1 => rst,
      I2 => state,
      O => \count[5]_i_1_n_0\
    );
\count[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \count_reg[8]_i_1_n_7\,
      I1 => \busy1__10\,
      O => \count[5]_i_2_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \count[0]_i_1_n_0\,
      Q => count(0),
      R => '0'
    );
\count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[12]_i_1_n_6\,
      Q => count(10),
      R => assert_data0
    );
\count_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[12]_i_1_n_5\,
      Q => count(11),
      R => assert_data0
    );
\count_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[12]_i_1_n_4\,
      Q => count(12),
      R => assert_data0
    );
\count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[8]_i_1_n_0\,
      CO(3) => \count_reg[12]_i_1_n_0\,
      CO(2) => \count_reg[12]_i_1_n_1\,
      CO(1) => \count_reg[12]_i_1_n_2\,
      CO(0) => \count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[12]_i_1_n_4\,
      O(2) => \count_reg[12]_i_1_n_5\,
      O(1) => \count_reg[12]_i_1_n_6\,
      O(0) => \count_reg[12]_i_1_n_7\,
      S(3 downto 0) => count(12 downto 9)
    );
\count_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[16]_i_1_n_7\,
      Q => count(13),
      R => assert_data0
    );
\count_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[16]_i_1_n_6\,
      Q => count(14),
      R => assert_data0
    );
\count_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[16]_i_1_n_5\,
      Q => count(15),
      R => assert_data0
    );
\count_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[16]_i_1_n_4\,
      Q => count(16),
      R => assert_data0
    );
\count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[12]_i_1_n_0\,
      CO(3) => \count_reg[16]_i_1_n_0\,
      CO(2) => \count_reg[16]_i_1_n_1\,
      CO(1) => \count_reg[16]_i_1_n_2\,
      CO(0) => \count_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[16]_i_1_n_4\,
      O(2) => \count_reg[16]_i_1_n_5\,
      O(1) => \count_reg[16]_i_1_n_6\,
      O(0) => \count_reg[16]_i_1_n_7\,
      S(3 downto 0) => count(16 downto 13)
    );
\count_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[20]_i_1_n_7\,
      Q => count(17),
      R => assert_data0
    );
\count_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[20]_i_1_n_6\,
      Q => count(18),
      R => assert_data0
    );
\count_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[20]_i_1_n_5\,
      Q => count(19),
      R => assert_data0
    );
\count_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count[1]_i_1_n_0\,
      Q => count(1),
      S => \count[5]_i_1_n_0\
    );
\count_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[20]_i_1_n_4\,
      Q => count(20),
      R => assert_data0
    );
\count_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[16]_i_1_n_0\,
      CO(3) => \count_reg[20]_i_1_n_0\,
      CO(2) => \count_reg[20]_i_1_n_1\,
      CO(1) => \count_reg[20]_i_1_n_2\,
      CO(0) => \count_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[20]_i_1_n_4\,
      O(2) => \count_reg[20]_i_1_n_5\,
      O(1) => \count_reg[20]_i_1_n_6\,
      O(0) => \count_reg[20]_i_1_n_7\,
      S(3 downto 0) => count(20 downto 17)
    );
\count_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[24]_i_1_n_7\,
      Q => count(21),
      R => assert_data0
    );
\count_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[24]_i_1_n_6\,
      Q => count(22),
      R => assert_data0
    );
\count_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[24]_i_1_n_5\,
      Q => count(23),
      R => assert_data0
    );
\count_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[24]_i_1_n_4\,
      Q => count(24),
      R => assert_data0
    );
\count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[20]_i_1_n_0\,
      CO(3) => \count_reg[24]_i_1_n_0\,
      CO(2) => \count_reg[24]_i_1_n_1\,
      CO(1) => \count_reg[24]_i_1_n_2\,
      CO(0) => \count_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[24]_i_1_n_4\,
      O(2) => \count_reg[24]_i_1_n_5\,
      O(1) => \count_reg[24]_i_1_n_6\,
      O(0) => \count_reg[24]_i_1_n_7\,
      S(3 downto 0) => count(24 downto 21)
    );
\count_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[28]_i_1_n_7\,
      Q => count(25),
      R => assert_data0
    );
\count_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[28]_i_1_n_6\,
      Q => count(26),
      R => assert_data0
    );
\count_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[28]_i_1_n_5\,
      Q => count(27),
      R => assert_data0
    );
\count_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[28]_i_1_n_4\,
      Q => count(28),
      R => assert_data0
    );
\count_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[24]_i_1_n_0\,
      CO(3) => \count_reg[28]_i_1_n_0\,
      CO(2) => \count_reg[28]_i_1_n_1\,
      CO(1) => \count_reg[28]_i_1_n_2\,
      CO(0) => \count_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[28]_i_1_n_4\,
      O(2) => \count_reg[28]_i_1_n_5\,
      O(1) => \count_reg[28]_i_1_n_6\,
      O(0) => \count_reg[28]_i_1_n_7\,
      S(3 downto 0) => count(28 downto 25)
    );
\count_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[31]_i_3_n_7\,
      Q => count(29),
      R => assert_data0
    );
\count_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count[2]_i_1_n_0\,
      Q => count(2),
      S => \count[5]_i_1_n_0\
    );
\count_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[31]_i_3_n_6\,
      Q => count(30),
      R => assert_data0
    );
\count_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[31]_i_3_n_5\,
      Q => count(31),
      R => assert_data0
    );
\count_reg[31]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[28]_i_1_n_0\,
      CO(3 downto 2) => \NLW_count_reg[31]_i_3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \count_reg[31]_i_3_n_2\,
      CO(0) => \count_reg[31]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_count_reg[31]_i_3_O_UNCONNECTED\(3),
      O(2) => \count_reg[31]_i_3_n_5\,
      O(1) => \count_reg[31]_i_3_n_6\,
      O(0) => \count_reg[31]_i_3_n_7\,
      S(3) => '0',
      S(2 downto 0) => count(31 downto 29)
    );
\count_reg[3]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count[3]_i_1_n_0\,
      Q => count(3),
      S => \count[5]_i_1_n_0\
    );
\count_reg[4]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count[4]_i_1_n_0\,
      Q => count(4),
      S => \count[5]_i_1_n_0\
    );
\count_reg[5]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count[5]_i_2_n_0\,
      Q => count(5),
      S => \count[5]_i_1_n_0\
    );
\count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[8]_i_1_n_6\,
      Q => count(6),
      R => assert_data0
    );
\count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[8]_i_1_n_5\,
      Q => count(7),
      R => assert_data0
    );
\count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[8]_i_1_n_4\,
      Q => count(8),
      R => assert_data0
    );
\count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \count_reg[8]_i_2_n_0\,
      CO(3) => \count_reg[8]_i_1_n_0\,
      CO(2) => \count_reg[8]_i_1_n_1\,
      CO(1) => \count_reg[8]_i_1_n_2\,
      CO(0) => \count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[8]_i_1_n_4\,
      O(2) => \count_reg[8]_i_1_n_5\,
      O(1) => \count_reg[8]_i_1_n_6\,
      O(0) => \count_reg[8]_i_1_n_7\,
      S(3 downto 0) => count(8 downto 5)
    );
\count_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \count_reg[8]_i_2_n_0\,
      CO(2) => \count_reg[8]_i_2_n_1\,
      CO(1) => \count_reg[8]_i_2_n_2\,
      CO(0) => \count_reg[8]_i_2_n_3\,
      CYINIT => count(0),
      DI(3 downto 0) => B"0000",
      O(3) => \count_reg[8]_i_2_n_4\,
      O(2) => \count_reg[8]_i_2_n_5\,
      O(1) => \count_reg[8]_i_2_n_6\,
      O(0) => \count_reg[8]_i_2_n_7\,
      S(3 downto 0) => count(4 downto 1)
    );
\count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \count[31]_i_2_n_0\,
      D => \count_reg[12]_i_1_n_7\,
      Q => count(9),
      R => assert_data0
    );
\heldDirectionReg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => leftPulseReg1,
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      I2 => stateReg(1),
      I3 => spiBusy,
      I4 => stateReg(0),
      I5 => \heldDirectionReg_reg[0]\,
      O => \FSM_sequential_stateReg_reg[1]_1\
    );
\heldDirectionReg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => rightPulseReg_i_2_n_0,
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      I2 => stateReg(1),
      I3 => spiBusy,
      I4 => stateReg(0),
      I5 => \heldDirectionReg_reg[1]\,
      O => \FSM_sequential_stateReg_reg[1]_0\
    );
\heldDirectionReg[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C7F7"
    )
        port map (
      I0 => rightPulseReg_i_2_n_0,
      I1 => \heldDirectionReg_reg[1]\,
      I2 => \heldDirectionReg_reg[0]\,
      I3 => leftPulseReg1,
      O => \heldDirectionReg[1]_i_2_n_0\
    );
jstk_mosi_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => mosi_tristate_oe_reg_n_0,
      I1 => jstk_mosi_0,
      O => jstk_mosi
    );
jstk_mosi_INST_0_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA00FF0080000000"
    )
        port map (
      I0 => \ss_n[0]_i_2_n_0\,
      I1 => mosi114_in,
      I2 => assert_data_reg_n_0,
      I3 => state,
      I4 => \busy1__10\,
      I5 => jstk_mosi_0,
      O => assert_data_reg_0
    );
leftPulseReg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000DF00"
    )
        port map (
      I0 => leftPulseReg_reg,
      I1 => \heldDirectionReg_reg[1]\,
      I2 => \heldDirectionReg_reg[0]\,
      I3 => leftPulseReg1,
      I4 => leftPulseReg_i_4_n_0,
      O => leftPulseReg
    );
leftPulseReg_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0057"
    )
        port map (
      I0 => \^rx_data_reg[17]_0\(14),
      I1 => \^rx_data_reg[17]_0\(12),
      I2 => \^rx_data_reg[17]_0\(13),
      I3 => \^rx_data_reg[17]_0\(15),
      O => leftPulseReg1
    );
leftPulseReg_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => stateReg(0),
      I1 => spiBusy,
      I2 => stateReg(1),
      O => leftPulseReg_i_4_n_0
    );
mosi1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => mosi114_in,
      CO(2) => mosi1_carry_n_1,
      CO(1) => mosi1_carry_n_2,
      CO(0) => mosi1_carry_n_3,
      CYINIT => '0',
      DI(3) => mosi1_carry_i_1_n_0,
      DI(2) => mosi1_carry_i_2_n_0,
      DI(1) => mosi1_carry_i_3_n_0,
      DI(0) => mosi1_carry_i_4_n_0,
      O(3 downto 0) => NLW_mosi1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => mosi1_carry_i_5_n_0,
      S(2) => mosi1_carry_i_6_n_0,
      S(1) => mosi1_carry_i_7_n_0,
      S(0) => mosi1_carry_i_8_n_0
    );
mosi1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \clk_ratio_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[6]\,
      O => mosi1_carry_i_1_n_0
    );
mosi1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \clk_ratio_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[5]\,
      O => mosi1_carry_i_2_n_0
    );
mosi1_carry_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2A"
    )
        port map (
      I0 => \clk_ratio_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[3]\,
      I2 => \clk_toggles_reg_n_0_[2]\,
      O => mosi1_carry_i_3_n_0
    );
mosi1_carry_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"70"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[1]\,
      I1 => \clk_toggles_reg_n_0_[0]\,
      I2 => \clk_ratio_reg_n_0_[2]\,
      O => mosi1_carry_i_4_n_0
    );
mosi1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[6]\,
      I1 => \clk_ratio_reg_n_0_[2]\,
      O => mosi1_carry_i_5_n_0
    );
mosi1_carry_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"41"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[4]\,
      I1 => \clk_toggles_reg_n_0_[5]\,
      I2 => \clk_ratio_reg_n_0_[2]\,
      O => mosi1_carry_i_6_n_0
    );
mosi1_carry_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"81"
    )
        port map (
      I0 => \clk_ratio_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[2]\,
      I2 => \clk_toggles_reg_n_0_[3]\,
      O => mosi1_carry_i_7_n_0
    );
mosi1_carry_i_8: unisim.vcomponents.LUT3
    generic map(
      INIT => X"81"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[1]\,
      I1 => \clk_toggles_reg_n_0_[0]\,
      I2 => \clk_ratio_reg_n_0_[2]\,
      O => mosi1_carry_i_8_n_0
    );
mosi_tristate_oe_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_buffer_reg_n_0_[55]\,
      I1 => mosi_tristate_oe_i_2_n_0,
      I2 => mosi_tristate_oe_reg_n_0,
      O => mosi_tristate_oe_i_1_n_0
    );
mosi_tristate_oe_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D5FF00FF"
    )
        port map (
      I0 => \ss_n[0]_i_2_n_0\,
      I1 => mosi114_in,
      I2 => assert_data_reg_n_0,
      I3 => state,
      I4 => \busy1__10\,
      O => mosi_tristate_oe_i_2_n_0
    );
mosi_tristate_oe_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => mosi_tristate_oe_i_1_n_0,
      Q => mosi_tristate_oe_reg_n_0,
      R => '0'
    );
p_1_out_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => p_1_out_carry_n_0,
      CO(2) => p_1_out_carry_n_1,
      CO(1) => p_1_out_carry_n_2,
      CO(0) => p_1_out_carry_n_3,
      CYINIT => '1',
      DI(3) => \clk_toggles_reg_n_0_[3]\,
      DI(2) => \clk_toggles_reg_n_0_[2]\,
      DI(1) => \clk_toggles_reg_n_0_[1]\,
      DI(0) => \clk_toggles_reg_n_0_[0]\,
      O(3 downto 0) => NLW_p_1_out_carry_O_UNCONNECTED(3 downto 0),
      S(3) => p_1_out_carry_i_1_n_0,
      S(2) => p_1_out_carry_i_2_n_0,
      S(1) => p_1_out_carry_i_3_n_0,
      S(0) => p_1_out_carry_i_4_n_0
    );
\p_1_out_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => p_1_out_carry_n_0,
      CO(3) => \NLW_p_1_out_carry__0_CO_UNCONNECTED\(3),
      CO(2) => \p_1_out_carry__0_n_1\,
      CO(1) => \p_1_out_carry__0_n_2\,
      CO(0) => \p_1_out_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \clk_toggles_reg_n_0_[6]\,
      DI(1) => \clk_toggles_reg_n_0_[5]\,
      DI(0) => \clk_toggles_reg_n_0_[4]\,
      O(3 downto 0) => \NLW_p_1_out_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \p_1_out_carry__0_i_1_n_0\,
      S(1) => \p_1_out_carry__0_i_2_n_0\,
      S(0) => \p_1_out_carry__0_i_3_n_0\
    );
\p_1_out_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[6]\,
      I1 => \clk_ratio_reg_n_0_[2]\,
      O => \p_1_out_carry__0_i_1_n_0\
    );
\p_1_out_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[5]\,
      I1 => \clk_ratio_reg_n_0_[2]\,
      O => \p_1_out_carry__0_i_2_n_0\
    );
\p_1_out_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[4]\,
      I1 => \clk_ratio_reg_n_0_[2]\,
      O => \p_1_out_carry__0_i_3_n_0\
    );
p_1_out_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[3]\,
      O => p_1_out_carry_i_1_n_0
    );
p_1_out_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[2]\,
      O => p_1_out_carry_i_2_n_0
    );
p_1_out_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[1]\,
      O => p_1_out_carry_i_3_n_0
    );
p_1_out_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \clk_ratio_reg_n_0_[2]\,
      I1 => \clk_toggles_reg_n_0_[0]\,
      O => p_1_out_carry_i_4_n_0
    );
\repeatPollCount[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(0),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(0)
    );
\repeatPollCount[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(9),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(10)
    );
\repeatPollCount[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(10),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(11)
    );
\repeatPollCount[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(11),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(12)
    );
\repeatPollCount[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(12),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(13)
    );
\repeatPollCount[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(13),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(14)
    );
\repeatPollCount[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(14),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(15)
    );
\repeatPollCount[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(15),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(16)
    );
\repeatPollCount[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(16),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(17)
    );
\repeatPollCount[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(17),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(18)
    );
\repeatPollCount[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(18),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(19)
    );
\repeatPollCount[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(0),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(1)
    );
\repeatPollCount[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(19),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(20)
    );
\repeatPollCount[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(20),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(21)
    );
\repeatPollCount[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(21),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(22)
    );
\repeatPollCount[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(22),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(23)
    );
\repeatPollCount[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(23),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(24)
    );
\repeatPollCount[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(24),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(25)
    );
\repeatPollCount[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(25),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(26)
    );
\repeatPollCount[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(26),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(27)
    );
\repeatPollCount[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(27),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(28)
    );
\repeatPollCount[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(28),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(29)
    );
\repeatPollCount[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(1),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(2)
    );
\repeatPollCount[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(29),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(30)
    );
\repeatPollCount[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(30),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(31)
    );
\repeatPollCount[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(2),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(3)
    );
\repeatPollCount[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(3),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(4)
    );
\repeatPollCount[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(4),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(5)
    );
\repeatPollCount[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(5),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(6)
    );
\repeatPollCount[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(6),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(7)
    );
\repeatPollCount[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(7),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(8)
    );
\repeatPollCount[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount__0\(8),
      I1 => \heldDirectionReg[1]_i_2_n_0\,
      O => D(9)
    );
rightPulseReg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000AA2A"
    )
        port map (
      I0 => rightPulseReg_i_2_n_0,
      I1 => leftPulseReg_reg,
      I2 => \heldDirectionReg_reg[1]\,
      I3 => \heldDirectionReg_reg[0]\,
      I4 => leftPulseReg_i_4_n_0,
      O => rightPulseReg
    );
rightPulseReg_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => \^rx_data_reg[17]_0\(15),
      I1 => \^rx_data_reg[17]_0\(14),
      I2 => rightPulseReg_i_3_n_0,
      O => rightPulseReg_i_2_n_0
    );
rightPulseReg_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"777777777777777F"
    )
        port map (
      I0 => \^rx_data_reg[17]_0\(13),
      I1 => \^rx_data_reg[17]_0\(12),
      I2 => \^rx_data_reg[17]_0\(10),
      I3 => \^rx_data_reg[17]_0\(11),
      I4 => \^rx_data_reg[17]_0\(8),
      I5 => \^rx_data_reg[17]_0\(9),
      O => rightPulseReg_i_3_n_0
    );
\rx_buffer[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000040"
    )
        port map (
      I0 => rst,
      I1 => state,
      I2 => \busy1__10\,
      I3 => \^jstk_cs\,
      I4 => \p_1_out_carry__0_n_1\,
      I5 => assert_data_reg_n_0,
      O => rx_buffer0
    );
\rx_buffer_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => jstk_miso,
      Q => \rx_buffer__0\(0),
      R => '0'
    );
\rx_buffer_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(9),
      Q => \rx_buffer__0\(10),
      R => '0'
    );
\rx_buffer_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(10),
      Q => \rx_buffer__0\(11),
      R => '0'
    );
\rx_buffer_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(11),
      Q => \rx_buffer__0\(12),
      R => '0'
    );
\rx_buffer_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(12),
      Q => \rx_buffer__0\(13),
      R => '0'
    );
\rx_buffer_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(13),
      Q => \rx_buffer__0\(14),
      R => '0'
    );
\rx_buffer_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(14),
      Q => \rx_buffer__0\(15),
      R => '0'
    );
\rx_buffer_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(15),
      Q => \rx_buffer__0\(16),
      R => '0'
    );
\rx_buffer_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(16),
      Q => \rx_buffer__0\(17),
      R => '0'
    );
\rx_buffer_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(0),
      Q => \rx_buffer__0\(1),
      R => '0'
    );
\rx_buffer_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(1),
      Q => \rx_buffer__0\(2),
      R => '0'
    );
\rx_buffer_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(2),
      Q => \rx_buffer__0\(3),
      R => '0'
    );
\rx_buffer_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(3),
      Q => \rx_buffer__0\(4),
      R => '0'
    );
\rx_buffer_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(4),
      Q => \rx_buffer__0\(5),
      R => '0'
    );
\rx_buffer_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(5),
      Q => \rx_buffer__0\(6),
      R => '0'
    );
\rx_buffer_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(6),
      Q => \rx_buffer__0\(7),
      R => '0'
    );
\rx_buffer_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(7),
      Q => \rx_buffer__0\(8),
      R => '0'
    );
\rx_buffer_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => rx_buffer0,
      D => \rx_buffer__0\(8),
      Q => \rx_buffer__0\(9),
      R => '0'
    );
\rx_data[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \busy1__10\,
      I1 => state,
      I2 => \ss_n[0]_i_2_n_0\,
      O => \rx_data[17]_i_1_n_0\
    );
\rx_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(0),
      Q => \^rx_data_reg[17]_0\(0)
    );
\rx_data_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(10),
      Q => \^rx_data_reg[17]_0\(10)
    );
\rx_data_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(11),
      Q => \^rx_data_reg[17]_0\(11)
    );
\rx_data_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(12),
      Q => \^rx_data_reg[17]_0\(12)
    );
\rx_data_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(13),
      Q => \^rx_data_reg[17]_0\(13)
    );
\rx_data_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(14),
      Q => \^rx_data_reg[17]_0\(14)
    );
\rx_data_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(15),
      Q => \^rx_data_reg[17]_0\(15)
    );
\rx_data_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(16),
      Q => \^rx_data_reg[17]_0\(16)
    );
\rx_data_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(17),
      Q => \^rx_data_reg[17]_0\(17)
    );
\rx_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(1),
      Q => \^rx_data_reg[17]_0\(1)
    );
\rx_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(2),
      Q => \^rx_data_reg[17]_0\(2)
    );
\rx_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(3),
      Q => \^rx_data_reg[17]_0\(3)
    );
\rx_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(4),
      Q => \^rx_data_reg[17]_0\(4)
    );
\rx_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(5),
      Q => \^rx_data_reg[17]_0\(5)
    );
\rx_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(6),
      Q => \^rx_data_reg[17]_0\(6)
    );
\rx_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(7),
      Q => \^rx_data_reg[17]_0\(7)
    );
\rx_data_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(8),
      Q => \^rx_data_reg[17]_0\(8)
    );
\rx_data_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_data[17]_i_1_n_0\,
      CLR => rst,
      D => \rx_buffer__0\(9),
      Q => \^rx_data_reg[17]_0\(9)
    );
sclk_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFEFAAAA00100000"
    )
        port map (
      I0 => rst,
      I1 => \^jstk_cs\,
      I2 => \busy1__10\,
      I3 => sclk_i_2_n_0,
      I4 => state,
      I5 => \^jstk_sclk\,
      O => sclk_i_1_n_0
    );
sclk_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8080800080808080"
    )
        port map (
      I0 => \clk_toggles_reg_n_0_[5]\,
      I1 => \clk_toggles_reg_n_0_[4]\,
      I2 => \clk_toggles_reg_n_0_[6]\,
      I3 => \clk_toggles_reg_n_0_[0]\,
      I4 => \clk_toggles_reg_n_0_[1]\,
      I5 => \clk_toggles[1]_i_2_n_0\,
      O => sclk_i_2_n_0
    );
sclk_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => sclk_i_1_n_0,
      Q => \^jstk_sclk\,
      R => '0'
    );
\ss_n[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3B"
    )
        port map (
      I0 => \busy1__10\,
      I1 => state,
      I2 => \ss_n[0]_i_2_n_0\,
      O => \ss_n[0]_i_1_n_0\
    );
\ss_n[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF7FFFFFFFFFFFFF"
    )
        port map (
      I0 => \clk_toggles[1]_i_2_n_0\,
      I1 => \clk_toggles_reg_n_0_[5]\,
      I2 => \clk_toggles_reg_n_0_[4]\,
      I3 => \clk_toggles_reg_n_0_[1]\,
      I4 => \clk_toggles_reg_n_0_[6]\,
      I5 => \clk_toggles_reg_n_0_[0]\,
      O => \ss_n[0]_i_2_n_0\
    );
\ss_n_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => \ss_n[0]_i_1_n_0\,
      PRE => rst,
      Q => \^jstk_cs\
    );
state_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F7C4"
    )
        port map (
      I0 => \busy1__10\,
      I1 => state,
      I2 => \ss_n[0]_i_2_n_0\,
      I3 => \count_reg[0]_0\,
      O => state_i_1_n_0
    );
state_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => state_i_1_n_0,
      Q => state
    );
\tx_buffer[54]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"777F7F7F44404040"
    )
        port map (
      I0 => state,
      I1 => assert_data0,
      I2 => \clk_toggles[6]_i_1_n_0\,
      I3 => mosi114_in,
      I4 => assert_data_reg_n_0,
      I5 => \tx_buffer_reg_n_0_[54]\,
      O => \tx_buffer[54]_i_1_n_0\
    );
\tx_buffer[55]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFBFBFB000B0B0"
    )
        port map (
      I0 => \tx_buffer_reg_n_0_[54]\,
      I1 => state,
      I2 => assert_data0,
      I3 => \clk_toggles[6]_i_1_n_0\,
      I4 => \tx_buffer[55]_i_2_n_0\,
      I5 => \tx_buffer_reg_n_0_[55]\,
      O => \tx_buffer[55]_i_1_n_0\
    );
\tx_buffer[55]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => mosi114_in,
      I1 => assert_data_reg_n_0,
      O => \tx_buffer[55]_i_2_n_0\
    );
\tx_buffer_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tx_buffer[54]_i_1_n_0\,
      Q => \tx_buffer_reg_n_0_[54]\,
      R => '0'
    );
\tx_buffer_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tx_buffer[55]_i_1_n_0\,
      Q => \tx_buffer_reg_n_0_[55]\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game_tetris_jstk2_0_0_tetris_jstk2 is
  port (
    move_left : out STD_LOGIC;
    move_right : out STD_LOGIC;
    jstk_cs : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    assert_data_reg : out STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 1 downto 0 );
    raw_x : out STD_LOGIC_VECTOR ( 7 downto 0 );
    raw_y : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    jstk_mosi_0 : in STD_LOGIC;
    jstk_miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of tetris_game_tetris_jstk2_0_0_tetris_jstk2 : entity is "tetris_jstk2";
end tetris_game_tetris_jstk2_0_0_tetris_jstk2;

architecture STRUCTURE of tetris_game_tetris_jstk2_0_0_tetris_jstk2 is
  signal \heldDirectionReg_reg_n_0_[0]\ : STD_LOGIC;
  signal \heldDirectionReg_reg_n_0_[1]\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal leftPulseReg : STD_LOGIC;
  signal leftPulseReg15_in : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__0_n_0\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__0_n_1\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__0_n_2\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__0_n_3\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__1_n_0\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__1_n_1\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__1_n_2\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__1_n_3\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__2_n_1\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__2_n_2\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry__2_n_3\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry_n_0\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \leftPulseReg1_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal leftPulseReg_i_2_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 31 downto 0 );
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
  signal \repeatPollCount__0\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \repeatPollCount_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[16]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[16]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[16]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[20]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[20]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[20]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[24]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[24]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[24]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[28]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[28]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[28]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \repeatPollCount_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \repeatPollCount_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \repeatPollCount_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[0]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[10]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[11]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[12]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[13]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[14]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[15]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[16]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[17]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[18]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[19]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[1]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[20]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[21]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[22]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[23]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[24]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[25]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[26]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[27]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[28]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[29]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[2]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[30]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[31]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[3]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[4]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[5]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[6]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[7]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[8]\ : STD_LOGIC;
  signal \repeatPollCount_reg_n_0_[9]\ : STD_LOGIC;
  signal rightPulseReg : STD_LOGIC;
  signal spiRxFrame : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal spiStart : STD_LOGIC;
  signal spiStart_reg_n_0 : STD_LOGIC;
  signal spi_inst_n_4 : STD_LOGIC;
  signal spi_inst_n_5 : STD_LOGIC;
  signal spi_inst_n_6 : STD_LOGIC;
  signal spi_inst_n_7 : STD_LOGIC;
  signal stateReg : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \stateReg1__15\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__0_n_3\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__1_n_3\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_1\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_2\ : STD_LOGIC;
  signal \stateReg1_carry__2_n_3\ : STD_LOGIC;
  signal \stateReg1_carry_i_1__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_1__1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_1__2_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_1_n_0 : STD_LOGIC;
  signal \stateReg1_carry_i_2__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_2__1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_2__2_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_2_n_0 : STD_LOGIC;
  signal \stateReg1_carry_i_3__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_3__1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_3__2_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_3_n_0 : STD_LOGIC;
  signal \stateReg1_carry_i_4__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_4__1_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_4__2_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_4_n_0 : STD_LOGIC;
  signal \stateReg1_carry_i_5__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_5__1_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_5_n_0 : STD_LOGIC;
  signal \stateReg1_carry_i_6__0_n_0\ : STD_LOGIC;
  signal \stateReg1_carry_i_6__1_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_6_n_0 : STD_LOGIC;
  signal \stateReg1_carry_i_7__0_n_0\ : STD_LOGIC;
  signal stateReg1_carry_i_7_n_0 : STD_LOGIC;
  signal stateReg1_carry_i_8_n_0 : STD_LOGIC;
  signal stateReg1_carry_n_0 : STD_LOGIC;
  signal stateReg1_carry_n_1 : STD_LOGIC;
  signal stateReg1_carry_n_2 : STD_LOGIC;
  signal stateReg1_carry_n_3 : STD_LOGIC;
  signal xValueReg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_leftPulseReg1_inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_leftPulseReg1_inferred__1/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_leftPulseReg1_inferred__1/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_leftPulseReg1_inferred__1/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pollCount_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_repeatPollCount_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_repeatPollCount_reg[31]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_stateReg1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_stateReg1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[0]\ : label is "starttransfer:01,waitbusyhigh:10,waitdone:11,waitpoll:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_stateReg_reg[1]\ : label is "starttransfer:01,waitbusyhigh:10,waitdone:11,waitpoll:00";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \leftPulseReg1_inferred__1/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \leftPulseReg1_inferred__1/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \leftPulseReg1_inferred__1/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \leftPulseReg1_inferred__1/i__carry__2\ : label is 11;
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \pollCount_reg[0]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[28]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pollCount_reg[8]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[16]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[20]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[24]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[28]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[31]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \repeatPollCount_reg[8]_i_2\ : label is 35;
  attribute COMPARATOR_THRESHOLD of stateReg1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \stateReg1_carry__2\ : label is 11;
begin
\FSM_sequential_stateReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => spi_inst_n_4,
      Q => stateReg(0),
      R => rst
    );
\FSM_sequential_stateReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => spi_inst_n_5,
      Q => stateReg(1),
      R => rst
    );
\buttonReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => spiRxFrame(16),
      Q => Q(0),
      R => rst
    );
\buttonReg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => spiRxFrame(17),
      Q => Q(1),
      R => rst
    );
\heldDirectionReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => spi_inst_n_7,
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
      D => spi_inst_n_6,
      Q => \heldDirectionReg_reg_n_0_[1]\,
      R => rst
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[15]\,
      I1 => \repeatPollCount_reg_n_0_[14]\,
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[13]\,
      I1 => \repeatPollCount_reg_n_0_[12]\,
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[11]\,
      I1 => \repeatPollCount_reg_n_0_[10]\,
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[9]\,
      I1 => \repeatPollCount_reg_n_0_[8]\,
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[14]\,
      I1 => \repeatPollCount_reg_n_0_[15]\,
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[12]\,
      I1 => \repeatPollCount_reg_n_0_[13]\,
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[10]\,
      I1 => \repeatPollCount_reg_n_0_[11]\,
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[8]\,
      I1 => \repeatPollCount_reg_n_0_[9]\,
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[23]\,
      I1 => \repeatPollCount_reg_n_0_[22]\,
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[21]\,
      I1 => \repeatPollCount_reg_n_0_[20]\,
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[19]\,
      I1 => \repeatPollCount_reg_n_0_[18]\,
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[17]\,
      I1 => \repeatPollCount_reg_n_0_[16]\,
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[22]\,
      I1 => \repeatPollCount_reg_n_0_[23]\,
      O => \i__carry__1_i_5_n_0\
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[20]\,
      I1 => \repeatPollCount_reg_n_0_[21]\,
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__1_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[18]\,
      I1 => \repeatPollCount_reg_n_0_[19]\,
      O => \i__carry__1_i_7_n_0\
    );
\i__carry__1_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[16]\,
      I1 => \repeatPollCount_reg_n_0_[17]\,
      O => \i__carry__1_i_8_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[30]\,
      I1 => \repeatPollCount_reg_n_0_[31]\,
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[29]\,
      I1 => \repeatPollCount_reg_n_0_[28]\,
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[27]\,
      I1 => \repeatPollCount_reg_n_0_[26]\,
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[25]\,
      I1 => \repeatPollCount_reg_n_0_[24]\,
      O => \i__carry__2_i_4_n_0\
    );
\i__carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[30]\,
      I1 => \repeatPollCount_reg_n_0_[31]\,
      O => \i__carry__2_i_5_n_0\
    );
\i__carry__2_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[28]\,
      I1 => \repeatPollCount_reg_n_0_[29]\,
      O => \i__carry__2_i_6_n_0\
    );
\i__carry__2_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[26]\,
      I1 => \repeatPollCount_reg_n_0_[27]\,
      O => \i__carry__2_i_7_n_0\
    );
\i__carry__2_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[24]\,
      I1 => \repeatPollCount_reg_n_0_[25]\,
      O => \i__carry__2_i_8_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[7]\,
      I1 => \repeatPollCount_reg_n_0_[6]\,
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[5]\,
      I1 => \repeatPollCount_reg_n_0_[4]\,
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[1]\,
      I1 => \repeatPollCount_reg_n_0_[0]\,
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[6]\,
      I1 => \repeatPollCount_reg_n_0_[7]\,
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[5]\,
      I1 => \repeatPollCount_reg_n_0_[4]\,
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[2]\,
      I1 => \repeatPollCount_reg_n_0_[3]\,
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \repeatPollCount_reg_n_0_[0]\,
      I1 => \repeatPollCount_reg_n_0_[1]\,
      O => \i__carry_i_7_n_0\
    );
\leftPulseReg1_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \leftPulseReg1_inferred__1/i__carry_n_0\,
      CO(2) => \leftPulseReg1_inferred__1/i__carry_n_1\,
      CO(1) => \leftPulseReg1_inferred__1/i__carry_n_2\,
      CO(0) => \leftPulseReg1_inferred__1/i__carry_n_3\,
      CYINIT => '1',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \repeatPollCount_reg_n_0_[3]\,
      DI(0) => \i__carry_i_3_n_0\,
      O(3 downto 0) => \NLW_leftPulseReg1_inferred__1/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_4_n_0\,
      S(2) => \i__carry_i_5_n_0\,
      S(1) => \i__carry_i_6_n_0\,
      S(0) => \i__carry_i_7_n_0\
    );
\leftPulseReg1_inferred__1/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \leftPulseReg1_inferred__1/i__carry_n_0\,
      CO(3) => \leftPulseReg1_inferred__1/i__carry__0_n_0\,
      CO(2) => \leftPulseReg1_inferred__1/i__carry__0_n_1\,
      CO(1) => \leftPulseReg1_inferred__1/i__carry__0_n_2\,
      CO(0) => \leftPulseReg1_inferred__1/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1_n_0\,
      DI(2) => \i__carry__0_i_2_n_0\,
      DI(1) => \i__carry__0_i_3_n_0\,
      DI(0) => \i__carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_leftPulseReg1_inferred__1/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_0\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\leftPulseReg1_inferred__1/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \leftPulseReg1_inferred__1/i__carry__0_n_0\,
      CO(3) => \leftPulseReg1_inferred__1/i__carry__1_n_0\,
      CO(2) => \leftPulseReg1_inferred__1/i__carry__1_n_1\,
      CO(1) => \leftPulseReg1_inferred__1/i__carry__1_n_2\,
      CO(0) => \leftPulseReg1_inferred__1/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1_n_0\,
      DI(2) => \i__carry__1_i_2_n_0\,
      DI(1) => \i__carry__1_i_3_n_0\,
      DI(0) => \i__carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_leftPulseReg1_inferred__1/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_5_n_0\,
      S(2) => \i__carry__1_i_6_n_0\,
      S(1) => \i__carry__1_i_7_n_0\,
      S(0) => \i__carry__1_i_8_n_0\
    );
\leftPulseReg1_inferred__1/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \leftPulseReg1_inferred__1/i__carry__1_n_0\,
      CO(3) => leftPulseReg15_in,
      CO(2) => \leftPulseReg1_inferred__1/i__carry__2_n_1\,
      CO(1) => \leftPulseReg1_inferred__1/i__carry__2_n_2\,
      CO(0) => \leftPulseReg1_inferred__1/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__2_i_1_n_0\,
      DI(2) => \i__carry__2_i_2_n_0\,
      DI(1) => \i__carry__2_i_3_n_0\,
      DI(0) => \i__carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_leftPulseReg1_inferred__1/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__2_i_5_n_0\,
      S(2) => \i__carry__2_i_6_n_0\,
      S(1) => \i__carry__2_i_7_n_0\,
      S(0) => \i__carry__2_i_8_n_0\
    );
leftPulseReg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFDF"
    )
        port map (
      I0 => leftPulseReg15_in,
      I1 => \repeatPollCount_reg_n_0_[3]\,
      I2 => \repeatPollCount_reg_n_0_[2]\,
      I3 => \repeatPollCount_reg_n_0_[1]\,
      I4 => \repeatPollCount_reg_n_0_[0]\,
      O => leftPulseReg_i_2_n_0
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
\pollCount[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stateReg(1),
      I1 => stateReg(0),
      O => pollCount(0)
    );
\pollCount[0]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(3),
      O => \pollCount[0]_i_3_n_0\
    );
\pollCount[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(2),
      O => \pollCount[0]_i_4_n_0\
    );
\pollCount[0]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(1),
      O => \pollCount[0]_i_5_n_0\
    );
\pollCount[0]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"4"
    )
        port map (
      I0 => pollCount_reg(0),
      I1 => \stateReg1__15\,
      O => \pollCount[0]_i_6_n_0\
    );
\pollCount[12]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(15),
      O => \pollCount[12]_i_2_n_0\
    );
\pollCount[12]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(14),
      O => \pollCount[12]_i_3_n_0\
    );
\pollCount[12]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(13),
      O => \pollCount[12]_i_4_n_0\
    );
\pollCount[12]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(12),
      O => \pollCount[12]_i_5_n_0\
    );
\pollCount[16]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(19),
      O => \pollCount[16]_i_2_n_0\
    );
\pollCount[16]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(18),
      O => \pollCount[16]_i_3_n_0\
    );
\pollCount[16]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(17),
      O => \pollCount[16]_i_4_n_0\
    );
\pollCount[16]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(16),
      O => \pollCount[16]_i_5_n_0\
    );
\pollCount[20]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(23),
      O => \pollCount[20]_i_2_n_0\
    );
\pollCount[20]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(22),
      O => \pollCount[20]_i_3_n_0\
    );
\pollCount[20]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(21),
      O => \pollCount[20]_i_4_n_0\
    );
\pollCount[20]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(20),
      O => \pollCount[20]_i_5_n_0\
    );
\pollCount[24]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(27),
      O => \pollCount[24]_i_2_n_0\
    );
\pollCount[24]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(26),
      O => \pollCount[24]_i_3_n_0\
    );
\pollCount[24]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(25),
      O => \pollCount[24]_i_4_n_0\
    );
\pollCount[24]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(24),
      O => \pollCount[24]_i_5_n_0\
    );
\pollCount[28]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(31),
      O => \pollCount[28]_i_2_n_0\
    );
\pollCount[28]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(30),
      O => \pollCount[28]_i_3_n_0\
    );
\pollCount[28]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(29),
      O => \pollCount[28]_i_4_n_0\
    );
\pollCount[28]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(28),
      O => \pollCount[28]_i_5_n_0\
    );
\pollCount[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(7),
      O => \pollCount[4]_i_2_n_0\
    );
\pollCount[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(6),
      O => \pollCount[4]_i_3_n_0\
    );
\pollCount[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(5),
      O => \pollCount[4]_i_4_n_0\
    );
\pollCount[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(4),
      O => \pollCount[4]_i_5_n_0\
    );
\pollCount[8]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(11),
      O => \pollCount[8]_i_2_n_0\
    );
\pollCount[8]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(10),
      O => \pollCount[8]_i_3_n_0\
    );
\pollCount[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
      I1 => pollCount_reg(9),
      O => \pollCount[8]_i_4_n_0\
    );
\pollCount[8]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \stateReg1__15\,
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
      DI(0) => \stateReg1__15\,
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
\repeatPollCount_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(0),
      Q => \repeatPollCount_reg_n_0_[0]\,
      R => rst
    );
\repeatPollCount_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(10),
      Q => \repeatPollCount_reg_n_0_[10]\,
      R => rst
    );
\repeatPollCount_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(11),
      Q => \repeatPollCount_reg_n_0_[11]\,
      R => rst
    );
\repeatPollCount_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(12),
      Q => \repeatPollCount_reg_n_0_[12]\,
      R => rst
    );
\repeatPollCount_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[8]_i_2_n_0\,
      CO(3) => \repeatPollCount_reg[12]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[12]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[12]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(12 downto 9),
      S(3) => \repeatPollCount_reg_n_0_[12]\,
      S(2) => \repeatPollCount_reg_n_0_[11]\,
      S(1) => \repeatPollCount_reg_n_0_[10]\,
      S(0) => \repeatPollCount_reg_n_0_[9]\
    );
\repeatPollCount_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(13),
      Q => \repeatPollCount_reg_n_0_[13]\,
      R => rst
    );
\repeatPollCount_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(14),
      Q => \repeatPollCount_reg_n_0_[14]\,
      R => rst
    );
\repeatPollCount_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(15),
      Q => \repeatPollCount_reg_n_0_[15]\,
      R => rst
    );
\repeatPollCount_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(16),
      Q => \repeatPollCount_reg_n_0_[16]\,
      R => rst
    );
\repeatPollCount_reg[16]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[12]_i_2_n_0\,
      CO(3) => \repeatPollCount_reg[16]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[16]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[16]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[16]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(16 downto 13),
      S(3) => \repeatPollCount_reg_n_0_[16]\,
      S(2) => \repeatPollCount_reg_n_0_[15]\,
      S(1) => \repeatPollCount_reg_n_0_[14]\,
      S(0) => \repeatPollCount_reg_n_0_[13]\
    );
\repeatPollCount_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(17),
      Q => \repeatPollCount_reg_n_0_[17]\,
      R => rst
    );
\repeatPollCount_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(18),
      Q => \repeatPollCount_reg_n_0_[18]\,
      R => rst
    );
\repeatPollCount_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(19),
      Q => \repeatPollCount_reg_n_0_[19]\,
      R => rst
    );
\repeatPollCount_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(1),
      Q => \repeatPollCount_reg_n_0_[1]\,
      R => rst
    );
\repeatPollCount_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(20),
      Q => \repeatPollCount_reg_n_0_[20]\,
      R => rst
    );
\repeatPollCount_reg[20]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[16]_i_2_n_0\,
      CO(3) => \repeatPollCount_reg[20]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[20]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[20]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[20]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(20 downto 17),
      S(3) => \repeatPollCount_reg_n_0_[20]\,
      S(2) => \repeatPollCount_reg_n_0_[19]\,
      S(1) => \repeatPollCount_reg_n_0_[18]\,
      S(0) => \repeatPollCount_reg_n_0_[17]\
    );
\repeatPollCount_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(21),
      Q => \repeatPollCount_reg_n_0_[21]\,
      R => rst
    );
\repeatPollCount_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(22),
      Q => \repeatPollCount_reg_n_0_[22]\,
      R => rst
    );
\repeatPollCount_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(23),
      Q => \repeatPollCount_reg_n_0_[23]\,
      R => rst
    );
\repeatPollCount_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(24),
      Q => \repeatPollCount_reg_n_0_[24]\,
      R => rst
    );
\repeatPollCount_reg[24]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[20]_i_2_n_0\,
      CO(3) => \repeatPollCount_reg[24]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[24]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[24]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[24]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(24 downto 21),
      S(3) => \repeatPollCount_reg_n_0_[24]\,
      S(2) => \repeatPollCount_reg_n_0_[23]\,
      S(1) => \repeatPollCount_reg_n_0_[22]\,
      S(0) => \repeatPollCount_reg_n_0_[21]\
    );
\repeatPollCount_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(25),
      Q => \repeatPollCount_reg_n_0_[25]\,
      R => rst
    );
\repeatPollCount_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(26),
      Q => \repeatPollCount_reg_n_0_[26]\,
      R => rst
    );
\repeatPollCount_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(27),
      Q => \repeatPollCount_reg_n_0_[27]\,
      R => rst
    );
\repeatPollCount_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(28),
      Q => \repeatPollCount_reg_n_0_[28]\,
      R => rst
    );
\repeatPollCount_reg[28]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[24]_i_2_n_0\,
      CO(3) => \repeatPollCount_reg[28]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[28]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[28]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[28]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(28 downto 25),
      S(3) => \repeatPollCount_reg_n_0_[28]\,
      S(2) => \repeatPollCount_reg_n_0_[27]\,
      S(1) => \repeatPollCount_reg_n_0_[26]\,
      S(0) => \repeatPollCount_reg_n_0_[25]\
    );
\repeatPollCount_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(29),
      Q => \repeatPollCount_reg_n_0_[29]\,
      R => rst
    );
\repeatPollCount_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(2),
      Q => \repeatPollCount_reg_n_0_[2]\,
      R => rst
    );
\repeatPollCount_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(30),
      Q => \repeatPollCount_reg_n_0_[30]\,
      R => rst
    );
\repeatPollCount_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(31),
      Q => \repeatPollCount_reg_n_0_[31]\,
      R => rst
    );
\repeatPollCount_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[28]_i_2_n_0\,
      CO(3 downto 2) => \NLW_repeatPollCount_reg[31]_i_2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \repeatPollCount_reg[31]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_repeatPollCount_reg[31]_i_2_O_UNCONNECTED\(3),
      O(2 downto 0) => \repeatPollCount__0\(31 downto 29),
      S(3) => '0',
      S(2) => \repeatPollCount_reg_n_0_[31]\,
      S(1) => \repeatPollCount_reg_n_0_[30]\,
      S(0) => \repeatPollCount_reg_n_0_[29]\
    );
\repeatPollCount_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(3),
      Q => \repeatPollCount_reg_n_0_[3]\,
      R => rst
    );
\repeatPollCount_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(4),
      Q => \repeatPollCount_reg_n_0_[4]\,
      R => rst
    );
\repeatPollCount_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \repeatPollCount_reg[4]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[4]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[4]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[4]_i_2_n_3\,
      CYINIT => \repeatPollCount_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(4 downto 1),
      S(3) => \repeatPollCount_reg_n_0_[4]\,
      S(2) => \repeatPollCount_reg_n_0_[3]\,
      S(1) => \repeatPollCount_reg_n_0_[2]\,
      S(0) => \repeatPollCount_reg_n_0_[1]\
    );
\repeatPollCount_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(5),
      Q => \repeatPollCount_reg_n_0_[5]\,
      R => rst
    );
\repeatPollCount_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(6),
      Q => \repeatPollCount_reg_n_0_[6]\,
      R => rst
    );
\repeatPollCount_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(7),
      Q => \repeatPollCount_reg_n_0_[7]\,
      R => rst
    );
\repeatPollCount_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(8),
      Q => \repeatPollCount_reg_n_0_[8]\,
      R => rst
    );
\repeatPollCount_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \repeatPollCount_reg[4]_i_2_n_0\,
      CO(3) => \repeatPollCount_reg[8]_i_2_n_0\,
      CO(2) => \repeatPollCount_reg[8]_i_2_n_1\,
      CO(1) => \repeatPollCount_reg[8]_i_2_n_2\,
      CO(0) => \repeatPollCount_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \repeatPollCount__0\(8 downto 5),
      S(3) => \repeatPollCount_reg_n_0_[8]\,
      S(2) => \repeatPollCount_reg_n_0_[7]\,
      S(1) => \repeatPollCount_reg_n_0_[6]\,
      S(0) => \repeatPollCount_reg_n_0_[5]\
    );
\repeatPollCount_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => p_0_in(9),
      Q => \repeatPollCount_reg_n_0_[9]\,
      R => rst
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
spiStart_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => stateReg(0),
      I1 => stateReg(1),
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
spi_inst: entity work.tetris_game_tetris_jstk2_0_0_spi_master
     port map (
      CO(0) => \stateReg1__15\,
      D(31 downto 0) => p_0_in(31 downto 0),
      E(0) => xValueReg(0),
      \FSM_sequential_stateReg_reg[1]\ => spi_inst_n_4,
      \FSM_sequential_stateReg_reg[1]_0\ => spi_inst_n_6,
      \FSM_sequential_stateReg_reg[1]_1\ => spi_inst_n_7,
      Q(0) => \repeatPollCount_reg_n_0_[0]\,
      assert_data_reg_0 => assert_data_reg,
      busy_reg_0 => spi_inst_n_5,
      clk => clk,
      \count_reg[0]_0\ => spiStart_reg_n_0,
      \heldDirectionReg_reg[0]\ => \heldDirectionReg_reg_n_0_[0]\,
      \heldDirectionReg_reg[1]\ => \heldDirectionReg_reg_n_0_[1]\,
      jstk_cs => jstk_cs,
      jstk_miso => jstk_miso,
      jstk_mosi => jstk_mosi,
      jstk_mosi_0 => jstk_mosi_0,
      jstk_sclk => jstk_sclk,
      leftPulseReg => leftPulseReg,
      leftPulseReg_reg => leftPulseReg_i_2_n_0,
      \repeatPollCount__0\(30 downto 0) => \repeatPollCount__0\(31 downto 1),
      rightPulseReg => rightPulseReg,
      rst => rst,
      \rx_data_reg[17]_0\(17 downto 0) => spiRxFrame(17 downto 0),
      stateReg(1 downto 0) => stateReg(1 downto 0)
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
      DI(1) => stateReg1_carry_i_3_n_0,
      DI(0) => stateReg1_carry_i_4_n_0,
      O(3 downto 0) => NLW_stateReg1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => stateReg1_carry_i_5_n_0,
      S(2) => stateReg1_carry_i_6_n_0,
      S(1) => stateReg1_carry_i_7_n_0,
      S(0) => stateReg1_carry_i_8_n_0
    );
\stateReg1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => stateReg1_carry_n_0,
      CO(3) => \stateReg1_carry__0_n_0\,
      CO(2) => \stateReg1_carry__0_n_1\,
      CO(1) => \stateReg1_carry__0_n_2\,
      CO(0) => \stateReg1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \stateReg1_carry_i_1__0_n_0\,
      DI(2) => '0',
      DI(1) => \stateReg1_carry_i_2__0_n_0\,
      DI(0) => \stateReg1_carry_i_3__0_n_0\,
      O(3 downto 0) => \NLW_stateReg1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry_i_4__0_n_0\,
      S(2) => \stateReg1_carry_i_5__0_n_0\,
      S(1) => \stateReg1_carry_i_6__0_n_0\,
      S(0) => \stateReg1_carry_i_7__0_n_0\
    );
\stateReg1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_carry__0_n_0\,
      CO(3) => \stateReg1_carry__1_n_0\,
      CO(2) => \stateReg1_carry__1_n_1\,
      CO(1) => \stateReg1_carry__1_n_2\,
      CO(0) => \stateReg1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \stateReg1_carry_i_1__1_n_0\,
      DI(0) => \stateReg1_carry_i_2__1_n_0\,
      O(3 downto 0) => \NLW_stateReg1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry_i_3__1_n_0\,
      S(2) => \stateReg1_carry_i_4__1_n_0\,
      S(1) => \stateReg1_carry_i_5__1_n_0\,
      S(0) => \stateReg1_carry_i_6__1_n_0\
    );
\stateReg1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \stateReg1_carry__1_n_0\,
      CO(3) => \stateReg1__15\,
      CO(2) => \stateReg1_carry__2_n_1\,
      CO(1) => \stateReg1_carry__2_n_2\,
      CO(0) => \stateReg1_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => pollCount_reg(31),
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_stateReg1_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \stateReg1_carry_i_1__2_n_0\,
      S(2) => \stateReg1_carry_i_2__2_n_0\,
      S(1) => \stateReg1_carry_i_3__2_n_0\,
      S(0) => \stateReg1_carry_i_4__2_n_0\
    );
stateReg1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(6),
      I1 => pollCount_reg(7),
      O => stateReg1_carry_i_1_n_0
    );
\stateReg1_carry_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(15),
      O => \stateReg1_carry_i_1__0_n_0\
    );
\stateReg1_carry_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(19),
      O => \stateReg1_carry_i_1__1_n_0\
    );
\stateReg1_carry_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(30),
      I1 => pollCount_reg(31),
      O => \stateReg1_carry_i_1__2_n_0\
    );
stateReg1_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(5),
      O => stateReg1_carry_i_2_n_0
    );
\stateReg1_carry_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(11),
      O => \stateReg1_carry_i_2__0_n_0\
    );
\stateReg1_carry_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(16),
      I1 => pollCount_reg(17),
      O => \stateReg1_carry_i_2__1_n_0\
    );
\stateReg1_carry_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(28),
      I1 => pollCount_reg(29),
      O => \stateReg1_carry_i_2__2_n_0\
    );
stateReg1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(2),
      I1 => pollCount_reg(3),
      O => stateReg1_carry_i_3_n_0
    );
\stateReg1_carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(8),
      I1 => pollCount_reg(9),
      O => \stateReg1_carry_i_3__0_n_0\
    );
\stateReg1_carry_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(22),
      I1 => pollCount_reg(23),
      O => \stateReg1_carry_i_3__1_n_0\
    );
\stateReg1_carry_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(26),
      I1 => pollCount_reg(27),
      O => \stateReg1_carry_i_3__2_n_0\
    );
stateReg1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => pollCount_reg(1),
      I1 => pollCount_reg(0),
      O => stateReg1_carry_i_4_n_0
    );
\stateReg1_carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(15),
      I1 => pollCount_reg(14),
      O => \stateReg1_carry_i_4__0_n_0\
    );
\stateReg1_carry_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(20),
      I1 => pollCount_reg(21),
      O => \stateReg1_carry_i_4__1_n_0\
    );
\stateReg1_carry_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(24),
      I1 => pollCount_reg(25),
      O => \stateReg1_carry_i_4__2_n_0\
    );
stateReg1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(6),
      I1 => pollCount_reg(7),
      O => stateReg1_carry_i_5_n_0
    );
\stateReg1_carry_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pollCount_reg(12),
      I1 => pollCount_reg(13),
      O => \stateReg1_carry_i_5__0_n_0\
    );
\stateReg1_carry_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(19),
      I1 => pollCount_reg(18),
      O => \stateReg1_carry_i_5__1_n_0\
    );
stateReg1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(5),
      I1 => pollCount_reg(4),
      O => stateReg1_carry_i_6_n_0
    );
\stateReg1_carry_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(11),
      I1 => pollCount_reg(10),
      O => \stateReg1_carry_i_6__0_n_0\
    );
\stateReg1_carry_i_6__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(16),
      I1 => pollCount_reg(17),
      O => \stateReg1_carry_i_6__1_n_0\
    );
stateReg1_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(2),
      I1 => pollCount_reg(3),
      O => stateReg1_carry_i_7_n_0
    );
\stateReg1_carry_i_7__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pollCount_reg(8),
      I1 => pollCount_reg(9),
      O => \stateReg1_carry_i_7__0_n_0\
    );
stateReg1_carry_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => pollCount_reg(0),
      I1 => pollCount_reg(1),
      O => stateReg1_carry_i_8_n_0
    );
\xValueReg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => xValueReg(0),
      D => spiRxFrame(8),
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
      D => spiRxFrame(9),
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
      D => spiRxFrame(10),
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
      D => spiRxFrame(11),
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
      D => spiRxFrame(12),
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
      D => spiRxFrame(13),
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
      D => spiRxFrame(14),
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
      D => spiRxFrame(15),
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
      D => spiRxFrame(0),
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
      D => spiRxFrame(1),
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
      D => spiRxFrame(2),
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
      D => spiRxFrame(3),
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
      D => spiRxFrame(4),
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
      D => spiRxFrame(5),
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
      D => spiRxFrame(6),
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
      D => spiRxFrame(7),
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
  signal U0_n_4 : STD_LOGIC;
  signal jstk_mosi_INST_0_i_1_n_0 : STD_LOGIC;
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
      Q(1) => trigger_btn,
      Q(0) => center_btn,
      assert_data_reg => U0_n_4,
      clk => clk,
      jstk_cs => jstk_cs,
      jstk_miso => jstk_miso,
      jstk_mosi => jstk_mosi,
      jstk_mosi_0 => jstk_mosi_INST_0_i_1_n_0,
      jstk_sclk => jstk_sclk,
      move_left => move_left,
      move_right => move_right,
      raw_x(7 downto 0) => raw_x(7 downto 0),
      raw_y(7 downto 0) => raw_y(7 downto 0),
      rst => rst
    );
jstk_mosi_INST_0_i_1: unisim.vcomponents.FDCE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => U0_n_4,
      Q => jstk_mosi_INST_0_i_1_n_0
    );
end STRUCTURE;
