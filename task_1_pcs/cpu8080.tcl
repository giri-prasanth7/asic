set_svf "cpu8080.svf"

set_host_options -max_cores 4

file mkdir log report netlist sdc_output
file mkdir report/area report/timing report/qor report/threshold

set PERIOD_LIST {0.6}
foreach PERIOD $PERIOD_LIST {

  #set PERIOD_S [expr {int($PERIOD * 1000)}]
  set PERIOD_S $PERIOD
  set time_ext "ns"
  
  set LOG_FILE "log/log_${PERIOD_S}${time_ext}.log"
  
  
  redirect -tee $LOG_FILE {
  
    reset_design

set DESIGN_REF_PATH "/home/synopsys/installs/LIBRARIES/SAED14nm_EDK"
set SEARCH_PATH "\
	${DESIGN_REF_PATH}/stdcell_hvt/milkyway/saed14nm_hvt_1p9m \
        ${DESIGN_REF_PATH}/stdcell_rvt/milkyway/saed14nm_rvt_1p9m \
        ${DESIGN_REF_PATH}/stdcell_lvt/milkyway/saed14nm_lvt_1p9m \
        ${DESIGN_REF_PATH}/SAED14nm_EDK_SRAM_v_05072020/lib/sram/milkyway/saed14_sram_1rw"

set TARGET_LIBRARY_FILES   "\
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_tt0p6v125c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_tt0p8v125c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ff0p7v125c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ff0p88v125c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ss0p6v125c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ss0p72v125c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ss0p6vm40c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ss0p72vm40c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ff0p7vm40c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_ff0p88vm40c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_tt0p6vm40c.db \
${DESIGN_REF_PATH}/stdcell_rvt/db_nldm/saed14rvt_tt0p8vm40c.db \
${DESIGN_REF_PATH}/SAED14nm_EDK_SRAM_v_05072020/lib/sram/logic_synth/single/saed14sram_tt0p8v25c.db \
${DESIGN_REF_PATH}/SAED14nm_EDK_SRAM_v_05072020/lib/sram/logic_synth/single/saed14sram_ff0p88v25c.db \
${DESIGN_REF_PATH}/SAED14nm_EDK_SRAM_v_05072020/lib/sram/logic_synth/single/saed14sram_ss0p72v25c.db "


set LINK_LIBRARY_FILES    "* $TARGET_LIBRARY_FILES"


set link_library  $LINK_LIBRARY_FILES 
set target_library $TARGET_LIBRARY_FILES

######################################################################
# Logical Library Settings
######################################################################
#set_app_var search_path "$SEARCH_PATH"
#set_app_var target_library "$TARGET_LIBRARY_FILES"
#set_app_var link_library " $LINK_LIBRARY_FILES "

##########################################################################################
# User-defined variables for physical library setup in dc_setup.tcl
##########################################################################################

set MW_DESIGN_LIB        MY_DESIGN_LIB    ;# User-defined Milkyway design library name

# Milkyway reference libraries
set MW_REFERENCE_LIB_DIRS "${SEARCH_PATH} "

set TECH_FILE "${DESIGN_REF_PATH}/tech/milkyway/saed14nm_1p9m_mw.tf" ;#  Milkyway technology file

set TLUPLUS_MAX_FILE  "${DESIGN_REF_PATH}/tech/star_rc/max/saed14nm_1p9m_Cmax.tluplus" ;#Max TLUPlus file

set TLUPLUS_MIN_FILE  "${DESIGN_REF_PATH}/tech/star_rc/min/saed14nm_1p9m_Cmin.tluplus" ;#Min TLUPlus file

set MAP_FILE   "${DESIGN_REF_PATH}/tech/star_rc/saed14nm_tf_itf_tluplus.map" ;#  Mapping file for TLUplus


######################################################################
# Physical Library Settings
######################################################################

set_app_var mw_reference_library $MW_REFERENCE_LIB_DIRS
set_app_var mw_design_library $MW_DESIGN_LIB

# create new Milkyway design library 
    
#create_mw_lib   -technology $TECH_FILE \
#                      -mw_reference_library $mw_reference_library \
#                      $mw_design_library

# Only create new Milkyway design library if it doesn't already exist
    if {![file isdirectory $mw_design_library ]} {
      create_mw_lib   -technology $TECH_FILE \
                      -mw_reference_library $mw_reference_library \
                      -hier_separator {/} \
                      -bus_naming_style {[%d]} \
                      $mw_design_library
    } else {
# If Milkyway design library already exists, continue by opening the existing library
    }
   
open_mw_lib $mw_design_library
check_library
set_tlu_plus_files -max_tluplus $TLUPLUS_MAX_FILE -min_tluplus $TLUPLUS_MIN_FILE \
-tech2itf_map $MAP_FILE

check_tlu_plus_files

analyze -library WORK -format verilog {./rtl/cpu8080.v}
#read_file -format verilog {./rtl/cpu8080.v}
elaborate cpu8080
current_design cpu8080

# check design quality
check_design

link
## Generating intermediate technology independet (GTECH) design ###########
write_file -format verilog -output {./GTECH/cpu8080_gtech.vs}

set ::PERIOD $PERIOD
source -echo ./cpu8080.sdc

check_timing

source ./cpu8080_pcon.tcl
#extract_physical_constraints ./floorplan/floorplan.def

#set_operating_conditions ss0p95v125c
set_operating_conditions -analysis_type bc_wc -min_library saed14rvt_ff0p88vm40c -max_library saed14rvt_ss0p72v125c -min ff0p88vm40c -max ss0p72v125c

set_leakage_optimization true
set_dynamic_optimization true 


#set auto_wire_load_selection false
#set_wire_load_model -name "16000"
#set_wire_load_mode top


#set_load -max 0.025 [get_ports Cout*]
set_fix_multiple_port_nets -all -buffer_constants [get_designs cpu8080]

set_clock_gating_registers -include_instances [remove_from_collection  [all_registers -clock clock] [get_cells "MemYHier/MemXb MemYHier/MemXa MemXHier/MemXb MemXHier/MemXa"]]


#compile_ultra
compile_ultra -no_autoungroup -exact_map -gate_clock

##########################/REPORTS\##########################
    
    set area_path [file join "report/area" "area_${PERIOD_S}${time_ext}.rpt"]
    set timing_path [file join "report/timing" "timing_${PERIOD_S}${time_ext}.rpt"]
    set threshold_path [file join "report/threshold" "threshold_${PERIOD_S}${time_ext}.rpt"]
    set qor_path [file join "report/qor" "qor_${PERIOD_S}${time_ext}.rpt"]
    set netlist_path [file join "netlist" "netlist_${PERIOD_S}${time_ext}.v"]
    set sdc_path [file join "sdc_output" "output_${PERIOD_S}${time_ext}.sdc"]

    
    report_area > $area_path
    report_timing > $timing_path
    report_power 
    report_timing -delay_type min
    report_constraint -verbose
    report_qor > $qor_path
    report_clock_gating
    report_threshold > $threshold_path
    
    change_names -rules verilog -verbose -hier
    write -hierarchy -format verilog -output $netlist_path
    write_sdc $sdc_path

}
}




