// 카운터의 순환과 유지 검증
// 3비트 카운터가 0부터 7까지 센 후 0으로 돌아오는지 확인한다. 정지 구간과 클록 사이의 리셋도 검사한다.

`timescale 1ns/1ps

module tb_counter;
    reg clk;
    reg rst_n;
    reg enable;
    wire [2:0] count;
    integer i;
    integer errors;

    parameterized_counter #(.WIDTH(3)) u_counter (
        .clk(clk), .rst_n(rst_n), .enable(enable), .count(count)
    );

    // 5 ns마다 반전해 주기 10 ns의 클록을 만든다.
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        // 비동기 리셋은 클록 에지 사이에도 동작한다.
        rst_n = 0;
        enable = 0;
        errors = 0;
        #1;
        if (count !== 3'd0) begin
            errors = errors + 1;
            $display("ERROR: reset count=%0d", count);
        end

        // 입력 변경과 샘플링이 겹치지 않게 하강 에지를 이용한다.
        @(negedge clk);
        rst_n = 1;
        enable = 1;

        for (i = 1; i <= 8; i = i + 1) begin
            // 이번 주기의 카운터 갱신을 기다린다.
            @(posedge clk);
            // 논블로킹 대입이 반영된 후 값을 비교한다.
            #1;
            if (count !== (i % 8)) begin
                errors = errors + 1;
                $display("ERROR: tick=%0d count=%0d expected=%0d",
                         i, count, i % 8);
            end
        end

        @(negedge clk);
        enable = 0;
        repeat (2) begin
            @(posedge clk);
            #1;
            if (count !== 3'd0) begin
                errors = errors + 1;
                $display("ERROR: disabled counter changed to %0d", count);
            end
        end

        @(negedge clk);
        enable = 1;
        @(posedge clk); #1;
        rst_n = 0;
        #1;
        if (count !== 3'd0) begin
            errors = errors + 1;
            $display("ERROR: async reset did not clear count");
        end

        if (errors == 0)
            $display("TEST PASS: parameterized_counter");
        else
            $display("TEST FAIL: parameterized_counter errors=%0d", errors);
        $finish;
    end
endmodule
