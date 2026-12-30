`timescale 1ns/1ps
// 모든 예제에서 상승 에지에 rst가 1이면 초기화한다.
// 같은 네 단에서 직렬 출력(SISO)과 병렬 출력(SIPO)을 함께 얻는다.
module ch06_receiver(input clk, rst, step, serial_in,
                     output serial_out, output reg [3:0] stages,
                     output reg [3:0] word_out, output reg valid);
    reg [1:0] count;
    wire [3:0] shifted;
    // 새 비트는 3번으로 들어온다. 기존 3, 2, 1번 비트는 각각 2, 1, 0번으로 이동한다.
    assign shifted = {serial_in, stages[3:1]};
    assign serial_out = stages[0];
    always @(posedge clk) begin
        if (rst) begin
            stages <= 0;
            count <= 0;
            valid <= 0;
            word_out <= 0;
        end else begin
            valid <= 0;
            if (step) begin
                stages <= shifted;
                count <= count + 1'b1; // 2비트 카운터는 3 다음에 0으로 돌아간다.
                if (count == 3) begin
                    // 여기서 stages를 사용하면 방금 수신한 네 번째 비트가 빠진다.
                    word_out <= shifted;
                    valid <= 1;
                end
            end
        end
    end
endmodule

module ch06_piso(input clk, rst, load, step, input [3:0] data, output serial_out);
    reg [3:0] tx;
    // 출력선을 읽어도 비트는 남아 있다. step이 활성화될 때 데이터를 이동한다.
    assign serial_out = tx[0];
    always @(posedge clk) begin
        if (rst) tx <= 0;
        else if (load) tx <= data;
        else if (step) tx <= {1'b0, tx[3:1]};
    end
endmodule

module ch06_pipo(input clk, rst, load, input [3:0] data, output reg [3:0] q);
    always @(posedge clk) begin
        if (rst) q <= 0;
        else if (load) q <= data;
    end
endmodule
