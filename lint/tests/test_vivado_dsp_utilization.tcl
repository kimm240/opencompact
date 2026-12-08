source [file join [file dirname [info script]] .. vivado_dsp_utilization.tcl]
if {[utilization_dsp_count {| DSPs | 7 | 0 | 1728 |}] != 7} {error "wrong DSP count"}
if {[utilization_dsp_count {| DSPs | 1,234 | 0 | 2000 |}] != 1234} {error "wrong formatted count"}
if {![catch {utilization_dsp_count {| Other | 0 | 0 |}}]} {error "missing DSP row must fail"}
foreach file $argv {
 set fh [open $file r];set report [read $fh];close $fh
 if {[utilization_dsp_count $report] != 7} {error "incorrect count in $file"}
}
puts "DSP utilization parser tests passed"
