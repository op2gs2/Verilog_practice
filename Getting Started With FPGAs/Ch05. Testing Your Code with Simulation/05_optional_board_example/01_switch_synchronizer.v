// 선택 실습에서 사용하는 기계식 스위치는 클럭에 비동기적이다.
// 플립플롭 두 개를 직렬로 연결하면 준안정 상태의 전파 위험이 줄어든다.
// 이 단일 비트 동기화 회로를 다중 비트 신호에 그대로 적용해서는 안 된다.
// 실제 FPGA 구현에서는 클럭 도메인 교차(CDC)와 타이밍을 별도로 검토한다.

module ch05_switch_synchronizer (
    input clk,
    input reset,
    input raw_switch,
    output synchronized_switch
);
    reg stage1;
    reg stage2;

    always @(posedge clk) begin
        if (reset) begin
            stage1 <= 1'b0;
            stage2 <= 1'b0;
        end
        else begin
            stage1 <= raw_switch;
            stage2 <= stage1; // stage1의 이전 값을 저장한다.
        end
    end

    assign synchronized_switch = stage2;
endmodule
