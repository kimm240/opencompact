# Extract the occupied LUT and register counts from Vivado's utilization report.
# Vivado names these resources "Slice" on 7-series and "CLB" on newer devices.
proc utilization_value {report names} {
    foreach line [split $report "\n"] {
        set cells [split $line "|"]
        if {[llength $cells] < 4} { continue }
        set label [string trim [lindex $cells 1] " *\t"]
        if {$label ni $names} { continue }
        set value [string map {"," ""} [string trim [lindex $cells 2]]]
        if {![string is integer -strict $value]} { error "Invalid utilization value for $label: $value" }
        return $value
    }
    error "Utilization row not found: $names"
}
proc utilization_logic_counts {report} {
    set luts [utilization_value $report {"Slice LUTs" "CLB LUTs"}]
    set ffs [utilization_value $report {"Slice Registers" "CLB Registers"}]
    return [list $luts $ffs]
}
