// 04. 스칼라와 벡터 — 테스트벤치
// 범위 없는 wire는 1비트 스칼라다. [7:0]은 8비트 벡터다. 단일 인덱스는 한 비트, 범위는 연속된 여러 비트를 선택한다.
// 예상 결과 — 10101100에서 7번과 3번 비트는 모두 1이다. 상위 4비트는 1010, 하위 4비트는 1100이다.

`timescale 1ns/1ps
module testbench;
    reg  [7:0] data;
    wire bit7, bit3;
    wire [3:0] upper, lower;
    vector_example dut (
        .data(data), .bit7(bit7), .bit3(bit3),
        .upper(upper), .lower(lower)
    );
    initial begin
        // 밑줄은 가독성을 높이며 값에는 영향을 주지 않는다.
        data = 8'b1010_1100; #1;
        // 전체 입력을 확인한다.
        $display("data = %b", data);
        // 두 비트를 확인한다.
        $display("data[7]=%b, data[3]=%b", bit7, bit3);
        // 상위와 하위 절반을 비교한다.
        $display("data[7:4]=%b, data[3:0]=%b", upper, lower);
        $finish;
    end
endmodule
