# build_top.tcl - synthesize and implement nn_inference_top out of context for the XC7Z020, 100 MHz target.
# Run from the REPOSITORY ROOT in the "Vivado 2025.2 Tcl Shell" (Windows):
#     source scripts/vivado/build_top.tcl
# Results: build/vivado_top/ (git-ignored).  NOT yet run by its author: send the first error line if one appears.
#
# IMPORTANT: nn_inference_top still contains its own image ROM, loaded with $readmemh from the default
# IMAGE_FILE (image 1) and the weight files.  The result therefore describes "one hard-wired image", which
# is fine for LUT/FF/DSP/BRAM/timing of the datapath, but it is NOT a deployable design yet (see README).
set part   xc7z020clg484-1
set top    nn_inference_top
set outdir build/vivado_top

if {![file exists rtl/top/nn_inference_top.v]} { error "run from the repository root (rtl/top/nn_inference_top.v not found in [pwd])" }
foreach f {data/test_vectors/q15_baseline/image_0001_q15.hex data/test_vectors/q15_baseline/hidden_w0_q15.hex
           data/test_vectors/q15_baseline/hidden_w1_q15.hex  data/test_vectors/q15_baseline/output_w0_q15.hex
           data/test_vectors/q15_baseline/output_w1_q15.hex} {
    if {![file exists $f]} { error "missing memory file $f" }
}
file mkdir $outdir
puts "Vivado [version -short], part $part, top $top"

read_verilog [list rtl/mac/multiplier_q15.v rtl/mac/mac_q15.v rtl/pe/pe_output_stationary.v rtl/pe/two_pe_array.v \
                   rtl/memory/rom_q15_sync.v rtl/control/hidden_layer_controller.v rtl/hidden/hidden_layer_rom_top.v \
                   rtl/activation/q30_to_q412.v rtl/activation/sigmoid_lut32.v rtl/output/output_layer_q15.v \
                   rtl/top/nn_inference_top.v]
read_xdc scripts/vivado/ooc_100mhz.xdc

synth_design -top $top -part $part -mode out_of_context
write_checkpoint -force $outdir/post_synth.dcp
report_utilization    -file $outdir/utilization_synth.rpt
report_timing_summary -delay_type max -max_paths 5 -file $outdir/timing_synth.rpt

opt_design
place_design
route_design
write_checkpoint -force $outdir/post_route.dcp
report_utilization       -file $outdir/utilization_impl.rpt
report_timing_summary    -delay_type min_max -max_paths 10 -file $outdir/timing_impl.rpt

set wns [get_property SLACK [get_timing_paths -setup -max_paths 1]]
set whs [get_property SLACK [get_timing_paths -hold  -max_paths 1]]
puts "=============================================================="
puts "SUMMARY ($top, $part, 10.000 ns clock)"
puts "  worst setup slack (WNS): $wns ns   [expr {$wns >= 0 ? {met} : {NOT MET}}]"
puts "  worst hold  slack (WHS): $whs ns   [expr {$whs >= 0 ? {met} : {NOT MET}}]"
puts "  reports: $outdir/*.rpt   (also search vivado.log for: readmem, latch, unconnected)"
puts "=============================================================="
