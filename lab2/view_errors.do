onerror {resume}
transcript file errors_gui.log
vlib work_errors
vlog -work work_errors -sv apb_master.sv apb_slave.sv apb_tb.sv
vsim -novopt -gDEMO_MODE=0 work_errors.apb_tb
view wave
add wave -label PCLK /apb_tb/pclk
add wave -label PRESETn /apb_tb/presetn
add wave -label PSEL /apb_tb/psel
add wave -label PENABLE /apb_tb/penable
add wave -label PWRITE /apb_tb/pwrite
add wave -label PADDR -radix hexadecimal /apb_tb/paddr
add wave -label PWDATA -radix hexadecimal /apb_tb/pwdata
add wave -label PRDATA -radix hexadecimal /apb_tb/prdata
add wave -label PREADY /apb_tb/pready
add wave -label PSLVERR /apb_tb/pslverr
add wave -label REG0 -radix hexadecimal /apb_tb/slave/register_with_some_name
add wave -label DATE -radix hexadecimal /apb_tb/slave/date_value
add wave -label SURNAME -radix hexadecimal /apb_tb/slave/surname
add wave -label NAME -radix hexadecimal /apb_tb/slave/given_name
configure wave -namecolwidth 155 -valuecolwidth 90 -timelineunits ns
run 920ns
wave zoom range 620ns 800ns
update

