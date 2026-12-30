// AI가 EDA 과정에서 제안할 수 있는 자원 공유 예제다. 외부 모델이 RTL 변경이나 합성 순서를 제안할 수 있다.
// 여기서는 변경 전후 회로만 구현한다. 동등성 검증과 전력, 성능, 면적 평가는 별도로 수행한다.
module ch03_resource_sharing #(
    parameter WIDTH = 8 // 양수 비트 폭을 사용하며 부호 없는 연산 결과는 지정한 폭만 남긴다.
)(
    input wire [WIDTH-1:0] a, b, c,
    input wire sel,
    output wire [WIDTH-1:0] y_original, y_rewritten
);
    wire [WIDTH-1:0] sum_ab, sum_ac, selected;
    // 기존 구조에서는 두 합을 각각 계산한 뒤 하나를 선택한다.
    assign sum_ab = a + b;
    assign sum_ac = a + c;
    assign y_original = sel ? sum_ab : sum_ac;
    // 변경 구조에서는 피연산자를 먼저 선택한 뒤 한 번만 더한다.
    assign selected = sel ? b : c;
    assign y_rewritten = a + selected;
    // 동일한 폭의 이진 입력에서는 오버플로를 포함해 결과가 같다. X 또는 Z가 포함되면 달라질 수 있다.
    // sel에서 출력까지의 지연이 변할 수 있다. 합성 도구가 자동으로 자원을 공유할 수도 있다.
endmodule
