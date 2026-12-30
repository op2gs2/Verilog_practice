// 외부 HTTP 파서가 확정한 메타데이터를 검사한다. metadata_valid가 1일 때 입력이 안정적이어야 한다.
// GET과 POST만 허용하고 경로 허용 여부와 본문 길이를 검사한다.
// HTTP 원문 분석, TCP 재조립, TLS 처리, URL 정규화와 애플리케이션 내부 상태 분석은 범위에서 제외한다.
module ch03_http_policy_checker #(
    parameter [31:0] MAX_BODY_BYTES = 32'd4096
)(
    input wire metadata_valid, parse_ok, route_allowed,
    input wire [1:0] method_id,
    input wire [31:0] body_bytes,
    output wire decision_valid, allow, block
);
    localparam [1:0] METHOD_GET = 2'd1;
    localparam [1:0] METHOD_POST = 2'd2;
    wire method_allowed, length_allowed, policy_ok;
    assign method_allowed = (method_id == METHOD_GET) |
                            (method_id == METHOD_POST);
    assign length_allowed = (body_bytes <= MAX_BODY_BYTES);
    assign policy_ok = parse_ok & route_allowed & method_allowed & length_allowed;
    assign decision_valid = metadata_valid;
    assign allow = metadata_valid & policy_ok;
    assign block = metadata_valid & ~policy_ok;
    // 이진 입력에서 allow와 block은 동시에 1이 되지 않는다. metadata_valid가 0이면 둘 다 0이며 상위 모듈은 요청을 보류해야 한다.
    // 결과가 유효할 때 파싱 실패는 차단한다. 상위 파서는 메시지 경계와 실제 본문 길이를 검증해야 한다.
    // 실제 시스템에서는 연결 상태, 버퍼, 역압, 프로토콜 준수, 장애 대응과 서비스 가용성을 추가로 검증한다.
endmodule
