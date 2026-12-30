// 01. 4상태 논리와 동등 비교 — 테스트벤치
// 0, 1, x(미지 값), z(고임피던스)를 구분한다. ==는 판단이 불가능하면 x를 반환한다. ===는 x와 z까지 그대로 비교해 0 또는 1을 반환한다.
// 예상 결과 — a가 x이면 (a == 1'bx)는 x, (a === 1'bx)는 1이다. a가 0, 1, z이면 후자는 0이다. 실제 회로에서 미지 전압을 검출하는 기능은 아니다.

`timescale 1ns/1ps
module testbench;
    // initial 안에서 reg에 값을 대입한다.
    reg a;
    wire result_eq, result_case;

    // 이름으로 포트를 연결한다.
    x_compare dut (
        .a(a), .result_eq(result_eq), .result_case(result_case)
    );

    initial begin
        // 양쪽이 x일 때 ===만 일치를 확정한다.
        a = 1'bx; #1;
        $display("a=%b, (a == x)=%b, (a === x)=%b", a, result_eq, result_case);

        // 0은 x와 다르다.
        a = 1'b0; #1;
        $display("a=%b, (a == x)=%b, (a === x)=%b", a, result_eq, result_case);

        // 1도 x와 다르다.
        a = 1'b1; #1;
        $display("a=%b, (a == x)=%b, (a === x)=%b", a, result_eq, result_case);

        // z와 x도 별개의 값이다.
        a = 1'bz; #1;
        $display("a=%b, (a == x)=%b, (a === x)=%b", a, result_eq, result_case);
        // 시뮬레이션을 마친다.
        $finish;
    end
endmodule
