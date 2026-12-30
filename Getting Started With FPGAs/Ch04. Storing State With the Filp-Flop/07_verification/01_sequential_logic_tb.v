`timescale 1ns/1ps
// 선택 실습용 Verilog-2001 테스트벤치다. 하강 에지에서 입력을 바꾸고
// 비차단 할당이 반영된 뒤 검사한다. 지연은 관찰용이다.
module ch04_sequential_logic_tb;
    reg clk, reset, valid, sw;
    reg [10:0] apid;
    wire alert, led;
    wire [3:0] stages;
    integer errors;

    ch04_apid history(clk, reset, valid, apid, alert);
    ch04_led_toggle button(clk, reset, sw, led);
    ch04_shift chain(clk, reset, sw, stages);

    always #5 clk = ~clk;

    task check_cycle;
        input accept;
        input [10:0] id;
        input pressed;
        input expected_alert, expected_led;
        input [3:0] expected_stages;
        begin
            @(negedge clk);
            reset = 0;
            valid = accept;
            apid = id;
            sw = pressed;
            @(posedge clk);
            #1;
            // !== 연산자로 예상하지 못한 X와 Z도 검출한다.
            if ({alert, led, stages} !==
                {expected_alert, expected_led, expected_stages}) begin
                errors = errors + 1;
                $display("%t 시점 불일치: 경보=%b LED=%b 시프트=%b",
                         $time, alert, led, stages);
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        valid = 0;
        apid = 0;
        sw = 0;
        // 첫 상승 에지에서 세 회로를 모두 초기화한다.
        // 인수는 순서대로 유효 신호, ID, 스위치, 예상 경보, 예상 LED, 예상 시프트 값이다.
        check_cycle(1, 0, 0, 0, 0, 4'b0000);
        check_cycle(0, 7, 1, 0, 0, 4'b0001);
        check_cycle(1, 0, 1, 1, 0, 4'b0011);
        check_cycle(0, 0, 0, 0, 1, 4'b0110);
        check_cycle(1, 3, 0, 0, 1, 4'b1100);
        check_cycle(1, 3, 1, 1, 1, 4'b1001);
        check_cycle(1, 3, 0, 1, 0, 4'b0010);
        $display("검사 완료, 오류 %0d건", errors);
        $finish;
    end
endmodule
