--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
--Date        : Fri May  1 15:11:31 2026
--Host        : Nexus running 64-bit major release  (build 9200)
--Command     : generate_target tetris_game.bd
--Design      : tetris_game
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_game is
  port (
    btn0 : in STD_LOGIC;
    btn1 : in STD_LOGIC;
    btn2 : in STD_LOGIC;
    btn3 : in STD_LOGIC;
    clk : in STD_LOGIC;
    jstk_cs : out STD_LOGIC;
    jstk_miso : in STD_LOGIC;
    jstk_mosi : out STD_LOGIC;
    jstk_sclk : out STD_LOGIC;
    oled_cs : out STD_LOGIC;
    oled_dc : out STD_LOGIC;
    oled_res : out STD_LOGIC;
    oled_sclk : out STD_LOGIC;
    oled_sdin : out STD_LOGIC;
    oled_vbatc : out STD_LOGIC;
    oled_vddc : out STD_LOGIC;
    swRst : in STD_LOGIC;
    vga_blue : out STD_LOGIC_VECTOR ( 4 downto 0 );
    vga_green : out STD_LOGIC_VECTOR ( 5 downto 0 );
    vga_hs : out STD_LOGIC;
    vga_red : out STD_LOGIC_VECTOR ( 4 downto 0 );
    vga_vs : out STD_LOGIC
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of tetris_game : entity is "tetris_game,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=tetris_game,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=9,numReposBlks=9,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=9,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of tetris_game : entity is "tetris_game.hwdef";
end tetris_game;

architecture STRUCTURE of tetris_game is
  component tetris_game_clock_div_0_0 is
  port (
    clock : in STD_LOGIC;
    clk_div : out STD_LOGIC
  );
  end component tetris_game_clock_div_0_0;
  component tetris_game_tetris_input_0_0 is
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
  end component tetris_game_tetris_input_0_0;
  component tetris_game_tetris_jstk2_0_0 is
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
  end component tetris_game_tetris_jstk2_0_0;
  component tetris_game_tetris_tick_gen_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    level : in STD_LOGIC_VECTOR ( 3 downto 0 );
    tick_game : out STD_LOGIC
  );
  end component tetris_game_tetris_tick_gen_0_0;
  component tetris_game_tetris_piece_gen_0_0 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    advance : in STD_LOGIC;
    current_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next1_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next2_out : out STD_LOGIC_VECTOR ( 2 downto 0 );
    next3_out : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  end component tetris_game_tetris_piece_gen_0_0;
  component tetris_game_vga_ctrl_0_0 is
  port (
    clk : in STD_LOGIC;
    en : in STD_LOGIC;
    hcount : out STD_LOGIC_VECTOR ( 9 downto 0 );
    vcount : out STD_LOGIC_VECTOR ( 9 downto 0 );
    vid : out STD_LOGIC;
    hs : out STD_LOGIC;
    vs : out STD_LOGIC
  );
  end component tetris_game_vga_ctrl_0_0;
  component tetris_game_tetris_core_0_1 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    tick_game : in STD_LOGIC;
    menu_left : in STD_LOGIC;
    menu_right : in STD_LOGIC;
    menu_select : in STD_LOGIC;
    move_left : in STD_LOGIC;
    move_right : in STD_LOGIC;
    rotate_cw : in STD_LOGIC;
    soft_drop : in STD_LOGIC;
    hard_drop : in STD_LOGIC;
    hold_swap : in STD_LOGIC;
    pause_toggle : in STD_LOGIC;
    queue_current : in STD_LOGIC_VECTOR ( 2 downto 0 );
    queue_next1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    queue_next2 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    queue_next3 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    consume_piece : out STD_LOGIC;
    board_out : out STD_LOGIC_VECTOR ( 219 downto 0 );
    active_kind : out STD_LOGIC_VECTOR ( 2 downto 0 );
    active_rot : out STD_LOGIC_VECTOR ( 1 downto 0 );
    active_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    active_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    hold_kind : out STD_LOGIC_VECTOR ( 2 downto 0 );
    hold_used : out STD_LOGIC;
    state_code : out STD_LOGIC_VECTOR ( 2 downto 0 );
    menu_sel_out : out STD_LOGIC;
    score_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    last_score_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    high_score_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    lines_out : out STD_LOGIC_VECTOR ( 9 downto 0 );
    level_out : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component tetris_game_tetris_core_0_1;
  component tetris_game_tetris_renderer_0_1 is
  port (
    vid : in STD_LOGIC;
    hcount : in STD_LOGIC_VECTOR ( 9 downto 0 );
    vcount : in STD_LOGIC_VECTOR ( 9 downto 0 );
    board_in : in STD_LOGIC_VECTOR ( 219 downto 0 );
    active_kind : in STD_LOGIC_VECTOR ( 2 downto 0 );
    active_rot : in STD_LOGIC_VECTOR ( 1 downto 0 );
    active_x : in STD_LOGIC_VECTOR ( 4 downto 0 );
    active_y : in STD_LOGIC_VECTOR ( 4 downto 0 );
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
    red : out STD_LOGIC_VECTOR ( 4 downto 0 );
    green : out STD_LOGIC_VECTOR ( 5 downto 0 );
    blue : out STD_LOGIC_VECTOR ( 4 downto 0 )
  );
  end component tetris_game_tetris_renderer_0_1;
  component tetris_game_tetris_oled_0_1 is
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
  end component tetris_game_tetris_oled_0_1;
  signal clock_div_0_clk_div : STD_LOGIC;
  signal tetris_core_0_active_kind : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_core_0_active_rot : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal tetris_core_0_active_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal tetris_core_0_active_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal tetris_core_0_board_out : STD_LOGIC_VECTOR ( 219 downto 0 );
  signal tetris_core_0_consume_piece : STD_LOGIC;
  signal tetris_core_0_high_score_out : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal tetris_core_0_hold_kind : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_core_0_last_score_out : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal tetris_core_0_level_out : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal tetris_core_0_lines_out : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal tetris_core_0_menu_sel_out : STD_LOGIC;
  signal tetris_core_0_score_out : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal tetris_core_0_state_code : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_input_hold_swap : STD_LOGIC;
  signal tetris_input_menu_left : STD_LOGIC;
  signal tetris_input_menu_right : STD_LOGIC;
  signal tetris_input_menu_select : STD_LOGIC;
  signal tetris_input_pause_toggle : STD_LOGIC;
  signal tetris_input_rotate_cw : STD_LOGIC;
  signal tetris_jstk2_center_btn : STD_LOGIC;
  signal tetris_jstk2_move_left : STD_LOGIC;
  signal tetris_jstk2_move_right : STD_LOGIC;
  signal tetris_jstk2_trigger_btn : STD_LOGIC;
  signal tetris_piece_gen_current_out : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_piece_gen_next1_out : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_piece_gen_next2_out : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_piece_gen_next3_out : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal tetris_tick_gen_tick_game : STD_LOGIC;
  signal vga_ctrl_hcount : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal vga_ctrl_vcount : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal vga_ctrl_vid : STD_LOGIC;
  signal NLW_tetris_core_0_hold_used_UNCONNECTED : STD_LOGIC;
  signal NLW_tetris_input_hard_drop_UNCONNECTED : STD_LOGIC;
  signal NLW_tetris_input_soft_drop_UNCONNECTED : STD_LOGIC;
  signal NLW_tetris_jstk2_raw_x_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_tetris_jstk2_raw_y_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 CLK.CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME CLK.CLK, ASSOCIATED_RESET swRst, CLK_DOMAIN tetris_game_clock_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of swRst : signal is "xilinx.com:signal:reset:1.0 RST.SWRST RST";
  attribute X_INTERFACE_PARAMETER of swRst : signal is "XIL_INTERFACENAME RST.SWRST, INSERT_VIP 0, POLARITY ACTIVE_LOW";
begin
clock_div: component tetris_game_clock_div_0_0
     port map (
      clk_div => clock_div_0_clk_div,
      clock => clk
    );
tetris_core_0: component tetris_game_tetris_core_0_1
     port map (
      active_kind(2 downto 0) => tetris_core_0_active_kind(2 downto 0),
      active_rot(1 downto 0) => tetris_core_0_active_rot(1 downto 0),
      active_x(4 downto 0) => tetris_core_0_active_x(4 downto 0),
      active_y(4 downto 0) => tetris_core_0_active_y(4 downto 0),
      board_out(219 downto 0) => tetris_core_0_board_out(219 downto 0),
      clk => clk,
      consume_piece => tetris_core_0_consume_piece,
      hard_drop => tetris_jstk2_trigger_btn,
      high_score_out(15 downto 0) => tetris_core_0_high_score_out(15 downto 0),
      hold_kind(2 downto 0) => tetris_core_0_hold_kind(2 downto 0),
      hold_swap => tetris_input_hold_swap,
      hold_used => NLW_tetris_core_0_hold_used_UNCONNECTED,
      last_score_out(15 downto 0) => tetris_core_0_last_score_out(15 downto 0),
      level_out(3 downto 0) => tetris_core_0_level_out(3 downto 0),
      lines_out(9 downto 0) => tetris_core_0_lines_out(9 downto 0),
      menu_left => tetris_input_menu_left,
      menu_right => tetris_input_menu_right,
      menu_sel_out => tetris_core_0_menu_sel_out,
      menu_select => tetris_input_menu_select,
      move_left => tetris_jstk2_move_left,
      move_right => tetris_jstk2_move_right,
      pause_toggle => tetris_input_pause_toggle,
      queue_current(2 downto 0) => tetris_piece_gen_current_out(2 downto 0),
      queue_next1(2 downto 0) => tetris_piece_gen_next1_out(2 downto 0),
      queue_next2(2 downto 0) => tetris_piece_gen_next2_out(2 downto 0),
      queue_next3(2 downto 0) => tetris_piece_gen_next3_out(2 downto 0),
      rotate_cw => tetris_input_rotate_cw,
      rst => swRst,
      score_out(15 downto 0) => tetris_core_0_score_out(15 downto 0),
      soft_drop => tetris_jstk2_center_btn,
      state_code(2 downto 0) => tetris_core_0_state_code(2 downto 0),
      tick_game => tetris_tick_gen_tick_game
    );
tetris_input: component tetris_game_tetris_input_0_0
     port map (
      btn0_raw => btn0,
      btn1_raw => btn1,
      btn2_raw => btn2,
      btn3_raw => btn3,
      clk => clk,
      hard_drop => NLW_tetris_input_hard_drop_UNCONNECTED,
      hold_swap => tetris_input_hold_swap,
      menu_left => tetris_input_menu_left,
      menu_right => tetris_input_menu_right,
      menu_select => tetris_input_menu_select,
      pause_toggle => tetris_input_pause_toggle,
      rotate_cw => tetris_input_rotate_cw,
      rst => swRst,
      soft_drop => NLW_tetris_input_soft_drop_UNCONNECTED
    );
tetris_jstk2: component tetris_game_tetris_jstk2_0_0
     port map (
      center_btn => tetris_jstk2_center_btn,
      clk => clk,
      jstk_cs => jstk_cs,
      jstk_miso => jstk_miso,
      jstk_mosi => jstk_mosi,
      jstk_sclk => jstk_sclk,
      move_left => tetris_jstk2_move_left,
      move_right => tetris_jstk2_move_right,
      raw_x(7 downto 0) => NLW_tetris_jstk2_raw_x_UNCONNECTED(7 downto 0),
      raw_y(7 downto 0) => NLW_tetris_jstk2_raw_y_UNCONNECTED(7 downto 0),
      rst => swRst,
      trigger_btn => tetris_jstk2_trigger_btn
    );
tetris_oled_0: component tetris_game_tetris_oled_0_1
     port map (
      clk => clk,
      high_score_in(15 downto 0) => tetris_core_0_high_score_out(15 downto 0),
      hold_kind(2 downto 0) => tetris_core_0_hold_kind(2 downto 0),
      last_score_in(15 downto 0) => tetris_core_0_last_score_out(15 downto 0),
      level_in(3 downto 0) => tetris_core_0_level_out(3 downto 0),
      lines_in(9 downto 0) => tetris_core_0_lines_out(9 downto 0),
      menu_sel => tetris_core_0_menu_sel_out,
      next1_kind(2 downto 0) => tetris_piece_gen_current_out(2 downto 0),
      next2_kind(2 downto 0) => tetris_piece_gen_next1_out(2 downto 0),
      next3_kind(2 downto 0) => tetris_piece_gen_next2_out(2 downto 0),
      oled_cs => oled_cs,
      oled_dc => oled_dc,
      oled_res => oled_res,
      oled_sclk => oled_sclk,
      oled_sdin => oled_sdin,
      oled_vbatc => oled_vbatc,
      oled_vddc => oled_vddc,
      rst => swRst,
      score_in(15 downto 0) => tetris_core_0_score_out(15 downto 0),
      state_code(2 downto 0) => tetris_core_0_state_code(2 downto 0)
    );
tetris_piece_gen: component tetris_game_tetris_piece_gen_0_0
     port map (
      advance => tetris_core_0_consume_piece,
      clk => clk,
      current_out(2 downto 0) => tetris_piece_gen_current_out(2 downto 0),
      next1_out(2 downto 0) => tetris_piece_gen_next1_out(2 downto 0),
      next2_out(2 downto 0) => tetris_piece_gen_next2_out(2 downto 0),
      next3_out(2 downto 0) => tetris_piece_gen_next3_out(2 downto 0),
      rst => swRst
    );
tetris_renderer_0: component tetris_game_tetris_renderer_0_1
     port map (
      active_kind(2 downto 0) => tetris_core_0_active_kind(2 downto 0),
      active_rot(1 downto 0) => tetris_core_0_active_rot(1 downto 0),
      active_x(4 downto 0) => tetris_core_0_active_x(4 downto 0),
      active_y(4 downto 0) => tetris_core_0_active_y(4 downto 0),
      blue(4 downto 0) => vga_blue(4 downto 0),
      board_in(219 downto 0) => tetris_core_0_board_out(219 downto 0),
      green(5 downto 0) => vga_green(5 downto 0),
      hcount(9 downto 0) => vga_ctrl_hcount(9 downto 0),
      high_score_in(15 downto 0) => tetris_core_0_high_score_out(15 downto 0),
      hold_kind(2 downto 0) => tetris_core_0_hold_kind(2 downto 0),
      last_score_in(15 downto 0) => tetris_core_0_last_score_out(15 downto 0),
      level_in(3 downto 0) => tetris_core_0_level_out(3 downto 0),
      lines_in(9 downto 0) => tetris_core_0_lines_out(9 downto 0),
      menu_sel => tetris_core_0_menu_sel_out,
      next1_kind(2 downto 0) => tetris_piece_gen_current_out(2 downto 0),
      next2_kind(2 downto 0) => tetris_piece_gen_next1_out(2 downto 0),
      next3_kind(2 downto 0) => tetris_piece_gen_next2_out(2 downto 0),
      red(4 downto 0) => vga_red(4 downto 0),
      score_in(15 downto 0) => tetris_core_0_score_out(15 downto 0),
      state_code(2 downto 0) => tetris_core_0_state_code(2 downto 0),
      vcount(9 downto 0) => vga_ctrl_vcount(9 downto 0),
      vid => vga_ctrl_vid
    );
tetris_tick_gen: component tetris_game_tetris_tick_gen_0_0
     port map (
      clk => clk,
      level(3 downto 0) => tetris_core_0_level_out(3 downto 0),
      rst => swRst,
      tick_game => tetris_tick_gen_tick_game
    );
vga_ctrl: component tetris_game_vga_ctrl_0_0
     port map (
      clk => clk,
      en => clock_div_0_clk_div,
      hcount(9 downto 0) => vga_ctrl_hcount(9 downto 0),
      hs => vga_hs,
      vcount(9 downto 0) => vga_ctrl_vcount(9 downto 0),
      vid => vga_ctrl_vid,
      vs => vga_vs
    );
end STRUCTURE;
