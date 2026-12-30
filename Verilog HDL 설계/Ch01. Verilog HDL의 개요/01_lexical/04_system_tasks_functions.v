// 시스템 태스크와 함수
// $display는 줄을 바꾸고 $write는 이어서 출력한다. $strobe는 현재 시간 슬롯의 갱신이 끝난 값을 보여 준다.
// $time은 시간을 반환한다. $signed와 $unsigned는 같은 비트열의 부호 해석을 바꾼다. $finish는 시뮬레이션을 끝낸다.

`timescale 1ns/1ps

module system_tasks_functions;
    reg clock;
    reg [7:0] raw_byte;

    initial begin
        clock = 1'b0;
        raw_byte = 8'hFF;
        // 시간 표시 단위를 ns로 정한다.
        $timeformat(-9, 0, " ns", 10);
        // 시뮬레이터의 VCD 파형 파일 이름을 지정한다.
        $dumpfile("system_tasks_functions.vcd");
        // 파형에 기록할 신호 범위를 정한다.
        $dumpvars(0, system_tasks_functions);

        // 태스크의 인수 안에서 $time 함수를 평가한다.
        $display("[task] simulation begins: %0t", $time);
        $write("[write] no newline, ");
        $display("[display] newline");

        $display("[function] signed=%0d unsigned=%0d",
                 $signed(raw_byte), $unsigned(raw_byte));

        // 관찰하는 인수가 바뀌면 다시 출력한다.
        $monitor("[monitor] at %0t clock=%b", $time, clock);
        #5 clock = 1'b1;
        $strobe("[strobe] at %0t clock=%b", $time, clock);
        #5 clock = 1'b0;
        #1 $finish;
    end
endmodule
