# Advanced Digital Systems — COE424L

**Verilog HDL | RTL Design | FPGA Engineering | Digital Architecture**

A collection of digital hardware laboratory implementations completed at the American University of Sharjah (AUS), Spring 2026. The portfolio progresses from combinational logic and arithmetic circuits to sequential systems, instruction decoding, and finite-state-machine design.

## Laboratory portfolio

| Lab | Design | Engineering focus |
| --- | --- | --- |
| [02](Lab-02/) | Hexadecimal display decoder | FPGA I/O and active-low seven-segment encoding |
| [03](Lab-03/) | Ripple-carry adders | Hierarchical structural design from 1-bit to 8-bit arithmetic |
| [04](Lab-04/) | Four-bit ALU | Arithmetic, logic, operand inversion and carry propagation |
| [05](Lab-05/) | Universal shift register | Storage, bidirectional shifting and parallel loading |
| [06](Lab-06/) | ALU testbench | Input stimulus, operation selection and output monitoring |
| [07](Lab-07/) | Counter and frequency divider | Clocked logic, synchronous loading and asynchronous reset |
| [08](Lab-08/) | Register-file core | Instruction decoding, register selection and ALU integration |
| [09](Lab-09/) | Moore and Mealy sequence detectors | State transitions and detection of three consecutive equal bits |
| [10](Lab-10/) | Serial bit counter | Algorithmic state machine and iterative bit processing |

## Hardware design progression

```mermaid
flowchart TD
    A[Combinational Logic] --> B[Hierarchical Arithmetic]
    B --> C[Arithmetic Logic Unit]
    C --> D[Register-file Core]
    E[Flip-flops] --> F[Shift Registers and Counters]
    F --> G[Finite State Machines]
    G --> H[Algorithmic State Machine]
    C --> I[Testbench and Simulation]
    D --> I
```

## Selected design highlights

### Hierarchical arithmetic and ALU

The ripple-carry adder builds wider arithmetic units from a reusable one-bit full adder. The four-bit ALU combines arithmetic and logical operations with carry propagation and multiplexer-based result selection.

```mermaid
flowchart LR
    CIN[Carry in] --> F0[Bit 0]
    F0 -->|Carry| F1[Bit 1]
    F1 -->|Carry| F2[Bit 2]
    F2 -->|Carry| F3[Bit 3]
    F3 --> COUT[Carry out]
```

### Register-file core

The core integrates eight four-bit registers, an instruction decoder, a literal-selection multiplexer and a four-bit ALU.

```mermaid
flowchart LR
    I[15-bit instruction] --> DEC[Instruction decoder]
    DEC --> RF[8 x 4-bit register file]
    DEC --> MUX[Literal selection]
    RF --> MUX
    RF --> ALU[4-bit ALU]
    MUX --> ALU
    ALU --> OUT[Data out]
    ALU -->|Write-back| RF
```

### Sequential logic and state machines

The sequential designs explore clock-driven storage, counter-based timing, and Moore versus Mealy output behavior. The sequence detectors recognize runs of three or more identical input bits using binary-encoded states.

| Model | Output depends on | Design emphasis |
| --- | --- | --- |
| Moore | Current state | State-based output |
| Mealy | Current state and input | Input-responsive output |

## Simulation workflow

The repository includes the Lab 6 ALU testbench, which exercises operation selection, operand inversion and carry-in combinations. With Icarus Verilog, it can be compiled alongside the Lab 4 ALU:

```sh
iverilog -g2012 -s ALU_tb -o alu_sim Lab-04/alu.v Lab-06/ALU_tb.v
vvp -n alu_sim
```

For Questa, compile the relevant design modules and testbench, select the testbench as the simulation top, and inspect the signal waveforms.

## Repository organization

```text
Lab-02/  hex7seg.v
Lab-03/  adders.v
Lab-04/  alu.v
Lab-05/  shift_register.v
Lab-06/  ALU_tb.v
Lab-07/  counters.v
Lab-08/  Core.v
Lab-09/  sequence_detectors.v
Lab-10/  serial_bit_counter.v
```

The portfolio is organized around selected RTL implementations from the laboratory work. Lab 5 and Lab 8 reuse modules from Lab 4; Lab 6 exercises the Lab 4 ALU. The examples are presented as academic design artifacts rather than a single integrated FPGA application. For technical review, the Lab 10 start-cycle handling of the initial bit is a useful verification case. The recovered examples have not been independently re-simulated for this portfolio.

## Tools and skills

**Verilog HDL · Questa · DE2-115 FPGA · Structural and behavioral modeling · RTL · Digital arithmetic · Register files · FSM design · Testbench development**

## Academic context

Rouda Alawadhi — Computer Engineering, American University of Sharjah.

COE424L laboratory work completed with Habiba Elsayed. The independently implemented matrix multiplication project is available in a [dedicated repository](https://github.com/ralawadhi05/Verilog-Matrix-Multiplication-Accelerator). Public redistribution is subject to course and collaborator permissions.
