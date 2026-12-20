# Enable multi-threading
set_host_options -max_cores 4
# 1. Open library and copy block from 03_place to 04_cts
open_lib spi_master.dlib
copy_block -from_block 03_place -to_block 04_cts -force
open_block 04_cts
# 2. Enable CRPR (Clock Reconvergence Pessimism Removal) for accurate timing
set_app_options -name time.remove_clock_reconvergence_pessimism -value true
# 3. Constrain clock routing to intermediate metal layers (M3 to M6)
set_clock_routing_rules -clocks [get_clocks clk] \
   -default_rule -min_routing_layer M3 -max_routing_layer M6
# 4. Run CTS (build clock tree, route clock nets, and optimize setup/hold)
clock_opt
# 5. Connect VDD/VSS pins of newly inserted clock and hold-fix buffers
connect_pg_net -automatic
# 6. Export CTS, timing (setup & hold), and legality reports
redirect -file ../reports/04_clock_qor.rpt  { report_clock_qor }
redirect -file ../reports/04_qor.rpt        { report_qor }
redirect -file ../reports/04_timing_max.rpt { report_timing -delay_type max -max_paths 5 }
redirect -file ../reports/04_timing_min.rpt { report_timing -delay_type min -max_paths 5 }
redirect -file ../reports/04_legality.rpt   { check_legality -verbose }
# 7. Save CTS block and library
save_block
save_lib
