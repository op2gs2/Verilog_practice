module game_controller #(parameter LIMIT = 7, PHASE = 6250000)
    (input clk, rst, input [3:0] buttons, input valid, input [1:0] id,
     input [21:0] random_word, output [3:0] leds, output reg [3:0] score);
    // Supported LIMIT range is 1..11. Index zero is the first symbol.
    localparam START=3'd0, OFF=3'd1, SHOW=3'd2, WAIT_INPUT=3'd3,
               INC=3'd4, LOST=3'd5, WON=3'd6;
    localparam W = LIMIT > 1 ? $clog2(LIMIT) : 1;
    reg [2:0] state;
    reg [W-1:0] idx;
    wire [3:0] position = {{(4-W){1'b0}},idx};
    reg [1:0] pattern [0:10];
    wire [1:0] symbol = pattern[position];
    wire restart = &buttons[1:0];
    wire tick;
    integer k;

    phase_timer #(.N(PHASE)) timer(
        .clk(clk), .rst(rst || restart),
        .enable(state == OFF || state == SHOW), .tick(tick));
    // Keep the displayed sequence independent of early key presses.
    assign leds = (state == SHOW) ? (4'b0001 << symbol) :
                  (state == WAIT_INPUT) ? buttons : 4'b0000;

    // Capture all eleven pairs on the same edge, including the exit from START.
    always @(posedge clk)
        if (state == START)
            for (k=0; k<11; k=k+1)
                pattern[k] <= random_word[2*k +: 2];

    always @(posedge clk) begin
        if (rst || restart) begin
            state <= START; score <= 0; idx <= 0;
        end else case (state)
            START: if (buttons[1:0] == 0 && valid) begin
                score <= 0; idx <= 0; state <= OFF;
            end
            OFF: if (tick) state <= SHOW;
            SHOW: if (tick) begin
                if (position == score) begin
                    idx <= 0; state <= WAIT_INPUT;
                end else begin
                    idx <= idx + 1'b1; state <= OFF;
                end
            end
            WAIT_INPUT: if (valid) begin
                if (symbol != id) state <= LOST;
                else if (position == score) begin
                    idx <= 0; state <= INC;
                end else idx <= idx + 1'b1;
            end
            INC: begin
                // This comparison reads the old score.
                score <= score + 1'b1;
                state <= (score == LIMIT-1) ? WON : OFF;
            end
            WON: score <= 4'hA;
            LOST: score <= 4'hF;
            default: state <= START;
        endcase
    end
endmodule
