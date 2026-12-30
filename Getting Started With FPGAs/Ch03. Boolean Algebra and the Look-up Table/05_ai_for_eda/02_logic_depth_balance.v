// 결합 법칙을 이용해 8입력 AND를 직렬 구조와 균형 트리로 표현한다. 2입력 게이트 기준 최대 깊이는 각각 7단과 3단이다.
// 합성 후 같은 구조로 매핑될 수 있으므로 실제 LUT 수, 지연, 전력은 따로 측정한다. AI 모델은 포함하지 않는다.
module ch03_logic_depth_balance (
    input wire [7:0] data,
    output wire y_chain, y_tree
);
    wire [6:0] chain;
    wire [3:0] pair_and;
    wire [1:0] group_and;
    assign chain[0] = data[0] & data[1];
    assign chain[1] = chain[0] & data[2];
    assign chain[2] = chain[1] & data[3];
    assign chain[3] = chain[2] & data[4];
    assign chain[4] = chain[3] & data[5];
    assign chain[5] = chain[4] & data[6];
    assign chain[6] = chain[5] & data[7];
    assign y_chain = chain[6];

    assign pair_and[0] = data[0] & data[1];
    assign pair_and[1] = data[2] & data[3];
    assign pair_and[2] = data[4] & data[5];
    assign pair_and[3] = data[6] & data[7];
    assign group_and[0] = pair_and[0] & pair_and[1];
    assign group_and[1] = pair_and[2] & pair_and[3];
    assign y_tree = group_and[0] & group_and[1];
endmodule
