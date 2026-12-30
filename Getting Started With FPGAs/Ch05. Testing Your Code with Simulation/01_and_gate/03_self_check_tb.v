`timescale 1ns/1ps

// 자가 검증 테스트벤치는 실제 출력과 기대값을 자동으로 비교한다.
// 이 예제는 순수 Verilog의 조건문을 사용한다.

module ch05_and_gate_self_check_tb;

    reg a, b;
    wire y;
    integer errors;

    ch05_and_gate uut (.a(a), .b(b), .y(y));

    // 반복되는 입력 생성과 결과 검사를 하나의 task로 묶는다.
    // 기대값은 DUT와 별도로 정의한 진리표에서 가져온다.
    task check;
        input test_a;
        input test_b;
        input expected;
        begin
            a = test_a;
            b = test_b;
            #10;
            // !== 연산은 비교 결과를 항상 0 또는 1로 반환한다.
            // 기대값이 0이나 1이면 실제 출력의 X와 Z도 검출할 수 있다.
            if (y !== expected) begin
                errors = errors + 1;
                $display("실패: a=%b b=%b 기대값=%b 실제값=%b",
                         a, b, expected, y);
            end
            else
                $display("통과: a=%b b=%b y=%b", a, b, y);
        end
    endtask

    initial begin
        errors = 0;
        check(1'b0, 1'b0, 1'b0);
        check(1'b0, 1'b1, 1'b0);
        check(1'b1, 1'b0, 1'b0);
        check(1'b1, 1'b1, 1'b1);

        if (errors == 0)
            $display("AND 게이트: 모든 검사 통과");
        else
            $display("AND 게이트: 실패 건수 = %0d", errors);

        // 검사 결과는 시뮬레이터의 출력 메시지로 확인한다.
        // $finish만으로는 실패 시 프로세스가 0이 아닌 종료 코드를 반환한다고 보장할 수 없다.
        $finish;
    end
endmodule
