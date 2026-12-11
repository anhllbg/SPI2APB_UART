if {[catch {
    source [file join [file dirname [info script]] inputs.tcl]
    set output_dir $eco_output_dir
    read_liberty $eco_liberty
    read_db $eco_input_odb
    read_sdc $eco_input_sdc

    set block [ord::get_db_block]

    set buffer_names {
        fanout8 fanout11 fanout12 fanout13 fanout14
        fanout17 fanout18 fanout22 fanout26 fanout29
        fanout30 fanout31 fanout65 fanout67 fanout68
    }

    foreach name $buffer_names {
        set inst [$block findInst $name]

        if {$inst == "NULL"} {
            error "Buffer not found: $name"
        }

        set master_name [[$inst getMaster] getName]

        if {$master_name ne "sky130_fd_sc_hd__buf_2"} {
            error "Expected buf_2 at $name, found $master_name"
        }
    }

    puts "BUF2_CHECK_PASSED count=15"

    set replacements {
        {_0877_ sky130_fd_sc_hd__a311oi_2 sky130_fd_sc_hd__a311oi_4}
        {_0706_ sky130_fd_sc_hd__nor2_2 sky130_fd_sc_hd__nor2_4}
    }

    foreach replacement $replacements {
        lassign $replacement name old_cell new_cell
        set inst [$block findInst $name]

        if {$inst == "NULL"} {
            error "Logic instance not found: $name"
        }

        set master_name [[$inst getMaster] getName]

        if {$master_name ne $old_cell} {
            error "Unexpected cell at $name: $master_name"
        }

        puts "BEFORE $name $master_name"
    }

    foreach replacement $replacements {
        lassign $replacement name old_cell new_cell

        replace_cell $name $new_cell

        set inst [$block findInst $name]
        set master_name [[$inst getMaster] getName]

        if {$master_name ne $new_cell} {
            error "Replacement failed at $name"
        }

        puts "AFTER $name $master_name"
    }

    detailed_placement

    check_placement -verbose -report_file_name \
        [file join $output_dir placement_check.json]

    puts "PLACEMENT_CHECK_PASSED"

    write_db [file join $output_dir eco_logic.odb]
    write_def [file join $output_dir eco_logic.def]
    write_verilog [file join $output_dir eco_logic.nl.v]
    write_verilog -include_pwr_gnd \
        [file join $output_dir eco_logic.pnl.v]
    write_sdc [file join $output_dir eco_logic.sdc]

    puts "ECO_LOGIC_DONE resized=2 placement_legal=1"
} message]} {
    puts stderr "ECO_LOGIC_FAILED $message"
    exit 1
}

exit 0
