#-----------------------------------------------------------
#                  Constraints                             -
#-----------------------------------------------------------

# --- Define and constrain system clock 3.332
# create_clock -period 3.332 -name clk300 [get_ports clk300p]
# set_propagated_clock [get_clocks clk300]

# --- False paths
set_false_path -to [get_ports led*]
set_false_path -from [get_ports reset]
set_false_path -from [get_ports button*]
set_false_path -from [get_ports switch*]

# --- Clock Domain Crossing (in case of the DDR4 MIG)
# set_false_path -from [get_clocks mmcm_clkout0] -to [get_clocks -include_generated_clocks mmcm_clkout1]
# set_false_path -from [get_clocks mmcm_clkout1] -to [get_clocks -include_generated_clocks mmcm_clkout0]


#-----------------------------------------------------------
#                  Pin and IO Property                     -
#-----------------------------------------------------------

# --- Clocks -----------------------------------------------
create_clock -period 8.000 -name clk300 [get_ports clk300p]
set_property IOSTANDARD LVDS [get_ports clk300n]
set_property PACKAGE_PIN F23 [get_ports clk300p]
set_property PACKAGE_PIN E23 [get_ports clk300n]
set_property IOSTANDARD LVDS [get_ports clk300p]


# --- Reset ------------------------------------------------
set_property PACKAGE_PIN M11 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

# --- Switches ---------------------------------------------
set_property PACKAGE_PIN E4 [get_ports {switch[0]}]
set_property PACKAGE_PIN D4 [get_ports {switch[1]}]
set_property PACKAGE_PIN F5 [get_ports {switch[2]}]
set_property PACKAGE_PIN F4 [get_ports {switch[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports switch*]



# --- LEDs -------------------------------------------------
set_property PACKAGE_PIN D5 [get_ports {led[0]}]
set_property PACKAGE_PIN D6 [get_ports {led[1]}]
set_property PACKAGE_PIN A5 [get_ports {led[2]}]
set_property PACKAGE_PIN B5 [get_ports {led[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports led*]


# --- Push Buttons -----------------------------------------
set_property PACKAGE_PIN B4 [get_ports {button[0]}]
set_property PACKAGE_PIN C4 [get_ports {button[1]}]
set_property PACKAGE_PIN B3 [get_ports {button[2]}]
set_property PACKAGE_PIN C3 [get_ports {button[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports button*]

# --- GPIO PMOD0 -------------------------------------------
set_property PACKAGE_PIN G8 [get_ports {gpio[0]}]
set_property PACKAGE_PIN H8 [get_ports {gpio[1]}]
set_property PACKAGE_PIN G7 [get_ports {gpio[2]}]
set_property PACKAGE_PIN H7 [get_ports {gpio[3]}]
set_property PACKAGE_PIN G6 [get_ports {gpio[4]}]
set_property PACKAGE_PIN H6 [get_ports {gpio[5]}]
set_property PACKAGE_PIN J6 [get_ports {gpio[6]}]
set_property PACKAGE_PIN J7 [get_ports {gpio[7]}]



# --- GPIO PMOD1 -------------------------------------------
set_property PACKAGE_PIN J9 [get_ports {gpio[8]}]
set_property PACKAGE_PIN K9 [get_ports {gpio[9]}]
set_property PACKAGE_PIN K8 [get_ports {gpio[10]}]
set_property PACKAGE_PIN L8 [get_ports {gpio[11]}]
set_property PACKAGE_PIN L10 [get_ports {gpio[12]}]
set_property PACKAGE_PIN M10 [get_ports {gpio[13]}]
set_property PACKAGE_PIN M8 [get_ports {gpio[14]}]
set_property PACKAGE_PIN M9 [get_ports {gpio[15]}]

set_property IOSTANDARD LVCMOS33 [get_ports gpio*]



# --- USB UART ---------------------------------------------
set_property PACKAGE_PIN A19 [get_ports dsuctsn]
set_property PACKAGE_PIN C18 [get_ports dsurtsn]
set_property PACKAGE_PIN C19 [get_ports dsurx]
set_property PACKAGE_PIN A20 [get_ports dsutx]

set_property IOSTANDARD LVCMOS18 [get_ports dsu*]



# --- Debug Hub ---------------------------------------------
# set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
# set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
# set_property C_USER_SCAN_CHAIN 3 [get_debug_cores dbg_hub]
# connect_debug_port dbg_hub/clk [get_nets clk300]




# Without MIG
#set_max_delay -from [get_clocks clk_nobuf] -to   [get_clocks clk125*] 12.000
#set_max_delay -to   [get_clocks clk_nobuf] -from [get_clocks clk125*] 12.000

# With MIG
#set_max_delay -from [get_clocks mmcm_clkout*] -to   [get_clocks clk125*] 12.000
#set_max_delay -to   [get_clocks mmcm_clkout*] -from [get_clocks clk125*] 12.000


# --- DDR4 (MIG) --------------------------------------------



# --- Misc --------------------------------------------------

#set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
#set_property BITSTREAM.CONFIG.CONFIGRATE 40 [current_design]
#set_property CONFIG_VOLTAGE 1.8 [current_design]
#set_property CFGBVS GND [current_design]

#set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]
#set_property CONFIG_MODE SPIx4 [current_design]

# Add at bottom of xilinx-zcu104.xdc
set_property SEVERITY {Warning} [get_drc_checks NSTD-1] 
set_property SEVERITY {Warning} [get_drc_checks UCIO-1]
 set_property SEVERITY {Warning} [get_drc_checks BIVC-1]
 set_property SEVERITY {Warning} [get_drc_checks BIVB-1
