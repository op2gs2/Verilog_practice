// 03. 특수 넷의 구동값 결정 — 테스트벤치
// wand와 wor는 여러 구동값을 각각 AND와 OR로 결합한다. tri0와 tri1은 다른 구동이 없을 때 기본 풀다운과 풀업을 제공한다.
// 예상 결과 — 1과 0을 함께 구동하면 wand=0, wor=1이다. 별도 구동이 없으면 tri0=0, tri1=1이다. supply0=0, supply1=1이다.

`timescale 1ns/1ps
module testbench;
    wire and_result, or_result, weak0_result, weak1_result, gnd_result, vdd_result;
    // 각 넷의 최종값을 출력으로 확인한다.
    special_net_example dut (
        .and_result(and_result), .or_result(or_result),
        .weak0_result(weak0_result), .weak1_result(weak1_result),
        .gnd_result(gnd_result), .vdd_result(vdd_result)
    );
    initial begin
        // 연속 할당이 반영될 때까지 기다린다.
        #1;
        // AND 결합 결과를 확인한다.
        $display("wand 1&0 = %b", and_result);
        // OR 결합 결과를 확인한다.
        $display("wor  1|0 = %b", or_result);
        // 기본 풀다운을 확인한다.
        $display("tri0 no driver = %b", weak0_result);
        // 기본 풀업을 확인한다.
        $display("tri1 no driver = %b", weak1_result);
        // 두 전원 넷을 비교한다.
        $display("supply0=%b, supply1=%b", gnd_result, vdd_result);
        $finish;
    end
endmodule
