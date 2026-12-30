# Ch01 학습 노트

## 1. 디지털 SoC 설계 흐름

1. 명세에서 입출력, 처리율, 지연, 전력·성능·면적(PPA) 목표를 정한다. 예를 들어 매 클록마다 8비트 명령 하나를 검사해 A5를 표시한다.
2. 아키텍처를 데이터 경로, 제어기, 레지스터, 상태 기계, 인터페이스로 나누고 입력을 읽는 시점과 출력이 바뀌는 시점을 정한다.
3. 조합 논리와 순차 논리를 RTL로 기술하고 하위 모듈을 연결한다. 테스트벤치로 리셋, 경계값, 연속 입력, 잘못된 입력을 검사한다.
4. 암시적 넷, 리셋, 클록 도메인을 점검한 뒤 합성하여 대상 기술에 맞는 넷리스트를 얻는다.
5. FPGA에서는 매핑·배치·배선을 거쳐 비트스트림을 만든다. ASIC에서는 평면 계획, 배치, 클록 트리 합성, 배선과 최종 검증을 거친다.
6. 실물에서 기능·타이밍·전력을 확인하고 소프트웨어와 통합한다. 시뮬레이션 지연과 출력 태스크는 물리 타이밍을 지정하지 않는다.

## 2. 어휘와 작성 규칙

### 공백과 주석

[`01_lexical/01_whitespace_comments.v`](01_lexical/01_whitespace_comments.v)

식별자, 키워드, 숫자, 연산자, 구두점이 토큰을 이룬다. 공백·탭·줄바꿈은 토큰을 구분한다.

assign y=a&b와 assign y = a & b는 같은 논리다. endmodule은 한 토큰이므로 나눌 수 없다.

두 슬래시는 줄 끝까지, /*와 */는 여러 줄을 주석 처리한다. 블록 주석은 중첩할 수 없다. 대소문자는 구분한다.

### 숫자 리터럴과 비트 폭

[`01_lexical/02_number_literals.v`](01_lexical/02_number_literals.v)

폭, 작은따옴표, 선택적인 s, 진법(b·o·d·h), 숫자 순으로 쓴다. 밑줄은 읽기 편하도록 넣는다.

부호와 폭을 명시하면 확장과 잘림을 예측하기 쉽다. 음수는 리터럴 앞에 단항 마이너스를 붙인다.

| 리터럴 | 해석 |
|---|---|
| `4'b1010` | 이진수 1010, 십진수 10 |
| `8'o17` | 8진수 17, 십진수 15 |
| `8'd15` | 8비트 십진수 15 |
| `8'hAF` | 16진수 AF, 십진수 175 |
| `8'sd5`, `-8'sd5` | 부호 있는 8비트 정수 5와 −5 |
| `8'd300` | 하위 8비트만 남아 44 |
| `8'b10x1_zz00` | 미지 값과 고임피던스를 포함한 4상태 값 |

### 문자열과 식별자

[`01_lexical/03_strings_identifiers_keywords.v`](01_lexical/03_strings_identifiers_keywords.v)

일반 식별자는 문자나 밑줄로 시작하며 이후에 숫자와 $도 쓸 수 있다. module, wire 같은 예약어는 일반 이름으로 쓸 수 없다.

역슬래시로 시작한 이스케이프 식별자는 공백에서 끝난다. 문자열의 큰따옴표, 탭, 역슬래시, 줄바꿈 표기도 확인한다.

### 시스템 태스크와 함수

[`01_lexical/04_system_tasks_functions.v`](01_lexical/04_system_tasks_functions.v)

$display는 줄을 바꾸고 $write는 이어서 출력한다. $strobe는 현재 시간 슬롯의 갱신이 끝난 값을 보여 준다.

$time은 시간을 반환한다. $signed와 $unsigned는 같은 비트열의 부호 해석을 바꾼다. $finish는 시뮬레이션을 끝낸다.

### 컴파일러 지시어

[`01_lexical/05_preprocessor_directives.v`](01_lexical/05_preprocessor_directives.v)

지시어는 백틱으로 시작한다. `timescale`은 시간 단위와 정밀도를, `include`는 삽입할 소스를 지정한다.

`define`과 `undef`는 매크로를 정의하고 해제한다. `ifdef`, `ifndef`, `elsif`, `else`, `endif`로 컴파일할 부분을 고른다.

매크로는 텍스트 치환이다. parameter는 인스턴스별 하드웨어 구성을 결정한다. 헤더 검색 경로는 01_lexical/include다.

### 속성 지정

[`01_lexical/06_attributes.v`](01_lexical/06_attributes.v)

(* ... *)는 설계 객체에 메타데이터를 붙이는 표준 문법이다. 개별 속성의 효과는 합성 도구와 설정에 따라 다르다.

### 전처리 헤더와 중복 포함 방지

[`01_lexical/include/demo_macros.vh`](01_lexical/include/demo_macros.vh)

같은 전처리 범위에서 DEMO_MACROS_VH가 이미 정의되었다면 본문을 건너뛴다. 매크로 정의만으로 레지스터가 생기지 않는다.

## 3. 모듈과 계층

### 반가산기

[`02_modules/01_half_adder.v`](02_modules/01_half_adder.v)

한 자리 이진수 두 개를 더한다. 두 입력이 모두 1이면 결과는 이진수 10이므로 합 비트는 0, 올림은 1이다.

`module`과 `endmodule` 사이에 회로를 기술한다. `input`, `output`, `inout`은 각각 입력, 출력, 양방향 포트다. 상위 모듈에서 하위 모듈을 연결할 때 한 모듈을 서로 다른 인스턴스 이름으로 여러 번 사용할 수 있다.

### 전가산기와 계층 설계

[`02_modules/02_full_adder_structural.v`](02_modules/02_full_adder_structural.v)

반가산기 두 개와 OR 게이트를 연결한다. .포트명(신호명) 형식으로 상위 신호를 하위 모듈 포트에 연결한다.

### 폭을 설정할 수 있는 카운터

[`02_modules/03_parameterized_counter.v`](02_modules/03_parameterized_counter.v)

WIDTH는 인스턴스를 구성할 때 정하는 1 이상의 상수다. 기본값은 4이며 #(.WIDTH(3))으로 3비트를 선택할 수 있다.

rst_n이 0이 되면 즉시 초기화한다. 리셋 해제 후 상승 에지에서 enable이 1이면 증가하고 0이면 값을 유지한다.

## 4. 모델링 방식과 상태 저장

### 게이트 수준의 2대1 멀티플렉서

[`03_modeling/01_gate_level.v`](03_modeling/01_gate_level.v)

기본 게이트는 출력 단자를 먼저 쓴다. 선택 신호 a가 1이면 b, 0이면 c가 출력에 연결된다.

### 데이터 흐름 모델링

[`03_modeling/02_dataflow.v`](03_modeling/02_dataflow.v)

연속 할당은 우변 신호가 바뀔 때마다 식을 다시 평가한다. 게이트 연결을 직접 나열하지 않고 출력의 논리식을 기술한다.

### 절차문을 이용한 조합 논리

[`03_modeling/03_behavioral_comb.v`](03_modeling/03_behavioral_comb.v)

모든 실행 경로에서 출력에 값을 대입한다. 0과 1에서는 앞의 두 MUX와 같지만 선택 신호가 x나 z면 if는 else를 실행한다.

### 인에이블이 있는 D 플립플롭

[`03_modeling/04_sequential_rtl.v`](03_modeling/04_sequential_rtl.v)

조합 블록과 달리 에지에서 동작한다. 비동기 리셋은 클록과 무관하게 출력을 지운다.

### 연속 이상 이벤트를 검출하는 유한 상태 기계

[`03_modeling/05_fsm.v`](03_modeling/05_fsm.v)

유효한 이벤트 중 두 번째 연속 이상부터 경보를 낸다. 무효 입력은 무시하고 정상 이벤트가 들어오면 연속 기록을 지운다.

S_IDLE은 직전 유효 이벤트가 이상이 아니었던 상태, S_SEEN_BAD는 이상이었던 상태다.

## 5. 테스트벤치

### 세 가지 MUX의 동작 비교

[`04_testbench/01_tb_combinational_equivalence.v`](04_testbench/01_tb_combinational_equivalence.v)

세 입력의 이진 조합 8개를 모두 검사한다. x와 z를 포함하는 경우까지 동등하다는 결론은 내릴 수 없다.

`initial`에서 입력 시퀀스를 시작한다. `@(posedge clk)`는 상승 에지를 기다리고 `#1`은 현재 절차를 한 시간 단위만큼 늦춘다. `!==`는 x와 z도 구별하므로 예상한 0이나 1 대신 x가 나오는 오류를 놓치지 않는다. 반복되는 입력과 검사는 `task`로 묶을 수 있다.

### 반가산기와 전가산기 검증

[`04_testbench/02_tb_adders.v`](04_testbench/02_tb_adders.v)

입력 올림의 유무에 따라 합과 올림이 어떻게 달라지는지 확인한다. 불일치 횟수가 0이면 통과한다.

### 카운터의 순환과 유지 검증

[`04_testbench/03_tb_counter.v`](04_testbench/03_tb_counter.v)

3비트 카운터가 0부터 7까지 센 후 0으로 돌아오는지 확인한다. 정지 구간과 클록 사이의 리셋도 검사한다.

### 상태 기계의 경보 검증

[`04_testbench/04_tb_fsm.v`](04_testbench/04_tb_fsm.v)

직전 유효 이벤트와 현재 이벤트의 조합에 따라 경보를 확인한다. 유효하지 않은 주기가 상태에 미치는 영향도 살펴본다.

## 6. 명령 필터 실습

### 8비트 명령 필터

[`05_mini_project/01_command_filter.v`](05_mini_project/01_command_filter.v)

상승 에지에서 valid_in과 opcode_in을 읽는다. 유효하면 차단 코드와 비교하고 무효이면 모든 플래그를 지운다.

판정은 레지스터에 저장된다. 이 연습은 CCSDS 프레임 해석이나 실제 IDPS 전체 기능을 구현하지 않는다.

### 명령 필터 검증

[`05_mini_project/02_tb_command_filter.v`](05_mini_project/02_tb_command_filter.v)

정상·차단·유휴 입력에서 유효, 통과, 경보 세 플래그를 함께 검사한다. 앞 주기의 판정이 남는지도 확인한다.

### 명령 필터의 예상 출력

리셋을 제외한 행은 상승 에지에서 입력을 읽고 논블로킹 대입이 반영된 시점의 결과다.

| 입력 조건 | valid_out | pass_out | alert_out |
|---|---:|---:|---:|
| rst_n=0 | 0 | 0 | 0 |
| 유휴 주기 | 0 | 0 | 0 |
| 유효한 일반 명령 | 1 | 1 | 0 |
| 유효한 차단 명령(기본값 `8'hA5`) | 1 | 0 | 1 |

## 7. 복습 문제

1. 반가산기의 합에는 왜 XOR를 쓰고 올림에는 AND를 쓰는가?
2. MUX의 세 구현은 이진 입력에서 왜 같은 진리표를 갖는가?
3. `output reg`를 선언해도 조합 회로가 되는 조건은 무엇인가?
4. 리셋이 해제된 상태에서 enable이 0이면 count는 어떻게 되는가?
5. state와 next_state는 어떻게 다르며 경보 계산에 어느 값이 쓰이는가?
6. 합성용 RTL에서 일반적으로 #1을 사용하지 않는 이유는 무엇인가?
7. 차단 명령을 parameter로 두면 어떤 점이 편리한가?
8. 테스트벤치에서 칩의 게이트나 레지스터 대신 시뮬레이션 절차를 나타내는 문장은 무엇인가?
