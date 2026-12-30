// 4장에서 학습한 상승 에지 동작 방식의 D 플립플롭이다.
// 동기식 리셋이 1이면 데이터 입력보다 리셋을 우선한다.
module ch05_dff (
    input clk,
    input reset,
    input d,
    output reg q
);
    always @(posedge clk) begin
        if (reset)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule
