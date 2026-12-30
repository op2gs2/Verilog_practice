# Ch02 예상 결과와 해설

아래 값은 코드에서 도출한 예상값이다. x와 z는 4상태 시뮬레이터를 전제로 한다. [전체 목록](README.md)

## 01. 4상태 논리와 동등 비교

[설계](01_four_state_x_comparison/design.v) · [테스트벤치](01_four_state_x_comparison/testbench.v)

0, 1, x(미지 값), z(고임피던스)를 구분한다. ==는 판단이 불가능하면 x를 반환한다. ===는 x와 z까지 그대로 비교해 0 또는 1을 반환한다.

**예상 결과**　a가 x이면 (a == 1'bx)는 x, (a === 1'bx)는 1이다. a가 0, 1, z이면 후자는 0이다. 실제 회로에서 미지 전압을 검출하는 기능은 아니다.

## 02. 공유 버스와 고임피던스

[설계](02_wire_tri_shared_bus/design.v) · [테스트벤치](02_wire_tri_shared_bus/testbench.v)

wire와 tri의 구동값 결정 규칙은 같다. z는 해당 드라이버가 0이나 1을 강제하지 않는 상태다.

**예상 결과**　구동 없음 → A만 활성 → B만 활성 → 양쪽 활성 순서에서 버스는 z → 1 → 0 → x로 바뀐다. 마지막 x는 세기가 같은 두 드라이버의 충돌이다.

## 03. 특수 넷의 구동값 결정

[설계](03_other_net_types/design.v) · [테스트벤치](03_other_net_types/testbench.v)

wand와 wor는 여러 구동값을 각각 AND와 OR로 결합한다. tri0와 tri1은 다른 구동이 없을 때 기본 풀다운과 풀업을 제공한다.

**예상 결과**　1과 0을 함께 구동하면 wand=0, wor=1이다. 별도 구동이 없으면 tri0=0, tri1=1이다. supply0=0, supply1=1이다.

## 04. 스칼라와 벡터

[설계](04_scalar_and_vector/design.v) · [테스트벤치](04_scalar_and_vector/testbench.v)

범위 없는 wire는 1비트 스칼라다. [7:0]은 8비트 벡터다. 단일 인덱스는 한 비트, 범위는 연속된 여러 비트를 선택한다.

**예상 결과**　10101100에서 7번과 3번 비트는 모두 1이다. 상위 4비트는 1010, 하위 4비트는 1100이다.

## 05. 메모리 배열의 인덱스

[설계](05_memory_array_index/design.v) · [테스트벤치](05_memory_array_index/testbench.v)

memory[2][3]에서 첫 인덱스는 워드 주소, 다음 인덱스는 그 워드 안의 비트 위치다. 각 워드는 8비트다.

**예상 결과**　memory[2]는 8'b00001111이며 memory[2][3]은 1'b1이다.

## 06. 상수의 폭과 부호 확장

[설계](06_constant_size_sign/design.v) · [테스트벤치](06_constant_size_sign/testbench.v)

부호 없는 값의 폭을 늘리면 앞에 0을 채운다. 부호 있는 식을 확장할 때는 부호 비트를 복제한다. 폭을 줄이면 상위 비트가 사라진다.

**예상 결과**　four_bit=1010, eight_bit=00001010, truncated=0000, sign_extended=11111010이다. 마지막 값은 부호 있는 십진수 −6이다.

## 07. parameter와 localparam

[설계](07_parameter_localparam/design.v) · [테스트벤치](07_parameter_localparam/testbench.v)

인스턴스별로 parameter를 재정의할 수 있다. localparam은 모듈 내부에서 정해지며 외부에서 직접 재정의할 수 없다.

**예상 결과**　16진수 기준으로 8비트의 데이터와 최댓값은 aa와 ff, 16비트는 1234와 ffff다.

## 08. 벡터로 구성한 상수 표

[설계](08_parameter_vector_table/design.v) · [테스트벤치](08_parameter_vector_table/testbench.v)

8비트 상수 네 개를 32비트 parameter 하나로 결합한다. 배열 인덱스 대신 비트 범위를 지정해 항목을 읽는다.

**예상 결과**　0번 항목은 8'h11, 2번 항목은 8'h33이다. 2번 항목의 최하위 비트는 1이다.

## 09. wire와 reg로 기술한 조합 논리

[설계](09_wire_vs_reg_comb/design.v) · [테스트벤치](09_wire_vs_reg_comb/testbench.v)

assign은 넷을 계속 구동한다. always @(*) 안에서는 변수에 절차적으로 대입한다. 모든 경로에서 값을 정하면 reg로도 조합 논리를 기술할 수 있다.

**예상 결과**　두 AND 출력은 입력 00, 01, 10에서는 모두 0이고 11에서는 모두 1이다.

## 10. 불완전한 대입과 래치 추론

[설계](10_latch_inference/design.v) · [테스트벤치](10_latch_inference/testbench.v)

조합 블록의 일부 경로에서 출력값이 정해지지 않으면 이전 값을 기억할 래치가 생길 수 있다. 블록 첫머리에 기본값을 주면 이를 예방할 수 있다.

**예상 결과**　활성 상태에서 두 출력에 1을 전달한 뒤 비활성화한다. 래치는 1을 유지하고 기본값을 준 조합 출력은 0이 된다.

## 11. 플립플롭과 비동기 리셋

[설계](11_flipflop_clock_reset/design.v) · [테스트벤치](11_flipflop_clock_reset/testbench.v)

posedge clk에서 d를 저장한다. negedge rst_n은 클록을 기다리지 않고 출력을 초기화한다. 순차 RTL에는 보통 논블로킹 대입을 쓴다.

**예상 결과**　리셋 직후와 첫 상승 에지 전에는 0이다. d=1을 저장한 뒤 하강 에지에서 d를 0으로 바꿔도 1을 유지한다. 다음 상승 에지에서 0이 된다.

## 12. 시뮬레이션 시간과 지연

[설계](12_delay_timescale/design.v) · [테스트벤치](12_delay_timescale/testbench.v)

`timescale 1ns/1ps에서 #10은 현재 절차의 진행을 10 ns 늦춘다. 같은 순차 블록의 대기 시간은 누적된다.

**예상 결과**　관찰 시각과 y는 각각 1 ns에서 0, 12 ns에서 1, 18 ns에서 0이다.

## 13. 산술·관계·동등 연산

[설계](13_arithmetic_relational/design.v) · [테스트벤치](13_arithmetic_relational/testbench.v)

8비트 두 수의 합에는 최대 9비트, 곱에는 최대 16비트가 필요하다. 나눗셈과 나머지는 제수가 0일 때 이 예제에서 0을 반환하도록 정했다.

**예상 결과**　a=10, b=3이면 합 13, 차 7, 곱 30, 정수 몫 3, 나머지 1이다. a>b는 1, a==b는 0이다.

## 14. 비트 연산과 논리 연산

[설계](14_bitwise_vs_logical/design.v) · [테스트벤치](14_bitwise_vs_logical/testbench.v)

&는 같은 위치의 비트끼리 연산한다. &&는 각 피연산자 전체를 참과 거짓으로 해석해 한 비트를 반환한다. ~와 !도 같은 차이가 있다.

**예상 결과**　0101과 0011의 비트 AND는 0001이다. 두 값 모두 0이 아니므로 논리 AND는 1이다. a를 0으로 바꾸면 !a는 1이다.

## 15. 축약 연산자

[설계](15_reduction_operators/design.v) · [테스트벤치](15_reduction_operators/testbench.v)

한 벡터의 모든 비트를 결합해 결과 한 비트를 만든다. AND는 전부 1인지, OR는 하나라도 1인지, XOR는 1의 개수가 홀수인지 검사한다.

**예상 결과**　1011의 축약 AND, OR, XOR, NAND, NOR 결과는 순서대로 0, 1, 1, 1, 0이다.

## 16. 시프트와 부호

[설계](16_shift_and_signed/design.v) · [테스트벤치](16_shift_and_signed/testbench.v)

오른쪽 논리 시프트는 0을 채운다. 산술 오른쪽 시프트는 왼쪽 피연산자가 signed일 때 부호 비트를 채운다.

**예상 결과**　00001111 << 2는 00111100이다. 11111000을 두 자리 오른쪽으로 밀면 >>는 00111110, signed 값의 >>>는 11111110(−2)이다.

## 17. 결합과 반복

[설계](17_concat_and_repeat/design.v) · [테스트벤치](17_concat_and_repeat/testbench.v)

{a,b}는 왼쪽에 a, 오른쪽에 b를 놓는다. {N{a}}는 a를 상수 N번 반복한다.

**예상 결과**　a=0101, b=0011이면 결합은 01010011, a를 두 번 반복하면 01010101, 0을 여덟 번 반복하면 00000000이다.

## 18. 조건 연산자와 멀티플렉서

[설계](18_ternary_mux/design.v) · [테스트벤치](18_ternary_mux/testbench.v)

select ? a : b는 선택 신호가 1이면 a, 0이면 b를 고른다. 1비트 선택 신호가 x나 z이면 두 후보의 같은 비트는 유지하고 다른 비트는 x가 된다.

**예상 결과**　select=0이면 8'h55, select=1이면 8'haa다.

## 19. 명시적 절단과 정보 손실 검사

[설계](19_width_truncation_guard/design.v) · [테스트벤치](19_width_truncation_guard/testbench.v)

16비트 길이에서 [7:0]만 취한다. 상위 [15:8]을 축약 OR하면 버리는 비트 중 1이 있는지 알 수 있다.

**예상 결과**　길이 100은 하위 바이트 100과 플래그 0을 낸다. 1024는 하위 바이트 0과 플래그 1을 낸다.

## 20. 시뮬레이션에서 x와 z 검출

[설계](20_xz_detection/design.v) · [테스트벤치](20_xz_detection/testbench.v)

축약 XOR는 한 비트라도 x 또는 z이면 x가 된다. 이 결과를 1'bx와 ===로 비교하면 확정된 0 또는 1을 얻는다.

**예상 결과**　모두 알려진 입력은 0, x가 있는 입력은 1, z가 있는 입력도 1이다. 4상태 시뮬레이션에서 검증할 때 사용한다.

## 21. 린트 점검용 폭 불일치

[설계](21_lint_width_mismatch/design.v) · [테스트벤치](21_lint_width_mismatch/testbench.v)

16비트를 8비트에 암시적으로 대입해 정보 손실을 보여 준다. 린트 경고 여부는 도구와 설정에 따라 달라진다. 실제 설계에서는 잘리는 비트의 의미를 먼저 확인한다.

**예상 결과**　16'h1234를 넣으면 암시적 대입과 명시적 선택 모두 8'h34가 된다. 버린 상위 바이트가 0이 아니므로 플래그는 1이다.
