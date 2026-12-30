// 05. 메모리 배열의 인덱스 — 테스트벤치
// memory[2][3]에서 첫 인덱스는 워드 주소, 다음 인덱스는 그 워드 안의 비트 위치다. 각 워드는 8비트다.
// 예상 결과 — memory[2]는 8'b00001111이며 memory[2][3]은 1'b1이다.

`timescale 1ns/1ps
module testbench;
    reg  [1:0] addr;
    wire [7:0] word;
    wire selected_bit3;
    integer i;
    // 확인할 워드의 주소를 지정한다.
    memory_example dut (
        .addr(addr), .word(word), .selected_bit3(selected_bit3)
    );
    initial begin
        for (i=0; i<4; i=i+1) begin
            addr=i; #1;
            // 워드 전체와 그 안의 한 비트를 비교한다.
            $display("memory[%0d]=%b, memory[%0d][3]=%b",
                     i, word, i, selected_bit3);
        end
        $finish;
    end
endmodule
