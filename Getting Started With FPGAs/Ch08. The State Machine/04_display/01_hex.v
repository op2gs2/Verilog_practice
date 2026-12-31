module hex_display(input clk, input [3:0] value, output reg [6:0] segments);
    // Active-high ABCDEFG. The board wrapper handles inversion.
    always @(posedge clk)
        case (value)
            4'h0: segments <= 7'h7e;
            4'h1: segments <= 7'h30;
            4'h2: segments <= 7'h6d;
            4'h3: segments <= 7'h79;
            4'h4: segments <= 7'h33;
            4'h5: segments <= 7'h5b;
            4'h6: segments <= 7'h5f;
            4'h7: segments <= 7'h70;
            4'h8: segments <= 7'h7f;
            4'h9: segments <= 7'h7b;
            4'ha: segments <= 7'h77;
            4'hb: segments <= 7'h1f;
            4'hc: segments <= 7'h4e;
            4'hd: segments <= 7'h3d;
            4'he: segments <= 7'h4f;
            4'hf: segments <= 7'h47;
            default: segments <= 0;
        endcase
endmodule
