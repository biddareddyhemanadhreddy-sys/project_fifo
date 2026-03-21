`timescale 1ns/1ps
module sync_2ff #(
    parameter DEPTH=16,
    parameter WIDTH = $clog2(DEPTH)
)(
    input clk, rst_n,
    input  [WIDTH:0] async_in,
    output reg [WIDTH:0] sync_out
);

    reg [WIDTH:0] sync_stage;   //  FIXED WIDTH

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync_stage <= {WIDTH+1{1'b0}};
            sync_out   <= {WIDTH+1{1'b0}};
        end else begin
            sync_stage <= async_in;
            sync_out   <= sync_stage;
        end
    end
endmodule