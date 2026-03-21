`timescale 1ns/1ps

module tb_async_fifo;

    parameter DATA_WIDTH = 8;
    parameter DEPTH      = 16;

    reg wr_clk = 0;
    reg rd_clk = 0;
    reg wr_rst_n = 0;
    reg rd_rst_n = 0;

    reg [DATA_WIDTH-1:0] wr_data = 0;
    reg wr_en = 0;
    reg rd_en = 0;

    wire full, empty;
    wire [DATA_WIDTH-1:0] rd_data;

    //--------------------------------------------------
    // DUT
    //--------------------------------------------------
    async_fifo #(DATA_WIDTH, DEPTH) dut (
        .wr_clk(wr_clk), .wr_rst_n(wr_rst_n),
        .rd_clk(rd_clk), .rd_rst_n(rd_rst_n),
        .wr_data(wr_data), .wr_en(wr_en),
        .full(full),
        .rd_data(rd_data), .rd_en(rd_en), .empty(empty)
    );

    //--------------------------------------------------
    // Clock generation
    //--------------------------------------------------
    always #5 wr_clk = ~wr_clk;
    always #7 rd_clk = ~rd_clk;

    //--------------------------------------------------
    // Reset
    //--------------------------------------------------
    initial begin
        wr_rst_n = 0;
        rd_rst_n = 0;
        #20;
        wr_rst_n = 1;
        rd_rst_n = 1;
    end

    //--------------------------------------------------
    // TASKS
    //--------------------------------------------------

    // WRITE TASK
    task write_fifo(input integer n);
        integer i;
        begin
            for(i=0;i<n;i=i+1) begin
                @(negedge wr_clk);
                wr_en = ~full;
                if(wr_en)
                    wr_data = wr_data + 1;
            end
            wr_en = 0;
        end
    endtask

    // READ TASK
    task read_fifo(input integer n);
        integer i;
        begin
            for(i=0;i<n;i=i+1) begin
                @(negedge rd_clk);
                rd_en = ~empty;
            end
            rd_en = 0;
        end
    endtask

    // SIMULTANEOUS READ/WRITE
    task simultaneous_rw(input integer n);
        integer i;
        begin
            for(i=0;i<n;i=i+1) begin
                @(negedge wr_clk);
                wr_en = (~full);
                if(wr_en)
                    wr_data = wr_data + 1;

                @(negedge rd_clk);
                rd_en = (~empty);
            end
            wr_en = 0;
            rd_en = 0;
        end
    endtask

    // RANDOM STRESS
    task random_test(input integer n);
        integer i;
        begin
            for(i=0;i<n;i=i+1) begin
                @(negedge wr_clk);
                wr_en = ($random % 2) & ~full;
                if(wr_en)
                    wr_data = $random;

                @(negedge rd_clk);
                rd_en = ($random % 2) & ~empty;
            end
            wr_en = 0;
            rd_en = 0;
        end
    endtask

    //--------------------------------------------------
    // TEST SEQUENCE
    //--------------------------------------------------
    initial begin
        #30;

        $display("\n=== CASE 1: WRITE ONLY ===");
        write_fifo(8);

        #50;

        $display("\n=== CASE 2: READ ONLY ===");
        read_fifo(8);

        #50;

        $display("\n=== CASE 3: FILL FIFO (FULL CHECK) ===");
        write_fifo(DEPTH + 2);  // go beyond limit

        #50;

        $display("\n=== CASE 4: EMPTY FIFO (EMPTY CHECK) ===");
        read_fifo(DEPTH + 2);

        #50;

        $display("\n=== CASE 5: SIMULTANEOUS READ/WRITE ===");
        simultaneous_rw(20);

        #50;

        $display("\n=== CASE 6: RANDOM STRESS ===");
        random_test(50);

        #100;

        $display("\n=== TEST COMPLETE ===");
        $finish;
    end

    //--------------------------------------------------
    // Monitor
    //--------------------------------------------------
    initial begin
        $monitor("T=%0t | wr_en=%b data_in=%h full=%b | rd_en=%b data_out=%h empty=%b",
                 $time, wr_en, wr_data, full, rd_en, rd_data, empty);
    end

endmodule