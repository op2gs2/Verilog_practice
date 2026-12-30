// 15. 축약 연산자 — 테스트벤치
// 한 벡터의 모든 비트를 결합해 결과 한 비트를 만든다. AND는 전부 1인지, OR는 하나라도 1인지, XOR는 1의 개수가 홀수인지 검사한다.
// 예상 결과 — 1011의 축약 AND, OR, XOR, NAND, NOR 결과는 순서대로 0, 1, 1, 1, 0이다.

`timescale 1ns/1ps
module testbench;
    reg [3:0] data;
    wire all_ones,any_one,odd_parity,nand_all,nor_all;
    reduction_example dut (
        .data(data),.all_ones(all_ones),.any_one(any_one),
        .odd_parity(odd_parity),.nand_all(nand_all),.nor_all(nor_all)
    );
    initial begin
        // 1이 세 개이므로 홀수다.
        data=4'b1011; #1;
        // 각 결과가 한 비트임을 확인한다.
        $display("data=%b, &=%b, |=%b, ^=%b, ~&=%b, ~|=%b",
                 data,all_ones,any_one,odd_parity,nand_all,nor_all);
        // 모두 0이면 축약 OR도 0이다.
        data=4'b0000; #1;
        // 첫 입력과 비교한다.
        $display("data=%b, &=%b, |=%b, ^=%b",data,all_ones,any_one,odd_parity);
        $finish;
    end
endmodule
