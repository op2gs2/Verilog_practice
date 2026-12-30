// 20. 시뮬레이션에서 x와 z 검출 — 설계
// 축약 XOR는 한 비트라도 x 또는 z이면 x가 된다. 이 결과를 1'bx와 ===로 비교하면 확정된 0 또는 1을 얻는다.

module xz_detector (
    input  wire [7:0] data,
    output wire has_x_or_z
);
    // 1이면 하나 이상의 비트가 x 또는 z다.
    assign has_x_or_z = ((^data) === 1'bx);
endmodule
