// 전처리 헤더와 중복 포함 방지
// 같은 전처리 범위에서 DEMO_MACROS_VH가 이미 정의되었다면 본문을 건너뛴다. 매크로 정의만으로 레지스터가 생기지 않는다.

`ifndef DEMO_MACROS_VH
`define DEMO_MACROS_VH

// 이름을 숫자 3으로 치환한다.
`define SCALE_VALUE 3

// 우선순위를 유지하도록 인수와 전체 식을 각각 괄호로 감싼다.
`define SQUARE(x) ((x) * (x))

`endif
