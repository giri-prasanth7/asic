#set sdc_version 2.1
#reset_design

#set PERIOD  5

# -----------------------------
# Percentage-based constraints
# -----------------------------
set INPUT_DELAY_PCT    0.30
set OUTPUT_DELAY_PCT   0.30
set CLK_LAT_PCT        0.08
set SRC_LAT_PCT        0.08
set MIN_IO_PCT         0.08
set UNCERTAINTY_PCT    0.02
set MAX_TRANS_PCT      0.10
set CLK_TRANS_PCT      0.10


# Derived absolute values
# -----------------------------
set INPUT_DELAY     [expr {$INPUT_DELAY_PCT  * $PERIOD}]
set OUTPUT_DELAY    [expr {$OUTPUT_DELAY_PCT * $PERIOD}]
set CLOCK_LATENCY   [expr {$CLK_LAT_PCT       * $PERIOD}]
set SOURCE_LATENCY  [expr {$SRC_LAT_PCT       * $PERIOD}]
set MIN_IO_DELAY    [expr {$MIN_IO_PCT        * $PERIOD}]
set CLK_UNCERTAINTY [expr {$UNCERTAINTY_PCT   * $PERIOD}]
set MAX_TRANSITION  [expr {$MAX_TRANS_PCT     * $PERIOD}]
set CLK_TRANSITION  [expr {$CLK_TRANS_PCT     * $PERIOD}]

## CLOCK BASICS
create_clock -name "clock" -period $PERIOD [get_ports clock]
set_clock_latency $CLOCK_LATENCY [get_clocks clock]
set_clock_latency -source $SOURCE_LATENCY [get_clocks clock]
set_clock_uncertainty $CLK_UNCERTAINTY [get_clocks clock]
set_clock_transition $CLK_TRANSITION [get_clocks clock]


## GROUPING
group_path  -name CLOCK\
            -to clock\
            -weight 1

group_path  -name INPUTS\
            -through [all_inputs]\
            -weight 1

group_path  -name OUTPUTS\
            -to [all_outputs]\
            -weight 1

group_path  -name COMBO\
            -from [all_inputs]\
            -to [all_outputs]\
            -weight 1

## IN/OUT
set INPUTPORTS [remove_from_collection [all_inputs] [get_ports clock]]
set OUTPUTPORTS [all_outputs]
  
set_input_delay -clock "clock" -max $INPUT_DELAY $INPUTPORTS 
set_output_delay -clock "clock" -max $OUTPUT_DELAY $OUTPUTPORTS
set_input_delay -clock "clock" -min $MIN_IO_DELAY $INPUTPORTS 
set_output_delay -clock "clock" -min $MIN_IO_DELAY $OUTPUTPORTS

## DRC
set_max_transition $MAX_TRANSITION [current_design]
set_max_capacitance 100 [current_design]
set_max_fanout 200 [current_design]

set REFLIB saed14rvt_tt0p8v125c
set BUFFER "SAEDRVT14_BUF_4"
set BUF_IN_PIN "A"
set BUF_OUT_PIN "X"

set_load [expr 10 * [load_of $REFLIB/$BUFFER/$BUF_IN_PIN]] [all_outputs]

set_driving_cell -library $REFLIB -lib_cell $BUFFER -pin $BUF_OUT_PIN $INPUTPORTS






