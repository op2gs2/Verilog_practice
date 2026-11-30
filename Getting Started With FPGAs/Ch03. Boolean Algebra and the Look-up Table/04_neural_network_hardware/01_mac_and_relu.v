// Deterministic integer multiply-accumulate (MAC) and ReLU.
// Fixed inputs, state, arithmetic width and weights give fixed results.
// Quantization changes representation; it does not inherently add randomness.
// This is an illustrative signed-integer datapath, not a complete CNN.
module ch03_mac (
    input wire clk, rst, clear, valid,
    input wire signed [7:0] x, w,
    output reg signed [31:0] acc
);
    wire signed [15:0] product;
    wire signed [31:0] product_extended;
    assign product = x * w;
    assign product_extended = {{16{product[15]}}, product};
    // Synchronous reset and clear have priority over valid.
    // The accumulator wraps on overflow (no saturation in this example).
    always @(posedge clk) begin
        if (rst || clear)
            acc <= 32'sd0;
        else if (valid)
            acc <= acc + product_extended;
    end
    // Depending on the target and synthesis settings, this arithmetic may
    // use dedicated DSP resources or ordinary logic cells.
endmodule

module ch03_relu (
    input wire signed [31:0] x,
    output wire signed [31:0] y
);
    // ReLU(x) = max(0,x). Sign-bit test plus a data selector.
    assign y = x[31] ? 32'sd0 : x;
endmodule
