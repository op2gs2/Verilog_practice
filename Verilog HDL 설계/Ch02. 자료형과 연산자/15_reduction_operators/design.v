// 15. 축약 연산자 — 설계
// 한 벡터의 모든 비트를 결합해 결과 한 비트를 만든다. AND는 전부 1인지, OR는 하나라도 1인지, XOR는 1의 개수가 홀수인지 검사한다.

module reduction_example (
    input  wire [3:0] data,
    output wire all_ones,any_one,odd_parity,
    output wire nand_all,nor_all
);
    // 모든 비트가 1인지 검사한다.
    assign all_ones  = &data;
    // 1이 있는지 검사한다.
    assign any_one   = |data;
    // 홀수 패리티를 구한다.
    assign odd_parity= ^data;
    // 축약 AND를 반전한다.
    assign nand_all  = ~&data;
    // 축약 OR를 반전한다.
    assign nor_all   = ~|data;
endmodule
