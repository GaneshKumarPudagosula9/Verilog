// Code your design here
module single_port_ram (
    input clk,
    input we,
    input [2:0] addr,
    input [7:0] data_in,
    output reg [7:0] data_out
);

    // Memory Declaration
    reg [7:0] mem [0:7];
    always @(posedge clk) begin

        if (we) begin
            // Write Operation
            case (addr)
                3'b000: mem[0] <= data_in;
                3'b001: mem[1] <= data_in;
                3'b010: mem[2] <= data_in;
                3'b011: mem[3] <= data_in;
                3'b100: mem[4] <= data_in;
                3'b101: mem[5] <= data_in;
                3'b110: mem[6] <= data_in;
                3'b111: mem[7] <= data_in;
            endcase
        end

        else begin
            // Read Operation
            case (addr)
                3'b000: data_out <= mem[0];
                3'b001: data_out <= mem[1];
                3'b010: data_out <= mem[2];
                3'b011: data_out <= mem[3];
                3'b100: data_out <= mem[4];
                3'b101: data_out <= mem[5];
                3'b110: data_out <= mem[6];
                3'b111: data_out <= mem[7];
            endcase
        end

    end

endmodule
