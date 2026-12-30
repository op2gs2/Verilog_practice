// 각 쌍은 모든 0과 1 입력에서 동일하다. 4상태 시뮬레이션에서는 b가 X이면 b 
//  ~b도 X가 될 수 있다. 이 예제는 지연이나 해저드를 평가하지 않는다.
module ch03_boolean_algebra (
    input wire a, b, c,
    output wire [5:0] original, simplified
);
    // 흡수 법칙에 따라 AB + A = A가 된다.
    assign original[0]   = (a & b) | a;
    assign simplified[0] = a;

    // 인수분해와 보수 법칙을 적용하면 AB + AB' = A가 된다.
    assign original[1]   = (a & b) | (a & ~b);
    assign simplified[1] = a;

    // 드모르간 법칙을 두 가지 형태로 확인한다.
    assign original[2]   = ~(a & b);
    assign simplified[2] = ~a | ~b;
    assign original[3]   = ~(a | b);
    assign simplified[3] = ~a & ~b;

    // 분배 법칙에 따라 AB + AC = A(B + C)가 된다.
    assign original[4]   = (a & b) | (a & c);
    assign simplified[4] = a & (b | c);

    // AND, OR, NOT의 조합으로 XOR를 표현한다.
    assign original[5]   = (a & ~b) | (~a & b);
    assign simplified[5] = a ^ b;
endmodule
