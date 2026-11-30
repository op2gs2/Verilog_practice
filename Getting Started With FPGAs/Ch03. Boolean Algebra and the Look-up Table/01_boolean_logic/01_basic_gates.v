// Basic Boolean operators and logic gates (Verilog-2001).
// A gate performs a Boolean function; two inputs are not a universal limit.
// All assignments here describe concurrent combinational logic.
module ch03_basic_gates (
    input  wire a, b, c, d,
    output wire y_and, y_or, y_not, y_xor,
    output wire y_nand, y_nor, y_xnor,
    output wire y_and3, y_nand4, y_ao21, y_aoi21, y_oai21
);
    assign y_and   = a & b;
    assign y_or    = a | b;
    assign y_not   = ~a;
    assign y_xor   = a ^ b;
    assign y_nand  = ~(a & b);
    assign y_nor   = ~(a | b);
    assign y_xnor  = ~(a ^ b);

    // Standard-cell libraries may contain multi-input and complex gates.
    // These names describe functions, not guaranteed physical cell mappings.
    assign y_and3  = a & b & c;
    assign y_nand4 = ~(a & b & c & d);
    assign y_ao21  = (a & b) | c;
    assign y_aoi21 = ~((a & b) | c);
    assign y_oai21 = ~((a | b) & c);
endmodule
