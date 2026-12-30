// 명령 필터 검증
// 정상·차단·유휴 입력에서 유효, 통과, 경보 세 플래그를 함께 검사한다. 앞 주기의 판정이 남는지도 확인한다.

`timescale 1ns/1ps

module tb_command_filter;
    reg clk, rst_n, valid_in;
    reg [7:0] opcode_in;
    wire valid_out, pass_out, alert_out;
    integer errors;

    command_filter #(.BLOCKED_OPCODE(8'hA5)) u_dut (
        .clk(clk), .rst_n(rst_n),
        .valid_in(valid_in), .opcode_in(opcode_in),
        .valid_out(valid_out), .pass_out(pass_out), .alert_out(alert_out)
    );

    always #5 clk = ~clk;

    // 한 번의 입력과 예상 플래그를 태스크로 묶는다.
    task check_command;
        input test_valid;
        input [7:0] test_opcode;
        input expected_valid;
        input expected_pass;
        input expected_alert;
        begin
            // 상승 에지 전에 입력을 바꾼다.
            @(negedge clk);
            valid_in = test_valid;
            opcode_in = test_opcode;
            @(posedge clk);
            // 모든 출력 갱신이 끝난 뒤 비교한다.
            #1;
            if ({valid_out, pass_out, alert_out} !==
                {expected_valid, expected_pass, expected_alert}) begin
                errors = errors + 1;
                $display("ERROR: opcode=%h valid=%b -> got=%b%b%b expected=%b%b%b",
                         test_opcode, test_valid,
                         valid_out, pass_out, alert_out,
                         expected_valid, expected_pass, expected_alert);
            end
        end
    endtask

    initial begin
        clk = 0; rst_n = 0; valid_in = 0; opcode_in = 0; errors = 0;
        #1;
        if ({valid_out, pass_out, alert_out} !== 3'b000) begin
            errors = errors + 1;
            $display("ERROR: reset outputs are not 000");
        end
        @(negedge clk); rst_n = 1;

        // 정상 명령은 통과해야 한다.
        check_command(1'b1, 8'h10, 1, 1, 0);
        // 차단 명령은 경보를 발생시켜야 한다.
        check_command(1'b1, 8'hA5, 1, 0, 1);
        check_command(1'b1, 8'hA5, 1, 0, 1);
        // 유휴 주기에는 명령 처리 표시가 없어야 한다.
        check_command(1'b0, 8'hA5, 0, 0, 0);
        check_command(1'b1, 8'hFF, 1, 1, 0);

        @(negedge clk); rst_n = 0;
        #1;
        if ({valid_out, pass_out, alert_out} !== 3'b000) begin
            errors = errors + 1;
            $display("ERROR: asynchronous reset outputs are not 000");
        end

        if (errors == 0)
            $display("TEST PASS: command_filter");
        else
            $display("TEST FAIL: command_filter errors=%0d", errors);
        $finish;
    end
endmodule
