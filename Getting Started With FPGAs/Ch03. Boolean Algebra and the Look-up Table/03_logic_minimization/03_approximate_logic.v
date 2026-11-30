// Exact versus approximate logic synthesis (non-security teaching example).
// Original function: f = A & ~B. Approximation: g = A.
// These are NOT equivalent. Only input 11 creates a mismatch.
// If the assumed probability of input 11 is 0.001, expected disagreement
// is 0.1%. Under a uniform distribution the disagreement is 25% instead.
// This is agreement with f, not machine-learning classification accuracy.
// Never treat a rare security-critical event as a don't-care merely because
// it is rare. A genuine don't-care must be justified by the specification.
module ch03_approximate_logic (
    input wire a, b,
    output wire exact_y, approx_y, mismatch
);
    assign exact_y  = a & ~b;
    assign approx_y = a;
    assign mismatch = exact_y ^ approx_y;
endmodule
