# Chapter 4 | Storing State with the Flip-Flop

Reading notes for *Getting Started with FPGAs*, Chapter 4, pp. 48-65.
The examples use Verilog-2001. Start with one question at each rising edge.
**Which values are available before the edge, and which values appear afterward?**

[Practice questions](QUESTIONS.md) | [Worked answers](ANSWERS.md)

## Reading order

| Source | What to trace | Practice |
| --- | --- | --- |
| [Capture](rtl/capture.v) | Change D with enable low. Compare the two outputs. | 1-7, 9 |
| [Shift register](rtl/shift.v) | Follow a single bit from stage 1 to stage 4. | 8 |
| [Register swap](rtl/swap.v) | Read both old values before updating either register. | 10 |
| [Logic and latch](rtl/logic.v) | Identify which outputs remember the past. | 11-12 |
| [LED toggle](rtl/led_toggle.v) | Compare two successive switch samples. | 13 |
| [Reset styles](rtl/resets.v) | Assert reset while the clock is stopped. | 14 |
| [Byte register](rtl/byte_register.v) | Check reset priority over enable. | 15 |
| [APID history](rtl/apid.v) | Compare accepted packets across idle cycles. | 17 |

## From a truth table to a register

A LUT in combinational mode evaluates a Boolean function of its current inputs.
A D flip-flop stores one bit. With synchronous reset to zero, the next value
at a rising edge is zero if reset is high, D if enabled, and the old Q otherwise.

In a clocked block, a nonblocking assignment evaluates its right side when
the statement executes and schedules the update for the nonblocking assignment
region. Read the examples by writing down all old values first. Real hardware
also needs stable data around the edge (setup and hold) and takes time to
produce a new output (clock-to-Q).

Use blocking assignments in combinational procedural logic and assign every
output on every path. A missing assignment can infer a level-sensitive latch.
The latch in logic.v is deliberate. Adding a clock changes the timing contract.

## Worked trace | One toggle per release

Assume reset has cleared both registers. The switch is active high, synchronized
and debounced. Each row describes one rising edge.

| Edge | Switch | Old sample | Release at edge | LED after edge |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 0 |
| 3 | 1 | 1 | 0 | 0 |
| 4 | 0 | 1 | 1 | 1 |
| 5 | 0 | 0 | 0 | 1 |

At edge 4 the old sample is still high. After the update, the stored sample
becomes zero and the release condition clears. A raw mechanical switch can
bounce. Synchronization reduces metastability risk, while debouncing filters
repeated transitions. The example assumes both steps are handled upstream.

## Timing and FPGA resources

The book's iCE40 example groups eight logic cells in a programmable logic
block. Each cell includes a four-input LUT and a flip-flop. Carry logic
accelerates arithmetic. Synthesis can merge equivalent expressions or map
storage to device-specific resources, so inspect the mapped design for counts.

For frequency in MHz, period in ns equals 1000 divided by frequency.
A 25 MHz input clock has a 40 ns period. An example timing constraint is

```tcl
create_clock -period 40.00 -name clk [get_ports {clk}]
```

This declares a timing requirement. The oscillator and pin assignment
depend on the board. Check timing reports for setup and hold slack.
For a simple register path with zero skew and uncertainty, allow at least
clock-to-Q plus maximum logic and routing delay plus destination setup time.
Hold is a separate minimum-delay check. Try question 16 before adding a stage.
