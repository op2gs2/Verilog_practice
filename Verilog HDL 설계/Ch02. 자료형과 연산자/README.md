# Ch02. 자료형과 연산자

21개 폴더에 설계와 테스트벤치가 한 쌍씩 들어 있다. 먼저 `design.v`에서 입력과 출력의 폭을 확인한다. 다음으로 `testbench.v`의 입력을 대입해 결과를 예상하고 [예상 결과와 해설](EXPECTED_RESULTS.md)에서 확인한다.

**폴더별로 따로 확인한다.** 각 폴더가 같은 모듈 이름 `testbench`를 사용하므로 여러 폴더의 소스를 한꺼번에 컴파일하면 이름이 충돌할 수 있다.

| 번호 | 예제 폴더 | 주제 |
|---:|---|---|
| 01 | [`01_four_state_x_comparison`](01_four_state_x_comparison/) | 4상태 논리와 동등 비교 |
| 02 | [`02_wire_tri_shared_bus`](02_wire_tri_shared_bus/) | 공유 버스와 고임피던스 |
| 03 | [`03_other_net_types`](03_other_net_types/) | 특수 넷의 구동값 결정 |
| 04 | [`04_scalar_and_vector`](04_scalar_and_vector/) | 스칼라와 벡터 |
| 05 | [`05_memory_array_index`](05_memory_array_index/) | 메모리 배열의 인덱스 |
| 06 | [`06_constant_size_sign`](06_constant_size_sign/) | 상수의 폭과 부호 확장 |
| 07 | [`07_parameter_localparam`](07_parameter_localparam/) | parameter와 localparam |
| 08 | [`08_parameter_vector_table`](08_parameter_vector_table/) | 벡터로 구성한 상수 표 |
| 09 | [`09_wire_vs_reg_comb`](09_wire_vs_reg_comb/) | wire와 reg로 기술한 조합 논리 |
| 10 | [`10_latch_inference`](10_latch_inference/) | 불완전한 대입과 래치 추론 |
| 11 | [`11_flipflop_clock_reset`](11_flipflop_clock_reset/) | 플립플롭과 비동기 리셋 |
| 12 | [`12_delay_timescale`](12_delay_timescale/) | 시뮬레이션 시간과 지연 |
| 13 | [`13_arithmetic_relational`](13_arithmetic_relational/) | 산술·관계·동등 연산 |
| 14 | [`14_bitwise_vs_logical`](14_bitwise_vs_logical/) | 비트 연산과 논리 연산 |
| 15 | [`15_reduction_operators`](15_reduction_operators/) | 축약 연산자 |
| 16 | [`16_shift_and_signed`](16_shift_and_signed/) | 시프트와 부호 |
| 17 | [`17_concat_and_repeat`](17_concat_and_repeat/) | 결합과 반복 |
| 18 | [`18_ternary_mux`](18_ternary_mux/) | 조건 연산자와 멀티플렉서 |
| 19 | [`19_width_truncation_guard`](19_width_truncation_guard/) | 명시적 절단과 정보 손실 검사 |
| 20 | [`20_xz_detection`](20_xz_detection/) | 시뮬레이션에서 x와 z 검출 |
| 21 | [`21_lint_width_mismatch`](21_lint_width_mismatch/) | 린트 점검용 폭 불일치 |

## always 블록 읽는 법

`always @(이벤트) begin … end`를 읽을 때는 먼저 **언제 실행되는가**, 그다음 **무슨 값을 대입하는가**를 구분한다. 시뮬레이션에서 always는 본문을 반복한다. 이 형태에서는 매 반복마다 지정한 이벤트를 기다린다. begin과 end는 여러 문장을 하나로 묶는다.

| 표기 | 실행 계기 | 대표적인 용도 |
|---|---|---|
| `always @(a or b)` 또는 `always @(a, b)` | a와 b 중 하나라도 값이 변할 때 | 명시적 감지 목록 |
| `always @(*)` 또는 `always @*` | 블록에서 읽는 신호의 값이 변할 때 | 조합논리 |
| `always @(posedge clk)` | clk의 상승 에지 | 상승 에지 플립플롭 |
| `always @(negedge clk)` | clk의 하강 에지 | 하강 에지 플립플롭 |
| `always @(posedge clk or negedge rst_n)` | clk의 상승 또는 rst_n의 하강 에지 | 0에서 활성화되는 비동기 리셋 |
| `always @(posedge clk or posedge rst)` | clk 또는 rst의 상승 에지 | 1에서 활성화되는 비동기 리셋 |
| `always #5 clk = ~clk;` | 5시간 단위마다 반전 | 테스트벤치의 클록 생성 |

감지 목록의 or는 이벤트를 나열한다. `@(a or b)`와 `@(a || b)`의 차이를 보자. a가 1일 때 b가 0에서 1로 바뀌면 앞쪽은 실행된다. 뒤쪽은 논리합 결과가 계속 1이므로 실행되지 않는다. MUX가 a, b, sel을 읽는데 목록에 sel을 빠뜨리면 sel만 바뀔 때 RTL 시뮬레이션에서 결과가 갱신되지 않는다. 조합논리에는 `@(*)`를 권장한다.

여러 always 블록은 서로 병렬로 동작한다. 같은 블록 안의 문장은 순서대로 처리한다. 블로킹 대입(`=`)은 다음 문장 전에 값을 바꾸고, 지연 없는 논블로킹 대입(`<=`)은 우변을 지금 평가한 뒤 같은 시뮬레이션 시각의 NBA 단계에서 좌변을 갱신한다. 한 클록을 더 기다린다는 뜻은 아니다.

테스트벤치에서 clk를 0으로 초기화하고 시간 단위가 1 ns이면 위 예제의 주기는 10 ns다. initial은 한 번만 실행된다. 대기나 지연 없이 끝없이 반복하는 always는 시뮬레이션 시간이 진행되지 않게 할 수 있다.

## 예제 09~11에서 저장 조건 찾기

| 예제 | 확인할 점 |
|---|---|
| 09 | wire와 reg로 기술해도 같은 조합논리가 될 수 있다. |
| 10 | 조합 블록에서 할당되지 않는 경로가 있어 이전 값을 유지하면 래치가 추론된다. |
| 11 | 클록 에지와 리셋 조건을 찾아 저장값이 언제 바뀌는지 표시한다. |

세 예제를 읽고 선언부를 가린 채 출력이 바뀌는 조건을 말해 본다. reg만으로는 저장소의 유무를 결정할 수 없다.

## 주의할 점

- 09~11번은 조합 회로, 래치, 플립플롭을 비교한다. `reg` 선언만 보고 회로의 종류를 판단하지 않는다.
- 02번의 `wire`와 `tri`는 같은 규칙으로 버스 값을 결정한다. 구동을 해제한 드라이버와 버스 전체의 값을 구분한다.
- 01번과 20번의 미지 값 검사는 시뮬레이션용이다. 2상태 시뮬레이터에서는 결과가 달라질 수 있다.
- 10번의 불완전한 대입과 21번의 폭 불일치는 의도적으로 넣은 오류 사례다. 실무 코드에 적용하기 전에 저장 동작과 정보 손실을 확인한다.
- Verilog-2001/2005의 문법을 사용한다. 테스트벤치의 `initial`, 시간 지연, `$display`, `$finish`는 시뮬레이션 동작을 설명한다. 별도의 실행·린트 스크립트는 포함하지 않는다.
