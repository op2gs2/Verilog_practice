// 06. 상수의 폭과 부호 확장 — 테스트벤치
// 부호 없는 값의 폭을 늘리면 앞에 0을 채운다. 부호 있는 식을 확장할 때는 부호 비트를 복제한다. 폭을 줄이면 상위 비트가 사라진다.
// 예상 결과 — four_bit=1010, eight_bit=00001010, truncated=0000, sign_extended=11111010이다. 마지막 값은 부호 있는 십진수 −6이다.

`timescale 1ns/1ps
module testbench;
    wire [3:0] four_bit, truncated;
    wire [7:0] eight_bit;
    wire signed [7:0] sign_extended;
    // 상수만 사용하므로 입력을 바꿀 필요가 없다.
    constant_width_example dut (
        .four_bit(four_bit), .eight_bit(eight_bit),
        .truncated(truncated), .sign_extended(sign_extended)
    );
    initial begin
        // 출력이 안정되도록 기다린다.
        #1;
        // 원래 폭을 확인한다.
        $display("4'b1010 into 4 bits = %b", four_bit);
        // 0 확장을 확인한다.
        $display("4'b1010 into 8 bits = %b", eight_bit);
        // 잘려 나간 상위 비트에 주목한다.
        $display("8'b11110000 into 4 bits = %b", truncated);
        // 부호 확장 후 이진수와 십진수를 비교한다.
        $display("signed sign extension = %b (%0d)", sign_extended, sign_extended);
        $finish;
    end
endmodule
