// 21. 린트 점검용 폭 불일치 — 설계
// 16비트를 8비트에 암시적으로 대입해 정보 손실을 보여 준다. 린트 경고 여부는 도구와 설정에 따라 달라진다. 실제 설계에서는 잘리는 비트의 의미를 먼저 확인한다.

module width_lint_example (
    input  wire [15:0] wide_data,
    output wire [7:0] bad_result,
    output wire [7:0] intended_low,
    output wire high_bits_nonzero
);
    // 의도적으로 상위 8비트를 잃는 위험한 예다.
    assign bad_result = wide_data;

    // 필요한 바이트를 직접 고른다.
    assign intended_low = wide_data[7:0];
    // 사라지는 비트에 1이 있으면 표시한다.
    assign high_bits_nonzero = |wide_data[15:8];
endmodule
