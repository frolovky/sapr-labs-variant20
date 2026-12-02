onerror {quit -code 1}
onbreak {quit -code 1}
vlib work
vlog -sv Reg1L.v rsp.v lab1.sv lab1_tb.sv
vsim work.lab1_tb
run 30 us
if {[examine -radix unsigned /lab1_tb/passed] != 1} {quit -code 1}
quit -code 0
