// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: amd.com:blockdesign:tetris_game:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module tetris_game_sv (
  (* X_INTERFACE_IGNORE = "true" *)
  input wire clk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire swRst,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire btn0,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire btn1,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire btn2,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire btn3,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jstk_miso,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jstk_cs,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jstk_sclk,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jstk_mosi,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_cs,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_sdin,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_sclk,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_dc,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_res,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_vbatc,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire oled_vddc,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] vga_green,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire vga_vs,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire vga_hs,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [4:0] vga_red,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [4:0] vga_blue
);

  tetris_game inst (
    .clk(clk),
    .swRst(swRst),
    .btn0(btn0),
    .btn1(btn1),
    .btn2(btn2),
    .btn3(btn3),
    .jstk_miso(jstk_miso),
    .jstk_cs(jstk_cs),
    .jstk_sclk(jstk_sclk),
    .jstk_mosi(jstk_mosi),
    .oled_cs(oled_cs),
    .oled_sdin(oled_sdin),
    .oled_sclk(oled_sclk),
    .oled_dc(oled_dc),
    .oled_res(oled_res),
    .oled_vbatc(oled_vbatc),
    .oled_vddc(oled_vddc),
    .vga_green(vga_green),
    .vga_vs(vga_vs),
    .vga_hs(vga_hs),
    .vga_red(vga_red),
    .vga_blue(vga_blue)
  );

endmodule
