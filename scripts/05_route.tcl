# Enable multi-threading
set_host_options -max_cores 4

# 1. Open library and copy block from 04_cts to 05_route
open_lib spi_master.dlib
copy_block -from_block 04_cts -to_block 05_route -force
open_block 05_route

# 2. Restrict signal routing up to M6 (keep M7/M8/M9 clean for power grid)
set_ignored_layers -max_routing_layer M6

# 3. Perform global, track, and detail routing for all signal nets
route_auto

# 4. Run post-route timing, crosstalk, and DRC optimization
route_opt

# 5. Insert standard cell fillers to ensure continuous power rails and wells
set filler_cells [get_object_name [get_lib_cells -quiet "saed32_rvt*/*FILL*"]]
puts "INFO: Inserting filler cells: $filler_cells"
if { [llength $filler_cells] > 0 } {
    create_stdcell_fillers -lib_cells $filler_cells
    connect_pg_net -automatic
    remove_stdcell_fillers_with_violation
}

# 6. Verify routing DRC, LVS connectivity, and export final QoR reports
redirect -file ../reports/05_check_routes.rpt { check_routes }
redirect -file ../reports/05_check_lvs.rpt    { check_lvs }
redirect -file ../reports/05_qor.rpt          { report_qor }
redirect -file ../reports/05_timing_max.rpt   { report_timing -delay_type max -max_paths 5 }
redirect -file ../reports/05_timing_min.rpt   { report_timing -delay_type min -max_paths 5 }
redirect -file ../reports/05_power.rpt        { report_power }

# 7. Save routed block and library
save_block
save_lib
