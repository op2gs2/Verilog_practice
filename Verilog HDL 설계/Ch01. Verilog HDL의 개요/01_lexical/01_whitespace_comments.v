// 공백과 주석
// 식별자, 키워드, 숫자, 연산자, 구두점이 토큰을 이룬다. 공백·탭·줄바꿈은 토큰을 구분한다.
// assign y=a&b와 assign y = a & b는 같은 논리다. endmodule은 한 토큰이므로 나눌 수 없다.
// 두 슬래시는 줄 끝까지, /*와 */는 여러 줄을 주석 처리한다. 블록 주석은 중첩할 수 없다. 대소문자는 구분한다.

`timescale 1ns/1ps

module whitespace_comments;
    // 테스트벤치의 절차문에서 reg 변수에 값을 대입한다.
    reg a;
    reg b;
    // assign이 wire를 계속 구동한다.
    wire y;

    // 주석은 AND 연산에 영향을 주지 않는다.
    assign y = a & b;

    // initial 블록은 시뮬레이션 시작 시 한 번 실행된다.
    initial begin
        a=1'b0; b=1'b1;
        // 입력을 바꾼 뒤 한 시간 단위만큼 기다린다.
        #1;
        $display("a=%b b=%b y=%b", a, b, y);

        a = 1'b1;
        #1;
        $display("a=%b b=%b y=%b", a, b, y);
        $finish;
    end
endmodule
