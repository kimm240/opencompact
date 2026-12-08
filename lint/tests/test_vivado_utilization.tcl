source [file join [file dirname [info script]] .. vivado_utilization.tcl]
proc check {actual expected} {
    if {$actual ne $expected} {error "got '$actual', expected '$expected'"}
}
check [utilization_logic_counts {| Slice LUTs* | 14,327 | 0 | 53200 |
| Slice Registers | 4,233 | 0 | 106400 |}] {14327 4233}
check [utilization_logic_counts {| CLB LUTs | 201 | 0 | 1000 |
| CLB Registers | 333 | 0 | 2000 |}] {201 333}
if {![catch {utilization_logic_counts {| unrelated | 0 | 0 |}}]} {error "missing rows must fail"}
if {[llength $argv] > 0} {
    set fh [open [lindex $argv 0] r];set report [read $fh];close $fh
    check [utilization_logic_counts $report] {14327 4233}
}
puts "utilization parser tests passed"
