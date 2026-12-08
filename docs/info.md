## How it works

The 3-bit arithmetic logic unit (ALU) accepts two unsigned numbers, A and B, and a two-bit operation code M1:M0. It supports addition, subtraction, bitwise AND, and bitwise XOR. A ripple-carry adder shares its propagate and generate signals with the logic operations. The three-bit result is decoded into active-high seven-segment outputs for a common-cathode display.

| M1 | M0 | Operation | Decimal-point flag |
|:--:|:--:|---|---|
| 0 | 0 | A + B, modulo 8 | Carry if A + B > 7 |
| 0 | 1 | A - B, modulo 8 | Borrow if A < B |
| 1 | 0 | A AND B | Off |
| 1 | 1 | A XOR B | Off |

For subtraction, two's-complement arithmetic inverts B and sets the initial carry. The final carry is inverted to indicate borrowing. The decimal point makes overflow or underflow visible while the seven-segment display shows the modulo-8 result (0–7). All logic is combinational, so no clock or reset is required.

## How to test

Connect the eight input switches in order A0, A1, A2, B0, B1, B2, M0, M1. The least significant bit is first within each operand. Connect output pins 0–6 to display segments A–G, and output pin 7 to the decimal point (DP).

Try A = 5 (`101`) and B = 3 (`011`):

| M1:M0 | Expected display | DP |
|:---:|:---:|---|
| 00 | 0 | On (carry) |
| 01 | 2 | Off |
| 10 | 1 | Off |
| 11 | 6 | Off |

Also try A = 0 and B = 1 in subtraction mode: the display should show 7 and DP should be on (borrow). All 256 combinations of A, B and the operation code can be exercised by the repository's Verilog testbench.

## External hardware

The design can be operated with eight binary switches and a common-cathode seven-segment display using appropriate current-limiting resistors or the Tiny Tapeout demo board's display circuitry. The bidirectional I/O pins are unused.
