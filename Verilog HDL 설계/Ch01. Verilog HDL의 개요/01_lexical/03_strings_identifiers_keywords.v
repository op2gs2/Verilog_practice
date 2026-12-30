// 문자열과 식별자
// 일반 식별자는 문자나 밑줄로 시작하며 이후에 숫자와 $도 쓸 수 있다. module, wire 같은 예약어는 일반 이름으로 쓸 수 없다.
// 역슬래시로 시작한 이스케이프 식별자는 공백에서 끝난다. 문자열의 큰따옴표, 탭, 역슬래시, 줄바꿈 표기도 확인한다.

`timescale 1ns/1ps

module strings_identifiers_keywords;
    // Data와 data는 서로 다른 변수다.
    reg Data;
    reg data;
    // 세미콜론 앞의 공백이 이스케이프 식별자를 끝낸다.
    wire \data-out ;
    // ASCII 문자 32바이트를 담는 벡터다.
    reg [8*32-1:0] message;

    // 여기서도 이름 뒤에 공백이 필요하다.
    assign \data-out = Data & data;

    initial begin
        Data = 1'b1;
        data = 1'b0;
        // 문자열을 고정 폭 비트 벡터에 저장한다.
        message = "Hello, Verilog!";

        $display("message: %0s", message);
        $display("Data=%b, data=%b, escaped_id=%b", Data, data,
                 \data-out );
        $display("escaped chars: quote=\" tab=\t backslash=\\");
        $display("two lines:\nline two");
        $finish;
    end
endmodule
