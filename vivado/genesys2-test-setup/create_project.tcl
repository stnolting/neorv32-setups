set board "genesys2"

# Run from the folder of this script
cd [file dirname [file normalize [info script]]]

# Create and clear output directory
set outputdir work
file mkdir $outputdir

set files [glob -nocomplain "$outputdir/*"]
if {[llength $files] != 0} {
    puts "deleting contents of $outputdir"
    file delete -force {*}[glob -directory $outputdir *]; # clear folder contents
} else {
    puts "$outputdir is empty"
}

# Create project
create_project -part "xc7k325tffg900-2" ${board}-test-setup $outputdir

set_property target_language VHDL [current_project]

# Core: NEORV32
add_files [glob ./../../neorv32/rtl/core/*.vhd]
set_property library neorv32 [get_files [glob ./../../neorv32/rtl/core/*.vhd]]

# Design: default bootloader test setup and board top
add_files ./../../neorv32/rtl/test_setups/neorv32_test_setup_bootloader.vhd
add_files ./genesys2_test_setup_top.vhd
set_property top genesys2_test_setup_top [current_fileset]

# Constraints
add_files -fileset constrs_1 [glob ./*.xdc]

# Run synthesis, implementation and bitstream generation
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
