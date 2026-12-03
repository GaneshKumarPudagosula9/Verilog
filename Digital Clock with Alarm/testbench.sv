// Code your testbench here
// or browse Examples
module clock_tb();

    // Input Declarations
    reg clk, rst;
    reg set_time, set_alarm;
    reg set_hour, set_min, set_sec;
    reg [5:0] set_value;
    reg alarm_en;

    // Output Declarations
    wire [4:0] hours;
    wire [5:0] minutes;
    wire [5:0] seconds;
    wire [4:0] alarm_hour;
    wire [5:0] alarm_min;
    wire alarm;

    // DUT Instantiation
    clock b1 (
        .clk(clk),
        .rst(rst),
        .set_time(set_time),
        .set_alarm(set_alarm),
        .set_hour(set_hour),
        .set_min(set_min),
        .set_sec(set_sec),
        .set_value(set_value),
        .alarm_en(alarm_en),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds),
        .alarm_hour(alarm_hour),
        .alarm_min(alarm_min),
        .alarm(alarm)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

      $monitor("Time=%0t,clk=%b,rst=%b,set_time=%b,set_alarm=%b,set_value=%d,Current Time=%02d:%02d:%02d,Alarm Time=%02d:%02d,alarm=%b",$time, clk, rst, set_time, set_alarm,set_value, hours, minutes, seconds,alarm_hour, alarm_min, alarm);

        // Initial Values
        clk       = 1'b0;
        rst       = 1'b1;
        set_time  = 1'b0;
        set_alarm = 1'b0;
        set_hour  = 1'b0;
        set_min   = 1'b0;
        set_sec   = 1'b0;
        set_value = 6'd0;
        alarm_en  = 1'b0;

        // Release Reset
        #10 rst = 1'b0;

        // Set Current Hour to 23
        #10 set_time = 1'b1;
             set_hour = 1'b1;
             set_value = 6'd23;

        // Set Current Minute to 59
        #10 set_hour = 1'b0;
             set_min = 1'b1;
             set_value = 6'd59;

        // Set Current Second to 58
        #10 set_min = 1'b0;
             set_sec = 1'b1;
             set_value = 6'd58;

        // Exit Current Time Setting Mode
        #10 set_time = 1'b0;
             set_sec = 1'b0;

        // Set Alarm Hour to 00
        #10 set_alarm = 1'b1;
             set_hour = 1'b1;
             set_value = 6'd0;

        // Set Alarm Minute to 00
        #10 set_hour = 1'b0;
             set_min = 1'b1;
             set_value = 6'd0;

        // Enable Alarm
        #10 set_alarm = 1'b0;
             set_min = 1'b0;
             alarm_en = 1'b1;

        // Normal Clock Operation
        // Clock starts from 23:59:58
        // After two clock pulses, time becomes 00:00:00
        // Alarm becomes HIGH

        #30;

        // Disable Alarm
        alarm_en = 1'b0;

        // Finish Simulation
        #20 $finish;

    end

    // Generate Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
