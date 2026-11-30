// AI for EDA: a candidate RTL rewrite based on resource sharing.
// The optimization agent runs outside the target chip and may propose RTL
// rewrites or synthesis command sequences. It is not implemented here.
// A formal equivalence check and actual PPA evaluation are still required.
module ch03_resource_sharing #(
    parameter WIDTH = 8 // Positive width; unsigned modular arithmetic.
)(
    input wire [WIDTH-1:0] a, b, c,
    input wire sel,
    output wire [WIDTH-1:0] y_original, y_rewritten
);
    wire [WIDTH-1:0] sum_ab, sum_ac, selected;
    // Original structure: two candidate sums, then select one.
    assign sum_ab = a + b;
    assign sum_ac = a + c;
    assign y_original = sel ? sum_ab : sum_ac;
    // Candidate rewrite: select operand first, then use one addition.
    assign selected = sel ? b : c;
    assign y_rewritten = a + selected;
    // The functions agree for binary inputs of identical unsigned width,
    // including modular overflow. X/Z simulation may differ.
    // The rewrite can change the critical path (especially sel-to-output).
    // A synthesizer may already share resources or choose another mapping.
endmodule
