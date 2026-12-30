// 05. 메모리 배열의 인덱스 — 설계
// memory[2][3]에서 첫 인덱스는 워드 주소, 다음 인덱스는 그 워드 안의 비트 위치다. 각 워드는 8비트다.

module memory_example (
    input  wire [1:0] addr,
    output wire [7:0] word,
    output wire       selected_bit3
);
    // 이름 앞의 범위는 워드 폭, 뒤의 범위는 배열의 인덱스를 정한다.
    reg [7:0] memory [0:3];
    // 관찰할 메모리 내용을 초기화한다.
    initial begin
        memory[0] = 8'b1010_1010;
        memory[1] = 8'b1111_0000;
        // 2번 워드의 하위 네 비트를 1로 둔다.
        memory[2] = 8'b0000_1111;
        memory[3] = 8'b1100_1100;
    end

    // 선택한 워드 전체를 읽는다.
    assign word = memory[addr];
    // 같은 워드에서 3번 비트만 읽는다.
    assign selected_bit3 = memory[addr][3];
endmodule
