`timescale 1ns/1ps
// 이 장의 핵심 예제다. README의 시간표와 함께 읽는다.
// 테스트벤치가 접점 튀김을 재현하고 DUT가 상태 변경 여부를 결정한다.
// 테스트벤치는 noisy에 입력을 주고 DUT가 구동하는 clean을 관찰한다.
module ch05_debounce_trace_tb;
    reg clk = 1'b0;
    reg reset = 1'b1;
    reg noisy = 1'b0;
    wire clean;
    integer errors;

    // 시간별 동작과 경계값을 검사할 때 같은 회로를 사용한다.
    ch05_debounce_filter #(.DEBOUNCE_LIMIT(4)) uut (
        .clk(clk), .reset(reset), .noisy(noisy), .clean(clean)
    );

    always #5 clk = ~clk;

    // 검사기는 명세에 따른 기대 출력과 실제 출력만 비교한다.
    // uut.r_Count는 원인 분석용으로 출력하며 통과 여부에는 영향을 주지 않는다.
    task observe;
        input expected;
        begin
            @(posedge clk);
            #1; // 논블로킹 할당으로 예약한 레지스터 갱신이 끝난 뒤 확인한다.
            $display("%0d ns: 리셋=%b 입력=%b 카운터=%0d 출력=%b 기대값=%b",
                     $time, reset, noisy, uut.r_Count, clean, expected);
            if (clean !== expected) begin
                errors = errors + 1;
                $display("%0d ns 검사 실패", $time);
            end
        end
    endtask

    // 한 번 호출할 때 하강 에지에서 입력 한 개를 전달한다.
    // 다음 상승 에지를 기다린 뒤 1 ns 후에 결과를 검사한다.
    task drive_and_check;
        input level;
        input expected;
        begin
            @(negedge clk);
            reset = 1'b0;
            noisy = level;
            observe(expected);
        end
    endtask

    initial begin
        errors = 0;
        $dumpfile("debounce_trace.vcd");
        $dumpvars(0, ch05_debounce_trace_tb);

        observe(0);             // 5 ns에 리셋으로 두 레지스터를 초기화한다.
        // 인수 순서: 입력 noisy, 출력 clean의 기대값
        drive_and_check(1, 0);  // 15 ns에 처음으로 1을 확인한다.
        drive_and_check(0, 0);  // 25 ns에 입력이 복귀해 진행 중이던 카운트를 취소한다.
        drive_and_check(1, 0);  // 35 ns에 다시 시작한다. 카운터는 1이다.
        drive_and_check(1, 0);  // 45 ns에 카운터가 2가 된다.
        drive_and_check(1, 0);  // 55 ns에 카운터는 3이고 출력은 아직 0이다.
        drive_and_check(1, 1);  // 65 ns에 네 번째 1을 확인하고 출력을 바꾼 뒤 카운터를 지운다.
        drive_and_check(1, 1);  // 75 ns에도 1이 유지되어 추가 상태 변화가 없다.
        drive_and_check(0, 1);  // 85 ns에 첫 번째 0을 확인한다.
        drive_and_check(0, 1);  // 95 ns에 두 번째 0을 확인한다.
        drive_and_check(0, 1);  // 105 ns에 세 번째 0을 확인한다.
        drive_and_check(0, 0);  // 115 ns에 네 번째 0을 확인하고 버튼을 놓은 상태로 확정한다.

        if (errors == 0)
            $display("시간별 검사: 12건 모두 통과");
        else
            $display("시간별 검사: 실패 건수 = %0d", errors);
        $finish;
    end
endmodule
