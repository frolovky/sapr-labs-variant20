onerror {quit -code 1}
onbreak {quit -code 1}
set TOP_LEVEL_NAME board_tb
set QSYS_SIMDIR nios_system/simulation
source $QSYS_SIMDIR/mentor/msim_setup.tcl
file_copy
dev_com
com
vlog -sv board_top.v board_tb.sv
elab_debug
if {[file exists avalon_apb_hw.tcl]} { run 300 us } else { run 1200 us }
if {[examine -radix unsigned /board_tb/passed] != 1} {quit -code 1}
quit -code 0


