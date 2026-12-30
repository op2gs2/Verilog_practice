// 09. wire와 reg로 기술한 조합 논리 — 테스트벤치
// assign은 넷을 계속 구동한다. always @(*) 안에서는 변수에 절차적으로 대입한다. 모든 경로에서 값을 정하면 reg로도 조합 논리를 기술할 수 있다.
// 예상 결과 — 두 AND 출력은 입력 00, 01, 10에서는 모두 0이고 11에서는 모두 1이다.

`timescale 1ns/1ps
module testbench;
    reg a, b;
    wire y_continuous, y_procedural;
    // 반복문으로 모든 입력을 만든다.
    integer i;
    and_two_ways dut (
        .a(a), .b(b),
        .y_continuous(y_continuous), .y_procedural(y_procedural)
    );
    initial begin
        // 이진 입력 쌍은 네 가지다.
        for (i=0; i<4; i=i+1) begin
            // 인덱스를 두 입력에 나눠 넣는다.
            {a,b} = i; #1;
            // 두 출력이 일치하는지 확인한다.
            $display("a=%b b=%b | assign=%b always=%b",
                     a,b,y_continuous,y_procedural);
        end
        $finish;
    end
endmodule
