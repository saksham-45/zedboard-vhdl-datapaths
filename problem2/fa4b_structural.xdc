# Zedboard pins for fa4b
# SW0-SW3 = a, SW4-SW7 = b, BTNC = cin
# LD0-LD3 = s, LD4 = cout

set_property PACKAGE_PIN F22 [get_ports {a[0]}];  # "SW0"
set_property PACKAGE_PIN G22 [get_ports {a[1]}];  # "SW1"
set_property PACKAGE_PIN H22 [get_ports {a[2]}];  # "SW2"
set_property PACKAGE_PIN F21 [get_ports {a[3]}];  # "SW3"
set_property PACKAGE_PIN H19 [get_ports {b[0]}];  # "SW4"
set_property PACKAGE_PIN H18 [get_ports {b[1]}];  # "SW5"
set_property PACKAGE_PIN H17 [get_ports {b[2]}];  # "SW6"
set_property PACKAGE_PIN M15 [get_ports {b[3]}];  # "SW7"
set_property PACKAGE_PIN P16 [get_ports {cin}];   # "BTNC"
set_property PACKAGE_PIN T22 [get_ports {s[0]}];  # "LD0"
set_property PACKAGE_PIN T21 [get_ports {s[1]}];  # "LD1"
set_property PACKAGE_PIN U22 [get_ports {s[2]}];  # "LD2"
set_property PACKAGE_PIN U21 [get_ports {s[3]}];  # "LD3"
set_property PACKAGE_PIN V22 [get_ports {cout}];  # "LD4"

set_property IOSTANDARD LVCMOS33 [get_ports {s[*]}];
set_property IOSTANDARD LVCMOS33 [get_ports {cout}];
set_property IOSTANDARD LVCMOS18 [get_ports {a[*]}];
set_property IOSTANDARD LVCMOS18 [get_ports {b[*]}];
set_property IOSTANDARD LVCMOS18 [get_ports {cin}];
