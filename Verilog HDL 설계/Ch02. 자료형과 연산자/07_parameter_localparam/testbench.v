// 07. parameter와 localparam — 테스트벤치
// 인스턴스별로 parameter를 재정의할 수 있다. localparam은 모듈 내부에서 정해지며 외부에서 직접 재정의할 수 없다.
// 예상 결과 — 16진수 기준으로 8비트의 데이터와 최댓값은 aa와 ff, 16비트는 1234와 ffff다.

`timescale 1ns/1ps
module testbench;
    reg  [7:0]  data8;
    reg  [15:0] data16;
    wire [7:0] out8, max8;
    wire [15:0] out16, max16;

    // 첫 인스턴스는 8비트다.
    width_configurable #(.WIDTH(8)) dut8 (
        .data_in(data8), .data_out(out8), .max_value(max8)
    );
    // 두 번째는 16비트다.
    width_configurable #(.WIDTH(16)) dut16 (
        .data_in(data16), .data_out(out16), .max_value(max16)
    );

    initial begin
        // 각 폭에 맞게 서로 다른 값을 준다.
        data8=8'hAA; data16=16'h1234; #1;
        // 8비트 데이터와 최댓값을 확인한다.
        $display("8-bit: data=%h, max=%h", out8, max8);
        // 폭이 두 배로 늘어난 결과를 확인한다.
        $display("16-bit: data=%h, max=%h", out16, max16);
        $finish;
    end
endmodule
