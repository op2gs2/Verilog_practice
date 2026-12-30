// 카르노 맵의 BC 열은 그레이 코드 순서로 배열한다. F = Σm(0,1,2,3,5,7)
// BC     00  01  11  10
// A=0     1   1   1   1
// A=1     0   1   1   0
// 첫 행 네 칸은 ~A, 가운데 두 열 네 칸은 C이다. 따라서 B를 제거할 수 있다.
module ch03_karnaugh_map (
    input wire a, b, c,
    output wire y_sop, y_minimized
);
    // 출력이 1인 최소항을 모두 OR로 연결한 표준 곱의 합이다.
    assign y_sop = (~a & ~b & ~c) | (~a & ~b & c)
                 | (~a & b & ~c)  | (~a & b & c)
                 | (a & ~b & c)   | (a & b & c);
    assign y_minimized = ~a | c;
    // 두 식 모두 3입력 LUT 하나에 들어간다. 입력 의존성이 줄어도 물리 LUT 수는 같을 수 있다.
endmodule
