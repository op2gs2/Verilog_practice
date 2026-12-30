// 기본 논리 게이트와 불 연산을 Verilog-2001로 표현한다. 게이트는 세 개 이상의 입력도 받을 수 있다. 각 assign 문은 동시에 동작하는 조합논리를 나타낸다.
module ch03_basic_gates (
    input  wire a, b, c, d,
    output wire y_and, y_or, y_not, y_xor,
    output wire y_nand, y_nor, y_xnor,
    output wire y_and3, y_nand4, y_ao21, y_aoi21, y_oai21
);
    assign y_and   = a & b;
    assign y_or    = a | b;
    assign y_not   = ~a;
    assign y_xor   = a ^ b;
    assign y_nand  = ~(a & b);
    assign y_nor   = ~(a | b);
    assign y_xnor  = ~(a ^ b);

    // 표준 셀 라이브러리는 다중 입력 게이트와 복합 게이트를 제공할 수 있다. 신호 이름은 논리 기능을 나타내며 실제 셀은 합성 도구가 선택한다.
    assign y_and3  = a & b & c;
    assign y_nand4 = ~(a & b & c & d);
    assign y_ao21  = (a & b) | c;
    assign y_aoi21 = ~((a & b) | c);
    assign y_oai21 = ~((a | b) & c);
endmodule
