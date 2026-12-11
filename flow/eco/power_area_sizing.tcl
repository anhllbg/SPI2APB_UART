# Equivalent clock cells only; all port-to-net connections are preserved.
if {[catch {
    source [file join [file dirname [info script]] inputs.tcl]
    source [file join [file dirname [info script]] power_area_profile.tcl]
    read_liberty $eco_liberty
    read_db $eco_input_odb
    read_sdc $eco_input_sdc
    set block [ord::get_db_block]

    proc ppa_connections {inst} {
        set result {}
        foreach pin [$inst getITerms] {
            set net [$pin getNet]
            set net_name UNCONNECTED
            if {$net ne "NULL"} {set net_name [$net getName]}
            lappend result [list [[$pin getMTerm] getName] $net_name]
        }
        return [lsort $result]
    }

    if {[llength $ppa_replacements] != 51} {error "Incomplete PPA clock profile"}
    foreach item $ppa_replacements {
        lassign $item name old_master new_master
        set inst [$block findInst $name]
        if {$inst eq "NULL" || [[$inst getMaster] getName] ne $old_master} {
            error "Unexpected B1 clock cell: $name"
        }
    }
    foreach item $ppa_replacements {
        lassign $item name old_master new_master
        set inst [$block findInst $name]
        set before [ppa_connections $inst]
        replace_cell $name $new_master
        if {[[$inst getMaster] getName] ne $new_master || $before ne [ppa_connections $inst]} {
            error "PPA replacement/connectivity failed: $name"
        }
        puts "PPA_SIZED $name $old_master $new_master"
    }

    # All replacements shrink cells in place. Check legality without moving
    # unrelated data cells or disturbing the verified hold-repair placement.
    check_placement -verbose -report_file_name [file join $eco_output_dir placement_check.json]
    write_db [file join $eco_output_dir ppa_clock.odb]
    write_def [file join $eco_output_dir ppa_clock.def]
    write_verilog [file join $eco_output_dir ppa_clock.nl.v]
    write_verilog -include_pwr_gnd [file join $eco_output_dir ppa_clock.pnl.v]
    write_sdc [file join $eco_output_dir ppa_clock.sdc]
    puts "PPA_SIZING_DONE resized=51 placement_legal=1 connectivity_preserved=1"
} message]} {
    puts stderr "PPA_SIZING_FAILED $message"
    exit 1
}
exit 0
