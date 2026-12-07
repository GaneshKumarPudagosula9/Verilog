// Code your design here
module uart_transmitter #(
    parameter CLKS_PER_BIT = 16
)(
    input clk,
    input rst,
    input tx_start,
    input [7:0] data_in,
    output reg tx,
    output reg busy,
    output reg done
);

    // UART State Declaration
    parameter IDLE  = 2'b00;
    parameter START = 2'b01;
    parameter DATA  = 2'b10;
    parameter STOP  = 2'b11;

    reg [1:0] state;
    reg [7:0] shift_reg;
    reg [2:0] bit_index;
    reg [31:0] baud_count;

    // UART Transmitter Logic
    always @(posedge clk) begin

        if (rst) begin
            state <= IDLE;
            tx <= 1'b1;
            busy <= 1'b0;
            done <= 1'b0;
            baud_count <= 0;
            bit_index <= 0;
            shift_reg <= 0;
        end

        else begin

            done <= 1'b0;

            case (state)

                IDLE: begin
                    tx <= 1'b1;
                    busy <= 1'b0;
                    baud_count <= 0;

                    if (tx_start) begin
                        // Load Parallel Data
                        shift_reg <= data_in;
                        busy <= 1'b1;
                        tx <= 1'b0;
                        state <= START;
                    end
                end

                START: begin
                    // Generate Start Bit
                    if (baud_count == CLKS_PER_BIT-1) begin
                        baud_count <= 0;
                        bit_index <= 0;

                        // Transmit First Data Bit
                        tx <= shift_reg[0];
                        shift_reg <= shift_reg >> 1;

                        state <= DATA;
                    end
                    else begin
                        baud_count <= baud_count + 1'b1;
                    end
                end

                DATA: begin
                    // Transmit 8 Data Bits
                    if (baud_count == CLKS_PER_BIT-1) begin
                        baud_count <= 0;

                        if (bit_index == 7) begin
                            tx <= 1'b1;
                            state <= STOP;
                        end

                        else begin
                            tx <= shift_reg[0];
                            shift_reg <= shift_reg >> 1;
                            bit_index <= bit_index + 1'b1;
                        end
                    end

                    else begin
                        baud_count <= baud_count + 1'b1;
                    end
                end

                STOP: begin
                    // Generate Stop Bit
                    tx <= 1'b1;

                    if (baud_count == CLKS_PER_BIT-1) begin
                        baud_count <= 0;
                        busy <= 1'b0;
                        done <= 1'b1;
                        state <= IDLE;
                    end

                    else begin
                        baud_count <= baud_count + 1'b1;
                    end
                end

                default: begin
                    state <= IDLE;
                    tx <= 1'b1;
                end

            endcase

        end

    end

endmodule
