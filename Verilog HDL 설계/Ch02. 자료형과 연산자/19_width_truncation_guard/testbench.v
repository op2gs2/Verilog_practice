// 19. 명시적 절단과 정보 손실 검사 — 테스트벤치
// 16비트 길이에서 [7:0]만 취한다. 상위 [15:8]을 축약 OR하면 버리는 비트 중 1이 있는지 알 수 있다.
// 예상 결과 — 길이 100은 하위 바이트 100과 플래그 0을 낸다. 1024는 하위 바이트 0과 플래그 1을 낸다.

`timescale 1ns/1ps
module testbench;
    reg [15:0] packet_length;
    wire [7:0] length_low;
    wire overflow;
    length_guard dut (
        .packet_length(packet_length),.length_low(length_low),.overflow(overflow)
    );
    initial begin
        // 100은 8비트에 들어간다.
        packet_length=16'd100; #1;
        $display("length=%0d -> low=%0d, overflow=%b",packet_length,length_low,overflow);
        // 1024는 0x0400이므로 하위 바이트는 0이다.
        packet_length=16'd1024; #1;
        $display("length=%0d -> low=%0d, overflow=%b",packet_length,length_low,overflow);
        // 잘린 값을 사용하기 전에 플래그를 확인해야 한다.
        if (overflow) $display("Detected: cannot fit in 8 bits!");
        $finish;
    end
endmodule
