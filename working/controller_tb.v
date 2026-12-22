`timescale 1ns / 1ps


module tb_controller;

    reg  clk;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire out;

    // Instantiate DUT
    controller uut (
        .clk     (clk),
        .reset   (reset),
        .enable  (enable),
        .input_a (input_a),
        .input_b (input_b),
        .out     (out)
    );

    // 10ns clock period (100 MHz)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Sequential test cases in a SINGLE initial block
    initial begin
        // Initialize
        reset   <= 1'b1;
        enable  <= 1'b0;
        input_a <= 1'b0;
        input_b <= 1'b0;
        @(posedge clk);

        // Case 1: Normal Case (T08)
        reset   <= 1'b0;
        enable  <= 1'b1;
        input_a <= 1'b1;
        input_b <= 1'b1;
        @(posedge clk); #1;
        $display("Case 1 [Normal - T08]       | rst=%b en=%b a=%b b=%b | Expected=1 | Observed=%b",
                 reset, enable, input_a, input_b, out);

        // Case 2: Missing-Input Case (T17_SYN)
        reset   <= 1'b0;
        enable  <= 1'b1;
        input_a <= 1'b1;
        input_b <= 1'bx;  // Missing/unknown input
        @(posedge clk); #1;
        $display("Case 2 [Missing - T17_SYN]  | rst=%b en=%b a=%b b=%b | Expected=x | Observed=%b",
                 reset, enable, input_a, input_b, out);

        // Case 3: Constraint-Violation Case (T18_SYN: reset & enable both high)
        reset   <= 1'b1;
        enable  <= 1'b1;
        input_a <= 1'b1;
        input_b <= 1'b1;
        @(posedge clk); #1;
        $display("Case 3 [Violation - T18_SYN]| rst=%b en=%b a=%b b=%b | Expected=0 | Observed=%b",
                 reset, enable, input_a, input_b, out);

        #10;
        $finish;
    end

endmodule

