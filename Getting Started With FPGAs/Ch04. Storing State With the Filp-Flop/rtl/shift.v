// Read the vector from left to right as stage 4 through stage 1.
module ch04_shift (
    input wire clk, reset, d,
    output reg [3:0] stages
);
    always @(posedge clk) begin
        if (reset)
            stages <= 4'b0000;
        else
            // Equivalent to four simultaneous nonblocking assignments.
            // Old bit 3 exits. New data enters bit 0.
            // A single 1 followed by zeros produces 0001,0010,0100,1000.
            stages <= {stages[2:0], d};
    end
endmodule
