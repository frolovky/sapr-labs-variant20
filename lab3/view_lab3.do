onerror {resume}
transcript file report_view.log
set TOP_LEVEL_NAME board_tb
set QSYS_SIMDIR nios_system/simulation
source $QSYS_SIMDIR/mentor/msim_setup.tcl
elab_debug
view wave
add wave -label KEY0_N /board_tb/KEY0_N
add wave -label SW -radix hexadecimal /board_tb/SW
add wave -label LEDR -radix hexadecimal /board_tb/LEDR
add wave -label A_RED {/board_tb/LEDR[0]}
add wave -label A_YELLOW {/board_tb/LEDR[1]}
add wave -label A_GREEN {/board_tb/LEDR[2]}
add wave -label B_RED {/board_tb/LEDR[3]}
add wave -label B_YELLOW {/board_tb/LEDR[4]}
add wave -label B_GREEN {/board_tb/LEDR[5]}
configure wave -namecolwidth 155 -valuecolwidth 90 -timelineunits us
run 1200us
wave zoom range 0us 1050us
update
