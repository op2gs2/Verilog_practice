// 08. MOS와 양방향 스위치 모델
// nmos는 제어가 1일 때, pmos는 0일 때 입력을 출력으로 전달한다. tranif1은 제어가 1일 때 두 넷을 양방향으로 연결한다.
// 스위치 수준의 시뮬레이션 모델이다. 실제 트랜지스터의 아날로그 특성이나 일반 RTL 합성 결과와 구별한다.

`timescale 1ns/1ps

module switch_primitives (
    input  wire source_data,
    input  wire enable,
    output wire nmos_out,
    output wire pmos_out,
    output wire tran_out
);
    // 한 방향으로 신호를 전달하는 MOS 스위치다.
    nmos u_nmos (nmos_out, source_data, enable);
    pmos u_pmos (pmos_out, source_data, enable);

    // 양방향 스위치의 동작을 보기 위해 한쪽에서만 구동한다.
    wire left_net;
    wire right_net;
    assign left_net = source_data;
    tranif1 u_tran (left_net, right_net, enable);
    assign tran_out = right_net;
endmodule

module tb_switch_primitives;
    reg data,en;
    wire n,p,t;
    switch_primitives dut(data,en,n,p,t);
    initial begin
        data=0; en=0;
        #1 $display("data=%b en=%b nmos=%b pmos=%b tran=%b",data,en,n,p,t);
        #9 en=1;
        #1 $display("data=%b en=%b nmos=%b pmos=%b tran=%b",data,en,n,p,t);
        #9 data=1;
        #1 $display("data=%b en=%b nmos=%b pmos=%b tran=%b",data,en,n,p,t);
        #9 en=0;
        #1 $display("data=%b en=%b nmos=%b pmos=%b tran=%b",data,en,n,p,t);
        #1 $finish;
    end
endmodule
