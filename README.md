A simple LED control project implemented on the Opendv ZYNQ-7020 FPGA board using Verilog and Vivado.

# Overview
---
This project demonstrates a basic FPGA workflow by controlling an onboard LED using a push button.

When the button is not pressed → LED is OFF
When the button is pressed → LED is ON

The design is implemented using a simple combinational logic operation:

assign led = ~key;

# Tools Used
---
Vivado Design Suite
Verilog HDL
Icarus Verilog + GTKWave for simulation

# Project Structure
---
src/
 ├─ rtl/
 │   └─ led.v
 ├─ tb/
 │   └─ tb_led.v
 └─ constraints/
     └─ blink_led_key.xdc

build/
 └─ vivado/
     └─ blink_led_key.xpr
rtl/ → design source code
tb/ → testbench
constraints/ → FPGA pin mapping
build/ → Vivado project files

# How to Run
---
1. Open project
  Open the Vivado project:
  build/vivado/blink_led_key.xpr
2. Run design flow
  Follow the standard flow:
  Run Synthesis
  Run Implementation
  Generate Bitstream
3. Program FPGA
  Connect board via JTAG
  Open Hardware Manager
  Click Program Device

# Expected Result
---
LED stays OFF by default
Pressing the button turns the LED ON
Releasing the button turns it OFF
