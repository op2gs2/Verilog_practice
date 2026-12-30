// 03. 모듈 인스턴스와 함수
// 모듈은 포트를 갖는 계층을 구성하고 함수는 계산식을 재사용한다. 일반 Verilog 함수는 시간 지연 없이 한 값을 반환한다.
// 인스턴스 수나 호출 횟수만으로 합성 후 셀 수를 확정할 수 없다. 합성기가 논리를 공유하거나 최적화할 수 있다.

`timescale 1ns/1ps

module reusable_and (
    input  wire a, b,
    output wire y
);
    assign y = a & b;
endmodule

module module_vs_function (
    input  wire a, b, c, d,
    output wire inst_y1, inst_y2,
    output reg func_y1, func_y2
);
    // 서로 다른 이름으로 두 인스턴스를 구성한다.
    reusable_and u_and_0 (.a(a), .b(b), .y(inst_y1));
    reusable_and u_and_1 (.a(c), .b(d), .y(inst_y2));

    // 함수 이름에 반환값을 대입한다.
    function my_and;
        input x;
        input z;
        begin
            my_and = x & z;
        end
    endfunction

    always @(*) begin
        // 같은 함수를 두 입력 쌍에 적용한다.
        func_y1 = my_and(a, b);
        func_y2 = my_and(c, d);
    end
endmodule

module tb_module_vs_function;
    reg a, b, c, d;
    wire i1, i2, f1, f2;
    module_vs_function dut(a, b, c, d, i1, i2, f1, f2);
    initial begin
        a=0; b=1; c=1; d=1;
        #1 $display("inst=%b%b function=%b%b", i1, i2, f1, f2);
        #4 a=1; d=0;
        #1 $display("inst=%b%b function=%b%b", i1, i2, f1, f2);
        #1 $finish;
    end
endmodule
