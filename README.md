[![GDS](../../actions/workflows/gds.yaml/badge.svg)](../../actions/workflows/gds.yaml) [![Docs](../../actions/workflows/docs.yaml/badge.svg)](../../actions/workflows/docs.yaml) [![Wokwi test](../../actions/workflows/wokwi_test.yaml/badge.svg)](../../actions/workflows/wokwi_test.yaml)

# 3-bit ALU Calculator

A small combinational calculator for the Tiny Tapeout GF180 shuttle. It extends the workshop's basic logic-gate exercise into a four-operation arithmetic logic unit with a seven-segment display and a carry/borrow indicator.

- [Live Wokwi circuit](https://wokwi.com/projects/482817911042729985)
- [Datasheet and test instructions](docs/info.md)
- [Saved circuit snapshot](wokwi/diagram.json)
- [Exported structural Verilog](wokwi/netlist.v)

## Interface

| Inputs | Function |
|---|---|
| `ui_in[2:0]` | Unsigned A (0–7) |
| `ui_in[5:3]` | Unsigned B (0–7) |
| `ui_in[7:6]` | M1:M0 operation select: `00` add, `01` subtract, `10` AND, `11` XOR |
| `uo_out[6:0]` | Active-high segments A–G (A is bit 0) |
| `uo_out[7]` | Decimal point: addition carry or subtraction borrow |

The circuit uses 66 Wokwi gates and reuses the arithmetic path for the bitwise operations. Results wrap modulo eight. The clock, reset, and bidirectional pins are not used.

## Verification

The testbench exhaustively checks every combination of both operands and the two mode bits, including all eight display patterns and the decimal-point flag. To run against the saved export with Icarus Verilog:

```sh
iverilog -g2012 -s tb_alu -o alu_test src/cells.v wokwi/netlist.v test/tb_alu.v
vvp alu_test
```

The GitHub Actions functional test also retrieves the live Wokwi netlist and checks it against the same testbench. The GDS flow continues to use the live Wokwi project ID in `info.yaml`; the two files in `wokwi/` are reviewable snapshots of the saved design.
