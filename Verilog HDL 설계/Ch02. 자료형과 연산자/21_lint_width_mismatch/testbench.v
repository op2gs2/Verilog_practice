// 21. 린트 점검용 폭 불일치 — 테스트벤치
// 16비트를 8비트에 암시적으로 대입해 정보 손실을 보여 준다. 린트 경고 여부는 도구와 설정에 따라 달라진다. 실제 설계에서는 잘리는 비트의 의미를 먼저 확인한다.
// 예상 결과 — 16'h1234를 넣으면 암시적 대입과 명시적 선택 모두 8'h34가 된다. 버린 상위 바이트가 0이 아니므로 플래그는 1이다.

`timescale 1ns/1ps
module testbench;
    reg [15:0] wide_data;
    wire [7:0] bad_result,intended_low;
    wire high_bits_nonzero;
    width_lint_example dut (
        .wide_data(wide_data),.bad_result(bad_result),
        .intended_low(intended_low),.high_bits_nonzero(high_bits_nonzero)
    );
    initial begin
        // 0x1234에서 0x34만 남는다.
        wide_data=16'h1234; #1;
        // 두 결과와 정보 손실 표시를 함께 확인한다.
        $display("wide=%h, bad=%h, low=%h, overflow=%b",
                 wide_data,bad_result,intended_low,high_bits_nonzero);
        $finish;
    end
endmodule
