-- (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:module_ref:tetris_core:1.0
-- IP Revision: 1

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tetris_game_tetris_core_0_1 IS
  PORT (
    clk : IN STD_LOGIC;
    rst : IN STD_LOGIC;
    tick_game : IN STD_LOGIC;
    menu_left : IN STD_LOGIC;
    menu_right : IN STD_LOGIC;
    menu_select : IN STD_LOGIC;
    move_left : IN STD_LOGIC;
    move_right : IN STD_LOGIC;
    rotate_cw : IN STD_LOGIC;
    soft_drop : IN STD_LOGIC;
    hard_drop : IN STD_LOGIC;
    hold_swap : IN STD_LOGIC;
    pause_toggle : IN STD_LOGIC;
    queue_current : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    queue_next1 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    queue_next2 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    queue_next3 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    consume_piece : OUT STD_LOGIC;
    board_out : OUT STD_LOGIC_VECTOR(219 DOWNTO 0);
    active_kind : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    active_rot : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    active_x : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
    active_y : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
    hold_kind : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    hold_used : OUT STD_LOGIC;
    state_code : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    menu_sel_out : OUT STD_LOGIC;
    score_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    last_score_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    high_score_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    lines_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    level_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
  );
END tetris_game_tetris_core_0_1;

ARCHITECTURE tetris_game_tetris_core_0_1_arch OF tetris_game_tetris_core_0_1 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF tetris_game_tetris_core_0_1_arch: ARCHITECTURE IS "yes";
  COMPONENT tetris_core IS
    GENERIC (
      clockFrequencyHz : INTEGER;
      gameOverSeconds : INTEGER
    );
    PORT (
      clk : IN STD_LOGIC;
      rst : IN STD_LOGIC;
      tick_game : IN STD_LOGIC;
      menu_left : IN STD_LOGIC;
      menu_right : IN STD_LOGIC;
      menu_select : IN STD_LOGIC;
      move_left : IN STD_LOGIC;
      move_right : IN STD_LOGIC;
      rotate_cw : IN STD_LOGIC;
      soft_drop : IN STD_LOGIC;
      hard_drop : IN STD_LOGIC;
      hold_swap : IN STD_LOGIC;
      pause_toggle : IN STD_LOGIC;
      queue_current : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      queue_next1 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      queue_next2 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      queue_next3 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      consume_piece : OUT STD_LOGIC;
      board_out : OUT STD_LOGIC_VECTOR(219 DOWNTO 0);
      active_kind : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
      active_rot : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      active_x : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
      active_y : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
      hold_kind : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
      hold_used : OUT STD_LOGIC;
      state_code : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
      menu_sel_out : OUT STD_LOGIC;
      score_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
      last_score_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
      high_score_out : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
      lines_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      level_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
  END COMPONENT tetris_core;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF tetris_game_tetris_core_0_1_arch: ARCHITECTURE IS "tetris_core,Vivado 2025.2";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF tetris_game_tetris_core_0_1_arch : ARCHITECTURE IS "tetris_game_tetris_core_0_1,tetris_core,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF tetris_game_tetris_core_0_1_arch: ARCHITECTURE IS "tetris_game_tetris_core_0_1,tetris_core,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_core,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,clockFrequencyHz=125000000,gameOverSeconds=3}";
  ATTRIBUTE IP_DEFINITION_SOURCE : STRING;
  ATTRIBUTE IP_DEFINITION_SOURCE OF tetris_game_tetris_core_0_1_arch: ARCHITECTURE IS "module_ref";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_MODE : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_INFO OF clk: SIGNAL IS "xilinx.com:signal:clock:1.0 clk CLK";
  ATTRIBUTE X_INTERFACE_MODE OF clk: SIGNAL IS "slave clk";
  ATTRIBUTE X_INTERFACE_PARAMETER OF clk: SIGNAL IS "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN tetris_game_clock_0, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF rst: SIGNAL IS "xilinx.com:signal:reset:1.0 rst RST";
  ATTRIBUTE X_INTERFACE_MODE OF rst: SIGNAL IS "slave rst";
  ATTRIBUTE X_INTERFACE_PARAMETER OF rst: SIGNAL IS "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
BEGIN
  U0 : tetris_core
    GENERIC MAP (
      clockFrequencyHz => 125000000,
      gameOverSeconds => 3
    )
    PORT MAP (
      clk => clk,
      rst => rst,
      tick_game => tick_game,
      menu_left => menu_left,
      menu_right => menu_right,
      menu_select => menu_select,
      move_left => move_left,
      move_right => move_right,
      rotate_cw => rotate_cw,
      soft_drop => soft_drop,
      hard_drop => hard_drop,
      hold_swap => hold_swap,
      pause_toggle => pause_toggle,
      queue_current => queue_current,
      queue_next1 => queue_next1,
      queue_next2 => queue_next2,
      queue_next3 => queue_next3,
      consume_piece => consume_piece,
      board_out => board_out,
      active_kind => active_kind,
      active_rot => active_rot,
      active_x => active_x,
      active_y => active_y,
      hold_kind => hold_kind,
      hold_used => hold_used,
      state_code => state_code,
      menu_sel_out => menu_sel_out,
      score_out => score_out,
      last_score_out => last_score_out,
      high_score_out => high_score_out,
      lines_out => lines_out,
      level_out => level_out
    );
END tetris_game_tetris_core_0_1_arch;
