// Convert a small fixed-weight binary neuron to an exact Boolean function.
// z = 2*A + B + C, output = 1 when z >= 2.
// Enumerating the eight binary inputs yields F = A | (B & C).
// A 3-input LUT can implement the entire one-bit neuron (INIT = 8'hF8).
// Truth-table conversion grows exponentially with the number of input bits;
// it is not a general way to flatten an arbitrary large CNN.
module ch03_threshold_neuron (
    input wire a, b, c,
    output wire [2:0] weighted_sum,
    output wire y_arithmetic, y_logic, y_lut
);
    localparam [7:0] INIT = 8'hF8;
    // Explicitly extend every operand to three bits; maximum sum is four.
    assign weighted_sum = {1'b0,a,1'b0} + {2'b00,b} + {2'b00,c};
    assign y_arithmetic = (weighted_sum >= 3'd2);
    assign y_logic      = a | (b & c);
    assign y_lut        = INIT[{a,b,c}];
endmodule
