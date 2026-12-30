`timescale 1ns/1ps
// 테스트벤치가 클럭을 생성하고 데이터와 리셋을 구동한다.
// 출력이 바뀌는 시점은 D 플립플롭의 동작에 따라 결정된다.
module ch05_dff_tb;
    reg clk = 1'b0;
    reg reset = 1'b1;
    reg d = 1'b0;
    wire q;
    integer errors;

    ch05_dff uut (.clk(clk), .reset(reset), .d(d), .q(q));

    // 클럭 생성 블록과 입력을 변경하는 블록은 병행해서 실행된다.
    // 반주기가 5 ns이므로 상승 에지는 5, 15, 25 ns 순서로 발생한다.
    always #5 clk = ~clk;

    task check_q;
        input expected;
        begin
            if (q !== expected) begin
                errors = errors + 1;
                $display("%0d ns 검사 실패: 기대값=%b q=%b", $time, expected, q);
            end
        end
    endtask

    initial begin
        errors = 0;
        $dumpfile("dff.vcd");
        $dumpvars(0, ch05_dff_tb);

        @(posedge clk);  // 5 ns에 리셋을 샘플링한다.
        #1 check_q(0);

        @(negedge clk);  // 10 ns에 입력만 변경한다.
        reset = 0;
        d = 1;
        #1 check_q(0);   // 11 ns에는 q가 이전 값 0을 유지한다.

        @(posedge clk);  // 15 ns에 DUT가 d = 1을 샘플링한다.
        #1 check_q(1);   // 16 ns에 갱신된 출력을 읽는다.

        @(negedge clk);  // 20 ns에 데이터를 0으로 내리고 같은 과정을 반복한다.
        d = 0;
        #1 check_q(1);
        @(posedge clk);
        #1 check_q(0);

        if (errors == 0)
            $display("D 플립플롭: 모든 검사 통과");
        else
            $display("D 플립플롭: 실패 건수 = %0d", errors);
        $finish;
    end
endmodule
