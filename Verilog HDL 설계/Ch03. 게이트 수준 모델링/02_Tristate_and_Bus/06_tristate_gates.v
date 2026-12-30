// 06. 3상태 버퍼와 인버터
// bufif1과 notif1은 제어가 1일 때, bufif0과 notif0은 0일 때 활성화된다. 활성 상태에서 buf 계열은 전달하고 not 계열은 반전한다.
// 비활성 드라이버는 z를 낸다. 다른 드라이버가 같은 넷을 구동하면 실제 관찰값은 z와 다를 수 있다.

`timescale 1ns/1ps

module tristate_gates (
    input wire data, en,
    output wire y_bufif0, y_bufif1, y_notif0, y_notif1
);
    bufif0 u0 (y_bufif0, data, en);
    bufif1 u1 (y_bufif1, data, en);
    notif0 u2 (y_notif0, data, en);
    notif1 u3 (y_notif1, data, en);
endmodule

module tb_tristate_gates;
    reg data, en;
    wire y0,y1,n0,n1;
    tristate_gates dut(data,en,y0,y1,n0,n1);
    initial begin
        $display("data en  bufif0 bufif1 notif0 notif1");
        $monitor("  %b    %b     %b      %b      %b      %b",
                 data,en,y0,y1,n0,n1);
        data=0; en=0;
        #10 data=1;
        #10 en=1;
        #10 data=0;
        #10 $finish;
    end
endmodule
