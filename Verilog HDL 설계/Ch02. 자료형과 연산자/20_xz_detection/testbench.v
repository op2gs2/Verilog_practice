// 20. 시뮬레이션에서 x와 z 검출 — 테스트벤치
// 축약 XOR는 한 비트라도 x 또는 z이면 x가 된다. 이 결과를 1'bx와 ===로 비교하면 확정된 0 또는 1을 얻는다.
// 예상 결과 — 모두 알려진 입력은 0, x가 있는 입력은 1, z가 있는 입력도 1이다. 4상태 시뮬레이션에서 검증할 때 사용한다.

`timescale 1ns/1ps
module testbench;
    reg [7:0] data;
    wire has_x_or_z;
    xz_detector dut (.data(data),.has_x_or_z(has_x_or_z));
    initial begin
        // 모든 비트가 알려져 있으므로 0이다.
        data=8'b1010_0101; #1;
        $display("data=%b -> unknown=%b",data,has_x_or_z);
        // x 한 개만으로도 축약 결과는 x다.
        data=8'b1010_x010; #1;
        $display("data=%b -> unknown=%b",data,has_x_or_z);
        // z를 넣어도 축약 결과는 x다.
        data=8'b1010_z010; #1;
        $display("data=%b -> unknown=%b",data,has_x_or_z);
        $finish;
    end
endmodule
