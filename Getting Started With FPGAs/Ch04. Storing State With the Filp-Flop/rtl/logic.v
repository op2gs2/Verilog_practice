// Compare three descriptions of AND. Only the last stores a sample.
module ch04_logic (
    input wire clk, a, b,
    output wire direct_y,
    output reg procedural_y, registered_y
);
    assign direct_y = a & b;

    // Every path assigns a value. The reg declaration permits procedural
    // assignment but implies no storage here.
    always @(*) begin
        procedural_y = a & b;
    end

    // The same Boolean function now feeds an edge-triggered register.
    always @(posedge clk) begin
        registered_y <= a & b;
    end
endmodule

// Intentional counterexample for reading. Expect a latch warning.
// With en high, q follows d. With en low, q keeps its last value.
module ch04_latch_example (
    input wire en, d,
    output reg q
);
    always @(*) begin
        if (en)
            q = d;
    end
    // If disabled must mean zero, use a complete combinational assignment
    // such as q = en ? d : 1'b0; inside the block instead.
endmodule
