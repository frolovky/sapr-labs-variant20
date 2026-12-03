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
add wave -label STATE -radix unsigned /board_tb/dut/system_i/regs/state
add wave -label PADDR -radix hexadecimal /board_tb/dut/system_i/regs/paddr
add wave -label PWRITE -radix binary /board_tb/dut/system_i/regs/pwrite
add wave -label PWDATA -radix hexadecimal /board_tb/dut/system_i/regs/pwdata
add wave -label READDATA -radix hexadecimal /board_tb/dut/system_i/regs/readdata
add wave -label PSEL -radix binary /board_tb/dut/system_i/regs/psel
add wave -label PENABLE -radix binary /board_tb/dut/system_i/regs/penable
add wave -label PREADY -radix binary /board_tb/dut/system_i/regs/pready
add wave -label WAITREQUEST -radix binary /board_tb/dut/system_i/regs/waitrequest
add wave -radix hexadecimal /board_tb/dut/system_i/regs/peripheral/register_with_some_name
add wave -radix hexadecimal /board_tb/dut/system_i/regs/peripheral/date_value
add wave -radix hexadecimal /board_tb/dut/system_i/regs/peripheral/surname
add wave -radix hexadecimal /board_tb/dut/system_i/regs/peripheral/given_name
configure wave -namecolwidth 155 -valuecolwidth 90 -timelineunits us
run 300us
wave zoom range 0us 10us
update
