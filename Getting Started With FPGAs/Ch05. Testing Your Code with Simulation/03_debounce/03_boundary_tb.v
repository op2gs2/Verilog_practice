`timescale 1ns/1ps

// 임계값을 바꿀 수 있는 필터의 명세 기반 경계값 검사다.
// 기대 출력은 명세에 정의한 경계 조건에서 결정한다.
// 검사기가 DUT의 카운터 알고리즘을 그대로 복제하지 않도록 한다.
// 여러 임계값에 대해 이 보조 모듈의 인스턴스를 각각 생성한다.

module ch05_debounce_case #(
    parameter integer LIMIT = 4
)(
    output reg done,
    output reg [31:0] errors
);

    reg clk = 1'b0;
    reg reset = 1'b1;
    reg noisy = 1'b0;
    wire clean;

    always #5 clk = ~clk;

    ch05_debounce_filter #(
        .DEBOUNCE_LIMIT(LIMIT)
    ) uut (
        .clk(clk), .reset(reset), .noisy(noisy), .clean(clean)
    );

    task check_output;
        input expected;
        input [8*48-1:0] test_name;
        begin
            // 레지스터 갱신 후 검사하며 X와 Z도 실패로 처리한다.
            if (clean !== expected) begin
                errors = errors + 1;
                $display("실패: 임계값=%0d 항목=%0s 기대값=%b 실제값=%b 시각=%0t",
                         LIMIT, test_name, expected, clean, $time);
            end
        end
    endtask

    task sample;
        input value;
        input expected;
        input [8*48-1:0] test_name;
        begin
            // 하강 에지에서 입력을 바꾸고 DUT는 상승 에지에서 읽는다.
            @(negedge clk);
            reset = 1'b0;
            noisy = value;
            @(posedge clk);
            #1;
            check_output(expected, test_name);
        end
    endtask

    task apply_reset;
        begin
            @(negedge clk);
            reset = 1'b1;
            noisy = 1'b0;
            @(posedge clk);
            #1;
            check_output(1'b0, "리셋");
        end
    endtask

    initial begin
        done = 1'b0;
        errors = 0;
        apply_reset;

        // 기존 상태와 다른 입력이 N-1회 이어져도 출력은 유지되어야 한다.
        // 입력이 기존 상태로 돌아오면 진행 중인 카운트를 취소해야 한다.
        // N이 1이면 N-1회에 해당하는 입력 구간은 생략한다.
        if (LIMIT > 1) begin
            repeat (LIMIT-1)
                sample(1'b1, 1'b0, "짧은 고레벨");
            sample(1'b0, 1'b0, "고레벨 취소");
        end

        // 정확히 N회 연속으로 1을 확인하면 출력이 바뀌어야 한다.
        // N+1번째 샘플에서도 확정된 상태를 유지해야 한다.
        repeat (LIMIT-1)
            sample(1'b1, 1'b0, "임계값 전 고레벨");
        sample(1'b1, 1'b1, "고레벨 확정");
        sample(1'b1, 1'b1, "고레벨 유지");

        // 반대 방향인 1에서 0으로의 변화도 확인한다.
        if (LIMIT > 1) begin
            repeat (LIMIT-1)
                sample(1'b0, 1'b1, "짧은 저레벨");
            sample(1'b1, 1'b1, "저레벨 취소");
        end

        repeat (LIMIT-1)
            sample(1'b0, 1'b1, "임계값 전 저레벨");
        sample(1'b0, 1'b0, "저레벨 확정");
        sample(1'b0, 1'b0, "저레벨 유지");

        // 출력이 1로 확정된 상태에서도 리셋하면 초기 상태가 복원되어야 한다.
        repeat (LIMIT-1)
            sample(1'b1, 1'b0, "리셋 전 고레벨");
        sample(1'b1, 1'b1, "리셋 전 고레벨 확정");
        apply_reset;

        if (errors == 0)
            $display("디바운싱 임계값=%0d: 모든 검사 통과", LIMIT);
        else
            $display("디바운싱 임계값=%0d: 실패 건수=%0d", LIMIT, errors);

        done = 1'b1;
    end
endmodule

// 최상위 테스트벤치에서 세 가지 임계값에 같은 검사를 적용한다.
// 각 검사는 병행해서 진행되며 외부 포트는 필요하지 않다.
module ch05_debounce_self_check_tb;
    wire done1, done4, done20;
    wire [31:0] errors1, errors4, errors20;

    ch05_debounce_case #(.LIMIT(1)) case1 (
        .done(done1), .errors(errors1)
    );
    ch05_debounce_case #(.LIMIT(4)) case4 (
        .done(done4), .errors(errors4)
    );
    ch05_debounce_case #(.LIMIT(20)) case20 (
        .done(done20), .errors(errors20)
    );

    initial begin
        wait (done1 && done4 && done20);
        #1;
        if ((errors1 + errors4 + errors20) == 0)
            $display("디바운싱: 모든 파라미터 검사 통과");
        else
            $display("디바운싱: 총 실패 건수=%0d",
                     errors1 + errors4 + errors20);
        $finish;
    end
endmodule
