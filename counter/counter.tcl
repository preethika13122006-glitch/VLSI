read_lib /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl counter.v
elaborate
read_sdc input_constraints.sdc
syn_generic
syn_map
syn_opt
write_netlist > counter_netlist.v
write_sdc > output_constraints.sdc
report area > syn_area.rpt
report timing > syn_timing.rpt
report power > syn_power.rpt
