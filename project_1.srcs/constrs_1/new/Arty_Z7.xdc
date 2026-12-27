
set_property -dict { PACKAGE_PIN M20  IOSTANDARD LVCMOS33 } [get_ports { a }];
set_property -dict { PACKAGE_PIN M19  IOSTANDARD LVCMOS33 } [get_ports { b }]; 

set_property -dict { PACKAGE_PIN R14    IOSTANDARD LVCMOS33 } [get_ports { or_o }]; 
set_property -dict { PACKAGE_PIN P14    IOSTANDARD LVCMOS33 } [get_ports { and_o }]; 
set_property -dict { PACKAGE_PIN N16    IOSTANDARD LVCMOS33 } [get_ports { xor_o }];
set_property -dict { PACKAGE_PIN M14    IOSTANDARD LVCMOS33 } [get_ports { not_o }];