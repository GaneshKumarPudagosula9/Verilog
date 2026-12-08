// Code your design here
module pwm_generator (
    input clk,
    input rst,
    input [7:0] duty_cycle,
    output reg pwm_out
);

    // 8-bit Counter Declaration
    reg [7:0] counter;

    // PWM Generation Logic
    always @(posedge clk) begin

        if (rst) begin
            // Synchronous Reset
            counter <= 8'd0;
            pwm_out <= 1'b0;
        end

        else begin

            // Increment Counter
            counter <= counter + 1'b1;

            // Compare Counter with Duty Cycle
            if (counter < duty_cycle)
                pwm_out <= 1'b1;

            else
                pwm_out <= 1'b0;

        end

    end

endmodule
