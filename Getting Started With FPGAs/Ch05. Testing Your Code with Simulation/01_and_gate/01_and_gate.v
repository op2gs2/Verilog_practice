// 5장 검증 대상 회로(DUT)
// 이 모듈은 클럭이나 저장 상태가 없는 조합논리 AND 게이트다.
// 합성 도구는 이 논리 함수를 FPGA의 룩업 테이블(LUT)로 구현할 수 있다.

module ch05_and_gate (
    input  a,
    input  b,
    output y
);

    // 연속 할당을 사용하면 입력이 바뀔 때마다 y가 갱신된다.
    assign y = a & b;

endmodule
