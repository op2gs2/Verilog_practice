// 02. 공유 버스와 고임피던스 — 설계
// wire와 tri의 구동값 결정 규칙은 같다. z는 해당 드라이버가 0이나 1을 강제하지 않는 상태다.

module tri_bus_example (
    input  wire en_a,
    input  wire en_b,
    input  wire data_a,
    input  wire data_b,
    // 여기서는 wire로 바꿔도 같은 결과를 얻는다.
    output tri  shared_bus
);
    // A는 data_a를 내보내거나 버스를 해제한다.
    assign shared_bus = en_a ? data_a : 1'bz;
    // B도 독립적으로 구동 여부를 정한다.
    assign shared_bus = en_b ? data_b : 1'bz;

endmodule
