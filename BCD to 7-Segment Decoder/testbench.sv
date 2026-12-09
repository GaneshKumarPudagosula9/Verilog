// Code your testbench here
// or browse Examples
module bcd_to_7segment_tb();

    // Input Declaration
    reg [3:0] bcd;

    // Output Declaration
    wire [6:0] seg;

    integer i;

    // DUT Instantiation
    bcd_to_7segment b1 (
        .bcd(bcd),
        .seg(seg)
    );

    // Apply Input Stimulus
    initial begin

      $monitor("Time=%0t,BCD=%d,Segment=%b",$time, bcd, seg);

        // Initial Value
        bcd = 4'd0;

        // Test All Valid BCD Inputs
        for (i = 0; i <= 9; i = i + 1) begin
            #10 bcd = i;
        end

        // Finish Simulation
        #10 $finish;

    end

    // Generate Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
