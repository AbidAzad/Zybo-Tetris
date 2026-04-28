//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
//Date        : Mon Apr 27 22:53:11 2026
//Host        : Abid-PC running 64-bit major release  (build 9200)
//Command     : generate_target tetris_game_wrapper.bd
//Design      : tetris_game_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module tetris_game_wrapper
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
  input clk;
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
  input swRst;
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
  wire trigger_btn;
  wire [4:0]vga_blue;
  wire [5:0]vga_green;
  wire vga_hs;
  wire [4:0]vga_red;
  wire vga_vs;

  tetris_game tetris_game_i
       (.btn0(btn0),
        .btn1(btn1),
        .btn2(btn2),
        .btn3(btn3),
        .center_btn(center_btn),
        .clk(clk),
        .hold_used(hold_used),
        .jstk_cs(jstk_cs),
        .jstk_miso(jstk_miso),
        .jstk_mosi(jstk_mosi),
        .jstk_sclk(jstk_sclk),
        .oled_cs(oled_cs),
        .oled_dc(oled_dc),
        .oled_res(oled_res),
        .oled_sclk(oled_sclk),
        .oled_sdin(oled_sdin),
        .oled_vbatc(oled_vbatc),
        .oled_vddc(oled_vddc),
        .raw_x(raw_x),
        .raw_y(raw_y),
        .swRst(swRst),
        .trigger_btn(trigger_btn),
        .vga_blue(vga_blue),
        .vga_green(vga_green),
        .vga_hs(vga_hs),
        .vga_red(vga_red),
        .vga_vs(vga_vs));
endmodule
