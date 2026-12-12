# Advanced Digital Systems — COE424L

A portfolio of digital hardware laboratory work from the American University of Sharjah (AUS), Spring 2026.

## Laboratory overview

| Lab | Topic | Technical focus |
| --- | --- | --- |
| 02 | FPGA input/output and seven-segment displays | Hexadecimal decoder, switch and active-low button inputs, LED and display interfacing. |
| 03 | Full adders using structural design | Gate-level one-bit full adder, hierarchical four-bit and eight-bit ripple-carry adders, FPGA display integration. |
| 04 | Four-bit ALU | Structural, behavioral and RTL modeling of an arithmetic logic unit. |
| 05 | Universal four-bit shift register | D flip-flop and universal shift register design. |
| 06 | Testbenches and simulation via Questa | Verilog testbench development and simulation workflow. |
| 07 | Counters and frequency dividers | Counter design and clock frequency division. |
| 08 | Register files | Register-file core and testbench design. |
| 09 | Finite state machines with Verilog | Binary-encoded Moore and Mealy machines detecting three consecutive equal bits, with testbenches. |
| 10 | Algorithmic state machine | Serial eight-bit population counter, control states, shift operations and testbench. |

## Tools and engineering skills

- Verilog HDL: structural, behavioral and register-transfer-level modeling.
- DE2-115 FPGA board: switches, LEDs and seven-segment displays.
- Hierarchical combinational and sequential circuit design.
- RTL and state machine visualization.
- Questa simulation and testbench development.
- Digital arithmetic, registers, counters and finite state machines.

## Repository scope

The available records cover Labs 2–10. Lab 1 was not supplied. The original archive contains Word lab reports rather than standalone Verilog project directories. This portfolio documents the laboratory topics and includes selected recoverable code in Lab-02 through Lab-10. These are excerpts transcribed from reports, with formatting normalized and a missing ALU multiplexer instance name supplied in Lab 4. Board wrappers, several auxiliary modules and testbenches, and simulation screenshots are not included. Lab 5 and Lab 8 require the Lab 4 ALU/multiplexer source; the Lab 6 testbench requires the Lab 4 ALU. The Lab 10 counter is retained as reported and may skip the initial least-significant bit when starting; it requires verification before use. Original reports, student identifiers and instructor assignment sheets are not redistributed. Recovered implementations have not been independently compiled, simulated or tested on hardware.

The matrix multiplication project is maintained separately from this laboratory collection.

## Academic context

COE424L — Advanced Digital Systems, American University of Sharjah, Spring 2026. The laboratory reports were prepared jointly with Habiba Elsayed. This collection does not claim sole authorship of the shared laboratory work; public redistribution is subject to course and collaborator permissions.
