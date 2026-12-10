// Code your design here
module fifo_buffer (
    input clk,
    input rst,
    input wr_en,
    input rd_en,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output wire full,
    output wire empty
);

    // FIFO Memory Declaration
    // 8 Locations, Each 8 Bits Wide
    reg [7:0] mem [0:7];

    // Read and Write Pointer Declaration
    reg [2:0] wr_ptr;
    reg [2:0] rd_ptr;

    // FIFO Counter
    // Tracks Number of Stored Data Elements
    reg [3:0] count;

    // Full and Empty Flag Generation
    assign full  = (count == 4'd8);
    assign empty = (count == 4'd0);

    // FIFO Read and Write Logic
    always @(posedge clk) begin

        if (rst) begin
            // Synchronous Reset
            wr_ptr <= 3'd0;
            rd_ptr <= 3'd0;
            count <= 4'd0;
            data_out <= 8'd0;
        end

        else begin

            case ({wr_en && !full, rd_en && !empty})

                2'b10: begin
                    // Write Operation
                    mem[wr_ptr] <= data_in;

                    // Increment Write Pointer
                    if (wr_ptr == 3'd7)
                        wr_ptr <= 3'd0;
                    else
                        wr_ptr <= wr_ptr + 1'b1;

                    // Increment FIFO Count
                    count <= count + 1'b1;
                end

                2'b01: begin
                    // Read Operation
                    data_out <= mem[rd_ptr];

                    // Increment Read Pointer
                    if (rd_ptr == 3'd7)
                        rd_ptr <= 3'd0;
                    else
                        rd_ptr <= rd_ptr + 1'b1;

                    // Decrement FIFO Count
                    count <= count - 1'b1;
                end

                2'b11: begin
                    // Simultaneous Read and Write
                    mem[wr_ptr] <= data_in;
                    data_out <= mem[rd_ptr];

                    // Update Write Pointer
                    if (wr_ptr == 3'd7)
                        wr_ptr <= 3'd0;
                    else
                        wr_ptr <= wr_ptr + 1'b1;

                    // Update Read Pointer
                    if (rd_ptr == 3'd7)
                        rd_ptr <= 3'd0;
                    else
                        rd_ptr <= rd_ptr + 1'b1;

                    // FIFO Count Remains Unchanged
                    count <= count;
                end

                default: begin
                    // No Read or Write Operation
                    count <= count;
                end

            endcase

        end

    end

endmodule
