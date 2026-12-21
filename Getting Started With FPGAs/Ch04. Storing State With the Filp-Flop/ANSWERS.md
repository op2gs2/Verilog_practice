# Worked answers

[Questions](QUESTIONS.md) | [Chapter notes](README.md)

## A. Concepts

1. A combinational LUT responds to current inputs after propagation delay. A DFF retains one bit and updates after its active edge, subject to control inputs.
2. 16 bits divided by 8 gives **2 bytes**.
3. Q stays at **1**. A low enable suppresses capture.
4. One period is **10 ns**. Ten periods take **100 ns**. There are **100 million** rising edges per second.
5. No. The procedural AND in [logic.v](rtl/logic.v) assigns its reg on every path, so no storage is needed.

## B. Waveforms

6. **01101**. Every edge samples D.
7. **01110**. Only edges 2 and 5 load data.
8. Copy the previous row one column to the right before inserting D into Q1.

| Edge | D | Q1 | Q2 | Q3 | Q4 |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | 1 | 0 | 0 | 0 |
| 2 | 0 | 0 | 1 | 0 | 0 |
| 3 | 1 | 1 | 0 | 1 | 0 |
| 4 | 1 | 1 | 1 | 0 | 1 |
| 5 | 0 | 0 | 1 | 1 | 0 |
| 6 | 0 | 0 | 0 | 1 | 1 |

The first bit reaches Q1 at edge 1 and Q4 at edge 4. Three intervals of 20 ns give **60 ns**. In [shift.v](rtl/shift.v), the displayed vector reads Q4 through Q1, reversing the table order.

9. Both readings are **0**. No rising edge samples the high pulse. A longer pulse could still be missed if it fits entirely between edges.

## C. RTL analysis

10. The pairs are **10, 01, 10**. Each register drives the other register's D input. Both sample old outputs. See [swap.v](rtl/swap.v).
11. A and B describe combinational AND. C stores AND in an edge-triggered flip-flop. D feeds AND into an active-high transparent latch. All use an AND function, typically mapped to LUT logic. Exact resource usage depends on optimization.
12. The missing 11 case retains history and can infer a latch. For a wire output use `assign q = a ^ b;`. For a procedural reg use `always @(*) q = a ^ b;`. Both produce zero for 11.
13. A sampled **1 to 0** transition toggles the LED. The nonblocking update to prev_sw takes effect after the test. Two bits store the prior switch sample and LED state.
14. sync_q stays **1** until a rising edge samples reset high. async_q clears to **0** after reset propagation delay. A pulse entirely between edges is missed by the synchronous version.
15. See [byte_register.v](rtl/byte_register.v). Test reset=1 with en=0 to catch a reset incorrectly nested inside the enable branch.

## D. Design exercises

16. The original path needs 12 ns, exceeding the 10 ns budget. Its ideal limit is **83.33 MHz**. Place a register after the second block. The stage delays become 8 and 4 ns, giving an ideal limit of **125 MHz**. At 100 MHz the new pipeline takes two cycles (20 ns) from launch to result and can deliver one independent result every 10 ns once full. The original circuit cannot sustain that clock. Delay any accompanying valid flag to match the data.
17. See [apid.v](rtl/apid.v). The design describes 11 history bits, one history-valid bit and one registered alert bit. Equality is combinational. packet_valid enables the history update. The alert updates even on idle cycles to clear stale matches.

| Edge after reset | Valid | APID | Previous ID before edge | Alert after edge |
| --- | --- | --- | --- | --- |
| 1 | 1 | 0 | None | 0 |
| 2 | 0 | 7 | 0 | 0 |
| 3 | 1 | 0 | 0 | 1 |
| 4 | 0 | 0 | 0 | 0 |
| 5 | 1 | 3 | 0 | 0 |
| 6 | 1 | 3 | 3 | 1 |

The first zero tests the history flag. Edge 3 checks retention across idle time. Edge 4 checks that an old alert clears. Repeated IDs alone do not establish malicious behavior.
