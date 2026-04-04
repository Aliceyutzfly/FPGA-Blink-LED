`timescale 1ns/1ps

module led(
    input  wire key,
    output wire led
);
    assign led = ~key;
endmodule
