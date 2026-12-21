// Compare two independent one-bit registers at the same rising edge.
// Assume stable inputs around the edge. Neither register has a reset.
// In simulation, each starts unknown until its first successful capture.
module ch04_capture (
    input wire clk, d, en,
    output reg sampled, held
);
    always @(posedge clk) begin
        sampled <= d;
        // Omitting else here requests retention in an edge-triggered FF.
        // The clock still runs when en is low.
        if (en)
            held <= d;
    end
endmodule
