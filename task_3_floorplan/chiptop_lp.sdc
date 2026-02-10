###################################################################

# Created by write_sdc on Mon Jan 19 11:57:55 2026

###################################################################
set sdc_version 2.1

set_units -time ns -resistance kOhm -capacitance pF -voltage V -current uA
set_operating_conditions -analysis_type on_chip_variation -max ss0p72v125c -max_library    \
saed14hvt_base_frame_timing\
                         -min ff0p88vm40c -min_library                         \
saed14lvt_base_frame_timing
set_wire_load_mode top
set_wire_load_model -name 16000 
set_max_fanout 200 [current_design]
set_max_capacitance 100 [current_design]
set_max_transition 0.3 [current_design]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[31]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[30]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[29]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[28]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[27]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[26]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[25]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[24]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[23]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[22]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[21]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[20]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[19]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[18]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[17]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[16]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[15]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[14]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[13]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[12]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[11]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[10]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[9]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[8]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[7]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[6]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[5]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[4]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[3]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[2]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[1]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports {MemReadBus[0]}]
set_driving_cell -lib_cell SAEDRVT14_BUF_4   \
-pin X [get_ports reset]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[63]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[62]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[61]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[60]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[59]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[58]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[57]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[56]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[55]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[54]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[53]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[52]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[51]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[50]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[49]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[48]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[47]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[46]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[45]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[44]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[43]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[42]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[41]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[40]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[39]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[38]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[37]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[36]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[35]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[34]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[33]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[32]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[31]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[30]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[29]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[28]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[27]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[26]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[25]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[24]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[23]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[22]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[21]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[20]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[19]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[18]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[17]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[16]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[15]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[14]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[13]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[12]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[11]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[10]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[9]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[8]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[7]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[6]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[5]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[4]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[3]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[2]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[1]}]
set_load -pin_load 0.01201 [get_ports {MemWriteBus[0]}]
set_load -pin_load 0.01201 [get_ports MemWriteValid]
set_load -pin_load 0.01201 [get_ports power_ack]
set_load -pin_load 0.01201 [get_ports MemOverflow]
create_clock [get_ports clock]  -period 5  -waveform {0 2.5}
set_clock_latency 0.5  [get_clocks clock]
set_clock_latency -source 0.5  [get_clocks clock]
set_clock_uncertainty 0.3  [get_clocks clock]
set_clock_transition -min -fall 0.3 [get_clocks clock]
set_clock_transition -min -rise 0.3 [get_clocks clock]
set_clock_transition -max -fall 0.3 [get_clocks clock]
set_clock_transition -max -rise 0.3 [get_clocks clock]
group_path -name CLOCK  -to [get_clocks clock]
group_path -name COMBO  -from [list [get_ports {MemReadBus[31]}] [get_ports {MemReadBus[30]}]         \
[get_ports {MemReadBus[29]}] [get_ports {MemReadBus[28]}] [get_ports           \
{MemReadBus[27]}] [get_ports {MemReadBus[26]}] [get_ports {MemReadBus[25]}]    \
[get_ports {MemReadBus[24]}] [get_ports {MemReadBus[23]}] [get_ports           \
{MemReadBus[22]}] [get_ports {MemReadBus[21]}] [get_ports {MemReadBus[20]}]    \
[get_ports {MemReadBus[19]}] [get_ports {MemReadBus[18]}] [get_ports           \
{MemReadBus[17]}] [get_ports {MemReadBus[16]}] [get_ports {MemReadBus[15]}]    \
[get_ports {MemReadBus[14]}] [get_ports {MemReadBus[13]}] [get_ports           \
{MemReadBus[12]}] [get_ports {MemReadBus[11]}] [get_ports {MemReadBus[10]}]    \
[get_ports {MemReadBus[9]}] [get_ports {MemReadBus[8]}] [get_ports             \
{MemReadBus[7]}] [get_ports {MemReadBus[6]}] [get_ports {MemReadBus[5]}]       \
[get_ports {MemReadBus[4]}] [get_ports {MemReadBus[3]}] [get_ports             \
{MemReadBus[2]}] [get_ports {MemReadBus[1]}] [get_ports {MemReadBus[0]}]       \
[get_ports clock] [get_ports reset]]  -to [list [get_ports {MemWriteBus[63]}] [get_ports {MemWriteBus[62]}]         \
[get_ports {MemWriteBus[61]}] [get_ports {MemWriteBus[60]}] [get_ports         \
{MemWriteBus[59]}] [get_ports {MemWriteBus[58]}] [get_ports {MemWriteBus[57]}] \
[get_ports {MemWriteBus[56]}] [get_ports {MemWriteBus[55]}] [get_ports         \
{MemWriteBus[54]}] [get_ports {MemWriteBus[53]}] [get_ports {MemWriteBus[52]}] \
[get_ports {MemWriteBus[51]}] [get_ports {MemWriteBus[50]}] [get_ports         \
{MemWriteBus[49]}] [get_ports {MemWriteBus[48]}] [get_ports {MemWriteBus[47]}] \
[get_ports {MemWriteBus[46]}] [get_ports {MemWriteBus[45]}] [get_ports         \
{MemWriteBus[44]}] [get_ports {MemWriteBus[43]}] [get_ports {MemWriteBus[42]}] \
[get_ports {MemWriteBus[41]}] [get_ports {MemWriteBus[40]}] [get_ports         \
{MemWriteBus[39]}] [get_ports {MemWriteBus[38]}] [get_ports {MemWriteBus[37]}] \
[get_ports {MemWriteBus[36]}] [get_ports {MemWriteBus[35]}] [get_ports         \
{MemWriteBus[34]}] [get_ports {MemWriteBus[33]}] [get_ports {MemWriteBus[32]}] \
[get_ports {MemWriteBus[31]}] [get_ports {MemWriteBus[30]}] [get_ports         \
{MemWriteBus[29]}] [get_ports {MemWriteBus[28]}] [get_ports {MemWriteBus[27]}] \
[get_ports {MemWriteBus[26]}] [get_ports {MemWriteBus[25]}] [get_ports         \
{MemWriteBus[24]}] [get_ports {MemWriteBus[23]}] [get_ports {MemWriteBus[22]}] \
[get_ports {MemWriteBus[21]}] [get_ports {MemWriteBus[20]}] [get_ports         \
{MemWriteBus[19]}] [get_ports {MemWriteBus[18]}] [get_ports {MemWriteBus[17]}] \
[get_ports {MemWriteBus[16]}] [get_ports {MemWriteBus[15]}] [get_ports         \
{MemWriteBus[14]}] [get_ports {MemWriteBus[13]}] [get_ports {MemWriteBus[12]}] \
[get_ports {MemWriteBus[11]}] [get_ports {MemWriteBus[10]}] [get_ports         \
{MemWriteBus[9]}] [get_ports {MemWriteBus[8]}] [get_ports {MemWriteBus[7]}]    \
[get_ports {MemWriteBus[6]}] [get_ports {MemWriteBus[5]}] [get_ports           \
{MemWriteBus[4]}] [get_ports {MemWriteBus[3]}] [get_ports {MemWriteBus[2]}]    \
[get_ports {MemWriteBus[1]}] [get_ports {MemWriteBus[0]}] [get_ports           \
MemWriteValid] [get_ports power_ack] [get_ports MemOverflow]]
group_path -name INPUTS  -through [list [get_ports {MemReadBus[31]}] [get_ports {MemReadBus[30]}]      \
[get_ports {MemReadBus[29]}] [get_ports {MemReadBus[28]}] [get_ports           \
{MemReadBus[27]}] [get_ports {MemReadBus[26]}] [get_ports {MemReadBus[25]}]    \
[get_ports {MemReadBus[24]}] [get_ports {MemReadBus[23]}] [get_ports           \
{MemReadBus[22]}] [get_ports {MemReadBus[21]}] [get_ports {MemReadBus[20]}]    \
[get_ports {MemReadBus[19]}] [get_ports {MemReadBus[18]}] [get_ports           \
{MemReadBus[17]}] [get_ports {MemReadBus[16]}] [get_ports {MemReadBus[15]}]    \
[get_ports {MemReadBus[14]}] [get_ports {MemReadBus[13]}] [get_ports           \
{MemReadBus[12]}] [get_ports {MemReadBus[11]}] [get_ports {MemReadBus[10]}]    \
[get_ports {MemReadBus[9]}] [get_ports {MemReadBus[8]}] [get_ports             \
{MemReadBus[7]}] [get_ports {MemReadBus[6]}] [get_ports {MemReadBus[5]}]       \
[get_ports {MemReadBus[4]}] [get_ports {MemReadBus[3]}] [get_ports             \
{MemReadBus[2]}] [get_ports {MemReadBus[1]}] [get_ports {MemReadBus[0]}]       \
[get_ports clock] [get_ports reset]]
group_path -name OUTPUTS  -to [list [get_ports {MemWriteBus[63]}] [get_ports {MemWriteBus[62]}]         \
[get_ports {MemWriteBus[61]}] [get_ports {MemWriteBus[60]}] [get_ports         \
{MemWriteBus[59]}] [get_ports {MemWriteBus[58]}] [get_ports {MemWriteBus[57]}] \
[get_ports {MemWriteBus[56]}] [get_ports {MemWriteBus[55]}] [get_ports         \
{MemWriteBus[54]}] [get_ports {MemWriteBus[53]}] [get_ports {MemWriteBus[52]}] \
[get_ports {MemWriteBus[51]}] [get_ports {MemWriteBus[50]}] [get_ports         \
{MemWriteBus[49]}] [get_ports {MemWriteBus[48]}] [get_ports {MemWriteBus[47]}] \
[get_ports {MemWriteBus[46]}] [get_ports {MemWriteBus[45]}] [get_ports         \
{MemWriteBus[44]}] [get_ports {MemWriteBus[43]}] [get_ports {MemWriteBus[42]}] \
[get_ports {MemWriteBus[41]}] [get_ports {MemWriteBus[40]}] [get_ports         \
{MemWriteBus[39]}] [get_ports {MemWriteBus[38]}] [get_ports {MemWriteBus[37]}] \
[get_ports {MemWriteBus[36]}] [get_ports {MemWriteBus[35]}] [get_ports         \
{MemWriteBus[34]}] [get_ports {MemWriteBus[33]}] [get_ports {MemWriteBus[32]}] \
[get_ports {MemWriteBus[31]}] [get_ports {MemWriteBus[30]}] [get_ports         \
{MemWriteBus[29]}] [get_ports {MemWriteBus[28]}] [get_ports {MemWriteBus[27]}] \
[get_ports {MemWriteBus[26]}] [get_ports {MemWriteBus[25]}] [get_ports         \
{MemWriteBus[24]}] [get_ports {MemWriteBus[23]}] [get_ports {MemWriteBus[22]}] \
[get_ports {MemWriteBus[21]}] [get_ports {MemWriteBus[20]}] [get_ports         \
{MemWriteBus[19]}] [get_ports {MemWriteBus[18]}] [get_ports {MemWriteBus[17]}] \
[get_ports {MemWriteBus[16]}] [get_ports {MemWriteBus[15]}] [get_ports         \
{MemWriteBus[14]}] [get_ports {MemWriteBus[13]}] [get_ports {MemWriteBus[12]}] \
[get_ports {MemWriteBus[11]}] [get_ports {MemWriteBus[10]}] [get_ports         \
{MemWriteBus[9]}] [get_ports {MemWriteBus[8]}] [get_ports {MemWriteBus[7]}]    \
[get_ports {MemWriteBus[6]}] [get_ports {MemWriteBus[5]}] [get_ports           \
{MemWriteBus[4]}] [get_ports {MemWriteBus[3]}] [get_ports {MemWriteBus[2]}]    \
[get_ports {MemWriteBus[1]}] [get_ports {MemWriteBus[0]}] [get_ports           \
MemWriteValid] [get_ports power_ack] [get_ports MemOverflow]]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[31]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[31]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[30]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[30]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[29]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[29]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[28]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[28]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[27]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[27]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[26]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[26]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[25]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[25]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[24]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[24]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[23]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[23]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[22]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[22]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[21]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[21]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[20]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[20]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[19]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[19]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[18]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[18]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[17]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[17]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[16]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[16]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[15]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[15]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[14]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[14]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[13]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[13]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[12]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[12]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[11]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[11]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[10]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[10]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[9]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[9]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[8]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[8]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[7]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[7]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[6]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[6]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[5]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[5]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[4]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[4]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[3]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[3]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[2]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[2]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[1]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[1]}]
set_input_delay -clock clock  -max 1  [get_ports {MemReadBus[0]}]
set_input_delay -clock clock  -min 0.5  [get_ports {MemReadBus[0]}]
set_input_delay -clock clock  -max 1  [get_ports reset]
set_input_delay -clock clock  -min 0.5  [get_ports reset]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[63]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[63]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[62]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[62]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[61]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[61]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[60]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[60]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[59]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[59]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[58]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[58]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[57]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[57]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[56]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[56]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[55]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[55]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[54]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[54]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[53]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[53]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[52]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[52]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[51]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[51]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[50]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[50]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[49]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[49]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[48]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[48]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[47]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[47]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[46]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[46]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[45]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[45]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[44]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[44]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[43]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[43]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[42]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[42]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[41]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[41]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[40]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[40]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[39]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[39]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[38]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[38]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[37]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[37]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[36]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[36]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[35]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[35]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[34]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[34]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[33]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[33]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[32]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[32]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[31]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[31]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[30]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[30]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[29]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[29]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[28]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[28]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[27]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[27]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[26]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[26]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[25]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[25]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[24]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[24]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[23]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[23]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[22]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[22]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[21]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[21]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[20]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[20]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[19]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[19]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[18]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[18]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[17]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[17]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[16]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[16]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[15]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[15]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[14]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[14]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[13]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[13]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[12]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[12]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[11]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[11]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[10]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[10]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[9]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[9]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[8]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[8]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[7]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[7]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[6]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[6]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[5]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[5]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[4]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[4]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[3]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[3]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[2]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[2]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[1]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[1]}]
set_output_delay -clock clock  -max 1  [get_ports {MemWriteBus[0]}]
set_output_delay -clock clock  -min 0.5  [get_ports {MemWriteBus[0]}]
set_output_delay -clock clock  -max 1  [get_ports MemWriteValid]
set_output_delay -clock clock  -min 0.5  [get_ports MemWriteValid]
set_output_delay -clock clock  -max 1  [get_ports power_ack]
set_output_delay -clock clock  -min 0.5  [get_ports power_ack]
set_output_delay -clock clock  -max 1  [get_ports MemOverflow]
set_output_delay -clock clock  -min 0.5  [get_ports MemOverflow]
