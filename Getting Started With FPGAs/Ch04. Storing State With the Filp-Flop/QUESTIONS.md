# Understanding check | 100 points

[Chapter notes](README.md) | [Worked answers](ANSWERS.md)

Inputs are stable around each rising edge. Report outputs after updates settle.
Assume active-high controls. Each digit in an input sequence represents one edge.

## A. Concepts | 4 points each

1. Compare a combinational LUT and a D flip-flop in terms of storage, clock and output timing.
2. How many bytes can 16 one-bit flip-flops hold?
3. Given Q=1, D=0, EN=0 and reset inactive, what happens at the next rising edge? Why?
4. At 100 MHz, calculate the period, the duration of ten periods and the rising edges per second.
5. Does declaring a Verilog variable as reg guarantee a physical register? Give a counterexample.

## B. Waveforms | 25 points

6. **5 points.** Start Q at zero. Trace a rising-edge DFF with D = 01101.
7. **5 points.** Start Q at zero. Trace an enabled DFF with D = 11000 and EN = 01001.
8. **10 points.** Start four stages at zero. Each stage samples the previous stage. Complete the table and calculate the delay from Q1 to Q4 at 50 MHz.
9. **5 points.** Rising edges occur at 0, 10, 20 and 30 ns. D and Q start low. D is high only from 12 to 18 ns. Find Q at 15 ns and just after 20 ns. Was the pulse captured?

| Edge | D | Q1 | Q2 | Q3 | Q4 |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | ? | ? | ? | ? |
| 2 | 0 | ? | ? | ? | ? |
| 3 | 1 | ? | ? | ? | ? |
| 4 | 1 | ? | ? | ? | ? |
| 5 | 0 | ? | ? | ? | ? |
| 6 | 0 | ? | ? | ? | ? |

## C. RTL analysis | 35 points

10. **5 points.** Start with a=0 and b=1. At each rising edge execute `a <= b; b <= a;`. Trace three edges and describe the wiring.
11. **10 points.** Classify each independent fragment below. Identify the combinational function and any storage required.

```verilog
// A
assign y = a & b;
// B
always @(*) y = a & b;
// C
always @(posedge clk) y <= a & b;
// D
always @(*) if (en) y = a & b;
```

12. **5 points.** A combinational block assigns zero for 00 and one for 01 and 10. It skips 11. Explain the consequence and implement complete XOR logic.
13. **5 points.** In [the LED example](rtl/led_toggle.v), which switch transition triggers a toggle? Why can the old sample differ from sw? Count the stored bits.
14. **5 points.** Both outputs in [the reset example](rtl/resets.v) are high. Stop the clock and assert reset. Predict both outputs.
15. **5 points.** Write an 8-bit rising-edge register with active-high synchronous clear to zero, followed in priority by active-high enable.

## D. Design exercises | 10 points each

16. Three consecutive logic blocks each take 4 ns between registers. Ignore all other delays. Can the path meet 100 MHz? Find its ideal maximum frequency. Insert one register and discuss latency and throughput.
17. Write an 11-bit APID comparator. Each valid edge accepts one packet. Compare against the last accepted ID, even across idle cycles. Register the alert on that edge. Suppress it on reset, idle cycles and the first packet. Identify the required state, comparator and enable. Use synchronous active-high reset.
