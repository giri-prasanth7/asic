###################################################################

# Created by write_sdc on Sat Jan 10 12:18:18 2026

###################################################################
set sdc_version 2.1

set_units -time ns -resistance kOhm -capacitance pF -voltage V -current uA
set_operating_conditions -analysis_type bc_wc -max ss0p72v125c -max_library    \
saed14hvt_cg_ss0p72v125c\
                         -min ff0p88vm40c -min_library                         \
saed14lvt_base_ff0p88vm40c
set_wire_load_mode top
set_wire_load_model -name 16000 -library saed14rvt_base_tt0p8v25c
set_max_fanout 200 [current_design]
set_max_capacitance 100 [current_design]
set_max_transition 0.076 [current_design]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[7]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[6]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[5]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[4]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[3]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[2]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[1]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports {data[0]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports intr]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports waitr]
set_driving_cell -lib_cell SAEDRVT14_BUF_4 -library saed14rvt_base_tt0p8v25c   \
-pin X [get_ports reset]
set_load -pin_load 0.01201 [get_ports {addr[15]}]
set_load -pin_load 0.01201 [get_ports {addr[14]}]
set_load -pin_load 0.01201 [get_ports {addr[13]}]
set_load -pin_load 0.01201 [get_ports {addr[12]}]
set_load -pin_load 0.01201 [get_ports {addr[11]}]
set_load -pin_load 0.01201 [get_ports {addr[10]}]
set_load -pin_load 0.01201 [get_ports {addr[9]}]
set_load -pin_load 0.01201 [get_ports {addr[8]}]
set_load -pin_load 0.01201 [get_ports {addr[7]}]
set_load -pin_load 0.01201 [get_ports {addr[6]}]
set_load -pin_load 0.01201 [get_ports {addr[5]}]
set_load -pin_load 0.01201 [get_ports {addr[4]}]
set_load -pin_load 0.01201 [get_ports {addr[3]}]
set_load -pin_load 0.01201 [get_ports {addr[2]}]
set_load -pin_load 0.01201 [get_ports {addr[1]}]
set_load -pin_load 0.01201 [get_ports {addr[0]}]
set_load -pin_load 0.01201 [get_ports {data[7]}]
set_load -pin_load 0.01201 [get_ports {data[6]}]
set_load -pin_load 0.01201 [get_ports {data[5]}]
set_load -pin_load 0.01201 [get_ports {data[4]}]
set_load -pin_load 0.01201 [get_ports {data[3]}]
set_load -pin_load 0.01201 [get_ports {data[2]}]
set_load -pin_load 0.01201 [get_ports {data[1]}]
set_load -pin_load 0.01201 [get_ports {data[0]}]
set_load -pin_load 0.01201 [get_ports readmem]
set_load -pin_load 0.01201 [get_ports writemem]
set_load -pin_load 0.01201 [get_ports readio]
set_load -pin_load 0.01201 [get_ports writeio]
set_load -pin_load 0.01201 [get_ports inta]
create_clock [get_ports clock]  -period 0.76  -waveform {0 0.38}
set_clock_latency 0.0608  [get_clocks clock]
set_clock_latency -source 0.0608  [get_clocks clock]
set_clock_uncertainty 0.3  [get_clocks clock]
set_clock_transition -min -fall 0.3 [get_clocks clock]
set_clock_transition -min -rise 0.3 [get_clocks clock]
set_clock_transition -max -fall 0.3 [get_clocks clock]
set_clock_transition -max -rise 0.3 [get_clocks clock]
group_path -name CLOCK  -to [get_clocks clock]
group_path -name COMBO  -from [list [get_ports {data[7]}] [get_ports {data[6]}] [get_ports {data[5]}] \
[get_ports {data[4]}] [get_ports {data[3]}] [get_ports {data[2]}] [get_ports   \
{data[1]}] [get_ports {data[0]}] [get_ports intr] [get_ports waitr] [get_ports \
reset] [get_ports clock]]  -to [list [get_ports {addr[15]}] [get_ports {addr[14]}] [get_ports            \
{addr[13]}] [get_ports {addr[12]}] [get_ports {addr[11]}] [get_ports           \
{addr[10]}] [get_ports {addr[9]}] [get_ports {addr[8]}] [get_ports {addr[7]}]  \
[get_ports {addr[6]}] [get_ports {addr[5]}] [get_ports {addr[4]}] [get_ports   \
{addr[3]}] [get_ports {addr[2]}] [get_ports {addr[1]}] [get_ports {addr[0]}]   \
[get_ports {data[7]}] [get_ports {data[6]}] [get_ports {data[5]}] [get_ports   \
{data[4]}] [get_ports {data[3]}] [get_ports {data[2]}] [get_ports {data[1]}]   \
[get_ports {data[0]}] [get_ports readmem] [get_ports writemem] [get_ports      \
readio] [get_ports writeio] [get_ports inta]]
group_path -name INPUTS  -through [list [get_ports {data[7]}] [get_ports {data[6]}] [get_ports         \
{data[5]}] [get_ports {data[4]}] [get_ports {data[3]}] [get_ports {data[2]}]   \
[get_ports {data[1]}] [get_ports {data[0]}] [get_ports intr] [get_ports waitr] \
[get_ports reset] [get_ports clock]]
group_path -name OUTPUTS  -to [list [get_ports {addr[15]}] [get_ports {addr[14]}] [get_ports            \
{addr[13]}] [get_ports {addr[12]}] [get_ports {addr[11]}] [get_ports           \
{addr[10]}] [get_ports {addr[9]}] [get_ports {addr[8]}] [get_ports {addr[7]}]  \
[get_ports {addr[6]}] [get_ports {addr[5]}] [get_ports {addr[4]}] [get_ports   \
{addr[3]}] [get_ports {addr[2]}] [get_ports {addr[1]}] [get_ports {addr[0]}]   \
[get_ports {data[7]}] [get_ports {data[6]}] [get_ports {data[5]}] [get_ports   \
{data[4]}] [get_ports {data[3]}] [get_ports {data[2]}] [get_ports {data[1]}]   \
[get_ports {data[0]}] [get_ports readmem] [get_ports writemem] [get_ports      \
readio] [get_ports writeio] [get_ports inta]]
set_input_delay -clock clock  -max 0.228  [get_ports {data[7]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[7]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[6]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[6]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[5]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[5]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[4]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[4]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[3]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[3]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[2]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[2]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[1]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[1]}]
set_input_delay -clock clock  -max 0.228  [get_ports {data[0]}]
set_input_delay -clock clock  -min 0.0608  [get_ports {data[0]}]
set_input_delay -clock clock  -max 0.228  [get_ports intr]
set_input_delay -clock clock  -min 0.0608  [get_ports intr]
set_input_delay -clock clock  -max 0.228  [get_ports waitr]
set_input_delay -clock clock  -min 0.0608  [get_ports waitr]
set_input_delay -clock clock  -max 0.228  [get_ports reset]
set_input_delay -clock clock  -min 0.0608  [get_ports reset]
set_output_delay -clock clock  -max 0.228  [get_ports {data[7]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[7]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[6]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[6]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[5]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[5]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[4]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[4]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[3]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[3]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[2]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[2]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[1]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[1]}]
set_output_delay -clock clock  -max 0.228  [get_ports {data[0]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {data[0]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[15]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[15]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[14]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[14]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[13]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[13]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[12]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[12]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[11]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[11]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[10]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[10]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[9]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[9]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[8]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[8]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[7]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[7]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[6]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[6]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[5]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[5]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[4]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[4]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[3]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[3]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[2]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[2]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[1]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[1]}]
set_output_delay -clock clock  -max 0.228  [get_ports {addr[0]}]
set_output_delay -clock clock  -min 0.0608  [get_ports {addr[0]}]
set_output_delay -clock clock  -max 0.228  [get_ports readmem]
set_output_delay -clock clock  -min 0.0608  [get_ports readmem]
set_output_delay -clock clock  -max 0.228  [get_ports writemem]
set_output_delay -clock clock  -min 0.0608  [get_ports writemem]
set_output_delay -clock clock  -max 0.228  [get_ports readio]
set_output_delay -clock clock  -min 0.0608  [get_ports readio]
set_output_delay -clock clock  -max 0.228  [get_ports writeio]
set_output_delay -clock clock  -min 0.0608  [get_ports writeio]
set_output_delay -clock clock  -max 0.228  [get_ports inta]
set_output_delay -clock clock  -min 0.0608  [get_ports inta]
