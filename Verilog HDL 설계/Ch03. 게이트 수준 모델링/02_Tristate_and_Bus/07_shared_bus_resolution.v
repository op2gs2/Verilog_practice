// 07. 공유 버스의 구동 충돌
// 두 출력이 같은 넷에 연결된 경우 각 드라이버의 값과 세기로 최종값이 결정된다. 세기가 같은 0과 1이 충돌하면 x다.
// FPGA 내부의 3상태 표현은 대상 소자와 도구에 따라 멀티플렉서로 바뀔 수 있다.

`timescale 1ns/1ps

module shared_bus_resolution (
    input wire data_a, data_b,
    input wire enable_a, enable_b,
    output wire bus_value
);
    bufif1 u_driver_a (bus_value, data_a, enable_a);
    bufif1 u_driver_b (bus_value, data_b, enable_b);
endmodule

module tb_shared_bus_resolution;
    reg da,db,ea,eb;
    wire bus;
    shared_bus_resolution dut(da,db,ea,eb,bus);
    initial begin
        $display("enA dataA enB dataB => bus");
        $monitor(" %b     %b     %b     %b    => %b",ea,da,eb,db,bus);
        da=0; db=1; ea=0; eb=0; // 두 드라이버를 모두 끄면 z다.
        #10 ea=1;               // A만 켜면 0이다.
        #10 ea=0; eb=1;          // B만 켜면 1이다.
        #10 ea=1;               // 반대 값을 동시에 구동하므로 x다.
        #10 db=0;               // 두 값이 0으로 같아지면 0이다.
        #10 $finish;
    end
endmodule
