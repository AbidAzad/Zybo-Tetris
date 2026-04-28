//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
//Date        : Mon Apr 27 22:53:11 2026
//Host        : Abid-PC running 64-bit major release  (build 9200)
//Command     : generate_target tetris_game.bd
//Design      : tetris_game
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "tetris_game,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=tetris_game,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=9,numReposBlks=9,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=9,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "tetris_game.hwdef" *) 
module tetris_game
   (btn0,
    btn1,
    btn2,
    btn3,
    center_btn,
    clk,
    hold_used,
    jstk_cs,
    jstk_miso,
    jstk_mosi,
    jstk_sclk,
    oled_cs,
    oled_dc,
    oled_res,
    oled_sclk,
    oled_sdin,
    oled_vbatc,
    oled_vddc,
    raw_x,
    raw_y,
    swRst,
    trigger_btn,
    vga_blue,
    vga_green,
    vga_hs,
    vga_red,
    vga_vs);
  input btn0;
  input btn1;
  input btn2;
  input btn3;
  output center_btn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK, ASSOCIATED_RESET swRst, CLK_DOMAIN tetris_game_clock_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk;
  output hold_used;
  output jstk_cs;
  input jstk_miso;
  output jstk_mosi;
  output jstk_sclk;
  output oled_cs;
  output oled_dc;
  output oled_res;
  output oled_sclk;
  output oled_sdin;
  output oled_vbatc;
  output oled_vddc;
  output [7:0]raw_x;
  output [7:0]raw_y;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.SWRST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.SWRST, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input swRst;
  output trigger_btn;
  output [4:0]vga_blue;
  output [5:0]vga_green;
  output vga_hs;
  output [4:0]vga_red;
  output vga_vs;

  wire btn0;
  wire btn1;
  wire btn2;
  wire btn3;
  wire center_btn;
  wire clk;
  wire clock_div_0_clk_div;
  wire hold_used;
  wire jstk_cs;
  wire jstk_miso;
  wire jstk_mosi;
  wire jstk_sclk;
  wire oled_cs;
  wire oled_dc;
  wire oled_res;
  wire oled_sclk;
  wire oled_sdin;
  wire oled_vbatc;
  wire oled_vddc;
  wire [7:0]raw_x;
  wire [7:0]raw_y;
  wire swRst;
  wire [2:0]tetris_core_0_active_kind;
  wire [1:0]tetris_core_0_active_rot;
  wire [4:0]tetris_core_0_active_x;
  wire [4:0]tetris_core_0_active_y;
  wire [659:0]tetris_core_0_board_out;
  wire tetris_core_0_consume_piece;
  wire [15:0]tetris_core_0_high_score_out;
  wire [2:0]tetris_core_0_hold_kind;
  wire [15:0]tetris_core_0_last_score_out;
  wire [3:0]tetris_core_0_level_out;
  wire [9:0]tetris_core_0_lines_out;
  wire tetris_core_0_menu_sel_out;
  wire [15:0]tetris_core_0_score_out;
  wire [2:0]tetris_core_0_state_code;
  wire tetris_input_0_hard_drop;
  wire tetris_input_0_hold_swap;
  wire tetris_input_0_menu_left;
  wire tetris_input_0_menu_right;
  wire tetris_input_0_menu_select;
  wire tetris_input_0_pause_toggle;
  wire tetris_input_0_rotate_cw;
  wire tetris_input_0_soft_drop;
  wire tetris_jstk2_0_move_left;
  wire tetris_jstk2_0_move_right;
  wire [2:0]tetris_piece_gen_0_current_out;
  wire [2:0]tetris_piece_gen_0_next1_out;
  wire [2:0]tetris_piece_gen_0_next2_out;
  wire [2:0]tetris_piece_gen_0_next3_out;
  wire tetris_tick_gen_0_tick_game;
  wire trigger_btn;
  wire [4:0]vga_blue;
  wire [9:0]vga_ctrl_0_hcount;
  wire [9:0]vga_ctrl_0_vcount;
  wire vga_ctrl_0_vid;
  wire [5:0]vga_green;
  wire vga_hs;
  wire [4:0]vga_red;
  wire vga_vs;

  tetris_game_clock_div_0_0 clock_div
       (.clk_div(clock_div_0_clk_div),
        .clock(clk));
  tetris_game_tetris_core_0_0 tetris_core
       (.active_kind(tetris_core_0_active_kind),
        .active_rot(tetris_core_0_active_rot),
        .active_x(tetris_core_0_active_x),
        .active_y(tetris_core_0_active_y),
        .board_out(tetris_core_0_board_out),
        .clk(clk),
        .consume_piece(tetris_core_0_consume_piece),
        .hard_drop(tetris_input_0_hard_drop),
        .high_score_out(tetris_core_0_high_score_out),
        .hold_kind(tetris_core_0_hold_kind),
        .hold_swap(tetris_input_0_hold_swap),
        .hold_used(hold_used),
        .last_score_out(tetris_core_0_last_score_out),
        .level_out(tetris_core_0_level_out),
        .lines_out(tetris_core_0_lines_out),
        .menu_left(tetris_input_0_menu_left),
        .menu_right(tetris_input_0_menu_right),
        .menu_sel_out(tetris_core_0_menu_sel_out),
        .menu_select(tetris_input_0_menu_select),
        .move_left(tetris_jstk2_0_move_left),
        .move_right(tetris_jstk2_0_move_right),
        .pause_toggle(tetris_input_0_pause_toggle),
        .queue_current(tetris_piece_gen_0_current_out),
        .queue_next1(tetris_piece_gen_0_next1_out),
        .queue_next2(tetris_piece_gen_0_next2_out),
        .queue_next3(tetris_piece_gen_0_next3_out),
        .rotate_cw(tetris_input_0_rotate_cw),
        .rst(swRst),
        .score_out(tetris_core_0_score_out),
        .soft_drop(tetris_input_0_soft_drop),
        .state_code(tetris_core_0_state_code),
        .tick_game(tetris_tick_gen_0_tick_game));
  tetris_game_tetris_input_0_0 tetris_input
       (.btn0_raw(btn0),
        .btn1_raw(btn1),
        .btn2_raw(btn2),
        .btn3_raw(btn3),
        .clk(clk),
        .hard_drop(tetris_input_0_hard_drop),
        .hold_swap(tetris_input_0_hold_swap),
        .menu_left(tetris_input_0_menu_left),
        .menu_right(tetris_input_0_menu_right),
        .menu_select(tetris_input_0_menu_select),
        .pause_toggle(tetris_input_0_pause_toggle),
        .rotate_cw(tetris_input_0_rotate_cw),
        .rst(swRst),
        .soft_drop(tetris_input_0_soft_drop));
  tetris_game_tetris_jstk2_0_0 tetris_jstk2
       (.center_btn(center_btn),
        .clk(clk),
        .jstk_cs(jstk_cs),
        .jstk_miso(jstk_miso),
        .jstk_mosi(jstk_mosi),
        .jstk_sclk(jstk_sclk),
        .move_left(tetris_jstk2_0_move_left),
        .move_right(tetris_jstk2_0_move_right),
        .raw_x(raw_x),
        .raw_y(raw_y),
        .rst(swRst),
        .trigger_btn(trigger_btn));
  tetris_game_tetris_oled_0_0 tetris_oled
       (.clk(clk),
        .high_score_in(tetris_core_0_high_score_out),
        .hold_kind(tetris_core_0_hold_kind),
        .last_score_in(tetris_core_0_last_score_out),
        .level_in(tetris_core_0_level_out),
        .lines_in(tetris_core_0_lines_out),
        .menu_sel(tetris_core_0_menu_sel_out),
        .next1_kind(tetris_piece_gen_0_next1_out),
        .next2_kind(tetris_piece_gen_0_next2_out),
        .next3_kind(tetris_piece_gen_0_next3_out),
        .oled_cs(oled_cs),
        .oled_dc(oled_dc),
        .oled_res(oled_res),
        .oled_sclk(oled_sclk),
        .oled_sdin(oled_sdin),
        .oled_vbatc(oled_vbatc),
        .oled_vddc(oled_vddc),
        .rst(swRst),
        .score_in(tetris_core_0_score_out),
        .state_code(tetris_core_0_state_code));
  tetris_game_tetris_piece_gen_0_0 tetris_piece_gen
       (.advance(tetris_core_0_consume_piece),
        .clk(clk),
        .current_out(tetris_piece_gen_0_current_out),
        .next1_out(tetris_piece_gen_0_next1_out),
        .next2_out(tetris_piece_gen_0_next2_out),
        .next3_out(tetris_piece_gen_0_next3_out),
        .rst(swRst));
  tetris_game_tetris_renderer_0_0 tetris_renderer
       (.active_kind(tetris_core_0_active_kind),
        .active_rot(tetris_core_0_active_rot),
        .active_x(tetris_core_0_active_x),
        .active_y(tetris_core_0_active_y),
        .blue(vga_blue),
        .board_in(tetris_core_0_board_out),
        .green(vga_green),
        .hcount(vga_ctrl_0_hcount),
        .high_score_in(tetris_core_0_high_score_out),
        .hold_kind(tetris_core_0_hold_kind),
        .last_score_in(tetris_core_0_last_score_out),
        .level_in(tetris_core_0_level_out),
        .lines_in(tetris_core_0_lines_out),
        .menu_sel(tetris_core_0_menu_sel_out),
        .next1_kind(tetris_piece_gen_0_next1_out),
        .next2_kind(tetris_piece_gen_0_next2_out),
        .next3_kind(tetris_piece_gen_0_next3_out),
        .red(vga_red),
        .score_in(tetris_core_0_score_out),
        .state_code(tetris_core_0_state_code),
        .vcount(vga_ctrl_0_vcount),
        .vid(vga_ctrl_0_vid));
  tetris_game_tetris_tick_gen_0_0 tetris_tick_gen
       (.clk(clk),
        .level(tetris_core_0_level_out),
        .rst(swRst),
        .tick_game(tetris_tick_gen_0_tick_game));
  tetris_game_vga_ctrl_0_0 vga_ctrl
       (.clk(clk),
        .en(clock_div_0_clk_div),
        .hcount(vga_ctrl_0_hcount),
        .hs(vga_hs),
        .vcount(vga_ctrl_0_vcount),
        .vid(vga_ctrl_0_vid),
        .vs(vga_vs));
endmodule
