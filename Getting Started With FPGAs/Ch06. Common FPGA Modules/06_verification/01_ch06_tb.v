`timescale 1ns/1ps
// 상승 에지 전에 입력을 설정하고 레지스터 갱신 이후 결과를 확인한다.
module ch06_tb;
    reg clk, rst, load, step, wr, rd;
    reg [1:0] sel;
    reg [3:0] data;
    reg [7:0] din, wa, ra;
    integer i, j, checks, errors;
    wire mux_y, serial, tap, complete;
    wire [3:0] routes, parallel, stages, word_out, led_a, led_b;
    wire [2:0] state, count;
    wire done, ram_valid, valid, full, empty, af, ae;
    wire [15:0] ram_data;
    wire [7:0] dout;
    reg [2:0] expected [0:6];

    ch06_mux mux(data, sel, mux_y);
    ch06_demux demux(mux_y, sel, routes);
    ch06_pipo hold(clk, rst, load, data, parallel);
    ch06_piso sender(clk, rst, load, step, data, serial);
    ch06_receiver receiver(clk, rst, step && !load, serial, tap, stages, word_out, complete);
    ch06_lfsr lfsr(clk, rst, state, done);
    ch06_led #(.LIMIT(7)) binary_led(clk, rst, sel, led_a);
    ch06_led #(.USE_LFSR(1), .N(3)) feedback_led(clk, rst, sel, led_b);
    ch06_ram ram(clk, rst, wr, rd, wa, ra, {8'hAB,din}, ram_data, ram_valid);
    ch06_fifo #(.AF(2), .AE(2)) fifo(clk, rst, wr, rd, din, dout, valid, full, empty, af, ae, count);

    task tick;
        begin
            #5 clk = 1;
            #1; // 논블로킹 할당의 결과가 반영되도록 기다린다.
            #4 clk = 0;
        end
    endtask

    task verify;
        input ok;
        input [8*48-1:0] label_text;
        begin
            checks = checks + 1;
            if (ok !== 1'b1) begin
                errors = errors + 1;
                $display("실패 %s 시각 %0t", label_text, $time);
            end
        end
    endtask

    task restart;
        begin
            rst=1; wr=0; rd=0; load=0; step=0;
            tick;
            rst=0;
        end
    endtask

    // 예상 포인터는 다음에 사용할 주소다. 이 예제의 데이터는 모두 0이 아닌 ASCII 문자다.
    // 따라서 예상 응답이 0이면 유효한 읽기 응답이 없다는 뜻이다.
    task transaction;
        input w, r;
        input [7:0] payload, response;
        input integer n, next_w, next_r;
        begin
            wr=w; rd=r; din=payload;
            tick;
            verify(count == n && fifo.wp == next_w && fifo.rp == next_r, "FIFO 저장 개수와 포인터");
            verify(full == (n==4) && empty == (n==0), "FIFO 포화와 비움");
            verify(af == (n>2) && ae == (n<2), "FIFO 임계값");
            verify(valid == (response!=0), "FIFO 읽기 유효 신호");
            if (response!=0) verify(dout == response, "FIFO 출력 순서");
            $display("쓰기=%b 읽기=%b 입력=%h W=%d R=%d 개수=%d 유효=%b 출력=%h",
                     wr, rd, din, fifo.wp, fifo.rp, count, valid, dout);
        end
    endtask

    initial begin
        clk=0; checks=0; errors=0; data=0; sel=0; wa=3; ra=9; din=0;
        restart;
        for (i=0; i<16; i=i+1)
            for (j=0; j<4; j=j+1) begin
                data=i; sel=j; #1;
                verify(mux_y == ((i >> j) & 1), "MUX 선택");
                verify(routes == (data & (4'b0001 << j)), "DEMUX 분배");
            end

        // 병렬 적재가 우선한다. 네 비트를 전송하기 전에 한 클록 대기한다.
        for (i=0; i<16; i=i+1) begin
            if (i==13) restart; // 학습 노트의 초기 상태와 맞추기 위해 0으로 초기화한다.
            load=1; step=1; data=i; tick;
            data=0; load=0; step=0; tick;
            verify(parallel == i && !complete, "PIPO 유지와 대기");
            step=1;
            for (j=0; j<4; j=j+1) begin
                verify(serial == parallel[j], "에지 직전 최하위 비트");
                tick;
                verify(complete == (j==3), "SIPO 유효 시점");
                if (i==13) $display("송신=%b 수신=%b 유효=%b", sender.tx, stages, complete);
            end
            verify(word_out == i && stages == i && tap == parallel[0], "직렬 전송과 SISO 출력");
        end

        restart;
        expected[0]=0; expected[1]=1; expected[2]=3; expected[3]=6;
        expected[4]=5; expected[5]=2; expected[6]=4;
        for (i=1; i<=28; i=i+1) begin
            sel=i%4; tick;
            verify(state == expected[i%7] && done == (i%7==6), "LFSR 상태와 펄스");
            verify(led_a == (((i/7)%2) << sel) && led_b == led_a, "두 LED 타이머");
        end
        // 상승 에지 사이에 금지 상태를 주입해 복구 동작을 검사한다.
        lfsr.state=3'b111; tick;
        verify(state == 0, "LFSR 고정 상태 복구");

        restart;
        wr=1; wa=3; din=100; tick;
        wa=9; din=200; ra=3; rd=1; tick;
        verify(ram_valid && ram_data == 16'hAB64, "RAM 다른 주소 동시 접근");
        wr=0; ra=9; rd=0; tick;
        verify(!ram_valid && ram_data == 16'hABC8, "무효 데이터 표시");
        rd=1; tick;
        verify(ram_valid && ram_data == 16'hABC8, "RAM 유효 응답");

        restart;
        // 인수 순서: 쓰기, 읽기, 입력, 예상 응답, 저장 개수, 쓰기 위치, 읽기 위치
        transaction(0, 1, 0,   0,   0, 0, 0);
        transaction(1, 0, "A", 0,   1, 1, 0);
        transaction(1, 0, "B", 0,   2, 2, 0);
        transaction(1, 0, "C", 0,   3, 3, 0);
        transaction(0, 1, 0,   "A", 2, 3, 1);
        transaction(1, 0, "D", 0,   3, 0, 1);
        transaction(1, 0, "E", 0,   4, 1, 1);
        transaction(1, 0, "X", 0,   4, 1, 1);
        transaction(1, 1, "X", "B", 3, 1, 2);
        transaction(1, 1, "F", "C", 3, 2, 3);
        transaction(0, 1, 0,   "D", 2, 2, 0);
        transaction(0, 1, 0,   "E", 1, 2, 1);
        transaction(0, 1, 0,   "F", 0, 2, 2);
        transaction(1, 1, "G", 0,   1, 3, 2);
        transaction(0, 1, 0,   "G", 0, 3, 3);
        if (errors==0) $display("통과: 검사 %0d개", checks);
        else $display("실패: %0d개 / 전체 %0d개", errors, checks);
        $finish;
    end
endmodule
