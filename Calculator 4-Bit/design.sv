// Code your design here
module calculator_4bit (
    input clk,
    input rst,
    input load_a,
    input load_b,
    input [3:0] a,
    input [3:0] b,
    input [1:0] sel,
    input en,
    output reg [7:0] result,
    output reg error
);
 // Input Registers
    reg [3:0] reg_a;
    reg [3:0] reg_b;

    // 4-bit Calculator with Four Arithmetic Operations
    always @(posedge clk) begin
      if (rst) begin// Synchronous Reset
            reg_a  <= 4'b0000;
            reg_b  <= 4'b0000;
            result <= 8'b00000000;
            error  <= 1'b0;
        end

        else begin
// Load First Operand
            if (load_a)
                reg_a <= a;
// Load Second Operand
            if (load_b)
                reg_b <= b;
// Perform Calculation
            if (en) begin

                error <= 1'b0;

                case (sel)

                    2'b00: begin// Addition
                        result <= reg_a + reg_b;
                    end

                    2'b01: begin// Subtraction
                        result <= reg_a - reg_b;
                    end

                    2'b10: begin// Multiplication
                        result <= reg_a * reg_b;
                    end

                    2'b11: begin// Division
                        if (reg_b == 4'b0000) begin
                            result <= 8'b00000000;
                            error  <= 1'b1;
                        end

                        else begin
                            result <= reg_a / reg_b;
                        end
                    end

                endcase

            end

        end

    end

endmodule
