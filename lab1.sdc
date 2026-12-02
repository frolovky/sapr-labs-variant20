# Timing constraints for lab1 (variant 20, DE1).
# The design is combinational: switches D[9..0] -> LEDs Y[2..0],
# input C does not drive any logic. A virtual 50 MHz clock is used
# so that TimeQuest analyzes the D -> Y paths.
create_clock -name virt_clk -period 20.000

set_input_delay  -clock virt_clk 0.000 [get_ports {D[*]}]
set_output_delay -clock virt_clk 0.000 [get_ports {Y[*]}]

