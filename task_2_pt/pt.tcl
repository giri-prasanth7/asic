set_host_options -max_cores 4  

file mkdir log report 
file mkdir report/timing report/analysis_coverage report/threshold

set PERIOD_S "1"
set time_ext ""
  
set LOG_FILE "log/log_${PERIOD_S}${time_ext}.log"
redirect -tee $LOG_FILE {

set DESIGN_REF_PATH "/home/synopsys/installs/LIBRARIES/SAED14_EDK"
    
set TARGET_LIBRARY_FILES   "\
$DESIGN_REF_PATH/SAED14nm_EDK_STD_RVT/liberty/nldm/base/saed14rvt_base_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_RVT/liberty/nldm/base/saed14rvt_base_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_RVT/liberty/nldm/base/saed14rvt_base_ff0p88vm40c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_HVT/liberty/nldm/base/saed14hvt_base_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_HVT/liberty/nldm/base/saed14hvt_base_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_HVT/liberty/nldm/base/saed14hvt_base_ff0p88vm40c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_LVT/liberty/nldm/base/saed14lvt_base_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_LVT/liberty/nldm/base/saed14lvt_base_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_LVT/liberty/nldm/base/saed14lvt_base_ff0p88vm40c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_HVT/liberty/nldm/cg/saed14hvt_cg_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_HVT/liberty/nldm/cg/saed14hvt_cg_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_HVT/liberty/nldm/cg/saed14hvt_cg_ff0p88vm40c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_RVT/liberty/nldm/cg/saed14rvt_cg_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_RVT/liberty/nldm/cg/saed14rvt_cg_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_RVT/liberty/nldm/cg/saed14rvt_cg_ff0p88vm40c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_LVT/liberty/nldm/cg/saed14lvt_cg_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_LVT/liberty/nldm/cg/saed14lvt_cg_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_STD_LVT/liberty/nldm/cg/saed14lvt_cg_ff0p88vm40c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_SRAM/liberty/nldm/saed14sram_tt0p8v25c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_SRAM/liberty/nldm/saed14sram_ss0p72v125c.db \
$DESIGN_REF_PATH/SAED14nm_EDK_SRAM/liberty/nldm/saed14sram_ff0p88vm40c.db "
    
set LINK_LIBRARY_FILES "* $TARGET_LIBRARY_FILES"
    
set link_library  $LINK_LIBRARY_FILES 
set target_library $TARGET_LIBRARY_FILES

#netlist from logical synthesys
read_verilog ./netlist_cpu8080.v
current_design cpu8080
link 

source ./output_sdc.sdc
check_timing 

update_timing -full

set_app_var report_default_significant_digits 6
##########################/REPORTS\##########################

set timing_path [file join "report/timing" "timing_${PERIOD_S}${time_ext}.rpt"]
set threshold_path [file join "report/threshold" "threshold_${PERIOD_S}${time_ext}.rpt"]
set analysis_coverage_path [file join "report/analysis_coverage" "analysis_coverage_${PERIOD_S}${time_ext}.rpt"]

report_timing > $timing_path
report_timing -delay_type min
report_constraint -verbose
report_analysis_coverage > $analysis_coverage_path
report_threshold > $threshold_path
}
