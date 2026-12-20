# Enable multi-threading
set_host_options -max_cores 4
# 1. Open library and copy block from 02_floorplan to 03_place
open_lib spi_master.dlib
copy_block -from_block 02_floorplan -to_block 03_place -force
open_block 03_place
# 2. Allow placement without SCANDEF (no DFT scan chain in this design)
set_app_options -name place.coarse.continue_on_missing_scandef -value true
# 3. Run unified logic synthesis and physical placement
compile_fusion
# 4. Connect VDD/VSS pins of all newly synthesized cells to PG nets
connect_pg_net -automatic
# 5. Run placement checks and export QoR reports
redirect -file ../reports/03_legality.rpt    { check_legality -verbose }
redirect -file ../reports/03_utilization.rpt { report_utilization }
redirect -file ../reports/03_qor.rpt         { report_qor }
redirect -file ../reports/03_timing_max.rpt  { report_timing -delay_type max -max_paths 5 }
redirect -file ../reports/03_power.rpt       { report_power }
# 6. Save placed block and library
save_block
save_lib
