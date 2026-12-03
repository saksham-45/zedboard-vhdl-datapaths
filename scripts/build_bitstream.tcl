# CDA 4253 A3 — batch bitstream for one combinational top on Zedboard.
# Usage (inside the Vivado Docker, cwd = this A3 tree):
#   vivado -mode batch -source scripts/build_bitstream.tcl \
#          -tclargs <proj_name> <top_entity> <arch_or_-> <xdc> <vhd1> [vhd2 ...]
#
# Example:
#   vivado -mode batch -source scripts/build_bitstream.tcl -tclargs \
#       fa4b_structural fa4b structural problem2/fa4b_structural.xdc \
#       problem2/fa1b.vhd problem2/fa4b.vhd

if {$argc < 5} {
   puts "ERROR: usage: build_bitstream.tcl proj top arch xdc vhd [vhd...]"
   exit 1
}

set proj_name [lindex $argv 0]
set top_ent   [lindex $argv 1]
set top_arch  [lindex $argv 2]
set xdc_file  [lindex $argv 3]
set vhd_files [lrange $argv 4 end]

set proj_dir  [file normalize [file join [pwd] build $proj_name]]
file mkdir [file join [pwd] build]

# Part-only (no board_part): board_part trips WebTalk/libudev realloc abort
# in some headless Rosetta containers. xc7z020clg484-1 is the Zedboard FPGA.
create_project $proj_name $proj_dir -part xc7z020clg484-1 -force
set_property target_language VHDL [current_project]
catch {config_webtalk -user off}

foreach f $vhd_files {
   add_files -fileset sources_1 [file normalize [file join [pwd] $f]]
   set_property file_type {VHDL} [get_files [file tail $f]]
}

add_files -fileset constrs_1 [file normalize [file join [pwd] $xdc_file]]
set_property used_in_synthesis true  [get_files [file tail $xdc_file]]
set_property used_in_implementation true [get_files [file tail $xdc_file]]

set_property top $top_ent [current_fileset]
if {$top_arch ne "-" && $top_arch ne ""} {
   set_property top_arch $top_arch [current_fileset]
}
update_compile_order -fileset sources_1

# In-process flow (no launch_runs/vrs). Nested Vivado jobs hung for an hour
# on this 1-core Rosetta container after the first bitstream.
set_param general.maxThreads 1
if {$top_arch ne "-" && $top_arch ne ""} {
   synth_design -top $top_ent -part xc7z020clg484-1 -flatten_hierarchy none
} else {
   synth_design -top $top_ent -part xc7z020clg484-1
}
opt_design
place_design
route_design
set bit_out [file join [pwd] ${proj_name}.bit]
write_bitstream -force $bit_out
if {![file exists $bit_out]} {
   puts "ERROR: no .bit produced for $proj_name"
   exit 1
}
puts "BITSTREAM: $bit_out"
puts "COPIED TO: $bit_out"
exit 0
