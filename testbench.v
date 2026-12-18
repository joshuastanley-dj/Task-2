`timescale 1ns/1ps
module tb_gated_and_controller;
    reg  reset, enable, input_a, input_b;
    wire out_y;

    gated_and_controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out_y(out_y)
    );

    initial begin
        $display("Case | rst en a b | out");
        $display("-----------------------");
        reset = 0; enable = 1; input_a = 1; input_b = 1; #10;
        $display("T08  |  %b   %b %b %b |  %b  (Normal Case)", reset, enable, input_a, input_b, out_y);
        reset = 1; enable = 1; input_a = 1; input_b = 1; #10;
        $display("T16  |  %b   %b %b %b |  %b  (Reset Violation)", reset, enable, input_a, input_b, out_y);
        reset = 0; enable = 0; input_a = 1; input_b = 1; #10;
        $display("T04  |  %b   %b %b %b |  %b  (Disabled Case)", reset, enable, input_a, input_b, out_y);
        reset = 0; enable = 1; input_a = 1; input_b = 1'bx; #10;
        $display("MISS |  %b   %b %b %b |  %b  (Missing Input)", reset, enable, input_a, input_b, out_y);
        $finish;
    end
endmodule
