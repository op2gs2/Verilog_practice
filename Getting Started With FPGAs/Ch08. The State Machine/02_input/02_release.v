module release_event(input clk, rst, input [3:0] buttons,
                     output reg valid, output reg [1:0] id);
    reg [3:0] previous;
    wire [3:0] falling = previous & ~buttons;
    always @(posedge clk) begin
        if (rst) begin
            previous <= 0; valid <= 0; id <= 0;
        end else begin
            previous <= buttons;
            valid <= |falling;
            // Lowest switch number wins on simultaneous releases.
            if (falling[0]) id <= 0;
            else if (falling[1]) id <= 1;
            else if (falling[2]) id <= 2;
            else if (falling[3]) id <= 3;
            else id <= 0; // Ignore id when valid is low.
        end
    end
endmodule
