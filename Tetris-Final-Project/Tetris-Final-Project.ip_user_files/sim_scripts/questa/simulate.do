onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib tb_tetris_game_wrapper_full_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {tb_tetris_game_wrapper_full.udo}

run 1000ns

quit -force
