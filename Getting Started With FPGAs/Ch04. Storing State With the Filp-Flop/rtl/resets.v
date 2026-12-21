// Both resets are active high. Observe a pulse entirely between edges.
module ch04_resets (
    input wire clk, reset, d,
    output reg sync_q, async_q
);
    always @(posedge clk) begin
        if (reset)
            sync_q <= 1'b0;
        else
            sync_q <= d;
    end

    // Rising reset alone can clear async_q even with a stopped clock.
    // In hardware, ensure reset release meets recovery/removal timing.
    always @(posedge clk or posedge reset) begin
        if (reset)
            async_q <= 1'b0;
        else
            async_q <= d;
    end
endmodule
