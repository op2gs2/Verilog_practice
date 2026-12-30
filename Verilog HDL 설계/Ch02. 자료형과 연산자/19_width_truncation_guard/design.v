// 19. 명시적 절단과 정보 손실 검사 — 설계
// 16비트 길이에서 [7:0]만 취한다. 상위 [15:8]을 축약 OR하면 버리는 비트 중 1이 있는지 알 수 있다.

module length_guard (
    input  wire [15:0] packet_length,
    output wire [7:0] length_low,
    output wire overflow
);
    // 하위 8비트만 전달한다.
    assign length_low = packet_length[7:0];
    // 상위에 1이 있으면 원래 크기를 보존할 수 없다.
    assign overflow = |packet_length[15:8];
endmodule
