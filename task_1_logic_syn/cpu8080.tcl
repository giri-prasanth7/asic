set_host_options -max_cores 4

file mkdir log report netlist sdc_output

set PERIOD_LIST {0.9}
foreach PERIOD $PERIOD_LIST {
  #set PERIOD_PS [expr {int($PERIOD * 1000)}]
  set PERIOD_PS 0.9
  set time_ext "tclk"
  
  set LOG_FILE "log/log_${PERIOD_PS}${time_ext}.log"
  
  reset_design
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
        
    analyze -library WORK -format verilog {./rtl/cpu8080.v}
    #read_file -format verilog {./rtl/cpu8080.v}
    elaborate cpu8080
    current_design cpu8080
    
    # check design quality
    check_design
    
    link
    
    set ::PERIOD $PERIOD
    source -echo ./cpu8080.sdc
    
    check_timing
    
    set auto_wire_load_selection false
    set_wire_load_model -name "16000"
    set_wire_load_mode top
    
    
    set_operating_conditions -analysis_type bc_wc -min_library saed14lvt_base_ff0p88vm40c -max_library saed14hvt_cg_ss0p72v125c -min ff0p88vm40c -max ss0p72v125c
    
    set_leakage_optimization true
    set_dynamic_optimization true
    
    set_fix_multiple_port_nets -all -buffer_constants [get_designs cpu8080]
    
    
    compile -exact_map -gate_clock
    
    set_app_var report_default_significant_digits 6
    
    ##########################/REPORTS\##########################
    
    set area_path [file join "report" "area_${PERIOD_PS}${time_ext}.rpt"]
    set timing_path [file join "report" "timing_${PERIOD_PS}${time_ext}.rpt"]
    set threshold_path [file join "report" "threshold_${PERIOD_PS}${time_ext}.rpt"]
    set qor_path [file join "report" "qor_${PERIOD_PS}${time_ext}.rpt"]
    set netlist_path [file join "netlist" "netlist_${PERIOD_PS}${time_ext}.v"]
    set sdc_path [file join "sdc_output" "output_${PERIOD_PS}${time_ext}.sdc"]

    
    report_area > $area_path
    report_timing > $timing_path
    report_power 
    report_timing -delay_type min
    report_constraint -verbose
    report_qor > $qor_path
    report_clock_gating
    report_threshold > $threshold_path
    
    change_names -rules verilog -verbose -hier
    write -f verilog -h -out $netlist_path
    write_sdc $sdc_path
      
  }
}



