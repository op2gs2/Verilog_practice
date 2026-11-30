// Karnaugh map (K-map) example, with columns in Gray-code order.
// F(A,B,C) = SUM m(0,1,2,3,5,7)
//           BC
//           00  01  11  10
//     A=0    1   1   1   1   -> group of four: ~A
//     A=1    0   1   1   0   -> middle two columns across both rows: C
// F = ~A | C. B is redundant in the binary truth table.
module ch03_karnaugh_map (
    input wire a, b, c,
    output wire y_sop, y_minimized
);
    // Canonical sum of products (SOP), one product per asserted minterm.
    assign y_sop = (~a & ~b & ~c) | (~a & ~b & c)
                 | (~a & b & ~c)  | (~a & b & c)
                 | (a & ~b & c)   | (a & b & c);
    assign y_minimized = ~a | c;
    // Both functions fit in a single 3-input LUT. The smaller expression
    // removes one input dependence but does not necessarily save a LUT.
endmodule
