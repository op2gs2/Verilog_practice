// Boolean identities: each pair is equal for all binary (0/1) inputs.
// Verilog also supports X and Z; some Boolean identities are not equivalent
// in four-state simulation. For example, b | ~b can be X when b is X.
// These are mathematical logic examples, not a timing/hazard analysis.
module ch03_boolean_algebra (
    input wire a, b, c,
    output wire [5:0] original, simplified
);
    // Identity and absorption.
    assign original[0]   = (a & b) | a;
    assign simplified[0] = a;

    // Complement and factoring: AB + AB' = A.
    assign original[1]   = (a & b) | (a & ~b);
    assign simplified[1] = a;

    // De Morgan's laws.
    assign original[2]   = ~(a & b);
    assign simplified[2] = ~a | ~b;
    assign original[3]   = ~(a | b);
    assign simplified[3] = ~a & ~b;

    // Distributive law: AB + AC = A(B + C).
    assign original[4]   = (a & b) | (a & c);
    assign simplified[4] = a & (b | c);

    // XOR expressed using AND, OR and NOT.
    assign original[5]   = (a & ~b) | (~a & b);
    assign simplified[5] = a ^ b;
endmodule
