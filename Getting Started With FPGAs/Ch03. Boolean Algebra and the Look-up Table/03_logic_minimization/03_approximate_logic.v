// 정확한 함수 f = A AND ~B와 근사 함수 g = A는 입력 11에서만 다르다.
// 11의 발생 확률이 0.1%이면 불일치율도 0.1%이고 균등분포에서는 25%이다. 이는 모델의 분류 정확도와 구분한다.
// 드문 입력도 명세상 중요할 수 있다. 출력이 무관한 조건은 명세를 근거로 정한다.
module ch03_approximate_logic (
    input wire a, b,
    output wire exact_y, approx_y, mismatch
);
    assign exact_y  = a & ~b;
    assign approx_y = a;
    assign mismatch = exact_y ^ approx_y;
endmodule
