# Parse occupied DSP sites, not hierarchical DSP primitive sub-cells.
proc utilization_dsp_count {report} {
    foreach line [split $report "\n"] {
        set fields [split $line "|"]
        if {[llength $fields] < 4} { continue }
        if {[string trim [lindex $fields 1] " *\t"] ne "DSPs"} { continue }
        set value [string map {"," ""} [string trim [lindex $fields 2]]]
        if {![string is integer -strict $value]} {error "Invalid DSP utilization value: $value"}
        return $value
    }
    error "DSP utilization row not found"
}
