set_placement_area -coordinate {0 0 1000 1000}

#create_placement_blockage name Blockagel coordinate (9 80 26 100)

set CLK PORTS [get_ports clock]
set_port_side {L} clock

create_placement_blockage -name Blockagel -coordinate {56 10 71 181}
create_placement_blockage -name Blockage2 -coordinate {112 10 127 181}
create_placement_blockage -name Blockage3 -coordinate {168 10 183 181}
set IN_PORTS [get_ports -filter "direction==in"]
set OUT_PORTS [get_ports -filter "direction==out"]
set_port_side -side {L} [get_ports -filter "direction==in"]
set_port_side -side {R} $OUT_PORTS

set_cell_location {MemXHier/MemXa} -coordinate { 10 10} -orientation {N} -fixed 
set_cell_location -coordinate {61 10} -orientation {N} -fixed {MemXHier/MemXb}
set_cell_location -coordinate {112 10} -orientation {N} -fixed {MemYHier/MemXa}
set_cell_location -coordinate {163 10} -orientation {N} -fixed {MemYHier/MemXb}

#create_placement_blockage -name Blockagel-coordinate {}
