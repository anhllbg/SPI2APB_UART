if {[catch {
    source [file join [file dirname [info script]] inputs.tcl]

    read_liberty $eco_liberty
    read_db $eco_input_odb
    read_sdc $eco_input_sdc

    if {[llength [info commands replace_cell]] == 0} {
        error "replace_cell command is unavailable"
    }

    set old_cell sky130_fd_sc_hd__buf_1
    set new_cell sky130_fd_sc_hd__buf_2

    set targets {
        fanout8 fanout11 fanout12 fanout13 fanout14
        fanout17 fanout18 fanout22 fanout26 fanout29
        fanout30 fanout31 fanout65 fanout67 fanout68
    }

    set block [ord::get_db_block]

    foreach name $targets {
        set inst [$block findInst $name]

        if {$inst == "NULL"} {
            error "Instance not found: $name"
        }

        set master_name [[$inst getMaster] getName]

        if {$master_name ne $old_cell} {
            error "Unexpected cell at $name: $master_name"
        }

        puts "BEFORE $name $master_name"
    }

    foreach name $targets {
        replace_cell $name $new_cell

        set inst [$block findInst $name]
        set master_name [[$inst getMaster] getName]

        if {$master_name ne $new_cell} {
            error "Database replacement failed at $name"
        }

        puts "AFTER $name $master_name"
    }

    detailed_placement

    check_placement -verbose -report_file_name \
        [file join $eco_output_dir placement_check.json]

    puts "PLACEMENT_CHECK_PASSED"
    write_db [file join $eco_output_dir eco_buf2.odb]
    write_def [file join $eco_output_dir eco_buf2.def]
    write_verilog [file join $eco_output_dir eco_buf2.nl.v]
    write_verilog -include_pwr_gnd \
        [file join $eco_output_dir eco_buf2.pnl.v]
    write_sdc [file join $eco_output_dir eco_buf2.sdc]

    puts "ECO_DONE resized=15 placement_legal=1"
} message]} {
    puts stderr "ECO_FAILED $message"
    exit 1
}

exit 0
