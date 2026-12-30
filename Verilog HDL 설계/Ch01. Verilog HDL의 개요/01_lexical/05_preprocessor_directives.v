// 컴파일러 지시어
// 지시어는 백틱으로 시작한다. `timescale은 시간 단위와 정밀도를, `include는 삽입할 소스를 지정한다.
// `define과 `undef는 매크로를 정의하고 해제한다. `ifdef, `ifndef, `elsif, `else, `endif로 컴파일할 부분을 고른다.
// 매크로는 텍스트 치환이다. parameter는 인스턴스별 하드웨어 구성을 결정한다. 헤더 검색 경로는 01_lexical/include다.

`timescale 1ns/1ps
// 오타로 암시적 wire가 생기지 않도록 한다.
`default_nettype none

// 모듈을 해석하기 전에 헤더 내용을 삽입한다.
`include "demo_macros.vh"

// 기존 정의가 없을 때만 기본 폭을 정한다.
`ifndef DATA_WIDTH
`define DATA_WIDTH 8
`endif

module preprocessor_directives;
    // 전처리 단계에서 매크로가 숫자로 바뀐다.
    reg [`DATA_WIDTH-1:0] number;

    initial begin
        number = `SCALE_VALUE;
        $display("DATA_WIDTH=%0d number=%0d", `DATA_WIDTH, number);
        $display("SQUARE(3)=%0d", `SQUARE(3));

// USE_VERBOSE의 정의 여부에 따라 출력문을 선택한다.
`ifdef USE_VERBOSE
        $display("USE_VERBOSE is DEFINED: verbose branch");
`else
        $display("USE_VERBOSE is NOT defined: normal branch");
`endif

        $finish;
    end
endmodule

// 이후 파일을 위해 기본 넷 형식을 복원한다.
`default_nettype wire
