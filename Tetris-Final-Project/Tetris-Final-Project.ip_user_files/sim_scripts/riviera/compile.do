transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xil_defaultlib

vmap xil_defaultlib riviera/xil_defaultlib

vcom -work xil_defaultlib -93  -incr \
"../../../../Components/clock_div.vhd" \
"../../../../Components/debounce.vhd" \
"../../../../Components/tetris_input.vhd" \
"../../../../Components/spi_master.vhd" \
"../../../../Components/tetris_jstk2.vhd" \
"../../../../Components/tetris_tick_gen.vhd" \
"../../../../Components/tetris_pkg.vhd" \
"../../../../Components/tetris_piece_gen.vhd" \
"../../../../Components/tetris_core.vhd" \
"../../../../Components/vga_ctrl.vhd" \
"../../../../Components/tetris_renderer.vhd" \
"../../../../Components/tetris_oled.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_clock_div_0_0/sim/tetris_game_clock_div_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_input_0_0/sim/tetris_game_tetris_input_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_jstk2_0_0/sim/tetris_game_tetris_jstk2_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_tick_gen_0_0/sim/tetris_game_tetris_tick_gen_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_piece_gen_0_0/sim/tetris_game_tetris_piece_gen_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_core_0_0/sim/tetris_game_tetris_core_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_vga_ctrl_0_0/sim/tetris_game_vga_ctrl_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_renderer_0_0/sim/tetris_game_tetris_renderer_0_0.vhd" \
"../../../../Components/tetris_game/ip/tetris_game_tetris_oled_0_0/sim/tetris_game_tetris_oled_0_0.vhd" \
"../../../../Components/tetris_game/sim/tetris_game.vhd" \
"../../../../Components/tetris_game/hdl/tetris_game_wrapper.vhd" \
"../../../../Testbenches/tb_tetris_game_wrapper_full.vhd" \


