// 13. 상승·하강·구동 해제 지연
// 지연은 출력의 전환 방향으로 고른다. #(3, 5, 7)은 각각 1로 바뀔 때 3 ns, 0으로 바뀔 때 5 ns, z로 바뀔 때 7 ns를 뜻한다.
// 인버터는 입력이 상승하면 출력이 하강하므로 하강 지연을 적용한다.

`timescale 1ns/1ps

module rise_fall_turnoff (
    input wire data,en,
    output wire invert_out,
    output wire tristate_out
);
    not    #(3, 5)    u_inv (invert_out,data);
    bufif1 #(3, 5, 7) u_tri (tristate_out,data,en);
endmodule

module tb_rise_fall_turnoff;
    reg data,en;
    wire inverted,tri_out;
    rise_fall_turnoff dut(data,en,inverted,tri_out);
    initial begin
        $monitor("t=%0.3f ns data=%b enable=%b inverted=%b tri=%b",
                 $realtime,data,en,inverted,tri_out);
        data=0; en=1;  // 초기 출력이 안정될 시간을 둔다.
        #20 data=1;    // 인버터는 25 ns에 하강하고 버퍼는 23 ns에 상승한다.
        #10 en=0;      // 30 ns에 해제 요청을 받아 37 ns에 z가 된다.
        #15 data=0;
        #10 en=1;      // 55 ns에 다시 활성화해 60 ns에 0을 구동한다.
        #15 $finish;
    end
endmodule
