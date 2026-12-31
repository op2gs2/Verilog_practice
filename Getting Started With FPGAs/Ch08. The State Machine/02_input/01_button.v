module button_filter #(parameter N = 250000)
    (input clk, rst, raw, output reg level);
    localparam W = N > 1 ? $clog2(N) : 1;
    localparam integer TERMINAL = N-1;
    localparam [W-1:0] LAST = TERMINAL[W-1:0];
    reg meta, sync;
    reg [W-1:0] count;
    always @(posedge clk) begin
        if (rst) begin
            meta <= 0; sync <= 0; level <= 0; count <= 0;
        end else begin
            // Only the second stage feeds the stability counter.
            meta <= raw;
            sync <= meta;
            if (sync == level) count <= 0;
            else if (count == LAST) begin
                level <= sync;
                count <= 0;
            end else count <= count + 1'b1;
        end
    end
endmodule
