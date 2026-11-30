// Minimal defensive streaming pattern matcher: one ordered byte stream.
// Matches the harmless ASCII marker "TEST" (54 45 53 54 hex).
// Demonstrates a DPI building block, not an IDS/IPS or a complete parser.
// valid=0 means no byte is accepted. start_of_stream clears prior history
// and may coincide with the first valid byte of a new stream.
// No TCP reassembly, TLS decryption, normalization or flow tracking here.
// Input is assumed to be an authorized, ordered plaintext byte stream.
module ch03_stream_pattern_matcher (
    input wire clk, rst, start_of_stream, valid,
    input wire [7:0] data,
    output reg match_pulse
);
    localparam [31:0] MARKER = 32'h54455354;
    reg [23:0] history;
    reg [1:0] seen; // Saturates at three previous accepted bytes.
    always @(posedge clk) begin
        if (rst) begin
            history <= 24'd0;
            seen <= 2'd0;
            match_pulse <= 1'b0;
        end else begin
            match_pulse <= 1'b0;
            if (start_of_stream) begin
                history <= valid ? {16'd0,data} : 24'd0;
                seen <= valid ? 2'd1 : 2'd0;
            end else if (valid) begin
                if ((seen == 2'd3) && ({history,data} == MARKER))
                    match_pulse <= 1'b1;
                history <= {history[15:0],data};
                if (seen != 2'd3)
                    seen <= seen + 2'd1;
            end
        end
    end
    // A pulse reports a completed match. It does not stop or buffer traffic.
    // An inline prevention system must avoid forwarding unapproved data.
endmodule
