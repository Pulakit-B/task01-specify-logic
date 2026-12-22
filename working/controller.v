`timescale 1ns / 1ps

module controller (
    input  wire clk,
    input  wire reset,    // Active-high synchronous reset
    input  wire enable,   // Active-high enable
    input  wire input_a,
    input  wire input_b,
    output reg  out
);

    always @(posedge clk) begin
        if (reset) begin
            out <= 1'b0;
        end else if (enable) begin
            out <= input_a & input_b;
        end else begin
            out <= 1'b0;
        end
    end

endmodule

