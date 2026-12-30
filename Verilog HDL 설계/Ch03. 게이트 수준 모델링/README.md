# Ch03. 게이트 수준 모델링

게이트 연결, 여러 드라이버가 연결된 버스, 시뮬레이션 지연, 합성 시 고려할 사항을 순서대로 살펴본다. 각 파일은 독립적으로 읽을 수 있다. Verilog-2001 환경에서 확인할 때는 파일 안의 `tb_`로 시작하는 테스트벤치를 최상위 모듈로 선택한다.

## 권장 학습 순서

| 파일 | 주제 |
|---|---|
| [`01_Primitives/01_basic_logic_gates.v`](01_Primitives/01_basic_logic_gates.v) | 기본 논리 게이트와 4상태 논리 |
| [`01_Primitives/02_modeling_styles.v`](01_Primitives/02_modeling_styles.v) | 구조적 모델링과 데이터 흐름·절차적 모델링 |
| [`01_Primitives/03_module_vs_function.v`](01_Primitives/03_module_vs_function.v) | 모듈 인스턴스와 함수 |
| [`01_Primitives/04_gate_instance_arrays.v`](01_Primitives/04_gate_instance_arrays.v) | 게이트 인스턴스 배열 |
| [`01_Primitives/05_buf_not_multioutput.v`](01_Primitives/05_buf_not_multioutput.v) | buf와 not의 다중 출력 |
| [`02_Tristate_and_Bus/06_tristate_gates.v`](02_Tristate_and_Bus/06_tristate_gates.v) | 3상태 버퍼와 인버터 |
| [`02_Tristate_and_Bus/07_shared_bus_resolution.v`](02_Tristate_and_Bus/07_shared_bus_resolution.v) | 공유 버스의 구동 충돌 |
| [`02_Tristate_and_Bus/08_switch_primitives.v`](02_Tristate_and_Bus/08_switch_primitives.v) | MOS와 양방향 스위치 모델 |
| [`02_Tristate_and_Bus/09_can_wired_and_model.v`](02_Tristate_and_Bus/09_can_wired_and_model.v) | CAN의 우성·열성 비트와 중재 |
| [`03_Delays/10_gate_delay.v`](03_Delays/10_gate_delay.v) | 게이트 전파 지연 |
| [`03_Delays/11_net_delay.v`](03_Delays/11_net_delay.v) | 넷 선언 지연 |
| [`03_Delays/12_continuous_assignment_delay.v`](03_Delays/12_continuous_assignment_delay.v) | 연속 할당 지연과 넷 지연 |
| [`03_Delays/13_rise_fall_turnoff.v`](03_Delays/13_rise_fall_turnoff.v) | 상승·하강·구동 해제 지연 |
| [`03_Delays/14_timescale_precision.v`](03_Delays/14_timescale_precision.v) | 시간 단위와 시간 정밀도 |
| [`03_Delays/15_inertial_pulse_rejection.v`](03_Delays/15_inertial_pulse_rejection.v) | 관성 지연과 짧은 펄스의 소거 |
| [`04_Synthesis_Concepts/16_fanout_distribution.v`](04_Synthesis_Concepts/16_fanout_distribution.v) | 팬아웃과 신호 분배 |
| [`04_Synthesis_Concepts/17_logic_equivalence.v`](04_Synthesis_Concepts/17_logic_equivalence.v) | 분배법칙과 논리적 동등성 |
| [`04_Synthesis_Concepts/18_resource_sharing.v`](04_Synthesis_Concepts/18_resource_sharing.v) | 연산 자원 공유 |
| [`04_Synthesis_Concepts/19_glitch_hazard_preview.v`](04_Synthesis_Concepts/19_glitch_hazard_preview.v) | 정적 1 해저드와 글리치 |

## 시뮬레이션과 실제 구현을 구분하는 기준

1. `assign`은 우변에 따라 넷을 계속 구동한다. 모듈은 계층을 구성하고 함수는 계산을 재사용한다. 둘 모두 최종 셀 개수를 직접 결정하지 않는다.
2. `buf`와 `not`은 논리 기본소자다. 합성 후 물리 버퍼나 인버터가 그대로 남는다는 보장은 없다.
3. 한 드라이버가 z를 내더라도 다른 드라이버가 연결되어 있으면 최종 넷은 0, 1, x가 될 수 있다.
4. CAN 예제는 우성·열성 논리와 중재 일부만 모델링한다. 실제 시스템은 차동 물리 계층, 동기화, 비트 스터핑, 프레임 처리, 오류 처리 등이 필요하다.
5. `#` 지연은 시뮬레이션 시간을 표현한다. 실제 배선 지연은 공정과 셀 라이브러리, 추출한 기생 성분, 타이밍 제약을 바탕으로 정적 타이밍 분석(STA)에서 검토한다.
6. 짧은 펄스가 시뮬레이션에서 사라져도 실제 소자가 같은 폭의 펄스를 제거한다고 볼 수 없다. 19번은 정적 1 해저드의 입문 예제다.

## 지연 예제의 관찰 시각

| 예제 | 입력 변화 | 예상 출력 |
|---|---|---|
| 10 | 20 ns에 상승 | 무지연 20 ns, 게이트 지연 적용 시 23 ns와 27 ns |
| 11 | 20 ns에 상승 | 넷 지연만 있으면 22 ns, 게이트 지연까지 있으면 25 ns |
| 13 | 30 ns에 en 해제 | 37 ns에 z로 전환 |
| 15 | 10~12 ns, 30~38 ns의 두 펄스 | 5 ns 지연 경로에는 35~43 ns의 펄스만 나타남 |
| 19 | 20 ns에 a 하강 | 이상적인 값은 1로 유지되며 지연 경로는 22~26 ns에 0 |

시뮬레이션용 예제가 포함되어 있어 합성 가능 여부는 별도로 판단해야 한다. 실행 스크립트, 생성 파형, 공정별 셀과 제약 파일은 포함하지 않는다. 원래 저장소의 `Verilog HDL 설계` 아래에서 해당 단원 폴더를 찾을 수 있다.
