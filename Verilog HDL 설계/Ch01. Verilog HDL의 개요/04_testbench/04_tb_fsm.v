// 상태 기계의 경보 검증
// 직전 유효 이벤트와 현재 이벤트의 조합에 따라 경보를 확인한다. 유효하지 않은 주기가 상태에 미치는 영향도 살펴본다.

`timescale 1ns/1ps

module tb_fsm;
    reg clk;
    reg rst_n;
    reg event_valid;
    reg event_bad;
    wire alert;
    integer errors;

    two_bad_event_detector u_dut (
        .clk(clk), .rst_n(rst_n),
        .event_valid(event_valid), .event_bad(event_bad), .alert(alert)
    );

    always #5 clk = ~clk;

    // 입력 인가와 검사를 task로 묶어 재사용한다.
    task drive_event;
        input valid_value;
        input bad_value;
        input expected_alert;
        begin
            // 다음 상승 에지 전에 입력을 준비한다.
            @(negedge clk);
            event_valid = valid_value;
            event_bad   = bad_value;
            @(posedge clk);
            // 상태 레지스터가 갱신된 뒤 검사한다.
            #1;
            if (alert !== expected_alert) begin
                errors = errors + 1;
                $display("ERROR: valid=%b bad=%b alert=%b expected=%b",
                         valid_value, bad_value, alert, expected_alert);
            end
        end
    endtask

    initial begin
        clk = 0; rst_n = 0;
        event_valid = 0; event_bad = 0; errors = 0;
        #1;
        if (alert !== 1'b0) begin
            errors = errors + 1;
            $display("ERROR: reset did not clear alert");
        end
        @(negedge clk); rst_n = 1;

        // 첫 번째 이상만으로는 경보가 발생하지 않는다.
        drive_event(1'b1, 1'b1, 1'b0);
        drive_event(1'b0, 1'b0, 1'b0);
        // 다음 유효 이벤트도 이상이면 경보가 발생한다.
        drive_event(1'b1, 1'b1, 1'b1);
        drive_event(1'b1, 1'b1, 1'b1);
        drive_event(1'b1, 1'b0, 1'b0);
        drive_event(1'b1, 1'b1, 1'b0);
        drive_event(1'b1, 1'b0, 1'b0);
        drive_event(1'b1, 1'b1, 1'b0);
        drive_event(1'b1, 1'b1, 1'b1);

        if (errors == 0)
            $display("TEST PASS: two_bad_event_detector_fsm");
        else
            $display("TEST FAIL: two_bad_event_detector_fsm errors=%0d", errors);
        $finish;
    end
endmodule
