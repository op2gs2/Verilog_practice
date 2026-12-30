// 13. 산술·관계·동등 연산 — 테스트벤치
// 8비트 두 수의 합에는 최대 9비트, 곱에는 최대 16비트가 필요하다. 나눗셈과 나머지는 제수가 0일 때 이 예제에서 0을 반환하도록 정했다.
// 예상 결과 — a=10, b=3이면 합 13, 차 7, 곱 30, 정수 몫 3, 나머지 1이다. a>b는 1, a==b는 0이다.

`timescale 1ns/1ps
module testbench;
    reg [7:0] a,b;
    wire [8:0] sum9;
    wire [7:0] subtract,quotient,remainder;
    wire [15:0] product;
    wire greater,equals;
    arithmetic_example dut (
        .a(a),.b(b),.sum9(sum9),.subtract(subtract),
        .product(product),.quotient(quotient),.remainder(remainder),
        .greater(greater),.equals(equals)
    );
    initial begin
        // 십진수 10과 3을 넣는다.
        a=8'd10; b=8'd3; #1;
        // 합과 차와 곱을 확인한다.
        $display("10+3=%0d, 10-3=%0d, 10*3=%0d",sum9,subtract,product);
        // 형식 문자열에서 %%는 문자 % 하나를 출력한다.
        $display("10/3=%0d, 10%%3=%0d",quotient,remainder);
        // 대소 관계와 동등 여부를 확인한다.
        $display("a>b=%b, a==b=%b",greater,equals);
        $finish;
    end
endmodule
