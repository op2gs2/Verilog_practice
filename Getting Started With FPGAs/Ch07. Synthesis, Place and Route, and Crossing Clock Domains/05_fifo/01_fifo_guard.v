`timescale 1ns/1ps
// 비동기 FIFO 외부의 접근 제어 예제다. 저장소와 포인터 동기화는 FIFO IP가 담당한다.
// 쓰기 요청과 가득 참 신호는 쓰기 영역에서만 사용한다.
// 읽기 요청과 비어 있음 신호는 읽기 영역에서만 사용한다.
module ch07_fifo_guard(input wr_request, full, rd_request, empty,
                       output wire wr_en, rd_en);
    assign wr_en = wr_request & ~full;
    assign rd_en = rd_request & ~empty;
endmodule
