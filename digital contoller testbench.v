`timescale 1ns/1ps

module counter_tb;

reg clk;
reg reset;
reg a;
reg b;
reg enable;
wire expected_output;

// Instantiate the DUT
counter uut (
    .clk(clk),
    .reset(reset),
    .a(a),
    .b(b),
    .enable(enable),
    .expected_output(expected_output)
);

// Clock generation
always #5 clk = ~clk;

// Test stimulus
initial begin
    clk = 0;
    reset = 1;
    a = 0;
    b = 0;
    enable = 0;

    #10 reset = 0;

    #10 a = 1; b = 1; enable = 1;
    #10 a = 1; b = 0; enable = 1;
    #10 a = 0; b = 1; enable = 1;
    #10 a = 1; b = 1; enable = 0;
    #10 a = 1; b = 1; enable = 1;

    #10 reset = 1;
    #10 reset = 0;

    #20 $finish;
end

// Monitor output
initial begin
    $monitor("Time=%0t clk=%b reset=%b a=%b b=%b enable=%b output=%b",
             $time, clk, reset, a, b, enable, expected_output);
end

endmodule