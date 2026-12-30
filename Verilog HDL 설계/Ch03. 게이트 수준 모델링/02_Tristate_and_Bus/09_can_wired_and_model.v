// 09. CAN의 우성·열성 비트와 중재
// 우성 0은 버스를 0으로 구동한다. 열성 1은 구동을 해제하고 tri1의 풀업을 이용한다. 하나라도 0을 보내면 버스는 0이 된다.
// 중재 중 1을 보낸 노드가 0을 관측하면 중재에서 진다. 모든 노드가 버스를 읽을 수 있지만 송신 중인 노드끼리 경쟁한다.
// CAN 식별자는 메시지를 구분한다. 이 모델은 CAN_H와 CAN_L의 차동 전압, 종단, 오류 처리 등을 생략했다.

`timescale 1ns/1ps

module can_wired_and_model (
    input wire tx_a, tx_b,
    input wire arbit_a, arbit_b,
    output wire rx_bus,
    output wire lost_a, lost_b
);
    tri1 shared_bus;
    wire drive_a,drive_b;

    // 송신값을 반전해 0을 보낼 때만 드라이버를 켠다.
    assign drive_a = ~tx_a;
    assign drive_b = ~tx_b;
    bufif1 driver_a (shared_bus, 1'b0, drive_a);
    bufif1 driver_b (shared_bus, 1'b0, drive_b);

    assign rx_bus = shared_bus;
    assign lost_a = arbit_a & tx_a & ~rx_bus;
    assign lost_b = arbit_b & tx_b & ~rx_bus;
endmodule

module tb_can_wired_and_model;
    reg tx_a,tx_b,arbit_a,arbit_b;
    wire rx_bus,lost_a,lost_b;
    can_wired_and_model dut(tx_a,tx_b,arbit_a,arbit_b,rx_bus,lost_a,lost_b);
    initial begin
        arbit_a=1; arbit_b=1;
        tx_a=1; tx_b=1; // 둘 다 해제하면 열성 1이다.
        #10 $display("A=%b B=%b BUS=%b lostA=%b lostB=%b",tx_a,tx_b,rx_bus,lost_a,lost_b);
        tx_a=1; tx_b=0; // A는 1을 보냈지만 0을 읽어 중재에서 진다.
        #10 $display("A=%b B=%b BUS=%b lostA=%b lostB=%b",tx_a,tx_b,rx_bus,lost_a,lost_b);
        arbit_a=0;     // A가 중재를 끝낸 상황을 표시한다.
        #10 $display("A=%b B=%b BUS=%b lostA=%b lostB=%b",tx_a,tx_b,rx_bus,lost_a,lost_b);
        tx_a=0; tx_b=1;
        #10 $display("A=%b B=%b BUS=%b lostA=%b lostB=%b",tx_a,tx_b,rx_bus,lost_a,lost_b);
        #1 $finish;
    end
endmodule
