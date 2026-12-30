// Verilog-2005로 구현한 임계값 조절형 디바운스 필터다.
// DEBOUNCE_LIMIT는 1 이상의 정수로 설정한다.
// 임계값은 클럭 에지에서 새 입력을 연속으로 확인해야 하는 횟수다.
// 회로는 이 횟수를 세어 상태를 바꿀 시점을 결정한다.

module ch05_debounce_filter #(
    parameter integer DEBOUNCE_LIMIT = 20
)(
    input  clk,
    input  reset,
    input  noisy,
    output clean
);

    // 여기서는 Verilog-2005의 $clog2를 상수 계산에 사용한다.
    // 합성 시 로그 연산기가 생기지 않는다.
    // DEBOUNCE_LIMIT가 1일 때도 벡터 폭을 최소 1비트로 유지한다.
    localparam integer COUNT_WIDTH =
        (DEBOUNCE_LIMIT <= 1) ? 1 : $clog2(DEBOUNCE_LIMIT);

    // 카운터가 표현할 최댓값은 임계값에서 1을 뺀 값이다.
    localparam [COUNT_WIDTH-1:0] LAST_COUNT = DEBOUNCE_LIMIT - 1;

    reg [COUNT_WIDTH-1:0] r_Count;
    reg r_State;

    always @(posedge clk) begin
        if (reset) begin
            r_Count <= {COUNT_WIDTH{1'b0}};
            r_State <= 1'b0;
        end
        else if (noisy == r_State) begin
            // 입력이 기존 상태로 돌아오면 이전까지의 연속 횟수를 지운다.
            r_Count <= {COUNT_WIDTH{1'b0}};
        end
        else if (r_Count == LAST_COUNT) begin
            // 0에서 1로, 또는 1에서 0으로 안정화된 변화를 모두 받아들인다.
            // 논블로킹 할당에서는 갱신 전의 레지스터 값을 기준으로
            // 조건을 판단하고 우변의 값을 계산한 뒤 갱신을 예약한다.
            r_State <= noisy;
            r_Count <= {COUNT_WIDTH{1'b0}};
        end
        else begin
            r_Count <= r_Count + 1'b1;
        end
    end

    // 다음 회로에는 필터가 확정한 상태만 전달한다.
    assign clean = r_State;

    // 클럭 주파수에 따른 설정 예시
    // 25 MHz의 주기는 40 ns이며 10 ms는 250,000주기에 해당한다.
    // 250,000개 상태를 표현하려면 18비트가 필요하다(2^17 < 250,000 <= 2^18).
    // 초기 시뮬레이션에는 연속 4회 조건을 적용하면 파형을 읽기 쉽다.
    // 실제 보드에 적용할 임계값으로도 검증해야 한다.

endmodule
