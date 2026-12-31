module turnstile_two(input clk, reset, coin, push, output locked);
    localparam LOCKED = 1'b0, OPEN = 1'b1;
    reg state, next_state;

    always @(posedge clk or posedge reset)
        if (reset) state <= LOCKED;
        else state <= next_state;

    // Drive D on every path. Only state needs a flip-flop.
    always @(*) begin
        next_state = state;
        case (state)
            LOCKED: if (coin) next_state = OPEN;
            OPEN:   if (push) next_state = LOCKED;
            default: next_state = LOCKED;
        endcase
    end
    assign locked = (state == LOCKED);
endmodule
