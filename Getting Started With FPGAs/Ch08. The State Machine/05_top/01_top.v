module memory_top #(parameter FILTER=250000, PHASE=6250000, LIMIT=7)
    (input clk, rst, input [3:0] switches, output [3:0] leds,
     output [6:0] segments_n);
    wire [3:0] buttons, score;
    wire [6:0] segments;
    wire [21:0] data;
    wire valid;
    wire [1:0] id;
    genvar i;
    generate
        for (i=0; i<4; i=i+1) begin : filters
            button_filter #(.N(FILTER)) filter_i(
                .clk(clk), .rst(rst), .raw(switches[i]), .level(buttons[i]));
        end
    endgenerate
    release_event events(.clk(clk), .rst(rst), .buttons(buttons),
                         .valid(valid), .id(id));
    pattern_source source(.clk(clk), .rst(rst), .data(data));
    game_controller #(.LIMIT(LIMIT), .PHASE(PHASE)) game(
        .clk(clk), .rst(rst), .buttons(buttons), .valid(valid),
        .id(id), .random_word(data), .leds(leds), .score(score));
    hex_display display(.clk(clk), .value(score), .segments(segments));
    assign segments_n = ~segments;
endmodule
