`timescale 1ns/1ps

// 선택 통합 실습은 동기화, 디바운싱, LED 반전 순으로 진행된다.
// 디지털 시뮬레이션에서는 아날로그 준안정 현상을 모델링하지 않는다.
// 임계값을 작게 설정하면 짧은 시뮬레이션에서도 단계별 지연을 확인할 수 있다.

module ch05_debounce_project_top_tb;
    reg clk = 1'b0;
    reg reset = 1'b1;
    reg raw_switch = 1'b0;
    wire led;
    integer errors;

    ch05_debounce_project_top #(.DEBOUNCE_LIMIT(4)) uut (
        .clk(clk), .reset(reset), .raw_switch(raw_switch), .led(led)
    );

    always #5 clk = ~clk;

    task wait_edges;
        input integer number_of_edges;
        begin
            repeat (number_of_edges) @(posedge clk);
            #1;
        end
    endtask

    task check;
        input expected_clean;
        input expected_led;
        input [8*48-1:0] test_name;
        begin
            // LED 외에 하위 모듈의 내부 배선도 관찰한다.
            // DUT 외부에는 클럭, 리셋, 스위치, LED 포트만 필요하다.
            if (uut.debounced_switch !== expected_clean ||
                led !== expected_led) begin
                errors = errors + 1;
                $display("실패: %0s 필터 출력=%b LED=%b", test_name,
                         uut.debounced_switch, led);
            end
        end
    endtask

    initial begin
        errors = 0;
        @(posedge clk);
        #1;
        check(1'b0, 1'b0, "리셋");

        // 동기화를 거친 뒤에도 한 샘플 길이의 펄스는 걸러져야 한다.
        @(negedge clk);
        reset = 1'b0;
        raw_switch = 1'b1;
        @(negedge clk);
        raw_switch = 1'b0;
        wait_edges(6);
        check(1'b0, 1'b0, "짧은 누름 제거");

        // 2단 동기화 회로 때문에 필터가 새 값을 처음 읽기까지 두 에지가 더 걸린다.
        // 네 번째 연속 샘플을 확인하는 시점은 원본 입력 변경 후 여섯 번째 상승 에지다.
        @(negedge clk);
        raw_switch = 1'b1;
        wait_edges(5);
        check(1'b0, 1'b0, "누름 확정 전");
        wait_edges(1);
        check(1'b1, 1'b0, "누름 확정");

        // 버튼을 놓은 신호가 세 번째 에지에 필터에 도달하고 여섯 번째에 확정된다.
        // LED 에지 검출 회로는 그다음 에지에서 변화를 확인한다.
        @(negedge clk);
        raw_switch = 1'b0;
        wait_edges(6);
        check(1'b0, 1'b0, "놓음 확정");
        wait_edges(1);
        check(1'b0, 1'b1, "놓을 때 LED 반전");
        wait_edges(3);
        check(1'b0, 1'b1, "추가 변화 없이 LED 유지");

        if (errors == 0)
            $display("통합 회로: 모든 검사 통과");
        else
            $display("통합 회로: 실패 건수=%0d", errors);
        $finish;
    end
endmodule
