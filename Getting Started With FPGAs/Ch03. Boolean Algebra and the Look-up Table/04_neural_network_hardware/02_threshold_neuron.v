// 가중치가 고정된 이진 뉴런에서 z = 2A + B + C가 2 이상이면 1을 출력한다.
// 여덟 입력 조합을 정리하면 A OR (B AND C)가 된다. 3입력 LUT의 INIT는 8'hF8이다.
// 진리표 크기는 입력 비트 수에 따라 지수적으로 증가하므로 큰 신경망 전체에 그대로 적용하기는 어렵다.
module ch03_threshold_neuron (
    input wire a, b, c,
    output wire [2:0] weighted_sum,
    output wire y_arithmetic, y_logic, y_lut
);
    localparam [7:0] INIT = 8'hF8;
    // 최댓값 4를 표현하도록 각 피연산자를 3비트로 확장한다.
    assign weighted_sum = {1'b0,a,1'b0} + {2'b00,b} + {2'b00,c};
    assign y_arithmetic = (weighted_sum >= 3'd2);
    assign y_logic      = a | (b & c);
    assign y_lut        = INIT[{a,b,c}];
endmodule
