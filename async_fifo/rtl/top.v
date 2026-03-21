`timescale 1ns/1ps
module async_fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 16,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    // Clocks & resets
    input                  wr_clk,      // Write domain clock
    input                  wr_rst_n,    // Active-low reset for write domain
    input                  rd_clk,      // Read domain clock
    input                  rd_rst_n,    // Active-low reset for read domain

    // Write interface
    input      [DATA_WIDTH-1:0] wr_data, // Data to write
    input                        wr_en,   // Write request
    output                       full,    // FIFO full flag

    // Read interface
    output [DATA_WIDTH-1:0]  rd_data, // Data read
    input                         rd_en,   // Read request
    output                        empty    // FIFO empty flag
);

    //--------------------------------------------------
    // Internal wires
    //--------------------------------------------------
    // Memory control
    wire mem_wr_en;                      // Write enable to memory
    wire mem_rd_en;                      // Read enable to memory
    wire [ADDR_WIDTH-1:0] mem_wr_addr;  // Write address to memory
    wire [ADDR_WIDTH-1:0] mem_rd_addr;  // Read address to memory

    // Pointer signals
    wire [ADDR_WIDTH:0] wr_ptr_gray;        // Writer pointer (Gray)
    wire [ADDR_WIDTH:0] rd_ptr_gray;        // Reader pointer (Gray)
    wire [ADDR_WIDTH:0] wr_ptr_gray_sync;   // Synchronized read pointer in write domain
    wire [ADDR_WIDTH:0] rd_ptr_gray_sync;   // Synchronized write pointer in read domain

    //--------------------------------------------------
    // Memory instantiation
    //--------------------------------------------------
    fifo_mem u_mem (
        .wr_clk(wr_clk),
        .rd_clk(rd_clk),
        .wr_en(mem_wr_en),
        .rd_en(mem_rd_en),
        .wr_addr(mem_wr_addr),
        .rd_addr(mem_rd_addr),
        .wr_data(wr_data),
        .rd_data(rd_data)
    );

    //--------------------------------------------------
    // Writer instantiation
    //--------------------------------------------------
    writer u_writer (
        .wr_clk(wr_clk),
        .wr_rst_n(wr_rst_n),
        .wr_en(wr_en),
        .rd_ptr_gray_sync(wr_ptr_gray_sync),
        .wr_ptr_gray(wr_ptr_gray),
        .wr_addr(mem_wr_addr),
        .full(full),
        .mem_wr_en(mem_wr_en)
    );

    //--------------------------------------------------
    // Reader instantiation
    //--------------------------------------------------
    reader u_reader (
        .rd_clk(rd_clk),
        .rd_rst_n(rd_rst_n),
        .rd_en(rd_en),
        .wr_ptr_gray_sync(rd_ptr_gray_sync),
        .rd_ptr_gray(rd_ptr_gray),
        .rd_addr(mem_rd_addr),
        .empty(empty),
        .mem_rd_en(mem_rd_en)
    );

    //--------------------------------------------------
    // Synchronizers
    //--------------------------------------------------
    // Write pointer synchronized into read clock domain
    sync_2ff u_sync_wr_to_rd (
        .clk(rd_clk),
        .rst_n(rd_rst_n),
        .async_in(wr_ptr_gray),
        .sync_out(rd_ptr_gray_sync)
    );

    // Read pointer synchronized into write clock domain
    sync_2ff u_sync_rd_to_wr (
        .clk(wr_clk),
        .rst_n(wr_rst_n),
        .async_in(rd_ptr_gray),
        .sync_out(wr_ptr_gray_sync)
    );

endmodule