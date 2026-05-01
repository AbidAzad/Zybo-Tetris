vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib  -93  \
"../../../../Components/tetris_pkg.vhd" \
"../../../../Components/tetris_oled.vhd" \
"../../../../Testbenches/tb_tetris_oled_dump.vhd" \


