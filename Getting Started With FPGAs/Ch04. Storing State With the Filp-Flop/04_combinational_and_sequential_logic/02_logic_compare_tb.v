`timescale 1ns/1ps
module ch04_logic_compare_tb;
    reg clk, a, b;
    wire direct_y, procedural_y, registered_y, q;
    integer errors;
    ch04_logic dut (.clk(clk), .a(a), .b(b), .direct_y(direct_y),
                    .procedural_y(procedural_y), .registered_y(registered_y));
    ch04_latch_example latch_dut (.en(a), .d(b), .q(q));

    // Sample one nanosecond after each event to avoid scheduling races.
    task check_outputs;
        input [3:0] expected;
        reg [3:0] actual;
        begin
            actual = {direct_y, procedural_y, registered_y, q};
            if (actual !== expected) begin
                errors = errors + 1;
                $display("FAIL time=%t actual=%b expected=%b", $time, actual, expected);
            end
        end
    endtask

    initial begin
        errors = 0;
        clk = 0; a = 1; b = 0;
        #5 clk = 1;
        #1 check_outputs(4'b0000);
        #2 b = 1;
        #1 check_outputs(4'b1101);
        #1 clk = 0;
        #5 clk = 1;
        #1 check_outputs(4'b1111);
        #2 a = 0;
        #1 check_outputs(4'b0011);
        #1 clk = 0;
        #5 clk = 1;
        #1 check_outputs(4'b0001);
        if (errors == 0) $display("PASS: 5 checks");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
