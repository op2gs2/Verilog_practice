// sw must already be synchronized and debounced. High means pressed.
// Use the system clock for both registers. Never use sw as a clock.
module ch04_led_toggle (
    input wire clk, reset, sw,
    output reg led
);
    reg prev_sw;
    wire released;
    // This combinational condition is sampled at the rising clock edge.
    assign released = prev_sw & ~sw;

    always @(posedge clk) begin
        if (reset) begin
            prev_sw <= 1'b0;
            led <= 1'b0;
        end else begin
            prev_sw <= sw;
            // At the detection edge, prev_sw still holds the last sample.
            // Holding sw low cannot toggle the LED a second time.
            if (released)
                led <= ~led;
        end
    end
endmodule
