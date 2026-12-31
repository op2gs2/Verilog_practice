module turnstile_single(input clk, reset, coin, push, output locked);
    localparam LOCKED = 1'b0, OPEN = 1'b1;
    reg state;

    // Asynchronous assertion takes priority over normal transitions.
    always @(posedge clk or posedge reset) begin
        if (reset) state <= LOCKED;
        else case (state)
            LOCKED: if (coin) state <= OPEN;
            OPEN:   if (push) state <= LOCKED;
            default: state <= LOCKED;
        endcase
        // No assignment on a clock edge means the flip-flop holds.
    end
    assign locked = (state == LOCKED);
endmodule
