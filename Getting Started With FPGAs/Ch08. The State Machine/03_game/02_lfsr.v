module pattern_source(input clk, rst, output reg [21:0] data);
    // Free-running teaching example. XOR feedback needs a nonzero seed.
    always @(posedge clk)
        if (rst) data <= 22'h13579b;
        else data <= {data[20:0], data[21] ^ data[20]};
endmodule
