package require -exact qsys 13.0
set is_lab4 [file exists avalon_apb_hw.tcl]
create_system nios_system
set_project_property DEVICE_FAMILY "Cyclone II"
set_project_property DEVICE EP2C20F484C7

add_instance clk_0 clock_source
set_instance_parameter_value clk_0 clockFrequency 50000000

add_instance cpu altera_nios2_qsys
set_instance_parameter_value cpu impl Tiny
set_instance_parameter_value cpu resetSlave ram.s1
set_instance_parameter_value cpu resetOffset 0
set_instance_parameter_value cpu exceptionSlave ram.s1
set_instance_parameter_value cpu exceptionOffset 32

add_instance ram altera_avalon_onchip_memory2
set_instance_parameter_value ram memorySize 16384
set_instance_parameter_value ram initMemContent true
set_instance_parameter_value ram useNonDefaultInitFile true
set_instance_parameter_value ram initializationFileName firmware.hex

add_instance switches altera_avalon_pio
set_instance_parameter_value switches width 8
set_instance_parameter_value switches direction Input
add_instance leds altera_avalon_pio
set_instance_parameter_value leds width 8
set_instance_parameter_value leds direction Output
add_instance uart altera_avalon_jtag_uart
add_instance timer altera_avalon_timer
set_instance_parameter_value timer period 100
set_instance_parameter_value timer periodUnits MSEC
if {$is_lab4} {
    add_instance regs avalon_apb
}

set endpoints {
    cpu.clk cpu.reset_n
    ram.clk1 ram.reset1
    switches.clk switches.reset
    leds.clk leds.reset
    uart.clk uart.reset
    timer.clk timer.reset
}
if {$is_lab4} { lappend endpoints regs.clock regs.reset }
foreach {clock reset} $endpoints {
    add_connection clk_0.clk $clock
    add_connection clk_0.clk_reset $reset
}
add_connection cpu.instruction_master ram.s1
set_connection_parameter_value cpu.instruction_master/ram.s1 baseAddress 0x0000
foreach {slave base} {
    ram.s1 0x0000
    cpu.jtag_debug_module 0x4000
    switches.s1 0x4800
    leds.s1 0x4810
    uart.avalon_jtag_slave 0x4820
    timer.s1 0x4840
} {
    add_connection cpu.data_master $slave
    set_connection_parameter_value cpu.data_master/$slave baseAddress $base
}
add_connection cpu.instruction_master cpu.jtag_debug_module
set_connection_parameter_value cpu.instruction_master/cpu.jtag_debug_module baseAddress 0x4000
add_connection cpu.d_irq uart.irq
set_connection_parameter_value cpu.d_irq/uart.irq irqNumber 0
add_connection cpu.d_irq timer.irq
set_connection_parameter_value cpu.d_irq/timer.irq irqNumber 1
if {$is_lab4} {
    add_connection cpu.data_master regs.slave
    set_connection_parameter_value cpu.data_master/regs.slave baseAddress 0x4830
}
add_interface clk clock sink
set_interface_property clk EXPORT_OF clk_0.clk_in
add_interface reset reset sink
set_interface_property reset EXPORT_OF clk_0.clk_in_reset
add_interface switches conduit end
set_interface_property switches EXPORT_OF switches.external_connection
add_interface leds conduit end
set_interface_property leds EXPORT_OF leds.external_connection

save_system nios_system.qsys




