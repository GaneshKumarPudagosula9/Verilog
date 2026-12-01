// Code your testbench here
// or browse Examples
module single_port_ram_tb();
// Input Declarations
    reg clk, we;
    reg [2:0] addr;
    reg [7:0] data_in;
// Output Declaration
    wire [7:0] data_out;
 // DUT Instantiation
    single_port_ram b1 (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

      $monitor("Time=%0t,clk=%b,we=%b,addr=%b,data_in=%b,data_out=%b",$time, clk, we, addr, data_in, data_out);

        clk     = 1'b0;
        we      = 1'b0;
        addr    = 3'b000;
        data_in = 8'b00000000;

        // Write Operation - Location 0
        #10 we = 1'b1;
             addr = 3'b000;
             data_in = 8'b10101010;

        // Write Operation - Location 1
        #10 addr = 3'b001;
             data_in = 8'b11001100;

        // Write Operation - Location 2
        #10 addr = 3'b010;
             data_in = 8'b11110000;

        // Write Operation - Location 3
        #10 addr = 3'b011;
             data_in = 8'b00001111;

        // Write Operation - Location 4
        #10 addr = 3'b100;
             data_in = 8'b10100101;

        // Write Operation - Location 5
        #10 addr = 3'b101;
             data_in = 8'b01011010;

        // Write Operation - Location 6
        #10 addr = 3'b110;
             data_in = 8'b11111111;

        // Write Operation - Location 7
        #10 addr = 3'b111;
             data_in = 8'b00000001;

        // Read Operation
        #10 we = 1'b0;
             addr = 3'b000;

        #10 addr = 3'b001;

        #10 addr = 3'b010;

        #10 addr = 3'b011;

        #10 addr = 3'b100;

        #10 addr = 3'b101;

        #10 addr = 3'b110;

        #10 addr = 3'b111;

        // Finish Simulation
        #10 $finish;

    end
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
