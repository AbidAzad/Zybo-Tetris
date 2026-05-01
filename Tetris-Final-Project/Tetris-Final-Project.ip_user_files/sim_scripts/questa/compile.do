vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xil_defaultlib

vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vcom -work xil_defaultlib  -93  \
"../../../../Components/tetris_pkg.vhd" \
"../../../../Components/tetris_oled.vhd" \
"../../../../Testbenches/tb_tetris_oled_dump.vhd" \


