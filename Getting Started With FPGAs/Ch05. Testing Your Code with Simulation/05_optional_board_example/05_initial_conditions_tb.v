`timescale 1ns/1ps

// 시뮬레이션에서 초기값이 불명확한 상태와 동기식 리셋을 관찰한다.
// 초기화하지 않은 변수를 의도적으로 포함했다.

module ch05_initial_conditions_tb;

    reg clk = 1'b0;
    reg reset = 1'b1;
    reg [3:0] unknown_count;       // 4상태 시뮬레이터의 초기값은 XXXX다.
    reg [3:0] initialized_count = 4'd0;
    reg [3:0] reset_count;

    always #5 clk = ~clk;

    always @(posedge clk) begin
        // 모든 비트가 미정인 카운터에 1을 더해도 결과는 미정이다.
        unknown_count <= unknown_count + 1'b1;
        // 시뮬레이션에서는 선언 시 초기값을 지정할 수 있다.
        // FPGA 합성 지원 여부와 ASIC 이식성은 소자와 도구에 따라 달라진다.
        initialized_count <= initialized_count + 1'b1;

        // 동기식 리셋은 클럭 상승 에지에서 샘플링한다.
        if (reset)
            reset_count <= 4'd0;
        else
            reset_count <= reset_count + 1'b1;
    end

    initial begin
        $dumpfile("initial_conditions.vcd");
        $dumpvars(0, ch05_initial_conditions_tb);
        @(negedge clk);
        reset = 1'b0;

        repeat (3) @(posedge clk);
        #1;
        $display("초기값 없음=%b 선언 시 초기화=%b 리셋 사용=%b",
                 unknown_count, initialized_count, reset_count);
        // 36 ns의 기대값은 차례로 XXXX, 0100, 0011이다.

        @(negedge clk);
        reset = 1'b1;
        @(posedge clk);
        #1;
        $display("리셋 이후: reset_count=%b (기대값 0000)", reset_count);
        $finish;
    end
endmodule
