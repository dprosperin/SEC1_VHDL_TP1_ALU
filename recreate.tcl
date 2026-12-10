# recreate.tcl - Recrée le projet Vivado tp1_ALU dans ./vivado/
#
# Usage :
#   Vivado > Tools > Run Tcl Script... > recreate.tcl
#   ou en ligne de commande : vivado -mode batch -source recreate.tcl
#
# Attention : -force écrase le dossier vivado/ s'il existe déjà.

set origin_dir [file dirname [file normalize [info script]]]
set proj_name  tp1_ALU
set proj_dir   $origin_dir/vivado

create_project $proj_name $proj_dir -part xc7a35tcpg236-1 -force
set_property target_language    VHDL [current_project]
set_property simulator_language VHDL [current_project]

# Sources de conception
add_files -norecurse [glob $origin_dir/src/*.vhd]
set_property top aluRiana [get_filesets sources_1]

# Contraintes (Basys3)
add_files -fileset constrs_1 -norecurse $origin_dir/constr/Basys3_Master.xdc

# Testbenches
add_files -fileset sim_1 -norecurse [glob $origin_dir/sim/*.vhd]
set_property top afficheur4bits_tb [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
