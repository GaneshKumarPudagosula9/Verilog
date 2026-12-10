// Code your testbench here
// or browse Examples
module fifo_buffer_tb();

    // Input Declarations
    reg clk, rst;
    reg wr_en, rd_en;
    reg [7:0] data_in;

    // Output Declarations
    wire [7:0] data_out;
    wire full, empty;

    // DUT Instantiation
    fifo_buffer b1 (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

        $monitor("Time=%0t | clk=%b | rst=%b | wr_en=%b | rd_en=%b | data_in=%h | data_out=%h | full=%b | empty=%b",
                  $time, clk, rst, wr_en, rd_en,
                  data_in, data_out, full, empty);

        // Initial Values
        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 8'h00;

        // Release Reset
        #10 rst = 0;

        // Write Data into FIFO
        #10 wr_en = 1;
             data_in = 8'h11;

        #10 data_in = 8'h22;

        #10 data_in = 8'h33;

        #10 data_in = 8'h44;

        #10 data_in = 8'h55;

        #10 data_in = 8'h66;

        #10 data_in = 8'h77;

        #10 data_in = 8'h88;

        // FIFO Should Become FULL
        #10 wr_en = 0;

        // Attempt Extra Write
        // Write Should Be Blocked When FIFO Is Full
        #10 wr_en = 1;
             data_in = 8'h99;

        #10 wr_en = 0;

        // Read Data from FIFO
        #10 rd_en = 1;

        #10;
        #10;
        #10;

        // Simultaneous Read and Write
        wr_en = 1;
        rd_en = 1;
        data_in = 8'hAA;

        #10 data_in = 8'hBB;

        #10 data_in = 8'hCC;

        // Stop Writing, Continue Reading
        #10 wr_en = 0;

        // Read Remaining Data
        #100 rd_en = 0;

        // Finish Simulation
        #20 $finish;

    end

    // Generate Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
