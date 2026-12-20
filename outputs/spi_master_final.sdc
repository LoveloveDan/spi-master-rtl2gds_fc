################################################################################
#
# Design name:  06_final
#
# Created by fc write_sdc on Sun Dec 20 16:59:14 2026
#
################################################################################

set sdc_version 2.2
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: default
# Corner: default
# Scenario: default

# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 2
create_clock -name clk -period 10 -waveform {0 5} [get_ports {clk}]
set_propagated_clock [get_clocks {clk}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 13
set_false_path -from [get_ports {rst_n}]
set_load -pin_load 20 [get_ports {rx_data[7]}]
set_load -pin_load 20 [get_ports {rx_data[6]}]
set_load -pin_load 20 [get_ports {rx_data[5]}]
set_load -pin_load 20 [get_ports {rx_data[4]}]
set_load -pin_load 20 [get_ports {rx_data[3]}]
set_load -pin_load 20 [get_ports {rx_data[2]}]
set_load -pin_load 20 [get_ports {rx_data[1]}]
set_load -pin_load 20 [get_ports {rx_data[0]}]
set_load -pin_load 20 [get_ports {busy}]
set_load -pin_load 20 [get_ports {done}]
set_load -pin_load 20 [get_ports {sclk}]
set_load -pin_load 20 [get_ports {mosi}]
set_load -pin_load 20 [get_ports {cs_n}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin useful_skew
set_clock_latency -min 0.413914 [get_clocks {clk}]
# -origin useful_skew
set_clock_latency -max 0.427799 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_clock_uncertainty -setup 0.2 [get_clocks {clk}]
set_clock_uncertainty -hold 0.05 [get_clocks {clk}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {rst_n}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {start}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[7]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[6]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[5]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[4]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[3]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[2]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[1]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {clk_div[0]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[7]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[6]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[5]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[4]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[3]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[2]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[1]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {tx_data[0]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 8
set_input_transition 0.1 [get_ports {miso}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {rst_n}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {start}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[7]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[6]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[5]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[4]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[3]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[2]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[1]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {clk_div[0]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[7]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[6]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[5]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[4]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[3]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[2]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[1]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {tx_data[0]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[7]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[6]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[5]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[4]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[3]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[2]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[1]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {rx_data[0]}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {busy}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {done}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 7
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {miso}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sclk}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {mosi}]
# /home/lam/spi_master_fc/sdc/spi_master.sdc, line 10
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {cs_n}]
