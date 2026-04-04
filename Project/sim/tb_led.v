`timescale 1ns/1ps
`include "../rtl/led.v"

module tb_led;
    reg  key;
    wire led;

    // DUT
    led dut (
        .key(key),
        .led(led)
    );

    initial begin
        $dumpfile("tb_led.vcd");
        $dumpvars(0, tb_led);

        // start unpressed (pull-up): key=1 -> led=0
        key = 1;
        #50;

        // press: key=0 -> led=1
        key = 0;
        #50;

        // release: key=1 -> led=0
        key = 1;
        #50;

        $finish;
    end

endmodule