// Code your design here
module traffic_light_controller (
    input clk,
    input rst,
    input ped_req,
    output reg [2:0] ns_light,
    output reg [2:0] ew_light,
    output reg ped_walk
);
// Traffic Light FSM State Declaration
    parameter NS_GREEN  = 3'b000;
    parameter NS_YELLOW = 3'b001;
    parameter EW_GREEN  = 3'b010;
    parameter EW_YELLOW = 3'b011;
    parameter PED_WALK  = 3'b100;
// Traffic Light Timing Parameters
    parameter GREEN_TIME = 5;
    parameter YELLOW_TIME = 2;
    parameter PED_TIME = 4;
// Light
    parameter RED    = 3'b100;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b001;
    reg [2:0] state;
    reg [3:0] timer;
    reg ped_pending;

    // FSM State Transition Logic
    always @(posedge clk) begin

        if (rst) begin
            state <= NS_GREEN;
            timer <= 0;
            ped_pending <= 0;
        end

        else begin
// Store Pedestrian Request
            if (ped_req)
                ped_pending <= 1'b1;

            case (state)

                NS_GREEN: begin
                    if (timer == GREEN_TIME-1) begin
                        timer <= 0;
                        state <= NS_YELLOW;
                    end
                    else
                        timer <= timer + 1'b1;
                end

                NS_YELLOW: begin
                    if (timer == YELLOW_TIME-1) begin
                        timer <= 0;
                        state <= EW_GREEN;
                    end
                    else
                        timer <= timer + 1'b1;
                end

                EW_GREEN: begin
                    if (timer == GREEN_TIME-1) begin
                        timer <= 0;
                        state <= EW_YELLOW;
                    end
                    else
                        timer <= timer + 1'b1;
                end

                EW_YELLOW: begin
                    if (timer == YELLOW_TIME-1) begin
                        timer <= 0;

                        if (ped_pending || ped_req)
                            state <= PED_WALK;
                        else
                            state <= NS_GREEN;
                    end
                    else
                        timer <= timer + 1'b1;
                end

                PED_WALK: begin
                    ped_pending <= 0;

                    if (timer == PED_TIME-1) begin
                        timer <= 0;
                        state <= NS_GREEN;
                    end
                    else
                        timer <= timer + 1'b1;
                end

                default: begin
                    state <= NS_GREEN;
                    timer <= 0;
                end

            endcase

        end

    end

    // Output Logic
    // Default condition: Both directions RED
    always @(*) begin

        ns_light = RED;
        ew_light = RED;
        ped_walk = 1'b0;

        case (state)

            NS_GREEN: begin
                ns_light = GREEN;
                ew_light = RED;
            end

            NS_YELLOW: begin
                ns_light = YELLOW;
                ew_light = RED;
            end

            EW_GREEN: begin
                ns_light = RED;
                ew_light = GREEN;
            end

            EW_YELLOW: begin
                ns_light = RED;
                ew_light = YELLOW;
            end

            PED_WALK: begin
                ns_light = RED;
                ew_light = RED;
                ped_walk = 1'b1;
            end

        endcase

    end

endmodule
