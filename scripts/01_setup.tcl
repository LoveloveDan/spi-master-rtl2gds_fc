#Enable multi-threading
set_host_options -max_cores 4
# 1. Define PDK, Techno file and NDM libraries
set PDK "/home/lam/pdk/yanfuti_icc2_block-main/library/"
set TF_FILE "/home/lam/pdk/yanfuti_icc2_block-main/library/tech/icc2/saed32nm_1p9m_mw.v10.tf"
set NPM_FILES  [list "$PDK/ndm/saed32_rvt.ndm" "$PDK/ndm/saed32_lvt.ndm" "$PDK/ndm/saed32_hvt.ndm"]
#Remove old design lib and create new one
file delete -force spi_master.dlib
create_lib spi_master.dlib -technology $TF_FILE -ref_libs $NPM_FILES
#Load RC parasitic models and layer mapping files
read_parasitic_tech -tlup "$PDK/tech/tluplus/saed32nm_1p9m_Cmax.tluplus" -layermap "$PDK/tech/tluplus/saed32nm_tf_itf_tluplus.map" -name max_tlu
read_parasitic_tech -tlup "$PDK/tech/tluplus/saed32nm_1p9m_Cmin.tluplus" -layermap "$PDK/tech/tluplus/saed32nm_tf_itf_tluplus.map" -name min_tlu
# 2. READ & ELABORATE
set RTL_FILE "/home/lam/spi_master_fc/rtl/spi_master.v"
analyze -format verilog $RTL_FILE
elaborate spi_master
set_top_module spi_master
# 3. Apply timing constraints, PVT label and parasitic specs
source "/home/lam/spi_master_fc/sdc/spi_master.sdc"
set_process_label slow
set_parasitic_parameters -early_spec min_tlu -late_spec max_tlu
# 4. Run sanity checks and export reports
redirect -file ../reports/01_pvt.rpt	{report_pvt}
redirect -file ../reports/01_clocks.rpt {report_clocks}
redirect -file ../reports/01_timing_check.rpt {check_timing}
# 5. SAVE BLOCK AND LIB
save_block -as 01_init
save_lib
