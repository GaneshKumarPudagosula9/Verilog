// Code your testbench here
// or browse Examples
module traffic_light_controller_tb();
// Input Declarations
    reg clk, rst, ped_req;
// Output Declarations
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    wire ped_walk;

    // DUT Instantiation
    traffic_light_controller #(
        .GREEN_TIME(5),
        .YELLOW_TIME(2),
        .PED_TIME(4)
    ) b1 (
        .clk(clk),
        .rst(rst),
        .ped_req(ped_req),
        .ns_light(ns_light),
        .ew_light(ew_light),
        .ped_walk(ped_walk)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

      $monitor("Time=%0t,clk=%b,rst=%b,ped_req=%b,NS=%b,EW=%b,ped_walk=%b", $time, clk, rst, ped_req,ns_light, ew_light, ped_walk);

        // Initial Values
        clk = 0;
        rst = 1;
        ped_req = 0;

        // Release Reset
        #10 rst = 0;

        // Normal Traffic Operation
        #30;

        // Generate Pedestrian Request
        ped_req = 1'b1;

        #10 ped_req = 1'b0;

        // Allow FSM to complete traffic and pedestrian cycles
        #180;

        // Generate Another Pedestrian Request
        ped_req = 1'b1;

        #10 ped_req = 1'b0;

        #100 $finish;

    end

    // Generate Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
