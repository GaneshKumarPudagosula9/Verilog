// Code your testbench here
// or browse Examples
module calculator_4bit_tb();

    // Input Declarations
    reg clk, rst;
    reg load_a, load_b;
    reg [3:0] a, b;
    reg [1:0] sel;
    reg en;

    // Output Declarations
    wire [7:0] result;
    wire error;

    // DUT Instantiation
    calculator_4bit b1 (
        .clk(clk),
        .rst(rst),
        .load_a(load_a),
        .load_b(load_b),
        .a(a),
        .b(b),
        .sel(sel),
        .en(en),
        .result(result),
        .error(error)
    );

    // Clock Generation
    always #5 clk = ~clk;

    // Apply Input Stimulus
    initial begin

      $monitor("Time=%0t,clk=%b,rst=%b,a=%d,b=%d,sel=%b,en=%b,result=%d,error=%b",$time, clk, rst, a, b, sel,en, result, error);
      // Initial Values
        clk     = 1'b0;
        rst     = 1'b1;
        load_a  = 1'b0;
        load_b  = 1'b0;
        a       = 4'd0;
        b       = 4'd0;
        sel     = 2'b00;
        en = 1'b0;
      // Release Reset
        #10 rst = 1'b0;

        // Load Operand A = 10
        #10 a = 4'd10;
             load_a = 1'b1;

        // Load Operand B = 5
        #10 load_a = 1'b0;
             b = 4'd5;
             load_b = 1'b1;

        // Complete Input Loading
        #10 load_b = 1'b0;

        // Addition: 10 + 5 = 15
        #10 sel = 2'b00;
             en = 1'b1;

        #10 en = 1'b0;

        // Subtraction: 10 - 5 = 5
        #10 sel = 2'b01;
             en = 1'b1;

        #10 en = 1'b0;

        // Multiplication: 10 * 5 = 50
        #10 sel = 2'b10;
             en = 1'b1;

        #10 en = 1'b0;

        // Division: 10 / 5 = 2
        #10 sel = 2'b11;
             en = 1'b1;

        #10 en = 1'b0;

        // Load Operand B = 0
        #10 b = 4'd0;
             load_b = 1'b1;

        #10 load_b = 1'b0;

        // Division by Zero
        #10 sel = 2'b11;
             en = 1'b1;

        #10 en = 1'b0;

        // Finish Simulation
        #20 $finish;

    end
  //Waveform
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars();
    end

endmodule
