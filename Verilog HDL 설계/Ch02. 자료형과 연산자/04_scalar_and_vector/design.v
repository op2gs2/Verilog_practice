// 04. 스칼라와 벡터 — 설계
// 범위 없는 wire는 1비트 스칼라다. [7:0]은 8비트 벡터다. 단일 인덱스는 한 비트, 범위는 연속된 여러 비트를 선택한다.

module vector_example (
    // 8개 비트가 하나의 벡터를 이룬다.
    input  wire [7:0] data,
    // 범위가 없는 출력은 1비트다.
    output wire       bit7,
    output wire       bit3,
    output wire [3:0] upper,
    output wire [3:0] lower
);
    // 최상위 비트를 꺼낸다.
    assign bit7 = data[7];
    // 오른쪽 끝을 0번으로 세면 네 번째가 3번이다.
    assign bit3 = data[3];
    // 7번부터 4번까지 선택한다.
    assign upper = data[7:4];
    // 3번부터 0번까지 선택한다.
    assign lower = data[3:0];
endmodule
