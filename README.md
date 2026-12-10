# 5-Stage Pipelined 32-bit Processor (Logisim-evolution)

COE 301 – Computer Organization, KFUPM, Term 261.
Individual project by **Yousef Almaany**.

A 32-bit RISC processor with a 5-stage pipeline (IF, ID, EX, MEM, WB), built in Logisim-evolution. It runs all 26 instructions of the course ISA, with forwarding, load-use stalls and branch/jump flushing.

![Pipelined datapath](docs/datapath.jpg)

## Highlights

- 16 registers × 32 bits (R0 is always 0), word-addressed PC (PC + 1).
- Forwarding from EX/MEM and MEM/WB into EX (EX/MEM has priority). The register file writes on the falling edge, so ID reads a value written by WB in the same cycle.
- Load-use hazard: 1-cycle stall (the PC and IF/ID hold, a bubble goes into ID/EX).
- J, JAL and JR are resolved in ID (1 instruction flushed). BEQ and BNE are predicted not taken and resolved in EX (2 instructions flushed when taken).
- Undefined opcodes act as NOP.
- Tunnels are used only for the global Clock and Reset.

## Files

| Path | Contents |
|---|---|
| `Processor.circ` | The processor. Open it in Logisim-evolution; the main circuit is `Pipeline`. |
| `examples/` | The same processor with a test program already loaded in the ROM. |
| `test_programs/` | 10 test programs (`.asm`, listing with expected results, and `_inst.hex` memory image). |
| `report/COE301_Report.pdf` | Project report. |
| `docs/` | Images used in this README. |

## Circuits

`Pipeline` (main) is built from 14 subcircuits, each one testable on its own:

| Stage | Subcircuits |
|---|---|
| IF | `NextPC` |
| ID | `RegisterFile`, `ControlUnit`, `ImmGen`, `DestReg`, `JumpUnit`, `HazardUnit` |
| EX | `ALU`, `ForwardingUnit`, `BranchUnit` |
| Pipeline registers | `IF_ID`, `ID_EX`, `EX_MEM`, `MEM_WB` |

## Instruction set

| Group | Opcodes | Instructions |
|---|---|---|
| R-type ALU | 0x00–0x07 | ADD, SUB, SLT, SLTU, AND, OR, XOR, NOR |
| I-type ALU | 0x10, 0x12–0x16, 0x18–0x1C | ADDI, SLTI, SLTIU, ANDI\*, ORI\*, XORI\*, SLL, SRL, SRA, ROR, LUI |
| Memory | 0x20, 0x21 | LW, SW |
| Branch | 0x30, 0x31 | BEQ, BNE (target = branch address + sext(Imm16)) |
| Jump | 0x40, 0x50, 0x51 | JR, J, JAL (JAL writes PC + 1 to R15) |

\* zero-extended immediate. All other I-type instructions use sign extension.

## How to run a program

1. Open `Processor.circ` in Logisim-evolution and select the `Pipeline` circuit.
2. Right-click the ROM, choose **Load Image…**, and pick a `_inst.hex` file from `test_programs/`.
3. **Simulate → Reset Simulation** (Ctrl+R), then **Auto-Tick Enabled** (Ctrl+K) or **Tick Once** (Ctrl+T).
4. Compare the register file and data memory with the expected results in the program's listing.

## Results

All 10 test programs, 6 random hazard-heavy programs and the instructor's test program pass. The instructor's program gives R3 = 0x37, R6 = 0x8F, Fibonacci F(1)–F(10) in memory 0x20–0x29, never writes 0xBAD, and reaches its first `J HALT` in cycle 265, as expected.
