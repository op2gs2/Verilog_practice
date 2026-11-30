// Conceptual implementation of a 3-input LUT using a MUX tree.
// An SRAM-based FPGA LUT normally stores configuration bits and selects
// one bit with multiplexing circuitry. This is an abstract teaching model.
// The config input is exposed for illustration; it is NOT a bitstream port.
module ch03_lut_mux_tree (
    input wire [7:0] config_bits,
    input wire [2:0] addr,
    output wire y
);
    wire [3:0] stage0;
    wire [1:0] stage1;

    // Level 1 selects between adjacent truth-table entries.
    assign stage0[0] = addr[0] ? config_bits[1] : config_bits[0];
    assign stage0[1] = addr[0] ? config_bits[3] : config_bits[2];
    assign stage0[2] = addr[0] ? config_bits[5] : config_bits[4];
    assign stage0[3] = addr[0] ? config_bits[7] : config_bits[6];
    // Levels 2 and 3 narrow the selection down to one bit.
    assign stage1[0] = addr[1] ? stage0[1] : stage0[0];
    assign stage1[1] = addr[1] ? stage0[3] : stage0[2];
    assign y = addr[2] ? stage1[1] : stage1[0];
endmodule
