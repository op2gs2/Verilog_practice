// Quine-McCluskey tabulation method (worked example, not a runtime engine).
// Step 1: Group minterms by the number of ones in their binary encoding.
//   Group 0: 000
//   Group 1: 001, 010
//   Group 2: 011, 101
//   Group 3: 111
// Step 2: Combine terms differing in exactly one fixed bit.
//   000 + 001 -> 00-    000 + 010 -> 0-0
//   001 + 011 -> 0-1    001 + 101 -> -01
//   010 + 011 -> 01-    011 + 111 -> -11
//   101 + 111 -> 1-1
// Step 3: Combine terms with identical dash positions and one differing bit.
//   00- + 01- -> 0--    0-0 + 0-1 -> 0--
//   0-1 + 1-1 -> --1    -01 + -11 -> --1
// A dash means the variable is absent from that product term, NOT Verilog X.
// Step 4: Prime implicant chart (unique coverage makes both essential).
//                m0 m1 m2 m3 m5 m7
//   0-- (~A)      X  X  X  X  .  .
//   --1 ( C)      .  X  .  X  X  X
// Step 5: Select a minimum cover. More complicated charts may need Petrick's
// method or another exact covering algorithm. Q-M minimizes two-level logic
// under a selected cost metric, not necessarily physical PPA or LUT count.
module ch03_quine_mccluskey (
    input wire a, b, c,
    output reg y_truth_table,
    output wire y_minimized
);
    always @* begin
        case ({a,b,c})
            3'd0, 3'd1, 3'd2, 3'd3, 3'd5, 3'd7: y_truth_table = 1'b1;
            3'd4, 3'd6: y_truth_table = 1'b0;
            default: y_truth_table = 1'bx; // Unknown simulation input.
        endcase
    end
    assign y_minimized = ~a | c;
endmodule
