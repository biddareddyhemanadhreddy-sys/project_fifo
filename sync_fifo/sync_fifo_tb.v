`timescale 1ns/1ps

module fifo_tb;

parameter DATA_WIDTH = 8;
parameter DEPTH = 16;

reg clk;
reg reset;
reg write_en;
reg read_en;
reg [DATA_WIDTH-1:0] data_in;

wire [DATA_WIDTH-1:0] data_out;
wire full;
wire empty;


// DUT Instantiation
fifo #(
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH(DEPTH)
) dut (
    .clk(clk),
    .reset(reset),
    .write_en(write_en),
    .read_en(read_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);


// Clock generation
always #5 clk = ~clk;


// ---------------- TASKS ----------------

// Reset Task
task fifo_reset;
begin
    reset = 1;
    write_en = 0;
    read_en = 0;
    data_in = 0;
    #20;
    reset = 0;
end
endtask


// Write Task
task fifo_write(input [DATA_WIDTH-1:0] data);
begin
    @(posedge clk);
    if(!full) begin
        write_en = 1;
        data_in = data;
    end
    @(posedge clk);
    write_en = 0;
end
endtask


// Read Task
task fifo_read;
begin
    @(posedge clk);
    if(!empty)
        read_en = 1;
    @(posedge clk);
    read_en = 0;
end
endtask


// --------------- TEST SEQUENCE ---------------
initial begin
    clk = 0;
    reset = 0;
    write_en = 0;
    read_en = 0;
    data_in = 0;

    fifo_reset;

    // Write 10 values
    repeat(10) begin
        fifo_write($random);
    end

    // Read 10 values
    repeat(10) begin
        fifo_read;
    end

    // Fill FIFO to test FULL
    repeat(20) begin
        fifo_write($random);
    end

    // Empty FIFO to test EMPTY
    repeat(20) begin
        fifo_read;
    end

    #50;
    $finish;
end

endmodule