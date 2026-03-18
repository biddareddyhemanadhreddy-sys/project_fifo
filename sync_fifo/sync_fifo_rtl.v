module fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 16
)(
    input  clk,
    input  reset,

    input  write_en,
    input  read_en,

    input  [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out,

    output full,
    output empty
);

localparam ADDR_WIDTH = $clog2(DEPTH);

// Memory
reg [DATA_WIDTH-1:0] memory [0:DEPTH-1];
reg [ADDR_WIDTH:0]   rd_ptr, wr_ptr;


// Full and Empty Logic
assign full  = (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]) &&
               (wr_ptr[ADDR_WIDTH]     != rd_ptr[ADDR_WIDTH]);

assign empty = (wr_ptr == rd_ptr);


// Read Pointer Logic
always @(posedge clk) begin
    if (reset)
        rd_ptr <= 0;
    else
        rd_ptr <= (read_en && !empty) ? (rd_ptr + 1'b1) : rd_ptr;
end


// Write Pointer Logic
always @(posedge clk) begin
    if (reset)
        wr_ptr <= 0;
    else
        wr_ptr <= (write_en && !full) ? (wr_ptr + 1'b1) : wr_ptr;
end

//write logic
always @(posedge clk)begin 
if(write_en&&!full) memory[wr_ptr[ADDR_WIDTH-1:0]]<=data_in;
end

//read logic
always @(posedge clk)begin 
if(read_en&&!empty) data_out<=memory[rd_ptr[ADDR_WIDTH-1:0]];
end

endmodule