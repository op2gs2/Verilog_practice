// Logic decomposition: combine small LUTs to implement a larger function.
// Target function: Y = AB + CD + E (five essential input variables).
// A single four-input LUT cannot implement this function directly.
// LUT 1: X = AB + CD. LUT 2: Y = X + E.
// This example depends on 01_generic_lut.v.
module ch03_lut_decomposition (
    input wire a, b, c, d, e,
    output wire y_lut, y_reference
);
    wire x;
    // For address {a,b,c,d}, output 1 at 3,7,11,12,13,14,15.
    ch03_generic_lut #(.K(4), .INIT(16'hF888)) lut_first (
        .addr({a,b,c,d}), .y(x)
    );
    // OR truth table: 00->0, 01->1, 10->1, 11->1.
    ch03_generic_lut #(.K(2), .INIT(4'hE)) lut_second (
        .addr({x,e}), .y(y_lut)
    );
    assign y_reference = (a & b) | (c & d) | e;
    // On a six-input LUT architecture the full function can fit in one LUT.
    // The synthesizer can flatten and remap this example; the instances do
    // not guarantee that two physical LUTs will be used.
endmodule
