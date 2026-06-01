set layout [readnet spice $project.lvs.spice]
set schem  [readnet verilog ../src/tt_um_analog_factory_test.v]
readnet spice ../xschem/simulation/mirror_load.spice $schem
lvs "$layout $project" "$schem $project" $::env(PDK_ROOT)/$::env(PDK)/libs.tech/netgen/$::env(PDK)_setup.tcl lvs.report -blackbox

