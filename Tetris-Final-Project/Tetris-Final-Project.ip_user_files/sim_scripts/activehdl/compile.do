transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xil_defaultlib

vmap xil_defaultlib activehdl/xil_defaultlib

vcom -work xil_defaultlib -93  \
"../../../../Components/tetris_pkg.vhd" \
"../../../../Components/tetris_oled.vhd" \
"../../../../Testbenches/tb_tetris_oled_dump.vhd" \


