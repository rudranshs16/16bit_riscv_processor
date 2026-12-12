# 16-bit RISC-V-Inspired Single-Cycle Processor

A custom 16-bit, single-cycle processor implemented in Verilog and
simulated using ModelSim. The design is inspired by RISC-V concepts, but
it uses a **custom 16-bit instruction set** and is not compatible with
standard RV32I.

## Architecture

-   16-bit instruction and data width
-   16-bit program counter
-   8 general-purpose registers: `R0`--`R7` (with `R0` hardwired to
    zero)
-   Harvard architecture: separate instruction and data memories
-   Instruction memory: 512 × 16-bit words
-   Data memory: 512 × 16-bit words
-   Word-addressed memory; sequential PC update is `PC + 1`
-   Branch/jump target: `PC + 1 + sign-extended offset`
-   Single-cycle execution

## Instruction Set

  Opcode   Instruction   Purpose
  -------- ------------- ----------------------------------------
  `0000`   R-type        Register-register arithmetic and logic
  `0001`   ADDI          Add immediate
  `0010`   LW            Load word
  `0011`   SW            Store word
  `0100`   BEQ           Branch if equal
  `0101`   BNE           Branch if not equal
  `0110`   JUMP          Unconditional jump

R-type operations are selected using `funct3`:

  funct3   Operation
  -------- --------------
  `000`    ADD
  `001`    SUB
  `010`    AND
  `011`    OR
  `100`    XOR
  `101`    SLL
  `110`    SRL
  `111`    SLT (signed)

## Project Structure

``` text
16bit_riscV_proc/
├── docs/
│   ├── architecture/
│   │   ├── processor_architecture_overview.png
│   │   └── processor_single_cycle_datapath.png
│   ├── simulation_results.txt
│   └── README.md
├── prog/
├── rtl/
│   ├── pc.v
│   ├── instruction_memory.v
│   ├── data_memory.v
│   ├── control_unit.v
│   ├── immediate_generator.v
│   ├── register_file.v
│   ├── alu.v
│   ├── branch_decision.v
│   ├── next_pc_logic.v
│   └── processor_top.v
├── simul/
│   └── processor_wave.do
└── tb/
    ├── pc_tb.v
    ├── instruction_memory_tb.v
    ├── data_memory_tb.v
    ├── control_unit_tb.v
    ├── immediate_generator_tb.v
    ├── register_file_tb.v
    ├── alu_tb.v
    ├── branch_decision_tb.v
    ├── next_pc_logic_tb.v
    └── processor_top_tb.v
```

## Tools

-   **HDL:** Verilog
-   **Editor:** Visual Studio Code
-   **Simulator:** ModelSim Altera Starter Edition 10.1d

The VS Code Verilog extension provides editing support; compilation and
simulation are performed in ModelSim.

## Running the Simulations

1.  Open the project in ModelSim.
2.  Add all Verilog source files from `rtl/` and the required testbench
    from `tb/`.
3.  Compile the RTL and testbench files.
4.  Set the relevant testbench (for example, `processor_top_tb`) as the
    simulation top.
5.  Start the simulation, run it to completion, and check the Transcript
    for `PASS` or `FAIL` messages.
6.  Add signals to the Wave window when waveform inspection is required.

The saved waveform setup is `simul/processor_wave.do`. It stores the
Wave window configuration, not a recorded simulation database.

## Verification Status

The individual module testbenches have reported PASS, and the integrated
`processor_top_tb` basic program has reported:

``` text
PASS processor basic program
```

The integration test checks the expected results:

-   `R1 = 5`
-   `R2 = 3`
-   `R3 = 8`
-   `MEM[0] = 8`
-   `R4 = 8`

This is evidence for the tested cases, not proof that every instruction
combination or edge case has been verified. Further instruction-level
and boundary-case testing is recommended.

## Program Images

The `prog/` folder is reserved for future instruction programs or memory
image files (for example, `.hex` files). At present, the instruction
memory initializes its entries to zero, and the integration testbench
loads its test instructions directly. Therefore, `prog/` can remain
empty until program-file loading (such as `$readmemh`) is added.

## Limitations

-   This is a custom 16-bit educational ISA, not standard RV32I.
-   Memories are word-addressed, not byte-addressed.
-   The implementation is single-cycle; it does not include a pipeline.
-   Interrupts and other advanced processor features are outside the
    current scope.
