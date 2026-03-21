`timescale 1ns/1ps
module fifo_mem #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      =16,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    input                         wr_clk,     // Write clock
    input                         rd_clk,     // Read clock

    input                         wr_en,      // Write enable (from writer)
    input                         rd_en,      // Read enable (from reader)

    input      [ADDR_WIDTH-1:0]   wr_addr,    // Write address
    input      [ADDR_WIDTH-1:0]   rd_addr,    // Read address

    input      [DATA_WIDTH-1:0]   wr_data,    // Data input (write side)
    output reg [DATA_WIDTH-1:0]   rd_data     // Data output (read side)
);
reg [DATA_WIDTH-1:0]mem[0:DEPTH-1];
always @(posedge rd_clk)begin
if(rd_en)begin rd_data<=mem[rd_addr];end
end
always @(posedge wr_clk)begin
if(wr_en)begin mem[wr_addr]<=wr_data;end
end
endmodule