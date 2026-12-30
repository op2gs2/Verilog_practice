// 세 가지 MUX의 동작 비교
// 세 입력의 이진 조합 8개를 모두 검사한다. x와 z를 포함하는 경우까지 동등하다는 결론은 내릴 수 없다.

`timescale 1ns/1ps

module tb_combinational_equivalence;
    // 테스트벤치가 입력값을 만든다.
    reg a, b, c;
    // 검증 대상(DUT)의 출력이 넷을 구동한다.
    wire y_gate;
    wire y_dataflow;
    wire y_behavioral;
    reg expected;
    integer i;
    integer errors;

    gate_level_model       u_gate (.a(a), .b(b), .c(c), .y(y_gate));
    dataflow_model         u_data (.a(a), .b(b), .c(c), .y(y_dataflow));
    behavioral_comb_model  u_beh  (.a(a), .b(b), .c(c), .y(y_behavioral));

    // 각 입력 조합에서 세 구현의 출력을 비교한다.
    initial begin
        errors = 0;
        a = 0; b = 0; c = 0;
        $display("a b c | gate flow behavior expected");

        for (i = 0; i < 8; i = i + 1) begin
            // 결합 연산으로 i의 하위 비트를 세 입력에 나누어 넣는다.
            {a, b, c} = i;
            // 조합 논리의 갱신이 끝나도록 기다린다.
            #1;

            // 게이트 구현과 독립적인 기준값을 구한다.
            expected = a ? b : c;
            $display("%b %b %b |   %b     %b       %b       %b",
                     a,b,c,y_gate,y_dataflow,y_behavioral,expected);

            if ((y_gate !== expected) ||
                (y_dataflow !== expected) ||
                (y_behavioral !== expected)) begin
                errors = errors + 1;
                $display("ERROR: mismatch at i=%0d", i);
            end
        end

        if (errors == 0)
            $display("TEST PASS: combinational_equivalence");
        else
            $display("TEST FAIL: combinational_equivalence errors=%0d", errors);
        $finish;
    end
endmodule
