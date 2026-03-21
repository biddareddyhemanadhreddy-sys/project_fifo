`timescale 1ns/1ps
module writer #(
    parameter ADDR_WIDTH = 4
)(
    input                   wr_clk,
    input                   wr_rst_n,
    input                   wr_en,

    input  [ADDR_WIDTH:0]   rd_ptr_gray_sync,

    output [ADDR_WIDTH:0]   wr_ptr_gray,
    output [ADDR_WIDTH-1:0] wr_addr,
    output                  full,
    output                  mem_wr_en
);

reg [ADDR_WIDTH:0] wr_ptr;

// Next-state signals
wire [ADDR_WIDTH:0] wr_ptr_next;
wire [ADDR_WIDTH:0] wr_ptr_gray_next;

// Full register
reg full_reg;

//--------------------------------------------------
// Next-state logic
//--------------------------------------------------
assign wr_ptr_next      = wr_ptr + (wr_en && !full_reg);
assign wr_ptr_gray_next = wr_ptr_next ^ (wr_ptr_next >> 1);

//--------------------------------------------------
// Sequential logic
//--------------------------------------------------
always @(posedge wr_clk or negedge wr_rst_n) begin
    if (!wr_rst_n) begin
        wr_ptr   <= 0;
        full_reg <= 1'b0;   // FIFO starts not full
    end
    else begin
        wr_ptr   <= wr_ptr_next;
        full_reg <= (wr_ptr_gray_next == {
                        ~rd_ptr_gray_sync[ADDR_WIDTH:ADDR_WIDTH-1],
                         rd_ptr_gray_sync[ADDR_WIDTH-2:0]
                     });
    end
end

//--------------------------------------------------
// Outputs
//--------------------------------------------------
assign wr_addr     = wr_ptr[ADDR_WIDTH-1:0];
assign wr_ptr_gray = wr_ptr ^ (wr_ptr >> 1);

assign full        = full_reg;
assign mem_wr_en   = wr_en && !full_reg;

endmodule