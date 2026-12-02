onerror {quit -code 1}
onbreak {quit -code 1}
vlib work
vlog -sv apb_master.sv apb_slave.sv apb_tb.sv
foreach mode {1 0} {
    vsim -gDEMO_MODE=$mode work.apb_tb
    run 2 us
    if {[examine -radix unsigned /apb_tb/passed] != 1} {quit -code 1}
    quit -sim
}
quit -code 0
