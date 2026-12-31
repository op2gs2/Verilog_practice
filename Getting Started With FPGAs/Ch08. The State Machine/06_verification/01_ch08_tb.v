`timescale 1ns/1ps
module ch08_tb;
    reg clk, rst, coin, push;
    reg [3:0] switches;
    wire a,b;
    wire [3:0] leds;
    wire [6:0] seg;
    integer errors, s, x;
    reg [3:0] first, second;
    always #5 clk = ~clk;
    turnstile_single one(clk,rst,coin,push,a);
    turnstile_two two(clk,rst,coin,push,b);
    memory_top #(.FILTER(2), .PHASE(3), .LIMIT(2)) dut(clk,rst,switches,leds,seg);

    task check;
        input ok;
        input [8*60-1:0] label;
        begin
            if (ok !== 1'b1) begin
                errors = errors+1;
                $display("FAIL %0t %0s", $time,label);
            end
        end
    endtask

    // Sample at the falling clock edge, after nonblocking updates.
    task key;
        input [3:0] mask;
        begin
            switches = mask;
            repeat (8) @(negedge clk);
            switches = 0;
            repeat (6) @(negedge clk);
        end
    endtask

    initial begin
        #20000;
        $display("FAIL timeout");
        $finish;
    end

    initial begin
        clk=0; errors=0; switches=0; rst=1; coin=0; push=0;
        repeat (2) @(negedge clk);
        check(a && b, "reset locks both gates");
        rst=0;
        // Visit both initial states for all four combinations.
        for (s=0; s<2; s=s+1)
            for (x=0; x<4; x=x+1) begin
                coin=s[0]; push=!s[0];
                @(negedge clk);
                check(a==!s[0] && b==!s[0], "prepare state");
                coin=x[1]; push=x[0];
                @(negedge clk);
                check(a==b && a==(s[0] ? push : !coin), "transition");
            end
        coin=0; push=0;
        // One raw sample cannot pass a two-sample filter.
        switches=4; @(negedge clk); switches=0;
        repeat (6) begin
            @(negedge clk);
            check(!dut.valid && dut.buttons==0, "reject bounce");
        end
        key(3);
        check(dut.game.state==1 && leds==0, "start in OFF");
        repeat (3) @(negedge clk);
        first=leds;
        check(first==1 || first==2 || first==4 || first==8, "one LED");
        repeat (2) @(negedge clk);
        check(leds==first, "hold symbol");
        @(negedge clk);
        check(dut.game.state==3, "wait for first answer");
        key(first);
        check(dut.game.state==4, "increment state");
        @(negedge clk);
        check(dut.score==1, "first point");
        repeat (3) @(negedge clk);
        check(leds==first, "repeat first symbol");
        repeat (6) @(negedge clk);
        second=leds;
        check(second==1 || second==2 || second==4 || second==8, "second LED");
        repeat (3) @(negedge clk);
        key(first);
        check(dut.game.idx==1 && dut.game.state==3, "partial match");
        key(second);
        repeat (3) @(negedge clk);
        check(dut.score==10 && seg==7'h08, "win A");
        key(3);
        repeat (3) @(negedge clk);
        first=leds;
        repeat (3) @(negedge clk);
        key(first==1 ? 4'd2 : 4'd1);
        repeat (2) @(negedge clk);
        check(dut.score==15 && seg==7'h38, "loss F");
        if (errors==0) $display("PASS Ch08");
        else $display("FAIL errors=%0d",errors);
        $finish;
    end
endmodule
