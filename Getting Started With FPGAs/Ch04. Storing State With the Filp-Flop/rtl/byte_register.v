// All eight bits share one clock, reset and enable.
module ch04_byte_register (
    input wire clk, reset, en,
    input wire [7:0] d,
    output reg [7:0] q
);
    always @(posedge clk) begin
        // Reset wins even when en is low.
        if (reset)
            q <= 8'h00;
        else if (en)
            q <= d;
        // No assignment means keep the previously stored byte.
    end
endmodule
