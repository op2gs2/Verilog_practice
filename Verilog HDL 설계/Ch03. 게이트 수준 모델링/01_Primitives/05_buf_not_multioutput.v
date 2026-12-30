// 05. buf와 not의 다중 출력
// buf (y0, y1, a)는 입력 a 하나를 두 출력에 전달한다. not은 반전한 값을 각 출력에 전달한다.
// 인스턴스 배열은 비트별로 여러 게이트를 만든다. 다중 출력 문법과 구분한다. 합성 후 물리 버퍼 수는 달라질 수 있다.

`timescale 1ns/1ps

module buf_not_multioutput (
    input  wire a,
    input  wire [1:0] v,
    output wire y0, y1,
    output wire n0, n1,
    output wire [1:0] y_array,
    output wire [1:0] n_array
);
    buf u_buf (y0, y1, a);
    not u_not (n0, n1, a);
    buf g_buf[1:0] (y_array, v);
    not g_not[1:0] (n_array, v);
endmodule

module tb_buf_not_multioutput;
    reg a;
    reg [1:0] v;
    wire y0,y1,n0,n1;
    wire [1:0] y_array,n_array;
    buf_not_multioutput dut(a,v,y0,y1,n0,n1,y_array,n_array);
    initial begin
        a=0; v=2'b01;
        #1 $display("a=%b -> BUF=%b%b NOT=%b%b; vector=%b inv=%b",
                    a,y1,y0,n1,n0,y_array,n_array);
        #4 a=1; v=2'b10;
        #1 $display("a=%b -> BUF=%b%b NOT=%b%b; vector=%b inv=%b",
                    a,y1,y0,n1,n0,y_array,n_array);
        #1 $finish;
    end
endmodule
