transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+tb_tetris_oled_dump  -L xil_defaultlib -L secureip -O5 xil_defaultlib.tb_tetris_oled_dump

do {tb_tetris_oled_dump.udo}

run 1000ns

endsim

quit -force
