## Clock (100 MHz)
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -add -name sys_clk -period 10.00 -waveform {0 5} [get_ports clk]

## Reset (Center Button)
set_property PACKAGE_PIN U18 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

## Switch Inputs (Requests)
set_property PACKAGE_PIN V17 [get_ports req0]
set_property IOSTANDARD LVCMOS33 [get_ports req0]

set_property PACKAGE_PIN V16 [get_ports req1]
set_property IOSTANDARD LVCMOS33 [get_ports req1]

set_property PACKAGE_PIN W16 [get_ports req2]
set_property IOSTANDARD LVCMOS33 [get_ports req2]

set_property PACKAGE_PIN W17 [get_ports req3]
set_property IOSTANDARD LVCMOS33 [get_ports req3]

## LED Outputs (Grants)
set_property PACKAGE_PIN U16 [get_ports gnt0]
set_property IOSTANDARD LVCMOS33 [get_ports gnt0]

set_property PACKAGE_PIN E19 [get_ports gnt1]
set_property IOSTANDARD LVCMOS33 [get_ports gnt1]

set_property PACKAGE_PIN U19 [get_ports gnt2]
set_property IOSTANDARD LVCMOS33 [get_ports gnt2]

set_property PACKAGE_PIN V19 [get_ports gnt3]
set_property IOSTANDARD LVCMOS33 [get_ports gnt3]
