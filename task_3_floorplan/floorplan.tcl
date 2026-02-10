###############################################################################
# SANITY CHECKS – ensure DC ? ICC2 consistency before physical steps
###############################################################################
check_netlist
check_timing
report_design_mismatch -verbose


###############################################################################
# FLOORPLAN INITIALIZATION
# Conservative utilization for early-stage block-level PD
###############################################################################
initialize_floorplan  -core_utilization 0.65   -side_ratio {1 1}  -core_offset {5}


###############################################################################
# PIN PLACEMENT – DEFAULT BLOCK-LEVEL STRATEGY
# Place all ports on M3/M4, restricted to specific sides
###############################################################################
set_block_pin_constraints -self -allowed_layers {M3 M4} -sides 2

place_pins -self


###############################################################################
# PIN PLACEMENT – DIRECTION-AWARE (OPTIONAL / ADVANCED)
# 2 = output side, 4 = input side, 1 = inout (if available)
# Keep commented unless strict pin direction control is required
###############################################################################
# set_block_pin_constraints -self -allowed_layers {M3 M4} -sides 2
# place_pins -ports [get_ports -filter direction==out]

# set_block_pin_constraints -self -allowed_layers {M3 M4} -sides 4
# place_pins -ports [get_ports -filter direction==in]


###############################################################################
# INOUT PIN HANDLING (ONLY IF INOUT PORTS EXIST)
###############################################################################
# set_block_pin_constraints -self -allowed_layers {M3 M4} -sides 1
# place_pins -ports [get_ports -filter direction==inout]


###############################################################################
# INDIVIDUAL PIN CONSTRAINTS (FINE-GRAIN CONTROL)
# Useful for buses, critical pins, or fixed pin grids
###############################################################################
# set_individual_pin_constraints \
#   -allowed_layers {M3 M4} \
#   -location {0 244} \
#   -pin_spacing_distance 0.608 \
#   -ports [get_ports -filter direction==inout]


###############################################################################
# TIMING OPTIONS – KEEP FULL STA ACCURACY
###############################################################################
set_app_option -name time.disable_recovery_removal_checks -value false
set_app_option -name time.disable_case_analysis -value false


###############################################################################
# FIX PORT LOCATIONS
# Prevent movement during placement, CTS, and routing
###############################################################################
set_attribute [get_ports *] physical_status fixed
get_attribute [get_ports *] is_fixed


###############################################################################
# END CAP CELL INSERTION (SAED14)
###############################################################################
set_boundary_cell_rules \
  -top_boundary_cells    saed14rvt_base_frame_timing/SAEDRVT14_CAPT2 \
  -bottom_boundary_cells saed14rvt_base_frame_timing/SAEDRVT14_CAPB2 \
  -right_boundary_cell   saed14rvt_base_frame_timing/SAEDRVT14_CAPBTAP6 \
  -left_boundary_cell    saed14rvt_base_frame_timing/SAEDRVT14_CAPBIN13 \
  -prefix endcap

compile_targeted_boundary_cells \
  -target_objects [get_voltage_areas]


###############################################################################
# TAP CELL INSERTION
###############################################################################
create_tap_cells \
  -lib_cell saed14rvt_base_frame_timing/SAEDRVT14_CAPTTAP6 \
  -distance 30 \
  -skip_fixed_cells


###############################################################################
# LEGALITY CHECKS – VERIFY PHYSICAL VALIDITY
###############################################################################
check_legality -cells [get_cells bound*]
check_legality -cells [get_cells tap*]


# -------------------------------------------------
# Power Plan script starts
# -------------------------------------------------

## Create the PG nets
create_net -power  VDD
create_net -ground VSS


## Making logical connections
connect_pg_net -net VDD [get_pins -hierarchical "*/VDD"]
connect_pg_net -net VSS [get_pins -hierarchical "*/VSS"]


## Setting up the attribute for TIE cells
set_attribute [get_lib_cells /*TIE] dont_touch false
set_lib_cell_purpose -include optimization [get_lib_cells /*TIE]


## Creating PG rails (Top-level mesh)
create_pg_mesh_pattern P_top_two \
  -layers { \
    { {horizontal_layer: M9} {width: 0.12} {spacing: interleaving} {pitch: 4.8} {offset: 1.6} {trim: true} } \
    { {vertical_layer:   M8} {width: 0.12} {spacing: interleaving} {pitch: 4.8} {offset: 1.6} {trim: true} } \
  }

set_pg_strategy S_default_vddvss \
  -core \
  -pattern { {name: P_top_two} {nets: {VSS VDD}} } \
  -extension { {stop: design_boundary_and_generate_pin} }

compile_pg -strategies {S_default_vddvss}


## Creating standard cell rails
create_pg_std_cell_conn_pattern std_rail_conn1 \
  -rail_width 0.094 \
  -layers M1

set_pg_strategy std_rail_1 \
  -pattern { {name: std_rail_conn1} {nets: "VDD VSS"} } \
  -core

compile_pg -strategies std_rail_1


## Creation of vias between rails and PG straps
# create_pg_vias -nets {VDD VSS} -from_layers M1 -to_layers M9 -drc no_check


## Check physical connectivity of PG nets
check_pg_connectivity


## Check for PG DRC errors
check_pg_drc