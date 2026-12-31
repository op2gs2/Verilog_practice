module phase_timer #(parameter N = 6250000)
    (input clk, rst, enable, output tick);
    localparam W = N > 1 ? $clog2(N) : 1;
    localparam integer TERMINAL = N-1;
    localparam [W-1:0] LAST = TERMINAL[W-1:0];
    reg [W-1:0] count;
    // Use a clock enable, not a generated clock. Each phase lasts N cycles.
    assign tick = enable && (count == LAST);
    always @(posedge clk)
        if (rst || !enable || tick) count <= 0;
        else count <= count + 1'b1;
endmodule
