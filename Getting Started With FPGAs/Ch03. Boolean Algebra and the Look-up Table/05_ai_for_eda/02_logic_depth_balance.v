// Another AI/EDA rewrite candidate: balance an associative reduction.
// A chain of seven conceptual AND stages can be expressed as a tree of
// three stages. Both perform the same eight-input reduction.
// These structures may map identically after synthesis; actual LUT count,
// delay and power require measurement. No AI model is embedded in the RTL.
module ch03_logic_depth_balance (
    input wire [7:0] data,
    output wire y_chain, y_tree
);
    wire [6:0] chain;
    wire [3:0] pair_and;
    wire [1:0] group_and;
    assign chain[0] = data[0] & data[1];
    assign chain[1] = chain[0] & data[2];
    assign chain[2] = chain[1] & data[3];
    assign chain[3] = chain[2] & data[4];
    assign chain[4] = chain[3] & data[5];
    assign chain[5] = chain[4] & data[6];
    assign chain[6] = chain[5] & data[7];
    assign y_chain = chain[6];

    assign pair_and[0] = data[0] & data[1];
    assign pair_and[1] = data[2] & data[3];
    assign pair_and[2] = data[4] & data[5];
    assign pair_and[3] = data[6] & data[7];
    assign group_and[0] = pair_and[0] & pair_and[1];
    assign group_and[1] = pair_and[2] & pair_and[3];
    assign y_tree = group_and[0] & group_and[1];
endmodule
