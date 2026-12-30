// 순서가 보장된 단일 평문 스트림에서 ASCII 문자열 TEST(16진수 54 45 53 54)를 찾는다.
// valid가 0이면 바이트를 받지 않는다. start_of_stream은 이력을 지우며 첫 유효 바이트와 동시에 올 수 있다.
// TCP 재조립, TLS 복호화, 정규화, 연결 추적은 외부에서 처리한다고 가정한다.
module ch03_stream_pattern_matcher (
    input wire clk, rst, start_of_stream, valid,
    input wire [7:0] data,
    output reg match_pulse
);
    localparam [31:0] MARKER = 32'h54455354;
    reg [23:0] history;
    reg [1:0] seen; // 이전에 받은 유효 바이트 수를 최대 3까지 기록한다.
    always @(posedge clk) begin
        if (rst) begin
            history <= 24'd0;
            seen <= 2'd0;
            match_pulse <= 1'b0;
        end else begin
            match_pulse <= 1'b0;
            if (start_of_stream) begin
                history <= valid ? {16'd0,data} : 24'd0;
                seen <= valid ? 2'd1 : 2'd0;
            end else if (valid) begin
                if ((seen == 2'd3) && ({history,data} == MARKER))
                    match_pulse <= 1'b1;
                history <= {history[15:0],data};
                if (seen != 2'd3)
                    seen <= seen + 2'd1;
            end
        end
    end
    // 패턴을 완성하면 한 클록 동안 검출을 알린다. 이 모듈에는 버퍼와 차단 기능이 없다. 인라인 차단에는 판정 전 데이터 전달을 보류할 장치가 필요하다.
endmodule
