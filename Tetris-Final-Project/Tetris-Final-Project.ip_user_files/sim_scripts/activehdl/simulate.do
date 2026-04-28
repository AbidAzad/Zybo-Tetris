transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+tb_tetris_game_wrapper_full  -L xil_defaultlib -L secureip -O5 xil_defaultlib.tb_tetris_game_wrapper_full

do {tb_tetris_game_wrapper_full.udo}

run 1000ns

endsim

quit -force
