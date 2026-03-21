`timescale 1ns/1ps
module reader #(
    parameter ADDR_WIDTH = 4
)(
    input                   rd_clk,
    input                   rd_rst_n,
    input                   rd_en,
    input  [ADDR_WIDTH:0]   wr_ptr_gray_sync,

    output [ADDR_WIDTH:0]   rd_ptr_gray,
    output [ADDR_WIDTH-1:0] rd_addr,
    output                  empty,
    output                  mem_rd_en
);

// ? Internal pointer
reg [ADDR_WIDTH:0] rd_ptr;

// ? Next-state signals
wire [ADDR_WIDTH:0] rd_ptr_next;
wire [ADDR_WIDTH:0] rd_ptr_gray_next;

// ? Empty register (IMPORTANT)
reg empty_reg;

//--------------------------------------------------
// Next-state logic
//--------------------------------------------------
assign rd_ptr_next      = rd_ptr + (rd_en && !empty_reg);
assign rd_ptr_gray_next = rd_ptr_next ^ (rd_ptr_next >> 1);

//--------------------------------------------------
// Sequential logic
//--------------------------------------------------
always @(posedge rd_clk or negedge rd_rst_n) begin
    if (!rd_rst_n) begin
        rd_ptr    <= 0;
        empty_reg <= 1'b1;   // FIFO starts empty
    end
    else begin
        rd_ptr    <= rd_ptr_next;
        empty_reg <= (rd_ptr_gray_next == wr_ptr_gray_sync);
    end
end

//--------------------------------------------------
// Outputs
//--------------------------------------------------
assign rd_addr     = rd_ptr[ADDR_WIDTH-1:0];
assign rd_ptr_gray = rd_ptr ^ (rd_ptr >> 1);

assign empty     = empty_reg;
assign mem_rd_en = rd_en && !empty_reg;

endmodule