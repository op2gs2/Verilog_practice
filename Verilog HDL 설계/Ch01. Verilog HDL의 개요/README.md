# Ch01. Verilog HDL의 개요

작은 회로의 입력이 바뀌었을 때 출력이 **즉시 다시 계산되는지**, **클록 에지까지 기다리는지**를 구분하며 읽는다. [학습 노트](LEARNING_NOTES.md)에는 설계 흐름, 문법, 예상 동작과 복습 문제가 있다.

## 권장 학습 순서

| 순서 | 폴더 | 확인할 내용 |
|---|---|---|
| 1 | [설계 흐름](00_design_flow/) | 명세에서 FPGA·ASIC 구현과 시스템 검증까지 |
| 2 | [어휘와 문법](01_lexical/) | 공백, 주석, 숫자, 문자열, 식별자, 시스템 태스크와 함수, 지시어, 속성 |
| 3 | [모듈](02_modules/) | 반가산기 두 개를 연결한 전가산기와 폭을 설정하는 카운터 |
| 4 | [모델링](03_modeling/) | MUX의 세 가지 표현, 플립플롭, 유한 상태 기계 |
| 5 | [테스트벤치](04_testbench/) | 입력을 바꾸는 시점, 출력이 안정되는 시점, 예상값 비교 |
| 6 | [미니 프로젝트](05_mini_project/) | 8비트 명령 필터와 판정 검증 |

## 테스트벤치와 연결되는 설계

| 테스트벤치 | 함께 읽을 파일 |
|---|---|
| [`04_testbench/01_tb_combinational_equivalence.v`](04_testbench/01_tb_combinational_equivalence.v) | [`03_modeling/01_gate_level.v`](03_modeling/01_gate_level.v) · [`03_modeling/02_dataflow.v`](03_modeling/02_dataflow.v) · [`03_modeling/03_behavioral_comb.v`](03_modeling/03_behavioral_comb.v) |
| [`04_testbench/02_tb_adders.v`](04_testbench/02_tb_adders.v) | [`02_modules/01_half_adder.v`](02_modules/01_half_adder.v) · [`02_modules/02_full_adder_structural.v`](02_modules/02_full_adder_structural.v) |
| [`04_testbench/03_tb_counter.v`](04_testbench/03_tb_counter.v) | [`02_modules/03_parameterized_counter.v`](02_modules/03_parameterized_counter.v) |
| [`04_testbench/04_tb_fsm.v`](04_testbench/04_tb_fsm.v) | [`03_modeling/05_fsm.v`](03_modeling/05_fsm.v) |
| [`05_mini_project/02_tb_command_filter.v`](05_mini_project/02_tb_command_filter.v) | [`05_mini_project/01_command_filter.v`](05_mini_project/01_command_filter.v) |

전처리 예제는 헤더 검색 경로에 `01_lexical/include`를 사용한다. 예제는 Verilog-2001/2005 문법으로 작성했다. 설명과 주석은 한국어로 옮겼으며 식별자와 시뮬레이션 출력 문자열은 원문을 유지했다. 실행 스크립트와 생성된 파형은 포함하지 않는다.

## 회로를 읽을 때

- `wire`는 연결을 나타내는 넷이고 `reg`는 절차문에서 대입할 수 있는 변수다. 저장 소자 추론 여부는 대입 방식과 조건에 달려 있다.
- 연속 할당과 모든 경로에 대입이 있는 조합 블록은 조합 회로를 기술할 수 있다. 에지에 맞춰 값을 저장할 때는 보통 논블로킹 대입을 쓴다.
- 시뮬레이션 지연과 출력 태스크는 검증용이다. 합성 속성은 도구별로 지원과 의미가 다를 수 있다.
