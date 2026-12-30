// 03. 특수 넷의 구동값 결정 — 설계
// wand와 wor는 여러 구동값을 각각 AND와 OR로 결합한다. tri0와 tri1은 다른 구동이 없을 때 기본 풀다운과 풀업을 제공한다.

module special_net_example (
    output wire and_result,
    output wire or_result,
    output wire weak0_result,
    output wire weak1_result,
    output wire gnd_result,
    output wire vdd_result
);
    // 여러 값을 AND로 결합한다.
    wand wired_and;
    // 여러 값을 OR로 결합한다.
    wor  wired_or;
    // 외부 구동이 없으면 0이다.
    tri0 default_low;
    // 외부 구동이 없으면 1이다.
    tri1 default_high;
    // 접지에 해당하는 논리 0이다.
    supply0 gnd;
    // 전원에 해당하는 논리 1이다.
    supply1 vdd;

    // wand의 첫 번째 구동값은 1이다.
    assign wired_and = 1'b1;
    // 0도 연결하면 AND 결과는 0이다.
    assign wired_and = 1'b0;
    // wor의 첫 번째 구동값은 1이다.
    assign wired_or  = 1'b1;
    // 0도 연결하면 OR 결과는 1이다.
    assign wired_or  = 1'b0;

    assign and_result   = wired_and;
    assign or_result    = wired_or;
    assign weak0_result = default_low;
    assign weak1_result = default_high;
    assign gnd_result   = gnd;
    assign vdd_result   = vdd;
endmodule
