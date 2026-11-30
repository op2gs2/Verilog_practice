// Educational model of a single-output K-input look-up table (LUT).
// The LUT is a truth table: K input bits select one of 2**K stored bits.
// INIT[0] is selected when addr is zero; INIT is a compile-time parameter.
// Keep K small and positive. Real FPGA LUT sizes are device-specific.
// This behavioral model is not a vendor primitive or a writable memory.
module ch03_generic_lut #(
    parameter K = 3,
    parameter [(2**K)-1:0] INIT = 8'hEA
)(
    input  wire [K-1:0] addr,
    output wire y
);
    assign y = INIT[addr];
endmodule

// Example: Y = (A AND B) OR C.
// Address = {a,b,c}, where a is the most significant address bit.
// Address: 000 001 010 011 100 101 110 111
// Output:    0   1   0   1   0   1   1   1
// INIT is written in descending bit order: 11101010 = 8'hEA.
module ch03_lut_truth_table (
    input wire a, b, c,
    output wire y_lut, y_expression
);
    ch03_generic_lut #(.K(3), .INIT(8'hEA)) lut_inst (
        .addr({a,b,c}), .y(y_lut)
    );
    assign y_expression = (a & b) | c;
endmodule
