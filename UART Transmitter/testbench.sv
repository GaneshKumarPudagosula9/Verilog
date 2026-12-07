// Code your testbench here
// or browse Examples
module uart_transmitter_tb();

    // Input Declarations
    reg clk, rst, tx_start;
    reg [7:0] data_in;

    // Output Declarations
    wire tx, busy, done;

    // DUT Instantiation
    uart_transmitter #(
        .CLKS_PER_BIT(4)
    ) b1 (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(tx),
        .busy(busy),
        .done(done)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

      $monitor("Time=%0t,clk=%b,rst=%b,tx_start=%b,data_in=%b,tx=%b,busy=%b,done=%b",$time, clk, rst, tx_start,data_in, tx, busy, done);

        // Initial Values
        clk = 0;
        rst = 1;
        tx_start = 0;
        data_in = 8'b00000000;

        // Release Reset
        #10 rst = 0;

        // Transmit Data A5
        #10 data_in = 8'b10100101;
            tx_start = 1;

        #10 tx_start = 0;

        // Wait for First Transmission
        wait(done == 1'b1);

        // Transmit Data 3C
        #10 data_in = 8'b00111100;
            tx_start = 1;

        #10 tx_start = 0;

        // Wait for Second Transmission
        wait(done == 1'b1);

        // Finish Simulation
        #20 $finish;

    end

    // Generate Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
