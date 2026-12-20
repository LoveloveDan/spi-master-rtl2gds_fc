# Enable multi-threading
set_host_options -max_cores 4

# 1. Open library and copy block from 05_route to 06_final
open_lib spi_master.dlib
copy_block -from_block 05_route -to_block 06_final -force
open_block 06_final

# 2. Create physical PG terminals on M7 rings for VDD and VSS ports
create_terminal -of_objects [index_collection [get_shapes -of_objects [get_nets VDD] -filter "layer_name == M7"] 0]
create_terminal -of_objects [index_collection [get_shapes -of_objects [get_nets VSS] -filter "layer_name == M7"] 0]

# 3. Run final signoff checks (DRC, LVS, PG connectivity)
redirect -file ../reports/06_check_routes.rpt { check_routes }
redirect -file ../reports/06_check_lvs.rpt    { check_lvs }
redirect -file ../reports/06_pg_conn.rpt      { check_pg_connectivity }

# 4. Export final Back-End deliverables to outputs/
write_gds ../outputs/spi_master.gds
write_verilog ../outputs/spi_master_sim.v
write_verilog -include {pg_netlist} ../outputs/spi_master_lvs.v
write_def ../outputs/spi_master.def
write_parasitics -output ../outputs/spi_master
write_sdc -output ../outputs/spi_master_final.sdc

# 5. Save final block and library
save_block
save_lib
