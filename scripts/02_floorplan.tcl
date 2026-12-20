# Enable multi-threading
set_host_options -max_cores 4

# 1. Open library and copy block from 01_init to 02_floorplan
open_lib spi_master.dlib
copy_block -from_block 01_init -to_block 02_floorplan -force
open_block 02_floorplan

# 2. Set preferred routing directions for metal layers
set_attribute [get_layers {M1 M3 M5 M7 M9}] routing_direction horizontal
set_attribute [get_layers {M2 M4 M6 M8}] routing_direction vertical

# 3. Initialize floorplan (50x50 um core, 5 um offset around core)
initialize_floorplan -control_type core -side_length {50 50} -core_offset {5}

# 4. Place I/O signal pins on M3 and M4
set_block_pin_constraints -self -allowed_layers {M3 M4}
place_pins -self

# 5. Create logical power (VDD) and ground (VSS) nets and ports
create_net -power VDD
create_net -ground VSS
create_port -port_type power VDD
create_port -port_type ground VSS
connect_net -net VDD [get_ports VDD]
connect_net -net VSS [get_ports VSS]

# 6. Create power ring around core (M7 horizontal, M8 vertical)
create_pg_ring_pattern ring_pattern \
    -horizontal_layer M7 -horizontal_width 1.0 -horizontal_spacing 0.5 \
    -vertical_layer   M8 -vertical_width   1.0 -vertical_spacing   0.5
set_pg_strategy core_ring -core \
    -pattern {{name: ring_pattern} {nets: {VDD VSS}} {offset: {1.0 1.0}}}
compile_pg -strategies core_ring

# 7. Create power mesh (straps) across core and connect to ring
create_pg_mesh_pattern mesh_pattern -layers {
    {{vertical_layer: M6}   {width: 0.6} {pitch: 15} {spacing: interleaving}}
    {{horizontal_layer: M7} {width: 0.8} {pitch: 15} {spacing: interleaving}}
}
set_pg_strategy core_mesh -core \
    -pattern {{name: mesh_pattern} {nets: {VDD VSS}}} \
    -extension {{stop: outermost_ring}}
compile_pg -strategies core_mesh

# 8. Create M1 standard cell power rails
create_pg_std_cell_conn_pattern rail_pattern -layers {M1} -rail_width 0.094 
set_pg_strategy std_cell_rails -core \
    -pattern {{name: rail_pattern} {nets: {VDD VSS}}}
compile_pg -strategies std_cell_rails
# Drop stacked PG vias from M1 standard cell rails up to M8 vertical mesh
create_pg_vias -nets {VDD VSS} -from_layers M1 -to_layers M6 -drc no_check
# 9. Verify PG DRC and connectivity
redirect -file ../reports/02_pg_drc.rpt  { check_pg_drc }
redirect -file ../reports/02_pg_conn.rpt { check_pg_connectivity }

# 10. Save floorplan block and library
save_block
save_lib
