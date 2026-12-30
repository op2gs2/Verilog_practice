// 02. 공유 버스와 고임피던스 — 테스트벤치
// wire와 tri의 구동값 결정 규칙은 같다. z는 해당 드라이버가 0이나 1을 강제하지 않는 상태다.
// 예상 결과 — 구동 없음 → A만 활성 → B만 활성 → 양쪽 활성 순서에서 버스는 z → 1 → 0 → x로 바뀐다. 마지막 x는 세기가 같은 두 드라이버의 충돌이다.

`timescale 1ns/1ps
module testbench;
    reg en_a, en_b, data_a, data_b;
    // 여러 드라이버의 영향을 합친 최종값을 읽는다.
    wire bus_value;
    tri_bus_example dut (
        .en_a(en_a), .en_b(en_b),
        .data_a(data_a), .data_b(data_b), .shared_bus(bus_value)
    );
    initial begin
        // 충돌을 관찰하도록 서로 다른 값을 준다.
        data_a=1'b1; data_b=1'b0;
        // 둘 다 해제하면 z다.
        en_a=0; en_b=0; #1;
        $display("A=OFF B=OFF -> bus=%b (expect z)", bus_value);
        // A만 구동하면 1이다.
        en_a=1; en_b=0; #1;
        $display("A=ON  B=OFF -> bus=%b (expect 1)", bus_value);
        // B만 구동하면 0이다.
        en_a=0; en_b=1; #1;
        $display("A=OFF B=ON  -> bus=%b (expect 0)", bus_value);
        // 두 값이 충돌하면 x다.
        en_a=1; en_b=1; #1;
        $display("A=ON  B=ON  -> bus=%b (expect x: contention)", bus_value);
        $finish;
    end
endmodule
