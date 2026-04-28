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

-- IP VLNV: xilinx.com:module_ref:tetris_renderer:1.0
-- IP Revision: 1

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tetris_game_tetris_renderer_0_1 IS
  PORT (
    vid : IN STD_LOGIC;
    hcount : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    vcount : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    board_in : IN STD_LOGIC_VECTOR(219 DOWNTO 0);
    active_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    active_rot : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    active_x : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
    active_y : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
    hold_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    next1_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    next2_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    next3_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    state_code : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    menu_sel : IN STD_LOGIC;
    score_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    last_score_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    high_score_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    lines_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    level_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    red : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
    green : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
    blue : OUT STD_LOGIC_VECTOR(4 DOWNTO 0)
  );
END tetris_game_tetris_renderer_0_1;

ARCHITECTURE tetris_game_tetris_renderer_0_1_arch OF tetris_game_tetris_renderer_0_1 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF tetris_game_tetris_renderer_0_1_arch: ARCHITECTURE IS "yes";
  COMPONENT tetris_renderer IS
    PORT (
      vid : IN STD_LOGIC;
      hcount : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      vcount : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      board_in : IN STD_LOGIC_VECTOR(219 DOWNTO 0);
      active_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      active_rot : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      active_x : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
      active_y : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
      hold_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      next1_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      next2_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      next3_kind : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      state_code : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      menu_sel : IN STD_LOGIC;
      score_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      last_score_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      high_score_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      lines_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      level_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      red : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
      green : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
      blue : OUT STD_LOGIC_VECTOR(4 DOWNTO 0)
    );
  END COMPONENT tetris_renderer;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF tetris_game_tetris_renderer_0_1_arch: ARCHITECTURE IS "tetris_renderer,Vivado 2025.2";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF tetris_game_tetris_renderer_0_1_arch : ARCHITECTURE IS "tetris_game_tetris_renderer_0_1,tetris_renderer,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF tetris_game_tetris_renderer_0_1_arch: ARCHITECTURE IS "tetris_game_tetris_renderer_0_1,tetris_renderer,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tetris_renderer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}";
  ATTRIBUTE IP_DEFINITION_SOURCE : STRING;
  ATTRIBUTE IP_DEFINITION_SOURCE OF tetris_game_tetris_renderer_0_1_arch: ARCHITECTURE IS "module_ref";
BEGIN
  U0 : tetris_renderer
    PORT MAP (
      vid => vid,
      hcount => hcount,
      vcount => vcount,
      board_in => board_in,
      active_kind => active_kind,
      active_rot => active_rot,
      active_x => active_x,
      active_y => active_y,
      hold_kind => hold_kind,
      next1_kind => next1_kind,
      next2_kind => next2_kind,
      next3_kind => next3_kind,
      state_code => state_code,
      menu_sel => menu_sel,
      score_in => score_in,
      last_score_in => last_score_in,
      high_score_in => high_score_in,
      lines_in => lines_in,
      level_in => level_in,
      red => red,
      green => green,
      blue => blue
    );
END tetris_game_tetris_renderer_0_1_arch;
