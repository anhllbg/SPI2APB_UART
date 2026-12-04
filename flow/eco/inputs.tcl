# Values are supplied by the LibreLane step, not by machine-specific paths.
foreach name {UART_ECO_INPUT_ODB UART_ECO_INPUT_SDC UART_ECO_LIBERTY UART_ECO_OUTPUT_DIR} {
    if {![info exists ::env($name)] || $::env($name) eq ""} {
        error "Missing required environment variable: $name"
    }
}
set eco_input_odb $::env(UART_ECO_INPUT_ODB)
set eco_input_sdc $::env(UART_ECO_INPUT_SDC)
set eco_liberty $::env(UART_ECO_LIBERTY)
set eco_output_dir $::env(UART_ECO_OUTPUT_DIR)
foreach path [list $eco_input_odb $eco_input_sdc $eco_liberty] {
    if {![file isfile $path]} { error "Input file not found: $path" }
}
file mkdir $eco_output_dir
