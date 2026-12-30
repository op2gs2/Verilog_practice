// 3입력 LUT의 선택 회로를 MUX 트리로 표현한다. SRAM 기반 LUT는 설정 비트를 저장하고 주소로 한 비트를 선택한다.
// 학습을 위해 config_bits를 외부 입력으로 노출했다. 실제 비트스트림 입력 포트와는 구분한다.
module ch03_lut_mux_tree (
    input wire [7:0] config_bits,
    input wire [2:0] addr,
    output wire y
);
    wire [3:0] stage0;
    wire [1:0] stage1;

    // 첫 단계에서 인접한 두 비트 중 하나를 선택한다.
    assign stage0[0] = addr[0] ? config_bits[1] : config_bits[0];
    assign stage0[1] = addr[0] ? config_bits[3] : config_bits[2];
    assign stage0[2] = addr[0] ? config_bits[5] : config_bits[4];
    assign stage0[3] = addr[0] ? config_bits[7] : config_bits[6];
    // 두 번째와 세 번째 단계에서 선택 범위를 좁혀 한 비트만 남긴다.
    assign stage1[0] = addr[1] ? stage0[1] : stage0[0];
    assign stage1[1] = addr[1] ? stage0[3] : stage0[2];
    assign y = addr[2] ? stage1[1] : stage1[0];
endmodule
