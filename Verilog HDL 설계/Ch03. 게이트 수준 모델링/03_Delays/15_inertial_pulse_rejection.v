// 15. 관성 지연과 짧은 펄스의 소거
// 5 ns 지연에서 출력 전환이 일어나기 전에 입력이 원래 값으로 돌아오면 예약된 전환이 취소될 수 있다.
// 직접 경로에는 두 펄스가 보인다. 지연 경로에서는 2 ns 펄스가 사라지고 8 ns 펄스는 35~43 ns에 보인다. 실제 하드웨어의 필터 성능을 보장하지 않는다.

`timescale 1ns/1ps

module inertial_pulse_rejection (
    input wire a,
    output wire y_direct, y_gate, y_assign
);
    assign y_direct = a;
    buf #5 u_buf (y_gate,a);
    assign #5 y_assign = a;
endmodule

module tb_inertial_pulse_rejection;
    reg a;
    wire y0,y1,y2;
    inertial_pulse_rejection dut(a,y0,y1,y2);
    initial begin
        $monitor("t=%0.3f ns  a=%b direct=%b gate5=%b assign5=%b",
                 $realtime,a,y0,y1,y2);
        a=0;
        #10 a=1; // 10 ns에 첫 펄스가 시작된다.
        #2  a=0; // 12 ns에 끝나므로 지연 경로에는 나타나지 않는다.
        #18 a=1; // 30 ns에 두 번째 펄스가 시작된다.
        #8  a=0; // 38 ns에 끝나며 두 전환 모두 5 ns 뒤에 전달된다.
        #12 $finish;
    end
endmodule
