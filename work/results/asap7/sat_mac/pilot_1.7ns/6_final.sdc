###############################################################################
# Created by write_sdc
# Wed Dec  9 14:22:16 2026
###############################################################################
current_design sat_mac
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name core_clock -period 1700.0000 [get_ports {clk}]
set_propagated_clock [get_clocks {core_clock}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[0]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[10]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[11]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[1]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[2]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[3]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[4]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[5]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[6]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[7]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[8]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_i[9]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[0]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[10]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[11]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[1]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[2]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[3]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[4]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[5]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[6]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[7]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[8]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_i[9]}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {rst}]
set_input_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {valid_i}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[0]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[10]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[11]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[12]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[13]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[14]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[15]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[16]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[17]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[18]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[19]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[1]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[20]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[21]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[22]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[23]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[2]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[3]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[4]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[5]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[6]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[7]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[8]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {acc_o[9]}]
set_output_delay 340.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {valid_o}]
###############################################################################
# Environment
###############################################################################
###############################################################################
# Design Rules
###############################################################################
