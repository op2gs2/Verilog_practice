// 폭을 설정할 수 있는 카운터
// WIDTH는 인스턴스를 구성할 때 정하는 1 이상의 상수다. 기본값은 4이며 #(.WIDTH(3))으로 3비트를 선택할 수 있다.
// rst_n이 0이 되면 즉시 초기화한다. 리셋 해제 후 상승 에지에서 enable이 1이면 증가하고 0이면 값을 유지한다.

`timescale 1ns/1ps

module parameterized_counter #(
    parameter WIDTH = 4
) (
    input  wire clk,
    input  wire rst_n,
    input  wire enable,
    output reg [WIDTH-1:0] count
);

    // 상태 갱신과 비동기 리셋을 한 블록에 기술한다.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // 반복 연산으로 WIDTH개 비트를 모두 0으로 만든다.
            count <= {WIDTH{1'b0}};
        end
        else if (enable) begin
            // 최댓값에 1을 더하면 상위 올림이 잘리고 0으로 돌아간다.
            count <= count + 1'b1;
        end

    end
endmodule
