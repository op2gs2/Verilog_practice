`timescale 1ns/1ps
// 동기식 FIFO다. DEPTH는 2 이상이며 상승 에지 직전의 저장 개수로 요청을 판단한다.
// 가득 차면 읽기만, 비어 있으면 쓰기만 허용한다.
module ch06_fifo #(parameter WIDTH=8, DEPTH=4, AF=1, AE=1)
    (input clk, rst, wr, rd, input [WIDTH-1:0] din,
     output [WIDTH-1:0] dout, output valid, full, empty,
     output almost_full, almost_empty,
     output reg [$clog2(DEPTH+1)-1:0] count);
    reg [$clog2(DEPTH)-1:0] wp, rp;
    wire push, pop;
    // count는 DEPTH까지 표현하고 포인터는 DEPTH-1까지만 표현한다.
    assign full = (count == DEPTH);
    assign empty = (count == 0);
    // AF와 AE는 워드 단위의 임계값이며 각각 1부터 DEPTH 사이에서 정한다.
    assign almost_full = (count > DEPTH-AF);
    assign almost_empty = (count < AE);
    assign push = !rst && wr && !full;
    assign pop = !rst && rd && !empty;

    // 읽기를 수락하면 상승 에지 이후 출력 레지스터에 응답이 나타난다.
    // 마지막 워드를 읽으면 FIFO가 비어도 해당 응답은 유효하다.
    ch06_ram #(.WIDTH(WIDTH), .DEPTH(DEPTH)) storage(
        .clk(clk), .rst(rst), .wr(push), .rd(pop), .wa(wp), .ra(rp),
        .din(din), .dout(dout), .valid(valid));

    always @(posedge clk) begin
        if (rst) begin
            wp <= 0;
            rp <= 0;
            count <= 0;
        end else begin
            // 마지막 주소에서 명시적으로 0으로 돌아가므로 깊이가 2의 거듭제곱이 아니어도 된다.
            if (push) wp <= (wp == DEPTH-1) ? 0 : wp + 1'b1;
            if (pop)  rp <= (rp == DEPTH-1) ? 0 : rp + 1'b1;
            case ({push, pop})
                2'b10: count <= count + 1'b1;
                2'b01: count <= count - 1'b1;
                // 두 요청을 모두 수락하거나 모두 거절하면 저장 개수가 유지된다.
                default: count <= count;
            endcase
        end
    end
endmodule
