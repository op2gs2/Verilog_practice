// 최상위 모듈에서 재사용 가능한 RTL 블록을 연결한다.
// 기본 임계값은 25 MHz에서 10 ms에 해당하는 주기 수다.
// 클럭 주파수가 바뀌면 파라미터를 조절한다.
// 이 학습용 예제에는 보드별 핀 및 클럭 제약 조건이 없다.

module ch05_debounce_project_top #(
    parameter integer DEBOUNCE_LIMIT = 250000
)(
    input clk,
    input reset,
    input raw_switch,
    output led
);

    // 내부 배선으로 한 모듈의 출력을 다음 모듈에 전달한다.
    wire synchronized_switch;
    wire debounced_switch;

    // 외부의 비동기 입력 신호를 클럭에 동기화한다.
    ch05_switch_synchronizer sync_inst (
        .clk(clk),
        .reset(reset),
        .raw_switch(raw_switch),
        .synchronized_switch(synchronized_switch)
    );

    // 파라미터를 재정의해 모듈 내부를 수정하지 않고 임계값을 바꾼다.
    ch05_debounce_filter #(
        .DEBOUNCE_LIMIT(DEBOUNCE_LIMIT)
    ) filter_inst (
        .clk(clk),
        .reset(reset),
        .noisy(synchronized_switch),
        .clean(debounced_switch)
    );

    // 버튼을 놓은 것으로 확정된 하강 에지마다 LED 상태를 한 번 반전한다.
    ch05_led_toggle toggle_inst (
        .clk(clk),
        .reset(reset),
        .switch_clean(debounced_switch),
        .led(led)
    );

endmodule
