proc expect_cell {block name expected_master} {
    set inst [$block findInst $name]

    if {$inst == "NULL"} {
        error "Instance not found: $name"
    }

    set actual_master [[$inst getMaster] getName]

    if {$actual_master ne $expected_master} {
        error "Unexpected master at $name: $actual_master"
    }

    return $inst
}

proc check_pin_net {inst pin_name expected_net} {
    set term [$inst findITerm $pin_name]

    if {$term == "NULL"} {
        error "Pin not found: [$inst getName]/$pin_name"
    }

    set net [$term getNet]

    if {$net == "NULL"} {
        error "Disconnected pin: [$inst getName]/$pin_name"
    }

    if {[$net getName] ne $expected_net} {
        error "Wrong net at [$inst getName]/$pin_name: [$net getName]"
    }
}

if {[catch {
    source [file join [file dirname [info script]] inputs.tcl]
    set output_dir $eco_output_dir
    read_liberty $eco_liberty
    read_db $eco_input_odb
    read_sdc $eco_input_sdc

    set block [ord::get_db_block]
    set dbu_per_um [$block getDbUnitsPerMicron]
    set buffer_master sky130_fd_sc_hd__clkbuf_8
    set root_net_name clknet_0_clk

    set root [expect_cell $block clkbuf_0_clk \
        sky130_fd_sc_hd__clkbuf_16]

    check_pin_net $root A clk
    check_pin_net $root X $root_net_name

    expect_cell $block _0877_ sky130_fd_sc_hd__a311oi_4
    expect_cell $block _0706_ sky130_fd_sc_hd__nor2_4

    set root_net [$block findNet $root_net_name]

    if {[llength [$root_net getITerms]] != 17} {
        error "Expected root output plus 16 load pins"
    }

    if {[llength [$root_net getBTerms]] != 0} {
        error "Unexpected top-level port on root clock net"
    }

    foreach supply {VPWR VGND} {
        if {[$block findNet $supply] == "NULL"} {
            error "Supply net not found: $supply"
        }
    }

    set branches {
        {left 49.6225 51.7700 {0 1 2 3 4 5 6 7}}
        {right 119.6575 64.6000 {8 9 10 11 12 13 14 15}}
    }

    foreach branch $branches {
        lassign $branch side center_x center_y indices

        set new_name "eco_clk_$side"
        set new_net_name "eco_clk_${side}_net"

        if {[$block findInst $new_name] != "NULL"} {
            error "Instance already exists: $new_name"
        }

        if {[$block findNet $new_net_name] != "NULL"} {
            error "Net already exists: $new_net_name"
        }

        foreach index $indices {
            set child_name "clkbuf_4_${index}_0_clk"
            set child [expect_cell $block $child_name $buffer_master]
            check_pin_net $child A $root_net_name
        }
    }

    puts "CLOCK_PREFLIGHT_PASSED"

    foreach branch $branches {
        lassign $branch side center_x center_y indices

        set new_name "eco_clk_$side"
        set new_net_name "eco_clk_${side}_net"

        make_instance $new_name $buffer_master
        set created_net [odb::dbNet_create $block $new_net_name]
        set new_inst [expect_cell $block $new_name $buffer_master]
        set new_net [$block findNet $new_net_name]

        if {$new_net == "NULL"} {
            error "Failed to create net: $new_net_name"
        }

        $new_net setSigType CLOCK

        connect_pin $root_net_name "$new_name/A"
        connect_pin $new_net_name "$new_name/X"

        foreach index $indices {
            set child_name "clkbuf_4_${index}_0_clk"

            disconnect_pin $root_net_name "$child_name/A"
            connect_pin $new_net_name "$child_name/A"
        }

        set master [$new_inst getMaster]

        set x_dbu [expr {
            int(round($center_x * $dbu_per_um
                - [$master getWidth] / 2.0))
        }]

        set y_dbu [expr {
            int(round($center_y * $dbu_per_um
                - [$master getHeight] / 2.0))
        }]

        $new_inst setOrient R0
        $new_inst setLocation $x_dbu $y_dbu
        $new_inst setPlacementStatus PLACED

        puts "CREATED $new_name master=$buffer_master"
    }

    add_global_connection -net VPWR \
        -inst_pattern {^eco_clk_(left|right)$} \
        -pin_pattern {^(VPWR|VPB)$} -power

    add_global_connection -net VGND \
        -inst_pattern {^eco_clk_(left|right)$} \
        -pin_pattern {^(VGND|VNB)$} -ground

    global_connect

    detailed_placement

    check_placement -verbose -report_file_name \
        [file join $output_dir placement_check.json]

    puts "PLACEMENT_CHECK_PASSED"

    set root_load_count [expr {
        [llength [$root_net getITerms]] - 1
    }]

    if {$root_load_count != 2} {
        error "Root load count is $root_load_count, expected 2"
    }

    puts "ROOT_LOAD_COUNT=$root_load_count"

    foreach branch $branches {
        lassign $branch side center_x center_y indices

        set new_name "eco_clk_$side"
        set new_net_name "eco_clk_${side}_net"
        set new_inst [$block findInst $new_name]
        set new_net [$block findNet $new_net_name]

        check_pin_net $new_inst A $root_net_name
        check_pin_net $new_inst X $new_net_name
        check_pin_net $new_inst VPWR VPWR
        check_pin_net $new_inst VGND VGND

        foreach index $indices {
            set child_name "clkbuf_4_${index}_0_clk"
            set child [$block findInst $child_name]
            check_pin_net $child A $new_net_name
        }

        set load_count [expr {
            [llength [$new_net getITerms]] - 1
        }]

        if {$load_count != 8} {
            error "$side branch has $load_count loads, expected 8"
        }

        puts "BRANCH_LOAD_COUNT $side=$load_count"
    }

    write_db [file join $output_dir clock_eco.odb]
    write_def [file join $output_dir clock_eco.def]
    write_verilog [file join $output_dir clock_eco.nl.v]
    write_verilog -include_pwr_gnd \
        [file join $output_dir clock_eco.pnl.v]
    write_sdc [file join $output_dir clock_eco.sdc]

    puts "CLOCK_ECO_DONE"
} message]} {
    puts stderr "CLOCK_ECO_FAILED $message"
    exit 1
}

exit 0
