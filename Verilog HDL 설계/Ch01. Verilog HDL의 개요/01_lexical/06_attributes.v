// 속성 지정
// (* ... *)는 설계 객체에 메타데이터를 붙이는 표준 문법이다. 개별 속성의 효과는 합성 도구와 설정에 따라 다르다.

`timescale 1ns/1ps

module attributes_example (
    input  wire a,
    input  wire b,
    output wire y
);

    // 도구에 전달하는 힌트이며 논리 연산을 수행하지 않는다.
    (* keep = "true", lesson_tag = "attribute_example" *)
    // 속성이 붙은 중간 넷을 사용한다.
    wire and_result;

    assign and_result = a & b;
    assign y = and_result;
endmodule
