// 08. 벡터로 구성한 상수 표 — 설계
// 8비트 상수 네 개를 32비트 parameter 하나로 결합한다. 배열 인덱스 대신 비트 범위를 지정해 항목을 읽는다.

module constant_vector_table (
    output wire [7:0] item0,
    output wire [7:0] item2,
    output wire       item2_bit0
);
    // 상위 바이트에서 하위 바이트 순으로 배치한다.
    parameter [31:0] TABLE = {8'h44, 8'h33, 8'h22, 8'h11};
    // 맨 오른쪽 바이트가 0번이다.
    assign item0 = TABLE[7:0];
    // [23:16]은 2번 항목이다.
    assign item2 = TABLE[23:16];
    // 0x33의 최하위 비트는 전체 벡터의 16번이다.
    assign item2_bit0 = TABLE[16];
endmodule
