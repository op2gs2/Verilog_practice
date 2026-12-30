// 반가산기와 전가산기 검증
// 입력 올림의 유무에 따라 합과 올림이 어떻게 달라지는지 확인한다. 불일치 횟수가 0이면 통과한다.

`timescale 1ns/1ps

module tb_adders;
    reg a, b, cin;
    wire ha_sum, ha_carry;
    wire fa_sum, fa_cout;
    reg expected_ha_sum, expected_ha_carry;
    reg expected_fa_sum, expected_fa_cout;
    integer i;
    integer errors;

    half_adder u_half (.a(a), .b(b), .sum(ha_sum), .carry(ha_carry));
    full_adder_structural u_full (
        .a(a), .b(b), .cin(cin), .sum(fa_sum), .cout(fa_cout)
    );

    // 이진 입력 세 개의 모든 조합을 검사한다.
    initial begin
        errors = 0;
        for (i = 0; i < 8; i = i + 1) begin
            // 정수 인덱스에서 하위 3비트만 사용한다.
            {a, b, cin} = i;
            #1;

            // 반가산기 계산에는 cin이 들어가지 않는다.
            expected_ha_sum   = a ^ b;
            expected_ha_carry = a & b;

            expected_fa_sum  = a ^ b ^ cin;
            // 입력 세 개 중 둘 이상이 1이면 전가산기의 올림이 1이다.
            expected_fa_cout = (a & b) | (a & cin) | (b & cin);

            if ((ha_sum !== expected_ha_sum) ||
                (ha_carry !== expected_ha_carry) ||
                (fa_sum !== expected_fa_sum) ||
                (fa_cout !== expected_fa_cout)) begin
                errors = errors + 1;
                $display("ERROR: a=%b b=%b cin=%b", a, b, cin);
            end
        end

        if (errors == 0)
            $display("TEST PASS: half_adder_and_full_adder");
        else
            $display("TEST FAIL: half_adder_and_full_adder errors=%0d", errors);
        $finish;
    end
endmodule
