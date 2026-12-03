create_clock -name CLOCK_50 -period 20.000 [get_ports CLOCK_50]
derive_clock_uncertainty
# External switches and the reset button are asynchronous.
set_false_path -from [get_ports {SW[*] KEY0_N}]
# Human-visible LEDs have no receiving clock.
set_false_path -to [get_ports {LEDR[*]}]
