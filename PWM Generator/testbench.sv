// Code your testbench here
// or browse Examples
module pwm_generator_tb();

    // Input Declarations
    reg clk, rst;
    reg [7:0] duty_cycle;

    // Output Declaration
    wire pwm_out;

    // DUT Instantiation
    pwm_generator b1 (
        .clk(clk),
        .rst(rst),
        .duty_cycle(duty_cycle),
        .pwm_out(pwm_out)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

        $monitor("Time=%0t | clk=%b | rst=%b | duty_cycle=%d | pwm_out=%b",
                  $time, clk, rst, duty_cycle, pwm_out);

        // Initial Values
        clk = 0;
        rst = 1;
        duty_cycle = 8'd0;

        // Release Reset
        #10 rst = 0;

        // 0% Duty Cycle
        #10 duty_cycle = 8'd0;

        // 25% Duty Cycle
        #2600 duty_cycle = 8'd64;

        // 50% Duty Cycle
        #2560 duty_cycle = 8'd128;

        // 75% Duty Cycle
        #2560 duty_cycle = 8'd192;

        // Approximately 100% Duty Cycle
        #2560 duty_cycle = 8'd255;

        // Finish Simulation
        #2600 $finish;

    end

    // Generate Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
