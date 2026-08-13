 Description

This project implements a simple frequency divider using Verilog HDL.

The circuit divides the input clock frequency by 2 using a toggle flip-flop.

Files

- `frequency_divider.v` - Frequency divider design
- `frequency_divider_tb.v` - Testbench
- `README.md` - Project documentation

 Inputs
| Signal | Description |
|--------|-------------|
| `clk` | Input clock |
| `reset` | Active-high reset |

 Output

| Signal | Description |
|--------|-------------|
| `clk_div2` | Clock divided by 2 |

Working Principle

The output toggles on every rising edge of the input clock.
