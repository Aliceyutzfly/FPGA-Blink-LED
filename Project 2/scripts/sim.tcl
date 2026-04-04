# Run from the project root (led_demo)
# 1) Compile
xvlog -sv rtl/led.v sim/tb_led.v

# 2) Elaborate
xelab tb_led -debug typical -s tb_led_sim

# 3) Run simulation (console)
#xsim tb_led_sim -runall
xsim tb_led_sim -gui

quit
