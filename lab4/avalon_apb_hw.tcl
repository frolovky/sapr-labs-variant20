package require -exact qsys 13.0
set_module_property NAME avalon_apb
set_module_property VERSION 1.0
set_module_property DISPLAY_NAME "Avalon MM to APB registers"
add_fileset rtl QUARTUS_SYNTH
set_fileset_property rtl TOP_LEVEL avalon_apb
add_fileset_file avalon_apb.sv SYSTEM_VERILOG PATH avalon_apb.sv TOP_LEVEL_FILE
add_fileset_file apb_slave.sv SYSTEM_VERILOG PATH ../lab2/apb_slave.sv
add_fileset sim_rtl SIM_VERILOG
set_fileset_property sim_rtl TOP_LEVEL avalon_apb
add_fileset_file avalon_apb.sv SYSTEM_VERILOG PATH avalon_apb.sv TOP_LEVEL_FILE
add_fileset_file apb_slave.sv SYSTEM_VERILOG PATH ../lab2/apb_slave.sv

add_interface clock clock sink
add_interface_port clock clk clk Input 1
add_interface reset reset sink
set_interface_property reset associatedClock clock
set_interface_property reset synchronousEdges DEASSERT
add_interface_port reset reset_n reset_n Input 1

add_interface slave avalon slave
set_interface_property slave associatedClock clock
set_interface_property slave associatedReset reset
set_interface_property slave addressUnits WORDS
set_interface_property slave readLatency 0
add_interface_port slave address address Input 2
add_interface_port slave read read Input 1
add_interface_port slave write write Input 1
add_interface_port slave writedata writedata Input 32
add_interface_port slave readdata readdata Output 32
add_interface_port slave waitrequest waitrequest Output 1

