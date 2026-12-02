onerror {quit -code 1}
onbreak {quit -code 1}
cd simulation/modelsim
vlib work
vlog lab1.vo
vlog -sv ../../lab1_tb.sv
vsim -L cycloneii_ver -L altera_ver -L altera_mf_ver work.lab1_tb
run 30 us
if {[examine -radix unsigned /lab1_tb/passed] != 1} {quit -code 1}
quit -code 0


