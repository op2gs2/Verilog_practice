// 08. 벡터로 구성한 상수 표 — 테스트벤치
// 8비트 상수 네 개를 32비트 parameter 하나로 결합한다. 배열 인덱스 대신 비트 범위를 지정해 항목을 읽는다.
// 예상 결과 — 0번 항목은 8'h11, 2번 항목은 8'h33이다. 2번 항목의 최하위 비트는 1이다.

`timescale 1ns/1ps
module testbench;
    wire [7:0] item0, item2;
    wire item2_bit0;
    // 미리 선택한 세 출력을 읽는다.
    constant_vector_table dut (
        .item0(item0), .item2(item2), .item2_bit0(item2_bit0)
    );
    initial begin
        #1;
        // 예상한 바이트와 비트가 나오는지 확인한다.
        $display("TABLE item0=%h, item2=%h, item2[0]=%b",
                 item0, item2, item2_bit0);
        $finish;
    end
endmodule
