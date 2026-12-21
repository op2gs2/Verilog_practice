// Synchronous reset seeds the pair with distinct values.
module ch04_swap (
    input wire clk, reset,
    output reg a, b
);
    always @(posedge clk) begin
        if (reset) begin
            a <= 1'b0;
            b <= 1'b1;
        end else begin
            a <= b;
            // The pending update to a is invisible to this expression.
            b <= a;
        end
    end
endmodule
