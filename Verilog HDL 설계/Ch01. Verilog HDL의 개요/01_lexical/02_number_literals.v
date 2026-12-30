// 숫자 리터럴과 비트 폭
// 폭, 작은따옴표, 선택적인 s, 진법(b·o·d·h), 숫자 순으로 쓴다. 밑줄은 읽기 편하도록 넣는다.
// 부호와 폭을 명시하면 확장과 잘림을 예측하기 쉽다. 음수는 리터럴 앞에 단항 마이너스를 붙인다.

`timescale 1ns/1ps

module number_literals;
    // [7:0]은 최상위 비트 7부터 최하위 비트 0까지 총 8비트다.
    reg [7:0] value;
    // signed는 산술 연산에서 이 벡터를 부호 있는 값으로 해석하게 한다.
    reg signed [7:0] s_val;
    reg [7:0] with_unknown;

    initial begin
        // 이진 패턴 A3(16진수)는 십진수 163이다.
        value = 8'b1010_0011;
        $display("binary : %b = %0d", value, value);
        // 8진수 17은 십진수 15다.
        value = 8'o17;
        $display("octal  : %b = %0d", value, value);
        // 십진수 15의 폭을 8비트로 지정한다.
        value = 8'd15;
        $display("decimal: %b = %0d", value, value);
        // 16진수 한 자리는 4비트다.
        value = 8'hAF;
        $display("hex    : %h = %0d", value, value);

        // 300은 255를 넘으므로 하위 8비트인 44만 남는다.
        value = 8'd300;
        $display("8'd300 truncated: %0d", value);

        // 단항 마이너스로 −5의 2의 보수 표현을 얻는다.
        s_val = -8'sd5;
        $display("signed -5: %0d, bits=%b", s_val, s_val);

        // 4상태 논리에서 x는 미지 값, z는 고임피던스다.
        with_unknown = 8'b10x1_zz00;
        $display("4-state number: %b", with_unknown);
        $display("x compare == : %b", 1'bx == 1'bx);
        $display("x compare ===: %b", 1'bx === 1'bx);

        $finish;
    end
endmodule
