// 같은 함수를 FPGA의 LUT 모델과 ASIC의 게이트 연결로 표현한다. 실제 물리 자원은 합성 대상에 따라 달라진다.
// LUT 모델에는 01_generic_lut.v가 필요하다.
module ch03_fpga_vs_asic (
    input wire a, b, c,
    output wire y_fpga, y_asic
);
    wire ab;
    ch03_generic_lut #(.K(3), .INIT(8'hEA)) lut_inst (
        .addr({a,b,c}), .y(y_fpga)
    );
    and g_and(ab, a, b);
    or  g_or(y_asic, ab, c);
    // ASIC에서는 AO21 셀 하나에 매핑할 수 있다. FPGA의 재구성에는 설정 메모리와 선택 가능한 배선이 필요하다.
    // 실제 전력, 지연, 면적은 매핑 결과와 공정, 동작 조건에 따라 달라진다.
endmodule
