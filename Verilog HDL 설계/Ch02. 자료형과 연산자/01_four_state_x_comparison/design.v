// 01. 4상태 논리와 동등 비교 — 설계
// 0, 1, x(미지 값), z(고임피던스)를 구분한다. ==는 판단이 불가능하면 x를 반환한다. ===는 x와 z까지 그대로 비교해 0 또는 1을 반환한다.

module x_compare (
    input  wire a,
    output wire result_eq,
    output wire result_case
);
    // x와의 일반 동등 비교 결과는 x다.
    assign result_eq   = (a ==  1'bx);

    // 입력이 정확히 x일 때만 1을 반환한다.
    assign result_case = (a === 1'bx);
endmodule
