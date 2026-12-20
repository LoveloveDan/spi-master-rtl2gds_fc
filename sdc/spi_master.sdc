#Define main clock(10ns period) and clock uncertainty
create_clock -name clk -period 10.0 [get_ports clk]
set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold 0.05 [get_clocks clk]
#Set input timing and transition constraints
set data_inputs [remove_from_collection [all_inputs] [get_ports clk]]
set_input_delay 2.0 -clock clk $data_inputs
set_input_transition 0.1 $data_inputs
# Set output timing and capacitive load constraints (20 fF)
set_output_delay 2.0 -clock clk [all_outputs]
set_load 20.0 [all_outputs]
# Exclude asynchronous reset from timing analysis
set_false_path -from [get_ports rst_n]
