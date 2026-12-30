// 16. 팬아웃과 신호 분배
// 하나의 판정 신호가 경보, 차단 요청, 로그 기록 세 곳에 전달된다. 이처럼 한 출력이 구동하는 부하의 수를 팬아웃이라고 한다.
// 물리 구현에서는 부하와 배선 길이가 지연에 영향을 준다. 합성 및 배치·배선 과정에서 버퍼 삽입이나 논리 복제가 일어날 수 있다.

`timescale 1ns/1ps

module fanout_distribution (
    input wire a,b,
    output wire alert_signal,
    output wire drop_request,
    output wire log_enable,
    output wire buffer_alert,
    output wire buffer_drop,
    output wire buffer_log
);
    wire attack_detected;
    assign attack_detected = a & b;

    // 세 수신부에 같은 값을 연속 할당한다.
    assign alert_signal = attack_detected;
    assign drop_request = attack_detected;
    assign log_enable   = attack_detected;

    // 다중 출력 버퍼로 같은 연결을 표현한다.
    buf u_fanout (buffer_alert, buffer_drop, buffer_log, attack_detected);
endmodule

module tb_fanout_distribution;
    reg a,b;
    wire x1,x2,x3,y1,y2,y3;
    fanout_distribution dut(a,b,x1,x2,x3,y1,y2,y3);
    initial begin
        a=0; b=1;
        #1 $display("assign=%b%b%b primitive=%b%b%b",x1,x2,x3,y1,y2,y3);
        #9 a=1;
        #1 $display("assign=%b%b%b primitive=%b%b%b",x1,x2,x3,y1,y2,y3);
        #1 $finish;
    end
endmodule
