# Experimental DSP utilization summary fix

On Vivado 2024.2 / ZCU104 UltraScale+ the OOC summary's hierarchical `DSP*` primitive-cell count was 63 while `report_utilization` showed 7 occupied DSP sites; hierarchical DSP sub-primitives are not independent DSP sites. This branch reads the `DSPs` row from the utilization report already generated during OOC implementation and errors on missing or invalid values. It is independent of the separate LUT/FF reporting fix, so that original issue remains on this branch.

`tclsh lint/tests/test_vivado_dsp_utilization.tcl` passed synthetic cases and both real Vivado 2024.2 reports (Zynq-7020 and ZCU104), each of which reports 7 DSP sites. Full OOC synthesis has not been rerun with this branch and other devices/locales remain untested. AI-assisted experimental change; no upstream PR submitted.
