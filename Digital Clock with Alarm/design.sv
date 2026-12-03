// Code your design here
module clock (
    input clk,
    input rst,
    input set_time,
    input set_alarm,
    input set_hour,
    input set_min,
    input set_sec,
    input [5:0] set_value,
    input alarm_en,

    output reg [4:0] hours,
    output reg [5:0] minutes,
    output reg [5:0] seconds,
    output reg [4:0] alarm_hour,
    output reg [5:0] alarm_min,
    output wire alarm
);

    // Digital Clock with Alarm Functionality
    // Time Format: 24-Hour Format (00:00:00 to 23:59:59)

    // Clock and Alarm Setting Logic
    always @(posedge clk) begin

        if (rst) begin
            // Synchronous Reset
            hours     <= 5'd0;
            minutes   <= 6'd0;
            seconds   <= 6'd0;
            alarm_hour <= 5'd0;
            alarm_min  <= 6'd0;
        end

        else if (set_time) begin
            // Current Time Setting Mode

            if (set_hour && set_value <= 6'd23)
                hours <= set_value[4:0];

            else if (set_min && set_value <= 6'd59)
                minutes <= set_value;

            else if (set_sec && set_value <= 6'd59)
                seconds <= set_value;
        end

        else if (set_alarm) begin
            // Alarm Time Setting Mode

            if (set_hour && set_value <= 6'd23)
                alarm_hour <= set_value[4:0];

            else if (set_min && set_value <= 6'd59)
                alarm_min <= set_value;
        end

        else begin
            // Normal Clock Operation

            if (seconds == 6'd59) begin
                seconds <= 6'd0;

                if (minutes == 6'd59) begin
                    minutes <= 6'd0;

                    if (hours == 5'd23)
                        hours <= 5'd0;
                    else
                        hours <= hours + 1'b1;
                end

                else begin
                    minutes <= minutes + 1'b1;
                end
            end

            else begin
                seconds <= seconds + 1'b1;
            end

        end

    end

    // Alarm Generation
    // Alarm becomes HIGH when current hour and minute
    // match the programmed alarm hour and minute

    assign alarm = alarm_en &&
                   (hours == alarm_hour) &&
                   (minutes == alarm_min);

endmodule
