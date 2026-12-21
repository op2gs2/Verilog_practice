// Teaching example only. Equal consecutive IDs can be normal traffic.
// Each valid edge accepts one packet. Invalid cycles preserve history.
// alert reports the comparison AFTER the accepting edge for one cycle.
module ch04_apid (
    input wire clk, reset, packet_valid,
    input wire [10:0] apid,
    output reg alert
);
    reg [10:0] previous;
    reg have_previous;

    always @(posedge clk) begin
        if (reset) begin
            previous <= 11'd0;
            have_previous <= 1'b0;
            alert <= 1'b0;
        end else begin
            // Evaluate against the old ID before committing the new ID.
            // The history flag prevents a false match on the first ID zero.
            alert <= packet_valid && have_previous && (apid == previous);
            if (packet_valid) begin
                previous <= apid;
                have_previous <= 1'b1;
            end
            // Consecutive matches may keep alert high across several edges.
        end
    end
endmodule
