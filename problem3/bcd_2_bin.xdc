# Zedboard pins for bcd_2_bin
# SW0-SW3 = bcd0, SW4-SW7 = bcd1
# LD0-LD7 = bin_out

set_property PACKAGE_PIN F22 [get_ports {bcd0[0]}];  # "SW0"
set_property PACKAGE_PIN G22 [get_ports {bcd0[1]}];  # "SW1"
set_property PACKAGE_PIN H22 [get_ports {bcd0[2]}];  # "SW2"
set_property PACKAGE_PIN F21 [get_ports {bcd0[3]}];  # "SW3"
set_property PACKAGE_PIN H19 [get_ports {bcd1[0]}];  # "SW4"
set_property PACKAGE_PIN H18 [get_ports {bcd1[1]}];  # "SW5"
set_property PACKAGE_PIN H17 [get_ports {bcd1[2]}];  # "SW6"
set_property PACKAGE_PIN M15 [get_ports {bcd1[3]}];  # "SW7"
set_property PACKAGE_PIN T22 [get_ports {bin_out[0]}];  # "LD0"
set_property PACKAGE_PIN T21 [get_ports {bin_out[1]}];  # "LD1"
set_property PACKAGE_PIN U22 [get_ports {bin_out[2]}];  # "LD2"
set_property PACKAGE_PIN U21 [get_ports {bin_out[3]}];  # "LD3"
set_property PACKAGE_PIN V22 [get_ports {bin_out[4]}];  # "LD4"
set_property PACKAGE_PIN W22 [get_ports {bin_out[5]}];  # "LD5"
set_property PACKAGE_PIN U19 [get_ports {bin_out[6]}];  # "LD6"
set_property PACKAGE_PIN U14 [get_ports {bin_out[7]}];  # "LD7"

set_property IOSTANDARD LVCMOS33 [get_ports {bin_out[*]}];
set_property IOSTANDARD LVCMOS18 [get_ports {bcd0[*]}];
set_property IOSTANDARD LVCMOS18 [get_ports {bcd1[*]}];
